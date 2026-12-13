import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第四十一条（节选）　违反本条例第十一条规定，产品标识不符合要求，或者违反本条例第十二条规定，未按照规定附有说明书的，由质量技术监督部门或者工商行政管理部门按照各自职责予以责令改正；情节严重或者拒不改正的，责令停止生产、销售，处违法生产、销售产品货值金额百分之三十以下的罚款；有违法所得的，并处没收违法所得。
责令事项及前提核对
-/
def check_2515c7d45b79_41 : Rule :=
  ⟨"违反本条例第十一条规定，产品标识不符合要求，或者违反本条例第十二条规定，未按照规定附有说明书的", "由质量技术监督部门或者工商行政管理部门按照各自职责予以责令改正", .rectify⟩
theorem rule_2515c7d45b79_41 (e : Evidence) :
    inspectCase check_2515c7d45b79_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2515c7d45b79_41.situation = .yes ∧ e.responseScope check_2515c7d45b79_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2515c7d45b79_41.branch e = .yes ∧
    e.record check_2515c7d45b79_41.branch check_2515c7d45b79_41.response = .yes :=
  documented_iff check_2515c7d45b79_41 e
example : tests check_2515c7d45b79_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第四十二条（节选）　（二）违反本条例第十五条第一款第三项规定，销售超过安全使用期或者失效日期的产品的，依照《中华人民共和国产品质量法》第五十二条关于销售失效、变质的产品的处罚规定处罚。
处理依据转引核对
-/
def check_2515c7d45b79_42 : Rule :=
  ⟨"（二）违反本条例第十五条第一款第三项规定，销售超过安全使用期或者失效日期的产品的", "依照《中华人民共和国产品质量法》第五十二条关于销售失效、变质的产品的处罚规定处罚", .refer⟩
theorem rule_2515c7d45b79_42 (e : Evidence) :
    inspectCase check_2515c7d45b79_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2515c7d45b79_42.situation = .yes ∧ e.responseScope check_2515c7d45b79_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2515c7d45b79_42.branch e = .yes ∧
    e.record check_2515c7d45b79_42.branch check_2515c7d45b79_42.response = .yes :=
  documented_iff check_2515c7d45b79_42 e
example : tests check_2515c7d45b79_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第四十八条（节选）　举办单位违反本条例第三十二条第二款规定，使用会展活动名称和标识时，实施混淆行为，引人误认为是其他举办单位的会展活动或者与其存在特定联系，违反反不正当竞争法律、法规规定的，由市场监管部门予以处罚。
处罚条件及认定核对
-/
def check_56181f5cf451_48 : Rule :=
  ⟨"举办单位违反本条例第三十二条第二款规定，使用会展活动名称和标识时，实施混淆行为，引人误认为是其他举办单位的会展活动或者与其存在特定联系，违反反不正当竞争法律、法规规定的", "由市场监管部门予以处罚", .impose⟩
theorem rule_56181f5cf451_48 (e : Evidence) :
    inspectCase check_56181f5cf451_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_56181f5cf451_48.situation = .yes ∧ e.responseScope check_56181f5cf451_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_56181f5cf451_48.branch e = .yes ∧
    e.record check_56181f5cf451_48.branch check_56181f5cf451_48.response = .yes :=
  documented_iff check_56181f5cf451_48 e
example : tests check_56181f5cf451_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第四十九条（节选）　举办单位违反本条例第三十三条第一款规定，发布虚假或者引人误解的信息，违反反不正当竞争、广告等法律、法规规定的，由市场监管部门予以处罚。
处罚条件及认定核对
-/
def check_56181f5cf451_49 : Rule :=
  ⟨"举办单位违反本条例第三十三条第一款规定，发布虚假或者引人误解的信息，违反反不正当竞争、广告等法律、法规规定的", "由市场监管部门予以处罚", .impose⟩
theorem rule_56181f5cf451_49 (e : Evidence) :
    inspectCase check_56181f5cf451_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_56181f5cf451_49.situation = .yes ∧ e.responseScope check_56181f5cf451_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_56181f5cf451_49.branch e = .yes ∧
    e.record check_56181f5cf451_49.branch check_56181f5cf451_49.response = .yes :=
  documented_iff check_56181f5cf451_49 e
