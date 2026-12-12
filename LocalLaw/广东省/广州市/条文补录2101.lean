import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第十二条（节选）　知识城管委会可以在社会事业、市政公用事业等领域建立购买公共服务等制度。
许可条件与完整事项
-/
def check_49c462488d24_12 : Rule := ⟨.may, none, some "知识城管委会", .none, "在社会事业、市政公用事业等领域建立购买公共服务等制度"⟩
theorem rule_49c462488d24_12 (e : Evidence) :
    review check_49c462488d24_12 e = .allowed ↔ established check_49c462488d24_12 e :=
  established_iff check_49c462488d24_12 e
example : tests check_49c462488d24_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第十七条（节选）　市人民政府可以设立科技企业孵化器和众创空间补助资金，引导孵化器和众创空间为中小微科技企业提供专业孵化、创业引导和持股孵化等服务。
许可条件与完整事项
-/
def check_0b518ae15e59_17 : Rule := ⟨.may, none, some "市人民政府", .none, "设立科技企业孵化器和众创空间补助资金，引导孵化器和众创空间为中小微科技企业提供专业孵化、创业引导和持股孵化等服务"⟩
theorem rule_0b518ae15e59_17 (e : Evidence) :
    review check_0b518ae15e59_17 e = .allowed ↔ established check_0b518ae15e59_17 e :=
  established_iff check_0b518ae15e59_17 e
example : tests check_0b518ae15e59_17 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第四十五条（节选）　房屋建筑工程项目满足土地、规划条件后，建设单位可以按照基坑支护和土方开挖、地基基础和地下结构、地上结构等施工进展顺序，分阶段申请办理施工许可证。
许可条件与完整事项
-/
def check_0b518ae15e59_45 : Rule := ⟨.may, some "房屋建筑工程项目满足土地、规划条件后", some "建设单位", .none, "按照基坑支护和土方开挖、地基基础和地下结构、地上结构等施工进展顺序，分阶段申请办理施工许可证"⟩
theorem rule_0b518ae15e59_45 (e : Evidence) :
    review check_0b518ae15e59_45 e = .allowed ↔ established check_0b518ae15e59_45 e :=
  established_iff check_0b518ae15e59_45 e
example : tests check_0b518ae15e59_45 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广州市低空经济发展条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2b73c660ef
原文节选
第三十二条（节选）　保险机构可以依法开发与低空经济产业发展相适应的保险产品，推广民用无人驾驶航空器第三者责任保险示范产品，与整机制造企业、运营企业合作开发适应低空飞行特点的商业保险产品。
许可条件与完整事项
-/
def check_565ba11932a5_32 : Rule := ⟨.may, none, some "保险机构", .none, "依法开发与低空经济产业发展相适应的保险产品，推广民用无人驾驶航空器第三者责任保险示范产品，与整机制造企业、运营企业合作开发适应低空飞行特点的商业保险产品"⟩
theorem rule_565ba11932a5_32 (e : Evidence) :
    review check_565ba11932a5_32 e = .allowed ↔ established check_565ba11932a5_32 e :=
  established_iff check_565ba11932a5_32 e
example : tests check_565ba11932a5_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文节选
第二十四条（节选）　线路经营协议约定的经营期限届满六个月前，公共汽车电车线路经营者可以向交通行政主管部门申请延续经营期限。
许可条件与完整事项
-/
def check_ac70a1a9a5c4_24 : Rule := ⟨.may, some "线路经营协议约定的经营期限届满六个月前", some "公共汽车电车线路经营者", .none, "向交通行政主管部门申请延续经营期限"⟩
theorem rule_ac70a1a9a5c4_24 (e : Evidence) :
    review check_ac70a1a9a5c4_24 e = .allowed ↔ established check_ac70a1a9a5c4_24 e :=
  established_iff check_ac70a1a9a5c4_24 e
