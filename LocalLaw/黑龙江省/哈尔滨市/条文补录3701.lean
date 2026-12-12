import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《哈尔滨市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2c7a26c319c
原文节选
第十四条（节选）　因城市基础设施建设和旧区改建确需占用中小学校用地，占用后中小学校生均用地面积低于规定标准的，应当按照先建后拆的原则，在该区域内重新规划建设中小学校。
条件履责分支核对
-/
def check_88fd3e1c00e3_14 : Rule := ⟨"因城市基础设施建设和旧区改建确需占用中小学校用地，占用后中小学校生均用地面积低于规定标准的", .caseFact, "", .duty, "按照先建后拆的原则，在该区域内重新规划建设中小学校"⟩
theorem rule_88fd3e1c00e3_14 (e : Evidence) :
    favorable (review check_88fd3e1c00e3_14 e) ↔ supported check_88fd3e1c00e3_14 e :=
  review_iff check_88fd3e1c00e3_14 e
example : tests check_88fd3e1c00e3_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第四十九条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_bfd4409ecff7_49 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_bfd4409ecff7_49 (e : Evidence) :
    favorable (review check_bfd4409ecff7_49 e) ↔ supported check_bfd4409ecff7_49 e :=
  review_iff check_bfd4409ecff7_49 e
example : tests check_bfd4409ecff7_49 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第六十七条（节选）　市人民代表大会专门委员会、常务委员会工作机构在审查中认为规章、规范性文件与宪法、法律、行政法规或者本省、市的地方性法规相抵触，或者存在合法性问题的，可以向制定机关提出书面审查意见；
条件授权分支核对
-/
def check_bfd4409ecff7_67 : Rule := ⟨"市人民代表大会专门委员会、常务委员会工作机构在审查中认为规章、规范性文件与宪法、法律、行政法规或者本省、市的地方性法规相抵触，或者存在合法性问题的", .caseFact, "", .permission, "向制定机关提出书面审查意见"⟩
theorem rule_bfd4409ecff7_67 (e : Evidence) :
    favorable (review check_bfd4409ecff7_67 e) ↔ supported check_bfd4409ecff7_67 e :=
  review_iff check_bfd4409ecff7_67 e
example : tests check_bfd4409ecff7_67 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文节选
第十九条（节选）　在汛期或者发生突发情况时，城市公共排水设施维护运营单位应当在雨水排放量超过公共排水管网排放能力的区域，采取控制排放量和调整排放时间等应急措施，防止发生城市内涝。
当时履责分支核对
-/
def check_36aa82c3d685_19 : Rule := ⟨"在汛期或者发生突发情况时", .atEvent, "城市公共排水设施维护运营单位", .duty, "在雨水排放量超过公共排水管网排放能力的区域，采取控制排放量和调整排放时间等应急措施，防止发生城市内涝"⟩
theorem rule_36aa82c3d685_19 (e : Evidence) :
    favorable (review check_36aa82c3d685_19 e) ↔ supported check_36aa82c3d685_19 e :=
  review_iff check_36aa82c3d685_19 e
example : tests check_36aa82c3d685_19 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文节选
第二十二条（节选）　城市立交桥、道路隔离带等市政公用设施及高架道路下用地，适宜绿化的，应当实施绿化。
条件履责分支核对
-/
def check_89070957948b_22 : Rule := ⟨"城市立交桥、道路隔离带等市政公用设施及高架道路下用地，适宜绿化的", .caseFact, "", .duty, "实施绿化"⟩
theorem rule_89070957948b_22 (e : Evidence) :
    favorable (review check_89070957948b_22 e) ↔ supported check_89070957948b_22 e :=
  review_iff check_89070957948b_22 e
example : tests check_89070957948b_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文节选
第三十一条（节选）　建设单位取得土地使用权后不能在春、夏季开工建设的，应当实施临时绿化，利用植物覆盖裸露土地，防止扬尘。
条件履责分支核对
-/
def check_89070957948b_31 : Rule := ⟨"建设单位取得土地使用权后不能在春、夏季开工建设的", .caseFact, "", .duty, "实施临时绿化，利用植物覆盖裸露土地，防止扬尘"⟩
theorem rule_89070957948b_31 (e : Evidence) :
    favorable (review check_89070957948b_31 e) ↔ supported check_89070957948b_31 e :=
  review_iff check_89070957948b_31 e
