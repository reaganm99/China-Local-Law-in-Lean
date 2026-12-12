import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文节选
第十七条（节选）　鼓励专利权人依法实施其专利。
鼓励事项
-/
def check_a0df11f840b3_17 : Rule := ⟨.encourage, "", none, "专利权人依法实施其专利"⟩
theorem rule_a0df11f840b3_17 (e : Evidence) (c : Claim) :
    review check_a0df11f840b3_17 e c = .matchesText ↔ applies check_a0df11f840b3_17 e c :=
  matches_iff check_a0df11f840b3_17 e c
example : tests check_a0df11f840b3_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc123f493418
原文节选
第九条（节选）　鼓励社会力量举办各类中医医疗机构。
鼓励事项
-/
def check_6d8b49744c72_9 : Rule := ⟨.encourage, "", none, "社会力量举办各类中医医疗机构"⟩
theorem rule_6d8b49744c72_9 (e : Evidence) (c : Claim) :
    review check_6d8b49744c72_9 e c = .matchesText ↔ applies check_6d8b49744c72_9 e c :=
  matches_iff check_6d8b49744c72_9 e c
example : tests check_6d8b49744c72_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ac3104cc29a0
原文节选
第三十七条（节选）　鼓励科研机构、高等学校和大型企业将科学仪器设备、科学数据等科技资源向中小企业开放共享。
鼓励事项
-/
def check_b953d58365b5_37 : Rule := ⟨.encourage, "", none, "科研机构、高等学校和大型企业将科学仪器设备、科学数据等科技资源向中小企业开放共享"⟩
theorem rule_b953d58365b5_37 (e : Evidence) (c : Claim) :
    review check_b953d58365b5_37 e c = .matchesText ↔ applies check_b953d58365b5_37 e c :=
  matches_iff check_b953d58365b5_37 e c
example : tests check_b953d58365b5_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a554b9811872
原文节选
第二十四条（节选）　鼓励和支持对侵害企业权益的行为进行社会监督。
鼓励与支持事项
-/
def check_0b1dfaaef8bd_24 : Rule := ⟨.both, "", none, "对侵害企业权益的行为进行社会监督"⟩
theorem rule_0b1dfaaef8bd_24 (e : Evidence) (c : Claim) :
    review check_0b1dfaaef8bd_24 e c = .matchesText ↔ applies check_0b1dfaaef8bd_24 e c :=
  matches_iff check_0b1dfaaef8bd_24 e c
example : tests check_0b1dfaaef8bd_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9959d7e07bd
原文节选
第八条（节选）　鼓励现有粘土砖生产企业转产新型墙体材料。
鼓励事项
-/
def check_5d2f0703a737_8 : Rule := ⟨.encourage, "", none, "现有粘土砖生产企业转产新型墙体材料"⟩
theorem rule_5d2f0703a737_8 (e : Evidence) (c : Claim) :
    review check_5d2f0703a737_8 e c = .matchesText ↔ applies check_5d2f0703a737_8 e c :=
  matches_iff check_5d2f0703a737_8 e c
example : tests check_5d2f0703a737_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9959d7e07bd
原文节选
第十三条（节选）　鼓励境外、省外投资者在本省从事新型墙体材料科技开发、生产和投资。
鼓励事项
-/
def check_5d2f0703a737_13 : Rule := ⟨.encourage, "", none, "境外、省外投资者在本省从事新型墙体材料科技开发、生产和投资"⟩
theorem rule_5d2f0703a737_13 (e : Evidence) (c : Claim) :
    review check_5d2f0703a737_13 e c = .matchesText ↔ applies check_5d2f0703a737_13 e c :=
  matches_iff check_5d2f0703a737_13 e c
example : tests check_5d2f0703a737_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac73a9f2496
原文节选
第七条（节选）　鼓励农业科研机构、农业试验示范单位独立或者与其他单位合作实施农业科技成果转化。
鼓励事项
-/
def check_496b06ea21d0_7 : Rule := ⟨.encourage, "", none, "农业科研机构、农业试验示范单位独立或者与其他单位合作实施农业科技成果转化"⟩
theorem rule_496b06ea21d0_7 (e : Evidence) (c : Claim) :
    review check_496b06ea21d0_7 e c = .matchesText ↔ applies check_496b06ea21d0_7 e c :=
  matches_iff check_496b06ea21d0_7 e c
example : tests check_496b06ea21d0_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac73a9f2496
原文节选
第二十三条（节选）　鼓励非国有企业、个人、外商及其他投资机构投资入股风险投资公司。
鼓励事项
-/
def check_496b06ea21d0_23 : Rule := ⟨.encourage, "", none, "非国有企业、个人、外商及其他投资机构投资入股风险投资公司"⟩
theorem rule_496b06ea21d0_23 (e : Evidence) (c : Claim) :
    review check_496b06ea21d0_23 e c = .matchesText ↔ applies check_496b06ea21d0_23 e c :=
  matches_iff check_496b06ea21d0_23 e c
example : tests check_496b06ea21d0_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省候鸟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad
原文节选
第三十五条（节选）　鼓励和支持开展候鸟保护国际国内合作与交流。
鼓励与支持事项
-/
def check_8654a3aeaf9c_35 : Rule := ⟨.both, "", none, "开展候鸟保护国际国内合作与交流"⟩
theorem rule_8654a3aeaf9c_35 (e : Evidence) (c : Claim) :
    review check_8654a3aeaf9c_35 e c = .matchesText ↔ applies check_8654a3aeaf9c_35 e c :=
  matches_iff check_8654a3aeaf9c_35 e c
example : tests check_8654a3aeaf9c_35 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2789e8072440
原文节选
第七条（节选）　鼓励高等学校、科研机构、行业协会、商会、企业以及其他组织参与先进制造业发展政策咨询、协同创新、产业合作、行业分析、信息交流等活动。
鼓励事项
-/
def check_826a7469f3cf_7 : Rule := ⟨.encourage, "", none, "高等学校、科研机构、行业协会、商会、企业以及其他组织参与先进制造业发展政策咨询、协同创新、产业合作、行业分析、信息交流等活动"⟩
theorem rule_826a7469f3cf_7 (e : Evidence) (c : Claim) :
    review check_826a7469f3cf_7 e c = .matchesText ↔ applies check_826a7469f3cf_7 e c :=
  matches_iff check_826a7469f3cf_7 e c