example : tests check_56181f5cf451_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第五十二条（节选）　商务部门和其他有关部门工作人员在会展活动管理中未按照本条例规定履行监督检查职责，造成不良影响的，依法给予处分。
处分对象及认定核对
-/
def check_56181f5cf451_52 : Rule :=
  ⟨"商务部门和其他有关部门工作人员在会展活动管理中未按照本条例规定履行监督检查职责，造成不良影响的", "依法给予处分", .discipline⟩
theorem rule_56181f5cf451_52 (e : Evidence) :
    inspectCase check_56181f5cf451_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_56181f5cf451_52.situation = .yes ∧ e.responseScope check_56181f5cf451_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_56181f5cf451_52.branch e = .yes ∧
    e.record check_56181f5cf451_52.branch check_56181f5cf451_52.response = .yes :=
  documented_iff check_56181f5cf451_52 e
example : tests check_56181f5cf451_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第八十二条（节选）　违反本规定第五十一条规定，业主委员会委员、物业服务企业、自行管理执行机构或者代理记账机构挪用、侵占公共收益的，由区房屋行政管理部门追回挪用、侵占的公共收益，并归还业主，没收违法所得，并处挪用、侵占金额二倍以下的罚款；挪用、侵占公共收益构成犯罪的，依法追究直接负责的主管人员和其他直接责任人员的刑事责任。
处罚条件及认定核对
-/
def check_8951bc663b8b_82 : Rule :=
  ⟨"违反本规定第五十一条规定，业主委员会委员、物业服务企业、自行管理执行机构或者代理记账机构挪用、侵占公共收益的", "由区房屋行政管理部门追回挪用、侵占的公共收益，并归还业主，没收违法所得，并处挪用、侵占金额二倍以下的罚款", .impose⟩
theorem rule_8951bc663b8b_82 (e : Evidence) :
    inspectCase check_8951bc663b8b_82 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8951bc663b8b_82.situation = .yes ∧ e.responseScope check_8951bc663b8b_82.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8951bc663b8b_82.branch e = .yes ∧
    e.record check_8951bc663b8b_82.branch check_8951bc663b8b_82.response = .yes :=
  documented_iff check_8951bc663b8b_82 e
example : tests check_8951bc663b8b_82 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文节选
第三十八条（节选）　违反本条例规定，未经批准擅自取用地下水的，由市水务局责令其停止取水，并限期将深井填实。
责令事项及前提核对
-/
def check_40a5d7374c2c_38 : Rule :=
  ⟨"违反本条例规定，未经批准擅自取用地下水的", "由市水务局责令其停止取水，并限期将深井填实", .rectify⟩
theorem rule_40a5d7374c2c_38 (e : Evidence) :
    inspectCase check_40a5d7374c2c_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_40a5d7374c2c_38.situation = .yes ∧ e.responseScope check_40a5d7374c2c_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_40a5d7374c2c_38.branch e = .yes ∧
    e.record check_40a5d7374c2c_38.branch check_40a5d7374c2c_38.response = .yes :=
  documented_iff check_40a5d7374c2c_38 e
example : tests check_40a5d7374c2c_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《上海市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232
原文节选
第三十条（节选）　市或者区绿化行政管理部门对违反本条例的行为给予处罚的，应当向当事人出具行政处罚决定书。
处罚条件及认定核对
-/
def check_90f9289fdf52_30 : Rule :=
  ⟨"市或者区绿化行政管理部门对违反本条例的行为给予处罚的", "应当向当事人出具行政处罚决定书", .impose⟩
theorem rule_90f9289fdf52_30 (e : Evidence) :
    inspectCase check_90f9289fdf52_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_90f9289fdf52_30.situation = .yes ∧ e.responseScope check_90f9289fdf52_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_90f9289fdf52_30.branch e = .yes ∧
    e.record check_90f9289fdf52_30.branch check_90f9289fdf52_30.response = .yes :=
  documented_iff check_90f9289fdf52_30 e
example : tests check_90f9289fdf52_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第四十八条（节选）　违反本条例规定，未按建筑的具体保护要求设置、改建相关设施，擅自改变优秀历史建筑的使用性质、内部设计使用功能，或者从事危害建筑安全活动的，由市房屋管理部门或者区房屋管理部门责令其限期改正，并可以处该优秀历史建筑重置价百分之二以上百分之二十以下的罚款。
责令事项及前提核对
-/
def check_2fb566997ab1_48 : Rule :=
  ⟨"违反本条例规定，未按建筑的具体保护要求设置、改建相关设施，擅自改变优秀历史建筑的使用性质、内部设计使用功能，或者从事危害建筑安全活动的", "由市房屋管理部门或者区房屋管理部门责令其限期改正，并可以处该优秀历史建筑重置价百分之二以上百分之二十以下的罚款", .rectify⟩
