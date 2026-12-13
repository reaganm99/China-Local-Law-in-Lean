import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文节选
第四十七条（节选）　违反本条例第二十条规定，经营者不依法与所招聘的驾驶员签订劳动合同或者不依法为驾驶员缴纳社会保险费的，由人力资源社会保障行政主管部门依照劳动和社会保障法律、法规予以处罚。
处罚条件及认定核对
-/
def check_eb2336caf7cb_47 : Rule :=
  ⟨"违反本条例第二十条规定，经营者不依法与所招聘的驾驶员签订劳动合同或者不依法为驾驶员缴纳社会保险费的", "由人力资源社会保障行政主管部门依照劳动和社会保障法律、法规予以处罚", .impose⟩
theorem rule_eb2336caf7cb_47 (e : Evidence) :
    inspectCase check_eb2336caf7cb_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eb2336caf7cb_47.situation = .yes ∧ e.responseScope check_eb2336caf7cb_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eb2336caf7cb_47.branch e = .yes ∧
    e.record check_eb2336caf7cb_47.branch check_eb2336caf7cb_47.response = .yes :=
  documented_iff check_eb2336caf7cb_47 e
example : tests check_eb2336caf7cb_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第五十五条（节选）　未经依法批准，擅自迁移、拆除不可移动文物，尚不构成犯罪的，由综合行政执法部门依法予以处罚。
处罚条件及认定核对
-/
def check_606fdc3be4c2_55 : Rule :=
  ⟨"未经依法批准，擅自迁移、拆除不可移动文物，尚不构成犯罪的", "由综合行政执法部门依法予以处罚", .impose⟩
theorem rule_606fdc3be4c2_55 (e : Evidence) :
    inspectCase check_606fdc3be4c2_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_606fdc3be4c2_55.situation = .yes ∧ e.responseScope check_606fdc3be4c2_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_606fdc3be4c2_55.branch e = .yes ∧
    e.record check_606fdc3be4c2_55.branch check_606fdc3be4c2_55.response = .yes :=
  documented_iff check_606fdc3be4c2_55 e
example : tests check_606fdc3be4c2_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海口市噪声污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ddd9d9650db7
原文节选
第二十六条（节选）　违反本办法的规定，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_c6b1965e2153_26 : Rule :=
  ⟨"违反本办法的规定，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_c6b1965e2153_26 (e : Evidence) :
    inspectCase check_c6b1965e2153_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c6b1965e2153_26.situation = .yes ∧ e.responseScope check_c6b1965e2153_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c6b1965e2153_26.branch e = .yes ∧
    e.record check_c6b1965e2153_26.branch check_c6b1965e2153_26.response = .yes :=
  documented_iff check_c6b1965e2153_26 e
example : tests check_c6b1965e2153_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海口市噪声污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ddd9d9650db7
原文节选
第二十七条（节选）　本办法规定的违法行为，依法决定由综合行政执法部门实施处罚的，从其规定。
处理依据转引核对
-/
def check_c6b1965e2153_27 : Rule :=
  ⟨"本办法规定的违法行为，依法决定由综合行政执法部门实施处罚的", "从其规定", .refer⟩
theorem rule_c6b1965e2153_27 (e : Evidence) :
    inspectCase check_c6b1965e2153_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c6b1965e2153_27.situation = .yes ∧ e.responseScope check_c6b1965e2153_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c6b1965e2153_27.branch e = .yes ∧
    e.record check_c6b1965e2153_27.branch check_c6b1965e2153_27.response = .yes :=
  documented_iff check_c6b1965e2153_27 e
example : tests check_c6b1965e2153_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第八十五条（节选）　本章规定由规划行政主管部门负责处理的违法行为，市人民政府根据国务院集中行使行政处罚权的决定确定由有关执法部门或者机构处理的，按照市人民政府的规定执行。
处理依据转引核对
-/
def check_bfbbf9ab7d58_85 : Rule :=
  ⟨"本章规定由规划行政主管部门负责处理的违法行为，市人民政府根据国务院集中行使行政处罚权的决定确定由有关执法部门或者机构处理的", "按照市人民政府的规定执行", .refer⟩