example : tests check_826a7469f3cf_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62bfed9b0a4e
原文节选
第四十三条（节选）　鼓励有条件的文化馆、基层综合性文化服务中心等公共文化设施为参与公共文化活动的民间文化团体和街头艺人提供排练场地、业务指导、艺术培训、信息咨询等服务。
鼓励事项
-/
def check_4043d8a9983f_43 : Rule := ⟨.encourage, "", some "有条件的", "文化馆、基层综合性文化服务中心等公共文化设施为参与公共文化活动的民间文化团体和街头艺人提供排练场地、业务指导、艺术培训、信息咨询等服务"⟩
theorem rule_4043d8a9983f_43 (e : Evidence) (c : Claim) :
    review check_4043d8a9983f_43 e c = .matchesText ↔ applies check_4043d8a9983f_43 e c :=
  matches_iff check_4043d8a9983f_43 e c
example : tests check_4043d8a9983f_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第五十六条（节选）　鼓励社会组织和个人通过无偿捐助或者市场化等方式将资金用于农村公路建设、养护。
鼓励事项
-/
def check_831da815302e_56 : Rule := ⟨.encourage, "", none, "社会组织和个人通过无偿捐助或者市场化等方式将资金用于农村公路建设、养护"⟩
theorem rule_831da815302e_56 (e : Evidence) (c : Claim) :
    review check_831da815302e_56 e c = .matchesText ↔ applies check_831da815302e_56 e c :=
  matches_iff check_831da815302e_56 e c
example : tests check_831da815302e_56 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文节选
第二十六条（节选）　鼓励和支持对散养密集区畜禽粪便、污水等废弃物实行分户收集、集中处理利用。
鼓励与支持事项
-/
def check_9daca2d18a89_26 : Rule := ⟨.both, "", none, "对散养密集区畜禽粪便、污水等废弃物实行分户收集、集中处理利用"⟩
theorem rule_9daca2d18a89_26 (e : Evidence) (c : Claim) :
    review check_9daca2d18a89_26 e c = .matchesText ↔ applies check_9daca2d18a89_26 e c :=
  matches_iff check_9daca2d18a89_26 e c
example : tests check_9daca2d18a89_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad
原文节选
第三十八条（节选）　鼓励和支持有条件的设区的市、县（市、区）创建以种业为主导产业的国家和省级现代农业产业园。
鼓励与支持事项
-/
def check_71ae564d8fc3_38 : Rule := ⟨.both, "", some "有条件的", "设区的市、县（市、区）创建以种业为主导产业的国家和省级现代农业产业园"⟩
theorem rule_71ae564d8fc3_38 (e : Evidence) (c : Claim) :
    review check_71ae564d8fc3_38 e c = .matchesText ↔ applies check_71ae564d8fc3_38 e c :=
  matches_iff check_71ae564d8fc3_38 e c
example : tests check_71ae564d8fc3_38 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad
原文节选
第四十三条（节选）　鼓励推广使用高效、安全的农作物种子生产技术和先进适用的种子生产机械。
鼓励事项
-/
def check_71ae564d8fc3_43 : Rule := ⟨.encourage, "", none, "推广使用高效、安全的农作物种子生产技术和先进适用的种子生产机械"⟩
theorem rule_71ae564d8fc3_43 (e : Evidence) (c : Claim) :
    review check_71ae564d8fc3_43 e c = .matchesText ↔ applies check_71ae564d8fc3_43 e c :=
  matches_iff check_71ae564d8fc3_43 e c
example : tests check_71ae564d8fc3_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第四十二条（节选）　鼓励大专院校、科研机构和农业技术推广机构与农民专业合作社联合开展技术研发、试验、示范和推广等合作。
鼓励事项
-/
def check_b3e0c991adfe_42 : Rule := ⟨.encourage, "", none, "大专院校、科研机构和农业技术推广机构与农民专业合作社联合开展技术研发、试验、示范和推广等合作"⟩
theorem rule_b3e0c991adfe_42 (e : Evidence) (c : Claim) :
    review check_b3e0c991adfe_42 e c = .matchesText ↔ applies check_b3e0c991adfe_42 e c :=
  matches_iff check_b3e0c991adfe_42 e c
example : tests check_b3e0c991adfe_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第五十一条（节选）　鼓励医疗责任保险承保机构开发多样化的医疗责任保险产品。
鼓励事项
-/
def check_6bc161365c4e_51 : Rule := ⟨.encourage, "", none, "医疗责任保险承保机构开发多样化的医疗责任保险产品"⟩
theorem rule_6bc161365c4e_51 (e : Evidence) (c : Claim) :
    review check_6bc161365c4e_51 e c = .matchesText ↔ applies check_6bc161365c4e_51 e c :=
  matches_iff check_6bc161365c4e_51 e c
example : tests check_6bc161365c4e_51 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省发展个体私营经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e5dd32c9c
原文节选
第十二条（节选）　鼓励和支持国有企业、事业单位和科技人员依法以高新技术成果投资私营企业。
鼓励与支持事项
-/
def check_68b5880eb965_12 : Rule := ⟨.both, "", none, "国有企业、事业单位和科技人员依法以高新技术成果投资私营企业"⟩
theorem rule_68b5880eb965_12 (e : Evidence) (c : Claim) :
    review check_68b5880eb965_12 e c = .matchesText ↔ applies check_68b5880eb965_12 e c :=
  matches_iff check_68b5880eb965_12 e c
example : tests check_68b5880eb965_12 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文节选
第四十条（节选）　鼓励村（居）民自行避让搬迁。
鼓励事项
-/
def check_7ae6630cecfb_40 : Rule := ⟨.encourage, "", none, "村（居）民自行避让搬迁"⟩
theorem rule_7ae6630cecfb_40 (e : Evidence) (c : Claim) :
    review check_7ae6630cecfb_40 e c = .matchesText ↔ applies check_7ae6630cecfb_40 e c :=
  matches_iff check_7ae6630cecfb_40 e c
