import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第五十九条（节选）　常务委员会工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_125278d274f5_59 : Rule :=
  ⟨"常务委员会工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_125278d274f5_59 (e : Evidence) (f : String → Fact) :
    ((review check_125278d274f5_59 e).1 = .recorded ↔
      check_125278d274f5_59.verbs ≠ [] ∧ e.scope check_125278d274f5_59.context = .yes ∧
      e.sameSubject check_125278d274f5_59.subject = .yes ∧
      ∀ v ∈ check_125278d274f5_59.verbs, e.measure v check_125278d274f5_59.subject = .yes) ∧
    review check_125278d274f5_59 {e with outcome := f} = ((review check_125278d274f5_59 e).1, f check_125278d274f5_59.subject) :=
  ⟨recorded_iff check_125278d274f5_59 e, outcome_independent check_125278d274f5_59 e f⟩
example : tests check_125278d274f5_59 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《遵义市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87b46b1a6730
原文节选
第十七条（节选）　鼓励不可移动红色文化遗存管理人与国家机关、社会团体、企业事业单位和其他组织建立共建共享机制，为开展红色文化教育等活动提供便利。
工作措施与目标分列核对
-/
def check_450d4ff73c7e_17 : Rule :=
  ⟨"", ["鼓励"], "不可移动红色文化遗存管理人与国家机关、社会团体、企业事业单位和其他组织建立共建共享机制，为开展红色文化教育等活动提供便利"⟩
theorem rule_450d4ff73c7e_17 (e : Evidence) (f : String → Fact) :
    ((review check_450d4ff73c7e_17 e).1 = .recorded ↔
      check_450d4ff73c7e_17.verbs ≠ [] ∧ e.scope check_450d4ff73c7e_17.context = .yes ∧
      e.sameSubject check_450d4ff73c7e_17.subject = .yes ∧
      ∀ v ∈ check_450d4ff73c7e_17.verbs, e.measure v check_450d4ff73c7e_17.subject = .yes) ∧
    review check_450d4ff73c7e_17 {e with outcome := f} = ((review check_450d4ff73c7e_17 e).1, f check_450d4ff73c7e_17.subject) :=
  ⟨recorded_iff check_450d4ff73c7e_17 e, outcome_independent check_450d4ff73c7e_17 e f⟩
example : tests check_450d4ff73c7e_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
