import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文节选
第四十四条（节选）　国家机关工作人员违反本条例第三十二条第二款、第三十三条、第三十七条规定，有下列情形之一的，由有权机关依法给予处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_6a7ae0dcc4db_44 : Rule :=
  ⟨"国家机关工作人员违反本条例第三十二条第二款、第三十三条、第三十七条规定，有下列情形之一的", "由有权机关依法给予处分", .discipline⟩
theorem rule_6a7ae0dcc4db_44 (e : Evidence) :
    inspectCase check_6a7ae0dcc4db_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6a7ae0dcc4db_44.situation = .yes ∧ e.responseScope check_6a7ae0dcc4db_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6a7ae0dcc4db_44.branch e = .yes ∧
    e.record check_6a7ae0dcc4db_44.branch check_6a7ae0dcc4db_44.response = .yes :=
  documented_iff check_6a7ae0dcc4db_44 e
example : tests check_6a7ae0dcc4db_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fc20126210
原文节选
第十九条（节选）　有下列行为之一的，对直接负责的主管人员或者其他直接责任人员依法给予处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_772ad1cc7705_19 : Rule :=
  ⟨"有下列行为之一的", "对直接负责的主管人员或者其他直接责任人员依法给予处分", .discipline⟩
theorem rule_772ad1cc7705_19 (e : Evidence) :
    inspectCase check_772ad1cc7705_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_772ad1cc7705_19.situation = .yes ∧ e.responseScope check_772ad1cc7705_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_772ad1cc7705_19.branch e = .yes ∧
    e.record check_772ad1cc7705_19.branch check_772ad1cc7705_19.response = .yes :=
  documented_iff check_772ad1cc7705_19 e
example : tests check_772ad1cc7705_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省预防接种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cf16e294816
原文节选
第三十二条（节选）　拒不改正的，对主要负责人和直接负责的主管人员依法给予处分。
本项后果与明列前提下的处分对象及认定核对
-/
def check_03ed492b3fcc_32 : Rule :=
  ⟨"拒不改正的", "对主要负责人和直接负责的主管人员依法给予处分", .discipline⟩
theorem rule_03ed492b3fcc_32 (e : Evidence) :
    inspectCase check_03ed492b3fcc_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_03ed492b3fcc_32.situation = .yes ∧ e.responseScope check_03ed492b3fcc_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_03ed492b3fcc_32.branch e = .yes ∧
    e.record check_03ed492b3fcc_32.branch check_03ed492b3fcc_32.response = .yes :=
  documented_iff check_03ed492b3fcc_32 e
example : tests check_03ed492b3fcc_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