theorem rule_bfbbf9ab7d58_85 (e : Evidence) :
    inspectCase check_bfbbf9ab7d58_85 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bfbbf9ab7d58_85.situation = .yes ∧ e.responseScope check_bfbbf9ab7d58_85.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bfbbf9ab7d58_85.branch e = .yes ∧
    e.record check_bfbbf9ab7d58_85.branch check_bfbbf9ab7d58_85.response = .yes :=
  documented_iff check_bfbbf9ab7d58_85 e
example : tests check_bfbbf9ab7d58_85 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第八十一条（节选）　水行政主管部门以及有关行政主管部门不按照本条例规定履行职责的，对直接负责的主管人员和直接责任人员依法给予行政处分。
处分对象及认定核对
-/
def check_e7d249ff2f7c_81 : Rule :=
  ⟨"水行政主管部门以及有关行政主管部门不按照本条例规定履行职责的", "对直接负责的主管人员和直接责任人员依法给予行政处分", .discipline⟩
theorem rule_e7d249ff2f7c_81 (e : Evidence) :
    inspectCase check_e7d249ff2f7c_81 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e7d249ff2f7c_81.situation = .yes ∧ e.responseScope check_e7d249ff2f7c_81.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e7d249ff2f7c_81.branch e = .yes ∧
    e.record check_e7d249ff2f7c_81.branch check_e7d249ff2f7c_81.response = .yes :=
  documented_iff check_e7d249ff2f7c_81 e
example : tests check_e7d249ff2f7c_81 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海口市城市黄线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c660a6f80
原文节选
第十八条（节选）　违反本办法规定，在城市黄线范围内未依法取得规划许可或者未按照规划许可要求建设的，由城市管理综合行政执法部门依法采取措施予以制止，责令恢复原状或限期改正，并依法给予行政处罚。
责令事项及前提核对
-/
def check_4d59b310d134_18 : Rule :=
  ⟨"违反本办法规定，在城市黄线范围内未依法取得规划许可或者未按照规划许可要求建设的", "由城市管理综合行政执法部门依法采取措施予以制止，责令恢复原状或限期改正，并依法给予行政处罚", .rectify⟩
theorem rule_4d59b310d134_18 (e : Evidence) :
    inspectCase check_4d59b310d134_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4d59b310d134_18.situation = .yes ∧ e.responseScope check_4d59b310d134_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4d59b310d134_18.branch e = .yes ∧
    e.record check_4d59b310d134_18.branch check_4d59b310d134_18.response = .yes :=
  documented_iff check_4d59b310d134_18 e
example : tests check_4d59b310d134_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《海口市城市黄线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c660a6f80
原文节选
第二十条（节选）　本办法规定的行政违法行为，根据国务院相对集中行政处罚权的规定已经确定集中由城市管理综合行政执法部门处理的，从其规定。
处理依据转引核对
-/
def check_4d59b310d134_20 : Rule :=
  ⟨"本办法规定的行政违法行为，根据国务院相对集中行政处罚权的规定已经确定集中由城市管理综合行政执法部门处理的", "从其规定", .refer⟩
theorem rule_4d59b310d134_20 (e : Evidence) :
    inspectCase check_4d59b310d134_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4d59b310d134_20.situation = .yes ∧ e.responseScope check_4d59b310d134_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4d59b310d134_20.branch e = .yes ∧
    e.record check_4d59b310d134_20.branch check_4d59b310d134_20.response = .yes :=
  documented_iff check_4d59b310d134_20 e
example : tests check_4d59b310d134_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第四十二条（节选）　违反本条例第二十五条、第二十六条规定，擅自移植树木的，由综合行政执法部门处该树木价值三倍的罚款。
处罚条件及认定核对
-/
def check_3b0caa63b752_42 : Rule :=
  ⟨"违反本条例第二十五条、第二十六条规定，擅自移植树木的", "由综合行政执法部门处该树木价值三倍的罚款", .impose⟩
