import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第五条（节选）　市人民代表大会实行民主集中制原则，应当充分发扬民主，集体行使职权。
主语或事项与履行记录
-/
def check_62d3c5eccecc_5 : Rule :=
  ⟨"市人民代表大会实行民主集中制原则，", .subject, "应当充分发扬民主，集体行使职权"⟩
theorem rule_62d3c5eccecc_5 (e : Evidence) :
    review check_62d3c5eccecc_5 e = .supports ↔ e.scope check_62d3c5eccecc_5.lead = .yes ∧
      e.subject check_62d3c5eccecc_5.lead = .yes ∧ frameMatches check_62d3c5eccecc_5 e = .yes ∧ e.excepted = .no ∧
      found check_62d3c5eccecc_5 e true = true ∧ found check_62d3c5eccecc_5 e false = false :=
  support_iff check_62d3c5eccecc_5 e
example : tests check_62d3c5eccecc_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第三十七条（节选）　主席团会议听取各项工作报告审议情况的汇报以及计划和预算审查结果的报告时，市人民政府领导人员及有关部门负责人、市中级人民法院院长、市人民检察院检察长，应当列席与其相关的主席团会议，听取意见，回答问题。
办理场合与履行记录
-/
def check_62d3c5eccecc_37 : Rule :=
  ⟨"主席团会议听取各项工作报告审议情况的汇报以及计划和预算审查结果的报告时，市人民政府领导人员及有关部门负责人、市中级人民法院院长、市人民检察院检察长，", .event, "应当列席与其相关的主席团会议，听取意见，回答问题"⟩
theorem rule_62d3c5eccecc_37 (e : Evidence) :
    review check_62d3c5eccecc_37 e = .supports ↔ e.scope check_62d3c5eccecc_37.lead = .yes ∧
      e.subject check_62d3c5eccecc_37.lead = .yes ∧ frameMatches check_62d3c5eccecc_37 e = .yes ∧ e.excepted = .no ∧
      found check_62d3c5eccecc_37 e true = true ∧ found check_62d3c5eccecc_37 e false = false :=
  support_iff check_62d3c5eccecc_37 e
example : tests check_62d3c5eccecc_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第六十一条（节选）　代表在市人民代表大会各种会议上发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_62d3c5eccecc_61 : Rule :=
  ⟨"代表在市人民代表大会各种会议上发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_62d3c5eccecc_61 (e : Evidence) :
    review check_62d3c5eccecc_61 e = .supports ↔ e.scope check_62d3c5eccecc_61.lead = .yes ∧
      e.subject check_62d3c5eccecc_61.lead = .yes ∧ frameMatches check_62d3c5eccecc_61 e = .yes ∧ e.excepted = .no ∧
      found check_62d3c5eccecc_61 e true = true ∧ found check_62d3c5eccecc_61 e false = false :=
  support_iff check_62d3c5eccecc_61 e
example : tests check_62d3c5eccecc_61 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第六十八条（节选）　市人民代表大会通过的地方性法规、决议、决定，发布的公告，以及地方性法规草案的说明、审议结果报告等，应当在市人民代表大会常务委员会公报和市人民代表大会常务委员会网站上刊载。
主语或事项与履行记录
-/
def check_62d3c5eccecc_68 : Rule :=
  ⟨"市人民代表大会通过的地方性法规、决议、决定，发布的公告，以及地方性法规草案的说明、审议结果报告等，", .subject, "应当在市人民代表大会常务委员会公报和市人民代表大会常务委员会网站上刊载"⟩
theorem rule_62d3c5eccecc_68 (e : Evidence) :
    review check_62d3c5eccecc_68 e = .supports ↔ e.scope check_62d3c5eccecc_68.lead = .yes ∧
      e.subject check_62d3c5eccecc_68.lead = .yes ∧ frameMatches check_62d3c5eccecc_68 e = .yes ∧ e.excepted = .no ∧
      found check_62d3c5eccecc_68 e true = true ∧ found check_62d3c5eccecc_68 e false = false :=
  support_iff check_62d3c5eccecc_68 e
example : tests check_62d3c5eccecc_68 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第三十三条（节选）　国有土地使用权需要分割转让的，原规划条件及经审定的修建性详细规划或者建设工程设计方案总平面图确定的道路、广场、公共绿地、市政公用设施、公共服务设施等建设项目，应当在分割转让合同中明确各受让方的实施责任。
前件与履行记录
-/
def check_afed4ad3c930_33 : Rule :=
  ⟨"国有土地使用权需要分割转让的，原规划条件及经审定的修建性详细规划或者建设工程设计方案总平面图确定的道路、广场、公共绿地、市政公用设施、公共服务设施等建设项目，", .condition, "应当在分割转让合同中明确各受让方的实施责任"⟩
