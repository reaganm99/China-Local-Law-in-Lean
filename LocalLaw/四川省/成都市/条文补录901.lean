import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《成都市《中华人民共和国河道管理条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dda95f8511e2f
原文节选
第七条（节选）　任何单位和个人有权对违反河道管理法律法规的行为进行劝阻和举报。
主体权利行使
-/
def check_69225fb6b000_7 : Rule := ⟨.right, none, some "任何单位和个人", "对违反河道管理法律法规的行为进行劝阻和举报"⟩
theorem rule_69225fb6b000_7 (x : Request) :
    basis check_69225fb6b000_7 x = .entitled ↔ established check_69225fb6b000_7 x :=
  basis_iff check_69225fb6b000_7 x
example : tests check_69225fb6b000_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0cfda023a6
原文节选
第十三条（节选）　市场监管部门在调查收集证据时，可以依法对与案件有关的可能灭失或者以后难以取得的物品予以登记保存。
条件许可行为
-/
def check_44591fc634ca_13 : Rule := ⟨.may, some "市场监管部门在调查收集证据时", none, "依法对与案件有关的可能灭失或者以后难以取得的物品予以登记保存"⟩
theorem rule_44591fc634ca_13 (x : Request) :
    basis check_44591fc634ca_13 x = .allowed ↔ established check_44591fc634ca_13 x :=
  basis_iff check_44591fc634ca_13 x
example : tests check_44591fc634ca_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0cfda023a6
原文节选
第十六条（节选）　市市场监管部门应专利权人或者利害关系人的请求处理专利侵权纠纷时，可以采取第十二条第一、二、四项所列措施。
条件许可行为
-/
def check_44591fc634ca_16 : Rule := ⟨.may, some "市市场监管部门应专利权人或者利害关系人的请求处理专利侵权纠纷时", none, "采取第十二条第一、二、四项所列措施"⟩
theorem rule_44591fc634ca_16 (x : Request) :
    basis check_44591fc634ca_16 x = .allowed ↔ established check_44591fc634ca_16 x :=
  basis_iff check_44591fc634ca_16 x
example : tests check_44591fc634ca_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0cfda023a6
原文节选
第十七条（节选）　侵权产品尚未入境的，可以将处理决定通知有关海关。
条件许可行为
-/
def check_44591fc634ca_17 : Rule := ⟨.may, some "侵权产品尚未入境的", none, "将处理决定通知有关海关"⟩
theorem rule_44591fc634ca_17 (x : Request) :
    basis check_44591fc634ca_17 x = .allowed ↔ established check_44591fc634ca_17 x :=
  basis_iff check_44591fc634ca_17 x
example : tests check_44591fc634ca_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822b8de64b2
原文节选
第三条（节选）　多部法律、法规规范同一事项的，市人大常委会可以对实施情况一并进行检查。
条件许可行为
-/
def check_f1fee392650e_3 : Rule := ⟨.may, some "多部法律、法规规范同一事项的", some "市人大常委会", "对实施情况一并进行检查"⟩
theorem rule_f1fee392650e_3 (x : Request) :
    basis check_f1fee392650e_3 x = .allowed ↔ established check_f1fee392650e_3 x :=
  basis_iff check_f1fee392650e_3 x
example : tests check_f1fee392650e_3 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第五十三条（节选）　公民、法人、其他组织认为地方性法规、规章、规范性文件的内容、程序存在违背国家优化营商环境决策部署、违背法律法规规定或者明显不适当情形的，有权依法提出书面审查建议。
条件权利行使
-/
def check_aafa900937ca_53 : Rule := ⟨.right, some "公民、法人、其他组织认为地方性法规、规章、规范性文件的内容、程序存在违背国家优化营商环境决策部署、违背法律法规规定或者明显不适当情形的", none, "依法提出书面审查建议"⟩
theorem rule_aafa900937ca_53 (x : Request) :
    basis check_aafa900937ca_53 x = .entitled ↔ established check_aafa900937ca_53 x :=
  basis_iff check_aafa900937ca_53 x
