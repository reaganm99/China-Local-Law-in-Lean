import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第四十条（节选）　举办与非公有制经济组织、非公有制经济人士相关的培训，应当遵循自愿参加、自主选择的原则，不得强制或者变相强制参加，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_9fe79acee7f5_40 : Rule :=
  ⟨"举办与非公有制经济组织、非公有制经济人士相关的培训，应当遵循自愿参加、自主选择的原则，不得强制或者变相强制参加，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_9fe79acee7f5_40 (e : Evidence) :
    review check_9fe79acee7f5_40 e = branch check_9fe79acee7f5_40 ↔ matched check_9fe79acee7f5_40 e :=
  branch_iff check_9fe79acee7f5_40 e
example : tests check_9fe79acee7f5_40 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《温州市企业商业秘密保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a7ad2b109cc
原文节选
第十三条（节选）　本市行政区域内其他市场主体和高等院校、科研机构等的商业秘密保护活动，参照适用本规定，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_6d815f93018e_13 : Rule :=
  ⟨"本市行政区域内其他市场主体和高等院校、科研机构等的商业秘密保护活动，参照适用本规定，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_6d815f93018e_13 (e : Evidence) :
    review check_6d815f93018e_13 e = branch check_6d815f93018e_13 ↔ matched check_6d815f93018e_13 e :=
  branch_iff check_6d815f93018e_13 e
example : tests check_6d815f93018e_13 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《温州市民营企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2caf855a31cb
原文节选
第二条（节选）　本市行政区域内其他市场主体科技创新促进工作，参照适用本条例，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_d245458ab8c0_2 : Rule :=
  ⟨"本市行政区域内其他市场主体科技创新促进工作，参照适用本条例，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_d245458ab8c0_2 (e : Evidence) :
    review check_d245458ab8c0_2 e = branch check_d245458ab8c0_2 ↔ matched check_d245458ab8c0_2 e :=
  branch_iff check_d245458ab8c0_2 e
example : tests check_d245458ab8c0_2 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