theorem rule_3b0caa63b752_42 (e : Evidence) :
    inspectCase check_3b0caa63b752_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3b0caa63b752_42.situation = .yes ∧ e.responseScope check_3b0caa63b752_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3b0caa63b752_42.branch e = .yes ∧
    e.record check_3b0caa63b752_42.branch check_3b0caa63b752_42.response = .yes :=
  documented_iff check_3b0caa63b752_42 e
example : tests check_3b0caa63b752_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海口市房地产中介服务管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b26a28b4e15b7
原文节选
第三十三条（节选）　本办法规定的违法行为，依法决定由综合行政执法部门实施处罚的，从其规定。
处理依据转引核对
-/
def check_30a32e3b248e_33 : Rule :=
  ⟨"本办法规定的违法行为，依法决定由综合行政执法部门实施处罚的", "从其规定", .refer⟩
theorem rule_30a32e3b248e_33 (e : Evidence) :
    inspectCase check_30a32e3b248e_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_30a32e3b248e_33.situation = .yes ∧ e.responseScope check_30a32e3b248e_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_30a32e3b248e_33.branch e = .yes ∧
    e.record check_30a32e3b248e_33.branch check_30a32e3b248e_33.response = .yes :=
  documented_iff check_30a32e3b248e_33 e
example : tests check_30a32e3b248e_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海口市民办教育促进和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f706860e5
原文节选
第三十六条（节选）　违反本办法规定的其他情形，依照《中华人民共和国民办教育促进法》、《中华人民共和国民办教育促进法实施条例》等有关法律、法规处罚。
处理依据转引核对
-/
def check_039f9bb9df6c_36 : Rule :=
  ⟨"违反本办法规定的其他情形", "依照《中华人民共和国民办教育促进法》、《中华人民共和国民办教育促进法实施条例》等有关法律、法规处罚", .refer⟩
theorem rule_039f9bb9df6c_36 (e : Evidence) :
    inspectCase check_039f9bb9df6c_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_039f9bb9df6c_36.situation = .yes ∧ e.responseScope check_039f9bb9df6c_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_039f9bb9df6c_36.branch e = .yes ∧
    e.record check_039f9bb9df6c_36.branch check_039f9bb9df6c_36.response = .yes :=
  documented_iff check_039f9bb9df6c_36 e
example : tests check_039f9bb9df6c_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海口市江东新区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b8081c6676a65
原文节选
第二十三条（节选）　违反本条例第十九条第一项规定，向水体违法排放水污染物的，依照国家和本省有关水污染的法律、法规予以处罚。
处理依据转引核对
-/
def check_12485d76007f_23 : Rule :=
  ⟨"违反本条例第十九条第一项规定，向水体违法排放水污染物的", "依照国家和本省有关水污染的法律、法规予以处罚", .refer⟩
theorem rule_12485d76007f_23 (e : Evidence) :
    inspectCase check_12485d76007f_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_12485d76007f_23.situation = .yes ∧ e.responseScope check_12485d76007f_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_12485d76007f_23.branch e = .yes ∧
    e.record check_12485d76007f_23.branch check_12485d76007f_23.response = .yes :=
  documented_iff check_12485d76007f_23 e
example : tests check_12485d76007f_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海口市江东新区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b8081c6676a65
原文节选
第二十六条（节选）　实施本条例规定的违法行为，同时违反自然保护区管理或者红树林保护等有关法律、法规规定的，依照有关法律、法规予以处罚。
处理依据转引核对
-/
def check_12485d76007f_26 : Rule :=
  ⟨"实施本条例规定的违法行为，同时违反自然保护区管理或者红树林保护等有关法律、法规规定的", "依照有关法律、法规予以处罚", .refer⟩
theorem rule_12485d76007f_26 (e : Evidence) :
    inspectCase check_12485d76007f_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_12485d76007f_26.situation = .yes ∧ e.responseScope check_12485d76007f_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_12485d76007f_26.branch e = .yes ∧
    e.record check_12485d76007f_26.branch check_12485d76007f_26.response = .yes :=
  documented_iff check_12485d76007f_26 e