example : tests check_aafa900937ca_53 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文节选
第三十四条（节选）　因住房租赁发生纠纷的，当事人可以协商解决；
条件许可行为
-/
def check_5fd4f1b8ea7f_34 : Rule := ⟨.may, some "因住房租赁发生纠纷的", some "当事人", "协商解决"⟩
theorem rule_5fd4f1b8ea7f_34 (x : Request) :
    basis check_5fd4f1b8ea7f_34 x = .allowed ↔ established check_5fd4f1b8ea7f_34 x :=
  basis_iff check_5fd4f1b8ea7f_34 x
example : tests check_5fd4f1b8ea7f_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第五十二条（节选）　市和县（市、区）体育主管部门可以依法委托具有管理公共事务职能的组织实施行政执法相关工作。
主体许可行为
-/
def check_96e70077625b_52 : Rule := ⟨.may, none, some "市和县（市、区）体育主管部门", "依法委托具有管理公共事务职能的组织实施行政执法相关工作"⟩
theorem rule_96e70077625b_52 (x : Request) :
    basis check_96e70077625b_52 x = .allowed ↔ established check_96e70077625b_52 x :=
  basis_iff check_96e70077625b_52 x
example : tests check_96e70077625b_52 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文节选
第十三条（节选）　建设单位可以委托供水单位建设建筑区划内的共用供水设施。
主体许可行为
-/
def check_2b41c3236617_13 : Rule := ⟨.may, none, some "建设单位", "委托供水单位建设建筑区划内的共用供水设施"⟩
theorem rule_2b41c3236617_13 (x : Request) :
    basis check_2b41c3236617_13 x = .allowed ↔ established check_2b41c3236617_13 x :=
  basis_iff check_2b41c3236617_13 x
example : tests check_2b41c3236617_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文节选
第三十条（节选）　逾期未支付的，供水单位可以按照合同约定追究用户的违约责任。
条件许可行为
-/
def check_2b41c3236617_30 : Rule := ⟨.may, some "逾期未支付的", some "供水单位", "按照合同约定追究用户的违约责任"⟩
theorem rule_2b41c3236617_30 (x : Request) :
    basis check_2b41c3236617_30 x = .allowed ↔ established check_2b41c3236617_30 x :=
  basis_iff check_2b41c3236617_30 x
example : tests check_2b41c3236617_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文节选
第三十五条（节选）　任何单位和个人有权通过12345政务服务便民热线、政务一网通平台、供水服务热线等方式对污染饮用水水源、损坏供水设施以及其他影响供水安全的行为进行举报。
主体权利行使
-/
def check_2b41c3236617_35 : Rule := ⟨.right, none, some "任何单位和个人", "通过12345政务服务便民热线、政务一网通平台、供水服务热线等方式对污染饮用水水源、损坏供水设施以及其他影响供水安全的行为进行举报"⟩
theorem rule_2b41c3236617_35 (x : Request) :
    basis check_2b41c3236617_35 x = .entitled ↔ established check_2b41c3236617_35 x :=
  basis_iff check_2b41c3236617_35 x
example : tests check_2b41c3236617_35 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文节选
第三十一条（节选）　允许犬只进入的，可以设置犬只活动区域。
条件许可行为
-/
def check_ee8c05b55d4d_31 : Rule := ⟨.may, some "允许犬只进入的", none, "设置犬只活动区域"⟩
theorem rule_ee8c05b55d4d_31 (x : Request) :
    basis check_ee8c05b55d4d_31 x = .allowed ↔ established check_ee8c05b55d4d_31 x :=
  basis_iff check_ee8c05b55d4d_31 x
example : tests check_ee8c05b55d4d_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文节选
第三十五条（节选）　其他单位和个人发现流浪犬的，可以送交犬只收容留检场所或者报告所在地镇人民政府、街道办事处进行处置。
条件许可行为
-/
def check_ee8c05b55d4d_35 : Rule := ⟨.may, some "其他单位和个人发现流浪犬的", none, "送交犬只收容留检场所或者报告所在地镇人民政府、街道办事处进行处置"⟩
theorem rule_ee8c05b55d4d_35 (x : Request) :
    basis check_ee8c05b55d4d_35 x = .allowed ↔ established check_ee8c05b55d4d_35 x :=
  basis_iff check_ee8c05b55d4d_35 x
