import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第四十七条（节选）　环境卫生作业单位承揽的作业项目不得转包。
单项禁止记录核对
-/
def check_2b7615f24642_47 : Rule :=
  ⟨"环境卫生作业单位承揽的作业项目", ["不得转包"]⟩
theorem rule_2b7615f24642_47 (e : Evidence) :
    (review check_2b7615f24642_47 e = .noneOccurred ↔
      check_2b7615f24642_47.prohibitions ≠ [] ∧ e.scope check_2b7615f24642_47.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2b7615f24642_47.prohibitions, e.occurred s = .no) ∧
    (review check_2b7615f24642_47 e = .prohibitedSeen ↔
      check_2b7615f24642_47.prohibitions ≠ [] ∧ e.scope check_2b7615f24642_47.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2b7615f24642_47.prohibitions, e.occurred s = .yes) :=
  outcomes check_2b7615f24642_47 e
example : tests check_2b7615f24642_47 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第十八条（节选）　在工程建设过程中，管理设施与主体工程要同步实施，工程竣工前完成确权划界工作，管理设施不健全的工程不得投入使用。
单项禁止记录核对
-/
def check_f6018a5a9fe2_18 : Rule :=
  ⟨"在工程建设过程中，管理设施与主体工程要同步实施，工程竣工前完成确权划界工作，管理设施不健全的工程", ["不得投入使用"]⟩
theorem rule_f6018a5a9fe2_18 (e : Evidence) :
    (review check_f6018a5a9fe2_18 e = .noneOccurred ↔
      check_f6018a5a9fe2_18.prohibitions ≠ [] ∧ e.scope check_f6018a5a9fe2_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f6018a5a9fe2_18.prohibitions, e.occurred s = .no) ∧
    (review check_f6018a5a9fe2_18 e = .prohibitedSeen ↔
      check_f6018a5a9fe2_18.prohibitions ≠ [] ∧ e.scope check_f6018a5a9fe2_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f6018a5a9fe2_18.prohibitions, e.occurred s = .yes) :=
  outcomes check_f6018a5a9fe2_18 e
example : tests check_f6018a5a9fe2_18 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