example : tests check_89070957948b_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文节选
第二十八条（节选）　巡游车提供电召服务的，应当执行巡游车运价，巡游车经营者依法承担承运人责任。
条件履责分支核对
-/
def check_cde91cab2cd8_28 : Rule := ⟨"巡游车提供电召服务的", .caseFact, "", .duty, "执行巡游车运价，巡游车经营者依法承担承运人责任"⟩
theorem rule_cde91cab2cd8_28 (e : Evidence) :
    favorable (review check_cde91cab2cd8_28 e) ↔ supported check_cde91cab2cd8_28 e :=
  review_iff check_cde91cab2cd8_28 e
example : tests check_cde91cab2cd8_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
原文节选
第二十九条（节选）　中介服务机构不按照委托合同的约定履行义务，给委托方造成损失的，应当承担相应的赔偿责任。
条件履责分支核对
-/
def check_8b7cb6ae18ec_29 : Rule := ⟨"中介服务机构不按照委托合同的约定履行义务，给委托方造成损失的", .caseFact, "", .duty, "承担相应的赔偿责任"⟩
theorem rule_8b7cb6ae18ec_29 (e : Evidence) :
    favorable (review check_8b7cb6ae18ec_29 e) ↔ supported check_8b7cb6ae18ec_29 e :=
  review_iff check_8b7cb6ae18ec_29 e
example : tests check_8b7cb6ae18ec_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文节选
第二十三条（节选）　房地产经纪机构提供代办贷款、不动产转移登记等服务时，未履行或者未完全履行代办服务合同约定服务内容的，应当退返全部或者部分代办服务费用。
条件履责分支核对
-/
def check_149080b38a14_23 : Rule := ⟨"房地产经纪机构提供代办贷款、不动产转移登记等服务时，未履行或者未完全履行代办服务合同约定服务内容的", .caseFact, "", .duty, "退返全部或者部分代办服务费用"⟩
theorem rule_149080b38a14_23 (e : Evidence) :
    favorable (review check_149080b38a14_23 e) ↔ supported check_149080b38a14_23 e :=
  review_iff check_149080b38a14_23 e
example : tests check_149080b38a14_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文节选
第四十七条（节选）　房地产经纪机构办理集体土地上房屋交易的经纪业务，不具备房源核验和合同网签备案条件的，可以暂不执行本条例有关房源核验和合同网签备案的规定。
条件授权分支核对
-/
def check_149080b38a14_47 : Rule := ⟨"房地产经纪机构办理集体土地上房屋交易的经纪业务，不具备房源核验和合同网签备案条件的", .caseFact, "", .permission, "暂不执行本条例有关房源核验和合同网签备案的规定"⟩
theorem rule_149080b38a14_47 (e : Evidence) :
    favorable (review check_149080b38a14_47 e) ↔ supported check_149080b38a14_47 e :=
  review_iff check_149080b38a14_47 e
example : tests check_149080b38a14_47 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《哈尔滨市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
原文节选
第三十条（节选）　房屋突发重大险情造成或者可能造成严重社会危害的，市、区县（市）人民政府应当按照险情级别及时启动房屋使用安全应急预案，组织人员进行避险疏散，开展抢险救援和应急处置。
条件履责分支核对
-/
def check_5c720787244a_30 : Rule := ⟨"房屋突发重大险情造成或者可能造成严重社会危害的", .caseFact, "市、区县（市）人民政府", .duty, "按照险情级别及时启动房屋使用安全应急预案，组织人员进行避险疏散，开展抢险救援和应急处置"⟩
theorem rule_5c720787244a_30 (e : Evidence) :
    favorable (review check_5c720787244a_30 e) ↔ supported check_5c720787244a_30 e :=
  review_iff check_5c720787244a_30 e
