import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《黔南布依族苗族自治州校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c7277eb38f1
原文节选
第十六条（节选）　鼓励校外托管机构购买人身意外伤害等商业保险，提高校外托管机构风险防范能力。
地方行动与政策成效分开记录
-/
def check_058ec2872ee9_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "校外托管机构购买人身意外伤害等商业保险，提高校外托管机构风险防范能力"⟩
theorem rule_058ec2872ee9_16 (e : Evidence) (f : String → Fact) :
    ((review check_058ec2872ee9_16 e).1 = .recorded ↔
      check_058ec2872ee9_16.verbs ≠ [] ∧ e.scope check_058ec2872ee9_16.context = .yes ∧
      e.sameSubject check_058ec2872ee9_16.subject = .yes ∧
      ∀ v ∈ check_058ec2872ee9_16.verbs, e.measure v check_058ec2872ee9_16.subject = .yes) ∧
    review check_058ec2872ee9_16 {e with outcome := f} = ((review check_058ec2872ee9_16 e).1, f check_058ec2872ee9_16.subject) :=
  ⟨recorded_iff check_058ec2872ee9_16 e, outcome_independent check_058ec2872ee9_16 e f⟩
example : tests check_058ec2872ee9_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黔南布依族苗族自治州水书文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016730848443161b
原文节选
第十六条（节选）　鼓励高等学校、科研机构、社会组织和个人依法进行水书文化调查研究，开展水书文化学术交流活动。
地方行动与政策成效分开记录
-/
def check_73beec086c2f_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "高等学校、科研机构、社会组织和个人依法进行水书文化调查研究，开展水书文化学术交流活动"⟩
theorem rule_73beec086c2f_16 (e : Evidence) (f : String → Fact) :
    ((review check_73beec086c2f_16 e).1 = .recorded ↔
      check_73beec086c2f_16.verbs ≠ [] ∧ e.scope check_73beec086c2f_16.context = .yes ∧
      e.sameSubject check_73beec086c2f_16.subject = .yes ∧
      ∀ v ∈ check_73beec086c2f_16.verbs, e.measure v check_73beec086c2f_16.subject = .yes) ∧
    review check_73beec086c2f_16 {e with outcome := f} = ((review check_73beec086c2f_16 e).1, f check_73beec086c2f_16.subject) :=
  ⟨recorded_iff check_73beec086c2f_16 e, outcome_independent check_73beec086c2f_16 e f⟩
example : tests check_73beec086c2f_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
