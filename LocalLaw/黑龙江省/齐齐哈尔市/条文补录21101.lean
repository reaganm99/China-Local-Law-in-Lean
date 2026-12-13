import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
原文节选
第三条（节选）　常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益。
地方治理明确措施的记录
-/
def check_1d64eb3027bf_3 : Rule :=
  ⟨"常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，", ["保障"], "人民权益"⟩
theorem rule_1d64eb3027bf_3 (e : Evidence) (f : String → Fact) :
    ((review check_1d64eb3027bf_3 e).1 = .recorded ↔
      check_1d64eb3027bf_3.verbs ≠ [] ∧ e.scope check_1d64eb3027bf_3.context = .yes ∧
      e.sameSubject check_1d64eb3027bf_3.subject = .yes ∧
      ∀ v ∈ check_1d64eb3027bf_3.verbs, e.measure v check_1d64eb3027bf_3.subject = .yes) ∧
    review check_1d64eb3027bf_3 {e with outcome := f} = ((review check_1d64eb3027bf_3 e).1, f check_1d64eb3027bf_3.subject) :=
  ⟨recorded_iff check_1d64eb3027bf_3 e, outcome_independent check_1d64eb3027bf_3 e f⟩
example : tests check_1d64eb3027bf_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《齐齐哈尔市梅里斯达斡尔族区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818edf959b5
原文节选
第二十七条（节选）　梅里斯达斡尔族区依据法律和国家的教育方针，全面实施九年义务教育，发展基础教育、职业技术教育和成人教育。
地方治理明确措施的记录
-/
def check_9ebc8a4e6165_27 : Rule :=
  ⟨"梅里斯达斡尔族区依据法律和国家的教育方针，全面", ["实施"], "九年义务教育"⟩
theorem rule_9ebc8a4e6165_27 (e : Evidence) (f : String → Fact) :
    ((review check_9ebc8a4e6165_27 e).1 = .recorded ↔
      check_9ebc8a4e6165_27.verbs ≠ [] ∧ e.scope check_9ebc8a4e6165_27.context = .yes ∧
      e.sameSubject check_9ebc8a4e6165_27.subject = .yes ∧
      ∀ v ∈ check_9ebc8a4e6165_27.verbs, e.measure v check_9ebc8a4e6165_27.subject = .yes) ∧
    review check_9ebc8a4e6165_27 {e with outcome := f} = ((review check_9ebc8a4e6165_27 e).1, f check_9ebc8a4e6165_27.subject) :=
  ⟨recorded_iff check_9ebc8a4e6165_27 e, outcome_independent check_9ebc8a4e6165_27 e f⟩
example : tests check_9ebc8a4e6165_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
