import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《杭州市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecdeb22c9a
原文节选
第二十一条（节选）　当事人不能达成协议的，市管理专利工作的部门可以责令侵权行为人销毁或者拆解侵权产品。
条件许可行为
-/
def check_515045575a24_21 : Rule := ⟨.may, some "当事人不能达成协议的", some "市管理专利工作的部门", "责令侵权行为人销毁或者拆解侵权产品"⟩
theorem rule_515045575a24_21 (x : Request) :
    basis check_515045575a24_21 x = .allowed ↔ established check_515045575a24_21 x :=
  basis_iff check_515045575a24_21 x
example : tests check_515045575a24_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第四十五条（节选）　区、县（市）人民政府可以按照规定统筹使用相关资金推进乡村建设。
主体许可行为
-/
def check_b5495c42a799_45 : Rule := ⟨.may, none, some "区、县（市）人民政府", "按照规定统筹使用相关资金推进乡村建设"⟩
theorem rule_b5495c42a799_45 (x : Request) :
    basis check_b5495c42a799_45 x = .allowed ↔ established check_b5495c42a799_45 x :=
  basis_iff check_b5495c42a799_45 x
example : tests check_b5495c42a799_45 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文节选
第二十四条（节选）　有关主管部门可以自行或者委托造价咨询单位实施审查。
主体许可行为
-/
def check_80fadcb6927e_24 : Rule := ⟨.may, none, some "有关主管部门", "自行或者委托造价咨询单位实施审查"⟩
theorem rule_80fadcb6927e_24 (x : Request) :
    basis check_80fadcb6927e_24 x = .allowed ↔ established check_80fadcb6927e_24 x :=
  basis_iff check_80fadcb6927e_24 x
example : tests check_80fadcb6927e_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d981670de
原文节选
第二十一条（节选）　举办单位申请年度内在同一场馆举行同等规模或者相同内容的多场次会展活动的，公安、市容环境卫生、文化等部门可以采取一次许可的方式。
条件许可行为
-/
def check_4334ea68a10f_21 : Rule := ⟨.may, some "举办单位申请年度内在同一场馆举行同等规模或者相同内容的多场次会展活动的", some "公安、市容环境卫生、文化等部门", "采取一次许可的方式"⟩
theorem rule_4334ea68a10f_21 (x : Request) :
    basis check_4334ea68a10f_21 x = .allowed ↔ established check_4334ea68a10f_21 x :=
  basis_iff check_4334ea68a10f_21 x
example : tests check_4334ea68a10f_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市促进具身智能机器人产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdb255083187
原文节选
第四十七条（节选）　评估通过后，可以依照法定程序提出制定或者修改法律法规的建议。
条件许可行为
-/
def check_abe2750c26eb_47 : Rule := ⟨.may, some "评估通过后", none, "依照法定程序提出制定或者修改法律法规的建议"⟩
theorem rule_abe2750c26eb_47 (x : Request) :
    basis check_abe2750c26eb_47 x = .allowed ↔ established check_abe2750c26eb_47 x :=
  basis_iff check_abe2750c26eb_47 x
example : tests check_abe2750c26eb_47 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b96a62a12
原文节选
第十九条（节选）　向全民健身事业捐赠资金、器材和设施的，可以依照《中华人民共和国公益事业捐赠法》的规定留名纪念、命名以及享受税收等有关方面的优惠政策。
条件许可行为
-/
def check_30e8f663053d_19 : Rule := ⟨.may, some "向全民健身事业捐赠资金、器材和设施的", none, "依照《中华人民共和国公益事业捐赠法》的规定留名纪念、命名以及享受税收等有关方面的优惠政策"⟩
theorem rule_30e8f663053d_19 (x : Request) :
    basis check_30e8f663053d_19 x = .allowed ↔ established check_30e8f663053d_19 x :=
  basis_iff check_30e8f663053d_19 x
example : tests check_30e8f663053d_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文节选
第十四条（节选）　公共汽车客运专项规划确定的场站用地符合划拨用地目录规定的，可以采取划拨方式供地。
条件许可行为
-/
def check_817154cf3755_14 : Rule := ⟨.may, some "公共汽车客运专项规划确定的场站用地符合划拨用地目录规定的", none, "采取划拨方式供地"⟩
theorem rule_817154cf3755_14 (x : Request) :
    basis check_817154cf3755_14 x = .allowed ↔ established check_817154cf3755_14 x :=
  basis_iff check_817154cf3755_14 x