theorem rule_afed4ad3c930_33 (e : Evidence) :
    review check_afed4ad3c930_33 e = .supports ↔ e.scope check_afed4ad3c930_33.lead = .yes ∧
      e.subject check_afed4ad3c930_33.lead = .yes ∧ frameMatches check_afed4ad3c930_33 e = .yes ∧ e.excepted = .no ∧
      found check_afed4ad3c930_33 e true = true ∧ found check_afed4ad3c930_33 e false = false :=
  support_iff check_afed4ad3c930_33 e
example : tests check_afed4ad3c930_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第三十六条（节选）　制定和实施城乡规划，应当突出丹东地区生态环境风貌和历史文化风貌的保护。
主语或事项与履行记录
-/
def check_afed4ad3c930_36 : Rule :=
  ⟨"制定和实施城乡规划，", .subject, "应当突出丹东地区生态环境风貌和历史文化风貌的保护"⟩
theorem rule_afed4ad3c930_36 (e : Evidence) :
    review check_afed4ad3c930_36 e = .supports ↔ e.scope check_afed4ad3c930_36.lead = .yes ∧
      e.subject check_afed4ad3c930_36.lead = .yes ∧ frameMatches check_afed4ad3c930_36 e = .yes ∧ e.excepted = .no ∧
      found check_afed4ad3c930_36 e true = true ∧ found check_afed4ad3c930_36 e false = false :=
  support_iff check_afed4ad3c930_36 e
example : tests check_afed4ad3c930_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第三十七条（节选）　规划区内的自然山体应当划分禁建区和限建区。
主语或事项与履行记录
-/
def check_afed4ad3c930_37 : Rule :=
  ⟨"规划区内的自然山体", .subject, "应当划分禁建区和限建区"⟩
theorem rule_afed4ad3c930_37 (e : Evidence) :
    review check_afed4ad3c930_37 e = .supports ↔ e.scope check_afed4ad3c930_37.lead = .yes ∧
      e.subject check_afed4ad3c930_37.lead = .yes ∧ frameMatches check_afed4ad3c930_37 e = .yes ∧ e.excepted = .no ∧
      found check_afed4ad3c930_37 e true = true ∧ found check_afed4ad3c930_37 e false = false :=
  support_iff check_afed4ad3c930_37 e
example : tests check_afed4ad3c930_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第四十四条（节选）　少数民族村庄规划建设应当从改善乡村人居环境实际出发，体现民族特色，因地制宜，循序渐进。
主语或事项与履行记录
-/
def check_afed4ad3c930_44 : Rule :=
  ⟨"少数民族村庄规划建设", .subject, "应当从改善乡村人居环境实际出发，体现民族特色，因地制宜，循序渐进"⟩
theorem rule_afed4ad3c930_44 (e : Evidence) :
    review check_afed4ad3c930_44 e = .supports ↔ e.scope check_afed4ad3c930_44.lead = .yes ∧
      e.subject check_afed4ad3c930_44.lead = .yes ∧ frameMatches check_afed4ad3c930_44 e = .yes ∧ e.excepted = .no ∧
      found check_afed4ad3c930_44 e true = true ∧ found check_afed4ad3c930_44 e false = false :=
  support_iff check_afed4ad3c930_44 e
example : tests check_afed4ad3c930_44 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《丹东市气象灾害防御与气候资源保护开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c
原文节选
第二十九条（节选）　市、县（市、区）人民政府，气象、农业农村、林业草原、文化旅游广电等部门应当发挥气候标志品牌、农产品品质评价作用，推动当地气候资源优势利用。
主语或事项与履行记录
-/
def check_a57559c58517_29 : Rule :=
  ⟨"市、县（市、区）人民政府，气象、农业农村、林业草原、文化旅游广电等部门", .subject, "应当发挥气候标志品牌、农产品品质评价作用，推动当地气候资源优势利用"⟩
theorem rule_a57559c58517_29 (e : Evidence) :
    review check_a57559c58517_29 e = .supports ↔ e.scope check_a57559c58517_29.lead = .yes ∧
      e.subject check_a57559c58517_29.lead = .yes ∧ frameMatches check_a57559c58517_29 e = .yes ∧ e.excepted = .no ∧
      found check_a57559c58517_29 e true = true ∧ found check_a57559c58517_29 e false = false :=
  support_iff check_a57559c58517_29 e
example : tests check_a57559c58517_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第八条（节选）　河道名录应当包括河道名称、起止点、河道长度以及水域面积、主要功能、日常管护单位等内容。
主语或事项与履行记录
-/
def check_094012389146_8 : Rule :=
  ⟨"河道名录", .subject, "应当包括河道名称、起止点、河道长度以及水域面积、主要功能、日常管护单位等内容"⟩
theorem rule_094012389146_8 (e : Evidence) :
    review check_094012389146_8 e = .supports ↔ e.scope check_094012389146_8.lead = .yes ∧
      e.subject check_094012389146_8.lead = .yes ∧ frameMatches check_094012389146_8 e = .yes ∧ e.excepted = .no ∧
      found check_094012389146_8 e true = true ∧ found check_094012389146_8 e false = false :=
  support_iff check_094012389146_8 e
example : tests check_094012389146_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
