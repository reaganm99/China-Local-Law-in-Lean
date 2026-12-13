import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《十堰市社会保障卡一卡通服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a6a03602784
原文节选
第二条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_60a17cdb9197_2 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_60a17cdb9197_2 (e : Evidence) :
    review check_60a17cdb9197_2 e = branch check_60a17cdb9197_2 ↔ matched check_60a17cdb9197_2 e :=
  branch_iff check_60a17cdb9197_2 e
example : tests check_60a17cdb9197_2 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《十堰市社会保障卡一卡通服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a6a03602784
原文节选
第十八条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_60a17cdb9197_18 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_60a17cdb9197_18 (e : Evidence) :
    review check_60a17cdb9197_18 e = branch check_60a17cdb9197_18 ↔ matched check_60a17cdb9197_18 e :=
  branch_iff check_60a17cdb9197_18 e
example : tests check_60a17cdb9197_18 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