example : tests check_817154cf3755_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文节选
第十条（节选）　市和区、县（市）交通运输主管部门可以委托公路管理机构负责相关具体监督管理工作。
主体许可行为
-/
def check_a731c7e7d414_10 : Rule := ⟨.may, none, some "市和区、县（市）交通运输主管部门", "委托公路管理机构负责相关具体监督管理工作"⟩
theorem rule_a731c7e7d414_10 (x : Request) :
    basis check_a731c7e7d414_10 x = .allowed ↔ established check_a731c7e7d414_10 x :=
  basis_iff check_a731c7e7d414_10 x
example : tests check_a731c7e7d414_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文节选
第二十六条（节选）　对公路质量和安全影响较小的涉路施工项目申请办理行政许可时，申请人可以以技术评价意见简本等方式向公路管理机构提交技术评价报告。
条件许可行为
-/
def check_a731c7e7d414_26 : Rule := ⟨.may, some "对公路质量和安全影响较小的涉路施工项目申请办理行政许可时", some "申请人", "以技术评价意见简本等方式向公路管理机构提交技术评价报告"⟩
theorem rule_a731c7e7d414_26 (x : Request) :
    basis check_a731c7e7d414_26 x = .allowed ↔ established check_a731c7e7d414_26 x :=
  basis_iff check_a731c7e7d414_26 x
example : tests check_a731c7e7d414_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文节选
第二十九条（节选）　公路经营企业有权向侵权人请求赔偿。
主体权利行使
-/
def check_a731c7e7d414_29 : Rule := ⟨.right, none, some "公路经营企业", "向侵权人请求赔偿"⟩
theorem rule_a731c7e7d414_29 (x : Request) :
    basis check_a731c7e7d414_29 x = .entitled ↔ established check_a731c7e7d414_29 x :=
  basis_iff check_a731c7e7d414_29 x
example : tests check_a731c7e7d414_29 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第四十条（节选）　区、县（市）人民政府可以将农村公路建设项目和一定时期的养护项目进行整体招标。
主体许可行为
-/
def check_70255d153d62_40 : Rule := ⟨.may, none, some "区、县（市）人民政府", "将农村公路建设项目和一定时期的养护项目进行整体招标"⟩
theorem rule_70255d153d62_40 (x : Request) :
    basis check_70255d153d62_40 x = .allowed ↔ established check_70255d153d62_40 x :=
  basis_iff check_70255d153d62_40 x
example : tests check_70255d153d62_40 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市农村集体经济组织财务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd0d21d4750fe
原文节选
第十条（节选）　农村集体经济组织成员大会的执行机构和监督机构对审批事项意见不一致的，可以提交成员大会或者成员代表大会讨论决定。
条件许可行为
-/
def check_e52333f8db5c_10 : Rule := ⟨.may, some "农村集体经济组织成员大会的执行机构和监督机构对审批事项意见不一致的", none, "提交成员大会或者成员代表大会讨论决定"⟩
theorem rule_e52333f8db5c_10 (x : Request) :
    basis check_e52333f8db5c_10 x = .allowed ↔ established check_e52333f8db5c_10 x :=
  basis_iff check_e52333f8db5c_10 x
example : tests check_e52333f8db5c_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第二十九条（节选）　保护责任人有权从区、县（市）名城保护、文物、规划和自然资源等部门获得保护、修缮、利用等方面的信息和技术指导。
主体权利行使
-/
def check_f480ea87c881_29 : Rule := ⟨.right, none, some "保护责任人", "从区、县（市）名城保护、文物、规划和自然资源等部门获得保护、修缮、利用等方面的信息和技术指导"⟩
theorem rule_f480ea87c881_29 (x : Request) :
    basis check_f480ea87c881_29 x = .entitled ↔ established check_f480ea87c881_29 x :=
  basis_iff check_f480ea87c881_29 x
example : tests check_f480ea87c881_29 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文节选
第十七条（节选）　市、县（市）人民政府城乡规划主管部门和镇人民政府可以组织编制重要地块的修建性详细规划。
主体许可行为
-/
def check_6e1d1f706004_17 : Rule := ⟨.may, none, some "市、县（市）人民政府城乡规划主管部门和镇人民政府", "组织编制重要地块的修建性详细规划"⟩
theorem rule_6e1d1f706004_17 (x : Request) :
    basis check_6e1d1f706004_17 x = .allowed ↔ established check_6e1d1f706004_17 x :=
  basis_iff check_6e1d1f706004_17 x