example : tests check_7ae6630cecfb_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第二十一条（节选）　鼓励运用新技术、新产品、加强性技术措施等提升消防安全条件。
鼓励事项
-/
def check_17ff11528cde_21 : Rule := ⟨.encourage, "", none, "运用新技术、新产品、加强性技术措施等提升消防安全条件"⟩
theorem rule_17ff11528cde_21 (e : Evidence) (c : Claim) :
    review check_17ff11528cde_21 e c = .matchesText ↔ applies check_17ff11528cde_21 e c :=
  matches_iff check_17ff11528cde_21 e c
example : tests check_17ff11528cde_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第四十二条（节选）　鼓励金融机构开展适应城市更新的金融产品和服务创新。
鼓励事项
-/
def check_17ff11528cde_42 : Rule := ⟨.encourage, "", none, "金融机构开展适应城市更新的金融产品和服务创新"⟩
theorem rule_17ff11528cde_42 (e : Evidence) (c : Claim) :
    review check_17ff11528cde_42 e c = .matchesText ↔ applies check_17ff11528cde_42 e c :=
  matches_iff check_17ff11528cde_42 e c
example : tests check_17ff11528cde_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第四十三条（节选）　鼓励房地产、建筑施工、勘察设计、物业服务等企业和其他社会资本通过资产入股、作价出资等方式参与城市更新项目。
鼓励事项
-/
def check_17ff11528cde_43 : Rule := ⟨.encourage, "", none, "房地产、建筑施工、勘察设计、物业服务等企业和其他社会资本通过资产入股、作价出资等方式参与城市更新项目"⟩
theorem rule_17ff11528cde_43 (e : Evidence) (c : Claim) :
    review check_17ff11528cde_43 e c = .matchesText ↔ applies check_17ff11528cde_43 e c :=
  matches_iff check_17ff11528cde_43 e c
example : tests check_17ff11528cde_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第十一条（节选）　鼓励大气重污染企业投保环境污染责任保险。
鼓励事项
-/
def check_22c0a992b1de_11 : Rule := ⟨.encourage, "", none, "大气重污染企业投保环境污染责任保险"⟩
theorem rule_22c0a992b1de_11 (e : Evidence) (c : Claim) :
    review check_22c0a992b1de_11 e c = .matchesText ↔ applies check_22c0a992b1de_11 e c :=
  matches_iff check_22c0a992b1de_11 e c
example : tests check_22c0a992b1de_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第八条（节选）　鼓励乡（镇）国土空间规划与县（市）国土空间总体规划合并编制。
鼓励事项
-/
def check_a99591739121_8 : Rule := ⟨.encourage, "", none, "乡（镇）国土空间规划与县（市）国土空间总体规划合并编制"⟩
theorem rule_a99591739121_8 (e : Evidence) (c : Claim) :
    review check_a99591739121_8 e c = .matchesText ↔ applies check_a99591739121_8 e c :=
  matches_iff check_a99591739121_8 e c
example : tests check_a99591739121_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第六条（节选）　支持女性劳动者集中的新经济组织、新社会组织、新就业群体等建立妇女组织。
支持事项
-/
def check_59500a935225_6 : Rule := ⟨.support, "", none, "女性劳动者集中的新经济组织、新社会组织、新就业群体等建立妇女组织"⟩
theorem rule_59500a935225_6 (e : Evidence) (c : Claim) :
    review check_59500a935225_6 e c = .matchesText ↔ applies check_59500a935225_6 e c :=
  matches_iff check_59500a935225_6 e c
example : tests check_59500a935225_6 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第十六条（节选）　鼓励具有公开募捐资格的慈善组织设立社会捐助站点和慈善超市。
鼓励事项
-/
def check_b7594f51f245_16 : Rule := ⟨.encourage, "", none, "具有公开募捐资格的慈善组织设立社会捐助站点和慈善超市"⟩
theorem rule_b7594f51f245_16 (e : Evidence) (c : Claim) :
    review check_b7594f51f245_16 e c = .matchesText ↔ applies check_b7594f51f245_16 e c :=
  matches_iff check_b7594f51f245_16 e c
example : tests check_b7594f51f245_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第三十三条（节选）　鼓励和支持慈善组织引进社会工作等专业人才开展慈善服务。
鼓励与支持事项
-/
def check_b7594f51f245_33 : Rule := ⟨.both, "", none, "慈善组织引进社会工作等专业人才开展慈善服务"⟩
theorem rule_b7594f51f245_33 (e : Evidence) (c : Claim) :
    review check_b7594f51f245_33 e c = .matchesText ↔ applies check_b7594f51f245_33 e c :=
  matches_iff check_b7594f51f245_33 e c
example : tests check_b7594f51f245_33 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第四十九条（节选）　鼓励和支持城乡社区、单位在本社区、单位内部开展群众性互助互济活动。
鼓励与支持事项
-/
def check_b7594f51f245_49 : Rule := ⟨.both, "", none, "城乡社区、单位在本社区、单位内部开展群众性互助互济活动"⟩
theorem rule_b7594f51f245_49 (e : Evidence) (c : Claim) :
    review check_b7594f51f245_49 e c = .matchesText ↔ applies check_b7594f51f245_49 e c :=
  matches_iff check_b7594f51f245_49 e c
example : tests check_b7594f51f245_49 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第四十七条（节选）　鼓励电子招标投标交易平台平等竞争。
鼓励事项
-/
def check_db8c38cd5f79_47 : Rule := ⟨.encourage, "", none, "电子招标投标交易平台平等竞争"⟩
theorem rule_db8c38cd5f79_47 (e : Evidence) (c : Claim) :
    review check_db8c38cd5f79_47 e c = .matchesText ↔ applies check_db8c38cd5f79_47 e c :=
  matches_iff check_db8c38cd5f79_47 e c
example : tests check_db8c38cd5f79_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第五十一条（节选）　鼓励、支持已经建成的多层住宅加装电梯。
鼓励与支持事项
-/
def check_a0a3e8b3a550_51 : Rule := ⟨.both, "", none, "已经建成的多层住宅加装电梯"⟩
theorem rule_a0a3e8b3a550_51 (e : Evidence) (c : Claim) :
    review check_a0a3e8b3a550_51 e c = .matchesText ↔ applies check_a0a3e8b3a550_51 e c :=
  matches_iff check_a0a3e8b3a550_51 e c
