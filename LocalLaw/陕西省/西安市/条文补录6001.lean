import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第三条（节选）　经营者和消费者在交易活动中，应当遵守有关法律、法规，遵循自愿、平等、公平、诚实信用的原则。
并列行动分别核对
-/
def check_7193f0a2cdcc_3 : Rule :=
  ⟨"经营者和消费者在交易活动中，应当", "遵守有关法律、法规", "", "遵循自愿、平等、公平、诚实信用的原则", .must⟩
theorem rule_7193f0a2cdcc_3 (e : Evidence) :
    review check_7193f0a2cdcc_3 e = .met ↔ complete check_7193f0a2cdcc_3 e :=
  met_iff check_7193f0a2cdcc_3 e
example : tests check_7193f0a2cdcc_3 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第五十九条（节选）　养老机构、居家社区养老服务组织用电、用水、用气、用热应当按照居民生活类价格执行，不得以土地、房屋性质等为理由拒绝执行相关价格优惠政策。
同案履行及禁止核对
-/
def check_9d9c457ca49c_59 : Rule :=
  ⟨"养老机构、居家社区养老服务组织用电、用水、用气、用热应当", "按照居民生活类价格执行", "不得", "以土地、房屋性质等为理由拒绝执行相关价格优惠政策", .mustNot⟩
theorem rule_9d9c457ca49c_59 (e : Evidence) :
    review check_9d9c457ca49c_59 e = .met ↔ complete check_9d9c457ca49c_59 e :=
  met_iff check_9d9c457ca49c_59 e
example : tests check_9d9c457ca49c_59 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第三十四条（节选）　需要永久保存的城乡建设档案，还应当采用电子文件及其他先进技术手段保存和保护，并进行异地备份。
同案两步履行核对
-/
def check_9c186aef0df5_34 : Rule :=
  ⟨"需要永久保存的城乡建设档案，还应当", "采用电子文件及其他先进技术手段保存和保护", "并", "进行异地备份", .must⟩
theorem rule_9c186aef0df5_34 (e : Evidence) :
    review check_9c186aef0df5_34 e = .met ↔ complete check_9c186aef0df5_34 e :=
  met_iff check_9c186aef0df5_34 e
example : tests check_9c186aef0df5_34 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第六条（节选）　编制城镇体系规划、城市总体规划、镇总体规划和村庄规划，应当依据国民经济和社会发展规划，并与土地利用总体规划相衔接。
同案两步履行核对
-/
def check_c9ea1e6622f2_6 : Rule :=
  ⟨"编制城镇体系规划、城市总体规划、镇总体规划和村庄规划，应当", "依据国民经济和社会发展规划", "并", "与土地利用总体规划相衔接", .must⟩
theorem rule_c9ea1e6622f2_6 (e : Evidence) :
    review check_c9ea1e6622f2_6 e = .met ↔ complete check_c9ea1e6622f2_6 e :=
  met_iff check_c9ea1e6622f2_6 e
example : tests check_c9ea1e6622f2_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第二十八条（节选）　镇人民政府、街道办事处发现辖区内房屋有本条例第二十五条、第二十六条第一款规定情形的，应当及时督促房屋使用安全责任人或者建设单位委托房屋安全鉴定，并告知区县房屋使用安全行政主管部门或者开发区管理委员会。
同案两步履行核对
-/
def check_6308d9e71cf0_28 : Rule :=
  ⟨"镇人民政府、街道办事处发现辖区内房屋有本条例第二十五条、第二十六条第一款规定情形的，应当", "及时督促房屋使用安全责任人或者建设单位委托房屋安全鉴定", "并", "告知区县房屋使用安全行政主管部门或者开发区管理委员会", .must⟩
theorem rule_6308d9e71cf0_28 (e : Evidence) :
    review check_6308d9e71cf0_28 e = .met ↔ complete check_6308d9e71cf0_28 e :=
  met_iff check_6308d9e71cf0_28 e
example : tests check_6308d9e71cf0_28 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文节选
第十一条（节选）　房屋租赁应当依法纳税，并按国务院和省人民政府的规定缴纳有关费用。
同案两步履行核对
-/
def check_43c3ff0b4ddb_11 : Rule :=
  ⟨"房屋租赁应当", "依法纳税", "并", "按国务院和省人民政府的规定缴纳有关费用", .must⟩