example : tests check_6e1d1f706004_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文节选
第二十四条（节选）　对符合规划要求的，有权限的城乡规划主管部门核发选址意见书。
条件权利行使
-/
def check_6e1d1f706004_24 : Rule := ⟨.right, some "对符合规划要求的", none, "限的城乡规划主管部门核发选址意见书"⟩
theorem rule_6e1d1f706004_24 (x : Request) :
    basis check_6e1d1f706004_24 x = .entitled ↔ established check_6e1d1f706004_24 x :=
  basis_iff check_6e1d1f706004_24 x
example : tests check_6e1d1f706004_24 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第四十七条（节选）　用水单位确需增加用水量的，可以申请城市供水行政主管部门予以追加。
条件许可行为
-/
def check_0d59ff57251f_47 : Rule := ⟨.may, some "用水单位确需增加用水量的", none, "申请城市供水行政主管部门予以追加"⟩
theorem rule_0d59ff57251f_47 (x : Request) :
    basis check_0d59ff57251f_47 x = .allowed ↔ established check_0d59ff57251f_47 x :=
  basis_iff check_0d59ff57251f_47 x
example : tests check_0d59ff57251f_47 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第四十九条（节选）　城市供水行政主管部门可以对用水量大的单位组织水量平衡复测。
主体许可行为
-/
def check_0d59ff57251f_49 : Rule := ⟨.may, none, some "城市供水行政主管部门", "对用水量大的单位组织水量平衡复测"⟩
theorem rule_0d59ff57251f_49 (x : Request) :
    basis check_0d59ff57251f_49 x = .allowed ↔ established check_0d59ff57251f_49 x :=
  basis_iff check_0d59ff57251f_49 x
example : tests check_0d59ff57251f_49 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市城市地下管线建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79
原文节选
第十九条（节选）　综合管廊等城市地下管线符合不动产登记条件的，管线产权单位可以依法向不动产登记机构申请办理不动产登记。
条件许可行为
-/
def check_1173fc86e5ae_19 : Rule := ⟨.may, some "综合管廊等城市地下管线符合不动产登记条件的", some "管线产权单位", "依法向不动产登记机构申请办理不动产登记"⟩
theorem rule_1173fc86e5ae_19 (x : Request) :
    basis check_1173fc86e5ae_19 x = .allowed ↔ established check_1173fc86e5ae_19 x :=
  basis_iff check_1173fc86e5ae_19 x
example : tests check_1173fc86e5ae_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文节选
第四条（节选）　捐资、认养的单位或个人可以享有绿地、树木一定期限的冠名权。
主体许可行为
-/
def check_1b4dd39acc1e_4 : Rule := ⟨.may, none, some "捐资、认养的单位或个人", "享有绿地、树木一定期限的冠名权"⟩
theorem rule_1b4dd39acc1e_4 (x : Request) :
    basis check_1b4dd39acc1e_4 x = .allowed ↔ established check_1b4dd39acc1e_4 x :=
  basis_iff check_1b4dd39acc1e_4 x
example : tests check_1b4dd39acc1e_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文节选
第十一条（节选）　市城市绿化行政主管部门可以组织专家对设计方案进行论证并提出意见。
主体许可行为
-/
def check_1b4dd39acc1e_11 : Rule := ⟨.may, none, some "市城市绿化行政主管部门", "组织专家对设计方案进行论证并提出意见"⟩
theorem rule_1b4dd39acc1e_11 (x : Request) :
    basis check_1b4dd39acc1e_11 x = .allowed ↔ established check_1b4dd39acc1e_11 x :=
  basis_iff check_1b4dd39acc1e_11 x
example : tests check_1b4dd39acc1e_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文节选
第六条（节选）　市交通运输主管部门可以建立公益性的巡游出租车公共信息服务平台。
主体许可行为
-/
def check_4aceeae286f2_6 : Rule := ⟨.may, none, some "市交通运输主管部门", "建立公益性的巡游出租车公共信息服务平台"⟩
theorem rule_4aceeae286f2_6 (x : Request) :
    basis check_4aceeae286f2_6 x = .allowed ↔ established check_4aceeae286f2_6 x :=
  basis_iff check_4aceeae286f2_6 x
