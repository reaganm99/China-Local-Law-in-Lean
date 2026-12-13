import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《岳麓山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06017026a37e5
原文节选
第二十八条（节选）　违反本条例规定的其他行为，依照《风景名胜区条例》等有关法律、法规处罚。
处理依据转引核对
-/
def check_b07c18552faf_28 : Rule :=
  ⟨"违反本条例规定的其他行为", "依照《风景名胜区条例》等有关法律、法规处罚", .refer⟩
theorem rule_b07c18552faf_28 (e : Evidence) :
    inspectCase check_b07c18552faf_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b07c18552faf_28.situation = .yes ∧ e.responseScope check_b07c18552faf_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b07c18552faf_28.branch e = .yes ∧
    e.record check_b07c18552faf_28.branch check_b07c18552faf_28.response = .yes :=
  documented_iff check_b07c18552faf_28 e
example : tests check_b07c18552faf_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《岳麓山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06017026a37e5
原文节选
第二十九条（节选）　违反本条例规定，法律法规规定由相关行政管理部门处罚的，相关行政管理部门可以委托岳麓山风景名胜区管理机构实施处罚。
处罚条件及认定核对
-/
def check_b07c18552faf_29 : Rule :=
  ⟨"违反本条例规定，法律法规规定由相关行政管理部门处罚的", "相关行政管理部门可以委托岳麓山风景名胜区管理机构实施处罚", .impose⟩
theorem rule_b07c18552faf_29 (e : Evidence) :
    inspectCase check_b07c18552faf_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b07c18552faf_29.situation = .yes ∧ e.responseScope check_b07c18552faf_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b07c18552faf_29.branch e = .yes ∧
    e.record check_b07c18552faf_29.branch check_b07c18552faf_29.response = .yes :=
  documented_iff check_b07c18552faf_29 e
example : tests check_b07c18552faf_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《浏阳河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4509ac96d3d
原文节选
第十九条（节选）　违反本条例规定，有关法律、法规规定处罚的，从其规定。
处理依据转引核对
-/
def check_9723e4b8a9b8_19 : Rule :=
  ⟨"违反本条例规定，有关法律、法规规定处罚的", "从其规定", .refer⟩
theorem rule_9723e4b8a9b8_19 (e : Evidence) :
    inspectCase check_9723e4b8a9b8_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9723e4b8a9b8_19.situation = .yes ∧ e.responseScope check_9723e4b8a9b8_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9723e4b8a9b8_19.branch e = .yes ∧
    e.record check_9723e4b8a9b8_19.branch check_9723e4b8a9b8_19.response = .yes :=
  documented_iff check_9723e4b8a9b8_19 e
example : tests check_9723e4b8a9b8_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第五十条（节选）　管理中心没有按照本条例规定建立住房公积金相关管理制度或者管理中心工作人员违反住房公积金相关管理制度，导致住房公积金发生重大风险的，由市监察部门对主管人员和其他直接责任人员依法给予行政处分。
处分对象及认定核对
-/
def check_1d3b17c1168b_50 : Rule :=
  ⟨"管理中心没有按照本条例规定建立住房公积金相关管理制度或者管理中心工作人员违反住房公积金相关管理制度，导致住房公积金发生重大风险的", "由市监察部门对主管人员和其他直接责任人员依法给予行政处分", .discipline⟩
theorem rule_1d3b17c1168b_50 (e : Evidence) :
    inspectCase check_1d3b17c1168b_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1d3b17c1168b_50.situation = .yes ∧ e.responseScope check_1d3b17c1168b_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1d3b17c1168b_50.branch e = .yes ∧
    e.record check_1d3b17c1168b_50.branch check_1d3b17c1168b_50.response = .yes :=
  documented_iff check_1d3b17c1168b_50 e
example : tests check_1d3b17c1168b_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第四十条（节选）　违反本条例的其他行为，由相关行政管理部门依法处罚。
处罚条件及认定核对
-/
def check_8cd18d6a2722_40 : Rule :=
  ⟨"违反本条例的其他行为", "由相关行政管理部门依法处罚", .impose⟩