theorem rule_2fb566997ab1_48 (e : Evidence) :
    inspectCase check_2fb566997ab1_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2fb566997ab1_48.situation = .yes ∧ e.responseScope check_2fb566997ab1_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2fb566997ab1_48.branch e = .yes ∧
    e.record check_2fb566997ab1_48.branch check_2fb566997ab1_48.response = .yes :=
  documented_iff check_2fb566997ab1_48 e
example : tests check_2fb566997ab1_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第五十条（节选）　违反本条例规定，对优秀历史建筑的修缮不符合建筑的具体保护要求或者相关技术规范的，由市房屋管理部门或者区房屋管理部门责令其限期改正、恢复原状，并可以处该优秀历史建筑重置价百分之三以上百分之三十以下的罚款。
责令事项及前提核对
-/
def check_2fb566997ab1_50 : Rule :=
  ⟨"违反本条例规定，对优秀历史建筑的修缮不符合建筑的具体保护要求或者相关技术规范的", "由市房屋管理部门或者区房屋管理部门责令其限期改正、恢复原状，并可以处该优秀历史建筑重置价百分之三以上百分之三十以下的罚款", .rectify⟩
theorem rule_2fb566997ab1_50 (e : Evidence) :
    inspectCase check_2fb566997ab1_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2fb566997ab1_50.situation = .yes ∧ e.responseScope check_2fb566997ab1_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2fb566997ab1_50.branch e = .yes ∧
    e.record check_2fb566997ab1_50.branch check_2fb566997ab1_50.response = .yes :=
  documented_iff check_2fb566997ab1_50 e
example : tests check_2fb566997ab1_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文节选
第三十九条（节选）　国家工作人员在规划制定、实施中滥用职权、玩忽职守、徇私舞弊或者有其他违法行为的，依法追究责任。
追责前提及认定核对
-/
def check_0cdb7b1f3301_39 : Rule :=
  ⟨"国家工作人员在规划制定、实施中滥用职权、玩忽职守、徇私舞弊或者有其他违法行为的", "依法追究责任", .liability⟩
theorem rule_0cdb7b1f3301_39 (e : Evidence) :
    inspectCase check_0cdb7b1f3301_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0cdb7b1f3301_39.situation = .yes ∧ e.responseScope check_0cdb7b1f3301_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0cdb7b1f3301_39.branch e = .yes ∧
    e.record check_0cdb7b1f3301_39.branch check_0cdb7b1f3301_39.response = .yes :=
  documented_iff check_0cdb7b1f3301_39 e
example : tests check_0cdb7b1f3301_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第五十一条（节选）　法律、法规对其他鉴定机构、其他鉴定人未取得执业资格从事司法鉴定活动以及其他违法违规行为有处罚规定的，从其规定。
处理依据转引核对
-/
def check_48d2c42b3aa9_51 : Rule :=
  ⟨"法律、法规对其他鉴定机构、其他鉴定人未取得执业资格从事司法鉴定活动以及其他违法违规行为有处罚规定的", "从其规定", .refer⟩
theorem rule_48d2c42b3aa9_51 (e : Evidence) :
    inspectCase check_48d2c42b3aa9_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_48d2c42b3aa9_51.situation = .yes ∧ e.responseScope check_48d2c42b3aa9_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_48d2c42b3aa9_51.branch e = .yes ∧
    e.record check_48d2c42b3aa9_51.branch check_48d2c42b3aa9_51.response = .yes :=
  documented_iff check_48d2c42b3aa9_51 e
example : tests check_48d2c42b3aa9_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第五十七条（节选）　对违反本条例第四十一条第一款规定造成违法建设的设计单位，由规划行政管理部门处以设计费百分之二十至百分之一百的罚款。
处罚条件及认定核对
-/
def check_f9563f9fdfd6_57 : Rule :=
  ⟨"对违反本条例第四十一条第一款规定造成违法建设的设计单位", "由规划行政管理部门处以设计费百分之二十至百分之一百的罚款", .impose⟩
theorem rule_f9563f9fdfd6_57 (e : Evidence) :
    inspectCase check_f9563f9fdfd6_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9563f9fdfd6_57.situation = .yes ∧ e.responseScope check_f9563f9fdfd6_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9563f9fdfd6_57.branch e = .yes ∧
    e.record check_f9563f9fdfd6_57.branch check_f9563f9fdfd6_57.response = .yes :=
  documented_iff check_f9563f9fdfd6_57 e
