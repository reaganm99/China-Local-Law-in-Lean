import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《广州国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8313ad26930
原文节选
第六条（节选）　境内仲裁机构可以按照国家有关规定在本市设立分支机构。
主体许可行为
-/
def check_30f6a0731878_6 : Rule := ⟨.may, none, some "境内仲裁机构", "按照国家有关规定在本市设立分支机构"⟩
theorem rule_30f6a0731878_6 (x : Request) :
    basis check_30f6a0731878_6 x = .allowed ↔ established check_30f6a0731878_6 x :=
  basis_iff check_30f6a0731878_6 x
example : tests check_30f6a0731878_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8313ad26930
原文节选
第二十九条（节选）　当事人可以约定临时仲裁程序适用国际通行的仲裁规则或者仲裁机构以及境内外仲裁机构在本市设立的分支机构、业务机构和行业协会、商会的相关仲裁规则。
主体许可行为
-/
def check_30f6a0731878_29 : Rule := ⟨.may, none, some "当事人", "约定临时仲裁程序适用国际通行的仲裁规则或者仲裁机构以及境内外仲裁机构在本市设立的分支机构、业务机构和行业协会、商会的相关仲裁规则"⟩
theorem rule_30f6a0731878_29 (x : Request) :
    basis check_30f6a0731878_29 x = .allowed ↔ established check_30f6a0731878_29 x :=
  basis_iff check_30f6a0731878_29 x
example : tests check_30f6a0731878_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8313ad26930
原文节选
第三十四条（节选）　在仲裁程序进行期间，当事人可以依法向仲裁机构以及境内外仲裁机构在本市设立的分支机构、业务机构申请采取保全措施。
条件许可行为
-/
def check_30f6a0731878_34 : Rule := ⟨.may, some "在仲裁程序进行期间", some "当事人", "依法向仲裁机构以及境内外仲裁机构在本市设立的分支机构、业务机构申请采取保全措施"⟩
theorem rule_30f6a0731878_34 (x : Request) :
    basis check_30f6a0731878_34 x = .allowed ↔ established check_30f6a0731878_34 x :=
  basis_iff check_30f6a0731878_34 x
example : tests check_30f6a0731878_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第二十四条（节选）　通过招标、拍卖、公开协商等方式取得农村土地经营权的，当事人可以持取得、流转或者抵押土地经营权的相关材料申请办理土地经营权首次登记、转移登记或者抵押登记。
条件许可行为
-/
def check_7def60b050f4_24 : Rule := ⟨.may, some "通过招标、拍卖、公开协商等方式取得农村土地经营权的", some "当事人", "持取得、流转或者抵押土地经营权的相关材料申请办理土地经营权首次登记、转移登记或者抵押登记"⟩
theorem rule_7def60b050f4_24 (x : Request) :
    basis check_7def60b050f4_24 x = .allowed ↔ established check_7def60b050f4_24 x :=
  basis_iff check_7def60b050f4_24 x
example : tests check_7def60b050f4_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市专利保护和促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bde2e7c170964
原文节选
第六条（节选）　预审或者一致性审核不合格的，可以指引备案主体按照普通程序向国务院专利行政部门提交专利申请。
条件许可行为
-/
def check_710ef395e3dc_6 : Rule := ⟨.may, some "预审或者一致性审核不合格的", none, "指引备案主体按照普通程序向国务院专利行政部门提交专利申请"⟩
theorem rule_710ef395e3dc_6 (x : Request) :
    basis check_710ef395e3dc_6 x = .allowed ↔ established check_710ef395e3dc_6 x :=
  basis_iff check_710ef395e3dc_6 x
example : tests check_710ef395e3dc_6 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第六条（节选）　本市制定的地方性法规不适应知识城发展的，市人民政府可以提请市人民代表大会或者其常务委员会对有关地方性法规的适用范围进行修改；
条件许可行为
-/
def check_49c462488d24_6 : Rule := ⟨.may, some "本市制定的地方性法规不适应知识城发展的", some "市人民政府", "提请市人民代表大会或者其常务委员会对有关地方性法规的适用范围进行修改"⟩
theorem rule_49c462488d24_6 (x : Request) :
    basis check_49c462488d24_6 x = .allowed ↔ established check_49c462488d24_6 x :=
  basis_iff check_49c462488d24_6 x
example : tests check_49c462488d24_6 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市人民防空管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfedd039d49f6
原文节选
第十八条（节选）　企业事业单位、社会团体、基层群众自治组织可以建立人民防空自救互救群众组织。
主体许可行为
-/
def check_12a0c7c9fe66_18 : Rule := ⟨.may, none, some "企业事业单位、社会团体、基层群众自治组织", "建立人民防空自救互救群众组织"⟩
theorem rule_12a0c7c9fe66_18 (x : Request) :
    basis check_12a0c7c9fe66_18 x = .allowed ↔ established check_12a0c7c9fe66_18 x :=
  basis_iff check_12a0c7c9fe66_18 x
example : tests check_12a0c7c9fe66_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第二十条（节选）　政府性基金、涉企行政事业性收费、涉企保证金设置上下限标准的，可以按照下限标准收取。
条件许可行为
-/
def check_0b518ae15e59_20 : Rule := ⟨.may, some "政府性基金、涉企行政事业性收费、涉企保证金设置上下限标准的", none, "按照下限标准收取"⟩
theorem rule_0b518ae15e59_20 (x : Request) :
    basis check_0b518ae15e59_20 x = .allowed ↔ established check_0b518ae15e59_20 x :=
  basis_iff check_0b518ae15e59_20 x
