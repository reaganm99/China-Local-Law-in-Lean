import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
原文节选
第十二条（节选）　新建、改建、扩建的公共建筑、餐饮商业街区、居民住宅区等建设项目，以及实施旧城改造和城市更新项目，应当按照有关建设项目规划条件和审批的规划建设方案建设停车场。
主语或事项与履行记录
-/
def check_566527715ce2_12 : Rule :=
  ⟨"新建、改建、扩建的公共建筑、餐饮商业街区、居民住宅区等建设项目，以及实施旧城改造和城市更新项目，", .subject, "应当按照有关建设项目规划条件和审批的规划建设方案建设停车场"⟩
theorem rule_566527715ce2_12 (e : Evidence) :
    review check_566527715ce2_12 e = .supports ↔ e.scope check_566527715ce2_12.lead = .yes ∧
      e.subject check_566527715ce2_12.lead = .yes ∧ frameMatches check_566527715ce2_12 e = .yes ∧ e.excepted = .no ∧
      found check_566527715ce2_12 e true = true ∧ found check_566527715ce2_12 e false = false :=
  support_iff check_566527715ce2_12 e
example : tests check_566527715ce2_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