example : tests check_f9563f9fdfd6_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第六十一条（节选）　规划行政管理部门作出责令停止建设或者限期拆除的决定后，当事人不停止建设或者逾期不拆除的，由项目所在地区人民政府责令有关部门采取查封施工现场、强制拆除等措施。
责令事项及前提核对
-/
def check_f9563f9fdfd6_61 : Rule :=
  ⟨"规划行政管理部门作出责令停止建设或者限期拆除的决定后，当事人不停止建设或者逾期不拆除的", "由项目所在地区人民政府责令有关部门采取查封施工现场、强制拆除等措施", .rectify⟩
theorem rule_f9563f9fdfd6_61 (e : Evidence) :
    inspectCase check_f9563f9fdfd6_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9563f9fdfd6_61.situation = .yes ∧ e.responseScope check_f9563f9fdfd6_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9563f9fdfd6_61.branch e = .yes ∧
    e.record check_f9563f9fdfd6_61.branch check_f9563f9fdfd6_61.response = .yes :=
  documented_iff check_f9563f9fdfd6_61 e
example : tests check_f9563f9fdfd6_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第一百零六条（节选）　违反本条例规定，排放大气污染物，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_8cf39f0bccc5_106 : Rule :=
  ⟨"违反本条例规定，排放大气污染物，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_8cf39f0bccc5_106 (e : Evidence) :
    inspectCase check_8cf39f0bccc5_106 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8cf39f0bccc5_106.situation = .yes ∧ e.responseScope check_8cf39f0bccc5_106.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8cf39f0bccc5_106.branch e = .yes ∧
    e.record check_8cf39f0bccc5_106.branch check_8cf39f0bccc5_106.response = .yes :=
  documented_iff check_8cf39f0bccc5_106 e
example : tests check_8cf39f0bccc5_106 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d
原文节选
第四十六条（节选）　本市各级人民政府未履行对义务教育经费保障职责的，依法由上级人民政府责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
责令事项及前提核对
-/
def check_3cfef4b3db1f_46 : Rule :=
  ⟨"本市各级人民政府未履行对义务教育经费保障职责的", "依法由上级人民政府责令限期改正", .rectify⟩
theorem rule_3cfef4b3db1f_46 (e : Evidence) :
    inspectCase check_3cfef4b3db1f_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3cfef4b3db1f_46.situation = .yes ∧ e.responseScope check_3cfef4b3db1f_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3cfef4b3db1f_46.branch e = .yes ∧
    e.record check_3cfef4b3db1f_46.branch check_3cfef4b3db1f_46.response = .yes :=
  documented_iff check_3cfef4b3db1f_46 e
example : tests check_3cfef4b3db1f_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《上海市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d
原文节选
第四十八条（节选）　适龄儿童、少年的父母或者其他法定监护人无正当理由未依照本办法规定送适龄儿童、少年入学接受义务教育的，由当地区教育行政部门或者乡镇人民政府给予批评教育，责令限期改正。
责令事项及前提核对
-/
def check_3cfef4b3db1f_48 : Rule :=
  ⟨"适龄儿童、少年的父母或者其他法定监护人无正当理由未依照本办法规定送适龄儿童、少年入学接受义务教育的", "由当地区教育行政部门或者乡镇人民政府给予批评教育，责令限期改正", .rectify⟩
theorem rule_3cfef4b3db1f_48 (e : Evidence) :
    inspectCase check_3cfef4b3db1f_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3cfef4b3db1f_48.situation = .yes ∧ e.responseScope check_3cfef4b3db1f_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3cfef4b3db1f_48.branch e = .yes ∧
    e.record check_3cfef4b3db1f_48.branch check_3cfef4b3db1f_48.response = .yes :=
  documented_iff check_3cfef4b3db1f_48 e
example : tests check_3cfef4b3db1f_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《上海市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d
原文节选
第五十条（节选）　对擅自改变新建居民区配套建设的学校使用性质的，按照《上海市城乡规划条例》的有关规定予以处罚。
处理依据转引核对
-/
def check_3cfef4b3db1f_50 : Rule :=
  ⟨"对擅自改变新建居民区配套建设的学校使用性质的", "按照《上海市城乡规划条例》的有关规定予以处罚", .refer⟩
