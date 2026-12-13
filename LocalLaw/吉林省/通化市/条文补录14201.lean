import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《通化市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a78b8f863dc
原文节选
第二十一条（节选）　违反本办法第十一条第一款规定，利用网络制作、复制、发布和传播虚假信息扰乱经济秩序和社会秩序，或者侵害他人名誉、隐私和其他合法权益构成犯罪的，依法追究刑事责任；尚不构成犯罪的，由有关主管部门依照有关法律、行政法规的规定处罚。
追责前提及认定核对
-/
def check_c0d975ff62b2_21 : Rule :=
  ⟨"违反本办法第十一条第一款规定，利用网络制作、复制、发布和传播虚假信息扰乱经济秩序和社会秩序，或者侵害他人名誉、隐私和其他合法权益构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_c0d975ff62b2_21 (e : Evidence) :
    inspectCase check_c0d975ff62b2_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c0d975ff62b2_21.situation = .yes ∧ e.responseScope check_c0d975ff62b2_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c0d975ff62b2_21.branch e = .yes ∧
    e.record check_c0d975ff62b2_21.branch check_c0d975ff62b2_21.response = .yes :=
  documented_iff check_c0d975ff62b2_21 e
example : tests check_c0d975ff62b2_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《通化市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a78b8f863dc
原文节选
第二十七条（节选）　网信部门和有关部门的工作人员在网络虚假信息治理中玩忽职守、滥用职权、徇私舞弊，尚未构成犯罪的，依法给予处分。
处分对象及认定核对
-/
def check_c0d975ff62b2_27 : Rule :=
  ⟨"网信部门和有关部门的工作人员在网络虚假信息治理中玩忽职守、滥用职权、徇私舞弊，尚未构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_c0d975ff62b2_27 (e : Evidence) :
    inspectCase check_c0d975ff62b2_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c0d975ff62b2_27.situation = .yes ∧ e.responseScope check_c0d975ff62b2_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c0d975ff62b2_27.branch e = .yes ∧
    e.record check_c0d975ff62b2_27.branch check_c0d975ff62b2_27.response = .yes :=
  documented_iff check_c0d975ff62b2_27 e
example : tests check_c0d975ff62b2_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
