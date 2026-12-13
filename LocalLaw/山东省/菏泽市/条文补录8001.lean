import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文节选
第十五条（节选）　除国家另有规定外，城镇主要道路两侧的建筑物外，应当选用透景围墙、栅栏或者绿篱、花坛、草坪等作为分界；
另有规定例外核对
-/
def check_8a8b041c14cb_15 : Rule :=
  ⟨"除", "国家另有规定", "外，城镇主要道路两侧的建筑物外，应当选用透景围墙、栅栏或者绿篱、花坛、草坪等作为分界", .state, [], false⟩
theorem rule_8a8b041c14cb_15 (e : Evidence) :
    review check_8a8b041c14cb_15 e = branch check_8a8b041c14cb_15 ↔ matched check_8a8b041c14cb_15 e :=
  branch_iff check_8a8b041c14cb_15 e
example : tests check_8a8b041c14cb_15 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《菏泽市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c7bcc9600c00
原文节选
第二十四条（节选）　对传统医药、传统技艺、传统美术等非物质文化遗产项目的保护、保存，法律、法规已有规定的，适用其规定。
另有规定援引核对
-/
def check_051a3892848a_24 : Rule :=
  ⟨"对传统医药、传统技艺、传统美术等非物质文化遗产项目的保护、保存，", "法律、法规已有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_051a3892848a_24 (e : Evidence) :
    review check_051a3892848a_24 e = branch check_051a3892848a_24 ↔ matched check_051a3892848a_24 e :=
  branch_iff check_051a3892848a_24 e
example : tests check_051a3892848a_24 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