example : tests check_0b518ae15e59_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第四十二条（节选）　国有建设用地的用地单位可以凭国有土地划拨决定书、国有建设用地使用权出让合同或者政府投资项目的用地预审意见等申请办理建设工程规划许可证。
主体许可行为
-/
def check_0b518ae15e59_42 : Rule := ⟨.may, none, some "国有建设用地的用地单位", "凭国有土地划拨决定书、国有建设用地使用权出让合同或者政府投资项目的用地预审意见等申请办理建设工程规划许可证"⟩
theorem rule_0b518ae15e59_42 (x : Request) :
    basis check_0b518ae15e59_42 x = .allowed ↔ established check_0b518ae15e59_42 x :=
  basis_iff check_0b518ae15e59_42 x
example : tests check_0b518ae15e59_42 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第三十七条（节选）　供水单位可以委托物业服务单位或者其他单位代为抄录注册水表读数、收取水费、转交水费发票。
主体许可行为
-/
def check_4e2181b9fd90_37 : Rule := ⟨.may, none, some "供水单位", "委托物业服务单位或者其他单位代为抄录注册水表读数、收取水费、转交水费发票"⟩
theorem rule_4e2181b9fd90_37 (x : Request) :
    basis check_4e2181b9fd90_37 x = .allowed ↔ established check_4e2181b9fd90_37 x :=
  basis_iff check_4e2181b9fd90_37 x
example : tests check_4e2181b9fd90_37 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第四十四条（节选）　公共用水取水点不足的，相关单位可以向供水单位申请增设取水点。
条件许可行为
-/
def check_4e2181b9fd90_44 : Rule := ⟨.may, some "公共用水取水点不足的", some "相关单位", "向供水单位申请增设取水点"⟩
theorem rule_4e2181b9fd90_44 (x : Request) :
    basis check_4e2181b9fd90_44 x = .allowed ↔ established check_4e2181b9fd90_44 x :=
  basis_iff check_4e2181b9fd90_44 x
example : tests check_4e2181b9fd90_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文节选
第二十三条（节选）　因检验不合格未接收的，供电企业可以提供必要的技术指导。
条件许可行为
-/
def check_29dd1a75d8ad_23 : Rule := ⟨.may, some "因检验不合格未接收的", some "供电企业", "提供必要的技术指导"⟩
theorem rule_29dd1a75d8ad_23 (x : Request) :
    basis check_29dd1a75d8ad_23 x = .allowed ↔ established check_29dd1a75d8ad_23 x :=
  basis_iff check_29dd1a75d8ad_23 x
example : tests check_29dd1a75d8ad_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68
原文节选
第六条（节选）　公民、法人或者其他组织有权对违反停车场规划、建设、使用和管理规定的行为通过12345政务服务便民热线或者直接向交通运输等有关行政管理部门和镇人民政府、街道办事处投诉、举报。
主体权利行使
-/
def check_bf1f06d0e7b9_6 : Rule := ⟨.right, none, some "公民、法人或者其他组织", "对违反停车场规划、建设、使用和管理规定的行为通过12345政务服务便民热线或者直接向交通运输等有关行政管理部门和镇人民政府、街道办事处投诉、举报"⟩
theorem rule_bf1f06d0e7b9_6 (x : Request) :
    basis check_bf1f06d0e7b9_6 x = .entitled ↔ established check_bf1f06d0e7b9_6 x :=
  basis_iff check_bf1f06d0e7b9_6 x
example : tests check_bf1f06d0e7b9_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第七条（节选）　市、区人民政府可以发起设立公共图书馆发展社会基金。
主体许可行为
-/
def check_c0555304d246_7 : Rule := ⟨.may, none, some "市、区人民政府", "发起设立公共图书馆发展社会基金"⟩
theorem rule_c0555304d246_7 (x : Request) :
    basis check_c0555304d246_7 x = .allowed ↔ established check_c0555304d246_7 x :=
  basis_iff check_c0555304d246_7 x
example : tests check_c0555304d246_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第二十三条（节选）　工作人员可以多形式、多类型配备。
主体许可行为
-/
def check_c0555304d246_23 : Rule := ⟨.may, none, some "工作人员", "多形式、多类型配备"⟩
theorem rule_c0555304d246_23 (x : Request) :
    basis check_c0555304d246_23 x = .allowed ↔ established check_c0555304d246_23 x :=
  basis_iff check_c0555304d246_23 x
example : tests check_c0555304d246_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文节选
第二十一条（节选）　公共汽车电车线路经营者与交通行政主管部门协商一致后，可以变更线路经营协议。
条件许可行为
-/
def check_ac70a1a9a5c4_21 : Rule := ⟨.may, some "公共汽车电车线路经营者与交通行政主管部门协商一致后", none, "变更线路经营协议"⟩
theorem rule_ac70a1a9a5c4_21 (x : Request) :
    basis check_ac70a1a9a5c4_21 x = .allowed ↔ established check_ac70a1a9a5c4_21 x :=
  basis_iff check_ac70a1a9a5c4_21 x
example : tests check_ac70a1a9a5c4_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第四十四条（节选）　公园管理机构可以根据实际情况投保公众责任险。
主体许可行为
-/
def check_7f49e8eb3eca_44 : Rule := ⟨.may, none, some "公园管理机构", "根据实际情况投保公众责任险"⟩
theorem rule_7f49e8eb3eca_44 (x : Request) :
    basis check_7f49e8eb3eca_44 x = .allowed ↔ established check_7f49e8eb3eca_44 x :=
  basis_iff check_7f49e8eb3eca_44 x
example : tests check_7f49e8eb3eca_44 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第四条（节选）　公安机关可以委托符合法律、法规规定条件的组织实施养犬管理的具体事务。
主体许可行为
-/
def check_c559b71113f0_4 : Rule := ⟨.may, none, some "公安机关", "委托符合法律、法规规定条件的组织实施养犬管理的具体事务"⟩
theorem rule_c559b71113f0_4 (x : Request) :
    basis check_c559b71113f0_4 x = .allowed ↔ established check_c559b71113f0_4 x :=
  basis_iff check_c559b71113f0_4 x