example : tests check_a0a3e8b3a550_51 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第四十条（节选）　鼓励社会各界采取多种形式资助防洪事业。
鼓励事项
-/
def check_b5d1a5ca8b9e_40 : Rule := ⟨.encourage, "", none, "社会各界采取多种形式资助防洪事业"⟩
theorem rule_b5d1a5ca8b9e_40 (e : Evidence) (c : Claim) :
    review check_b5d1a5ca8b9e_40 e c = .matchesText ↔ applies check_b5d1a5ca8b9e_40 e c :=
  matches_iff check_b5d1a5ca8b9e_40 e c
example : tests check_b5d1a5ca8b9e_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776ea21420b5
原文节选
第二十七条（节选）　鼓励开展河湖保护志愿服务。
鼓励事项
-/
def check_87b30ca91a15_27 : Rule := ⟨.encourage, "", none, "开展河湖保护志愿服务"⟩
theorem rule_87b30ca91a15_27 (e : Evidence) (c : Claim) :
    review check_87b30ca91a15_27 e c = .matchesText ↔ applies check_87b30ca91a15_27 e c :=
  matches_iff check_87b30ca91a15_27 e c
example : tests check_87b30ca91a15_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第十一条（节选）　鼓励父母或者其他监护人陪伴未成年人参观爱国主义教育基地、家风家教基地、禁毒教育基地、博物馆、科技馆等有益于身心健康的场所。
鼓励事项
-/
def check_54b4d3be4eb1_11 : Rule := ⟨.encourage, "", none, "父母或者其他监护人陪伴未成年人参观爱国主义教育基地、家风家教基地、禁毒教育基地、博物馆、科技馆等有益于身心健康的场所"⟩
theorem rule_54b4d3be4eb1_11 (e : Evidence) (c : Claim) :
    review check_54b4d3be4eb1_11 e c = .matchesText ↔ applies check_54b4d3be4eb1_11 e c :=
  matches_iff check_54b4d3be4eb1_11 e c
example : tests check_54b4d3be4eb1_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第四十一条（节选）　鼓励社会工作服务机构、志愿服务组织和志愿者开展公益性家庭教育志愿服务。
鼓励事项
-/
def check_54b4d3be4eb1_41 : Rule := ⟨.encourage, "", none, "社会工作服务机构、志愿服务组织和志愿者开展公益性家庭教育志愿服务"⟩
theorem rule_54b4d3be4eb1_41 (e : Evidence) (c : Claim) :
    review check_54b4d3be4eb1_41 e c = .matchesText ↔ applies check_54b4d3be4eb1_41 e c :=
  matches_iff check_54b4d3be4eb1_41 e c
example : tests check_54b4d3be4eb1_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第五十二条（节选）　鼓励企业吸纳就业困难人员就业。
鼓励事项
-/
def check_57e3d3b5b0ff_52 : Rule := ⟨.encourage, "", none, "企业吸纳就业困难人员就业"⟩
theorem rule_57e3d3b5b0ff_52 (e : Evidence) (c : Claim) :
    review check_57e3d3b5b0ff_52 e c = .matchesText ↔ applies check_57e3d3b5b0ff_52 e c :=
  matches_iff check_57e3d3b5b0ff_52 e c
example : tests check_57e3d3b5b0ff_52 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第十七条（节选）　鼓励志愿服务组织、志愿者到革命老区和脱贫地区开展志愿服务活动。
鼓励事项
-/
def check_d543a621503f_17 : Rule := ⟨.encourage, "", none, "志愿服务组织、志愿者到革命老区和脱贫地区开展志愿服务活动"⟩
theorem rule_d543a621503f_17 (e : Evidence) (c : Claim) :
    review check_d543a621503f_17 e c = .matchesText ↔ applies check_d543a621503f_17 e c :=
  matches_iff check_d543a621503f_17 e c
example : tests check_d543a621503f_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第四十二条（节选）　鼓励企业和其他组织在同等条件下优先招用有良好志愿服务记录的志愿者。
鼓励事项
-/
def check_d543a621503f_42 : Rule := ⟨.encourage, "", none, "企业和其他组织在同等条件下优先招用有良好志愿服务记录的志愿者"⟩
theorem rule_d543a621503f_42 (e : Evidence) (c : Claim) :
    review check_d543a621503f_42 e c = .matchesText ↔ applies check_d543a621503f_42 e c :=
  matches_iff check_d543a621503f_42 e c
example : tests check_d543a621503f_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省数据应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73064dba1244
原文节选
第二十一条（节选）　鼓励自然人、法人和非法人组织向政务部门和公共服务机构共享其合法取得的电子商务、城市管理、物流运输等与经济社会和民生发展密切相关的数据。
鼓励事项
-/
def check_bd71bb2d39e5_21 : Rule := ⟨.encourage, "", none, "自然人、法人和非法人组织向政务部门和公共服务机构共享其合法取得的电子商务、城市管理、物流运输等与经济社会和民生发展密切相关的数据"⟩
theorem rule_bd71bb2d39e5_21 (e : Evidence) (c : Claim) :
    review check_bd71bb2d39e5_21 e c = .matchesText ↔ applies check_bd71bb2d39e5_21 e c :=
  matches_iff check_bd71bb2d39e5_21 e c
example : tests check_bd71bb2d39e5_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省数据应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73064dba1244
原文节选
第四十三条（节选）　支持有关部门、行业组织、企业、教育和科研机构、专业机构等在数据安全风险评估、防范、处置等方面开展协作。
支持事项
-/
def check_bd71bb2d39e5_43 : Rule := ⟨.support, "", none, "有关部门、行业组织、企业、教育和科研机构、专业机构等在数据安全风险评估、防范、处置等方面开展协作"⟩
theorem rule_bd71bb2d39e5_43 (e : Evidence) (c : Claim) :
    review check_bd71bb2d39e5_43 e c = .matchesText ↔ applies check_bd71bb2d39e5_43 e c :=
  matches_iff check_bd71bb2d39e5_43 e c
example : tests check_bd71bb2d39e5_43 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第六条（节选）　鼓励、支持一切组织和个人依法对损害旅游者合法权益的行为进行社会监督。
鼓励与支持事项
-/
def check_eaf6eb99cbef_6 : Rule := ⟨.both, "", none, "一切组织和个人依法对损害旅游者合法权益的行为进行社会监督"⟩
theorem rule_eaf6eb99cbef_6 (e : Evidence) (c : Claim) :
    review check_eaf6eb99cbef_6 e c = .matchesText ↔ applies check_eaf6eb99cbef_6 e c :=
  matches_iff check_eaf6eb99cbef_6 e c
