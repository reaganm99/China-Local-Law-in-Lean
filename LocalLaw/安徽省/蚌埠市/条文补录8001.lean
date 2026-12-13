import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《蚌埠市促进智能传感产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4546f07e7c9d
原文节选
第十九条（节选）　法律、行政法规另有规定的，从其规定。
另有规定援引核对
-/
def check_7617de8bee8e_19 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_7617de8bee8e_19 (e : Evidence) :
    review check_7617de8bee8e_19 e = branch check_7617de8bee8e_19 ↔ matched check_7617de8bee8e_19 e :=
  branch_iff check_7617de8bee8e_19 e
example : tests check_7617de8bee8e_19 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
原文节选
第十三条（节选）　当事人另有约定的，从其约定。
另有约定援引核对
-/
def check_ec22b26bd359_13 : Rule :=
  ⟨"", "当事人另有约定", "的，从其约定", .agreement, [], true⟩
theorem rule_ec22b26bd359_13 (e : Evidence) :
    review check_ec22b26bd359_13 e = branch check_ec22b26bd359_13 ↔ matched check_ec22b26bd359_13 e :=
  branch_iff check_ec22b26bd359_13 e
example : tests check_ec22b26bd359_13 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