example : tests check_ac70a1a9a5c4_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第五条（节选）　居民委员会、村民委员会、住宅小区业主委员会可以就本居住区内有关养犬事项制定公约，并组织实施。
许可条件与完整事项
-/
def check_c559b71113f0_5 : Rule := ⟨.may, none, some "居民委员会、村民委员会、住宅小区业主委员会", .none, "就本居住区内有关养犬事项制定公约，并组织实施"⟩
theorem rule_c559b71113f0_5 (e : Evidence) :
    review check_c559b71113f0_5 e = .allowed ↔ established check_c559b71113f0_5 e :=
  established_iff check_c559b71113f0_5 e
example : tests check_c559b71113f0_5 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第九条（节选）　市、区人民政府可以采取场租优惠、购买服务、财政扶持、税收优惠等方式，支持非国有博物馆的发展。
许可条件与方式
-/
def check_a7d4bffbd845_9 : Rule := ⟨.may, none, some "市、区人民政府", .method "采取场租优惠、购买服务、财政扶持、税收优惠等方式", "支持非国有博物馆的发展"⟩
theorem rule_a7d4bffbd845_9 (e : Evidence) :
    review check_a7d4bffbd845_9 e = .allowed ↔ established check_a7d4bffbd845_9 e :=
  established_iff check_a7d4bffbd845_9 e
example : tests check_a7d4bffbd845_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第七条（节选）　市人民代表大会及其常务委员会可以就《中华人民共和国立法法》第八十一条、第八十二条规定的事项，制定地方性法规。
许可条件与完整事项
-/
def check_c864b564e634_7 : Rule := ⟨.may, none, some "市人民代表大会及其常务委员会", .none, "就《中华人民共和国立法法》第八十一条、第八十二条规定的事项，制定地方性法规"⟩
theorem rule_c864b564e634_7 (e : Evidence) :
    review check_c864b564e634_7 e = .allowed ↔ established check_c864b564e634_7 e :=
  established_iff check_c864b564e634_7 e
example : tests check_c864b564e634_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第十条（节选）　市人民代表大会及其常务委员会根据粤港澳大湾区等区域协调发展的需要，可以与其他设区的市协同制定地方性法规。
许可条件与完整事项
-/
def check_c864b564e634_10 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据粤港澳大湾区等区域协调发展的需要", none, .none, "与其他设区的市协同制定地方性法规"⟩
theorem rule_c864b564e634_10 (e : Evidence) :
    review check_c864b564e634_10 e = .allowed ↔ established check_c864b564e634_10 e :=
  established_iff check_c864b564e634_10 e
example : tests check_c864b564e634_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第五十三条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及区人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_c864b564e634_53 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及区人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规解释要求"⟩
theorem rule_c864b564e634_53 (e : Evidence) :
    review check_c864b564e634_53 e = .allowed ↔ established check_c864b564e634_53 e :=
  established_iff check_c864b564e634_53 e
example : tests check_c864b564e634_53 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8
原文节选
第十一条（节选）　城市轨道交通经营单位可以在城市轨道交通用地范围内，依法设置商业、民用通讯、广告等经营设施，以及便民设施、停车场等。
许可条件与完整事项
-/
def check_bd6d64d17615_11 : Rule := ⟨.may, none, some "城市轨道交通经营单位", .none, "在城市轨道交通用地范围内，依法设置商业、民用通讯、广告等经营设施，以及便民设施、停车场等"⟩
theorem rule_bd6d64d17615_11 (e : Evidence) :
    review check_bd6d64d17615_11 e = .allowed ↔ established check_bd6d64d17615_11 e :=
  established_iff check_bd6d64d17615_11 e
example : tests check_bd6d64d17615_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文节选
第五十三条（节选）　市自然资源行政主管部门可以制定房地产登记技术规范，报市人民政府批准后公布实施。
许可条件与完整事项
-/
def check_05334fdfe300_53 : Rule := ⟨.may, none, some "市自然资源行政主管部门", .none, "制定房地产登记技术规范，报市人民政府批准后公布实施"⟩
theorem rule_05334fdfe300_53 (e : Evidence) :
    review check_05334fdfe300_53 e = .allowed ↔ established check_05334fdfe300_53 e :=
  established_iff check_05334fdfe300_53 e
