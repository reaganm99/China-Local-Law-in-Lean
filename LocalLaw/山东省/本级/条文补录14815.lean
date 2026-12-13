import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《山东省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd0f5a0d4c
原文节选
第三十七条（节选）　县级以上人民政府、有关部门和机构及其工作人员在国有资产监督管理工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_d4ffc7ba2a70_37 : Rule :=
  ⟨"县级以上人民政府、有关部门和机构及其工作人员在国有资产监督管理工作中滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_d4ffc7ba2a70_37 (e : Evidence) :
    inspectCase check_d4ffc7ba2a70_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d4ffc7ba2a70_37.situation = .yes ∧ e.responseScope check_d4ffc7ba2a70_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d4ffc7ba2a70_37.branch e = .yes ∧
    e.record check_d4ffc7ba2a70_37.branch check_d4ffc7ba2a70_37.response = .yes :=
  documented_iff check_d4ffc7ba2a70_37 e
example : tests check_d4ffc7ba2a70_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第六十一条（节选）　对违反本条例的行为，法律、行政法规已有处罚规定的，依照其规定执行。
处理依据转引核对
-/
def check_980f8451f170_61 : Rule :=
  ⟨"对违反本条例的行为，法律、行政法规已有处罚规定的", "依照其规定执行", .refer⟩
theorem rule_980f8451f170_61 (e : Evidence) :
    inspectCase check_980f8451f170_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_980f8451f170_61.situation = .yes ∧ e.responseScope check_980f8451f170_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_980f8451f170_61.branch e = .yes ∧
    e.record check_980f8451f170_61.branch check_980f8451f170_61.response = .yes :=
  documented_iff check_980f8451f170_61 e
example : tests check_980f8451f170_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文节选
第五十条（节选）　因固体废物污染环境、破坏生态造成生态环境损害的，国家规定的机关或者法律规定的组织有权请求侵权人承担修复责任、赔偿损失和有关费用。
赔偿和致损归属核对
-/
def check_0655d78b77ae_50 : Rule :=
  ⟨"因固体废物污染环境、破坏生态造成生态环境损害的", "国家规定的机关或者法律规定的组织有权请求侵权人承担修复责任、赔偿损失和有关费用", .compensate⟩
theorem rule_0655d78b77ae_50 (e : Evidence) :
    inspectCase check_0655d78b77ae_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0655d78b77ae_50.situation = .yes ∧ e.responseScope check_0655d78b77ae_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0655d78b77ae_50.branch e = .yes ∧
    e.record check_0655d78b77ae_50.branch check_0655d78b77ae_50.response = .yes :=
  documented_iff check_0655d78b77ae_50 e
example : tests check_0655d78b77ae_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第三十六条（节选）　国有林场和林业行政主管部门的工作人员玩忽职守，滥用职权，徇私舞弊的，由所在单位或者有关机关给予行政处分；构成犯罪的，由司法机关依法追究刑事责任。
处分对象及认定核对
-/
def check_da28f18c756f_36 : Rule :=
  ⟨"国有林场和林业行政主管部门的工作人员玩忽职守，滥用职权，徇私舞弊的", "由所在单位或者有关机关给予行政处分", .discipline⟩
theorem rule_da28f18c756f_36 (e : Evidence) :
    inspectCase check_da28f18c756f_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_da28f18c756f_36.situation = .yes ∧ e.responseScope check_da28f18c756f_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_da28f18c756f_36.branch e = .yes ∧
    e.record check_da28f18c756f_36.branch check_da28f18c756f_36.response = .yes :=
  documented_iff check_da28f18c756f_36 e
example : tests check_da28f18c756f_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第七十三条（节选）　建设单位和个人未取得验线确认书擅自开工或者继续施工的，由城乡规划主管部门责令停止建设，限期改正；逾期不改正的，处一万元以上三万元以下的罚款。
责令事项及前提核对
-/
def check_7633544400d9_73 : Rule :=
  ⟨"建设单位和个人未取得验线确认书擅自开工或者继续施工的", "由城乡规划主管部门责令停止建设，限期改正", .rectify⟩
theorem rule_7633544400d9_73 (e : Evidence) :
    inspectCase check_7633544400d9_73 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7633544400d9_73.situation = .yes ∧ e.responseScope check_7633544400d9_73.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7633544400d9_73.branch e = .yes ∧
    e.record check_7633544400d9_73.branch check_7633544400d9_73.response = .yes :=
  documented_iff check_7633544400d9_73 e
example : tests check_7633544400d9_73 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《山东省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848957607a2
原文节选
第二十七条（节选）　对违反本条例的行为，法律、行政法规有明确规定的，依照法律、行政法规的规定处罚；法律、行政法规未作规定的，按照本条例的规定处罚。
处理依据转引核对
-/
def check_8b9c7bb76098_27 : Rule :=
  ⟨"对违反本条例的行为，法律、行政法规有明确规定的", "依照法律、行政法规的规定处罚", .refer⟩
