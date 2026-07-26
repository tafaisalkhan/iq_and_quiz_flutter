import '../../domain/entities/question.dart';

const List<Map<String, dynamic>> rawMockQuestions = [
  // ==================== IQ & LOGIC QUESTIONS ====================
  {
    'id': 'iq_1',
    'category': 'iq',
    'title': 'The Red and Blue Marbles',
    'questionText': 'You have two jars, 50 red marbles, and 50 blue marbles. How would you distribute the marbles in the two jars to maximize the chance of selecting a red marble when selecting a jar at random and then a marble at random?',
    'options': [
      'Put 50 red in Jar A, 50 blue in Jar B',
      'Put 1 red in Jar A, all other 99 marbles in Jar B',
      'Put 25 red and 25 blue in each jar',
      'Put all 50 red and 25 blue in Jar A, 25 blue in Jar B'
    ],
    'correctOptionIndex': 1,
    'detailedExplanation': 'By putting 1 red marble in Jar A, you guarantee a 100% chance of picking a red marble if Jar A is selected (probability of Jar A = 0.5). If Jar B is selected (probability = 0.5), you have 49 red and 50 blue marbles, giving a chance of 49/99 ≈ 49.5% of picking red.\n\nTotal probability: (0.5 * 1.0) + (0.5 * 49/99) = 0.5 + 0.247 = 74.7%. Any other configuration yields a lower probability.',
    'difficulty': 'hard'
  },
  {
    'id': 'iq_2',
    'category': 'iq',
    'title': 'The Rope Burning Puzzle',
    'questionText': 'You are given two ropes. Each rope takes exactly 60 minutes to burn from end to end. The ropes burn non-uniformly (e.g., half the rope might take 10 minutes, and the other half 50 minutes). How can you measure exactly 45 minutes using these two ropes and a lighter?',
    'options': [
      'Cut one rope in half, and burn the second rope',
      'Light both ends of Rope 1, and light one end of Rope 2. When Rope 1 burns out (30 mins), light the other end of Rope 2.',
      'Light one end of Rope 1. When it burns out, light Rope 2 at both ends.',
      'It is impossible due to non-uniform burning speeds.'
    ],
    'correctOptionIndex': 1,
    'detailedExplanation': '1. Light both ends of Rope 1 and one end of Rope 2 simultaneously.\n2. Rope 1 will finish burning in exactly 30 minutes (since both ends are burning, it burns twice as fast).\n3. At this exact moment (30 minutes elapsed), Rope 2 has 30 minutes of burn time remaining.\n4. Light the other end of Rope 2 immediately. It will now burn from both ends and finish in exactly 15 more minutes.\n5. Total time measured: 30 + 15 = 45 minutes.',
    'difficulty': 'medium'
  },
  {
    'id': 'iq_3',
    'category': 'iq',
    'title': 'The Bridge and Torch',
    'questionText': 'Four people need to cross a rickety bridge at night. They have one torch. The bridge can only hold two people at a time. Crossing times for each person are: A (1 min), B (2 mins), C (5 mins), and D (10 mins). When two cross, they must walk at the slower person\'s pace. What is the minimum time needed for all of them to cross?',
    'options': [
      '19 minutes',
      '21 minutes',
      '17 minutes',
      '15 minutes'
    ],
    'correctOptionIndex': 2,
    'detailedExplanation': 'To minimize time, we must avoid having the slowest crossers (C and D) cross back with the torch. Here is the optimal sequence:\n1. A & B cross with torch (+2 min). Current cross: B, A.\n2. A returns with torch (+1 min). Current cross: B.\n3. C & D cross with torch (+10 min). Current cross: B, C, D.\n4. B returns with torch (+2 min). Current cross: C, D.\n5. A & B cross with torch (+2 min). All crossed.\nTotal: 2 + 1 + 10 + 2 + 2 = 17 minutes.',
    'difficulty': 'hard'
  },
  {
    'id': 'iq_4',
    'category': 'iq',
    'title': 'Next Number in Series',
    'questionText': 'What is the next number in this sequence: 2, 4, 8, 16, 32, 64, ...?',
    'options': [
      '96',
      '128',
      '256',
      '72'
    ],
    'correctOptionIndex': 1,
    'detailedExplanation': 'Each number in the sequence is multiplied by 2 (powers of 2: 2^1, 2^2, 2^3, 2^4, 2^5, 2^6). The next number is 64 * 2 = 128 (2^7).',
    'difficulty': 'easy'
  },
  {
    'id': 'iq_5',
    'category': 'iq',
    'title': 'The Three Light Switches',
    'questionText': 'There are three light switches outside a closed door. Inside the room is a single light bulb. You can flip the switches however you like, but you can only enter the room once. How do you determine which switch controls the bulb?',
    'options': [
      'Turn Switch 1 ON, wait 5 mins, turn it OFF. Turn Switch 2 ON, and enter. Feel the bulb: hot bulb is Switch 1, ON bulb is Switch 2, cold bulb is Switch 3.',
      'Just guess, there is no logical way to know with only one visit.',
      'Turn Switch 1 and 2 ON, enter. If it is ON, it is one of them.',
      'Leave Switch 1 OFF, turn Switch 2 ON and Switch 3 ON, wait 10 mins.'
    ],
    'correctOptionIndex': 0,
    'detailedExplanation': 'This relies on thermodynamics. Turning a bulb on generates heat. Turning Switch 1 on and waiting allows it to heat up. Turning it off, then turning Switch 2 on, gives three distinct signatures:\n- Bulb is ON: Switch 2 controls it.\n- Bulb is OFF and HOT: Switch 1 controls it.\n- Bulb is OFF and COLD: Switch 3 controls it.',
    'difficulty': 'medium'
  },
  {
    'id': 'iq_6',
    'category': 'iq',
    'title': 'The Bag of Coins',
    'questionText': 'You have 10 bags of coins. In one bag, all coins are counterfeit and weigh 0.9g each. In the other 9 bags, all coins are genuine and weigh 1g each. You have a digital scale. What is the minimum number of weighings needed to identify the bag with counterfeit coins?',
    'options': [
      '1 weighing',
      '2 weighings',
      '3 weighings',
      '10 weighings'
    ],
    'correctOptionIndex': 0,
    'detailedExplanation': 'Label bags 1 to 10. Take 1 coin from Bag 1, 2 coins from Bag 2, 3 from Bag 3, ..., and 10 coins from Bag 10 (Total 55 coins).\nIf all coins were genuine, they would weigh 55 grams. Weigh all selected coins together once.\nThe discrepancy from 55g will tell you which bag is counterfeit. If the weight is 54.7g (0.3g short), Bag 3 is counterfeit. If it is 54.1g (0.9g short), Bag 9 is counterfeit. Thus, only 1 weighing is needed.',
    'difficulty': 'hard'
  },

  // ==================== SOFTWARE FUNDAMENTALS QUESTIONS ====================
  {
    'id': 'oop_1',
    'category': 'softwareFundamentals',
    'title': 'Liskov Substitution Principle',
    'questionText': 'Which of the following code examples violates the Liskov Substitution Principle (LSP) in SOLID design guidelines?',
    'codeSnippet': '/// Example A\nclass Rectangle {\n  double width = 0;\n  double height = 0;\n  void setWidth(double w) => width = w;\n  void setHeight(double h) => height = h;\n}\nclass Square extends Rectangle {\n  @override\n  void setWidth(double w) { super.setWidth(w); super.setHeight(w); }\n  @override\n  void setHeight(double h) { super.setWidth(h); super.setHeight(h); }\n}',
    'options': [
      'Example A (Square inheriting Rectangle)',
      'A base class Shape with draw() method',
      'A DatabaseConnector interface implemented by MySqlConnector',
      'None of the above'
    ],
    'correctOptionIndex': 0,
    'detailedExplanation': 'The Liskov Substitution Principle states that objects of a superclass should be replaceable with objects of its subclasses without breaking the application.\n\nIn Example A, a client expecting a Rectangle might change the width and assume the height remains unchanged. But if a Square is substituted, changing the width also changes the height, breaking the expected behavior of the parent class.',
    'difficulty': 'medium'
  },
  {
    'id': 'oop_2',
    'category': 'softwareFundamentals',
    'title': 'Composition vs Inheritance',
    'questionText': 'Why is "Favor composition over inheritance" considered a best practice in modern OOP?',
    'options': [
      'Inheritance is too slow to execute in modern runtime environments.',
      'Inheritance creates tight coupling (white-box reuse), exposing parent implementation details. Composition allows dynamic behavior change at runtime (black-box reuse) and looser coupling.',
      'Composition requires fewer lines of code to implement polymorphism.',
      'Inheritance is deprecated in languages like C++, Java, and Dart.'
    ],
    'correctOptionIndex': 1,
    'detailedExplanation': 'Inheritance defines a static "IS-A" relationship that cannot be changed at runtime and leaks details of the base class to subclasses. Composition defines a dynamic "HAS-A" relationship, allowing you to swap behaviors at runtime (e.g., Strategy Pattern) and keep modules decoupled.',
    'difficulty': 'easy'
  },
  {
    'id': 'oop_3',
    'category': 'softwareFundamentals',
    'title': 'Interface Segregation Principle',
    'questionText': 'You have an interface `SmartDevice` with methods `print()`, `scan()`, `fax()`. You want to implement this interface for a simple `BudgetPrinter` that can only print. What OOP guideline is violated here, and what is the fix?',
    'options': [
      'Violates Single Responsibility; the fix is to combine everything into a utility class.',
      'Violates Interface Segregation Principle (ISP); the fix is to split the interface into smaller, focused interfaces like Printer, Scanner, and Faxer.',
      'Violates Dependency Inversion; the fix is to make BudgetPrinter inherit from Printer directly.',
      'No guideline is violated, just throw UnimplementedError in fax() and scan().'
    ],
    'correctOptionIndex': 1,
    'detailedExplanation': 'The Interface Segregation Principle (ISP) states that clients should not be forced to depend on methods they do not use. Forcing BudgetPrinter to implement fax() and scan() (and throw UnimplementedError) is a violation of ISP. The fix is to separate the fat interface into smaller interfaces: `Printer`, `Scanner`, and `Faxer`.',
    'difficulty': 'medium'
  },
  {
    'id': 'oop_4',
    'category': 'softwareFundamentals',
    'title': 'Polymorphism Implementation',
    'questionText': 'What type of polymorphism is demonstrated by having method overrides in a subclass in Dart?',
    'options': [
      'Static / Compile-time polymorphism',
      'Dynamic / Run-time polymorphism',
      'Ad-hoc polymorphism (Overloading)',
      'Parametric polymorphism'
    ],
    'correctOptionIndex': 1,
    'detailedExplanation': 'Subtype polymorphism (method overriding) is resolved at runtime based on the actual object type in memory. Hence, it is dynamic/run-time polymorphism. Dart does not support compile-time method overloading (static polymorphism) directly; instead, it uses optional/named parameters.',
    'difficulty': 'easy'
  },
  {
    'id': 'oop_5',
    'category': 'softwareFundamentals',
    'title': 'Abstract Class vs Interface',
    'questionText': 'In Dart, what is a key difference between abstract classes and interfaces compared to languages like Java?',
    'options': [
      'Dart has no `interface` keyword; every class implicitly defines an interface and can be implemented.',
      'Dart classes can only extend abstract classes, but cannot implement them.',
      'Dart does not support multiple interface implementations.',
      'Abstract classes in Dart cannot contain concrete method implementations.'
    ],
    'correctOptionIndex': 0,
    'detailedExplanation': 'Unlike Java or C#, Dart does not have an `interface` keyword. Instead, every class implicitly defines an interface containing all its instance fields and methods. Any class can implement any other class (using the `implements` keyword), which makes interface definitions highly flexible.',
    'difficulty': 'medium'
  },

  // ==================== SYSTEM DESIGN QUESTIONS ====================
  {
    'id': 'sd_1',
    'category': 'systemDesign',
    'title': 'Designing a Scalable Rate Limiter',
    'questionText': 'Which algorithm is best suited for a rate limiter if you want to allow occasional bursts of traffic but prevent memory overhead of keeping exact timestamps for millions of users?',
    'options': [
      'Token Bucket',
      'Sliding Window Log',
      'Leaky Bucket',
      'Fixed Window Counter'
    ],
    'correctOptionIndex': 0,
    'detailedExplanation': 'The Token Bucket algorithm is highly efficient and space-effective. It uses only two variables: tokens count and last updated timestamp. It allows bursts of traffic up to the bucket capacity, unlike the Leaky Bucket which forces a constant rate. Sliding Window Log has high memory overhead because it keeps all request timestamps in memory.',
    'difficulty': 'hard'
  },
  {
    'id': 'sd_2',
    'category': 'systemDesign',
    'title': 'CAP Theorem Fundamentals',
    'questionText': 'According to the CAP Theorem, when a network partition (P) occurs in a distributed system, what choice must the system make?',
    'options': [
      'Sacrifice Partition Tolerance (P) to keep both Consistency and Availability.',
      'Choose between Consistency (C) (returning errors to guarantee identical data) or Availability (A) (returning old data to guarantee response).',
      'Optimize latency instead of consistency.',
      'Store all logs on a single master node.'
    ],
    'correctOptionIndex': 1,
    'detailedExplanation': 'A network partition (P) is unavoidable in distributed networks. When it occurs, the system can either:\n1. Keep consistency (CP): Deny or delay requests because nodes cannot agree on the latest state, sacrificing availability.\n2. Keep availability (AP): Let nodes process writes locally and return stale data, sacrificing consistency.\nWe cannot choose "CA" during a partition.',
    'difficulty': 'medium'
  },
  {
    'id': 'sd_3',
    'category': 'systemDesign',
    'title': 'Consistent Hashing',
    'questionText': 'What primary problem does Consistent Hashing solve in horizontal scaling of cache clusters (like Memcached or Redis)?',
    'options': [
      'It encrypts cached data to prevent unauthorized read access.',
      'It minimizes keys re-mapping (cache misses) when cache server nodes are added or removed.',
      'It guarantees that write operations are fully consistent across all replica nodes.',
      'It speeds up database index lookups.'
    ],
    'correctOptionIndex': 1,
    'detailedExplanation': 'In standard modular hashing (`hash(key) % N`), changing the number of nodes `N` causes almost all keys to map to different servers, triggering massive cache misses. Consistent hashing maps both keys and servers to a circular ring, so adding/removing a server only re-distributes `1/N` of keys on average, protecting the backend database from load spikes.',
    'difficulty': 'hard'
  },
  {
    'id': 'sd_4',
    'category': 'systemDesign',
    'title': 'Database Scaling: SQL vs NoSQL',
    'questionText': 'When designing a high-throughput social media feed system (like Twitter), why is a NoSQL Key-Value or Document database often preferred over relational SQL for feed delivery?',
    'options': [
      'NoSQL databases support complex relational transactions across tables better.',
      'SQL databases do not support replication or indexing.',
      'Feed generation requires high-speed read/write access to pre-computed denormalized feeds, which NoSQL handles at horizontal scale without expensive table joins.',
      'NoSQL is always safer and more reliable than SQL.'
    ],
    'correctOptionIndex': 2,
    'detailedExplanation': 'Social media feeds require ultra-low latency reads. In a SQL database, joining follower tables, post tables, and user tables for every home feed request is extremely slow. A NoSQL data store allows storing pre-computed feeds as a list/document per user, optimized for rapid, horizontally-scalable key-value lookups.',
    'difficulty': 'medium'
  },
  {
    'id': 'sd_5',
    'category': 'systemDesign',
    'title': 'CDN caching strategies',
    'questionText': 'What is the purpose of a Content Delivery Network (CDN) in global-scale web application design?',
    'options': [
      'To cache and serve static assets (and some dynamic content) close to the user geographically, reducing latency and backend load.',
      'To manage the central database transactions.',
      'To generate dynamic HTML pages on the database server.',
      'To compile Dart code to machine code.'
    ],
    'correctOptionIndex': 0,
    'detailedExplanation': 'CDNs are a geographically distributed network of proxy servers. They cache assets (images, JS, CSS, videos) at edge locations close to users, reducing the round-trip latency (RTT) and relieving the origin servers from serving heavy static bandwidth.',
    'difficulty': 'easy'
  },
  
  // ==================== DATABASE QUESTIONS ====================
  {
    'id': 'db_1',
    'category': 'database',
    'title': 'Index Internals: B-Tree vs LSM-Tree',
    'questionText': 'Which database indexing structure is optimized for high-write workloads (like logs or active messaging tables) by writing sequentially to memory first before merging to disk?',
    'options': [
      'B-Tree index',
      'LSM-Tree (Log-Structured Merge-Tree) index',
      'Hash Index',
      'Inverted Index'
    ],
    'correctOptionIndex': 1,
    'detailedExplanation': 'LSM-Trees append writes to in-memory buffers (MemTables) and write them sequentially to immutable files on disk (SSTables) later. This makes write throughput extremely high compared to B-Trees, which require random disk updates. Databases like Cassandra, RocksDB, and InfluxDB use LSM-Trees.',
    'difficulty': 'hard'
  },
  {
    'id': 'db_2',
    'category': 'database',
    'title': 'SQL vs NoSQL Transactions (ACID vs BASE)',
    'questionText': 'What does the \'I\' stand for in the ACID properties of relational database transactions, and what does it guarantee?',
    'options': [
      'Inheritance: Sub-transactions inherit behavior from parents.',
      'Isolation: Concurrent transactions run independently without interfering with one another.',
      'Idempotency: Executing a transaction twice yields the same result.',
      'Integrity: Schema rules are validated dynamically during writes.'
    ],
    'correctOptionIndex': 1,
    'detailedExplanation': 'Isolation in ACID ensures that concurrent execution of transactions leaves the database in the same state as if they were executed sequentially. This prevents issues like dirty reads, non-repeatable reads, and phantom reads.',
    'difficulty': 'easy'
  },

  // ==================== BACKEND QUESTIONS ====================
  {
    'id': 'be_1',
    'category': 'backend',
    'title': 'gRPC vs REST API Communication',
    'questionText': 'What protocol and serialization format does gRPC use by default for high-performance service-to-service communication?',
    'options': [
      'HTTP/1.1 and JSON',
      'HTTP/2 and Protocol Buffers (Protobuf)',
      'WebSockets and XML',
      'TCP and GraphQL'
    ],
    'correctOptionIndex': 1,
    'detailedExplanation': 'gRPC uses HTTP/2 for transport (enabling multiplexing, header compression, and bidirectional streaming) and Protocol Buffers (Protobuf) for binary serialization. This results in much smaller payloads and lower latency compared to text-based JSON over HTTP/1.1.',
    'difficulty': 'medium'
  },
  {
    'id': 'be_2',
    'category': 'backend',
    'title': 'Horizontal vs Vertical Scaling',
    'questionText': 'Which of the following describes stateless horizontal scaling of backend servers?',
    'options': [
      'Upgrading the server CPU from 4 cores to 16 cores.',
      'Adding more instances of the server behind a load balancer and routing requests dynamically.',
      'Optimizing SQL queries to reduce RAM usage.',
      'Storing user sessions on the server\'s local hard drive.'
    ],
    'correctOptionIndex': 1,
    'detailedExplanation': 'Horizontal scaling involves adding more servers of the same size to distribute the traffic load via load balancers. Designing services to be stateless allows requests to route to any node without losing user context, facilitating seamless horizontal scaling.',
    'difficulty': 'easy'
  },

  // ==================== FRONTEND QUESTIONS ====================
  {
    'id': 'fe_1',
    'category': 'frontend',
    'title': 'Virtual DOM vs Real DOM updates',
    'questionText': 'Why do frameworks like React use a Virtual DOM instead of directly manipulating the browser\'s Real DOM?',
    'options': [
      'The Real DOM is stored in the database and cannot be edited by Javascript.',
      'Direct Real DOM updates are expensive because they trigger browser style re-calculations and layout reflows. The Virtual DOM batched diff updates minimize layout passes.',
      'Virtual DOM runs on the backend server, securing it from client-side attacks.',
      'Browser engines have deprecated the Real DOM in HTML5.'
    ],
    'correctOptionIndex': 1,
    'detailedExplanation': 'Directly writing to the browser\'s DOM triggers reflow and paint cycles, which are computationally expensive. A Virtual DOM allows the framework to construct a lightweight representation in memory, compute the minimal set of changes (diffing), and apply only those changes to the Real DOM.',
    'difficulty': 'medium'
  },
  {
    'id': 'fe_2',
    'category': 'frontend',
    'title': 'Cross-Origin Resource Sharing (CORS)',
    'questionText': 'What is CORS, and why does a browser block request execution to a backend API from a frontend domain?',
    'options': [
      'A frontend encryption scheme to secure passwords.',
      'A browser security mechanism (Same-Origin Policy) that restricts web pages from making requests to a different domain unless the server allows it via specific headers.',
      'A protocol for syncing local database records with cloud databases.',
      'An error indicating that the server is offline or experiencing a 500 server crash.'
    ],
    'correctOptionIndex': 1,
    'detailedExplanation': 'CORS (Cross-Origin Resource Sharing) is a browser-enforced security policy. It prevents scripts on a malicious page from accessing confidential data on another domain. The backend server must explicitly respond with headers like `Access-Control-Allow-Origin` to permit cross-origin requests.',
    'difficulty': 'easy'
  }
];
