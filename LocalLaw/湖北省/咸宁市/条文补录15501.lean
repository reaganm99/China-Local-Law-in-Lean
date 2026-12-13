import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文节选
第五十一条（节选）　拒不驶离的，由公安机关、城市管理执法部门处一百元罚款，可以将机动车拖移至指定地点并告知当事人。
明示条件分句·处罚条件及认定核对
-/
def check_750efd66a66d_51 : Rule :=
  ⟨"拒不驶离的", "由公安机关、城市管理执法部门处一百元罚款，可以将机动车拖移至指定地点并告知当事人", .impose⟩
theorem rule_750efd66a66d_51 (e : Evidence) :
    inspectCase check_750efd66a66d_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_750efd66a66d_51.situation = .yes ∧ e.responseScope check_750efd66a66d_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_750efd66a66d_51.branch e = .yes ∧
    e.record check_750efd66a66d_51.branch check_750efd66a66d_51.response = .yes :=
  documented_iff check_750efd66a66d_51 e
example : tests check_750efd66a66d_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第五十条（节选）　违反本条例第十一条第六项规定，驾驶车辆行经路口、人行横道和积水、泥泞、易产生扬尘的路段时未减速行驶，或者遇行人正在通过时未停车让行的，由公安机关处警告或者一百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_fadb820f5d6d_50 : Rule :=
  ⟨"违反本条例第十一条第六项规定，驾驶车辆行经路口、人行横道和积水、泥泞、易产生扬尘的路段时未减速行驶，或者遇行人正在通过时未停车让行的", "由公安机关处警告或者一百元罚款", .impose⟩
theorem rule_fadb820f5d6d_50 (e : Evidence) :
    inspectCase check_fadb820f5d6d_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fadb820f5d6d_50.situation = .yes ∧ e.responseScope check_fadb820f5d6d_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fadb820f5d6d_50.branch e = .yes ∧
    e.record check_fadb820f5d6d_50.branch check_fadb820f5d6d_50.response = .yes :=
  documented_iff check_fadb820f5d6d_50 e
example : tests check_fadb820f5d6d_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
