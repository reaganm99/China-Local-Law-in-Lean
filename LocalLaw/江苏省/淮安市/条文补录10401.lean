import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
原文节选
第四十二条（节选）　鼓励和引导社会各界共同参与优化营商环境建设，支持、尊重创业创新创优者，打造具有区域竞争力的亲商安商的人文环境。
两项措施逐项核对
-/
def check_86e46b5115c1_42 : Rule :=
  ⟨"", ["鼓励", "引导"], "社会各界共同参与优化营商环境建设，支持、尊重创业创新创优者，打造具有区域竞争力的亲商安商的人文环境"⟩
theorem rule_86e46b5115c1_42 (e : Evidence) (f : String → Fact) :
    ((review check_86e46b5115c1_42 e).1 = .recorded ↔
      check_86e46b5115c1_42.verbs ≠ [] ∧ e.scope check_86e46b5115c1_42.context = .yes ∧
      e.sameSubject check_86e46b5115c1_42.subject = .yes ∧
      ∀ v ∈ check_86e46b5115c1_42.verbs, e.measure v check_86e46b5115c1_42.subject = .yes) ∧
    review check_86e46b5115c1_42 {e with outcome := f} = ((review check_86e46b5115c1_42 e).1, f check_86e46b5115c1_42.subject) :=
  ⟨recorded_iff check_86e46b5115c1_42 e, outcome_independent check_86e46b5115c1_42 e f⟩
example : tests check_86e46b5115c1_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第四十七条（节选）　市人民代表大会及其常务委员会制定地方性法规，一般在审议通过的两个月前将草案及有关资料送省人民代表大会常务委员会征求意见。
工作措施与目标分列核对
-/
def check_979ba8366144_47 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["制定"], "地方性法规，一般在审议通过的两个月前将草案及有关资料送省人民代表大会常务委员会征求意见"⟩
theorem rule_979ba8366144_47 (e : Evidence) (f : String → Fact) :
    ((review check_979ba8366144_47 e).1 = .recorded ↔
      check_979ba8366144_47.verbs ≠ [] ∧ e.scope check_979ba8366144_47.context = .yes ∧
      e.sameSubject check_979ba8366144_47.subject = .yes ∧
      ∀ v ∈ check_979ba8366144_47.verbs, e.measure v check_979ba8366144_47.subject = .yes) ∧
    review check_979ba8366144_47 {e with outcome := f} = ((review check_979ba8366144_47 e).1, f check_979ba8366144_47.subject) :=
  ⟨recorded_iff check_979ba8366144_47 e, outcome_independent check_979ba8366144_47 e f⟩
example : tests check_979ba8366144_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淮安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843a8dd60803
原文节选
第二十八条（节选）　鼓励建筑垃圾产生和需求主体通过建筑垃圾服务管理信息平台调剂利用建筑垃圾。
工作措施与目标分列核对
-/
def check_34dc7f8cd778_28 : Rule :=
  ⟨"", ["鼓励"], "建筑垃圾产生和需求主体通过建筑垃圾服务管理信息平台调剂利用建筑垃圾"⟩
theorem rule_34dc7f8cd778_28 (e : Evidence) (f : String → Fact) :
    ((review check_34dc7f8cd778_28 e).1 = .recorded ↔
      check_34dc7f8cd778_28.verbs ≠ [] ∧ e.scope check_34dc7f8cd778_28.context = .yes ∧
      e.sameSubject check_34dc7f8cd778_28.subject = .yes ∧
      ∀ v ∈ check_34dc7f8cd778_28.verbs, e.measure v check_34dc7f8cd778_28.subject = .yes) ∧
    review check_34dc7f8cd778_28 {e with outcome := f} = ((review check_34dc7f8cd778_28 e).1, f check_34dc7f8cd778_28.subject) :=
  ⟨recorded_iff check_34dc7f8cd778_28 e, outcome_independent check_34dc7f8cd778_28 e f⟩
example : tests check_34dc7f8cd778_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
