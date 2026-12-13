import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《鸡西市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d
原文节选
第三十六条（节选）　法律、法规对养犬管理另有规定的，依照其规定。
另有规定援引核对
-/
def check_703164445cdc_36 : Rule :=
  ⟨"", "法律、法规对养犬管理另有规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_703164445cdc_36 (e : Evidence) :
    review check_703164445cdc_36 e = branch check_703164445cdc_36 ↔ matched check_703164445cdc_36 e :=
  branch_iff check_703164445cdc_36 e
example : tests check_703164445cdc_36 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《鸡西市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143a0c8531379
原文节选
第十五条（节选）　违反本条例规定的其他行为，法律法规已有规定的，适用其规定。
另有规定援引核对
-/
def check_9d5192c0df9d_15 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律法规已有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_9d5192c0df9d_15 (e : Evidence) :
    review check_9d5192c0df9d_15 e = branch check_9d5192c0df9d_15 ↔ matched check_9d5192c0df9d_15 e :=
  branch_iff check_9d5192c0df9d_15 e
example : tests check_9d5192c0df9d_15 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
