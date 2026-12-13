import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文节选
第四十二条（节选）　违反本条例规定，伪造、变造或者使用伪造、变造、失效和其他电动车号牌、行驶证的，由公安机关交通管理部门收缴牌证，并对驾驶人处五十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_b9a31a5a3abc_42 : Rule :=
  ⟨"违反本条例规定，伪造、变造或者使用伪造、变造、失效和其他电动车号牌、行驶证的", "由公安机关交通管理部门收缴牌证，并对驾驶人处五十元罚款", .impose⟩
theorem rule_b9a31a5a3abc_42 (e : Evidence) :
    inspectCase check_b9a31a5a3abc_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b9a31a5a3abc_42.situation = .yes ∧ e.responseScope check_b9a31a5a3abc_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b9a31a5a3abc_42.branch e = .yes ∧
    e.record check_b9a31a5a3abc_42.branch check_b9a31a5a3abc_42.response = .yes :=
  documented_iff check_b9a31a5a3abc_42 e
example : tests check_b9a31a5a3abc_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文节选
第四十三条（节选）　违反本条例规定，驾驶未登记的电动车，或者驾驶电动车未在规定位置悬挂或者故意遮挡、污损号牌的，由公安机关交通管理部门责令改正，处二十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_b9a31a5a3abc_43 : Rule :=
  ⟨"违反本条例规定，驾驶未登记的电动车，或者驾驶电动车未在规定位置悬挂或者故意遮挡、污损号牌的", "由公安机关交通管理部门责令改正，处二十元罚款", .impose⟩
theorem rule_b9a31a5a3abc_43 (e : Evidence) :
    inspectCase check_b9a31a5a3abc_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b9a31a5a3abc_43.situation = .yes ∧ e.responseScope check_b9a31a5a3abc_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b9a31a5a3abc_43.branch e = .yes ∧
    e.record check_b9a31a5a3abc_43.branch check_b9a31a5a3abc_43.response = .yes :=
  documented_iff check_b9a31a5a3abc_43 e
example : tests check_b9a31a5a3abc_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文节选
第四十四条（节选）　违反本条例规定，过渡期满后仍驾驶不符合国家标准的电动车上道路行驶的，由公安机关交通管理部门处五十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_b9a31a5a3abc_44 : Rule :=
  ⟨"违反本条例规定，过渡期满后仍驾驶不符合国家标准的电动车上道路行驶的", "由公安机关交通管理部门处五十元罚款", .impose⟩
theorem rule_b9a31a5a3abc_44 (e : Evidence) :
    inspectCase check_b9a31a5a3abc_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b9a31a5a3abc_44.situation = .yes ∧ e.responseScope check_b9a31a5a3abc_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b9a31a5a3abc_44.branch e = .yes ∧
    e.record check_b9a31a5a3abc_44.branch check_b9a31a5a3abc_44.response = .yes :=
  documented_iff check_b9a31a5a3abc_44 e
example : tests check_b9a31a5a3abc_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文节选
第四十五条（节选）　违反本条例规定，电动车驾驶人未佩戴安全头盔的，由公安机关交通管理部门处警告或者二十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_b9a31a5a3abc_45 : Rule :=
  ⟨"违反本条例规定，电动车驾驶人未佩戴安全头盔的", "由公安机关交通管理部门处警告或者二十元罚款", .impose⟩
theorem rule_b9a31a5a3abc_45 (e : Evidence) :
    inspectCase check_b9a31a5a3abc_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b9a31a5a3abc_45.situation = .yes ∧ e.responseScope check_b9a31a5a3abc_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b9a31a5a3abc_45.branch e = .yes ∧
    e.record check_b9a31a5a3abc_45.branch check_b9a31a5a3abc_45.response = .yes :=
  documented_iff check_b9a31a5a3abc_45 e
example : tests check_b9a31a5a3abc_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