example : tests check_ee8c05b55d4d_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文节选
第三十八条（节选）　难以控制的，可以就地捕灭。
条件许可行为
-/
def check_ee8c05b55d4d_38 : Rule := ⟨.may, some "难以控制的", none, "就地捕灭"⟩
theorem rule_ee8c05b55d4d_38 (x : Request) :
    basis check_ee8c05b55d4d_38 x = .allowed ↔ established check_ee8c05b55d4d_38 x :=
  basis_iff check_ee8c05b55d4d_38 x
example : tests check_ee8c05b55d4d_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第三十一条（节选）　保护责任人承担修缮费用确有困难的，可以向市或者区（市）县房产主管部门申请给予适当补助。
条件许可行为
-/
def check_25e98c4a04dc_31 : Rule := ⟨.may, some "保护责任人承担修缮费用确有困难的", none, "向市或者区（市）县房产主管部门申请给予适当补助"⟩
theorem rule_25e98c4a04dc_31 (x : Request) :
    basis check_25e98c4a04dc_31 x = .allowed ↔ established check_25e98c4a04dc_31 x :=
  basis_iff check_25e98c4a04dc_31 x
example : tests check_25e98c4a04dc_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市历史文化名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855ce854fe796a
原文节选
第二十三条（节选）　区（市）县人民政府可以设立、委托或者指定保护管理机构具体负责日常保护管理工作。
主体许可行为
-/
def check_9df9ff1376d5_23 : Rule := ⟨.may, none, some "区（市）县人民政府", "设立、委托或者指定保护管理机构具体负责日常保护管理工作"⟩
theorem rule_9df9ff1376d5_23 (x : Request) :
    basis check_9df9ff1376d5_23 x = .allowed ↔ established check_9df9ff1376d5_23 x :=
  basis_iff check_9df9ff1376d5_23 x
example : tests check_9df9ff1376d5_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064
原文节选
第九条（节选）　捐资、认养古树的单位和个人可以根据捐资保护或者认养约定享有一定期限的署名权、义务植树尽责认证等权利。
主体许可行为
-/
def check_986f4c53a5f9_9 : Rule := ⟨.may, none, some "捐资、认养古树的单位和个人", "根据捐资保护或者认养约定享有一定期限的署名权、义务植树尽责认证等权利"⟩
theorem rule_986f4c53a5f9_9 (x : Request) :
    basis check_986f4c53a5f9_9 x = .allowed ↔ established check_986f4c53a5f9_9 x :=
  basis_iff check_986f4c53a5f9_9 x
example : tests check_986f4c53a5f9_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第六十三条（节选）　审查规章时，可以通过召开座谈会、论证会、听证会或者开展专题调研等方式进行审查；
条件许可行为
-/
def check_13842227fe27_63 : Rule := ⟨.may, some "审查规章时", none, "通过召开座谈会、论证会、听证会或者开展专题调研等方式进行审查"⟩
theorem rule_13842227fe27_63 (x : Request) :
    basis check_13842227fe27_63 x = .allowed ↔ established check_13842227fe27_63 x :=
  basis_iff check_13842227fe27_63 x
example : tests check_13842227fe27_63 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第七十条（节选）　常务委员会可以聘请相关领域专家、专业人员等为立法工作提供咨询、支持。
主体许可行为
-/
def check_13842227fe27_70 : Rule := ⟨.may, none, some "常务委员会", "聘请相关领域专家、专业人员等为立法工作提供咨询、支持"⟩
theorem rule_13842227fe27_70 (x : Request) :
    basis check_13842227fe27_70 x = .allowed ↔ established check_13842227fe27_70 x :=
  basis_iff check_13842227fe27_70 x
example : tests check_13842227fe27_70 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第六十二条（节选）　城乡规划主管部门违法作出规划许可的，上级人民政府城乡规划主管部门有权责令其撤销或者直接撤销规划许可。
条件权利行使
-/
def check_e8fa2328d344_62 : Rule := ⟨.right, some "城乡规划主管部门违法作出规划许可的", some "上级人民政府城乡规划主管部门", "责令其撤销或者直接撤销规划许可"⟩
theorem rule_e8fa2328d344_62 (x : Request) :
    basis check_e8fa2328d344_62 x = .entitled ↔ established check_e8fa2328d344_62 x :=
  basis_iff check_e8fa2328d344_62 x
