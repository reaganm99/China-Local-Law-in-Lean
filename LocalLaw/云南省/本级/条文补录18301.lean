import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《云南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9b153189b
原文节选
第十六条（节选）　县级以上农业机械管理部门和乡（镇）农业机械管理服务站应根据市场需求建立健全相关的农业机械社会化服务体系，为农业机械使用者和农业劳动者提供有关服务。
单字义务词与主语或事项与履行记录
-/
def check_98bcad48424e_16 : Rule :=
  ⟨"县级以上农业机械管理部门和乡（镇）农业机械管理服务站", .subject, "应根据市场需求建立健全相关的农业机械社会化服务体系，为农业机械使用者和农业劳动者提供有关服务"⟩
theorem rule_98bcad48424e_16 (e : Evidence) :
    review check_98bcad48424e_16 e = .supports ↔ e.scope check_98bcad48424e_16.lead = .yes ∧
      e.subject check_98bcad48424e_16.lead = .yes ∧ frameMatches check_98bcad48424e_16 e = .yes ∧ e.excepted = .no ∧
      found check_98bcad48424e_16 e true = true ∧ found check_98bcad48424e_16 e false = false :=
  support_iff check_98bcad48424e_16 e
example : tests check_98bcad48424e_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第三十条（节选）　间歇性的精神病患者，应予以选民登记。
单字义务词与主语或事项与履行记录
-/
def check_dbd3652ddcc7_30 : Rule :=
  ⟨"间歇性的精神病患者，", .subject, "应予以选民登记"⟩
theorem rule_dbd3652ddcc7_30 (e : Evidence) :
    review check_dbd3652ddcc7_30 e = .supports ↔ e.scope check_dbd3652ddcc7_30.lead = .yes ∧
      e.subject check_dbd3652ddcc7_30.lead = .yes ∧ frameMatches check_dbd3652ddcc7_30 e = .yes ∧ e.excepted = .no ∧
      found check_dbd3652ddcc7_30 e true = true ∧ found check_dbd3652ddcc7_30 e false = false :=
  support_iff check_dbd3652ddcc7_30 e
example : tests check_dbd3652ddcc7_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f5804524625
原文节选
第十八条（节选）　承包租用国家或集体的荒山、荒地开发的，应将防治水土流失责任列入承包合同。
单字义务词与前件与履行记录
-/
def check_0ce113956418_18 : Rule :=
  ⟨"承包租用国家或集体的荒山、荒地开发的，", .condition, "应将防治水土流失责任列入承包合同"⟩
theorem rule_0ce113956418_18 (e : Evidence) :
    review check_0ce113956418_18 e = .supports ↔ e.scope check_0ce113956418_18.lead = .yes ∧
      e.subject check_0ce113956418_18.lead = .yes ∧ frameMatches check_0ce113956418_18 e = .yes ∧ e.excepted = .no ∧
      found check_0ce113956418_18 e true = true ∧ found check_0ce113956418_18 e false = false :=
  support_iff check_0ce113956418_18 e
example : tests check_0ce113956418_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

end LocalLaw.Supplement
