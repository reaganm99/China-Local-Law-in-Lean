import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第四十三条（节选）　鼓励应用新技术、新材料、新工艺、新设备进行污水处理，鼓励村民合理利用菜园、果园、花园就地消纳生活污水。
工作措施与目标分列核对
-/
def check_3599a8bb4526_43 : Rule :=
  ⟨"", ["鼓励"], "应用新技术、新材料、新工艺、新设备进行污水处理，鼓励村民合理利用菜园、果园、花园就地消纳生活污水"⟩
theorem rule_3599a8bb4526_43 (e : Evidence) (f : String → Fact) :
    ((review check_3599a8bb4526_43 e).1 = .recorded ↔
      check_3599a8bb4526_43.verbs ≠ [] ∧ e.scope check_3599a8bb4526_43.context = .yes ∧
      e.sameSubject check_3599a8bb4526_43.subject = .yes ∧
      ∀ v ∈ check_3599a8bb4526_43.verbs, e.measure v check_3599a8bb4526_43.subject = .yes) ∧
    review check_3599a8bb4526_43 {e with outcome := f} = ((review check_3599a8bb4526_43 e).1, f check_3599a8bb4526_43.subject) :=
  ⟨recorded_iff check_3599a8bb4526_43 e, outcome_independent check_3599a8bb4526_43 e f⟩
example : tests check_3599a8bb4526_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文节选
第二十四条（节选）　市人民政府和客家人口聚居地的县级人民政府及其相关部门加大国家通用语言文字推广力度，同时采取措施保护和传承客家方言。
工作措施与目标分列核对
-/
def check_c731c0733e39_24 : Rule :=
  ⟨"市人民政府和客家人口聚居地的县级人民政府及其相关部门", ["加大"], "国家通用语言文字推广力度，同时采取措施保护和传承客家方言"⟩
theorem rule_c731c0733e39_24 (e : Evidence) (f : String → Fact) :
    ((review check_c731c0733e39_24 e).1 = .recorded ↔
      check_c731c0733e39_24.verbs ≠ [] ∧ e.scope check_c731c0733e39_24.context = .yes ∧
      e.sameSubject check_c731c0733e39_24.subject = .yes ∧
      ∀ v ∈ check_c731c0733e39_24.verbs, e.measure v check_c731c0733e39_24.subject = .yes) ∧
    review check_c731c0733e39_24 {e with outcome := f} = ((review check_c731c0733e39_24 e).1, f check_c731c0733e39_24.subject) :=
  ⟨recorded_iff check_c731c0733e39_24 e, outcome_independent check_c731c0733e39_24 e f⟩
example : tests check_c731c0733e39_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