example : tests check_c559b71113f0_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第二十八条（节选）　市政园林行政管理部门可以在其管理的公园内开设犬只活动公共区域。
主体许可行为
-/
def check_c559b71113f0_28 : Rule := ⟨.may, none, some "市政园林行政管理部门", "在其管理的公园内开设犬只活动公共区域"⟩
theorem rule_c559b71113f0_28 (x : Request) :
    basis check_c559b71113f0_28 x = .allowed ↔ established check_c559b71113f0_28 x :=
  basis_iff check_c559b71113f0_28 x
example : tests check_c559b71113f0_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第三十三条（节选）　公安机关可以委托动物诊疗机构、民间犬只救助机构接收、检验和处理弃养、流浪、扣押、没收的犬只。
主体许可行为
-/
def check_c559b71113f0_33 : Rule := ⟨.may, none, some "公安机关", "委托动物诊疗机构、民间犬只救助机构接收、检验和处理弃养、流浪、扣押、没收的犬只"⟩
theorem rule_c559b71113f0_33 (x : Request) :
    basis check_c559b71113f0_33 x = .allowed ↔ established check_c559b71113f0_33 x :=
  basis_iff check_c559b71113f0_33 x
example : tests check_c559b71113f0_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第十一条（节选）　农村集体经济组织可以依法使用本集体经济组织所有的建设用地自办或者以建设用地使用权入股、联营等方式与其他单位和个人共同举办养老服务设施。
主体许可行为
-/
def check_9082bdd79955_11 : Rule := ⟨.may, none, some "农村集体经济组织", "依法使用本集体经济组织所有的建设用地自办或者以建设用地使用权入股、联营等方式与其他单位和个人共同举办养老服务设施"⟩
theorem rule_9082bdd79955_11 (x : Request) :
    basis check_9082bdd79955_11 x = .allowed ↔ established check_9082bdd79955_11 x :=
  basis_iff check_9082bdd79955_11 x
example : tests check_9082bdd79955_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第四十条（节选）　具备法人资格的医疗卫生机构可以通过变更登记事项或者经营范围开展养老服务。
主体许可行为
-/
def check_9082bdd79955_40 : Rule := ⟨.may, none, some "具备法人资格的医疗卫生机构", "通过变更登记事项或者经营范围开展养老服务"⟩
theorem rule_9082bdd79955_40 (x : Request) :
    basis check_9082bdd79955_40 x = .allowed ↔ established check_9082bdd79955_40 x :=
  basis_iff check_9082bdd79955_40 x
example : tests check_9082bdd79955_40 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第六十五条（节选）　其他养老服务组织在提供养老服务时，可以根据设施设备条件、服务质量、护理等级等因素自主确定收费项目、收费标准。
条件许可行为
-/
def check_9082bdd79955_65 : Rule := ⟨.may, some "其他养老服务组织在提供养老服务时", none, "根据设施设备条件、服务质量、护理等级等因素自主确定收费项目、收费标准"⟩
theorem rule_9082bdd79955_65 (x : Request) :
    basis check_9082bdd79955_65 x = .allowed ↔ established check_9082bdd79955_65 x :=
  basis_iff check_9082bdd79955_65 x
example : tests check_9082bdd79955_65 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市劳动关系三方协商规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128587b7e17cf
原文节选
第十二条（节选）　列席会议的人员可以就议题内容发表意见。
主体许可行为
-/
def check_a711f98c7327_12 : Rule := ⟨.may, none, some "列席会议的人员", "就议题内容发表意见"⟩
theorem rule_a711f98c7327_12 (x : Request) :
    basis check_a711f98c7327_12 x = .allowed ↔ established check_a711f98c7327_12 x :=
  basis_iff check_a711f98c7327_12 x
example : tests check_a711f98c7327_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市南沙人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b69e3e61752
原文节选
第四条（节选）　南沙国家机关、事业单位、法定机构、国有企业可以招录或者招聘符合条件的港澳人才。
主体许可行为
-/
def check_8a8bb6c8741e_4 : Rule := ⟨.may, none, some "南沙国家机关、事业单位、法定机构、国有企业", "招录或者招聘符合条件的港澳人才"⟩
theorem rule_8a8bb6c8741e_4 (x : Request) :
    basis check_8a8bb6c8741e_4 x = .allowed ↔ established check_8a8bb6c8741e_4 x :=
  basis_iff check_8a8bb6c8741e_4 x
example : tests check_8a8bb6c8741e_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第九条（节选）　本市制定的地方性法规不适应南沙新区发展的，市人民政府可以提请市人民代表大会或者其常务委员会就其在南沙新区的适用作出决定或者对有关地方性法规进行修改。
条件许可行为
-/
def check_2779f59e98d6_9 : Rule := ⟨.may, some "本市制定的地方性法规不适应南沙新区发展的", some "市人民政府", "提请市人民代表大会或者其常务委员会就其在南沙新区的适用作出决定或者对有关地方性法规进行修改"⟩
theorem rule_2779f59e98d6_9 (x : Request) :
    basis check_2779f59e98d6_9 x = .allowed ↔ established check_2779f59e98d6_9 x :=
  basis_iff check_2779f59e98d6_9 x
example : tests check_2779f59e98d6_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第三十七条（节选）　南沙新区内涉港澳、国外合同的当事人可以依法约定选择内地、港澳或者国外的仲裁机构对案件进行仲裁。
主体许可行为
-/
def check_2779f59e98d6_37 : Rule := ⟨.may, none, some "南沙新区内涉港澳、国外合同的当事人", "依法约定选择内地、港澳或者国外的仲裁机构对案件进行仲裁"⟩
theorem rule_2779f59e98d6_37 (x : Request) :
    basis check_2779f59e98d6_37 x = .allowed ↔ established check_2779f59e98d6_37 x :=
  basis_iff check_2779f59e98d6_37 x