example : tests check_eaf6eb99cbef_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第十六条（节选）　鼓励旅游经营者采用国家推荐性标准和旅游行业标准。
鼓励事项
-/
def check_eaf6eb99cbef_16 : Rule := ⟨.encourage, "", none, "旅游经营者采用国家推荐性标准和旅游行业标准"⟩
theorem rule_eaf6eb99cbef_16 (e : Evidence) (c : Claim) :
    review check_eaf6eb99cbef_16 e c = .matchesText ↔ applies check_eaf6eb99cbef_16 e c :=
  matches_iff check_eaf6eb99cbef_16 e c
example : tests check_eaf6eb99cbef_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第十七条（节选）　鼓励旅行社和旅游者使用国家推荐的合同示范文本。
鼓励事项
-/
def check_eaf6eb99cbef_17 : Rule := ⟨.encourage, "", none, "旅行社和旅游者使用国家推荐的合同示范文本"⟩
theorem rule_eaf6eb99cbef_17 (e : Evidence) (c : Claim) :
    review check_eaf6eb99cbef_17 e c = .matchesText ↔ applies check_eaf6eb99cbef_17 e c :=
  matches_iff check_eaf6eb99cbef_17 e c
example : tests check_eaf6eb99cbef_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第二十六条（节选）　鼓励医疗卫生机构为听力、言语、视力障碍者就医提供手语翻译、助盲导医等服务。
鼓励事项
-/
def check_5a223fca4f85_26 : Rule := ⟨.encourage, "", none, "医疗卫生机构为听力、言语、视力障碍者就医提供手语翻译、助盲导医等服务"⟩
theorem rule_5a223fca4f85_26 (e : Evidence) (c : Claim) :
    review check_5a223fca4f85_26 e c = .matchesText ↔ applies check_5a223fca4f85_26 e c :=
  matches_iff check_5a223fca4f85_26 e c
example : tests check_5a223fca4f85_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第二十七条（节选）　鼓励公共文化场所提供手语讲解或者手语翻译服务。
鼓励事项
-/
def check_5a223fca4f85_27 : Rule := ⟨.encourage, "", none, "公共文化场所提供手语讲解或者手语翻译服务"⟩
theorem rule_5a223fca4f85_27 (e : Evidence) (c : Claim) :
    review check_5a223fca4f85_27 e c = .matchesText ↔ applies check_5a223fca4f85_27 e c :=
  matches_iff check_5a223fca4f85_27 e c
example : tests check_5a223fca4f85_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第四十三条（节选）　鼓励和支持学校在国家法定节假日及寒暑假期间向未成年人免费开放互联网上网服务设施。
鼓励与支持事项
-/
def check_83579ad42747_43 : Rule := ⟨.both, "", none, "学校在国家法定节假日及寒暑假期间向未成年人免费开放互联网上网服务设施"⟩
theorem rule_83579ad42747_43 (e : Evidence) (c : Claim) :
    review check_83579ad42747_43 e c = .matchesText ↔ applies check_83579ad42747_43 e c :=
  matches_iff check_83579ad42747_43 e c
example : tests check_83579ad42747_43 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文节选
第二十四条（节选）　鼓励和支持林产品生产者按照国家和省有关规定申请无公害、绿色、有机产品认证和品牌认定。
鼓励与支持事项
-/
def check_cf7acbb8e847_24 : Rule := ⟨.both, "", none, "林产品生产者按照国家和省有关规定申请无公害、绿色、有机产品认证和品牌认定"⟩
theorem rule_cf7acbb8e847_24 (e : Evidence) (c : Claim) :
    review check_cf7acbb8e847_24 e c = .matchesText ↔ applies check_cf7acbb8e847_24 e c :=
  matches_iff check_cf7acbb8e847_24 e c
example : tests check_cf7acbb8e847_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文节选
第四十二条（节选）　鼓励保险机构开展林木种子生产保险。
鼓励事项
-/
def check_061885a49bbc_42 : Rule := ⟨.encourage, "", none, "保险机构开展林木种子生产保险"⟩
theorem rule_061885a49bbc_42 (e : Evidence) (c : Claim) :
    review check_061885a49bbc_42 e c = .matchesText ↔ applies check_061885a49bbc_42 e c :=
  matches_iff check_061885a49bbc_42 e c
example : tests check_061885a49bbc_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第十七条（节选）　鼓励社会团体、企业制定高于推荐性标准相关技术要求、具有国际国内先进水平的团体标准、企业标准。
鼓励事项
-/
def check_21da0d8f9015_17 : Rule := ⟨.encourage, "", none, "社会团体、企业制定高于推荐性标准相关技术要求、具有国际国内先进水平的团体标准、企业标准"⟩
theorem rule_21da0d8f9015_17 (e : Evidence) (c : Claim) :
    review check_21da0d8f9015_17 e c = .matchesText ↔ applies check_21da0d8f9015_17 e c :=
  matches_iff check_21da0d8f9015_17 e c
example : tests check_21da0d8f9015_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第三十条（节选）　鼓励企业、社会团体和教育、科研机构等将生态保护、能源节约、资源循环利用、新能源开发、污染治理、生态修复等领域重大科学技术成果转化为绿色生态企业标准和绿色生态团体标准。
鼓励事项
-/
def check_21da0d8f9015_30 : Rule := ⟨.encourage, "", none, "企业、社会团体和教育、科研机构等将生态保护、能源节约、资源循环利用、新能源开发、污染治理、生态修复等领域重大科学技术成果转化为绿色生态企业标准和绿色生态团体标准"⟩
theorem rule_21da0d8f9015_30 (e : Evidence) (c : Claim) :
    review check_21da0d8f9015_30 e c = .matchesText ↔ applies check_21da0d8f9015_30 e c :=
  matches_iff check_21da0d8f9015_30 e c
example : tests check_21da0d8f9015_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第七条（节选）　鼓励和支持在档案领域依法开展国际交流与合作。
鼓励与支持事项
-/
def check_df63097d177b_7 : Rule := ⟨.both, "", none, "在档案领域依法开展国际交流与合作"⟩
theorem rule_df63097d177b_7 (e : Evidence) (c : Claim) :
    review check_df63097d177b_7 e c = .matchesText ↔ applies check_df63097d177b_7 e c :=
  matches_iff check_df63097d177b_7 e c
