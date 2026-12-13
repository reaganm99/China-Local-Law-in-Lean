import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文节选
第四十三条（节选）　违反本条例规定的行为，有关法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_49cd2bc0ffd3_43 : Rule :=
  ⟨"违反本条例规定的行为，", "有关法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_49cd2bc0ffd3_43 (e : Evidence) :
    review check_49cd2bc0ffd3_43 e = branch check_49cd2bc0ffd3_43 ↔ matched check_49cd2bc0ffd3_43 e :=
  branch_iff check_49cd2bc0ffd3_43 e
example : tests check_49cd2bc0ffd3_43 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《滁州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
原文节选
第三十七条（节选）　违反本条例规定的行为，有关法律、法规已有行政处罚规定的，适用其规定。
另有规定援引核对
-/
def check_ad7f44e6dc70_37 : Rule :=
  ⟨"违反本条例规定的行为，", "有关法律、法规已有行政处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_ad7f44e6dc70_37 (e : Evidence) :
    review check_ad7f44e6dc70_37 e = branch check_ad7f44e6dc70_37 ↔ matched check_ad7f44e6dc70_37 e :=
  branch_iff check_ad7f44e6dc70_37 e
example : tests check_ad7f44e6dc70_37 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