example : tests check_e8fa2328d344_62 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第六十四条（节选）　任何单位和个人有权向城乡规划主管部门或者其他有关部门举报或者控告违反城乡规划的行为。
主体权利行使
-/
def check_e8fa2328d344_64 : Rule := ⟨.right, none, some "任何单位和个人", "向城乡规划主管部门或者其他有关部门举报或者控告违反城乡规划的行为"⟩
theorem rule_e8fa2328d344_64 (x : Request) :
    basis check_e8fa2328d344_64 x = .entitled ↔ established check_e8fa2328d344_64 x :=
  basis_iff check_e8fa2328d344_64 x
example : tests check_e8fa2328d344_64 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第七十七条（节选）　自公告发出之日起六十日后仍无法确定当事人的，市或者区（市）县人民政府可以责成有关部门实施强制拆除或者没收。
条件许可行为
-/
def check_e8fa2328d344_77 : Rule := ⟨.may, some "自公告发出之日起六十日后仍无法确定当事人的", some "市或者区（市）县人民政府", "责成有关部门实施强制拆除或者没收"⟩
theorem rule_e8fa2328d344_77 (x : Request) :
    basis check_e8fa2328d344_77 x = .allowed ↔ established check_e8fa2328d344_77 x :=
  basis_iff check_e8fa2328d344_77 x
example : tests check_e8fa2328d344_77 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文节选
第三十三条（节选）　支付车费不足或者不能出示有效优惠乘车凭证的，运营企业从业人员有权要求乘客补交车费。
条件权利行使
-/
def check_dcffcea8d02f_33 : Rule := ⟨.right, some "支付车费不足或者不能出示有效优惠乘车凭证的", some "运营企业从业人员", "要求乘客补交车费"⟩
theorem rule_dcffcea8d02f_33 (x : Request) :
    basis check_dcffcea8d02f_33 x = .entitled ↔ established check_dcffcea8d02f_33 x :=
  basis_iff check_dcffcea8d02f_33 x
example : tests check_dcffcea8d02f_33 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文节选
第二十一条（节选）　对既有建筑、老旧小区、老旧街区、老旧厂区、低效楼宇等存量资源进行改造提升的，可以通过修缮、改建、扩建、局部拆除等措施实施。
条件许可行为
-/
def check_8b551e7085db_21 : Rule := ⟨.may, some "对既有建筑、老旧小区、老旧街区、老旧厂区、低效楼宇等存量资源进行改造提升的", none, "通过修缮、改建、扩建、局部拆除等措施实施"⟩
theorem rule_8b551e7085db_21 (x : Request) :
    basis check_8b551e7085db_21 x = .allowed ↔ established check_8b551e7085db_21 x :=
  basis_iff check_8b551e7085db_21 x
example : tests check_8b551e7085db_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文节选
第二十五条（节选）　采取产权归集方式推进城市更新的，可以通过房屋买卖、入股、协议转让房产权益等方式进行。
条件许可行为
-/
def check_8b551e7085db_25 : Rule := ⟨.may, some "采取产权归集方式推进城市更新的", none, "通过房屋买卖、入股、协议转让房产权益等方式进行"⟩
theorem rule_8b551e7085db_25 (x : Request) :
    basis check_8b551e7085db_25 x = .allowed ↔ established check_8b551e7085db_25 x :=
  basis_iff check_8b551e7085db_25 x
example : tests check_8b551e7085db_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
原文节选
第九条（节选）　城市管理综合行政执法部门依法集中行使其他部门行政处罚权的，可以实施法律、法规规定的与行政处罚权相关的行政强制措施。
条件许可行为
-/
def check_0828bd8d83dc_9 : Rule := ⟨.may, some "城市管理综合行政执法部门依法集中行使其他部门行政处罚权的", none, "实施法律、法规规定的与行政处罚权相关的行政强制措施"⟩
theorem rule_0828bd8d83dc_9 (x : Request) :
    basis check_0828bd8d83dc_9 x = .allowed ↔ established check_0828bd8d83dc_9 x :=
  basis_iff check_0828bd8d83dc_9 x