example : tests check_df63097d177b_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第三十条（节选）　鼓励和支持部门档案馆、企业事业单位档案馆向社会开放档案。
鼓励与支持事项
-/
def check_df63097d177b_30 : Rule := ⟨.both, "", none, "部门档案馆、企业事业单位档案馆向社会开放档案"⟩
theorem rule_df63097d177b_30 (e : Evidence) (c : Claim) :
    review check_df63097d177b_30 e c = .matchesText ↔ applies check_df63097d177b_30 e c :=
  matches_iff check_df63097d177b_30 e c
example : tests check_df63097d177b_30 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第四十一条（节选）　鼓励机关、团体、企业事业单位和社会组织利用红色档案开展理想信念教育、党史学习教育、爱国主义教育等教育活动。
鼓励事项
-/
def check_df63097d177b_41 : Rule := ⟨.encourage, "", none, "机关、团体、企业事业单位和社会组织利用红色档案开展理想信念教育、党史学习教育、爱国主义教育等教育活动"⟩
theorem rule_df63097d177b_41 (e : Evidence) (c : Claim) :
    review check_df63097d177b_41 e c = .matchesText ↔ applies check_df63097d177b_41 e c :=
  matches_iff check_df63097d177b_41 e c
example : tests check_df63097d177b_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文节选
第四十九条（节选）　鼓励单位和个人通过认捐武夷山国家公园设施、认养树木或者救助野生动物、授权管理和领办生态保护项目等方式参与武夷山国家公园的保护与建设。
鼓励事项
-/
def check_48e7f3ed55fa_49 : Rule := ⟨.encourage, "", none, "单位和个人通过认捐武夷山国家公园设施、认养树木或者救助野生动物、授权管理和领办生态保护项目等方式参与武夷山国家公园的保护与建设"⟩
theorem rule_48e7f3ed55fa_49 (e : Evidence) (c : Claim) :
    review check_48e7f3ed55fa_49 e c = .matchesText ↔ applies check_48e7f3ed55fa_49 e c :=
  matches_iff check_48e7f3ed55fa_49 e c
example : tests check_48e7f3ed55fa_49 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第七条（节选）　鼓励社会组织和个人向残疾人福利基金会等慈善机构提供捐助。
鼓励事项
-/
def check_2d81521eaaf1_7 : Rule := ⟨.encourage, "", none, "社会组织和个人向残疾人福利基金会等慈善机构提供捐助"⟩
theorem rule_2d81521eaaf1_7 (e : Evidence) (c : Claim) :
    review check_2d81521eaaf1_7 e c = .matchesText ↔ applies check_2d81521eaaf1_7 e c :=
  matches_iff check_2d81521eaaf1_7 e c
example : tests check_2d81521eaaf1_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第四十七条（节选）　鼓励和支持无障碍技术产品的研发、推广和应用。
鼓励与支持事项
-/
def check_2d81521eaaf1_47 : Rule := ⟨.both, "", none, "无障碍技术产品的研发、推广和应用"⟩
theorem rule_2d81521eaaf1_47 (e : Evidence) (c : Claim) :
    review check_2d81521eaaf1_47 e c = .matchesText ↔ applies check_2d81521eaaf1_47 e c :=
  matches_iff check_2d81521eaaf1_47 e c
example : tests check_2d81521eaaf1_47 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第二十条（节选）　鼓励学生自愿参加意外伤害保险。
鼓励事项
-/
def check_f367c1328ca0_20 : Rule := ⟨.encourage, "", none, "学生自愿参加意外伤害保险"⟩
theorem rule_f367c1328ca0_20 (e : Evidence) (c : Claim) :
    review check_f367c1328ca0_20 e c = .matchesText ↔ applies check_f367c1328ca0_20 e c :=
  matches_iff check_f367c1328ca0_20 e c
example : tests check_f367c1328ca0_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第三十条（节选）　鼓励社会中介组织为民办学校提供服务。
鼓励事项
-/
def check_f367c1328ca0_30 : Rule := ⟨.encourage, "", none, "社会中介组织为民办学校提供服务"⟩
theorem rule_f367c1328ca0_30 (e : Evidence) (c : Claim) :
    review check_f367c1328ca0_30 e c = .matchesText ↔ applies check_f367c1328ca0_30 e c :=
  matches_iff check_f367c1328ca0_30 e c
example : tests check_f367c1328ca0_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第三十六条（节选）　鼓励企业捐资助学。
鼓励事项
-/
def check_f367c1328ca0_36 : Rule := ⟨.encourage, "", none, "企业捐资助学"⟩
theorem rule_f367c1328ca0_36 (e : Evidence) (c : Claim) :
    review check_f367c1328ca0_36 e c = .matchesText ↔ applies check_f367c1328ca0_36 e c :=
  matches_iff check_f367c1328ca0_36 e c
example : tests check_f367c1328ca0_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第十七条（节选）　鼓励和支持民营资本依法参股政府投资基金。
鼓励与支持事项
-/
def check_5d38638ae8f6_17 : Rule := ⟨.both, "", none, "民营资本依法参股政府投资基金"⟩
theorem rule_5d38638ae8f6_17 (e : Evidence) (c : Claim) :
    review check_5d38638ae8f6_17 e c = .matchesText ↔ applies check_5d38638ae8f6_17 e c :=
  matches_iff check_5d38638ae8f6_17 e c
example : tests check_5d38638ae8f6_17 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第二十四条（节选）　支持证券公司、会计师事务所、税务师事务所、律师事务所等机构为民营经济组织发行股票、债券、资产证券化产品等直接融资提供专业服务。
支持事项
-/
def check_5d38638ae8f6_24 : Rule := ⟨.support, "", none, "证券公司、会计师事务所、税务师事务所、律师事务所等机构为民营经济组织发行股票、债券、资产证券化产品等直接融资提供专业服务"⟩
theorem rule_5d38638ae8f6_24 (e : Evidence) (c : Claim) :
    review check_5d38638ae8f6_24 e c = .matchesText ↔ applies check_5d38638ae8f6_24 e c :=
  matches_iff check_5d38638ae8f6_24 e c
