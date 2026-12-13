import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《包头市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dd5d3c76ff
原文节选
第十七条（节选）　机关、部队、团体、企业、事业单位的公告、文件、证件、影视、商标、广告、牌匾、地图以及出版物等方面使用的地名，均应当以正式公布的标准地名（包括规范化译名）为准。
明确要求的主语或事项与履行记录
-/
def check_be39493878b4_17 : Rule :=
  ⟨"机关、部队、团体、企业、事业单位的公告、文件、证件、影视、商标、广告、牌匾、地图以及出版物等方面使用的地名，均", .subject, "应当以正式公布的标准地名（包括规范化译名）为准"⟩
theorem rule_be39493878b4_17 (e : Evidence) :
    review check_be39493878b4_17 e = .supports ↔ e.scope check_be39493878b4_17.lead = .yes ∧
      e.subject check_be39493878b4_17.lead = .yes ∧ frameMatches check_be39493878b4_17 e = .yes ∧ e.excepted = .no ∧
      found check_be39493878b4_17 e true = true ∧ found check_be39493878b4_17 e false = false :=
  support_iff check_be39493878b4_17 e
example : tests check_be39493878b4_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《包头市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600ac182a0e61
原文节选
第二十七条（节选）　科普工作者的科普著作、论文和其他优秀科普成果应当作为评聘专业技术职称职务的依据之一。
明确要求的主语或事项与履行记录
-/
def check_db1eac3e8e24_27 : Rule :=
  ⟨"科普工作者的科普著作、论文和其他优秀科普成果", .subject, "应当作为评聘专业技术职称职务的依据之一"⟩
theorem rule_db1eac3e8e24_27 (e : Evidence) :
    review check_db1eac3e8e24_27 e = .supports ↔ e.scope check_db1eac3e8e24_27.lead = .yes ∧
      e.subject check_db1eac3e8e24_27.lead = .yes ∧ frameMatches check_db1eac3e8e24_27 e = .yes ∧ e.excepted = .no ∧
      found check_db1eac3e8e24_27 e true = true ∧ found check_db1eac3e8e24_27 e false = false :=
  support_iff check_db1eac3e8e24_27 e
example : tests check_db1eac3e8e24_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
