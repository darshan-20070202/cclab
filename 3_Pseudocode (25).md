# Experiment 7: Pseudocode

```text
BEGIN MapReduceWordCount

    // MAPPER FUNCTION
    CLASS TokenizerMapper EXTENDS Mapper
        METHOD map(key: Object, value: Text, context: Context)
            line <- value.toString()
            tokenizer <- NEW StringTokenizer(line)
            one <- NEW IntWritable(1)
            
            WHILE (tokenizer.hasMoreTokens()) DO
                token <- tokenizer.nextToken()
                wordText <- NEW Text(token)
                context.write(wordText, one)  // Emits <word, 1>
            END WHILE
        END METHOD
    END CLASS

    // REDUCER FUNCTION
    CLASS IntSumReducer EXTENDS Reducer
        METHOD reduce(key: Text, values: Iterable<IntWritable>, context: Context)
            sum <- 0
            FOR EACH val IN values DO
                sum <- sum + val.get()
            END FOR
            
            result <- NEW IntWritable(sum)
            context.write(key, result)  // Emits <word, total_count>
        END METHOD
    END CLASS

    // DRIVER ROUTINE
    FUNCTION Main(args: Array of String)
        conf <- NEW Configuration()
        job  <- Job.getInstance(conf, "Word Count")
        
        job.setJarByClass(WordCount.class)
        job.setMapperClass(TokenizerMapper.class)
        job.setCombinerClass(IntSumReducer.class)
        job.setReducerClass(IntSumReducer.class)
        
        job.setOutputKeyClass(Text.class)
        job.setOutputValueClass(IntWritable.class)
        
        FileInputFormat.addInputPath(job, args[0])
        FileOutputFormat.setOutputPath(job, args[1])
        
        EXIT_WITH_STATUS(job.waitForCompletion(true))
    END FUNCTION

END MapReduceWordCount
```
