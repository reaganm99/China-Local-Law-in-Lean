import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《齐齐哈尔市梅里斯达斡尔族区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818edf959b5
原文节选
第三十一条（节选）　梅里斯达斡尔族区应积极开展群众性体育活动和民族传统体育活动，不断提高体育运动水平，增强各民族公民的体质。
单字义务词与主语或事项与履行记录
-/
def check_9ebc8a4e6165_31 : Rule :=
  ⟨"梅里斯达斡尔族区", .subject, "应积极开展群众性体育活动和民族传统体育活动，不断提高体育运动水平，增强各民族公民的体质"⟩
theorem rule_9ebc8a4e6165_31 (e : Evidence) :
    review check_9ebc8a4e6165_31 e = .supports ↔ e.scope check_9ebc8a4e6165_31.lead = .yes ∧
      e.subject check_9ebc8a4e6165_31.lead = .yes ∧ frameMatches check_9ebc8a4e6165_31 e = .yes ∧ e.excepted = .no ∧
      found check_9ebc8a4e6165_31 e true = true ∧ found check_9ebc8a4e6165_31 e false = false :=
  support_iff check_9ebc8a4e6165_31 e
example : tests check_9ebc8a4e6165_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《齐齐哈尔市梅里斯达斡尔族区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818edf959b5
原文节选
第三十二条（节选）　市人民政府在卫生投入方面应给予适当照顾，每年投入一定数额的资金，改善医疗条件。
单字义务词与主语或事项与履行记录
-/
def check_9ebc8a4e6165_32 : Rule :=
  ⟨"市人民政府在卫生投入方面", .subject, "应给予适当照顾，每年投入一定数额的资金，改善医疗条件"⟩
theorem rule_9ebc8a4e6165_32 (e : Evidence) :
    review check_9ebc8a4e6165_32 e = .supports ↔ e.scope check_9ebc8a4e6165_32.lead = .yes ∧
      e.subject check_9ebc8a4e6165_32.lead = .yes ∧ frameMatches check_9ebc8a4e6165_32 e = .yes ∧ e.excepted = .no ∧
      found check_9ebc8a4e6165_32 e true = true ∧ found check_9ebc8a4e6165_32 e false = false :=
  support_iff check_9ebc8a4e6165_32 e
example : tests check_9ebc8a4e6165_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《齐齐哈尔市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a14d05b08
原文节选
第二条（节选）　凡本市区、县（市）政府所在城镇内的机关、团体、部队、企业事业单位、公民以及外国人，均须遵守本规定。
单字义务词与主语或事项与履行记录
-/
def check_4db21f02bdcc_2 : Rule :=
  ⟨"凡本市区、县（市）政府所在城镇内的机关、团体、部队、企业事业单位、公民以及外国人，均", .subject, "须遵守本规定"⟩
theorem rule_4db21f02bdcc_2 (e : Evidence) :
    review check_4db21f02bdcc_2 e = .supports ↔ e.scope check_4db21f02bdcc_2.lead = .yes ∧
      e.subject check_4db21f02bdcc_2.lead = .yes ∧ frameMatches check_4db21f02bdcc_2 e = .yes ∧ e.excepted = .no ∧
      found check_4db21f02bdcc_2 e true = true ∧ found check_4db21f02bdcc_2 e false = false :=
  support_iff check_4db21f02bdcc_2 e
example : tests check_4db21f02bdcc_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
