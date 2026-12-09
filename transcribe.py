import sys, whisper
model = whisper.load_model("small")
result = model.transcribe(sys.argv[1], fp16=False, verbose=False)
with open("transcript.txt", "w") as f:
    f.write(result["text"])
print("Done: transcript.txt")
