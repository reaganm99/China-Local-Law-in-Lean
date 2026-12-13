import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文节选
第四十一条（节选）　违反本条例第十条规定，生产、销售的电动自行车和进口的电动自行车设计最高时速、整车质量、外形尺寸、防火阻燃性能等不符合现行国家标准，或者生产、销售的电动自行车充电器、蓄电池、电动机等配件不符合现行国家标准的安全要求的，依照《中华人民共和国产品质量法》第四十九条、第五十条，《中华人民共和国进出口商品检验法》第三十三条的规定予以处罚。
明示条件分句·处理依据转引核对
-/
def check_005da758baf8_41 : Rule :=
  ⟨"违反本条例第十条规定，生产、销售的电动自行车和进口的电动自行车设计最高时速、整车质量、外形尺寸、防火阻燃性能等不符合现行国家标准，或者生产、销售的电动自行车充电器、蓄电池、电动机等配件不符合现行国家标准的安全要求的", "依照《中华人民共和国产品质量法》第四十九条、第五十条，《中华人民共和国进出口商品检验法》第三十三条的规定予以处罚", .refer⟩
theorem rule_005da758baf8_41 (e : Evidence) :
    inspectCase check_005da758baf8_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_005da758baf8_41.situation = .yes ∧ e.responseScope check_005da758baf8_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_005da758baf8_41.branch e = .yes ∧
    e.record check_005da758baf8_41.branch check_005da758baf8_41.response = .yes :=
  documented_iff check_005da758baf8_41 e
example : tests check_005da758baf8_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文节选
第四十三条（节选）　违反本条例第十九条规定，单位或者个人使用虚假材料骗取电动自行车登记的，由公安机关交通管理部门依法撤销登记，收回行驶证、号牌，并处二百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_005da758baf8_43 : Rule :=
  ⟨"违反本条例第十九条规定，单位或者个人使用虚假材料骗取电动自行车登记的", "由公安机关交通管理部门依法撤销登记，收回行驶证、号牌，并处二百元罚款", .impose⟩
theorem rule_005da758baf8_43 (e : Evidence) :
    inspectCase check_005da758baf8_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_005da758baf8_43.situation = .yes ∧ e.responseScope check_005da758baf8_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_005da758baf8_43.branch e = .yes ∧
    e.record check_005da758baf8_43.branch check_005da758baf8_43.response = .yes :=
  documented_iff check_005da758baf8_43 e
example : tests check_005da758baf8_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文节选
第四十六条（节选）　违反本条例第三十六条规定，电动自行车停放影响道路通行的，由公安机关交通管理部门责令改正，处警告或者二十元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_005da758baf8_46 : Rule :=
  ⟨"违反本条例第三十六条规定，电动自行车停放影响道路通行的", "由公安机关交通管理部门责令改正，处警告或者二十元罚款", .impose⟩
theorem rule_005da758baf8_46 (e : Evidence) :
    inspectCase check_005da758baf8_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_005da758baf8_46.situation = .yes ∧ e.responseScope check_005da758baf8_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_005da758baf8_46.branch e = .yes ∧
    e.record check_005da758baf8_46.branch check_005da758baf8_46.response = .yes :=
  documented_iff check_005da758baf8_46 e
example : tests check_005da758baf8_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
