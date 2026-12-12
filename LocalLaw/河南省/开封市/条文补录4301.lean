import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文节选
第三十五条（节选）　禁止下列损害城市绿化及其设施的行为：（一）擅自采摘花果；（二）在城市绿地内倾倒垃圾、污水，堆放杂物，取土，停放车辆；（三）填封树坑、在树上钉钉、刻划、拴铁丝、敷设灯具；（四）在城市绿地内擅自搭建建筑物、构筑物；（五）剥刮树皮，挖掘、损毁花木、绿篱、草坪；（六）损坏树木支架、栏杆、花坛、座椅、建筑小品、给排水等绿化设施;（七）其他损坏城市绿化及其设施的行为。
逐项禁令核对
-/
def check_025ff1eca78b_35 : Rule := ⟨.prohibition, "禁止下列损害城市绿化及其设施的行为：", ["擅自采摘花果", "在城市绿地内倾倒垃圾、污水，堆放杂物，取土，停放车辆", "填封树坑、在树上钉钉、刻划、拴铁丝、敷设灯具", "在城市绿地内擅自搭建建筑物、构筑物", "剥刮树皮，挖掘、损毁花木、绿篱、草坪", "损坏树木支架、栏杆、花坛、座椅、建筑小品、给排水等绿化设施", "其他损坏城市绿化及其设施的行为"]⟩
theorem rule_025ff1eca78b_35 (e : Evidence) (k : Nat) (s : String) (h : check_025ff1eca78b_35.items[k]? = some s) :
    (review check_025ff1eca78b_35 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_025ff1eca78b_35 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_025ff1eca78b_35 e k s h, applicable check_025ff1eca78b_35 e k s h⟩
example : probes check_025ff1eca78b_35 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
