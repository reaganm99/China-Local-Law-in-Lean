import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《江苏省基层卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018928ed0c49496a
原文节选
第五十七条（节选）　拒不改正的，对基层医疗卫生机构负责人和其他直接责任人员依法给予处分。
本项后果与明列前提下的处分对象及认定核对
-/
def check_cbe0ac9e59a3_57 : Rule :=
  ⟨"拒不改正的", "对基层医疗卫生机构负责人和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_cbe0ac9e59a3_57 (e : Evidence) :
    inspectCase check_cbe0ac9e59a3_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cbe0ac9e59a3_57.situation = .yes ∧ e.responseScope check_cbe0ac9e59a3_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cbe0ac9e59a3_57.branch e = .yes ∧
    e.record check_cbe0ac9e59a3_57.branch check_cbe0ac9e59a3_57.response = .yes :=
  documented_iff check_cbe0ac9e59a3_57 e
example : tests check_cbe0ac9e59a3_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第四十六条（节选）　弄虚作假骗取见义勇为人员奖励和保护的，经公安机关核实后，对不符合见义勇为人员条件的，撤销其见义勇为人员确认决定并予以公告，取消奖励和有关待遇，追回其所获奖金和其他补助，并依法追究有关单位和个人的法律责任。
本项后果与明列前提下的追责前提及认定核对
-/
def check_2e4bcff4c1f2_46 : Rule :=
  ⟨"弄虚作假骗取见义勇为人员奖励和保护的，经公安机关核实后，对不符合见义勇为人员条件的", "撤销其见义勇为人员确认决定并予以公告，取消奖励和有关待遇，追回其所获奖金和其他补助，并依法追究有关单位和个人的法律责任", .liability⟩
theorem rule_2e4bcff4c1f2_46 (e : Evidence) :
    inspectCase check_2e4bcff4c1f2_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2e4bcff4c1f2_46.situation = .yes ∧ e.responseScope check_2e4bcff4c1f2_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2e4bcff4c1f2_46.branch e = .yes ∧
    e.record check_2e4bcff4c1f2_46.branch check_2e4bcff4c1f2_46.response = .yes :=
  documented_iff check_2e4bcff4c1f2_46 e
example : tests check_2e4bcff4c1f2_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第四十七条（节选）　有违法所得的，没收违法所得。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_1c8035c2d78a_47 : Rule :=
  ⟨"有违法所得的", "没收违法所得", .impose⟩
theorem rule_1c8035c2d78a_47 (e : Evidence) :
    inspectCase check_1c8035c2d78a_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1c8035c2d78a_47.situation = .yes ∧ e.responseScope check_1c8035c2d78a_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1c8035c2d78a_47.branch e = .yes ∧
    e.record check_1c8035c2d78a_47.branch check_1c8035c2d78a_47.response = .yes :=
  documented_iff check_1c8035c2d78a_47 e
example : tests check_1c8035c2d78a_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第六十四条（节选）　违反本条例规定，有关行政管理部门的工作人员有下列行为之一的，依法给予处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_7995fee0d640_64 : Rule :=
  ⟨"违反本条例规定，有关行政管理部门的工作人员有下列行为之一的", "依法给予处分", .discipline⟩
theorem rule_7995fee0d640_64 (e : Evidence) :
    inspectCase check_7995fee0d640_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7995fee0d640_64.situation = .yes ∧ e.responseScope check_7995fee0d640_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7995fee0d640_64.branch e = .yes ∧
    e.record check_7995fee0d640_64.branch check_7995fee0d640_64.response = .yes :=
  documented_iff check_7995fee0d640_64 e
example : tests check_7995fee0d640_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第四十二条（节选）　邮件、快件被非法扣留的，邮政管理部门、公安机关应当督促扣件人及时放行邮件、快件，对违反治安管理的行为，由公安机关依法给予处罚。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_9bfbcb0f3f29_42 : Rule :=
  ⟨"邮件、快件被非法扣留的", "邮政管理部门、公安机关应当督促扣件人及时放行邮件、快件，对违反治安管理的行为，由公安机关依法给予处罚", .impose⟩
theorem rule_9bfbcb0f3f29_42 (e : Evidence) :
    inspectCase check_9bfbcb0f3f29_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9bfbcb0f3f29_42.situation = .yes ∧ e.responseScope check_9bfbcb0f3f29_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9bfbcb0f3f29_42.branch e = .yes ∧
    e.record check_9bfbcb0f3f29_42.branch check_9bfbcb0f3f29_42.response = .yes :=
  documented_iff check_9bfbcb0f3f29_42 e
example : tests check_9bfbcb0f3f29_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文节选
第四十八条（节选）　县级以上地方人民政府在食品小作坊和食品摊贩监督管理工作中未履行职责，本行政区域出现重大食品安全事故、造成严重社会影响的，或者隐瞒、谎报、缓报食品安全事故的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
本项后果与明列前提下的处分对象及认定核对
-/
def check_2a254412145f_48 : Rule :=
  ⟨"县级以上地方人民政府在食品小作坊和食品摊贩监督管理工作中未履行职责，本行政区域出现重大食品安全事故、造成严重社会影响的，或者隐瞒、谎报、缓报食品安全事故的", "对直接负责的主管人员和其他直接责任人员，依法给予处分", .discipline⟩
theorem rule_2a254412145f_48 (e : Evidence) :
    inspectCase check_2a254412145f_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2a254412145f_48.situation = .yes ∧ e.responseScope check_2a254412145f_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2a254412145f_48.branch e = .yes ∧
    e.record check_2a254412145f_48.branch check_2a254412145f_48.response = .yes :=
  documented_iff check_2a254412145f_48 e
example : tests check_2a254412145f_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第六十一条（节选）　违反本条例第二十九条第一款、第三十条第二款和第三款、第三十六条第二款规定，在高速公路上候车、行走或者乘车不按规定系安全带、在车辆行驶过程中站立，以及在收费站区行走、滞留的人员，由高速交警机构责令改正，并可以处以二十元罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_c88e4faede7c_61 : Rule :=
  ⟨"违反本条例第二十九条第一款、第三十条第二款和第三款、第三十六条第二款规定", "在高速公路上候车、行走或者乘车不按规定系安全带、在车辆行驶过程中站立，以及在收费站区行走、滞留的人员，由高速交警机构责令改正，并可以处以二十元罚款", .impose⟩
theorem rule_c88e4faede7c_61 (e : Evidence) :
    inspectCase check_c88e4faede7c_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c88e4faede7c_61.situation = .yes ∧ e.responseScope check_c88e4faede7c_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c88e4faede7c_61.branch e = .yes ∧
    e.record check_c88e4faede7c_61.branch check_c88e4faede7c_61.response = .yes :=
  documented_iff check_c88e4faede7c_61 e
example : tests check_c88e4faede7c_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
