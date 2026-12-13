import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《博尔塔拉蒙古自治州冷水鱼产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bae07a0d1156
原文节选
第十七条（节选）　违反本条例规定，应当给予处罚的其他行为，依照有关法律法规执行。
处罚条件及认定核对
-/
def check_474fde3fc94e_17 : Rule :=
  ⟨"违反本条例规定", "应当给予处罚的其他行为，依照有关法律法规执行", .impose⟩
theorem rule_474fde3fc94e_17 (e : Evidence) :
    inspectCase check_474fde3fc94e_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_474fde3fc94e_17.situation = .yes ∧ e.responseScope check_474fde3fc94e_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_474fde3fc94e_17.branch e = .yes ∧
    e.record check_474fde3fc94e_17.branch check_474fde3fc94e_17.response = .yes :=
  documented_iff check_474fde3fc94e_17 e
example : tests check_474fde3fc94e_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第三十九条（节选）　违反本条例规定，应当给予处罚的其他行为，依照有关法律、法规执行。
处罚条件及认定核对
-/
def check_eb6ce32262eb_39 : Rule :=
  ⟨"违反本条例规定", "应当给予处罚的其他行为，依照有关法律、法规执行", .impose⟩
theorem rule_eb6ce32262eb_39 (e : Evidence) :
    inspectCase check_eb6ce32262eb_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eb6ce32262eb_39.situation = .yes ∧ e.responseScope check_eb6ce32262eb_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eb6ce32262eb_39.branch e = .yes ∧
    e.record check_eb6ce32262eb_39.branch check_eb6ce32262eb_39.response = .yes :=
  documented_iff check_eb6ce32262eb_39 e
example : tests check_eb6ce32262eb_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第四十条（节选）　负有保护管理博河流域职责的行政机关及其工作人员违反本条例，滥用职权、玩忽职守、徇私舞弊的，由主管部门或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_eb6ce32262eb_40 : Rule :=
  ⟨"负有保护管理博河流域职责的行政机关及其工作人员违反本条例，滥用职权、玩忽职守、徇私舞弊的", "由主管部门或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_eb6ce32262eb_40 (e : Evidence) :
    inspectCase check_eb6ce32262eb_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eb6ce32262eb_40.situation = .yes ∧ e.responseScope check_eb6ce32262eb_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eb6ce32262eb_40.branch e = .yes ∧
    e.record check_eb6ce32262eb_40.branch check_eb6ce32262eb_40.response = .yes :=
  documented_iff check_eb6ce32262eb_40 e
example : tests check_eb6ce32262eb_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《博尔塔拉蒙古自治州康养旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019541949b2c7480
原文节选
第二十七条（节选）　负有康养旅游促进工作职责的行政机关工作人员滥用职权、玩忽职守、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_326fc78b2464_27 : Rule :=
  ⟨"负有康养旅游促进工作职责的行政机关工作人员滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_326fc78b2464_27 (e : Evidence) :
    inspectCase check_326fc78b2464_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_326fc78b2464_27.situation = .yes ∧ e.responseScope check_326fc78b2464_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_326fc78b2464_27.branch e = .yes ∧
    e.record check_326fc78b2464_27.branch check_326fc78b2464_27.response = .yes :=
  documented_iff check_326fc78b2464_27 e
example : tests check_326fc78b2464_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第四十二条（节选）　有关行政机关工作人员在精河枸杞产业发展促进工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_f9c3cbbd5bd4_42 : Rule :=
  ⟨"有关行政机关工作人员在精河枸杞产业发展促进工作中滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_f9c3cbbd5bd4_42 (e : Evidence) :
    inspectCase check_f9c3cbbd5bd4_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9c3cbbd5bd4_42.situation = .yes ∧ e.responseScope check_f9c3cbbd5bd4_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9c3cbbd5bd4_42.branch e = .yes ∧
    e.record check_f9c3cbbd5bd4_42.branch check_f9c3cbbd5bd4_42.response = .yes :=
  documented_iff check_f9c3cbbd5bd4_42 e
example : tests check_f9c3cbbd5bd4_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第四十三条（节选）　违反本条例规定，应当给予处罚的其他行为，依照有关法律法规执行。
处罚条件及认定核对
-/
def check_f9c3cbbd5bd4_43 : Rule :=
  ⟨"违反本条例规定", "应当给予处罚的其他行为，依照有关法律法规执行", .impose⟩
theorem rule_f9c3cbbd5bd4_43 (e : Evidence) :
    inspectCase check_f9c3cbbd5bd4_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9c3cbbd5bd4_43.situation = .yes ∧ e.responseScope check_f9c3cbbd5bd4_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9c3cbbd5bd4_43.branch e = .yes ∧
    e.record check_f9c3cbbd5bd4_43.branch check_f9c3cbbd5bd4_43.response = .yes :=
  documented_iff check_f9c3cbbd5bd4_43 e
example : tests check_f9c3cbbd5bd4_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第三十六条（节选）　违反本条例第二十三条第四项规定的，由赛里木湖管理机构责令停止违法行为，处以两万元以上十万元以下的罚款。
责令事项及前提核对
-/
def check_3f5eb158991d_36 : Rule :=
  ⟨"违反本条例第二十三条第四项规定的", "由赛里木湖管理机构责令停止违法行为，处以两万元以上十万元以下的罚款", .rectify⟩