example : tests check_5d38638ae8f6_24 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776c42cb20df
原文节选
第二十七条（节选）　鼓励农民和农业生产经营组织通过购买保险等方式减轻灾害损失。
鼓励事项
-/
def check_0e237a72c83b_27 : Rule := ⟨.encourage, "", none, "农民和农业生产经营组织通过购买保险等方式减轻灾害损失"⟩
theorem rule_0e237a72c83b_27 (e : Evidence) (c : Claim) :
    review check_0e237a72c83b_27 e c = .matchesText ↔ applies check_0e237a72c83b_27 e c :=
  matches_iff check_0e237a72c83b_27 e c
example : tests check_0e237a72c83b_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第十七条（节选）　鼓励科学开发、利用水能资源。
鼓励事项
-/
def check_a0bbe7789089_17 : Rule := ⟨.encourage, "", none, "科学开发、利用水能资源"⟩
theorem rule_a0bbe7789089_17 (e : Evidence) (c : Claim) :
    review check_a0bbe7789089_17 e c = .matchesText ↔ applies check_a0bbe7789089_17 e c :=
  matches_iff check_a0bbe7789089_17 e c
example : tests check_a0bbe7789089_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0b516f3db3
原文节选
第七条（节选）　鼓励高等院校和其他社会组织中具备法律专业知识的人员参与法律援助志愿者活动。
鼓励事项
-/
def check_95320414b178_7 : Rule := ⟨.encourage, "", none, "高等院校和其他社会组织中具备法律专业知识的人员参与法律援助志愿者活动"⟩
theorem rule_95320414b178_7 (e : Evidence) (c : Claim) :
    review check_95320414b178_7 e c = .matchesText ↔ applies check_95320414b178_7 e c :=
  matches_iff check_95320414b178_7 e c
example : tests check_95320414b178_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第七条（节选）　鼓励大专院校、科研机构以及科技人员开展湿地科学考察。
鼓励事项
-/
def check_017f367cf7cb_7 : Rule := ⟨.encourage, "", none, "大专院校、科研机构以及科技人员开展湿地科学考察"⟩
theorem rule_017f367cf7cb_7 (e : Evidence) (c : Claim) :
    review check_017f367cf7cb_7 e c = .matchesText ↔ applies check_017f367cf7cb_7 e c :=
  matches_iff check_017f367cf7cb_7 e c
example : tests check_017f367cf7cb_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第九条（节选）　鼓励、支持特种设备生产、经营、使用单位和特种设备检验、检测机构按照国家有关规定投保特种设备安全责任保险。
鼓励与支持事项
-/
def check_b111b306bc3f_9 : Rule := ⟨.both, "", none, "特种设备生产、经营、使用单位和特种设备检验、检测机构按照国家有关规定投保特种设备安全责任保险"⟩
theorem rule_b111b306bc3f_9 (e : Evidence) (c : Claim) :
    review check_b111b306bc3f_9 e c = .matchesText ↔ applies check_b111b306bc3f_9 e c :=
  matches_iff check_b111b306bc3f_9 e c
example : tests check_b111b306bc3f_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
原文节选
第三条（节选）　鼓励适龄的健康个人多次、定期献血；
鼓励事项
-/
def check_4cf6228e3d8f_3 : Rule := ⟨.encourage, "", none, "适龄的健康个人多次、定期献血"⟩
theorem rule_4cf6228e3d8f_3 (e : Evidence) (c : Claim) :
    review check_4cf6228e3d8f_3 e c = .matchesText ↔ applies check_4cf6228e3d8f_3 e c :=
  matches_iff check_4cf6228e3d8f_3 e c
example : tests check_4cf6228e3d8f_3 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
原文节选
第九条（节选）　鼓励单位和个人对献血事业进行捐赠。
鼓励事项
-/
def check_4cf6228e3d8f_9 : Rule := ⟨.encourage, "", none, "单位和个人对献血事业进行捐赠"⟩
theorem rule_4cf6228e3d8f_9 (e : Evidence) (c : Claim) :
    review check_4cf6228e3d8f_9 e c = .matchesText ↔ applies check_4cf6228e3d8f_9 e c :=
  matches_iff check_4cf6228e3d8f_9 e c
example : tests check_4cf6228e3d8f_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
原文节选
第三十三条（节选）　鼓励社会各界为献血者提供优待。
鼓励事项
-/
def check_4cf6228e3d8f_33 : Rule := ⟨.encourage, "", none, "社会各界为献血者提供优待"⟩
theorem rule_4cf6228e3d8f_33 (e : Evidence) (c : Claim) :
    review check_4cf6228e3d8f_33 e c = .matchesText ↔ applies check_4cf6228e3d8f_33 e c :=
  matches_iff check_4cf6228e3d8f_33 e c
example : tests check_4cf6228e3d8f_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第十六条（节选）　鼓励跨行政区域的相邻地区共建共享生活垃圾处理设施、场所。
鼓励事项
-/
def check_65e1f07e5d9b_16 : Rule := ⟨.encourage, "", none, "跨行政区域的相邻地区共建共享生活垃圾处理设施、场所"⟩
theorem rule_65e1f07e5d9b_16 (e : Evidence) (c : Claim) :
    review check_65e1f07e5d9b_16 e c = .matchesText ↔ applies check_65e1f07e5d9b_16 e c :=
  matches_iff check_65e1f07e5d9b_16 e c
example : tests check_65e1f07e5d9b_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第二十条（节选）　鼓励律师事务所、人民调解委员会派员进驻在基层综治中心、基层人民法院或者人民法庭、公安派出所等机构设立的调解室。
鼓励事项
-/
def check_0c592052d1b8_20 : Rule := ⟨.encourage, "", none, "律师事务所、人民调解委员会派员进驻在基层综治中心、基层人民法院或者人民法庭、公安派出所等机构设立的调解室"⟩
theorem rule_0c592052d1b8_20 (e : Evidence) (c : Claim) :
    review check_0c592052d1b8_20 e c = .matchesText ↔ applies check_0c592052d1b8_20 e c :=
  matches_iff check_0c592052d1b8_20 e c