theorem rule_3cfef4b3db1f_50 (e : Evidence) :
    inspectCase check_3cfef4b3db1f_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3cfef4b3db1f_50.situation = .yes ∧ e.responseScope check_3cfef4b3db1f_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3cfef4b3db1f_50.branch e = .yes ∧
    e.record check_3cfef4b3db1f_50.branch check_3cfef4b3db1f_50.response = .yes :=
  documented_iff check_3cfef4b3db1f_50 e
example : tests check_3cfef4b3db1f_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第五十七条（节选）　有义务协助代表执行代表职务而拒绝履行义务的，有关单位应当予以批评教育，直至依法给予处分。
处分对象及认定核对
-/
def check_862463fa6200_57 : Rule :=
  ⟨"有义务协助代表执行代表职务而拒绝履行义务的", "有关单位应当予以批评教育，直至依法给予处分", .discipline⟩
theorem rule_862463fa6200_57 (e : Evidence) :
    inspectCase check_862463fa6200_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_862463fa6200_57.situation = .yes ∧ e.responseScope check_862463fa6200_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_862463fa6200_57.branch e = .yes ∧
    e.record check_862463fa6200_57.branch check_862463fa6200_57.response = .yes :=
  documented_iff check_862463fa6200_57 e
example : tests check_862463fa6200_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f49fff84047ec
原文节选
第五十一条（节选）　违反本办法第二十二条第二款规定，瓶装液化石油气销售业务经营者未记录或者未如实记录客户身份信息、购买数量和用途，或者向身份不明、拒绝身份查验的客户进行销售的，由住房城乡建设管理部门责令改正；拒不改正的，处十万元以上五十万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处十万元以下罚款。
责令事项及前提核对
-/
def check_aad980fae7a9_51 : Rule :=
  ⟨"违反本办法第二十二条第二款规定，瓶装液化石油气销售业务经营者未记录或者未如实记录客户身份信息、购买数量和用途，或者向身份不明、拒绝身份查验的客户进行销售的", "由住房城乡建设管理部门责令改正", .rectify⟩
theorem rule_aad980fae7a9_51 (e : Evidence) :
    inspectCase check_aad980fae7a9_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aad980fae7a9_51.situation = .yes ∧ e.responseScope check_aad980fae7a9_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aad980fae7a9_51.branch e = .yes ∧
    e.record check_aad980fae7a9_51.branch check_aad980fae7a9_51.response = .yes :=
  documented_iff check_aad980fae7a9_51 e
example : tests check_aad980fae7a9_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《上海市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f47cb43496
原文节选
第二十三条（节选）　对违反《中华人民共和国集会游行示威法》和本办法的，依法追究集会、游行、示威的负责人和直接责任人员的法律责任。
追责前提及认定核对
-/
def check_eb353d980f9d_23 : Rule :=
  ⟨"对违反《中华人民共和国集会游行示威法》和本办法的", "依法追究集会、游行、示威的负责人和直接责任人员的法律责任", .liability⟩
theorem rule_eb353d980f9d_23 (e : Evidence) :
    inspectCase check_eb353d980f9d_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eb353d980f9d_23.situation = .yes ∧ e.responseScope check_eb353d980f9d_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eb353d980f9d_23.branch e = .yes ∧
    e.record check_eb353d980f9d_23.branch check_eb353d980f9d_23.response = .yes :=
  documented_iff check_eb353d980f9d_23 e
example : tests check_eb353d980f9d_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be
原文节选
第四十条（节选）　违反本条例有关规定的行为以及被审计单位违反国家规定的财政收支、财务收支行为，法律、行政法规已有处理、处罚规定的，从其规定。
处理依据转引核对
-/
def check_6bc15019d46f_40 : Rule :=
  ⟨"违反本条例有关规定的行为以及被审计单位违反国家规定的财政收支、财务收支行为，法律、行政法规已有处理、处罚规定的", "从其规定", .refer⟩
theorem rule_6bc15019d46f_40 (e : Evidence) :
    inspectCase check_6bc15019d46f_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6bc15019d46f_40.situation = .yes ∧ e.responseScope check_6bc15019d46f_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6bc15019d46f_40.branch e = .yes ∧
    e.record check_6bc15019d46f_40.branch check_6bc15019d46f_40.response = .yes :=
  documented_iff check_6bc15019d46f_40 e
example : tests check_6bc15019d46f_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《上海市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01
原文节选
第四十二条（节选）　违反本条例规定，擅自改变公共体育设施使用性质的，按照国务院《公共文化体育设施条例》的规定予以处罚。
处理依据转引核对
-/
def check_35b03af98b37_42 : Rule :=
  ⟨"违反本条例规定，擅自改变公共体育设施使用性质的", "按照国务院《公共文化体育设施条例》的规定予以处罚", .refer⟩
