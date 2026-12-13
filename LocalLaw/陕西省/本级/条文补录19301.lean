import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《陕西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd50953f60966
原文节选
第二十五条（节选）　伪造产品产地的，伪造或者冒用他人厂名、厂址的，伪造或者冒用认证标志等质量标志的，责令改正，没收违法生产、销售的产品，并处违法生产、销售产品货值金额等值以下的罚款；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_e3da6f85d14c_25 : Rule :=
  ⟨"伪造产品产地的，伪造或者冒用他人厂名、厂址的，伪造或者冒用认证标志等质量标志的", "责令改正，没收违法生产、销售的产品，并处违法生产、销售产品货值金额等值以下的罚款", .impose⟩
theorem rule_e3da6f85d14c_25 (e : Evidence) :
    inspectCase check_e3da6f85d14c_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e3da6f85d14c_25.situation = .yes ∧ e.responseScope check_e3da6f85d14c_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e3da6f85d14c_25.branch e = .yes ∧
    e.record check_e3da6f85d14c_25.branch check_e3da6f85d14c_25.response = .yes :=
  documented_iff check_e3da6f85d14c_25 e
example : tests check_e3da6f85d14c_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省封山禁牧条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201743438e3467a63
原文节选
第十九条（节选）　情节严重，不听劝阻，继续实施违法行为或者三次以上违法放牧，屡教不改的，按每只（头）五十元以上二百元以下处以罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_75cde207c4a6_19 : Rule :=
  ⟨"情节严重，不听劝阻，继续实施违法行为或者三次以上违法放牧，屡教不改的", "按每只（头）五十元以上二百元以下处以罚款", .impose⟩
theorem rule_75cde207c4a6_19 (e : Evidence) :
    inspectCase check_75cde207c4a6_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_75cde207c4a6_19.situation = .yes ∧ e.responseScope check_75cde207c4a6_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_75cde207c4a6_19.branch e = .yes ∧
    e.record check_75cde207c4a6_19.branch check_75cde207c4a6_19.response = .yes :=
  documented_iff check_75cde207c4a6_19 e
example : tests check_75cde207c4a6_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文节选
第三十七条（节选）　违反本条例规定，县级以上生态环境主管部门及其有关部门有下列行为之一的，对负有责任的领导人员和直接责任人员，依法给予处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_66410aa3f088_37 : Rule :=
  ⟨"违反本条例规定，县级以上生态环境主管部门及其有关部门有下列行为之一的", "对负有责任的领导人员和直接责任人员，依法给予处分", .discipline⟩
theorem rule_66410aa3f088_37 (e : Evidence) :
    inspectCase check_66410aa3f088_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_66410aa3f088_37.situation = .yes ∧ e.responseScope check_66410aa3f088_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_66410aa3f088_37.branch e = .yes ∧
    e.record check_66410aa3f088_37.branch check_66410aa3f088_37.response = .yes :=
  documented_iff check_66410aa3f088_37 e
example : tests check_66410aa3f088_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第四十九条（节选）　各级人民政府、林业等有关行政主管部门、林检机构和其他相关单位的国家工作人员违反本条例规定，有下列行为之一的，对负有责任的领导人员和直接责任人员依法给予处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_c71534bd0c83_49 : Rule :=
  ⟨"各级人民政府、林业等有关行政主管部门、林检机构和其他相关单位的国家工作人员违反本条例规定，有下列行为之一的", "对负有责任的领导人员和直接责任人员依法给予处分", .discipline⟩
theorem rule_c71534bd0c83_49 (e : Evidence) :
    inspectCase check_c71534bd0c83_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c71534bd0c83_49.situation = .yes ∧ e.responseScope check_c71534bd0c83_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c71534bd0c83_49.branch e = .yes ∧
    e.record check_c71534bd0c83_49.branch check_c71534bd0c83_49.response = .yes :=
  documented_iff check_c71534bd0c83_49 e
example : tests check_c71534bd0c83_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文节选
第三十一条（节选）　县级以上人民政府及其水行政主管部门和其他有关行政主管部门、水文机构及其工作人员在站网规划建设、水文管理工作中，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予政务处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_8b6c80f213af_31 : Rule :=
  ⟨"县级以上人民政府及其水行政主管部门和其他有关行政主管部门、水文机构及其工作人员在站网规划建设、水文管理工作中，有下列行为之一的", "对直接负责的主管人员和其他直接责任人员，依法给予政务处分", .discipline⟩
theorem rule_8b6c80f213af_31 (e : Evidence) :
    inspectCase check_8b6c80f213af_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8b6c80f213af_31.situation = .yes ∧ e.responseScope check_8b6c80f213af_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8b6c80f213af_31.branch e = .yes ∧
    e.record check_8b6c80f213af_31.branch check_8b6c80f213af_31.response = .yes :=
  documented_iff check_8b6c80f213af_31 e
example : tests check_8b6c80f213af_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
