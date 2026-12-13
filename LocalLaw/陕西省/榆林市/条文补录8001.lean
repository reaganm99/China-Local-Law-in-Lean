import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文节选
第三十九条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，适用其规定。
另有规定援引核对
-/
def check_58291c31fa99_39 : Rule :=
  ⟨"违反本条例规定的行为，", "法律法规已有法律责任规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_58291c31fa99_39 (e : Evidence) :
    review check_58291c31fa99_39 e = branch check_58291c31fa99_39 ↔ matched check_58291c31fa99_39 e :=
  branch_iff check_58291c31fa99_39 e
example : tests check_58291c31fa99_39 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第六十九条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，适用其规定。
另有规定援引核对
-/
def check_4454751c6179_69 : Rule :=
  ⟨"违反本条例规定的行为，", "法律法规已有法律责任规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_4454751c6179_69 (e : Evidence) :
    review check_4454751c6179_69 e = branch check_4454751c6179_69 ↔ matched check_4454751c6179_69 e :=
  branch_iff check_4454751c6179_69 e
example : tests check_4454751c6179_69 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
