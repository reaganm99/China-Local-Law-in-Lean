import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《广东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f406eb3412
原文节选
第十六条（节选）　用人单位违反本条例，拒绝工会调查、阻挠工会履行劳动法律监督职责、对工会劳动法律监督员进行打击报复的，工会应当向政府有关行政管理部门报告，由政府有关行政管理部门责令其改正，并视情节轻重，依法作出相应处理。
本项后果与明列前提下的责令事项及前提核对
-/
def check_b96782351f07_16 : Rule :=
  ⟨"用人单位违反本条例，拒绝工会调查、阻挠工会履行劳动法律监督职责、对工会劳动法律监督员进行打击报复的", "工会应当向政府有关行政管理部门报告，由政府有关行政管理部门责令其改正，并视情节轻重，依法作出相应处理", .rectify⟩
theorem rule_b96782351f07_16 (e : Evidence) :
    inspectCase check_b96782351f07_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b96782351f07_16.situation = .yes ∧ e.responseScope check_b96782351f07_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b96782351f07_16.branch e = .yes ∧
    e.record check_b96782351f07_16.branch check_b96782351f07_16.response = .yes :=
  documented_iff check_b96782351f07_16 e
example : tests check_b96782351f07_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第六十六条（节选）　各级人民政府及其工作人员违反本条例的规定，未履行法定职责，造成不良后果，或者有其他徇私舞弊、玩忽职守、滥用职权行为的，视其情节轻重，依法对直接负责的主管人员和其他直接责任人员给予处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_4dc9ee201108_66 : Rule :=
  ⟨"各级人民政府及其工作人员违反本条例的规定，未履行法定职责，造成不良后果，或者有其他徇私舞弊、玩忽职守、滥用职权行为的", "视其情节轻重，依法对直接负责的主管人员和其他直接责任人员给予处分", .discipline⟩
theorem rule_4dc9ee201108_66 (e : Evidence) :
    inspectCase check_4dc9ee201108_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4dc9ee201108_66.situation = .yes ∧ e.responseScope check_4dc9ee201108_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4dc9ee201108_66.branch e = .yes ∧
    e.record check_4dc9ee201108_66.branch check_4dc9ee201108_66.response = .yes :=
  documented_iff check_4dc9ee201108_66 e
example : tests check_4dc9ee201108_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第四十六条（节选）　拒不改正的，责令停产停业，并处二万元以上五万元以下罚款；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_60ca16bfb4cf_46 : Rule :=
  ⟨"拒不改正的", "责令停产停业，并处二万元以上五万元以下罚款", .impose⟩
theorem rule_60ca16bfb4cf_46 (e : Evidence) :
    inspectCase check_60ca16bfb4cf_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_60ca16bfb4cf_46.situation = .yes ∧ e.responseScope check_60ca16bfb4cf_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_60ca16bfb4cf_46.branch e = .yes ∧
    e.record check_60ca16bfb4cf_46.branch check_60ca16bfb4cf_46.response = .yes :=
  documented_iff check_60ca16bfb4cf_46 e
example : tests check_60ca16bfb4cf_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第四十八条（节选）　拒不改正的，处五千元以上三万元以下罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_60ca16bfb4cf_48 : Rule :=
  ⟨"拒不改正的", "处五千元以上三万元以下罚款", .impose⟩
theorem rule_60ca16bfb4cf_48 (e : Evidence) :
    inspectCase check_60ca16bfb4cf_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_60ca16bfb4cf_48.situation = .yes ∧ e.responseScope check_60ca16bfb4cf_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_60ca16bfb4cf_48.branch e = .yes ∧
    e.record check_60ca16bfb4cf_48.branch check_60ca16bfb4cf_48.response = .yes :=
  documented_iff check_60ca16bfb4cf_48 e
example : tests check_60ca16bfb4cf_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第五十一条（节选）　县级以上人民政府农业农村行政主管部门或者渔政监督管理机构、市场监督管理部门和其他有关部门的工作人员有下列行为之一的，依法给予处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_60ca16bfb4cf_51 : Rule :=
  ⟨"县级以上人民政府农业农村行政主管部门或者渔政监督管理机构、市场监督管理部门和其他有关部门的工作人员有下列行为之一的", "依法给予处分", .discipline⟩
theorem rule_60ca16bfb4cf_51 (e : Evidence) :
    inspectCase check_60ca16bfb4cf_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_60ca16bfb4cf_51.situation = .yes ∧ e.responseScope check_60ca16bfb4cf_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_60ca16bfb4cf_51.branch e = .yes ∧
    e.record check_60ca16bfb4cf_51.branch check_60ca16bfb4cf_51.response = .yes :=
  documented_iff check_60ca16bfb4cf_51 e