example : tests check_4aceeae286f2_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed60342d20
原文节选
第十二条（节选）　当事人对补偿决定不服的，可以依法申请行政复议或者向人民法院提起行政诉讼。
条件许可行为
-/
def check_ba0a3112b7a6_12 : Rule := ⟨.may, some "当事人对补偿决定不服的", none, "依法申请行政复议或者向人民法院提起行政诉讼"⟩
theorem rule_ba0a3112b7a6_12 (x : Request) :
    basis check_ba0a3112b7a6_12 x = .allowed ↔ established check_ba0a3112b7a6_12 x :=
  basis_iff check_ba0a3112b7a6_12 x
example : tests check_ba0a3112b7a6_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7421b37bf
原文节选
第十九条（节选）　志愿者参加志愿服务的总时数累计达四百小时以上的，可以凭志愿服务绩效证明向市志愿服务工作委员会申请核发志愿服务荣誉卡。
条件许可行为
-/
def check_1798c800d825_19 : Rule := ⟨.may, some "志愿者参加志愿服务的总时数累计达四百小时以上的", none, "凭志愿服务绩效证明向市志愿服务工作委员会申请核发志愿服务荣誉卡"⟩
theorem rule_1798c800d825_19 (x : Request) :
    basis check_1798c800d825_19 x = .allowed ↔ established check_1798c800d825_19 x :=
  basis_iff check_1798c800d825_19 x
example : tests check_1798c800d825_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7421b37bf
原文节选
第二十五条（节选）　志愿服务组织承担民事责任后，可以向有故意或重大过失的志愿者行使追偿权。
条件许可行为
-/
def check_1798c800d825_25 : Rule := ⟨.may, some "志愿服务组织承担民事责任后", none, "向有故意或重大过失的志愿者行使追偿权"⟩
theorem rule_1798c800d825_25 (x : Request) :
    basis check_1798c800d825_25 x = .allowed ↔ established check_1798c800d825_25 x :=
  basis_iff check_1798c800d825_25 x
example : tests check_1798c800d825_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ce59ef84453f
原文节选
第六条（节选）　慈善组织可以采取基金会、社会团体、社会服务机构等组织形式。
主体许可行为
-/
def check_c8125479719f_6 : Rule := ⟨.may, none, some "慈善组织", "采取基金会、社会团体、社会服务机构等组织形式"⟩
theorem rule_c8125479719f_6 (x : Request) :
    basis check_c8125479719f_6 x = .allowed ↔ established check_c8125479719f_6 x :=
  basis_iff check_c8125479719f_6 x
example : tests check_c8125479719f_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff
原文节选
第九条（节选）　市发展和改革部门可以根据项目建设研究需要安排合理费用用于项目前期研究。
主体许可行为
-/
def check_97a4c46834ed_9 : Rule := ⟨.may, none, some "市发展和改革部门", "根据项目建设研究需要安排合理费用用于项目前期研究"⟩
theorem rule_97a4c46834ed_9 (x : Request) :
    basis check_97a4c46834ed_9 x = .allowed ↔ established check_97a4c46834ed_9 x :=
  basis_iff check_97a4c46834ed_9 x
example : tests check_97a4c46834ed_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5fe61cd32456
原文节选
第三十七条（节选）　违法行为人拒不提供姓名、地址、联络电话或者拒绝出示身份证明文件证实其身份的，现场行政执法人员可以按照规定通知公安机关进行现场查验。
条件许可行为
-/
def check_6f77528500ac_37 : Rule := ⟨.may, some "违法行为人拒不提供姓名、地址、联络电话或者拒绝出示身份证明文件证实其身份的", some "现场行政执法人员", "按照规定通知公安机关进行现场查验"⟩
theorem rule_6f77528500ac_37 (x : Request) :
    basis check_6f77528500ac_37 x = .allowed ↔ established check_6f77528500ac_37 x :=
  basis_iff check_6f77528500ac_37 x
example : tests check_6f77528500ac_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第五十条（节选）　公民、法人和其他组织有权要求采集、使用其信息的单位和个人更正、删除与其相关的不实信息。
主体权利行使
-/
def check_f7d7a0ce10e0_50 : Rule := ⟨.right, none, some "公民、法人和其他组织", "要求采集、使用其信息的单位和个人更正、删除与其相关的不实信息"⟩
theorem rule_f7d7a0ce10e0_50 (x : Request) :
    basis check_f7d7a0ce10e0_50 x = .entitled ↔ established check_f7d7a0ce10e0_50 x :=
  basis_iff check_f7d7a0ce10e0_50 x
