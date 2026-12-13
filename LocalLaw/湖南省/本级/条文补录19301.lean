import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《湖南省商品修理、更换、退货责任规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286977502812
原文节选
第二十三条（节选）　从事商品修理、更换、退货监督管理的国家工作人员徇私舞弊、玩忽职守、包庇经营者侵害消费者合法权益的，由其所在单位或者有关主管部门给予行政处分，情节严重、构成犯罪的，依法追究刑事责任。
本项后果与明列前提下的追责前提及认定核对
-/
def check_4ca434741c2d_23 : Rule :=
  ⟨"从事商品修理、更换、退货监督管理的国家工作人员徇私舞弊、玩忽职守、包庇经营者侵害消费者合法权益的，由其所在单位或者有关主管部门给予行政处分，情节严重、构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_4ca434741c2d_23 (e : Evidence) :
    inspectCase check_4ca434741c2d_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4ca434741c2d_23.situation = .yes ∧ e.responseScope check_4ca434741c2d_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4ca434741c2d_23.branch e = .yes ∧
    e.record check_4ca434741c2d_23.branch check_4ca434741c2d_23.response = .yes :=
  documented_iff check_4ca434741c2d_23 e
example : tests check_4ca434741c2d_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第六十七条（节选）　消防违法行为触犯刑律、构成犯罪的，依法追究刑事责任。
本项后果与明列前提下的追责前提及认定核对
-/
def check_043552042f00_67 : Rule :=
  ⟨"消防违法行为触犯刑律、构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_043552042f00_67 (e : Evidence) :
    inspectCase check_043552042f00_67 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_043552042f00_67.situation = .yes ∧ e.responseScope check_043552042f00_67.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_043552042f00_67.branch e = .yes ∧
    e.record check_043552042f00_67.branch check_043552042f00_67.response = .yes :=
  documented_iff check_043552042f00_67 e
example : tests check_043552042f00_67 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e92c2f00e3
原文节选
第二十六条（节选）　造成重大损失、构成犯罪的，依法追究刑事责任。
本项后果与明列前提下的追责前提及认定核对
-/
def check_fd41d37ee818_26 : Rule :=
  ⟨"造成重大损失、构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_fd41d37ee818_26 (e : Evidence) :
    inspectCase check_fd41d37ee818_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fd41d37ee818_26.situation = .yes ∧ e.responseScope check_fd41d37ee818_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fd41d37ee818_26.branch e = .yes ∧
    e.record check_fd41d37ee818_26.branch check_fd41d37ee818_26.response = .yes :=
  documented_iff check_fd41d37ee818_26 e
example : tests check_fd41d37ee818_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第六十条（节选）　运输单位的车辆有《道路交通安全法》第九十二条第一款、第二款规定的情形之一，经处罚不改的，对直接负责的主管人员处二千元罚款；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_bd2f37a387fe_60 : Rule :=
  ⟨"运输单位的车辆有《道路交通安全法》第九十二条第一款、第二款规定的情形之一，经处罚不改的", "对直接负责的主管人员处二千元罚款", .impose⟩
theorem rule_bd2f37a387fe_60 (e : Evidence) :
    inspectCase check_bd2f37a387fe_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bd2f37a387fe_60.situation = .yes ∧ e.responseScope check_bd2f37a387fe_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bd2f37a387fe_60.branch e = .yes ∧
    e.record check_bd2f37a387fe_60.branch check_bd2f37a387fe_60.response = .yes :=
  documented_iff check_bd2f37a387fe_60 e
example : tests check_bd2f37a387fe_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖南省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477feb0b3711
原文节选
第三十条（节选）　造成渔业资源损失的，依法给予赔偿。
本项后果与明列前提下的赔偿和致损归属核对
-/
def check_120c656d809b_30 : Rule :=
  ⟨"造成渔业资源损失的", "依法给予赔偿", .compensate⟩
theorem rule_120c656d809b_30 (e : Evidence) :
    inspectCase check_120c656d809b_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_120c656d809b_30.situation = .yes ∧ e.responseScope check_120c656d809b_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_120c656d809b_30.branch e = .yes ∧
    e.record check_120c656d809b_30.branch check_120c656d809b_30.response = .yes :=
  documented_iff check_120c656d809b_30 e
example : tests check_120c656d809b_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《湖南省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84ec580e309c
原文节选
第二十六条（节选）　气象主管机构、人民政府有关部门及其工作人员在防雷工作中有下列行为之一的，对直接负责的主管人员和其他直接责任人员给予行政处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_b42ffe59787e_26 : Rule :=
  ⟨"气象主管机构、人民政府有关部门及其工作人员在防雷工作中有下列行为之一的", "对直接负责的主管人员和其他直接责任人员给予行政处分", .discipline⟩
theorem rule_b42ffe59787e_26 (e : Evidence) :
    inspectCase check_b42ffe59787e_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b42ffe59787e_26.situation = .yes ∧ e.responseScope check_b42ffe59787e_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b42ffe59787e_26.branch e = .yes ∧
    e.record check_b42ffe59787e_26.branch check_b42ffe59787e_26.response = .yes :=
  documented_iff check_b42ffe59787e_26 e
example : tests check_b42ffe59787e_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