theorem rule_35b03af98b37_42 (e : Evidence) :
    inspectCase check_35b03af98b37_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_35b03af98b37_42.situation = .yes ∧ e.responseScope check_35b03af98b37_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_35b03af98b37_42.branch e = .yes ∧
    e.record check_35b03af98b37_42.branch check_35b03af98b37_42.response = .yes :=
  documented_iff check_35b03af98b37_42 e
example : tests check_35b03af98b37_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第三十七条（节选）　从事征兵工作的人员在征兵工作中不依法履行职责，玩忽职守、弄虚作假、徇私舞弊、收受贿赂尚不够刑事处罚的，由其所在单位予以行政处分。
处分对象及认定核对
-/
def check_881baf7c18cf_37 : Rule :=
  ⟨"从事征兵工作的人员在征兵工作中不依法履行职责，玩忽职守、弄虚作假、徇私舞弊、收受贿赂尚不够刑事处罚的", "由其所在单位予以行政处分", .discipline⟩
theorem rule_881baf7c18cf_37 (e : Evidence) :
    inspectCase check_881baf7c18cf_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_881baf7c18cf_37.situation = .yes ∧ e.responseScope check_881baf7c18cf_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_881baf7c18cf_37.branch e = .yes ∧
    e.record check_881baf7c18cf_37.branch check_881baf7c18cf_37.response = .yes :=
  documented_iff check_881baf7c18cf_37 e
example : tests check_881baf7c18cf_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市新建住宅交付使用许可规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786d36d81ab1
原文节选
第九条（节选）　住宅建设单位违反本规定，未取得新建住宅交付使用许可证擅自交付使用新建住宅的，区房屋行政管理部门应当责令停止交付使用，限期改正，处以交付使用住宅销售额千分之五以上千分之十以下的罚款，并可以降低其房地产开发经营资质等级。
责令事项及前提核对
-/
def check_9f837567d3ad_9 : Rule :=
  ⟨"住宅建设单位违反本规定，未取得新建住宅交付使用许可证擅自交付使用新建住宅的", "区房屋行政管理部门应当责令停止交付使用，限期改正，处以交付使用住宅销售额千分之五以上千分之十以下的罚款，并可以降低其房地产开发经营资质等级", .rectify⟩
theorem rule_9f837567d3ad_9 (e : Evidence) :
    inspectCase check_9f837567d3ad_9 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9f837567d3ad_9.situation = .yes ∧ e.responseScope check_9f837567d3ad_9.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9f837567d3ad_9.branch e = .yes ∧
    e.record check_9f837567d3ad_9.branch check_9f837567d3ad_9.response = .yes :=
  documented_iff check_9f837567d3ad_9 e
example : tests check_9f837567d3ad_9 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第八十四条（节选）　违反本条例第七十九条规定，大型企业违反法律、法规规定或者合同约定，拒绝或者拖延支付中小民营经济组织账款的，依法承担法律责任。
追责前提及认定核对
-/
def check_c452535b2b0c_84 : Rule :=
  ⟨"违反本条例第七十九条规定，大型企业违反法律、法规规定或者合同约定，拒绝或者拖延支付中小民营经济组织账款的", "依法承担法律责任", .liability⟩
theorem rule_c452535b2b0c_84 (e : Evidence) :
    inspectCase check_c452535b2b0c_84 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c452535b2b0c_84.situation = .yes ∧ e.responseScope check_c452535b2b0c_84.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c452535b2b0c_84.branch e = .yes ∧
    e.record check_c452535b2b0c_84.branch check_c452535b2b0c_84.response = .yes :=
  documented_iff check_c452535b2b0c_84 e
example : tests check_c452535b2b0c_84 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市水产养殖保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe51e136127
原文节选
第二十五条（节选）　渔政监督管理人员玩忽职守、徇私舞弊的，应由渔政监督管理机构给予行政处分。
处分对象及认定核对
-/
def check_9902f1bb7bab_25 : Rule :=
  ⟨"渔政监督管理人员玩忽职守、徇私舞弊的", "应由渔政监督管理机构给予行政处分", .discipline⟩