theorem rule_8b9c7bb76098_27 (e : Evidence) :
    inspectCase check_8b9c7bb76098_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8b9c7bb76098_27.situation = .yes ∧ e.responseScope check_8b9c7bb76098_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8b9c7bb76098_27.branch e = .yes ∧
    e.record check_8b9c7bb76098_27.branch check_8b9c7bb76098_27.response = .yes :=
  documented_iff check_8b9c7bb76098_27 e
example : tests check_8b9c7bb76098_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《山东省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848957607a2
原文节选
第二十九条（节选）　违反本条例规定，在基本农田保护区内建窑、建房、建坟、挖砂、采石、采矿、取土、堆放固体废弃物、排放倾倒污染物或者从事其他活动破坏基本农田，毁坏种植条件的，由县级以上人民政府土地行政主管部门责令限期改正或者治理，恢复原种植条件，并可处占用基本农田的耕地开垦费一倍以上二倍以下的罚款；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_8b9c7bb76098_29 : Rule :=
  ⟨"违反本条例规定，在基本农田保护区内建窑、建房、建坟、挖砂、采石、采矿、取土、堆放固体废弃物、排放倾倒污染物或者从事其他活动破坏基本农田，毁坏种植条件的", "由县级以上人民政府土地行政主管部门责令限期改正或者治理，恢复原种植条件，并可处占用基本农田的耕地开垦费一倍以上二倍以下的罚款", .rectify⟩
theorem rule_8b9c7bb76098_29 (e : Evidence) :
    inspectCase check_8b9c7bb76098_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8b9c7bb76098_29.situation = .yes ∧ e.responseScope check_8b9c7bb76098_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8b9c7bb76098_29.branch e = .yes ∧
    e.record check_8b9c7bb76098_29.branch check_8b9c7bb76098_29.response = .yes :=
  documented_iff check_8b9c7bb76098_29 e
example : tests check_8b9c7bb76098_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《山东省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848957607a2
原文节选
第三十一条（节选）　侵占、挪用基本农田耕地开垦费、土地复垦费、基本农田保护补偿费用，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予行政处分。
追责前提及认定核对
-/
def check_8b9c7bb76098_31 : Rule :=
  ⟨"侵占、挪用基本农田耕地开垦费、土地复垦费、基本农田保护补偿费用，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_8b9c7bb76098_31 (e : Evidence) :
    inspectCase check_8b9c7bb76098_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8b9c7bb76098_31.situation = .yes ∧ e.responseScope check_8b9c7bb76098_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8b9c7bb76098_31.branch e = .yes ∧
    e.record check_8b9c7bb76098_31.branch check_8b9c7bb76098_31.response = .yes :=
  documented_iff check_8b9c7bb76098_31 e
example : tests check_8b9c7bb76098_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定；法律、行政法规未规定法律责任的，依照本条例的规定执行。
处理依据转引核对
-/
def check_9a5819594652_44 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已规定法律责任的", "从其规定", .refer⟩
theorem rule_9a5819594652_44 (e : Evidence) :
    inspectCase check_9a5819594652_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9a5819594652_44.situation = .yes ∧ e.responseScope check_9a5819594652_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9a5819594652_44.branch e = .yes ∧
    e.record check_9a5819594652_44.branch check_9a5819594652_44.response = .yes :=
  documented_iff check_9a5819594652_44 e
example : tests check_9a5819594652_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第四十六条（节选）　违反本条例规定，不符合国家强制性标准对产品进行过度包装的，由县级以上人民政府质量技术监督或者市场监管部门责令限期改正；逾期未改正的，处二千元以上二万元以下罚款。
责令事项及前提核对
-/
def check_9a5819594652_46 : Rule :=
  ⟨"违反本条例规定，不符合国家强制性标准对产品进行过度包装的", "由县级以上人民政府质量技术监督或者市场监管部门责令限期改正", .rectify⟩
theorem rule_9a5819594652_46 (e : Evidence) :
    inspectCase check_9a5819594652_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9a5819594652_46.situation = .yes ∧ e.responseScope check_9a5819594652_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9a5819594652_46.branch e = .yes ∧
    e.record check_9a5819594652_46.branch check_9a5819594652_46.response = .yes :=
  documented_iff check_9a5819594652_46 e
example : tests check_9a5819594652_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第四十七条（节选）　违反本条例规定，在有条件使用非常规水资源的地区，将自来水作为城市道路清扫、城市绿化、景观用水或者洗车使用的，由县级以上人民政府确定的部门责令改正，处三千元以上三万元以下罚款。
责令事项及前提核对
-/
def check_9a5819594652_47 : Rule :=
  ⟨"违反本条例规定，在有条件使用非常规水资源的地区，将自来水作为城市道路清扫、城市绿化、景观用水或者洗车使用的", "由县级以上人民政府确定的部门责令改正，处三千元以上三万元以下罚款", .rectify⟩
theorem rule_9a5819594652_47 (e : Evidence) :
    inspectCase check_9a5819594652_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9a5819594652_47.situation = .yes ∧ e.responseScope check_9a5819594652_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9a5819594652_47.branch e = .yes ∧
    e.record check_9a5819594652_47.branch check_9a5819594652_47.response = .yes :=
  documented_iff check_9a5819594652_47 e