example : tests check_2779f59e98d6_37 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第十条（节选）　市、区人民政府可以利用国有闲置的名人故居、工业遗产等房产为博物馆提供馆舍。
主体许可行为
-/
def check_a7d4bffbd845_10 : Rule := ⟨.may, none, some "市、区人民政府", "利用国有闲置的名人故居、工业遗产等房产为博物馆提供馆舍"⟩
theorem rule_a7d4bffbd845_10 (x : Request) :
    basis check_a7d4bffbd845_10 x = .allowed ↔ established check_a7d4bffbd845_10 x :=
  basis_iff check_a7d4bffbd845_10 x
example : tests check_a7d4bffbd845_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第四十四条（节选）　市文物行政主管部门可以对在文化创意产品开发设计、经营管理等方面作出突出贡献的人员予以绩效奖励。
主体许可行为
-/
def check_a7d4bffbd845_44 : Rule := ⟨.may, none, some "市文物行政主管部门", "对在文化创意产品开发设计、经营管理等方面作出突出贡献的人员予以绩效奖励"⟩
theorem rule_a7d4bffbd845_44 (x : Request) :
    basis check_a7d4bffbd845_44 x = .allowed ↔ established check_a7d4bffbd845_44 x :=
  basis_iff check_a7d4bffbd845_44 x
example : tests check_a7d4bffbd845_44 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第三十八条（节选）　开展历史建筑修缮前，保护责任人可以向所在地的住房城乡建设、规划和自然资源等部门免费申请技术咨询服务。
条件许可行为
-/
def check_f9130055c8cc_38 : Rule := ⟨.may, some "开展历史建筑修缮前", some "保护责任人", "向所在地的住房城乡建设、规划和自然资源等部门免费申请技术咨询服务"⟩
theorem rule_f9130055c8cc_38 (x : Request) :
    basis check_f9130055c8cc_38 x = .allowed ↔ established check_f9130055c8cc_38 x :=
  basis_iff check_f9130055c8cc_38 x
example : tests check_f9130055c8cc_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第四十条（节选）　非国有历史建筑保护责任人按照技术规范、质量标准、修缮图则和修缮设计、施工方案等要求进行修缮的，保护责任人可以向市、区相关行政管理部门申请补助。
条件许可行为
-/
def check_f9130055c8cc_40 : Rule := ⟨.may, some "非国有历史建筑保护责任人按照技术规范、质量标准、修缮图则和修缮设计、施工方案等要求进行修缮的", some "保护责任人", "向市、区相关行政管理部门申请补助"⟩
theorem rule_f9130055c8cc_40 (x : Request) :
    basis check_f9130055c8cc_40 x = .allowed ↔ established check_f9130055c8cc_40 x :=
  basis_iff check_f9130055c8cc_40 x
example : tests check_f9130055c8cc_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第四十四条（节选）　市、区人民政府可以将历史文化名城保护利用项目纳入城市更新基金。
主体许可行为
-/
def check_f9130055c8cc_44 : Rule := ⟨.may, none, some "市、区人民政府", "将历史文化名城保护利用项目纳入城市更新基金"⟩
theorem rule_f9130055c8cc_44 (x : Request) :
    basis check_f9130055c8cc_44 x = .allowed ↔ established check_f9130055c8cc_44 x :=
  basis_iff check_f9130055c8cc_44 x
example : tests check_f9130055c8cc_44 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692ed91aa22bf
原文节选
第二十三条（节选）　市、区人民代表大会常务委员会可以通过听取和审议政府专项工作报告、执法检查、专题调研、代表视察等方式加强对反餐饮浪费工作的监督检查。
主体许可行为
-/
def check_dda2d2695802_23 : Rule := ⟨.may, none, some "市、区人民代表大会常务委员会", "通过听取和审议政府专项工作报告、执法检查、专题调研、代表视察等方式加强对反餐饮浪费工作的监督检查"⟩
theorem rule_dda2d2695802_23 (x : Request) :
    basis check_dda2d2695802_23 x = .allowed ↔ established check_dda2d2695802_23 x :=
  basis_iff check_dda2d2695802_23 x
example : tests check_dda2d2695802_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第十三条（节选）　提案权人以外的单位或者个人提出制定或者修改地方性法规制定规划建议项目的，可以只提出建议项目的名称和立法的主要理由。
条件许可行为
-/
def check_c864b564e634_13 : Rule := ⟨.may, some "提案权人以外的单位或者个人提出制定或者修改地方性法规制定规划建议项目的", none, "只提出建议项目的名称和立法的主要理由"⟩
theorem rule_c864b564e634_13 (x : Request) :
    basis check_c864b564e634_13 x = .allowed ↔ established check_c864b564e634_13 x :=
  basis_iff check_c864b564e634_13 x
example : tests check_c864b564e634_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第十六条（节选）　特别急需制定的，可以依照本办法第四章和第五章的有关规定直接提出地方性法规案。
条件许可行为
-/
def check_c864b564e634_16 : Rule := ⟨.may, some "特别急需制定的", none, "依照本办法第四章和第五章的有关规定直接提出地方性法规案"⟩
theorem rule_c864b564e634_16 (x : Request) :
    basis check_c864b564e634_16 x = .allowed ↔ established check_c864b564e634_16 x :=
  basis_iff check_c864b564e634_16 x
example : tests check_c864b564e634_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377
原文节选
第二十六条（节选）　被征收人对征收决定或者补偿决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_b0f3d1000090_26 : Rule := ⟨.may, some "被征收人对征收决定或者补偿决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_b0f3d1000090_26 (x : Request) :
    basis check_b0f3d1000090_26 x = .allowed ↔ established check_b0f3d1000090_26 x :=
  basis_iff check_b0f3d1000090_26 x
example : tests check_b0f3d1000090_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文节选
第四十八条（节选）　自然资源行政主管部门发现房地产权证书或者房地产登记簿的记载有误的，可以依据原始登记材料对登记笔误进行更正。
条件许可行为
-/
def check_05334fdfe300_48 : Rule := ⟨.may, some "自然资源行政主管部门发现房地产权证书或者房地产登记簿的记载有误的", none, "依据原始登记材料对登记笔误进行更正"⟩
theorem rule_05334fdfe300_48 (x : Request) :
    basis check_05334fdfe300_48 x = .allowed ↔ established check_05334fdfe300_48 x :=
  basis_iff check_05334fdfe300_48 x
