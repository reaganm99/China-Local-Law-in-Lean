import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《晋中市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4
原文节选
第二十条（节选）　市、县（市、区）人民政府实行中小学校、幼儿园建设项目联审联批制度，行政审批、财政、规划和自然资源、住房和城乡建设等部门应当为列入年度建设计划的中小学校、幼儿园建设项目及时办理相关手续。
主语或事项与履行记录
-/
def check_0515e26b9ec8_20 : Rule :=
  ⟨"市、县（市、区）人民政府实行中小学校、幼儿园建设项目联审联批制度，行政审批、财政、规划和自然资源、住房和城乡建设等部门", .subject, "应当为列入年度建设计划的中小学校、幼儿园建设项目及时办理相关手续"⟩
theorem rule_0515e26b9ec8_20 (e : Evidence) :
    review check_0515e26b9ec8_20 e = .supports ↔ e.scope check_0515e26b9ec8_20.lead = .yes ∧
      e.subject check_0515e26b9ec8_20.lead = .yes ∧ frameMatches check_0515e26b9ec8_20 e = .yes ∧ e.excepted = .no ∧
      found check_0515e26b9ec8_20 e true = true ∧ found check_0515e26b9ec8_20 e false = false :=
  support_iff check_0515e26b9ec8_20 e
example : tests check_0515e26b9ec8_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第七十八条（节选）　编制立法规划、立法计划，起草、修改法规草案，应当通过基层立法联系点听取基层群众和有关方面的意见。
主语或事项与履行记录
-/
def check_f3155e3327e6_78 : Rule :=
  ⟨"编制立法规划、立法计划，起草、修改法规草案，", .subject, "应当通过基层立法联系点听取基层群众和有关方面的意见"⟩
theorem rule_f3155e3327e6_78 (e : Evidence) :
    review check_f3155e3327e6_78 e = .supports ↔ e.scope check_f3155e3327e6_78.lead = .yes ∧
      e.subject check_f3155e3327e6_78.lead = .yes ∧ frameMatches check_f3155e3327e6_78 e = .yes ∧ e.excepted = .no ∧
      found check_f3155e3327e6_78 e true = true ∧ found check_f3155e3327e6_78 e false = false :=
  support_iff check_f3155e3327e6_78 e
example : tests check_f3155e3327e6_78 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文节选
第三十二条（节选）　新闻媒体应当积极宣传文明行为，传播文明理念，营造促进文明行为的良好氛围。
主语或事项与履行记录
-/
def check_57b87593fd10_32 : Rule :=
  ⟨"新闻媒体", .subject, "应当积极宣传文明行为，传播文明理念，营造促进文明行为的良好氛围"⟩
theorem rule_57b87593fd10_32 (e : Evidence) :
    review check_57b87593fd10_32 e = .supports ↔ e.scope check_57b87593fd10_32.lead = .yes ∧
      e.subject check_57b87593fd10_32.lead = .yes ∧ frameMatches check_57b87593fd10_32 e = .yes ∧ e.excepted = .no ∧
      found check_57b87593fd10_32 e true = true ∧ found check_57b87593fd10_32 e false = false :=
  support_iff check_57b87593fd10_32 e
example : tests check_57b87593fd10_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《晋中市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a6fb59717d9
原文节选
第十二条（节选）　老旧小区改造、雨污分流、黑臭水体以及易涝点治理、停车场建设等工程应当同步进行海绵城市设计与建设。
主语或事项与履行记录
-/
def check_f015a54d8ddb_12 : Rule :=
  ⟨"老旧小区改造、雨污分流、黑臭水体以及易涝点治理、停车场建设等工程", .subject, "应当同步进行海绵城市设计与建设"⟩
theorem rule_f015a54d8ddb_12 (e : Evidence) :
    review check_f015a54d8ddb_12 e = .supports ↔ e.scope check_f015a54d8ddb_12.lead = .yes ∧
      e.subject check_f015a54d8ddb_12.lead = .yes ∧ frameMatches check_f015a54d8ddb_12 e = .yes ∧ e.excepted = .no ∧
      found check_f015a54d8ddb_12 e true = true ∧ found check_f015a54d8ddb_12 e false = false :=
  support_iff check_f015a54d8ddb_12 e
example : tests check_f015a54d8ddb_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《晋中市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd
原文节选
第十七条（节选）　市、县（市、区）人民政府应当限制高硫分、高灰分煤炭开采。
主语或事项与履行记录
-/
def check_dd849316cd96_17 : Rule :=
  ⟨"市、县（市、区）人民政府", .subject, "应当限制高硫分、高灰分煤炭开采"⟩
theorem rule_dd849316cd96_17 (e : Evidence) :
    review check_dd849316cd96_17 e = .supports ↔ e.scope check_dd849316cd96_17.lead = .yes ∧
      e.subject check_dd849316cd96_17.lead = .yes ∧ frameMatches check_dd849316cd96_17 e = .yes ∧ e.excepted = .no ∧
      found check_dd849316cd96_17 e true = true ∧ found check_dd849316cd96_17 e false = false :=
  support_iff check_dd849316cd96_17 e
example : tests check_dd849316cd96_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
