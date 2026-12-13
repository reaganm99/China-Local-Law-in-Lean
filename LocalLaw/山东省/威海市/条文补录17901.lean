import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第三十一条（节选）　借力区域全面经济伙伴关系协定、中韩自贸协定等多边双边经贸关系协定，深度开拓国际贸易市场，完善具有双向开放特征的国际经济和产业体系，构建联结国际国内双循环的区域性国际贸易中心。
制度和政策行动的记录与成效分核
-/
def check_7ab13944d29f_31 : Rule :=
  ⟨"借力区域全面经济伙伴关系协定、中韩自贸协定等多边双边经贸关系协定，深度开拓国际贸易市场，", ["完善"], "具有双向开放特征的国际经济和产业体系，构建联结国际国内双循环的区域性国际贸易中心"⟩
theorem rule_7ab13944d29f_31 (e : Evidence) (f : String → Fact) :
    ((review check_7ab13944d29f_31 e).1 = .recorded ↔
      check_7ab13944d29f_31.verbs ≠ [] ∧ e.scope check_7ab13944d29f_31.context = .yes ∧
      e.sameSubject check_7ab13944d29f_31.subject = .yes ∧
      ∀ v ∈ check_7ab13944d29f_31.verbs, e.measure v check_7ab13944d29f_31.subject = .yes) ∧
    review check_7ab13944d29f_31 {e with outcome := f} = ((review check_7ab13944d29f_31 e).1, f check_7ab13944d29f_31.subject) :=
  ⟨recorded_iff check_7ab13944d29f_31 e, outcome_independent check_7ab13944d29f_31 e f⟩
example : tests check_7ab13944d29f_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第十三条（节选）　节约资源，鼓励使用节能、节水、废物再生利用产品，分类投放、收集生活垃圾。
制度和政策行动的记录与成效分核
-/
def check_7605d4e0e6dc_13 : Rule :=
  ⟨"节约资源，", ["鼓励"], "使用节能、节水、废物再生利用产品，分类投放、收集生活垃圾"⟩
theorem rule_7605d4e0e6dc_13 (e : Evidence) (f : String → Fact) :
    ((review check_7605d4e0e6dc_13 e).1 = .recorded ↔
      check_7605d4e0e6dc_13.verbs ≠ [] ∧ e.scope check_7605d4e0e6dc_13.context = .yes ∧
      e.sameSubject check_7605d4e0e6dc_13.subject = .yes ∧
      ∀ v ∈ check_7605d4e0e6dc_13.verbs, e.measure v check_7605d4e0e6dc_13.subject = .yes) ∧
    review check_7605d4e0e6dc_13 {e with outcome := f} = ((review check_7605d4e0e6dc_13 e).1, f check_7605d4e0e6dc_13.subject) :=
  ⟨recorded_iff check_7605d4e0e6dc_13 e, outcome_independent check_7605d4e0e6dc_13 e f⟩
example : tests check_7605d4e0e6dc_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第十四条（节选）　城镇居民生活用水和具备条件的农村居民生活用水实行阶梯水价，非居民用水实行超计划、超定额累进加价。
制度和政策行动的记录与成效分核
-/
def check_96c2df1d4fe3_14 : Rule :=
  ⟨"城镇居民生活用水和具备条件的农村居民生活用水", ["实行"], "阶梯水价，非居民用水实行超计划、超定额累进加价"⟩
theorem rule_96c2df1d4fe3_14 (e : Evidence) (f : String → Fact) :
    ((review check_96c2df1d4fe3_14 e).1 = .recorded ↔
      check_96c2df1d4fe3_14.verbs ≠ [] ∧ e.scope check_96c2df1d4fe3_14.context = .yes ∧
      e.sameSubject check_96c2df1d4fe3_14.subject = .yes ∧
      ∀ v ∈ check_96c2df1d4fe3_14.verbs, e.measure v check_96c2df1d4fe3_14.subject = .yes) ∧
    review check_96c2df1d4fe3_14 {e with outcome := f} = ((review check_96c2df1d4fe3_14 e).1, f check_96c2df1d4fe3_14.subject) :=
  ⟨recorded_iff check_96c2df1d4fe3_14 e, outcome_independent check_96c2df1d4fe3_14 e f⟩
example : tests check_96c2df1d4fe3_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