example : tests check_5c720787244a_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《哈尔滨市改造后老旧住宅小区物业管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a66b7115619
原文节选
第十一条（节选）　改造后老旧住宅小区不能通过选聘物业服务人或者自行管理等方式实施物业管理的，街道办事处或者乡镇人民政府应当组织确定应急物业服务人或者组织实施基本物业服务，提供环境卫生清扫保洁、下水清掏、清冰雪等物业服务，并公示物业服务的内容、期限、费用等相关情况。
条件履责分支核对
-/
def check_335e4d9a679b_11 : Rule := ⟨"改造后老旧住宅小区不能通过选聘物业服务人或者自行管理等方式实施物业管理的", .caseFact, "街道办事处或者乡镇人民政府", .duty, "组织确定应急物业服务人或者组织实施基本物业服务，提供环境卫生清扫保洁、下水清掏、清冰雪等物业服务，并公示物业服务的内容、期限、费用等相关情况"⟩
theorem rule_335e4d9a679b_11 (e : Evidence) :
    favorable (review check_335e4d9a679b_11 e) ↔ supported check_335e4d9a679b_11 e :=
  review_iff check_335e4d9a679b_11 e
example : tests check_335e4d9a679b_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《哈尔滨市改造后老旧住宅小区物业管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a66b7115619
原文节选
第十二条（节选）　实行包干制收费方式的，业主可以参照我市住宅前期物业服务指导标准和住宅前期物业服务收费指导标准，与物业服务人在物业服务合同中约定物业服务费标准。
条件授权分支核对
-/
def check_335e4d9a679b_12 : Rule := ⟨"实行包干制收费方式的", .caseFact, "业主", .permission, "参照我市住宅前期物业服务指导标准和住宅前期物业服务收费指导标准，与物业服务人在物业服务合同中约定物业服务费标准"⟩
theorem rule_335e4d9a679b_12 (e : Evidence) :
    favorable (review check_335e4d9a679b_12 e) ↔ supported check_335e4d9a679b_12 e :=
  review_iff check_335e4d9a679b_12 e
example : tests check_335e4d9a679b_12 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文节选
第十六条（节选）　建筑物改变使用功能，已建成的停车场达不到改变使用功能后的配建标准的，应当采取补建、租赁等方式补足停车位。
条件履责分支核对
-/
def check_5bb1250bb6e6_16 : Rule := ⟨"建筑物改变使用功能，已建成的停车场达不到改变使用功能后的配建标准的", .caseFact, "", .duty, "采取补建、租赁等方式补足停车位"⟩
theorem rule_5bb1250bb6e6_16 (e : Evidence) :
    favorable (review check_5bb1250bb6e6_16 e) ↔ supported check_5bb1250bb6e6_16 e :=
  review_iff check_5bb1250bb6e6_16 e
example : tests check_5bb1250bb6e6_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文节选
第二十条（节选）　河道管理范围内建设的各类工程及临时设施，竣工验收前，建设单位应当按照要求清除施工残渣、引道、围堰，平整河床，恢复原貌。
事前履责分支核对
-/
def check_1011717703fe_20 : Rule := ⟨"河道管理范围内建设的各类工程及临时设施，竣工验收前", .before, "建设单位", .duty, "按照要求清除施工残渣、引道、围堰，平整河床，恢复原貌"⟩
theorem rule_1011717703fe_20 (e : Evidence) :
    favorable (review check_1011717703fe_20 e) ↔ supported check_1011717703fe_20 e :=
  review_iff check_1011717703fe_20 e
example : tests check_1011717703fe_20 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文节选
第二十三条（节选）　经批准占用河道管理范围内水域、陆域的单位或者个人，需要改变用途的，应当报原批准部门批准。
条件履责分支核对
-/
def check_1011717703fe_23 : Rule := ⟨"经批准占用河道管理范围内水域、陆域的单位或者个人，需要改变用途的", .caseFact, "", .duty, "报原批准部门批准"⟩
theorem rule_1011717703fe_23 (e : Evidence) :
    favorable (review check_1011717703fe_23 e) ↔ supported check_1011717703fe_23 e :=
  review_iff check_1011717703fe_23 e