example : tests check_12485d76007f_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海口市烟花爆竹管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688821c1f14f3
原文节选
第二十一条（节选）　违反本规定的行为，根据国务院相对集中行政处罚权的规定已经确定集中由综合行政执法部门处理的，从其规定。
处理依据转引核对
-/
def check_5e25d388b7e0_21 : Rule :=
  ⟨"违反本规定的行为，根据国务院相对集中行政处罚权的规定已经确定集中由综合行政执法部门处理的", "从其规定", .refer⟩
theorem rule_5e25d388b7e0_21 (e : Evidence) :
    inspectCase check_5e25d388b7e0_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5e25d388b7e0_21.situation = .yes ∧ e.responseScope check_5e25d388b7e0_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5e25d388b7e0_21.branch e = .yes ∧
    e.record check_5e25d388b7e0_21.branch check_5e25d388b7e0_21.response = .yes :=
  documented_iff check_5e25d388b7e0_21 e
example : tests check_5e25d388b7e0_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海口市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcb562b84ae5
原文节选
第三十条（节选）　违反本条例规定的行为，本条例未设定处罚的，依照有关法律、法规的规定处罚。
处理依据转引核对
-/
def check_a85441047056_30 : Rule :=
  ⟨"违反本条例规定的行为，本条例未设定处罚的", "依照有关法律、法规的规定处罚", .refer⟩
theorem rule_a85441047056_30 (e : Evidence) :
    inspectCase check_a85441047056_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a85441047056_30.situation = .yes ∧ e.responseScope check_a85441047056_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a85441047056_30.branch e = .yes ∧
    e.record check_a85441047056_30.branch check_a85441047056_30.response = .yes :=
  documented_iff check_a85441047056_30 e
example : tests check_a85441047056_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第四十二条（节选）　违反本办法第六条第一款规定，生产、销售超标电动自行车的，由质监、工商部门按照各自职责分工，依法没收车辆和违法所得，处销售车辆（包括已售出的和未售出的车辆）货值等值以上3倍以下的罚款；情节严重的，依法吊销生产许可证、营业执照。
处罚条件及认定核对
-/
def check_c6156c519629_42 : Rule :=
  ⟨"违反本办法第六条第一款规定，生产、销售超标电动自行车的", "由质监、工商部门按照各自职责分工，依法没收车辆和违法所得，处销售车辆（包括已售出的和未售出的车辆）货值等值以上3倍以下的罚款", .impose⟩
theorem rule_c6156c519629_42 (e : Evidence) :
    inspectCase check_c6156c519629_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c6156c519629_42.situation = .yes ∧ e.responseScope check_c6156c519629_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c6156c519629_42.branch e = .yes ∧
    e.record check_c6156c519629_42.branch check_c6156c519629_42.response = .yes :=
  documented_iff check_c6156c519629_42 e
example : tests check_c6156c519629_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第四十七条（节选）　违反本办法第十八条规定，伪造、变造电动自行车号牌、行驶证的，处200元罚款；伪造、变造超标电动自行车临时通行号牌、行驶证的，处500元罚款。
处罚条件及认定核对
-/
def check_c6156c519629_47 : Rule :=
  ⟨"违反本办法第十八条规定，伪造、变造电动自行车号牌、行驶证的", "处200元罚款", .impose⟩
theorem rule_c6156c519629_47 (e : Evidence) :
    inspectCase check_c6156c519629_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c6156c519629_47.situation = .yes ∧ e.responseScope check_c6156c519629_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c6156c519629_47.branch e = .yes ∧
    e.record check_c6156c519629_47.branch check_c6156c519629_47.response = .yes :=
  documented_iff check_c6156c519629_47 e
example : tests check_c6156c519629_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第四十九条（节选）　违反第三十四条第二款规定，驾驶超标电动自行车在机动车道或者没有划分机动车道、非机动车道、人行道的道路上逆向行驶的，处200元罚款。
处罚条件及认定核对
-/
def check_c6156c519629_49 : Rule :=
  ⟨"违反第三十四条第二款规定，驾驶超标电动自行车在机动车道或者没有划分机动车道、非机动车道、人行道的道路上逆向行驶的", "处200元罚款", .impose⟩