example : tests check_0828bd8d83dc_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
原文节选
第十九条（节选）　本市举办重大活动时，市城市管理综合行政执法部门可以组织区（市）县城市管理综合行政执法部门进行集中巡查。
条件许可行为
-/
def check_0828bd8d83dc_19 : Rule := ⟨.may, some "本市举办重大活动时", some "市城市管理综合行政执法部门", "组织区（市）县城市管理综合行政执法部门进行集中巡查"⟩
theorem rule_0828bd8d83dc_19 (x : Request) :
    basis check_0828bd8d83dc_19 x = .allowed ↔ established check_0828bd8d83dc_19 x :=
  basis_iff check_0828bd8d83dc_19 x
example : tests check_0828bd8d83dc_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
原文节选
第三十条（节选）　采用公告送达的，城市管理综合行政执法部门可以通过其政府网站和公告栏进行。
条件许可行为
-/
def check_0828bd8d83dc_30 : Rule := ⟨.may, some "采用公告送达的", some "城市管理综合行政执法部门", "通过其政府网站和公告栏进行"⟩
theorem rule_0828bd8d83dc_30 (x : Request) :
    basis check_0828bd8d83dc_30 x = .allowed ↔ established check_0828bd8d83dc_30 x :=
  basis_iff check_0828bd8d83dc_30 x
example : tests check_0828bd8d83dc_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821d39d63a8
原文节选
第十条（节选）　各级妇女联合会及其团体成员、各级工会女职工委员会等组织可以向国家机关、社会团体、企业事业单位推荐女干部。
主体许可行为
-/
def check_02a158a1f9fd_10 : Rule := ⟨.may, none, some "各级妇女联合会及其团体成员、各级工会女职工委员会等组织", "向国家机关、社会团体、企业事业单位推荐女干部"⟩
theorem rule_02a158a1f9fd_10 (x : Request) :
    basis check_02a158a1f9fd_10 x = .allowed ↔ established check_02a158a1f9fd_10 x :=
  basis_iff check_02a158a1f9fd_10 x
example : tests check_02a158a1f9fd_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市宗教活动场所管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287350e83149
原文节选
第二十五条（节选）　情节严重的，可以并处违法所得１倍以上３倍以下的罚款。
条件许可行为
-/
def check_6703b884312d_25 : Rule := ⟨.may, some "情节严重的", none, "并处违法所得１倍以上３倍以下的罚款"⟩
theorem rule_6703b884312d_25 (x : Request) :
    basis check_6703b884312d_25 x = .allowed ↔ established check_6703b884312d_25 x :=
  basis_iff check_6703b884312d_25 x
example : tests check_6703b884312d_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文节选
第五十六条（节选）　投诉人、举报人对经营者答复有异议的，可以向交通运输、公安、市场监管等有关部门申诉。
条件许可行为
-/
def check_113683b3c590_56 : Rule := ⟨.may, some "投诉人、举报人对经营者答复有异议的", none, "向交通运输、公安、市场监管等有关部门申诉"⟩
theorem rule_113683b3c590_56 (x : Request) :
    basis check_113683b3c590_56 x = .allowed ↔ established check_113683b3c590_56 x :=
  basis_iff check_113683b3c590_56 x
example : tests check_113683b3c590_56 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第三十六条（节选）　区(市)县人民政府可以建立联保互保、社区信用担保等多种形式的小额担保贷款机制。
主体许可行为
-/
def check_b038cac912cf_36 : Rule := ⟨.may, none, some "区(市)县人民政府", "建立联保互保、社区信用担保等多种形式的小额担保贷款机制"⟩
theorem rule_b038cac912cf_36 (x : Request) :
    basis check_b038cac912cf_36 x = .allowed ↔ established check_b038cac912cf_36 x :=
  basis_iff check_b038cac912cf_36 x
