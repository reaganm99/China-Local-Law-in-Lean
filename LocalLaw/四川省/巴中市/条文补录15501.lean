import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《巴中市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
原文节选
第三十八条（节选）　违反本条例第十七条第二款规定，损毁、盗窃、侵占、擅自拆除、迁移乡村清洁设施设备或者改变用途的，依照《中华人民共和国治安管理处罚法》的规定予以处罚。
明示条件分句·处理依据转引核对
-/
def check_d3b3ec594ca7_38 : Rule :=
  ⟨"违反本条例第十七条第二款规定，损毁、盗窃、侵占、擅自拆除、迁移乡村清洁设施设备或者改变用途的", "依照《中华人民共和国治安管理处罚法》的规定予以处罚", .refer⟩
theorem rule_d3b3ec594ca7_38 (e : Evidence) :
    inspectCase check_d3b3ec594ca7_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d3b3ec594ca7_38.situation = .yes ∧ e.responseScope check_d3b3ec594ca7_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d3b3ec594ca7_38.branch e = .yes ∧
    e.record check_d3b3ec594ca7_38.branch check_d3b3ec594ca7_38.response = .yes :=
  documented_iff check_d3b3ec594ca7_38 e
example : tests check_d3b3ec594ca7_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第四十九条（节选）　违反本条例第二十条第三款规定，擅自占用城市道路设置停车泊位的，由公安机关交通管理部门责令改正；
明示条件分句·责令事项及前提核对
-/
def check_489506208185_49 : Rule :=
  ⟨"违反本条例第二十条第三款规定，擅自占用城市道路设置停车泊位的", "由公安机关交通管理部门责令改正", .rectify⟩
theorem rule_489506208185_49 (e : Evidence) :
    inspectCase check_489506208185_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_489506208185_49.situation = .yes ∧ e.responseScope check_489506208185_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_489506208185_49.branch e = .yes ∧
    e.record check_489506208185_49.branch check_489506208185_49.response = .yes :=
  documented_iff check_489506208185_49 e
example : tests check_489506208185_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第五十一条（节选）　违反本条例第二十八条规定，机动车占用公交专用道通行的，由公安机关交通管理部门处一百元的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_489506208185_51 : Rule :=
  ⟨"违反本条例第二十八条规定，机动车占用公交专用道通行的", "由公安机关交通管理部门处一百元的罚款", .impose⟩
theorem rule_489506208185_51 (e : Evidence) :
    inspectCase check_489506208185_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_489506208185_51.situation = .yes ∧ e.responseScope check_489506208185_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_489506208185_51.branch e = .yes ∧
    e.record check_489506208185_51.branch check_489506208185_51.response = .yes :=
  documented_iff check_489506208185_51 e
example : tests check_489506208185_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第五十二条（节选）　违反本条例第二十九条第二款规定，其他车辆占用出租车临时停靠点的，由公安机关交通管理部门处五十元的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_489506208185_52 : Rule :=
  ⟨"违反本条例第二十九条第二款规定，其他车辆占用出租车临时停靠点的", "由公安机关交通管理部门处五十元的罚款", .impose⟩
theorem rule_489506208185_52 (e : Evidence) :
    inspectCase check_489506208185_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_489506208185_52.situation = .yes ∧ e.responseScope check_489506208185_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_489506208185_52.branch e = .yes ∧
    e.record check_489506208185_52.branch check_489506208185_52.response = .yes :=
  documented_iff check_489506208185_52 e
example : tests check_489506208185_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第五十六条（节选）　违反本条例第三十三条规定，乘车人在机动车道内拦乘车辆的，由公安机关交通管理部门给予警告，可以并处二十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_489506208185_56 : Rule :=
  ⟨"违反本条例第三十三条规定，乘车人在机动车道内拦乘车辆的", "由公安机关交通管理部门给予警告，可以并处二十元罚款", .impose⟩
theorem rule_489506208185_56 (e : Evidence) :
    inspectCase check_489506208185_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_489506208185_56.situation = .yes ∧ e.responseScope check_489506208185_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_489506208185_56.branch e = .yes ∧
    e.record check_489506208185_56.branch check_489506208185_56.response = .yes :=
  documented_iff check_489506208185_56 e
example : tests check_489506208185_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文节选
第三十三条（节选）　违反本条例第十六条第三项规定的，分别由市或者县级人民政府自然资源和规划、水利、林业等行政主管部门责令整改，并按照相关法律法规规定进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_8a715ae5fc2c_33 : Rule :=
  ⟨"违反本条例第十六条第三项规定的", "分别由市或者县级人民政府自然资源和规划、水利、林业等行政主管部门责令整改，并按照相关法律法规规定进行处罚", .impose⟩
theorem rule_8a715ae5fc2c_33 (e : Evidence) :
    inspectCase check_8a715ae5fc2c_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8a715ae5fc2c_33.situation = .yes ∧ e.responseScope check_8a715ae5fc2c_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8a715ae5fc2c_33.branch e = .yes ∧
    e.record check_8a715ae5fc2c_33.branch check_8a715ae5fc2c_33.response = .yes :=
  documented_iff check_8a715ae5fc2c_33 e
example : tests check_8a715ae5fc2c_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