example : tests check_05334fdfe300_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文节选
第二十条（节选）　妇女丧偶或者离婚的，有权获得相应的土地承包权、宅基地使用权或者经济补偿。
条件权利行使
-/
def check_9b8b8c0ce158_20 : Rule := ⟨.right, some "妇女丧偶或者离婚的", none, "获得相应的土地承包权、宅基地使用权或者经济补偿"⟩
theorem rule_9b8b8c0ce158_20 (x : Request) :
    basis check_9b8b8c0ce158_20 x = .entitled ↔ established check_9b8b8c0ce158_20 x :=
  basis_iff check_9b8b8c0ce158_20 x
example : tests check_9b8b8c0ce158_20 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文节选
第三十四条（节选）　逾期未改正的，可以建议罢免农村集体经济组织管理人员的职务。
条件许可行为
-/
def check_9b8b8c0ce158_34 : Rule := ⟨.may, some "逾期未改正的", none, "建议罢免农村集体经济组织管理人员的职务"⟩
theorem rule_9b8b8c0ce158_34 (x : Request) :
    basis check_9b8b8c0ce158_34 x = .allowed ↔ established check_9b8b8c0ce158_34 x :=
  basis_iff check_9b8b8c0ce158_34 x
example : tests check_9b8b8c0ce158_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第八条（节选）　市、区应急管理部门可以委托符合《中华人民共和国行政处罚法》规定条件的管理公共事务的组织实施行政处罚。
主体许可行为
-/
def check_bf01e52da037_8 : Rule := ⟨.may, none, some "市、区应急管理部门", "委托符合《中华人民共和国行政处罚法》规定条件的管理公共事务的组织实施行政处罚"⟩
theorem rule_bf01e52da037_8 (x : Request) :
    basis check_bf01e52da037_8 x = .allowed ↔ established check_bf01e52da037_8 x :=
  basis_iff check_bf01e52da037_8 x
example : tests check_bf01e52da037_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文节选
第八条（节选）　市宗教事务部门可以依法委托符合条件的组织实施行政处罚。
主体许可行为
-/
def check_e73e734fcea9_8 : Rule := ⟨.may, none, some "市宗教事务部门", "依法委托符合条件的组织实施行政处罚"⟩
theorem rule_e73e734fcea9_8 (x : Request) :
    basis check_e73e734fcea9_8 x = .allowed ↔ established check_e73e734fcea9_8 x :=
  basis_iff check_e73e734fcea9_8 x
example : tests check_e73e734fcea9_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444db541d606f
原文节选
第六条（节选）　被派遣劳动者可以在劳务派遣单位或者用工单位申请加入工会。
主体许可行为
-/
def check_74b8b6e1b7e0_6 : Rule := ⟨.may, none, some "被派遣劳动者", "在劳务派遣单位或者用工单位申请加入工会"⟩
theorem rule_74b8b6e1b7e0_6 (x : Request) :
    basis check_74b8b6e1b7e0_6 x = .allowed ↔ established check_74b8b6e1b7e0_6 x :=
  basis_iff check_74b8b6e1b7e0_6 x
example : tests check_74b8b6e1b7e0_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444db541d606f
原文节选
第九条（节选）　社区、产业园区、商业街区、商务楼宇等同一区域内的企业可以联合建立区域性职工代表大会。
主体许可行为
-/
def check_74b8b6e1b7e0_9 : Rule := ⟨.may, none, some "社区、产业园区、商业街区、商务楼宇等同一区域内的企业", "联合建立区域性职工代表大会"⟩
theorem rule_74b8b6e1b7e0_9 (x : Request) :
    basis check_74b8b6e1b7e0_9 x = .allowed ↔ established check_74b8b6e1b7e0_9 x :=
  basis_iff check_74b8b6e1b7e0_9 x
example : tests check_74b8b6e1b7e0_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444db541d606f
原文节选
第十二条（节选）　不足十人的，可以在工会委员会中设女职工委员。
条件许可行为
-/
def check_74b8b6e1b7e0_12 : Rule := ⟨.may, some "不足十人的", none, "在工会委员会中设女职工委员"⟩
theorem rule_74b8b6e1b7e0_12 (x : Request) :
    basis check_74b8b6e1b7e0_12 x = .allowed ↔ established check_74b8b6e1b7e0_12 x :=
  basis_iff check_74b8b6e1b7e0_12 x
example : tests check_74b8b6e1b7e0_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市建筑废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1
原文节选
第十八条（节选）　在中心城区的国家、省、市重点工程采取有效噪声控制措施后，建设单位可以向工程行政主管部门申请夜间延时运输；
条件许可行为
-/
def check_a50098e4f01b_18 : Rule := ⟨.may, some "在中心城区的国家、省、市重点工程采取有效噪声控制措施后", some "建设单位", "向工程行政主管部门申请夜间延时运输"⟩
theorem rule_a50098e4f01b_18 (x : Request) :
    basis check_a50098e4f01b_18 x = .allowed ↔ established check_a50098e4f01b_18 x :=
  basis_iff check_a50098e4f01b_18 x
example : tests check_a50098e4f01b_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市建筑废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1
原文节选
第四十条（节选）　单位或者个人可以通过市政务服务便民热线12345投诉、举报建筑废弃物处置过程中的违法行为。
主体许可行为
-/
def check_a50098e4f01b_40 : Rule := ⟨.may, none, some "单位或者个人", "通过市政务服务便民热线12345投诉、举报建筑废弃物处置过程中的违法行为"⟩
theorem rule_a50098e4f01b_40 (x : Request) :
    basis check_a50098e4f01b_40 x = .allowed ↔ established check_a50098e4f01b_40 x :=
  basis_iff check_a50098e4f01b_40 x