example : tests check_1011717703fe_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文节选
第二十条（节选）　发生电梯故障乘客被困时，电梯使用管理单位应当在接到报警后五分钟内通知电梯维护保养单位并赶赴现场，及时采取措施安抚被困人员，组织维修作业人员实施救援。
当时履责分支核对
-/
def check_7772e4cc1411_20 : Rule := ⟨"发生电梯故障乘客被困时", .atEvent, "电梯使用管理单位", .duty, "在接到报警后五分钟内通知电梯维护保养单位并赶赴现场，及时采取措施安抚被困人员，组织维修作业人员实施救援"⟩
theorem rule_7772e4cc1411_20 (e : Evidence) :
    favorable (review check_7772e4cc1411_20 e) ↔ supported check_7772e4cc1411_20 e :=
  review_iff check_7772e4cc1411_20 e
example : tests check_7772e4cc1411_20 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
原文节选
第十二条（节选）　现有直接或者间接向水体排放污染物的，应当符合国家和地方规定水污染物排放标准、重点水污染物排放总量控制指标，并向水源地环境保护机构进行排污申报登记，申领排污许可证。
条件履责分支核对
-/
def check_11efe21df3fe_12 : Rule := ⟨"现有直接或者间接向水体排放污染物的", .caseFact, "", .duty, "符合国家和地方规定水污染物排放标准、重点水污染物排放总量控制指标，并向水源地环境保护机构进行排污申报登记，申领排污许可证"⟩
theorem rule_11efe21df3fe_12 (e : Evidence) :
    favorable (review check_11efe21df3fe_12 e) ↔ supported check_11efe21df3fe_12 e :=
  review_iff check_11efe21df3fe_12 e
example : tests check_11efe21df3fe_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文节选
第三十八条（节选）　失信行为的认定依据被依法撤销的，失信信息提供单位应当在两个工作日内向市信用信息共享平台推送变更信息或者书面告知，并告知社会信用主体。
条件履责分支核对
-/
def check_94544702489d_38 : Rule := ⟨"失信行为的认定依据被依法撤销的", .caseFact, "失信信息提供单位", .duty, "在两个工作日内向市信用信息共享平台推送变更信息或者书面告知，并告知社会信用主体"⟩
theorem rule_94544702489d_38 (e : Evidence) :
    favorable (review check_94544702489d_38 e) ↔ supported check_94544702489d_38 e :=
  review_iff check_94544702489d_38 e
example : tests check_94544702489d_38 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文节选
第四十二条（节选）　国家机关及其工作人员在公共信用信息目录外违法违规提供、共享、公开公共信用信息，违法违规实施惩戒措施，不按照规定及时办理信用修复、处理异议申请的，应当依法依规追究责任。
条件履责分支核对
-/
def check_94544702489d_42 : Rule := ⟨"国家机关及其工作人员在公共信用信息目录外违法违规提供、共享、公开公共信用信息，违法违规实施惩戒措施，不按照规定及时办理信用修复、处理异议申请的", .caseFact, "", .duty, "依法依规追究责任"⟩
theorem rule_94544702489d_42 (e : Evidence) :
    favorable (review check_94544702489d_42 e) ↔ supported check_94544702489d_42 e :=
  review_iff check_94544702489d_42 e
example : tests check_94544702489d_42 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第二十三条（节选）　听证会开始前，工作人员应当查明听证人、听证陈述人到会情况，宣布会场纪律，介绍听证主持人。
事前履责分支核对
-/
def check_38db80434386_23 : Rule := ⟨"听证会开始前", .before, "工作人员", .duty, "查明听证人、听证陈述人到会情况，宣布会场纪律，介绍听证主持人"⟩
theorem rule_38db80434386_23 (e : Evidence) :
    favorable (review check_38db80434386_23 e) ↔ supported check_38db80434386_23 e :=
  review_iff check_38db80434386_23 e
example : tests check_38db80434386_23 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