theorem rule_3f5eb158991d_36 (e : Evidence) :
    inspectCase check_3f5eb158991d_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3f5eb158991d_36.situation = .yes ∧ e.responseScope check_3f5eb158991d_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3f5eb158991d_36.branch e = .yes ∧
    e.record check_3f5eb158991d_36.branch check_3f5eb158991d_36.response = .yes :=
  documented_iff check_3f5eb158991d_36 e
example : tests check_3f5eb158991d_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第三十七条（节选）　违反本条例第二十三条第六项规定的，由赛里木湖管理机构责令恢复原状或者采取其他补救措施，处以一万元以上五万元以下罚款。
责令事项及前提核对
-/
def check_3f5eb158991d_37 : Rule :=
  ⟨"违反本条例第二十三条第六项规定的", "由赛里木湖管理机构责令恢复原状或者采取其他补救措施，处以一万元以上五万元以下罚款", .rectify⟩
theorem rule_3f5eb158991d_37 (e : Evidence) :
    inspectCase check_3f5eb158991d_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3f5eb158991d_37.situation = .yes ∧ e.responseScope check_3f5eb158991d_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3f5eb158991d_37.branch e = .yes ∧
    e.record check_3f5eb158991d_37.branch check_3f5eb158991d_37.response = .yes :=
  documented_iff check_3f5eb158991d_37 e
example : tests check_3f5eb158991d_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第三十八条（节选）　违反本条例第二十三条第九项规定的，由赛里木湖管理机构责令停止建设、限期拆除，处以五百元以上一千元以下的罚款。
责令事项及前提核对
-/
def check_3f5eb158991d_38 : Rule :=
  ⟨"违反本条例第二十三条第九项规定的", "由赛里木湖管理机构责令停止建设、限期拆除，处以五百元以上一千元以下的罚款", .rectify⟩
theorem rule_3f5eb158991d_38 (e : Evidence) :
    inspectCase check_3f5eb158991d_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3f5eb158991d_38.situation = .yes ∧ e.responseScope check_3f5eb158991d_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3f5eb158991d_38.branch e = .yes ∧
    e.record check_3f5eb158991d_38.branch check_3f5eb158991d_38.response = .yes :=
  documented_iff check_3f5eb158991d_38 e
example : tests check_3f5eb158991d_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第三十九条（节选）　违反本条例其他规定的，依照相关法律、法规规定予以行政处罚。
处理依据转引核对
-/
def check_3f5eb158991d_39 : Rule :=
  ⟨"违反本条例其他规定的", "依照相关法律、法规规定予以行政处罚", .refer⟩
theorem rule_3f5eb158991d_39 (e : Evidence) :
    inspectCase check_3f5eb158991d_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3f5eb158991d_39.situation = .yes ∧ e.responseScope check_3f5eb158991d_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3f5eb158991d_39.branch e = .yes ∧
    e.record check_3f5eb158991d_39.branch check_3f5eb158991d_39.response = .yes :=
  documented_iff check_3f5eb158991d_39 e
example : tests check_3f5eb158991d_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第四十条（节选）　赛里木湖管理机构、有关行政部门及其工作人员，在赛里木湖保护工作中，滥用职权、玩忽职守、徇私舞弊的，由上级主管部门或者监察机关依法给予处分；构成犯罪的，由司法机关依法追究刑事责任。
处分对象及认定核对
-/
def check_3f5eb158991d_40 : Rule :=
  ⟨"赛里木湖管理机构、有关行政部门及其工作人员，在赛里木湖保护工作中，滥用职权、玩忽职守、徇私舞弊的", "由上级主管部门或者监察机关依法给予处分", .discipline⟩
theorem rule_3f5eb158991d_40 (e : Evidence) :
    inspectCase check_3f5eb158991d_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3f5eb158991d_40.situation = .yes ∧ e.responseScope check_3f5eb158991d_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3f5eb158991d_40.branch e = .yes ∧
    e.record check_3f5eb158991d_40.branch check_3f5eb158991d_40.response = .yes :=
  documented_iff check_3f5eb158991d_40 e
example : tests check_3f5eb158991d_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《博尔塔拉蒙古自治州达勒特古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9d3edf4308f
原文节选
第二十九条（节选）　政府有关部门及其工作人员，以及其他依法履行公职的人员，在古城遗址保护工作中，滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_3c7bcf4807aa_29 : Rule :=
  ⟨"政府有关部门及其工作人员，以及其他依法履行公职的人员，在古城遗址保护工作中，滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_3c7bcf4807aa_29 (e : Evidence) :
    inspectCase check_3c7bcf4807aa_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3c7bcf4807aa_29.situation = .yes ∧ e.responseScope check_3c7bcf4807aa_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3c7bcf4807aa_29.branch e = .yes ∧
    e.record check_3c7bcf4807aa_29.branch check_3c7bcf4807aa_29.response = .yes :=
  documented_iff check_3c7bcf4807aa_29 e
example : tests check_3c7bcf4807aa_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