theorem rule_43c3ff0b4ddb_11 (e : Evidence) :
    review check_43c3ff0b4ddb_11 e = .met ↔ complete check_43c3ff0b4ddb_11 e :=
  met_iff check_43c3ff0b4ddb_11 e
example : tests check_43c3ff0b4ddb_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
原文节选
第六条（节选）　企业工会应当尊重投资者的合法权益，支持企业依法搞好生产经营管理。
并列行动分别核对
-/
def check_8c883f548e4a_6 : Rule :=
  ⟨"企业工会应当", "尊重投资者的合法权益", "", "支持企业依法搞好生产经营管理", .must⟩
theorem rule_8c883f548e4a_6 (e : Evidence) :
    review check_8c883f548e4a_6 e = .met ↔ complete check_8c883f548e4a_6 e :=
  met_iff check_8c883f548e4a_6 e
example : tests check_8c883f548e4a_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第十八条（节选）　依照本条例规定收取的城市道路占用费、城市道路挖掘修复费，应当按照规定用途使用，不得挪作他用。
同案履行及禁止核对
-/
def check_138cc67b1861_18 : Rule :=
  ⟨"依照本条例规定收取的城市道路占用费、城市道路挖掘修复费，应当", "按照规定用途使用", "不得", "挪作他用", .mustNot⟩
theorem rule_138cc67b1861_18 (e : Evidence) :
    review check_138cc67b1861_18 e = .met ↔ complete check_138cc67b1861_18 e :=
  met_iff check_138cc67b1861_18 e
example : tests check_138cc67b1861_18 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第四十九条（节选）　新建、改建、扩建城市道路和桥涵，建设单位应当同步配套建设照明设施，并与主体工程同时交付使用。
同案两步履行核对
-/
def check_138cc67b1861_49 : Rule :=
  ⟨"新建、改建、扩建城市道路和桥涵，建设单位应当", "同步配套建设照明设施", "并", "与主体工程同时交付使用", .must⟩
theorem rule_138cc67b1861_49 (e : Evidence) :
    review check_138cc67b1861_49 e = .met ↔ complete check_138cc67b1861_49 e :=
  met_iff check_138cc67b1861_49 e
example : tests check_138cc67b1861_49 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第九条（节选）　建筑垃圾排放人应当与持有《西安市建筑垃圾处置（运输）证》的运输单位签订建筑垃圾运输合同，不得将建筑垃圾交由未取得《西安市建筑垃圾处置（运输）证》的运输单位和个人运输。
同案履行及禁止核对
-/
def check_d115a318d2bd_9 : Rule :=
  ⟨"建筑垃圾排放人应当", "与持有《西安市建筑垃圾处置（运输）证》的运输单位签订建筑垃圾运输合同", "不得", "将建筑垃圾交由未取得《西安市建筑垃圾处置（运输）证》的运输单位和个人运输", .mustNot⟩
theorem rule_d115a318d2bd_9 (e : Evidence) :
    review check_d115a318d2bd_9 e = .met ↔ complete check_d115a318d2bd_9 e :=
  met_iff check_d115a318d2bd_9 e
example : tests check_d115a318d2bd_9 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第十三条（节选）　建设单位或者房屋建筑使用者与装饰装修企业应当签订书面合同，明确双方的权利义务。
并列行动分别核对
-/
def check_f4013dba9c85_13 : Rule :=
  ⟨"建设单位或者房屋建筑使用者与装饰装修企业应当", "签订书面合同", "", "明确双方的权利义务", .must⟩
theorem rule_f4013dba9c85_13 (e : Evidence) :
    review check_f4013dba9c85_13 e = .met ↔ complete check_f4013dba9c85_13 e :=
  met_iff check_f4013dba9c85_13 e
example : tests check_f4013dba9c85_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第二十七条（节选）　依法实行工程监理的公共建筑装饰装修工程，建设单位应当委托具有相应资质的工程监理单位进行监理，并订立书面监理合同。
同案两步履行核对
-/
def check_f4013dba9c85_27 : Rule :=
  ⟨"依法实行工程监理的公共建筑装饰装修工程，建设单位应当", "委托具有相应资质的工程监理单位进行监理", "并", "订立书面监理合同", .must⟩
