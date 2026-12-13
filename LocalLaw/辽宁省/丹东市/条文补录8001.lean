import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《丹东市气象灾害防御与气候资源保护开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c
原文节选
第三十三条（节选）　违反本条例规定的行为，有关法律、法规已有处罚规定的，依照其规定。
另有规定援引核对
-/
def check_a57559c58517_33 : Rule :=
  ⟨"违反本条例规定的行为，", "有关法律、法规已有处罚规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_a57559c58517_33 (e : Evidence) :
    review check_a57559c58517_33 e = branch check_a57559c58517_33 ↔ matched check_a57559c58517_33 e :=
  branch_iff check_a57559c58517_33 e
example : tests check_a57559c58517_33 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《丹东市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa593879971a0
原文节选
第十七条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_c4f8dae6f95c_17 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_c4f8dae6f95c_17 (e : Evidence) :
    review check_c4f8dae6f95c_17 e = branch check_c4f8dae6f95c_17 ↔ matched check_c4f8dae6f95c_17 e :=
  branch_iff check_c4f8dae6f95c_17 e
example : tests check_c4f8dae6f95c_17 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