example : tests check_60ca16bfb4cf_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
原文节选
第三十七条（节选）　县级以上人民政府海洋行政等主管部门以及不动产登记机构违反本条例规定，在海域使用监督管理工作中有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_fc170a2f30e4_37 : Rule :=
  ⟨"县级以上人民政府海洋行政等主管部门以及不动产登记机构违反本条例规定，在海域使用监督管理工作中有下列情形之一的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_fc170a2f30e4_37 (e : Evidence) :
    inspectCase check_fc170a2f30e4_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fc170a2f30e4_37.situation = .yes ∧ e.responseScope check_fc170a2f30e4_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fc170a2f30e4_37.branch e = .yes ∧
    e.record check_fc170a2f30e4_37.branch check_fc170a2f30e4_37.response = .yes :=
  documented_iff check_fc170a2f30e4_37 e
example : tests check_fc170a2f30e4_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bfdd5a245a
原文节选
第四十一条（节选）　销售的水产苗种、亲体不符合国家标准、或者行业标准、或者地方标准，以及未经批准擅自从境外引进水生生物物种的，进口的苗种、亲体未在指定场所养殖孵化或者未经批准转售的，没收非法引进的水生物种、苗种、亲体和违法所得，可以并处三万元以下罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_47305c5ca850_41 : Rule :=
  ⟨"销售的水产苗种、亲体不符合国家标准、或者行业标准、或者地方标准，以及未经批准擅自从境外引进水生生物物种的，进口的苗种、亲体未在指定场所养殖孵化或者未经批准转售的", "没收非法引进的水生物种、苗种、亲体和违法所得，可以并处三万元以下罚款", .impose⟩
theorem rule_47305c5ca850_41 (e : Evidence) :
    inspectCase check_47305c5ca850_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_47305c5ca850_41.situation = .yes ∧ e.responseScope check_47305c5ca850_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_47305c5ca850_41.branch e = .yes ∧
    e.record check_47305c5ca850_41.branch check_47305c5ca850_41.response = .yes :=
  documented_iff check_47305c5ca850_41 e
example : tests check_47305c5ca850_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第五十八条（节选）　特种设备的使用管理人有下列行为之一的，责令限期改正；
本项后果与明列前提下的责令事项及前提核对
-/
def check_ecbb29321be5_58 : Rule :=
  ⟨"特种设备的使用管理人有下列行为之一的", "责令限期改正", .rectify⟩
theorem rule_ecbb29321be5_58 (e : Evidence) :
    inspectCase check_ecbb29321be5_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ecbb29321be5_58.situation = .yes ∧ e.responseScope check_ecbb29321be5_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ecbb29321be5_58.branch e = .yes ∧
    e.record check_ecbb29321be5_58.branch check_ecbb29321be5_58.response = .yes :=
  documented_iff check_ecbb29321be5_58 e
example : tests check_ecbb29321be5_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第五十五条（节选）　国家机关和法律、法规授权的具有管理公共事务职能的组织及其工作人员违反本条例规定，有下列行为之一，由本级人民政府或者上级机关责令改正；
本项后果与明列前提下的责令事项及前提核对
-/
def check_f33edbcd2fa9_55 : Rule :=
  ⟨"国家机关和法律、法规授权的具有管理公共事务职能的组织及其工作人员违反本条例规定", "有下列行为之一，由本级人民政府或者上级机关责令改正", .rectify⟩
theorem rule_f33edbcd2fa9_55 (e : Evidence) :
    inspectCase check_f33edbcd2fa9_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f33edbcd2fa9_55.situation = .yes ∧ e.responseScope check_f33edbcd2fa9_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f33edbcd2fa9_55.branch e = .yes ∧
    e.record check_f33edbcd2fa9_55.branch check_f33edbcd2fa9_55.response = .yes :=
  documented_iff check_f33edbcd2fa9_55 e
example : tests check_f33edbcd2fa9_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第五十八条（节选）　学校和实习单位有本条例第五十四条、第五十五条、第五十六条所列行为的，除由有关部门依法处罚外，应当将学生送回学校所在地，并承担所需费用。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_ba9d2c273243_58 : Rule :=
  ⟨"学校和实习单位有本条例第五十四条、第五十五条、第五十六条所列行为的", "除由有关部门依法处罚外，应当将学生送回学校所在地，并承担所需费用", .impose⟩
theorem rule_ba9d2c273243_58 (e : Evidence) :
    inspectCase check_ba9d2c273243_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ba9d2c273243_58.situation = .yes ∧ e.responseScope check_ba9d2c273243_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ba9d2c273243_58.branch e = .yes ∧
    e.record check_ba9d2c273243_58.branch check_ba9d2c273243_58.response = .yes :=
  documented_iff check_ba9d2c273243_58 e
example : tests check_ba9d2c273243_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
