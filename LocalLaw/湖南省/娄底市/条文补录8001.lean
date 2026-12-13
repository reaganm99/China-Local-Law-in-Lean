import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《娄底市仙女寨区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4a6e681a20bc
原文节选
第二十九条（节选）　本条例未规定处罚的违法行为，法律法规有规定的，从其规定。
另有规定援引核对
-/
def check_4f09f67f024d_29 : Rule :=
  ⟨"本条例未规定处罚的违法行为，", "法律法规有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_4f09f67f024d_29 (e : Evidence) :
    review check_4f09f67f024d_29 e = branch check_4f09f67f024d_29 ↔ matched check_4f09f67f024d_29 e :=
  branch_iff check_4f09f67f024d_29 e
example : tests check_4f09f67f024d_29 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《娄底市孙水河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
原文节选
第四十八条（节选）　本条例未规定处罚的其他违法行为，法律法规有规定的，从其规定。
另有规定援引核对
-/
def check_eda45f650239_48 : Rule :=
  ⟨"本条例未规定处罚的其他违法行为，", "法律法规有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_eda45f650239_48 (e : Evidence) :
    review check_eda45f650239_48 e = branch check_eda45f650239_48 ↔ matched check_eda45f650239_48 e :=
  branch_iff check_eda45f650239_48 e
example : tests check_eda45f650239_48 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
原文节选
第四十五条（节选）　本条例未规定处罚的其他违法行为，法律法规有规定的，从其规定。
另有规定援引核对
-/
def check_b65071f4cc50_45 : Rule :=
  ⟨"本条例未规定处罚的其他违法行为，", "法律法规有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_b65071f4cc50_45 (e : Evidence) :
    review check_b65071f4cc50_45 e = branch check_b65071f4cc50_45 ↔ matched check_b65071f4cc50_45 e :=
  branch_iff check_b65071f4cc50_45 e
example : tests check_b65071f4cc50_45 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