theorem rule_8cd18d6a2722_40 (e : Evidence) :
    inspectCase check_8cd18d6a2722_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8cd18d6a2722_40.situation = .yes ∧ e.responseScope check_8cd18d6a2722_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8cd18d6a2722_40.branch e = .yes ∧
    e.record check_8cd18d6a2722_40.branch check_8cd18d6a2722_40.response = .yes :=
  documented_iff check_8cd18d6a2722_40 e
example : tests check_8cd18d6a2722_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第四十六条（节选）　违反第十九条第二款，第三十条，第三十二条第二、三、四、五、六项的规定，擅自关闭、闲置或者拆除第三十九条第二款规定的生活垃圾处理设施、场所的，依照《中华人民共和国生态环境法典》等相关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_010ccf4d1ae8_46 : Rule :=
  ⟨"违反第十九条第二款，第三十条，第三十二条第二、三、四、五、六项的规定，擅自关闭、闲置或者拆除第三十九条第二款规定的生活垃圾处理设施、场所的", "依照《中华人民共和国生态环境法典》等相关法律、法规的规定予以处罚", .refer⟩
theorem rule_010ccf4d1ae8_46 (e : Evidence) :
    inspectCase check_010ccf4d1ae8_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_010ccf4d1ae8_46.situation = .yes ∧ e.responseScope check_010ccf4d1ae8_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_010ccf4d1ae8_46.branch e = .yes ∧
    e.record check_010ccf4d1ae8_46.branch check_010ccf4d1ae8_46.response = .yes :=
  documented_iff check_010ccf4d1ae8_46 e
example : tests check_010ccf4d1ae8_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第五十一条（节选）　违反本条例第十九条第二款、第二十三条第二款、第二十四条第一款、第四十一条第二款、第四十四条等有关规定，依照相关法律、法规，由相关部门追究法律责任。
处理依据转引核对
-/
def check_23dc8af0ed94_51 : Rule :=
  ⟨"违反本条例第十九条第二款、第二十三条第二款、第二十四条第一款、第四十一条第二款、第四十四条等有关规定", "依照相关法律、法规，由相关部门追究法律责任", .refer⟩
theorem rule_23dc8af0ed94_51 (e : Evidence) :
    inspectCase check_23dc8af0ed94_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_23dc8af0ed94_51.situation = .yes ∧ e.responseScope check_23dc8af0ed94_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_23dc8af0ed94_51.branch e = .yes ∧
    e.record check_23dc8af0ed94_51.branch check_23dc8af0ed94_51.response = .yes :=
  documented_iff check_23dc8af0ed94_51 e
example : tests check_23dc8af0ed94_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《长沙市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d19224d90
原文节选
第二十七条（节选）　违反本条例其他规定，相关法律、法规已规定法律责任的，依法追究法律责任。
追责前提及认定核对
-/
def check_34afc8529bbb_27 : Rule :=
  ⟨"违反本条例其他规定，相关法律、法规已规定法律责任的", "依法追究法律责任", .liability⟩
theorem rule_34afc8529bbb_27 (e : Evidence) :
    inspectCase check_34afc8529bbb_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_34afc8529bbb_27.situation = .yes ∧ e.responseScope check_34afc8529bbb_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_34afc8529bbb_27.branch e = .yes ∧
    e.record check_34afc8529bbb_27.branch check_34afc8529bbb_27.response = .yes :=
  documented_iff check_34afc8529bbb_27 e
example : tests check_34afc8529bbb_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长沙市株树桥水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282673c368fe
原文节选
第二十六条（节选）　违反本条例其他规定的，由水利、环境保护、林业、农业等行政主管部门按照各自职责，责令当事人改正，并依据有关法律法规予以处罚。
处罚条件及认定核对
-/
def check_d35091af297d_26 : Rule :=
  ⟨"违反本条例其他规定的", "由水利、环境保护、林业、农业等行政主管部门按照各自职责，责令当事人改正，并依据有关法律法规予以处罚", .impose⟩