example : tests check_f7d7a0ce10e0_50 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市智能网联车辆测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cb63eb53200
原文节选
第二十七条（节选）　不配备驾驶人、安全员的，公安机关交通管理部门可以依法对车辆所有人或者管理人进行处理。
条件许可行为
-/
def check_c16ee67cd9bd_27 : Rule := ⟨.may, some "不配备驾驶人、安全员的", some "公安机关交通管理部门", "依法对车辆所有人或者管理人进行处理"⟩
theorem rule_c16ee67cd9bd_27 (x : Request) :
    basis check_c16ee67cd9bd_27 x = .allowed ↔ established check_c16ee67cd9bd_27 x :=
  basis_iff check_c16ee67cd9bd_27 x
example : tests check_c16ee67cd9bd_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市机关运行资产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a6f348a2e85
原文节选
第十三条（节选）　具备条件的，可以依法将闲置不动产改造为便民服务、社区活动等公益场所。
条件许可行为
-/
def check_12d462e179fe_13 : Rule := ⟨.may, some "具备条件的", none, "依法将闲置不动产改造为便民服务、社区活动等公益场所"⟩
theorem rule_12d462e179fe_13 (x : Request) :
    basis check_12d462e179fe_13 x = .allowed ↔ established check_12d462e179fe_13 x :=
  basis_iff check_12d462e179fe_13 x
example : tests check_12d462e179fe_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128531d3912bf
原文节选
第十九条（节选）　单位和村（居）民自行杀灭病媒生物有困难的，可以委托病媒生物消杀专业机构进行杀灭。
条件许可行为
-/
def check_e7f66d2f8b24_19 : Rule := ⟨.may, some "单位和村（居）民自行杀灭病媒生物有困难的", none, "委托病媒生物消杀专业机构进行杀灭"⟩
theorem rule_e7f66d2f8b24_19 (x : Request) :
    basis check_e7f66d2f8b24_19 x = .allowed ↔ established check_e7f66d2f8b24_19 x :=
  basis_iff check_e7f66d2f8b24_19 x
example : tests check_e7f66d2f8b24_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第二十七条（节选）　业主委员会可以按照规定刻制业主大会、业主委员会印章。
主体许可行为
-/
def check_2b7f3803d975_27 : Rule := ⟨.may, none, some "业主委员会", "按照规定刻制业主大会、业主委员会印章"⟩
theorem rule_2b7f3803d975_27 (x : Request) :
    basis check_2b7f3803d975_27 x = .allowed ↔ established check_2b7f3803d975_27 x :=
  basis_iff check_2b7f3803d975_27 x
example : tests check_2b7f3803d975_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市环境噪声管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7df1fa13014
原文节选
第七条（节选）　劝阻、调解无效的，可以向负有社会生活噪声污染防治监督管理职责的部门报告或者投诉。
条件许可行为
-/
def check_3c3f403e91cb_7 : Rule := ⟨.may, some "劝阻、调解无效的", none, "向负有社会生活噪声污染防治监督管理职责的部门报告或者投诉"⟩
theorem rule_3c3f403e91cb_7 (x : Request) :
    basis check_3c3f403e91cb_7 x = .allowed ↔ established check_3c3f403e91cb_7 x :=
  basis_iff check_3c3f403e91cb_7 x
example : tests check_3c3f403e91cb_7 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第三十三条（节选）　生活垃圾分类投放管理责任人发现生活垃圾投放不符合分类要求的，可以要求投放人按要求进行分拣后再行投放；
条件许可行为
-/
def check_29d522835563_33 : Rule := ⟨.may, some "生活垃圾分类投放管理责任人发现生活垃圾投放不符合分类要求的", none, "要求投放人按要求进行分拣后再行投放"⟩
theorem rule_29d522835563_33 (x : Request) :
    basis check_29d522835563_33 x = .allowed ↔ established check_29d522835563_33 x :=
  basis_iff check_29d522835563_33 x