example : tests check_05334fdfe300_53 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444db541d606f
原文节选
第五条（节选）　尚未建立工会组织的，区和镇、街道总工会可以督促并派员帮助、指导。
许可条件与完整事项
-/
def check_74b8b6e1b7e0_5 : Rule := ⟨.may, some "尚未建立工会组织的", some "区和镇、街道总工会", .none, "督促并派员帮助、指导"⟩
theorem rule_74b8b6e1b7e0_5 (e : Evidence) :
    review check_74b8b6e1b7e0_5 e = .allowed ↔ established check_74b8b6e1b7e0_5 e :=
  established_iff check_74b8b6e1b7e0_5 e
example : tests check_74b8b6e1b7e0_5 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36f2629d044e
原文节选
第二十六条（节选）　镇人民政府、街道办事处可以与社会工作服务机构、志愿服务组织、具有公开募捐资格的慈善组织等单位合作，采取在社区依法设立慈善捐赠站点和社区慈善基金、组织社区居民参与互助互济活动等方式，开展社区慈善活动。
许可条件与完整事项
-/
def check_c057acaf272e_26 : Rule := ⟨.may, none, some "镇人民政府、街道办事处", .none, "与社会工作服务机构、志愿服务组织、具有公开募捐资格的慈善组织等单位合作，采取在社区依法设立慈善捐赠站点和社区慈善基金、组织社区居民参与互助互济活动等方式，开展社区慈善活动"⟩
theorem rule_c057acaf272e_26 (e : Evidence) :
    review check_c057acaf272e_26 e = .allowed ↔ established check_c057acaf272e_26 e :=
  established_iff check_c057acaf272e_26 e
example : tests check_c057acaf272e_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广州市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa9fb883a70
原文节选
第十四条（节选）　政务服务管理部门可以通过多种形式在企业集中的产业园区等设立政务服务窗口，提供企业开办、项目建设、人才服务等政策咨询，加强项目全流程帮办代办。
许可条件与完整事项
-/
def check_8965c6c24b5d_14 : Rule := ⟨.may, none, some "政务服务管理部门", .none, "通过多种形式在企业集中的产业园区等设立政务服务窗口，提供企业开办、项目建设、人才服务等政策咨询，加强项目全流程帮办代办"⟩
theorem rule_8965c6c24b5d_14 (e : Evidence) :
    review check_8965c6c24b5d_14 e = .allowed ↔ established check_8965c6c24b5d_14 e :=
  established_iff check_8965c6c24b5d_14 e
example : tests check_8965c6c24b5d_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广州市数据条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de326f21619f
原文节选
第三十九条（节选）　发生突发事件时，有关行业主管部门可以依法要求自然人、法人和非法人组织提供突发事件应对工作所必需的数据，并明确告知数据使用的目的、范围、方式。
许可条件与完整事项
-/
def check_97846c2bffa8_39 : Rule := ⟨.may, some "发生突发事件时", some "有关行业主管部门", .none, "依法要求自然人、法人和非法人组织提供突发事件应对工作所必需的数据，并明确告知数据使用的目的、范围、方式"⟩
theorem rule_97846c2bffa8_39 (e : Evidence) :
    review check_97846c2bffa8_39 e = .allowed ↔ established check_97846c2bffa8_39 e :=
  established_iff check_97846c2bffa8_39 e
example : tests check_97846c2bffa8_39 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广州市智能网联汽车创新发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2edeb60a92
原文节选
第三十二条（节选）　保险机构可以依法开发适应智能网联汽车特点的保险产品，为智能网联汽车上下游企业提供保险服务。
许可条件与完整事项
-/
def check_892ede9c75cb_32 : Rule := ⟨.may, none, some "保险机构", .none, "依法开发适应智能网联汽车特点的保险产品，为智能网联汽车上下游企业提供保险服务"⟩
theorem rule_892ede9c75cb_32 (e : Evidence) :
    review check_892ede9c75cb_32 e = .allowed ↔ established check_892ede9c75cb_32 e :=
  established_iff check_892ede9c75cb_32 e
