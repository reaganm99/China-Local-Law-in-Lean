import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第六十条（节选）　商事主体未按规定办理备案的，由登记机关责令改正；逾期未改正的，对违法企业处以二千元以上三万元以下的罚款；对个体工商户处以一百元的罚款。
责令事项及前提核对
-/
def check_9722add26f57_60 : Rule :=
  ⟨"商事主体未按规定办理备案的", "由登记机关责令改正", .rectify⟩
theorem rule_9722add26f57_60 (e : Evidence) :
    inspectCase check_9722add26f57_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9722add26f57_60.situation = .yes ∧ e.responseScope check_9722add26f57_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9722add26f57_60.branch e = .yes ∧
    e.record check_9722add26f57_60.branch check_9722add26f57_60.response = .yes :=
  documented_iff check_9722add26f57_60 e
example : tests check_9722add26f57_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广东省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bfdd5a245a
原文节选
第三十九条（节选）　使用全民所有的水域、滩涂从事养殖生产，未依法领取养殖证或者超越养殖证许可使用的范围进行生产的，责令改正，补办养殖证，或者限期拆除养殖设施；妨碍航运、行洪的，可以并处一万元以下的罚款。
责令事项及前提核对
-/
def check_47305c5ca850_39 : Rule :=
  ⟨"使用全民所有的水域、滩涂从事养殖生产，未依法领取养殖证或者超越养殖证许可使用的范围进行生产的", "责令改正，补办养殖证，或者限期拆除养殖设施", .rectify⟩
theorem rule_47305c5ca850_39 (e : Evidence) :
    inspectCase check_47305c5ca850_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_47305c5ca850_39.situation = .yes ∧ e.responseScope check_47305c5ca850_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_47305c5ca850_39.branch e = .yes ∧
    e.record check_47305c5ca850_39.branch check_47305c5ca850_39.response = .yes :=
  documented_iff check_47305c5ca850_39 e
example : tests check_47305c5ca850_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第六十一条（节选）　违反本条例第三十一条规定，从事特种设备日常维护保养的单位未按照有关安全技术规范、标准和使用维护保养说明的要求对特种设备进行日常维护保养的，责令改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得。
责令事项及前提核对
-/
def check_ecbb29321be5_61 : Rule :=
  ⟨"违反本条例第三十一条规定，从事特种设备日常维护保养的单位未按照有关安全技术规范、标准和使用维护保养说明的要求对特种设备进行日常维护保养的", "责令改正，处一万元以上十万元以下罚款", .rectify⟩
theorem rule_ecbb29321be5_61 (e : Evidence) :
    inspectCase check_ecbb29321be5_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ecbb29321be5_61.situation = .yes ∧ e.responseScope check_ecbb29321be5_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ecbb29321be5_61.branch e = .yes ∧
    e.record check_ecbb29321be5_61.branch check_ecbb29321be5_61.response = .yes :=
  documented_iff check_ecbb29321be5_61 e
example : tests check_ecbb29321be5_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广东省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214b7eea190e
原文节选
第二十一条（节选）　县级以上人民政府财政部门、价格主管部门、市场监督管理部门、税务部门和有关行业主管部门工作人员在行政事业性收费监督管理工作中滥用职权、玩忽职守、徇私舞弊、索贿受贿的，依法予以处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_89d8cbfbea7f_21 : Rule :=
  ⟨"县级以上人民政府财政部门、价格主管部门、市场监督管理部门、税务部门和有关行业主管部门工作人员在行政事业性收费监督管理工作中滥用职权、玩忽职守、徇私舞弊、索贿受贿的", "依法予以处分", .discipline⟩
theorem rule_89d8cbfbea7f_21 (e : Evidence) :
    inspectCase check_89d8cbfbea7f_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_89d8cbfbea7f_21.situation = .yes ∧ e.responseScope check_89d8cbfbea7f_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_89d8cbfbea7f_21.branch e = .yes ∧
    e.record check_89d8cbfbea7f_21.branch check_89d8cbfbea7f_21.response = .yes :=
  documented_iff check_89d8cbfbea7f_21 e
example : tests check_89d8cbfbea7f_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