example : tests check_a50098e4f01b_40 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36f2629d044e
原文节选
第十八条（节选）　捐赠人、接受捐赠的慈善组织或者开展慈善活动的其他组织可以参照慈善捐赠协议范本对捐赠有关事项作出约定。
主体许可行为
-/
def check_c057acaf272e_18 : Rule := ⟨.may, none, some "捐赠人、接受捐赠的慈善组织或者开展慈善活动的其他组织", "参照慈善捐赠协议范本对捐赠有关事项作出约定"⟩
theorem rule_c057acaf272e_18 (x : Request) :
    basis check_c057acaf272e_18 x = .allowed ↔ established check_c057acaf272e_18 x :=
  basis_iff check_c057acaf272e_18 x
example : tests check_c057acaf272e_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市房地产中介服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857e5af1739
原文节选
第三十四条（节选）　中介服务机构赔偿后，可以向有故意或者重大过失的中介服务人员追偿。
条件许可行为
-/
def check_b8ecd6139c28_34 : Rule := ⟨.may, some "中介服务机构赔偿后", none, "向有故意或者重大过失的中介服务人员追偿"⟩
theorem rule_b8ecd6139c28_34 (x : Request) :
    basis check_b8ecd6139c28_34 x = .allowed ↔ established check_b8ecd6139c28_34 x :=
  basis_iff check_b8ecd6139c28_34 x
example : tests check_b8ecd6139c28_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765699f6188b
原文节选
第四条（节选）　房屋使用安全责任人、房屋受让人、房屋使用人可以向城市建设档案管理机构、建设单位、设计单位、物业服务人、白蚁防治单位等查询房屋设计工作年限、房屋结构类型、楼（屋）面设计最大荷载、竣工图纸和白蚁防治等相关电子或者纸质资料。
主体许可行为
-/
def check_f9097eda5949_4 : Rule := ⟨.may, none, some "房屋使用安全责任人、房屋受让人、房屋使用人", "向城市建设档案管理机构、建设单位、设计单位、物业服务人、白蚁防治单位等查询房屋设计工作年限、房屋结构类型、楼（屋）面设计最大荷载、竣工图纸和白蚁防治等相关电子或者纸质资料"⟩
theorem rule_f9097eda5949_4 (x : Request) :
    basis check_f9097eda5949_4 x = .allowed ↔ established check_f9097eda5949_4 x :=
  basis_iff check_f9097eda5949_4 x
example : tests check_f9097eda5949_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765699f6188b
原文节选
第十五条（节选）　拒不配合巡查的，物业服务人可以按照管理规约限制施工人员、施工机具、机械设备和材料等进入装饰装修活动现场。
条件许可行为
-/
def check_f9097eda5949_15 : Rule := ⟨.may, some "拒不配合巡查的", some "物业服务人", "按照管理规约限制施工人员、施工机具、机械设备和材料等进入装饰装修活动现场"⟩
theorem rule_f9097eda5949_15 (x : Request) :
    basis check_f9097eda5949_15 x = .allowed ↔ established check_f9097eda5949_15 x :=
  basis_iff check_f9097eda5949_15 x
example : tests check_f9097eda5949_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市房屋租赁管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174099f4b89500a
原文节选
第十二条（节选）　承租人可以依法提取和使用住房公积金支付租金。
主体许可行为
-/
def check_10f9a8bd0f4f_12 : Rule := ⟨.may, none, some "承租人", "依法提取和使用住房公积金支付租金"⟩
theorem rule_10f9a8bd0f4f_12 (x : Request) :
    basis check_10f9a8bd0f4f_12 x = .allowed ↔ established check_10f9a8bd0f4f_12 x :=
  basis_iff check_10f9a8bd0f4f_12 x
example : tests check_10f9a8bd0f4f_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第三十七条（节选）　农村生活污水处理产生的污泥经处理后泥质符合相关标准和规范的，可以就地园林绿化等消纳、利用。
条件许可行为
-/
def check_a15888d3b283_37 : Rule := ⟨.may, some "农村生活污水处理产生的污泥经处理后泥质符合相关标准和规范的", none, "就地园林绿化等消纳、利用"⟩
theorem rule_a15888d3b283_37 (x : Request) :
    basis check_a15888d3b283_37 x = .allowed ↔ established check_a15888d3b283_37 x :=
  basis_iff check_a15888d3b283_37 x
example : tests check_a15888d3b283_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市支持民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d23804775b7
原文节选
第七条（节选）　中小民营经济组织联合参与工业用地招标、拍卖、挂牌的，可以按照规定进行工业物业产权分割。
条件许可行为
-/
def check_74a02a9f1691_7 : Rule := ⟨.may, some "中小民营经济组织联合参与工业用地招标、拍卖、挂牌的", none, "按照规定进行工业物业产权分割"⟩
theorem rule_74a02a9f1691_7 (x : Request) :
    basis check_74a02a9f1691_7 x = .allowed ↔ established check_74a02a9f1691_7 x :=
  basis_iff check_74a02a9f1691_7 x
example : tests check_74a02a9f1691_7 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市数据条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de326f21619f
原文节选
第四十条（节选）　单位或者个人可以通过政务服务便民热线等渠道向网信、公安、市场监管、数据等部门投诉举报过度采集个人信息、非法处理或者非法交易数据等行为。
主体许可行为
-/
def check_97846c2bffa8_40 : Rule := ⟨.may, none, some "单位或者个人", "通过政务服务便民热线等渠道向网信、公安、市场监管、数据等部门投诉举报过度采集个人信息、非法处理或者非法交易数据等行为"⟩
theorem rule_97846c2bffa8_40 (x : Request) :
    basis check_97846c2bffa8_40 x = .allowed ↔ established check_97846c2bffa8_40 x :=
  basis_iff check_97846c2bffa8_40 x