example : tests check_29d522835563_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文节选
第二十四条（节选）　住宅小区电梯存在严重事故隐患需要修理、改造、更新的，可以按照规定申请使用物业专项维修资金。
条件许可行为
-/
def check_def53be66664_24 : Rule := ⟨.may, some "住宅小区电梯存在严重事故隐患需要修理、改造、更新的", none, "按照规定申请使用物业专项维修资金"⟩
theorem rule_def53be66664_24 (x : Request) :
    basis check_def53be66664_24 x = .allowed ↔ established check_def53be66664_24 x :=
  basis_iff check_def53be66664_24 x
example : tests check_def53be66664_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第二十六条（节选）　律师事务所及律师参与矛盾纠纷市场化调解工作的，可以收取调解服务费。
条件许可行为
-/
def check_903ecd00d8eb_26 : Rule := ⟨.may, some "律师事务所及律师参与矛盾纠纷市场化调解工作的", none, "收取调解服务费"⟩
theorem rule_903ecd00d8eb_26 (x : Request) :
    basis check_903ecd00d8eb_26 x = .allowed ↔ established check_903ecd00d8eb_26 x :=
  basis_iff check_903ecd00d8eb_26 x
example : tests check_903ecd00d8eb_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第二十九条（节选）　公证机构可以对公证活动中有争议的事项进行调解。
主体许可行为
-/
def check_903ecd00d8eb_29 : Rule := ⟨.may, none, some "公证机构", "对公证活动中有争议的事项进行调解"⟩
theorem rule_903ecd00d8eb_29 (x : Request) :
    basis check_903ecd00d8eb_29 x = .allowed ↔ established check_903ecd00d8eb_29 x :=
  basis_iff check_903ecd00d8eb_29 x
example : tests check_903ecd00d8eb_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第三十条（节选）　行政机关可以依法对行政争议以及与本机关履行行政管理职能有关的公民、法人或者其他组织之间的民事纠纷进行调解。
主体许可行为
-/
def check_903ecd00d8eb_30 : Rule := ⟨.may, none, some "行政机关", "依法对行政争议以及与本机关履行行政管理职能有关的公民、法人或者其他组织之间的民事纠纷进行调解"⟩
theorem rule_903ecd00d8eb_30 (x : Request) :
    basis check_903ecd00d8eb_30 x = .allowed ↔ established check_903ecd00d8eb_30 x :=
  basis_iff check_903ecd00d8eb_30 x
example : tests check_903ecd00d8eb_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文节选
第二十二条（节选）　各级国家机关可以按照国家有关规定在实施行政许可、财政性资金和项目支持、公共资源交易等方面对守信主体采取激励措施。
主体许可行为
-/
def check_0c87d3256e78_22 : Rule := ⟨.may, none, some "各级国家机关", "按照国家有关规定在实施行政许可、财政性资金和项目支持、公共资源交易等方面对守信主体采取激励措施"⟩
theorem rule_0c87d3256e78_22 (x : Request) :
    basis check_0c87d3256e78_22 x = .allowed ↔ established check_0c87d3256e78_22 x :=
  basis_iff check_0c87d3256e78_22 x
example : tests check_0c87d3256e78_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文节选
第三十二条（节选）　破产企业重整计划被人民法院裁定批准后需要对其信用记录进行修复的，管理人可以凭人民法院作出的批准重整计划裁定书向相关单位提出信用修复申请。
条件许可行为
-/
def check_0c87d3256e78_32 : Rule := ⟨.may, some "破产企业重整计划被人民法院裁定批准后需要对其信用记录进行修复的", some "管理人", "凭人民法院作出的批准重整计划裁定书向相关单位提出信用修复申请"⟩
theorem rule_0c87d3256e78_32 (x : Request) :
    basis check_0c87d3256e78_32 x = .allowed ↔ established check_0c87d3256e78_32 x :=
  basis_iff check_0c87d3256e78_32 x
example : tests check_0c87d3256e78_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文节选
第三十四条（节选）　信用主体认为公共信用信息相关活动中的行政行为侵犯其合法权益的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_0c87d3256e78_34 : Rule := ⟨.may, some "信用主体认为公共信用信息相关活动中的行政行为侵犯其合法权益的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_0c87d3256e78_34 (x : Request) :
    basis check_0c87d3256e78_34 x = .allowed ↔ established check_0c87d3256e78_34 x :=
  basis_iff check_0c87d3256e78_34 x