example : tests check_892ede9c75cb_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广州市机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bd4a203552f6e
原文节选
第九条（节选）　市人民政府可以根据城市规划和大气环境质量状况，采取相应措施合理控制燃油机动车保有量。
许可条件与依据
-/
def check_a1515c96c81a_9 : Rule := ⟨.may, none, some "市人民政府", .basis "根据城市规划和大气环境质量状况", "采取相应措施合理控制燃油机动车保有量"⟩
theorem rule_a1515c96c81a_9 (e : Evidence) :
    review check_a1515c96c81a_9 e = .allowed ↔ established check_a1515c96c81a_9 e :=
  established_iff check_a1515c96c81a_9 e
example : tests check_a1515c96c81a_9 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第十六条（节选）　市林业、水务、海洋、农业等行政主管部门可以根据湿地保护规划，对所管辖的重要湿地组织编制专项保护规划，经市人民政府批准后公布实施。
许可条件与依据
-/
def check_67d15eb20b3b_16 : Rule := ⟨.may, none, some "市林业、水务、海洋、农业等行政主管部门", .basis "根据湿地保护规划", "对所管辖的重要湿地组织编制专项保护规划，经市人民政府批准后公布实施"⟩
theorem rule_67d15eb20b3b_16 (e : Evidence) :
    review check_67d15eb20b3b_16 e = .allowed ↔ established check_67d15eb20b3b_16 e :=
  established_iff check_67d15eb20b3b_16 e
example : tests check_67d15eb20b3b_16 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第二十八条（节选）　市人民政府可以根据大气污染防治的需要，依法划定并公布高污染燃料禁燃区。
许可条件与依据
-/
def check_369481497de3_28 : Rule := ⟨.may, none, some "市人民政府", .basis "根据大气污染防治的需要", "依法划定并公布高污染燃料禁燃区"⟩
theorem rule_369481497de3_28 (e : Evidence) :
    review check_369481497de3_28 e = .allowed ↔ established check_369481497de3_28 e :=
  established_iff check_369481497de3_28 e
example : tests check_369481497de3_28 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文节选
第五条（节选）　生猪屠宰和生猪产品流通行政主管部门可以根据生猪屠宰和生猪产品流通管理的需要，组织联合执法。
许可条件与依据
-/
def check_03f283a6cda7_5 : Rule := ⟨.may, none, some "生猪屠宰和生猪产品流通行政主管部门", .basis "根据生猪屠宰和生猪产品流通管理的需要", "组织联合执法"⟩
theorem rule_03f283a6cda7_5 (e : Evidence) :
    review check_03f283a6cda7_5 e = .allowed ↔ established check_03f283a6cda7_5 e :=
  established_iff check_03f283a6cda7_5 e
example : tests check_03f283a6cda7_5 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《广州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c7e9e0e7734
原文节选
第十九条（节选）　镇人民政府、街道办事处可以根据实际情况设立城中村改造纠纷人民调解委员会。
许可条件与完整事项
-/
def check_ebb6bed89426_19 : Rule := ⟨.may, none, some "镇人民政府、街道办事处", .none, "根据实际情况设立城中村改造纠纷人民调解委员会"⟩
theorem rule_ebb6bed89426_19 (e : Evidence) :
    review check_ebb6bed89426_19 e = .allowed ↔ established check_ebb6bed89426_19 e :=
  established_iff check_ebb6bed89426_19 e
example : tests check_ebb6bed89426_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c7e9e0e7734
原文节选
第二十三条（节选）　本市商事调解组织可以与香港、澳门以及其他境外商事调解组织建立合作机制，为当事人提供对接服务，互聘调解员，开展跨区域商事调解业务合作。
许可条件与完整事项
-/
def check_ebb6bed89426_23 : Rule := ⟨.may, none, some "本市商事调解组织", .none, "与香港、澳门以及其他境外商事调解组织建立合作机制，为当事人提供对接服务，互聘调解员，开展跨区域商事调解业务合作"⟩
theorem rule_ebb6bed89426_23 (e : Evidence) :
    review check_ebb6bed89426_23 e = .allowed ↔ established check_ebb6bed89426_23 e :=
  established_iff check_ebb6bed89426_23 e