example : tests check_97846c2bffa8_40 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市文物保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf
原文节选
第十条（节选）　市、区人民政府可以发起设立文物保护社会基金。
主体许可行为
-/
def check_e055e87aa3da_10 : Rule := ⟨.may, none, some "市、区人民政府", "发起设立文物保护社会基金"⟩
theorem rule_e055e87aa3da_10 (x : Request) :
    basis check_e055e87aa3da_10 x = .allowed ↔ established check_e055e87aa3da_10 x :=
  basis_iff check_e055e87aa3da_10 x
example : tests check_e055e87aa3da_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市文物保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf
原文节选
第二十一条（节选）　非国有不可移动文物保护管理责任人可以向文物行政主管部门申请修缮、保养补助。
主体许可行为
-/
def check_e055e87aa3da_21 : Rule := ⟨.may, none, some "非国有不可移动文物保护管理责任人", "向文物行政主管部门申请修缮、保养补助"⟩
theorem rule_e055e87aa3da_21 (x : Request) :
    basis check_e055e87aa3da_21 x = .allowed ↔ established check_e055e87aa3da_21 x :=
  basis_iff check_e055e87aa3da_21 x
example : tests check_e055e87aa3da_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第四十五条（节选）　旅游者有特殊需求的，可以与旅行社特别约定。
条件许可行为
-/
def check_f7b9a5611aae_45 : Rule := ⟨.may, some "旅游者有特殊需求的", none, "与旅行社特别约定"⟩
theorem rule_f7b9a5611aae_45 (x : Request) :
    basis check_f7b9a5611aae_45 x = .allowed ↔ established check_f7b9a5611aae_45 x :=
  basis_iff check_f7b9a5611aae_45 x
example : tests check_f7b9a5611aae_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第四十七条（节选）　旅行社赔偿后，可以向旅游商店追偿。
条件许可行为
-/
def check_f7b9a5611aae_47 : Rule := ⟨.may, some "旅行社赔偿后", none, "向旅游商店追偿"⟩
theorem rule_f7b9a5611aae_47 (x : Request) :
    basis check_f7b9a5611aae_47 x = .allowed ↔ established check_f7b9a5611aae_47 x :=
  basis_iff check_f7b9a5611aae_47 x
example : tests check_f7b9a5611aae_47 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市智能网联汽车创新发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2edeb60a92
原文节选
第二十条（节选）　已经或者正在其他城市进行道路测试和示范应用活动的智能网联汽车相关企业在本市申请开展相同活动的，可以对其道路测试、示范应用结果进行直接确认。
条件许可行为
-/
def check_892ede9c75cb_20 : Rule := ⟨.may, some "已经或者正在其他城市进行道路测试和示范应用活动的智能网联汽车相关企业在本市申请开展相同活动的", none, "对其道路测试、示范应用结果进行直接确认"⟩
theorem rule_892ede9c75cb_20 (x : Request) :
    basis check_892ede9c75cb_20 x = .allowed ↔ established check_892ede9c75cb_20 x :=
  basis_iff check_892ede9c75cb_20 x
example : tests check_892ede9c75cb_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bd4a203552f6e
原文节选
第七条（节选）　被举报的行为查证属实的，环境保护行政主管部门可以对举报人进行奖励。
条件许可行为
-/
def check_a1515c96c81a_7 : Rule := ⟨.may, some "被举报的行为查证属实的", some "环境保护行政主管部门", "对举报人进行奖励"⟩
theorem rule_a1515c96c81a_7 (x : Request) :
    basis check_a1515c96c81a_7 x = .allowed ↔ established check_a1515c96c81a_7 x :=
  basis_iff check_a1515c96c81a_7 x
example : tests check_a1515c96c81a_7 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第六条（节选）　市水务行政主管部门可以委托流溪河流域管理机构履行流溪河流域保护的相关职责。
主体许可行为
-/
def check_d74ff28c1361_6 : Rule := ⟨.may, none, some "市水务行政主管部门", "委托流溪河流域管理机构履行流溪河流域保护的相关职责"⟩
theorem rule_d74ff28c1361_6 (x : Request) :
    basis check_d74ff28c1361_6 x = .allowed ↔ established check_d74ff28c1361_6 x :=
  basis_iff check_d74ff28c1361_6 x
example : tests check_d74ff28c1361_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第二十六条（节选）　相邻的区人民政府对解决方案有异议的，可以请求市人民政府协调解决。
条件许可行为
-/
def check_d74ff28c1361_26 : Rule := ⟨.may, some "相邻的区人民政府对解决方案有异议的", none, "请求市人民政府协调解决"⟩
theorem rule_d74ff28c1361_26 (x : Request) :
    basis check_d74ff28c1361_26 x = .allowed ↔ established check_d74ff28c1361_26 x :=
  basis_iff check_d74ff28c1361_26 x
example : tests check_d74ff28c1361_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第二十九条（节选）　业主可以委托代理人行使表决权。
主体许可行为
-/
def check_0297df22a88d_29 : Rule := ⟨.may, none, some "业主", "委托代理人行使表决权"⟩
theorem rule_0297df22a88d_29 (x : Request) :
    basis check_0297df22a88d_29 x = .allowed ↔ established check_0297df22a88d_29 x :=
  basis_iff check_0297df22a88d_29 x
example : tests check_0297df22a88d_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第六十六条（节选）　市、区人民政府可以给予必要的物资和资金支持。
主体许可行为
-/
def check_0297df22a88d_66 : Rule := ⟨.may, none, some "市、区人民政府", "给予必要的物资和资金支持"⟩
theorem rule_0297df22a88d_66 (x : Request) :
    basis check_0297df22a88d_66 x = .allowed ↔ established check_0297df22a88d_66 x :=
  basis_iff check_0297df22a88d_66 x