example : tests check_b038cac912cf_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第七条（节选）　市政工程设施出现缺损、毁坏等情况的，任何单位和个人可以向市政工程设施主管部门反映。
条件许可行为
-/
def check_9d62371b0773_7 : Rule := ⟨.may, some "市政工程设施出现缺损、毁坏等情况的", some "任何单位和个人", "向市政工程设施主管部门反映"⟩
theorem rule_9d62371b0773_7 (x : Request) :
    basis check_9d62371b0773_7 x = .allowed ↔ established check_9d62371b0773_7 x :=
  basis_iff check_9d62371b0773_7 x
example : tests check_9d62371b0773_7 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128229ae26490
原文节选
第二十九条（节选）　志愿者组织承担民事责任后，可以向有故意或重大过失的志愿者行使追偿权。
条件许可行为
-/
def check_f8cb3d6c8e7b_29 : Rule := ⟨.may, some "志愿者组织承担民事责任后", none, "向有故意或重大过失的志愿者行使追偿权"⟩
theorem rule_f8cb3d6c8e7b_29 (x : Request) :
    basis check_f8cb3d6c8e7b_29 x = .allowed ↔ established check_f8cb3d6c8e7b_29 x :=
  basis_iff check_f8cb3d6c8e7b_29 x
example : tests check_f8cb3d6c8e7b_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第四十七条（节选）　房屋使用安全检查发现自建房屋存在安全隐患的，房屋使用安全责任人可以委托进行房屋安全鉴定。
条件许可行为
-/
def check_fdf4e9e1e583_47 : Rule := ⟨.may, some "房屋使用安全检查发现自建房屋存在安全隐患的", some "房屋使用安全责任人", "委托进行房屋安全鉴定"⟩
theorem rule_fdf4e9e1e583_47 (x : Request) :
    basis check_fdf4e9e1e583_47 x = .allowed ↔ established check_fdf4e9e1e583_47 x :=
  basis_iff check_fdf4e9e1e583_47 x
example : tests check_fdf4e9e1e583_47 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文节选
第三十八条（节选）　住宅小区周边道路具备节假日、夜间等时段性停车条件的，公安机关可以设置限时段道路临时停车泊位。
条件许可行为
-/
def check_7ec8d810156a_38 : Rule := ⟨.may, some "住宅小区周边道路具备节假日、夜间等时段性停车条件的", some "公安机关", "设置限时段道路临时停车泊位"⟩
theorem rule_7ec8d810156a_38 (x : Request) :
    basis check_7ec8d810156a_38 x = .allowed ↔ established check_7ec8d810156a_38 x :=
  basis_iff check_7ec8d810156a_38 x
example : tests check_7ec8d810156a_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文节选
第五条（节选）　市和区（市）县法律援助机构可以根据工作需要在群团组织、高等院校或者其他社会组织设立法律援助工作站。
主体许可行为
-/
def check_05f22fa19209_5 : Rule := ⟨.may, none, some "市和区（市）县法律援助机构", "根据工作需要在群团组织、高等院校或者其他社会组织设立法律援助工作站"⟩
theorem rule_05f22fa19209_5 (x : Request) :
    basis check_05f22fa19209_5 x = .allowed ↔ established check_05f22fa19209_5 x :=
  basis_iff check_05f22fa19209_5 x
example : tests check_05f22fa19209_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文节选
第六条（节选）　区（市）县法律援助机构可以在具备条件的社区居民委员会、村民委员会设立法律援助工作联系点。
主体许可行为
-/
def check_05f22fa19209_6 : Rule := ⟨.may, none, some "区（市）县法律援助机构", "在具备条件的社区居民委员会、村民委员会设立法律援助工作联系点"⟩
theorem rule_05f22fa19209_6 (x : Request) :
    basis check_05f22fa19209_6 x = .allowed ↔ established check_05f22fa19209_6 x :=
  basis_iff check_05f22fa19209_6 x
