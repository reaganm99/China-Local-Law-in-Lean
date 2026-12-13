import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《凤阳明中都城和明皇陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60f91d730101
原文节选
第二十二条（节选）　明中都城和明皇陵遗址的文化旅游开发，应当在加强保护的基础上，发掘其文化内涵，促进文化旅游融合发展。
主语或事项与履行记录
-/
def check_71b5291fa827_22 : Rule :=
  ⟨"明中都城和明皇陵遗址的文化旅游开发，", .subject, "应当在加强保护的基础上，发掘其文化内涵，促进文化旅游融合发展"⟩
theorem rule_71b5291fa827_22 (e : Evidence) :
    review check_71b5291fa827_22 e = .supports ↔ e.scope check_71b5291fa827_22.lead = .yes ∧
      e.subject check_71b5291fa827_22.lead = .yes ∧ frameMatches check_71b5291fa827_22 e = .yes ∧ e.excepted = .no ∧
      found check_71b5291fa827_22 e true = true ∧ found check_71b5291fa827_22 e false = false :=
  support_iff check_71b5291fa827_22 e
example : tests check_71b5291fa827_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第四十六条（节选）　市、县（市、区）人民政府及其有关部门应当与人民法院建立企业破产处置协调联动机制，统筹推进企业破产过程中的税务协调、信息共享、财产处置、信用修复、职工安置、融资支持和风险防范等工作，及时协调解决企业破产过程中的有关问题。
主语或事项与履行记录
-/
def check_3a4a2cfe2c46_46 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门", .subject, "应当与人民法院建立企业破产处置协调联动机制，统筹推进企业破产过程中的税务协调、信息共享、财产处置、信用修复、职工安置、融资支持和风险防范等工作，及时协调解决企业破产过程中的有关问题"⟩
theorem rule_3a4a2cfe2c46_46 (e : Evidence) :
    review check_3a4a2cfe2c46_46 e = .supports ↔ e.scope check_3a4a2cfe2c46_46.lead = .yes ∧
      e.subject check_3a4a2cfe2c46_46.lead = .yes ∧ frameMatches check_3a4a2cfe2c46_46 e = .yes ∧ e.excepted = .no ∧
      found check_3a4a2cfe2c46_46 e true = true ∧ found check_3a4a2cfe2c46_46 e false = false :=
  support_iff check_3a4a2cfe2c46_46 e
example : tests check_3a4a2cfe2c46_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《滁州市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752275c352a6f
原文节选
第七条（节选）　全社会应当树立尊重、关心、帮助老年人的社会风尚。
主语或事项与履行记录
-/
def check_0b0baaf00115_7 : Rule :=
  ⟨"全社会", .subject, "应当树立尊重、关心、帮助老年人的社会风尚"⟩
theorem rule_0b0baaf00115_7 (e : Evidence) :
    review check_0b0baaf00115_7 e = .supports ↔ e.scope check_0b0baaf00115_7.lead = .yes ∧
      e.subject check_0b0baaf00115_7.lead = .yes ∧ frameMatches check_0b0baaf00115_7 e = .yes ∧ e.excepted = .no ∧
      found check_0b0baaf00115_7 e true = true ∧ found check_0b0baaf00115_7 e false = false :=
  support_iff check_0b0baaf00115_7 e
example : tests check_0b0baaf00115_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《滁州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb1e1dc21a32
原文节选
第二十四条（节选）　报刊、广播、电视、网络等公共媒体应当积极传播文明理念、宣传文明行为，营造全社会鼓励和促进文明行为的氛围。
主语或事项与履行记录
-/
def check_1b32cbeff3d9_24 : Rule :=
  ⟨"报刊、广播、电视、网络等公共媒体", .subject, "应当积极传播文明理念、宣传文明行为，营造全社会鼓励和促进文明行为的氛围"⟩
theorem rule_1b32cbeff3d9_24 (e : Evidence) :
    review check_1b32cbeff3d9_24 e = .supports ↔ e.scope check_1b32cbeff3d9_24.lead = .yes ∧
      e.subject check_1b32cbeff3d9_24.lead = .yes ∧ frameMatches check_1b32cbeff3d9_24 e = .yes ∧ e.excepted = .no ∧
      found check_1b32cbeff3d9_24 e true = true ∧ found check_1b32cbeff3d9_24 e false = false :=
  support_iff check_1b32cbeff3d9_24 e
example : tests check_1b32cbeff3d9_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《滁州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f435060b2
原文节选
第二十二条（节选）　文化馆（站）、图书馆、博物馆、美术馆、纪念馆、规划馆、科技馆、档案馆等公共文化场所，非物质文化遗产研究机构和保护工作机构，新闻媒体以及利用财政性资金举办演出活动的文艺表演团体等，应当根据各自业务范围，开展非物质文化遗产代表性项目的研究、展示、传播活动。
主语或事项与履行记录
-/
def check_a13211c19c37_22 : Rule :=
  ⟨"文化馆（站）、图书馆、博物馆、美术馆、纪念馆、规划馆、科技馆、档案馆等公共文化场所，非物质文化遗产研究机构和保护工作机构，新闻媒体以及利用财政性资金举办演出活动的文艺表演团体等，", .subject, "应当根据各自业务范围，开展非物质文化遗产代表性项目的研究、展示、传播活动"⟩
theorem rule_a13211c19c37_22 (e : Evidence) :
    review check_a13211c19c37_22 e = .supports ↔ e.scope check_a13211c19c37_22.lead = .yes ∧
      e.subject check_a13211c19c37_22.lead = .yes ∧ frameMatches check_a13211c19c37_22 e = .yes ∧ e.excepted = .no ∧
      found check_a13211c19c37_22 e true = true ∧ found check_a13211c19c37_22 e false = false :=
  support_iff check_a13211c19c37_22 e
example : tests check_a13211c19c37_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