theorem rule_9902f1bb7bab_25 (e : Evidence) :
    inspectCase check_9902f1bb7bab_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9902f1bb7bab_25.situation = .yes ∧ e.responseScope check_9902f1bb7bab_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9902f1bb7bab_25.branch e = .yes ∧
    e.record check_9902f1bb7bab_25.branch check_9902f1bb7bab_25.response = .yes :=
  documented_iff check_9902f1bb7bab_25 e
example : tests check_9902f1bb7bab_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市水产养殖保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe51e136127
原文节选
第二十六条（节选）　违反本规定情节严重构成犯罪的，由司法机关依法追究刑事责任。
追责前提及认定核对
-/
def check_9902f1bb7bab_26 : Rule :=
  ⟨"违反本规定情节严重构成犯罪的", "由司法机关依法追究刑事责任", .liability⟩
theorem rule_9902f1bb7bab_26 (e : Evidence) :
    inspectCase check_9902f1bb7bab_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9902f1bb7bab_26.situation = .yes ∧ e.responseScope check_9902f1bb7bab_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9902f1bb7bab_26.branch e = .yes ∧
    e.record check_9902f1bb7bab_26.branch check_9902f1bb7bab_26.response = .yes :=
  documented_iff check_9902f1bb7bab_26 e
example : tests check_9902f1bb7bab_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第四十三条（节选）　违反本条例规定，情节严重构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_8e8be50d9280_43 : Rule :=
  ⟨"违反本条例规定，情节严重构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_8e8be50d9280_43 (e : Evidence) :
    inspectCase check_8e8be50d9280_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8e8be50d9280_43.situation = .yes ∧ e.responseScope check_8e8be50d9280_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8e8be50d9280_43.branch e = .yes ∧
    e.record check_8e8be50d9280_43.branch check_8e8be50d9280_43.response = .yes :=
  documented_iff check_8e8be50d9280_43 e
example : tests check_8e8be50d9280_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第十七条（节选）　消费者因购买、使用商品或者接受服务，生命权、身体权、健康权、姓名权、肖像权、名誉权、荣誉权和隐私权等人身权益受到侵害的，有权要求经营者依法予以赔偿。
赔偿和致损归属核对
-/
def check_f4f5dee5a30b_17 : Rule :=
  ⟨"消费者因购买、使用商品或者接受服务，生命权、身体权、健康权、姓名权、肖像权、名誉权、荣誉权和隐私权等人身权益受到侵害的", "有权要求经营者依法予以赔偿", .compensate⟩
theorem rule_f4f5dee5a30b_17 (e : Evidence) :
    inspectCase check_f4f5dee5a30b_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f4f5dee5a30b_17.situation = .yes ∧ e.responseScope check_f4f5dee5a30b_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f4f5dee5a30b_17.branch e = .yes ∧
    e.record check_f4f5dee5a30b_17.branch check_f4f5dee5a30b_17.response = .yes :=
  documented_iff check_f4f5dee5a30b_17 e
example : tests check_f4f5dee5a30b_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第六十一条（节选）　（二）违反本条例第三十四条第二项规定，未按照要求分类处置生活垃圾的，责令限期改正；逾期不改正的，处五万元以上五十万元以下罚款；情节严重的，吊销其生活垃圾经营服务许可证。
责令事项及前提核对
-/
def check_247de5fb2342_61 : Rule :=
  ⟨"（二）违反本条例第三十四条第二项规定，未按照要求分类处置生活垃圾的", "责令限期改正", .rectify⟩
theorem rule_247de5fb2342_61 (e : Evidence) :
    inspectCase check_247de5fb2342_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_247de5fb2342_61.situation = .yes ∧ e.responseScope check_247de5fb2342_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_247de5fb2342_61.branch e = .yes ∧
    e.record check_247de5fb2342_61.branch check_247de5fb2342_61.response = .yes :=
  documented_iff check_247de5fb2342_61 e
example : tests check_247de5fb2342_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文节选
第四十二条（节选）　违反本条例第三十三条第二项至第五项规定，泄露统计资料的，对直接负责的主管人员和其他直接责任人员，由任免机关或者监察机关依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_09241ef1afe9_42 : Rule :=
  ⟨"违反本条例第三十三条第二项至第五项规定，泄露统计资料的", "对直接负责的主管人员和其他直接责任人员，由任免机关或者监察机关依法给予处分", .discipline⟩
theorem rule_09241ef1afe9_42 (e : Evidence) :
    inspectCase check_09241ef1afe9_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_09241ef1afe9_42.situation = .yes ∧ e.responseScope check_09241ef1afe9_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_09241ef1afe9_42.branch e = .yes ∧
    e.record check_09241ef1afe9_42.branch check_09241ef1afe9_42.response = .yes :=
  documented_iff check_09241ef1afe9_42 e