example : tests check_05f22fa19209_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第二十九条（节选）　老旧小区以及建设单位已经不存在的物业管理区域筹备首次业主大会会议的，区（市）县人民政府可以给予补助。
条件许可行为
-/
def check_82d30cd49249_29 : Rule := ⟨.may, some "老旧小区以及建设单位已经不存在的物业管理区域筹备首次业主大会会议的", some "区（市）县人民政府", "给予补助"⟩
theorem rule_82d30cd49249_29 (x : Request) :
    basis check_82d30cd49249_29 x = .allowed ↔ established check_82d30cd49249_29 x :=
  basis_iff check_82d30cd49249_29 x
example : tests check_82d30cd49249_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第五十八条（节选）　对于总量控制取得显著效果的，市人民政府可以给予表彰。
条件许可行为
-/
def check_2a90d6335968_58 : Rule := ⟨.may, some "对于总量控制取得显著效果的", some "市人民政府", "给予表彰"⟩
theorem rule_2a90d6335968_58 (x : Request) :
    basis check_2a90d6335968_58 x = .allowed ↔ established check_2a90d6335968_58 x :=
  basis_iff check_2a90d6335968_58 x
example : tests check_2a90d6335968_58 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文节选
第三十四条（节选）　社会急救医疗机构对身份不明或者无力支付急救费用的急危重症患者实施救治后，可以按照有关规定申请从市疾病应急救助基金中支付相应费用。
条件许可行为
-/
def check_584a32c36a02_34 : Rule := ⟨.may, some "社会急救医疗机构对身份不明或者无力支付急救费用的急危重症患者实施救治后", none, "按照有关规定申请从市疾病应急救助基金中支付相应费用"⟩
theorem rule_584a32c36a02_34 (x : Request) :
    basis check_584a32c36a02_34 x = .allowed ↔ established check_584a32c36a02_34 x :=
  basis_iff check_584a32c36a02_34 x
example : tests check_584a32c36a02_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第二十三条（节选）　居民可以按照有关规定选举居（村）民议事会。
主体许可行为
-/
def check_67152250d4cb_23 : Rule := ⟨.may, none, some "居民", "按照有关规定选举居（村）民议事会"⟩
theorem rule_67152250d4cb_23 (x : Request) :
    basis check_67152250d4cb_23 x = .allowed ↔ established check_67152250d4cb_23 x :=
  basis_iff check_67152250d4cb_23 x
example : tests check_67152250d4cb_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第三十六条（节选）　街道办事处和镇人民政府可以在辖区内成立社区社会组织联合会。
主体许可行为
-/
def check_67152250d4cb_36 : Rule := ⟨.may, none, some "街道办事处和镇人民政府", "在辖区内成立社区社会组织联合会"⟩
theorem rule_67152250d4cb_36 (x : Request) :
    basis check_67152250d4cb_36 x = .allowed ↔ established check_67152250d4cb_36 x :=
  basis_iff check_67152250d4cb_36 x
example : tests check_67152250d4cb_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市社区教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128206da46209
原文节选
第三十一条（节选）　市和区（市）县人民政府可以通过购买服务等方式提供社区教育基本公共服务。
主体许可行为
-/
def check_946588ca726c_31 : Rule := ⟨.may, none, some "市和区（市）县人民政府", "通过购买服务等方式提供社区教育基本公共服务"⟩
theorem rule_946588ca726c_31 (x : Request) :
    basis check_946588ca726c_31 x = .allowed ↔ established check_946588ca726c_31 x :=
  basis_iff check_946588ca726c_31 x
example : tests check_946588ca726c_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文节选
第三十三条（节选）　企业有权依法独立实施科学技术成果转化或者与其他市场主体联合实施科学技术成果转化。
主体权利行使
-/
def check_dc9e860d555c_33 : Rule := ⟨.right, none, some "企业", "依法独立实施科学技术成果转化或者与其他市场主体联合实施科学技术成果转化"⟩
theorem rule_dc9e860d555c_33 (x : Request) :
    basis check_dc9e860d555c_33 x = .entitled ↔ established check_dc9e860d555c_33 x :=
  basis_iff check_dc9e860d555c_33 x