theorem rule_d35091af297d_26 (e : Evidence) :
    inspectCase check_d35091af297d_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d35091af297d_26.situation = .yes ∧ e.responseScope check_d35091af297d_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d35091af297d_26.branch e = .yes ∧
    e.record check_d35091af297d_26.branch check_d35091af297d_26.response = .yes :=
  documented_iff check_d35091af297d_26 e
example : tests check_d35091af297d_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第四十六条（节选）　违反本条例第三十二条第二款第一项规定，由农业农村行政主管部门依法处罚。
处罚条件及认定核对
-/
def check_93c037c72ffe_46 : Rule :=
  ⟨"违反本条例第三十二条第二款第一项规定", "由农业农村行政主管部门依法处罚", .impose⟩
theorem rule_93c037c72ffe_46 (e : Evidence) :
    inspectCase check_93c037c72ffe_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_93c037c72ffe_46.situation = .yes ∧ e.responseScope check_93c037c72ffe_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_93c037c72ffe_46.branch e = .yes ∧
    e.record check_93c037c72ffe_46.branch check_93c037c72ffe_46.response = .yes :=
  documented_iff check_93c037c72ffe_46 e
example : tests check_93c037c72ffe_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第四十五条（节选）　违反本条例其他规定，有关法律法规规定处罚的，从其规定。
处理依据转引核对
-/
def check_4f541893adba_45 : Rule :=
  ⟨"违反本条例其他规定，有关法律法规规定处罚的", "从其规定", .refer⟩
theorem rule_4f541893adba_45 (e : Evidence) :
    inspectCase check_4f541893adba_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4f541893adba_45.situation = .yes ∧ e.responseScope check_4f541893adba_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4f541893adba_45.branch e = .yes ∧
    e.record check_4f541893adba_45.branch check_4f541893adba_45.response = .yes :=
  documented_iff check_4f541893adba_45 e
example : tests check_4f541893adba_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《长沙市灰汤地热资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a447ed554f9f
原文节选
第三十三条（节选）　违反本条例其他规定，有关法律、法规规定处罚的，从其规定。
处理依据转引核对
-/
def check_6e79316bbad8_33 : Rule :=
  ⟨"违反本条例其他规定，有关法律、法规规定处罚的", "从其规定", .refer⟩
theorem rule_6e79316bbad8_33 (e : Evidence) :
    inspectCase check_6e79316bbad8_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6e79316bbad8_33.situation = .yes ∧ e.responseScope check_6e79316bbad8_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6e79316bbad8_33.branch e = .yes ∧
    e.record check_6e79316bbad8_33.branch check_6e79316bbad8_33.response = .yes :=
  documented_iff check_6e79316bbad8_33 e
example : tests check_6e79316bbad8_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《长沙市炭河里遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb11a1dd776b
原文节选
第三十八条（节选）　违反本条例其他规定，相关法律、法规已规定法律责任的，依法追究法律责任。
追责前提及认定核对
-/
def check_fe561022b93d_38 : Rule :=
  ⟨"违反本条例其他规定，相关法律、法规已规定法律责任的", "依法追究法律责任", .liability⟩
theorem rule_fe561022b93d_38 (e : Evidence) :
    inspectCase check_fe561022b93d_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fe561022b93d_38.situation = .yes ∧ e.responseScope check_fe561022b93d_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fe561022b93d_38.branch e = .yes ∧
    e.record check_fe561022b93d_38.branch check_fe561022b93d_38.response = .yes :=
  documented_iff check_fe561022b93d_38 e
example : tests check_fe561022b93d_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第六十条（节选）　违反本条例规定的其他行为，法律法规规定了处罚措施的，依照法律法规规定处罚。
处理依据转引核对
-/
def check_9a13eacbc090_60 : Rule :=
  ⟨"违反本条例规定的其他行为，法律法规规定了处罚措施的", "依照法律法规规定处罚", .refer⟩
theorem rule_9a13eacbc090_60 (e : Evidence) :
    inspectCase check_9a13eacbc090_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9a13eacbc090_60.situation = .yes ∧ e.responseScope check_9a13eacbc090_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9a13eacbc090_60.branch e = .yes ∧
    e.record check_9a13eacbc090_60.branch check_9a13eacbc090_60.response = .yes :=
  documented_iff check_9a13eacbc090_60 e
