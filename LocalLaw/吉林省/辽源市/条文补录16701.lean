import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《辽源市梅花鹿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8dbcdd91140
原文节选
第二十一条（节选）　鼓励行业协会、药品企业、科研院所开展梅花鹿药用功能和机理研究，支持梅花鹿医药健康产品开发。
地方行动与政策成效分开记录
-/
def check_4376fc22870e_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "行业协会、药品企业、科研院所开展梅花鹿药用功能和机理研究，支持梅花鹿医药健康产品开发"⟩
theorem rule_4376fc22870e_21 (e : Evidence) (f : String → Fact) :
    ((review check_4376fc22870e_21 e).1 = .recorded ↔
      check_4376fc22870e_21.verbs ≠ [] ∧ e.scope check_4376fc22870e_21.context = .yes ∧
      e.sameSubject check_4376fc22870e_21.subject = .yes ∧
      ∀ v ∈ check_4376fc22870e_21.verbs, e.measure v check_4376fc22870e_21.subject = .yes) ∧
    review check_4376fc22870e_21 {e with outcome := f} = ((review check_4376fc22870e_21 e).1, f check_4376fc22870e_21.subject) :=
  ⟨recorded_iff check_4376fc22870e_21 e, outcome_independent check_4376fc22870e_21 e f⟩
example : tests check_4376fc22870e_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