example : tests check_ebb6bed89426_23 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文节选
第十八条（节选）　政府可以通过购买服务、项目补贴或奖励等方式，支持和鼓励社会各界开展科普活动。
许可条件与方式
-/
def check_4b067e99f7ea_18 : Rule := ⟨.may, none, some "政府", .method "通过购买服务、项目补贴或奖励等方式", "支持和鼓励社会各界开展科普活动"⟩
theorem rule_4b067e99f7ea_18 (e : Evidence) :
    review check_4b067e99f7ea_18 e = .allowed ↔ established check_4b067e99f7ea_18 e :=
  established_iff check_4b067e99f7ea_18 e
example : tests check_4b067e99f7ea_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第四十一条（节选）　小额贷款公司、融资担保公司、融资租赁公司、商业保理公司等地方金融机构可以依法开发、开展特色金融产品和服务，为科技企业提供融资便利。
许可条件与完整事项
-/
def check_ff3556877d73_41 : Rule := ⟨.may, none, some "小额贷款公司、融资担保公司、融资租赁公司、商业保理公司等地方金融机构", .none, "依法开发、开展特色金融产品和服务，为科技企业提供融资便利"⟩
theorem rule_ff3556877d73_41 (e : Evidence) :
    review check_ff3556877d73_41 e = .allowed ↔ established check_ff3556877d73_41 e :=
  established_iff check_ff3556877d73_41 e
example : tests check_ff3556877d73_41 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广州市绣花式城市治理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193045a87916fa8
原文节选
第十一条（节选）　市、区、镇人民政府可以按照有关规定，对在绣花式城市治理工作中做出显著成绩的单位和个人给予公开表扬、奖励。
许可条件与依据
-/
def check_7daeeaac5c0a_11 : Rule := ⟨.may, none, some "市、区、镇人民政府", .basis "按照有关规定", "对在绣花式城市治理工作中做出显著成绩的单位和个人给予公开表扬、奖励"⟩
theorem rule_7daeeaac5c0a_11 (e : Evidence) :
    review check_7daeeaac5c0a_11 e = .allowed ↔ established check_7daeeaac5c0a_11 e :=
  established_iff check_7daeeaac5c0a_11 e
example : tests check_7daeeaac5c0a_11 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《广州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
原文节选
第二十三条（节选）　国家机关和有关单位在开展招标、采购和招聘、录用、选任人员等活动时，可以到检察机关查询投标人、潜在投标人、供货人、拟录用人员是否有行贿犯罪记录，并根据查询结果，采取预防贿赂行为的措施。
许可条件与完整事项
-/
def check_d5f65e098446_23 : Rule := ⟨.may, some "国家机关和有关单位在开展招标、采购和招聘、录用、选任人员等活动时", none, .none, "到检察机关查询投标人、潜在投标人、供货人、拟录用人员是否有行贿犯罪记录，并根据查询结果，采取预防贿赂行为的措施"⟩
theorem rule_d5f65e098446_23 (e : Evidence) :
    review check_d5f65e098446_23 e = .allowed ↔ established check_d5f65e098446_23 e :=
  established_iff check_d5f65e098446_23 e
example : tests check_d5f65e098446_23 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193046351d30e94
原文节选
第五条（节选）　开发区可以行使本市赋予其他国家级经济功能区的市一级管理权限。
许可条件与完整事项
-/
def check_fcb849798720_5 : Rule := ⟨.may, none, some "开发区", .none, "行使本市赋予其他国家级经济功能区的市一级管理权限"⟩
theorem rule_fcb849798720_5 (e : Evidence) :
    review check_fcb849798720_5 e = .allowed ↔ established check_fcb849798720_5 e :=
  established_iff check_fcb849798720_5 e
example : tests check_fcb849798720_5 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193046351d30e94
原文节选
第二十一条（节选）　管委会可以设立专项资金，采用创业投资等方式对符合产业发展方向的重要项目和关键技术提供财政支持。
许可条件与完整事项
-/
def check_fcb849798720_21 : Rule := ⟨.may, none, some "管委会", .none, "设立专项资金，采用创业投资等方式对符合产业发展方向的重要项目和关键技术提供财政支持"⟩
theorem rule_fcb849798720_21 (e : Evidence) :
    review check_fcb849798720_21 e = .allowed ↔ established check_fcb849798720_21 e :=
  established_iff check_fcb849798720_21 e
example : tests check_fcb849798720_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