example : tests check_0c592052d1b8_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa654ac3b78
原文节选
第十四条（节选）　鼓励图书和电子音像出版、影视制作及动漫产品开发等单位出版、制作有益于提高公众文化素质、促进社会进步的社会科学普及作品。
鼓励事项
-/
def check_3812f88f3c4d_14 : Rule := ⟨.encourage, "", none, "图书和电子音像出版、影视制作及动漫产品开发等单位出版、制作有益于提高公众文化素质、促进社会进步的社会科学普及作品"⟩
theorem rule_3812f88f3c4d_14 (e : Evidence) (c : Claim) :
    review check_3812f88f3c4d_14 e c = .matchesText ↔ applies check_3812f88f3c4d_14 e c :=
  matches_iff check_3812f88f3c4d_14 e c
example : tests check_3812f88f3c4d_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa654ac3b78
原文节选
第十五条（节选）　鼓励和支持文艺团体及文化机构加强社会科学普及作品的创作、演出和展览。
鼓励与支持事项
-/
def check_3812f88f3c4d_15 : Rule := ⟨.both, "", none, "文艺团体及文化机构加强社会科学普及作品的创作、演出和展览"⟩
theorem rule_3812f88f3c4d_15 (e : Evidence) (c : Claim) :
    review check_3812f88f3c4d_15 e c = .matchesText ↔ applies check_3812f88f3c4d_15 e c :=
  matches_iff check_3812f88f3c4d_15 e c
example : tests check_3812f88f3c4d_15 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa654ac3b78
原文节选
第十七条（节选）　鼓励、支持各类组织、个人建设社会科学普及场馆、设施。
鼓励与支持事项
-/
def check_3812f88f3c4d_17 : Rule := ⟨.both, "", none, "各类组织、个人建设社会科学普及场馆、设施"⟩
theorem rule_3812f88f3c4d_17 (e : Evidence) (c : Claim) :
    review check_3812f88f3c4d_17 e c = .matchesText ↔ applies check_3812f88f3c4d_17 e c :=
  matches_iff check_3812f88f3c4d_17 e c
example : tests check_3812f88f3c4d_17 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第十八条（节选）　支持有条件的企业组织实施符合国家产业政策方向的重大科技项目。
支持事项
-/
def check_c0971a342a03_18 : Rule := ⟨.support, "", some "有条件的", "企业组织实施符合国家产业政策方向的重大科技项目"⟩
theorem rule_c0971a342a03_18 (e : Evidence) (c : Claim) :
    review check_c0971a342a03_18 e c = .matchesText ↔ applies check_c0971a342a03_18 e c :=
  matches_iff check_c0971a342a03_18 e c
example : tests check_c0971a342a03_18 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9adc8b70996
原文节选
第九条（节选）　鼓励血防区的村民、居民积极参与血防有关活动。
鼓励事项
-/
def check_aa4bd11ffd86_9 : Rule := ⟨.encourage, "", none, "血防区的村民、居民积极参与血防有关活动"⟩
theorem rule_aa4bd11ffd86_9 (e : Evidence) (c : Claim) :
    review check_aa4bd11ffd86_9 e c = .matchesText ↔ applies check_aa4bd11ffd86_9 e c :=
  matches_iff check_aa4bd11ffd86_9 e c
example : tests check_aa4bd11ffd86_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d2a322b88
原文节选
第二十三条（节选）　鼓励境外和外省投资者来本省从事资源综合利用开发和投资。
鼓励事项
-/
def check_2df9c29578e6_23 : Rule := ⟨.encourage, "", none, "境外和外省投资者来本省从事资源综合利用开发和投资"⟩
theorem rule_2df9c29578e6_23 (e : Evidence) (c : Claim) :
    review check_2df9c29578e6_23 e c = .matchesText ↔ applies check_2df9c29578e6_23 e c :=
  matches_iff check_2df9c29578e6_23 e c
example : tests check_2df9c29578e6_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文节选
第三十八条（节选）　支持公民、法人和其他组织通过融资、合作、入股等方式将非物质文化遗产及其资源转化为文化产品和文化服务。
支持事项
-/
def check_116bace29055_38 : Rule := ⟨.support, "", none, "公民、法人和其他组织通过融资、合作、入股等方式将非物质文化遗产及其资源转化为文化产品和文化服务"⟩
theorem rule_116bace29055_38 (e : Evidence) (c : Claim) :
    review check_116bace29055_38 e c = .matchesText ↔ applies check_116bace29055_38 e c :=
  matches_iff check_116bace29055_38 e c
example : tests check_116bace29055_38 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文节选
第四十一条（节选）　鼓励种植、养殖与非物质文化遗产代表性项目密切相关的天然原材料。
鼓励事项
-/
def check_116bace29055_41 : Rule := ⟨.encourage, "", none, "种植、养殖与非物质文化遗产代表性项目密切相关的天然原材料"⟩
theorem rule_116bace29055_41 (e : Evidence) (c : Claim) :
    review check_116bace29055_41 e c = .matchesText ↔ applies check_116bace29055_41 e c :=
  matches_iff check_116bace29055_41 e c
example : tests check_116bace29055_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第五条（节选）　鼓励环境科学技术研究和先进适用的环境保护技术的推广应用。
鼓励事项
-/
def check_ec50cc93b5b7_5 : Rule := ⟨.encourage, "", none, "环境科学技术研究和先进适用的环境保护技术的推广应用"⟩
theorem rule_ec50cc93b5b7_5 (e : Evidence) (c : Claim) :
    review check_ec50cc93b5b7_5 e c = .matchesText ↔ applies check_ec50cc93b5b7_5 e c :=
  matches_iff check_ec50cc93b5b7_5 e c
example : tests check_ec50cc93b5b7_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第六条（节选）　鼓励社会组织和个人开展形式多样的鄱阳湖生态经济区环境保护宣传活动。
鼓励事项
-/
def check_ec50cc93b5b7_6 : Rule := ⟨.encourage, "", none, "社会组织和个人开展形式多样的鄱阳湖生态经济区环境保护宣传活动"⟩
theorem rule_ec50cc93b5b7_6 (e : Evidence) (c : Claim) :
    review check_ec50cc93b5b7_6 e c = .matchesText ↔ applies check_ec50cc93b5b7_6 e c :=
  matches_iff check_ec50cc93b5b7_6 e c
example : tests check_ec50cc93b5b7_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