example : tests check_9a5819594652_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第四十八条（节选）　违反本条例规定，超市、商场等商品零售场所免费提供塑料袋的，由县级以上人民政府工商行政管理部门或者市场监管部门责令限期改正；逾期未改正的，处五百元以上五千元以下罚款。
责令事项及前提核对
-/
def check_9a5819594652_48 : Rule :=
  ⟨"违反本条例规定，超市、商场等商品零售场所免费提供塑料袋的", "由县级以上人民政府工商行政管理部门或者市场监管部门责令限期改正", .rectify⟩
theorem rule_9a5819594652_48 (e : Evidence) :
    inspectCase check_9a5819594652_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9a5819594652_48.situation = .yes ∧ e.responseScope check_9a5819594652_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9a5819594652_48.branch e = .yes ∧
    e.record check_9a5819594652_48.branch check_9a5819594652_48.response = .yes :=
  documented_iff check_9a5819594652_48 e
example : tests check_9a5819594652_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第五十条（节选）　违反本条例规定，新建、改建、扩建建设项目，建设单位未配套建设再生水利用设施的，由县级以上人民政府住房城乡建设主管部门或者其他有关部门责令限期改正；逾期未改正的，处十万元以上二十万元以下罚款。
责令事项及前提核对
-/
def check_9a5819594652_50 : Rule :=
  ⟨"违反本条例规定，新建、改建、扩建建设项目，建设单位未配套建设再生水利用设施的", "由县级以上人民政府住房城乡建设主管部门或者其他有关部门责令限期改正", .rectify⟩
theorem rule_9a5819594652_50 (e : Evidence) :
    inspectCase check_9a5819594652_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9a5819594652_50.situation = .yes ∧ e.responseScope check_9a5819594652_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9a5819594652_50.branch e = .yes ∧
    e.record check_9a5819594652_50.branch check_9a5819594652_50.response = .yes :=
  documented_iff check_9a5819594652_50 e
example : tests check_9a5819594652_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第五十一条（节选）　违反本条例规定，集中连片的渔业养殖区未建设配套的污水处理设施的，由县级以上人民政府环境保护主管部门责令限期改正；逾期未改正的，处三万元以上十万元以下罚款；情节严重的，可以责令停止生产。
责令事项及前提核对
-/
def check_9a5819594652_51 : Rule :=
  ⟨"违反本条例规定，集中连片的渔业养殖区未建设配套的污水处理设施的", "由县级以上人民政府环境保护主管部门责令限期改正", .rectify⟩
theorem rule_9a5819594652_51 (e : Evidence) :
    inspectCase check_9a5819594652_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9a5819594652_51.situation = .yes ∧ e.responseScope check_9a5819594652_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9a5819594652_51.branch e = .yes ∧
    e.record check_9a5819594652_51.branch check_9a5819594652_51.response = .yes :=
  documented_iff check_9a5819594652_51 e
example : tests check_9a5819594652_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第六十一条（节选）　违反本条例规定，港口岸线使用人投资建设港口等设施逾期六个月未达到最低投资限额的，由交通港口管理部门处以项目总投资额千分之二的罚款；逾期一年未达到最低投资限额的，处以项目总投资额千分之五的罚款；逾期二年未达到最低投资限额的，撤销港口岸线使用批准文件。
处罚条件及认定核对
-/
def check_4d5da570eeed_61 : Rule :=
  ⟨"违反本条例规定，港口岸线使用人投资建设港口等设施逾期六个月未达到最低投资限额的", "由交通港口管理部门处以项目总投资额千分之二的罚款", .impose⟩
theorem rule_4d5da570eeed_61 (e : Evidence) :
    inspectCase check_4d5da570eeed_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4d5da570eeed_61.situation = .yes ∧ e.responseScope check_4d5da570eeed_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4d5da570eeed_61.branch e = .yes ∧
    e.record check_4d5da570eeed_61.branch check_4d5da570eeed_61.response = .yes :=
  documented_iff check_4d5da570eeed_61 e
example : tests check_4d5da570eeed_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第三十四条（节选）　违反本条例第二十二条规定的，由邮政管理部门依法给予处分；对隐匿、毁弃、私拆、盗窃邮件，贪污、冒领用户款项的，由邮政管理部门追回赃款赃物，并可处以三万元以下的罚款；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_e6384622f691_34 : Rule :=
  ⟨"违反本条例第二十二条规定的", "由邮政管理部门依法给予处分", .discipline⟩
theorem rule_e6384622f691_34 (e : Evidence) :
    inspectCase check_e6384622f691_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e6384622f691_34.situation = .yes ∧ e.responseScope check_e6384622f691_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e6384622f691_34.branch e = .yes ∧
    e.record check_e6384622f691_34.branch check_e6384622f691_34.response = .yes :=
  documented_iff check_e6384622f691_34 e
example : tests check_e6384622f691_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