example : tests check_09241ef1afe9_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第六十八条（节选）　违反本条例第十九条第一款规定，使用明令淘汰的用能设备或者生产工艺的，由市或者区相关行政管理部门责令停止使用，没收国家明令淘汰的用能设备；情节严重的，报请本级人民政府按照国务院规定的权限责令停业整顿或者关闭。
责令事项及前提核对
-/
def check_0ed908e1adff_68 : Rule :=
  ⟨"违反本条例第十九条第一款规定，使用明令淘汰的用能设备或者生产工艺的", "由市或者区相关行政管理部门责令停止使用，没收国家明令淘汰的用能设备", .rectify⟩
theorem rule_0ed908e1adff_68 (e : Evidence) :
    inspectCase check_0ed908e1adff_68 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ed908e1adff_68.situation = .yes ∧ e.responseScope check_0ed908e1adff_68.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ed908e1adff_68.branch e = .yes ∧
    e.record check_0ed908e1adff_68.branch check_0ed908e1adff_68.response = .yes :=
  documented_iff check_0ed908e1adff_68 e
example : tests check_0ed908e1adff_68 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第七十五条（节选）　国家工作人员在节能管理工作中滥用职权、玩忽职守、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分。
追责前提及认定核对
-/
def check_0ed908e1adff_75 : Rule :=
  ⟨"国家工作人员在节能管理工作中滥用职权、玩忽职守、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_0ed908e1adff_75 (e : Evidence) :
    inspectCase check_0ed908e1adff_75 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ed908e1adff_75.situation = .yes ∧ e.responseScope check_0ed908e1adff_75.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ed908e1adff_75.branch e = .yes ∧
    e.record check_0ed908e1adff_75.branch check_0ed908e1adff_75.response = .yes :=
  documented_iff check_0ed908e1adff_75 e
example : tests check_0ed908e1adff_75 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a3808c7b707e3
原文节选
第二十六条（节选）　接受、利用捐献的遗体，违反法律规定，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_ab8a3b0368e8_26 : Rule :=
  ⟨"接受、利用捐献的遗体，违反法律规定，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_ab8a3b0368e8_26 (e : Evidence) :
    inspectCase check_ab8a3b0368e8_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ab8a3b0368e8_26.situation = .yes ∧ e.responseScope check_ab8a3b0368e8_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ab8a3b0368e8_26.branch e = .yes ∧
    e.record check_ab8a3b0368e8_26.branch check_ab8a3b0368e8_26.response = .yes :=
  documented_iff check_ab8a3b0368e8_26 e
example : tests check_ab8a3b0368e8_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市音像制品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
原文节选
第三十六条（节选）　从事音像制品经营活动，违反国家有关市场监管法律、法规的，由市场监管部门依照有关法律、法规给予行政处罚。
处罚条件及认定核对
-/
def check_1b77d9107148_36 : Rule :=
  ⟨"从事音像制品经营活动，违反国家有关市场监管法律、法规的", "由市场监管部门依照有关法律、法规给予行政处罚", .impose⟩
theorem rule_1b77d9107148_36 (e : Evidence) :
    inspectCase check_1b77d9107148_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1b77d9107148_36.situation = .yes ∧ e.responseScope check_1b77d9107148_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1b77d9107148_36.branch e = .yes ∧
    e.record check_1b77d9107148_36.branch check_1b77d9107148_36.response = .yes :=
  documented_iff check_1b77d9107148_36 e
example : tests check_1b77d9107148_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第六十二条（节选）　对各级政府及有关部门违反本条例的，责令改正；对负有直接责任的主管人员和其他直接责任人员依法追究行政责任。
责令事项及前提核对
-/
def check_9b22b1f1488f_62 : Rule :=
  ⟨"对各级政府及有关部门违反本条例的", "责令改正", .rectify⟩
theorem rule_9b22b1f1488f_62 (e : Evidence) :
    inspectCase check_9b22b1f1488f_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9b22b1f1488f_62.situation = .yes ∧ e.responseScope check_9b22b1f1488f_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9b22b1f1488f_62.branch e = .yes ∧
    e.record check_9b22b1f1488f_62.branch check_9b22b1f1488f_62.response = .yes :=
  documented_iff check_9b22b1f1488f_62 e
example : tests check_9b22b1f1488f_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