example : tests check_0c87d3256e78_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第二十八条（节选）　主任会议认为市人民政府、市人民代表大会各专门委员会提出的地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_5a09125f22fb_28 : Rule := ⟨.may, some "主任会议认为市人民政府、市人民代表大会各专门委员会提出的地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_5a09125f22fb_28 (x : Request) :
    basis check_5a09125f22fb_28 x = .allowed ↔ established check_5a09125f22fb_28 x :=
  basis_iff check_5a09125f22fb_28 x
example : tests check_5a09125f22fb_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第五十六条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_5a09125f22fb_56 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会工作机构", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_5a09125f22fb_56 (x : Request) :
    basis check_5a09125f22fb_56 x = .allowed ↔ established check_5a09125f22fb_56 x :=
  basis_iff check_5a09125f22fb_56 x
example : tests check_5a09125f22fb_56 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa39183aff
原文节选
第二十四条（节选）　绩效管理机构可以委托绩效评估专门机构、高等院校、科研院所、社会中介组织等第三方机构对部分绩效目标开展专业测评。
主体许可行为
-/
def check_1fa10459c64f_24 : Rule := ⟨.may, none, some "绩效管理机构", "委托绩效评估专门机构、高等院校、科研院所、社会中介组织等第三方机构对部分绩效目标开展专业测评"⟩
theorem rule_1fa10459c64f_24 (x : Request) :
    basis check_1fa10459c64f_24 x = .allowed ↔ established check_1fa10459c64f_24 x :=
  basis_iff check_1fa10459c64f_24 x
example : tests check_1fa10459c64f_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市萧山湘湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167073089931472
原文节选
第二十八条（节选）　有关部门可以依法委托度假区管委会实施处罚。
主体许可行为
-/
def check_88206e577cde_28 : Rule := ⟨.may, none, some "有关部门", "依法委托度假区管委会实施处罚"⟩
theorem rule_88206e577cde_28 (x : Request) :
    basis check_88206e577cde_28 x = .allowed ↔ established check_88206e577cde_28 x :=
  basis_iff check_88206e577cde_28 x
example : tests check_88206e577cde_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市西湖水域保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
原文节选
第三十七条（节选）　对单位直接或间接向西湖水域超标排放污水造成水体污染的，市环境保护部门可以委托西湖水域管理机构依照水污染防治法律、法规处罚。
条件许可行为
-/
def check_e397102dc86f_37 : Rule := ⟨.may, some "对单位直接或间接向西湖水域超标排放污水造成水体污染的", some "市环境保护部门", "委托西湖水域管理机构依照水污染防治法律、法规处罚"⟩
theorem rule_e397102dc86f_37 (x : Request) :
    basis check_e397102dc86f_37 x = .allowed ↔ established check_e397102dc86f_37 x :=
  basis_iff check_e397102dc86f_37 x
example : tests check_e397102dc86f_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第五十七条（节选）　公安机关交通管理部门可以利用互联网等方式向机动车驾驶人提供违法信息。
主体许可行为
-/
def check_77762c64847f_57 : Rule := ⟨.may, none, some "公安机关交通管理部门", "利用互联网等方式向机动车驾驶人提供违法信息"⟩
theorem rule_77762c64847f_57 (x : Request) :
    basis check_77762c64847f_57 x = .allowed ↔ established check_77762c64847f_57 x :=
  basis_iff check_77762c64847f_57 x
example : tests check_77762c64847f_57 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cabaa1be9
原文节选
第五条（节选）　对非法养犬的，任何单位和个人有权向犬类主管部门举报。
条件权利行使
-/
def check_f08faaa45063_5 : Rule := ⟨.right, some "对非法养犬的", some "任何单位和个人", "向犬类主管部门举报"⟩
theorem rule_f08faaa45063_5 (x : Request) :
    basis check_f08faaa45063_5 x = .entitled ↔ established check_f08faaa45063_5 x :=
  basis_iff check_f08faaa45063_5 x
example : tests check_f08faaa45063_5 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文节选
第四十条（节选）　产权单位出租经营服务场所的，可以委托管理机构统一对外招商确定经营者。
条件许可行为
-/
def check_4a4ad3f009f2_40 : Rule := ⟨.may, some "产权单位出租经营服务场所的", none, "委托管理机构统一对外招商确定经营者"⟩
theorem rule_4a4ad3f009f2_40 (x : Request) :
    basis check_4a4ad3f009f2_40 x = .allowed ↔ established check_4a4ad3f009f2_40 x :=
  basis_iff check_4a4ad3f009f2_40 x
example : tests check_4a4ad3f009f2_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
