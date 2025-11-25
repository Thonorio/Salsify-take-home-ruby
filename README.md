# Salsify Sync

## What the system does

This project is a small Ruby utility that downloads and parses product data from Salsify (FTP). 
It reads XML product files, extracts the relevant attributes, and submits them to the platform.

**Key features:**

- Download product files via FTP using a `FTPClient` with retry logic.
- Parse large XML files using streaming (`ProductStreamReader`).
- Skip malformed product entries while logging errors.
- Interact with the Salsify API (`SalsifyAPI`) for CRUD operations on products.
- Retry network requests automatically and handle common API/network errors.

---

## How it works

### FTP Downloading
- `FTPClient` connects to an FTP server and downloads files.  
- Includes retry logic.  

### XML Streaming
- `ProductStreamReader` reads the XML file in a streaming manner using Nokogiri.  
- Each product node is parsed into a `Product` object.  
- Malformed entries (missing SKU or Item_Name) are skipped with a logged message.  

### Salsify API
- `SalsifyAPI` wraps CRUD operations with automatic retries and error handling.  
- Handles timeouts, network errors, and unexpected API failures.  
- Methods: `get_product`, `create_product`, `update_product`, `delete_product`.

---

## How to use

### 1. Install dependencies  

bundle install

### 2. Set env varibales 

Set variables for: 
- SALSIFY_API_KEY
- FTP_HOST
- FTP_USER
- FTP_PASSWORD
- PRODUCTS_API

### 3. Run the sync scrip

. bash.sh


## Testing 

- Unit tests are written using RSpec.
- Run tests with: rspec

## Third-party libraries

- Net::FTP – File download via FTP.
- Nokogiri – XML parsing.
- Net::HTTP – API calls to Salsify.
- RSpec – Unit testing framework.

## If you were to critique your code, what would you have to say about it?

Usually I work as a full-stack developer with more emphasis on Java and Angular. 
This was my first Ruby project, and I had to get up to speed in just a couple of days. 
So the code is likely a bit messy since I based a lot of decisions on how I would implement the same logic in Java.

## How long did you spend on this exercise?

The exercise itself was done mostly in a single Sunday evening, with an extra hour Monday to tighten things up. 
That said, a lot of time went into understanding Ruby basics and mapping them to my Java experience.

## If you had unlimited additional time to spend on this, how would you spend it and how would you prioritize each item?

I would focus on fully grasping both Ruby and Rails, learn the common design patterns in Ruby, and improve my understanding of concurrency and parallelism in the language. 

## What documentation, websites, etc did you consult in doing this assignment?

Since Ruby was new to me, I didn’t limit myself. 
I used YouTube tutorials, official Ruby documentation, blog posts, and even AI tools to help me grasp the basics and connect concepts I already knew from Java to Ruby.