theorem rule_f4013dba9c85_27 (e : Evidence) :
    review check_f4013dba9c85_27 e = .met ↔ complete check_f4013dba9c85_27 e :=
  met_iff check_f4013dba9c85_27 e
example : tests check_f4013dba9c85_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第三十四条（节选）　物业服务企业或者其他管理人应当提供住宅装饰装修管理服务，建立和保存住宅装饰装修相关档案和资料。
并列行动分别核对
-/
def check_f4013dba9c85_34 : Rule :=
  ⟨"物业服务企业或者其他管理人应当", "提供住宅装饰装修管理服务", "", "建立和保存住宅装饰装修相关档案和资料", .must⟩
theorem rule_f4013dba9c85_34 (e : Evidence) :
    review check_f4013dba9c85_34 e = .met ↔ complete check_f4013dba9c85_34 e :=
  met_iff check_f4013dba9c85_34 e
example : tests check_f4013dba9c85_34 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文节选
第七条（节选）　从事建设工程勘察、设计的单位，必须持有国务院住房建设行政主管部门或者省级人民政府住房建设行政主管部门颁发的建设工程勘察资质证书、建设工程设计资质证书，并在资质等级许可的范围内承揽勘察、设计业务。
同案两步履行核对
-/
def check_09679902a487_7 : Rule :=
  ⟨"从事建设工程勘察、设计的单位，必须", "持有国务院住房建设行政主管部门或者省级人民政府住房建设行政主管部门颁发的建设工程勘察资质证书、建设工程设计资质证书", "并", "在资质等级许可的范围内承揽勘察、设计业务", .must⟩
theorem rule_09679902a487_7 (e : Evidence) :
    review check_09679902a487_7 e = .met ↔ complete check_09679902a487_7 e :=
  met_iff check_09679902a487_7 e
example : tests check_09679902a487_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第十一条（节选）　建设单位在招标文件中应当要求投标人制定施工现场扬尘污染防治措施，并列入评审内容。
同案两步履行核对
-/
def check_725e4391ea74_11 : Rule :=
  ⟨"建设单位在招标文件中应当", "要求投标人制定施工现场扬尘污染防治措施", "并", "列入评审内容", .must⟩
theorem rule_725e4391ea74_11 (e : Evidence) :
    review check_725e4391ea74_11 e = .met ↔ complete check_725e4391ea74_11 e :=
  met_iff check_725e4391ea74_11 e
example : tests check_725e4391ea74_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第三十七条（节选）　利用建筑退红线范围设置的停车场，停车管理设施应当设置在项目用地红线范围内，并利用可移动的护栏或者花坛等与道路人行道进行隔离。
同案两步履行核对
-/
def check_e298ba20766e_37 : Rule :=
  ⟨"利用建筑退红线范围设置的停车场，停车管理设施应当", "设置在项目用地红线范围内", "并", "利用可移动的护栏或者花坛等与道路人行道进行隔离", .must⟩
theorem rule_e298ba20766e_37 (e : Evidence) :
    review check_e298ba20766e_37 e = .met ↔ complete check_e298ba20766e_37 e :=
  met_iff check_e298ba20766e_37 e
example : tests check_e298ba20766e_37 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第十四条（节选）　在本市行驶的机动车和使用的非道路移动机械的污染物排放应当达到本市执行的排放标准，不得排放黑烟等其他明显可视污染物。
同案履行及禁止核对
-/
def check_ae33cec9d551_14 : Rule :=
  ⟨"在本市行驶的机动车和使用的非道路移动机械的污染物排放应当", "达到本市执行的排放标准", "不得", "排放黑烟等其他明显可视污染物", .mustNot⟩
theorem rule_ae33cec9d551_14 (e : Evidence) :
    review check_ae33cec9d551_14 e = .met ↔ complete check_ae33cec9d551_14 e :=
  met_iff check_ae33cec9d551_14 e
