import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《淮北市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d
原文节选
第三十条（节选）　违反本条例第十条规定，有第一项、第二项、第三项、第四项、第五项行为的，由公安机关交通管理部门依据有关道路交通安全法律、法规的规定予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_b46706248e9c_30 : Rule :=
  ⟨"违反本条例第十条规定，有第一项、第二项、第三项、第四项、第五项行为的", "由公安机关交通管理部门依据有关道路交通安全法律、法规的规定予以处罚", .impose⟩
theorem rule_b46706248e9c_30 (e : Evidence) :
    inspectCase check_b46706248e9c_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b46706248e9c_30.situation = .yes ∧ e.responseScope check_b46706248e9c_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b46706248e9c_30.branch e = .yes ∧
    e.record check_b46706248e9c_30.branch check_b46706248e9c_30.response = .yes :=
  documented_iff check_b46706248e9c_30 e
example : tests check_b46706248e9c_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《淮北市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b60f4248d00f9
原文节选
第二十一条（节选）　违反本条例第八条第二款规定，驾驶拼装、加装、改装的非机动车上道路行驶的，由公安机关交通管理部门责令改正，对驾驶人处警告或者五十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_b6fb4ffae0f5_21 : Rule :=
  ⟨"违反本条例第八条第二款规定，驾驶拼装、加装、改装的非机动车上道路行驶的", "由公安机关交通管理部门责令改正，对驾驶人处警告或者五十元罚款", .impose⟩
theorem rule_b6fb4ffae0f5_21 (e : Evidence) :
    inspectCase check_b6fb4ffae0f5_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b6fb4ffae0f5_21.situation = .yes ∧ e.responseScope check_b6fb4ffae0f5_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b6fb4ffae0f5_21.branch e = .yes ∧
    e.record check_b6fb4ffae0f5_21.branch check_b6fb4ffae0f5_21.response = .yes :=
  documented_iff check_b6fb4ffae0f5_21 e
example : tests check_b6fb4ffae0f5_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
