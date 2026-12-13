import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第四十九条（节选）　用人单位违反有关财务、会计、统计的法律、法规和国家有关规定，伪造、变造、谎报、瞒报、隐匿、故意毁灭从业人员名册、工资发放表、财务会计帐册等资料，或者不设帐册，致使基本医疗保险费缴费基数无法确定的，除按有关法律、法规的规定对单位及其直接负责的主管人员和其他直接责任人员给予行政处罚、刑事处罚外，依照本条例第十二条的规定征缴。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_42f4603e0bfc_49 : Rule :=
  ⟨"用人单位违反有关财务、会计、统计的法律、法规和国家有关规定，伪造、变造、谎报、瞒报、隐匿、故意毁灭从业人员名册、工资发放表、财务会计帐册等资料，或者不设帐册，致使基本医疗保险费缴费基数无法确定的", "除按有关法律、法规的规定对单位及其直接负责的主管人员和其他直接责任人员给予行政处罚、刑事处罚外，依照本条例第十二条的规定征缴", .impose⟩
theorem rule_42f4603e0bfc_49 (e : Evidence) :
    inspectCase check_42f4603e0bfc_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_42f4603e0bfc_49.situation = .yes ∧ e.responseScope check_42f4603e0bfc_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_42f4603e0bfc_49.branch e = .yes ∧
    e.record check_42f4603e0bfc_49.branch check_42f4603e0bfc_49.response = .yes :=
  documented_iff check_42f4603e0bfc_49 e
example : tests check_42f4603e0bfc_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省城镇从业人员生育保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fdb23c0334d03
原文节选
第二十九条（节选）　用人单位伪造、变造、谎报、瞒报、隐匿、故意毁灭从业人员名册、工资发放表、财务会计帐册等资料，或者不设帐册的，致使生育保险费缴费基数无法确定的，除依法对单位及其直接负责的主管人员和其他直接责任人员给予相应处罚外，依照有关规定征缴生育保险费。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_fb8c9920aa3f_29 : Rule :=
  ⟨"用人单位伪造、变造、谎报、瞒报、隐匿、故意毁灭从业人员名册、工资发放表、财务会计帐册等资料，或者不设帐册的，致使生育保险费缴费基数无法确定的", "除依法对单位及其直接负责的主管人员和其他直接责任人员给予相应处罚外，依照有关规定征缴生育保险费", .impose⟩
theorem rule_fb8c9920aa3f_29 (e : Evidence) :
    inspectCase check_fb8c9920aa3f_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fb8c9920aa3f_29.situation = .yes ∧ e.responseScope check_fb8c9920aa3f_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fb8c9920aa3f_29.branch e = .yes ∧
    e.record check_fb8c9920aa3f_29.branch check_fb8c9920aa3f_29.response = .yes :=
  documented_iff check_fb8c9920aa3f_29 e
example : tests check_fb8c9920aa3f_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文节选
第三十五条（节选）　徇私舞弊、滥用职权或者玩忽职守构成犯罪的，依法追究刑事责任。
本项后果与明列前提下的追责前提及认定核对
-/
def check_8cd26a304bbc_35 : Rule :=
  ⟨"徇私舞弊、滥用职权或者玩忽职守构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_8cd26a304bbc_35 (e : Evidence) :
    inspectCase check_8cd26a304bbc_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8cd26a304bbc_35.situation = .yes ∧ e.responseScope check_8cd26a304bbc_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8cd26a304bbc_35.branch e = .yes ∧
    e.record check_8cd26a304bbc_35.branch check_8cd26a304bbc_35.response = .yes :=
  documented_iff check_8cd26a304bbc_35 e
example : tests check_8cd26a304bbc_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第六十四条（节选）　驾驶机动车有本条第一项至第四项规定行为之一的，给予警告；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_e83476478a4d_64 : Rule :=
  ⟨"驾驶机动车有本条第一项至第四项规定行为之一的", "给予警告", .impose⟩
theorem rule_e83476478a4d_64 (e : Evidence) :
    inspectCase check_e83476478a4d_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e83476478a4d_64.situation = .yes ∧ e.responseScope check_e83476478a4d_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e83476478a4d_64.branch e = .yes ∧
    e.record check_e83476478a4d_64.branch check_e83476478a4d_64.response = .yes :=
  documented_iff check_e83476478a4d_64 e
example : tests check_e83476478a4d_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
