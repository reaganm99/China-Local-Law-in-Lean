import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第六十二条（节选）　违反本条例规定，在文物景观上刻划、涂画、擅自张贴或者以其他方式故意损坏文物景观的，由公安机关依照《中华人民共和国文物保护法》、《中华人民共和国治安管理处罚法》等法律、法规予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_44829883b391_62 : Rule :=
  ⟨"违反本条例规定，在文物景观上刻划、涂画、擅自张贴或者以其他方式故意损坏文物景观的", "由公安机关依照《中华人民共和国文物保护法》、《中华人民共和国治安管理处罚法》等法律、法规予以处罚", .impose⟩
theorem rule_44829883b391_62 (e : Evidence) :
    inspectCase check_44829883b391_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_44829883b391_62.situation = .yes ∧ e.responseScope check_44829883b391_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_44829883b391_62.branch e = .yes ∧
    e.record check_44829883b391_62.branch check_44829883b391_62.response = .yes :=
  documented_iff check_44829883b391_62 e
example : tests check_44829883b391_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第六十三条（节选）　违反本条例规定，在公共场所开展广场舞、露天表演、露天展销以及其他文体娱乐活动制造噪声干扰他人正常生活的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_44829883b391_63 : Rule :=
  ⟨"违反本条例规定，在公共场所开展广场舞、露天表演、露天展销以及其他文体娱乐活动制造噪声干扰他人正常生活的", "由公安机关依照《中华人民共和国治安管理处罚法》的有关规定予以处罚", .impose⟩
theorem rule_44829883b391_63 (e : Evidence) :
    inspectCase check_44829883b391_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_44829883b391_63.situation = .yes ∧ e.responseScope check_44829883b391_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_44829883b391_63.branch e = .yes ∧
    e.record check_44829883b391_63.branch check_44829883b391_63.response = .yes :=
  documented_iff check_44829883b391_63 e
example : tests check_44829883b391_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第六十四条（节选）　构成违反治安管理行为的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_44829883b391_64 : Rule :=
  ⟨"构成违反治安管理行为的", "由公安机关依照《中华人民共和国治安管理处罚法》的有关规定予以处罚", .impose⟩
theorem rule_44829883b391_64 (e : Evidence) :
    inspectCase check_44829883b391_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_44829883b391_64.situation = .yes ∧ e.responseScope check_44829883b391_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_44829883b391_64.branch e = .yes ∧
    e.record check_44829883b391_64.branch check_44829883b391_64.response = .yes :=
  documented_iff check_44829883b391_64 e
example : tests check_44829883b391_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第六十五条（节选）　对制止、劝阻不文明行为的公民进行辱骂、威胁、推搡或者公然侮辱构成违反治安管理行为的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_44829883b391_65 : Rule :=
  ⟨"对制止、劝阻不文明行为的公民进行辱骂、威胁、推搡或者公然侮辱构成违反治安管理行为的", "由公安机关依照《中华人民共和国治安管理处罚法》的有关规定予以处罚", .impose⟩
theorem rule_44829883b391_65 (e : Evidence) :
    inspectCase check_44829883b391_65 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_44829883b391_65.situation = .yes ∧ e.responseScope check_44829883b391_65.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_44829883b391_65.branch e = .yes ∧
    e.record check_44829883b391_65.branch check_44829883b391_65.response = .yes :=
  documented_iff check_44829883b391_65 e
example : tests check_44829883b391_65 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文节选
第四十二条（节选）　违反本条例规定，驾驶未登记的电动车，或者驾驶电动车未在指定位置悬挂或者故意遮挡、污损号牌的，由公安机关交通管理部门责令改正，处二十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_f3ddab4cf500_42 : Rule :=
  ⟨"违反本条例规定，驾驶未登记的电动车，或者驾驶电动车未在指定位置悬挂或者故意遮挡、污损号牌的", "由公安机关交通管理部门责令改正，处二十元罚款", .impose⟩
theorem rule_f3ddab4cf500_42 (e : Evidence) :
    inspectCase check_f3ddab4cf500_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f3ddab4cf500_42.situation = .yes ∧ e.responseScope check_f3ddab4cf500_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f3ddab4cf500_42.branch e = .yes ∧
    e.record check_f3ddab4cf500_42.branch check_f3ddab4cf500_42.response = .yes :=
  documented_iff check_f3ddab4cf500_42 e
example : tests check_f3ddab4cf500_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文节选
第四十三条（节选）　违反本条例规定,过渡期满后仍驾驶不符合国家标准的电动车上道路行驶的，由公安机关交通管理部门处五十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_f3ddab4cf500_43 : Rule :=
  ⟨"违反本条例规定,过渡期满后仍驾驶不符合国家标准的电动车上道路行驶的", "由公安机关交通管理部门处五十元罚款", .impose⟩
theorem rule_f3ddab4cf500_43 (e : Evidence) :
    inspectCase check_f3ddab4cf500_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f3ddab4cf500_43.situation = .yes ∧ e.responseScope check_f3ddab4cf500_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f3ddab4cf500_43.branch e = .yes ∧
    e.record check_f3ddab4cf500_43.branch check_f3ddab4cf500_43.response = .yes :=
  documented_iff check_f3ddab4cf500_43 e
example : tests check_f3ddab4cf500_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文节选
第四十四条（节选）　违反本条例规定，电动车的驾驶人未佩戴安全头盔的，由公安机关交通管理部门处警告或者二十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_f3ddab4cf500_44 : Rule :=
  ⟨"违反本条例规定，电动车的驾驶人未佩戴安全头盔的", "由公安机关交通管理部门处警告或者二十元罚款", .impose⟩
theorem rule_f3ddab4cf500_44 (e : Evidence) :
    inspectCase check_f3ddab4cf500_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f3ddab4cf500_44.situation = .yes ∧ e.responseScope check_f3ddab4cf500_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f3ddab4cf500_44.branch e = .yes ∧
    e.record check_f3ddab4cf500_44.branch check_f3ddab4cf500_44.response = .yes :=
  documented_iff check_f3ddab4cf500_44 e
example : tests check_f3ddab4cf500_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
