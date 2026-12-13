import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《海口市湾长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dece86b434c0f
原文节选
第二条（节选）　本市行政区域内的海湾管理保护全面实施湾长制。
专门事项的工作原则与地方行动
-/
def check_cf4085c03796_2 : Rule :=
  ⟨"本市行政区域内的海湾管理", ["保护"], "全面实施湾长制"⟩
theorem rule_cf4085c03796_2 (e : Evidence) (f : String → Fact) :
    ((review check_cf4085c03796_2 e).1 = .recorded ↔
      check_cf4085c03796_2.verbs ≠ [] ∧ e.scope check_cf4085c03796_2.context = .yes ∧
      e.sameSubject check_cf4085c03796_2.subject = .yes ∧
      ∀ v ∈ check_cf4085c03796_2.verbs, e.measure v check_cf4085c03796_2.subject = .yes) ∧
    review check_cf4085c03796_2 {e with outcome := f} = ((review check_cf4085c03796_2 e).1, f check_cf4085c03796_2.subject) :=
  ⟨recorded_iff check_cf4085c03796_2 e, outcome_independent check_cf4085c03796_2 e f⟩
example : tests check_cf4085c03796_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第六条（节选）　市、区科学技术行政主管部门负责制定本行政区域科普工作规划和年度计划并组织实施，检查、督促科普工作，会同有关部门研究、解决科普工作中的重大问题，推动科普工作有关法律法规和相关政策措施的贯彻落实。
专门事项的工作原则与地方行动
-/
def check_beea3571e9a6_6 : Rule :=
  ⟨"市、区科学技术行政主管部门负责", ["制定"], "本行政区域科普工作规划和年度计划并组织实施，检查、督促科普工作，会同有关部门研究、解决科普工作中的重大问题，推动科普工作有关法律法规和相关政策措施的贯彻落实"⟩
theorem rule_beea3571e9a6_6 (e : Evidence) (f : String → Fact) :
    ((review check_beea3571e9a6_6 e).1 = .recorded ↔
      check_beea3571e9a6_6.verbs ≠ [] ∧ e.scope check_beea3571e9a6_6.context = .yes ∧
      e.sameSubject check_beea3571e9a6_6.subject = .yes ∧
      ∀ v ∈ check_beea3571e9a6_6.verbs, e.measure v check_beea3571e9a6_6.subject = .yes) ∧
    review check_beea3571e9a6_6 {e with outcome := f} = ((review check_beea3571e9a6_6 e).1, f check_beea3571e9a6_6.subject) :=
  ⟨recorded_iff check_beea3571e9a6_6 e, outcome_independent check_beea3571e9a6_6 e f⟩
example : tests check_beea3571e9a6_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