example : tests check_ae33cec9d551_14 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第十六条（节选）　建设项目的水污染防治设施，应当符合经批准或者备案的环境影响评价文件的要求，并与主体工程同时设计、同时施工、同时投入使用。
同案两步履行核对
-/
def check_13c7196527c7_16 : Rule :=
  ⟨"建设项目的水污染防治设施，应当", "符合经批准或者备案的环境影响评价文件的要求", "并", "与主体工程同时设计、同时施工、同时投入使用", .must⟩
theorem rule_13c7196527c7_16 (e : Evidence) :
    review check_13c7196527c7_16 e = .met ↔ complete check_13c7196527c7_16 e :=
  met_iff check_13c7196527c7_16 e
example : tests check_13c7196527c7_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第二十三条（节选）　生态环境主管部门和其他负有水环境保护监督管理职责的部门，应当将企业事业单位和其他生产经营者的环境违法信息记入社会诚信档案，并及时向社会公布。
同案两步履行核对
-/
def check_13c7196527c7_23 : Rule :=
  ⟨"生态环境主管部门和其他负有水环境保护监督管理职责的部门，应当", "将企业事业单位和其他生产经营者的环境违法信息记入社会诚信档案", "并", "及时向社会公布", .must⟩
theorem rule_13c7196527c7_23 (e : Evidence) :
    review check_13c7196527c7_23 e = .met ↔ complete check_13c7196527c7_23 e :=
  met_iff check_13c7196527c7_23 e
example : tests check_13c7196527c7_23 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第三十六条（节选）　排水户应当接受监测，如实提供有关资料。
并列行动分别核对
-/
def check_13c7196527c7_36 : Rule :=
  ⟨"排水户应当", "接受监测", "", "如实提供有关资料", .must⟩
theorem rule_13c7196527c7_36 (e : Evidence) :
    review check_13c7196527c7_36 e = .met ↔ complete check_13c7196527c7_36 e :=
  met_iff check_13c7196527c7_36 e
example : tests check_13c7196527c7_36 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第七十三条（节选）　任何单位和个人都应当按照有关规定排放污水、分类投放生活垃圾，不得破坏、擅自停止使用污水处理和生活垃圾分类处理设施。
同案履行及禁止核对
-/
def check_d3c2dd0ec7f5_73 : Rule :=
  ⟨"任何单位和个人都应当", "按照有关规定排放污水、分类投放生活垃圾", "不得", "破坏、擅自停止使用污水处理和生活垃圾分类处理设施", .mustNot⟩
theorem rule_d3c2dd0ec7f5_73 (e : Evidence) :
    review check_d3c2dd0ec7f5_73 e = .met ↔ complete check_d3c2dd0ec7f5_73 e :=
  met_iff check_d3c2dd0ec7f5_73 e
example : tests check_d3c2dd0ec7f5_73 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文节选
第二十二条（节选）　各部门、各企业事业单位上报的统计资料必须经本部门、本单位领导人和统计负责人审核、签署，并加盖公章。
同案两步履行核对
-/
def check_96b0e35bfeda_22 : Rule :=
  ⟨"各部门、各企业事业单位上报的统计资料必须", "经本部门、本单位领导人和统计负责人审核、签署", "并", "加盖公章", .must⟩
theorem rule_96b0e35bfeda_22 (e : Evidence) :
    review check_96b0e35bfeda_22 e = .met ↔ complete check_96b0e35bfeda_22 e :=
  met_iff check_96b0e35bfeda_22 e
example : tests check_96b0e35bfeda_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文节选
第二十二条（节选）　股份合作制企业董事会研究决定有关涉及法人股股东权益的问题，应当事先听取法人股股东的意见，并邀请法人股股东代表列席会议。
同案两步履行核对
-/
def check_76c98eb6d021_22 : Rule :=
  ⟨"股份合作制企业董事会研究决定有关涉及法人股股东权益的问题，应当", "事先听取法人股股东的意见", "并", "邀请法人股股东代表列席会议", .must⟩
theorem rule_76c98eb6d021_22 (e : Evidence) :
    review check_76c98eb6d021_22 e = .met ↔ complete check_76c98eb6d021_22 e :=
  met_iff check_76c98eb6d021_22 e
example : tests check_76c98eb6d021_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
