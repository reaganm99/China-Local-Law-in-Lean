import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《黔西南布依族苗族自治州反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990985a72a5500
原文节选
第三条（节选）　反餐饮浪费坚持党委领导、政府主导，部门监管、行业自律，全民参与、共享共治原则。
制度和政策行动的记录与成效分核
-/
def check_5ecfb808a05d_3 : Rule :=
  ⟨"反餐饮浪费", ["坚持"], "党委领导、政府主导，部门监管、行业自律，全民参与、共享共治原则"⟩
theorem rule_5ecfb808a05d_3 (e : Evidence) (f : String → Fact) :
    ((review check_5ecfb808a05d_3 e).1 = .recorded ↔
      check_5ecfb808a05d_3.verbs ≠ [] ∧ e.scope check_5ecfb808a05d_3.context = .yes ∧
      e.sameSubject check_5ecfb808a05d_3.subject = .yes ∧
      ∀ v ∈ check_5ecfb808a05d_3.verbs, e.measure v check_5ecfb808a05d_3.subject = .yes) ∧
    review check_5ecfb808a05d_3 {e with outcome := f} = ((review check_5ecfb808a05d_3 e).1, f check_5ecfb808a05d_3.subject) :=
  ⟨recorded_iff check_5ecfb808a05d_3 e, outcome_independent check_5ecfb808a05d_3 e f⟩
example : tests check_5ecfb808a05d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黔西南布依族苗族自治州古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282193a8635e
原文节选
第十二条（节选）　地域分布特色突出、植物学特征显明的野生茶树、树龄在100年以上的栽培型茶树实行重点保护，建立重点保护档案，设立重点保护标志。
制度和政策行动的记录与成效分核
-/
def check_6ef9ae6f3ce0_12 : Rule :=
  ⟨"地域分布特色突出、植物学特征显明的野生茶树、树龄在100年以上的栽培型茶树", ["实行"], "重点保护，建立重点保护档案，设立重点保护标志"⟩
theorem rule_6ef9ae6f3ce0_12 (e : Evidence) (f : String → Fact) :
    ((review check_6ef9ae6f3ce0_12 e).1 = .recorded ↔
      check_6ef9ae6f3ce0_12.verbs ≠ [] ∧ e.scope check_6ef9ae6f3ce0_12.context = .yes ∧
      e.sameSubject check_6ef9ae6f3ce0_12.subject = .yes ∧
      ∀ v ∈ check_6ef9ae6f3ce0_12.verbs, e.measure v check_6ef9ae6f3ce0_12.subject = .yes) ∧
    review check_6ef9ae6f3ce0_12 {e with outcome := f} = ((review check_6ef9ae6f3ce0_12 e).1, f check_6ef9ae6f3ce0_12.subject) :=
  ⟨recorded_iff check_6ef9ae6f3ce0_12 e, outcome_independent check_6ef9ae6f3ce0_12 e f⟩
example : tests check_6ef9ae6f3ce0_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
