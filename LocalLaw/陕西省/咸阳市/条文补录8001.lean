import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第十条（节选）　除法律、法规另有规定外，企业等市场经营主体有权自主决定加入或者退出行业协会、商会等社会组织，任何单位和个人不得干预。
另有规定例外核对
-/
def check_5ba6611f49a4_10 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，企业等市场经营主体有权自主决定加入或者退出行业协会、商会等社会组织，任何单位和个人不得干预", .law, [.regulation], false⟩
theorem rule_5ba6611f49a4_10 (e : Evidence) :
    review check_5ba6611f49a4_10 e = branch check_5ba6611f49a4_10 ↔ matched check_5ba6611f49a4_10 e :=
  branch_iff check_5ba6611f49a4_10 e
example : tests check_5ba6611f49a4_10 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第二十七条（节选）　除法律、法规另有规定外，有关部门不得拒绝共享数据。
另有规定例外核对
-/
def check_5ba6611f49a4_27 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，有关部门不得拒绝共享数据", .law, [.regulation], false⟩
theorem rule_5ba6611f49a4_27 (e : Evidence) :
    review check_5ba6611f49a4_27 e = branch check_5ba6611f49a4_27 ↔ matched check_5ba6611f49a4_27 e :=
  branch_iff check_5ba6611f49a4_27 e
example : tests check_5ba6611f49a4_27 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第三十三条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_5ba6611f49a4_33 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_5ba6611f49a4_33 (e : Evidence) :
    review check_5ba6611f49a4_33 e = branch check_5ba6611f49a4_33 ↔ matched check_5ba6611f49a4_33 e :=
  branch_iff check_5ba6611f49a4_33 e
example : tests check_5ba6611f49a4_33 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