example : tests check_dc9e860d555c_33 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市美丽宜居公园城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142cfc5002
原文节选
第十九条（节选）　城市高架桥、立交桥、人行天桥和涵洞等市政公用设施适宜垂直绿化的，可以实施以花卉、植物栽植为主的垂直绿化。
条件许可行为
-/
def check_959632bbfd68_19 : Rule := ⟨.may, some "城市高架桥、立交桥、人行天桥和涵洞等市政公用设施适宜垂直绿化的", none, "实施以花卉、植物栽植为主的垂直绿化"⟩
theorem rule_959632bbfd68_19 (x : Request) :
    basis check_959632bbfd68_19 x = .allowed ↔ established check_959632bbfd68_19 x :=
  basis_iff check_959632bbfd68_19 x
example : tests check_959632bbfd68_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市计量管理监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288279763b75
原文节选
第十九条（节选）　企业、事业单位需要对本单位的计量监督保证体系和提供数据的有效性进行评定的，可以向市和区（市）县质量技术监督行政管理部门申请计量确认。
条件许可行为
-/
def check_0cf9e7f12707_19 : Rule := ⟨.may, some "企业、事业单位需要对本单位的计量监督保证体系和提供数据的有效性进行评定的", none, "向市和区（市）县质量技术监督行政管理部门申请计量确认"⟩
theorem rule_0cf9e7f12707_19 (x : Request) :
    basis check_0cf9e7f12707_19 x = .allowed ↔ established check_0cf9e7f12707_19 x :=
  basis_iff check_0cf9e7f12707_19 x
example : tests check_0cf9e7f12707_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a758a56b30a31
原文节选
第二十九条（节选）　市邮政管理部门可以依法委托具有管理公共事务职能的组织实施行政执法相关工作。
主体许可行为
-/
def check_a05e978f9e4b_29 : Rule := ⟨.may, none, some "市邮政管理部门", "依法委托具有管理公共事务职能的组织实施行政执法相关工作"⟩
theorem rule_a05e978f9e4b_29 (x : Request) :
    basis check_a05e978f9e4b_29 x = .allowed ↔ established check_a05e978f9e4b_29 x :=
  basis_iff check_a05e978f9e4b_29 x
example : tests check_a05e978f9e4b_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文节选
第十九条（节选）　公安机关可以根据相关国家标准以及道路实际通行条件在机动车道与非机动车道间设置隔离设施。
主体许可行为
-/
def check_096caa27ca8f_19 : Rule := ⟨.may, none, some "公安机关", "根据相关国家标准以及道路实际通行条件在机动车道与非机动车道间设置隔离设施"⟩
theorem rule_096caa27ca8f_19 (x : Request) :
    basis check_096caa27ca8f_19 x = .allowed ↔ established check_096caa27ca8f_19 x :=
  basis_iff check_096caa27ca8f_19 x
example : tests check_096caa27ca8f_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文节选
第三十七条（节选）　因食用农产品质量安全不合格给消费者造成损害的，消费者可以向食用农产品批发市场、超市、集贸市场主办者或销售者要求赔偿。
条件许可行为
-/
def check_1c42001855f0_37 : Rule := ⟨.may, some "因食用农产品质量安全不合格给消费者造成损害的", some "消费者", "向食用农产品批发市场、超市、集贸市场主办者或销售者要求赔偿"⟩
theorem rule_1c42001855f0_37 (x : Request) :
    basis check_1c42001855f0_37 x = .allowed ↔ established check_1c42001855f0_37 x :=
  basis_iff check_1c42001855f0_37 x
example : tests check_1c42001855f0_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文节选
第三十六条（节选）　任何单位和个人造成饮用水水源污染的，市和区（市）县生态环境、水等行政主管部门可以依法支持受到损害的当事人向人民法院提起诉讼。
条件许可行为
-/
def check_316db6803b46_36 : Rule := ⟨.may, some "任何单位和个人造成饮用水水源污染的", some "市和区（市）县生态环境、水等行政主管部门", "依法支持受到损害的当事人向人民法院提起诉讼"⟩
theorem rule_316db6803b46_36 (x : Request) :
    basis check_316db6803b46_36 x = .allowed ↔ established check_316db6803b46_36 x :=
  basis_iff check_316db6803b46_36 x
example : tests check_316db6803b46_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