example : tests check_9a13eacbc090_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《长沙市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817db085877
原文节选
第二十六条（节选）　违反本条例第十二条规定，减收、缓收、免收新菜地开发建设基金的，由市、县（市）人民政府责令限期缴纳新菜地开发建设基金；对批准减收、缓收、免收新菜地开发建设基金的直接负责的主管人员和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_3da03c6a3dc5_26 : Rule :=
  ⟨"违反本条例第十二条规定，减收、缓收、免收新菜地开发建设基金的", "由市、县（市）人民政府责令限期缴纳新菜地开发建设基金", .rectify⟩
theorem rule_3da03c6a3dc5_26 (e : Evidence) :
    inspectCase check_3da03c6a3dc5_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3da03c6a3dc5_26.situation = .yes ∧ e.responseScope check_3da03c6a3dc5_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3da03c6a3dc5_26.branch e = .yes ∧
    e.record check_3da03c6a3dc5_26.branch check_3da03c6a3dc5_26.response = .yes :=
  documented_iff check_3da03c6a3dc5_26 e
example : tests check_3da03c6a3dc5_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《长沙市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817db085877
原文节选
第三十条（节选）　违反本条例其他规定，相关法律、法规已规定法律责任的，由相关行政主管部门依法追究法律责任。
追责前提及认定核对
-/
def check_3da03c6a3dc5_30 : Rule :=
  ⟨"违反本条例其他规定，相关法律、法规已规定法律责任的", "由相关行政主管部门依法追究法律责任", .liability⟩
theorem rule_3da03c6a3dc5_30 (e : Evidence) :
    inspectCase check_3da03c6a3dc5_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3da03c6a3dc5_30.situation = .yes ∧ e.responseScope check_3da03c6a3dc5_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3da03c6a3dc5_30.branch e = .yes ∧
    e.record check_3da03c6a3dc5_30.branch check_3da03c6a3dc5_30.response = .yes :=
  documented_iff check_3da03c6a3dc5_30 e
example : tests check_3da03c6a3dc5_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第六十九条（节选）　市住房和城乡建设、交通运输行政主管部门未履行本条例规定的监督管理职责，有玩忽职守、滥用职权、徇私舞弊行为的，依法追究直接负责的主管人员和其他直接责任人员的责任。
追责前提及认定核对
-/
def check_22e2bec29548_69 : Rule :=
  ⟨"市住房和城乡建设、交通运输行政主管部门未履行本条例规定的监督管理职责，有玩忽职守、滥用职权、徇私舞弊行为的", "依法追究直接负责的主管人员和其他直接责任人员的责任", .liability⟩
theorem rule_22e2bec29548_69 (e : Evidence) :
    inspectCase check_22e2bec29548_69 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_22e2bec29548_69.situation = .yes ∧ e.responseScope check_22e2bec29548_69.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_22e2bec29548_69.branch e = .yes ∧
    e.record check_22e2bec29548_69.branch check_22e2bec29548_69.response = .yes :=
  documented_iff check_22e2bec29548_69 e
example : tests check_22e2bec29548_69 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长沙铜官窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0e30d57684
原文节选
第三十五条（节选）　违反本条例其他规定，相关法律、法规已规定法律责任的，由相关行政管理部门依法追究法律责任。
追责前提及认定核对
-/
def check_ccf8c61819f7_35 : Rule :=
  ⟨"违反本条例其他规定，相关法律、法规已规定法律责任的", "由相关行政管理部门依法追究法律责任", .liability⟩
theorem rule_ccf8c61819f7_35 (e : Evidence) :
    inspectCase check_ccf8c61819f7_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ccf8c61819f7_35.situation = .yes ∧ e.responseScope check_ccf8c61819f7_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ccf8c61819f7_35.branch e = .yes ∧
    e.record check_ccf8c61819f7_35.branch check_ccf8c61819f7_35.response = .yes :=
  documented_iff check_ccf8c61819f7_35 e
example : tests check_ccf8c61819f7_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