theorem rule_c6156c519629_49 (e : Evidence) :
    inspectCase check_c6156c519629_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c6156c519629_49.situation = .yes ∧ e.responseScope check_c6156c519629_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c6156c519629_49.branch e = .yes ∧
    e.record check_c6156c519629_49.branch check_c6156c519629_49.response = .yes :=
  documented_iff check_c6156c519629_49 e
example : tests check_c6156c519629_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第五十一条（节选）　驾驶电动自行车违反本办法第三十七条第（二）、（五）、（八）项规定的，处20元罚款；违反第（三）、（四）、（六）、（七）、（九）项规定的，处40元罚款。
处罚条件及认定核对
-/
def check_c6156c519629_51 : Rule :=
  ⟨"驾驶电动自行车违反本办法第三十七条第（二）、（五）、（八）项规定的", "处20元罚款", .impose⟩
theorem rule_c6156c519629_51 (e : Evidence) :
    inspectCase check_c6156c519629_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c6156c519629_51.situation = .yes ∧ e.responseScope check_c6156c519629_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c6156c519629_51.branch e = .yes ∧
    e.record check_c6156c519629_51.branch check_c6156c519629_51.response = .yes :=
  documented_iff check_c6156c519629_51 e
example : tests check_c6156c519629_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第五十三条（节选）　违反本办法第三十九条规定，电动自行车、超标电动自行车未按照规定地点停放的，对电动自行车可以作拖移处理并处20元罚款；对超标电动自行车可以作拖移处理并处40元罚款。
处罚条件及认定核对
-/
def check_c6156c519629_53 : Rule :=
  ⟨"违反本办法第三十九条规定，电动自行车、超标电动自行车未按照规定地点停放的", "对电动自行车可以作拖移处理并处20元罚款", .impose⟩
theorem rule_c6156c519629_53 (e : Evidence) :
    inspectCase check_c6156c519629_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c6156c519629_53.situation = .yes ∧ e.responseScope check_c6156c519629_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c6156c519629_53.branch e = .yes ∧
    e.record check_c6156c519629_53.branch check_c6156c519629_53.response = .yes :=
  documented_iff check_c6156c519629_53 e
example : tests check_c6156c519629_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海口市社区居民委员会服务场所建设保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c62144ce2
原文节选
第二十条（节选）　建设单位违反国有建设用地使用权出让合同关于社区居委会服务场所建设义务约定的，依法追究违约责任。
追责前提及认定核对
-/
def check_55762765ede7_20 : Rule :=
  ⟨"建设单位违反国有建设用地使用权出让合同关于社区居委会服务场所建设义务约定的", "依法追究违约责任", .liability⟩
theorem rule_55762765ede7_20 (e : Evidence) :
    inspectCase check_55762765ede7_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_55762765ede7_20.situation = .yes ∧ e.responseScope check_55762765ede7_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_55762765ede7_20.branch e = .yes ∧
    e.record check_55762765ede7_20.branch check_55762765ede7_20.response = .yes :=
  documented_iff check_55762765ede7_20 e
example : tests check_55762765ede7_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海口市龙塘饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682cea087a0696
原文节选
第二十九条（节选）　本规定规定由生态环境保护等行政主管部门处理的违法行为，根据国务院、省人民政府相对集中行政处罚权的规定集中由综合行政执法部门处理的，从其规定。
处理依据转引核对
-/
def check_c3860c10e9f3_29 : Rule :=
  ⟨"本规定规定由生态环境保护等行政主管部门处理的违法行为，根据国务院、省人民政府相对集中行政处罚权的规定集中由综合行政执法部门处理的", "从其规定", .refer⟩
theorem rule_c3860c10e9f3_29 (e : Evidence) :
    inspectCase check_c3860c10e9f3_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c3860c10e9f3_29.situation = .yes ∧ e.responseScope check_c3860c10e9f3_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c3860c10e9f3_29.branch e = .yes ∧
    e.record check_c3860c10e9f3_29.branch check_c3860c10e9f3_29.response = .yes :=
  documented_iff check_c3860c10e9f3_29 e
example : tests check_c3860c10e9f3_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