example : tests check_0297df22a88d_66 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第九十三条（节选）　紧急情况下需要维修建筑物及其附属设施的，业主大会或者业主委员会可以依法申请使用维修资金。
条件许可行为
-/
def check_0297df22a88d_93 : Rule := ⟨.may, some "紧急情况下需要维修建筑物及其附属设施的", some "业主大会或者业主委员会", "依法申请使用维修资金"⟩
theorem rule_0297df22a88d_93 (x : Request) :
    basis check_0297df22a88d_93 x = .allowed ↔ established check_0297df22a88d_93 x :=
  basis_iff check_0297df22a88d_93 x
example : tests check_0297df22a88d_93 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第三十九条（节选）　公安、住房和城乡建设、交通运输、市场监督管理、城市管理综合执法等部门可以对不同类型区域、不同光源或者照明设施制定控制性指引。
主体许可行为
-/
def check_369481497de3_39 : Rule := ⟨.may, none, some "公安、住房和城乡建设、交通运输、市场监督管理、城市管理综合执法等部门", "对不同类型区域、不同光源或者照明设施制定控制性指引"⟩
theorem rule_369481497de3_39 (x : Request) :
    basis check_369481497de3_39 x = .allowed ↔ established check_369481497de3_39 x :=
  basis_iff check_369481497de3_39 x
example : tests check_369481497de3_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c7e9e0e7734
原文节选
第十七条（节选）　当事人可以依法自主选择和解、调解、行政裁决、行政复议、仲裁、诉讼等途径化解矛盾纠纷。
主体许可行为
-/
def check_ebb6bed89426_17 : Rule := ⟨.may, none, some "当事人", "依法自主选择和解、调解、行政裁决、行政复议、仲裁、诉讼等途径化解矛盾纠纷"⟩
theorem rule_ebb6bed89426_17 (x : Request) :
    basis check_ebb6bed89426_17 x = .allowed ↔ established check_ebb6bed89426_17 x :=
  basis_iff check_ebb6bed89426_17 x
example : tests check_ebb6bed89426_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第十八条（节选）　在本市参加职工社会医疗保险的人员离开本市到其他统筹地区就业的，可以申请将其个人账户内的余额转移至就业所在地的社会医疗保险账户。
条件许可行为
-/
def check_c44b958f285e_18 : Rule := ⟨.may, some "在本市参加职工社会医疗保险的人员离开本市到其他统筹地区就业的", none, "申请将其个人账户内的余额转移至就业所在地的社会医疗保险账户"⟩
theorem rule_c44b958f285e_18 (x : Request) :
    basis check_c44b958f285e_18 x = .allowed ↔ established check_c44b958f285e_18 x :=
  basis_iff check_c44b958f285e_18 x
example : tests check_c44b958f285e_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第五十三条（节选）　社会医疗保险公众咨询监督委员会发现社会医疗保险基金收支、管理或者运营存在问题的，有权向有关单位提出整改建议；
条件权利行使
-/
def check_c44b958f285e_53 : Rule := ⟨.right, some "社会医疗保险公众咨询监督委员会发现社会医疗保险基金收支、管理或者运营存在问题的", none, "向有关单位提出整改建议"⟩
theorem rule_c44b958f285e_53 (x : Request) :
    basis check_c44b958f285e_53 x = .entitled ↔ established check_c44b958f285e_53 x :=
  basis_iff check_c44b958f285e_53 x
example : tests check_c44b958f285e_53 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市禁止滥食野生动物条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb06c70d392f
原文节选
第十七条（节选）　有关部门发现违法行为的，可以依法查封相关场所和涉案的野生动物及其制品或者扣押涉案的野生动物及其制品；
条件许可行为
-/
def check_3a5b581ffc8d_17 : Rule := ⟨.may, some "有关部门发现违法行为的", none, "依法查封相关场所和涉案的野生动物及其制品或者扣押涉案的野生动物及其制品"⟩
theorem rule_3a5b581ffc8d_17 (x : Request) :
    basis check_3a5b581ffc8d_17 x = .allowed ↔ established check_3a5b581ffc8d_17 x :=
  basis_iff check_3a5b581ffc8d_17 x
example : tests check_3a5b581ffc8d_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第四十三条（节选）　市、区人民政府可以将开展科技创新金融服务的商业银行、保险机构以及地方金融机构纳入财政风险补偿、风险代偿等范围。
主体许可行为
-/
def check_ff3556877d73_43 : Rule := ⟨.may, none, some "市、区人民政府", "将开展科技创新金融服务的商业银行、保险机构以及地方金融机构纳入财政风险补偿、风险代偿等范围"⟩
theorem rule_ff3556877d73_43 (x : Request) :
    basis check_ff3556877d73_43 x = .allowed ↔ established check_ff3556877d73_43 x :=
  basis_iff check_ff3556877d73_43 x
example : tests check_ff3556877d73_43 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019444cefbfa7820
原文节选
第二十二条（节选）　查处机关可以组织开展对已建成违法建设的集中清拆。
主体许可行为
-/
def check_a4f4e0273283_22 : Rule := ⟨.may, none, some "查处机关", "组织开展对已建成违法建设的集中清拆"⟩
theorem rule_a4f4e0273283_22 (x : Request) :
    basis check_a4f4e0273283_22 x = .allowed ↔ established check_a4f4e0273283_22 x :=
  basis_iff check_a4f4e0273283_22 x
example : tests check_a4f4e0273283_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193046351d30e94
原文节选
第九条（节选）　符合条件的公共管理和服务工作人员可以享受人才支持与服务保障待遇。
主体许可行为
-/
def check_fcb849798720_9 : Rule := ⟨.may, none, some "符合条件的公共管理和服务工作人员", "享受人才支持与服务保障待遇"⟩
theorem rule_fcb849798720_9 (x : Request) :
    basis check_fcb849798720_9 x = .allowed ↔ established check_fcb849798720_9 x :=
  basis_iff check_fcb849798720_9 x
example : tests check_fcb849798720_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
