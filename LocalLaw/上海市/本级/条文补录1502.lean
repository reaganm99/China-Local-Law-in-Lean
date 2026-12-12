import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第十七条（节选）　鼓励行业协会、学会等社会组织参与相关规划编制、技术标准制定、科技成果转化、科学普及等活动。
鼓励事项
-/
def check_4201e9beaee2_17 : Rule := ⟨.encourage, "", none, "行业协会、学会等社会组织参与相关规划编制、技术标准制定、科技成果转化、科学普及等活动"⟩
theorem rule_4201e9beaee2_17 (e : Evidence) (c : Claim) :
    review check_4201e9beaee2_17 e c = .matchesText ↔ applies check_4201e9beaee2_17 e c :=
  matches_iff check_4201e9beaee2_17 e c
example : tests check_4201e9beaee2_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第二十九条（节选）　支持在张江科学城开展公共服务类建设项目和相关重大建设项目的投资审批制度改革。
支持事项
-/
def check_4201e9beaee2_29 : Rule := ⟨.support, "", none, "在张江科学城开展公共服务类建设项目和相关重大建设项目的投资审批制度改革"⟩
theorem rule_4201e9beaee2_29 (e : Evidence) (c : Claim) :
    review check_4201e9beaee2_29 e c = .matchesText ↔ applies check_4201e9beaee2_29 e c :=
  matches_iff check_4201e9beaee2_29 e c
example : tests check_4201e9beaee2_29 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第三十一条（节选）　支持张江国家自主创新示范区与自贸试验区以及临港新片区联动发展。
支持事项
-/
def check_4201e9beaee2_31 : Rule := ⟨.support, "", none, "张江国家自主创新示范区与自贸试验区以及临港新片区联动发展"⟩
theorem rule_4201e9beaee2_31 (e : Evidence) (c : Claim) :
    review check_4201e9beaee2_31 e c = .matchesText ↔ applies check_4201e9beaee2_31 e c :=
  matches_iff check_4201e9beaee2_31 e c
example : tests check_4201e9beaee2_31 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第四十一条（节选）　鼓励融资租赁机构开展企业无形资产融资租赁业务。
鼓励事项
-/
def check_4201e9beaee2_41 : Rule := ⟨.encourage, "", none, "融资租赁机构开展企业无形资产融资租赁业务"⟩
theorem rule_4201e9beaee2_41 (e : Evidence) (c : Claim) :
    review check_4201e9beaee2_41 e c = .matchesText ↔ applies check_4201e9beaee2_41 e c :=
  matches_iff check_4201e9beaee2_41 e c
example : tests check_4201e9beaee2_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第四十三条（节选）　本市支持开展科技创新的企业在上海股权托管交易机构挂牌。
支持事项
-/
def check_4201e9beaee2_43 : Rule := ⟨.support, "本市", none, "开展科技创新的企业在上海股权托管交易机构挂牌"⟩
theorem rule_4201e9beaee2_43 (e : Evidence) (c : Claim) :
    review check_4201e9beaee2_43 e c = .matchesText ↔ applies check_4201e9beaee2_43 e c :=
  matches_iff check_4201e9beaee2_43 e c
example : tests check_4201e9beaee2_43 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第五十七条（节选）　鼓励企业、科研事业单位、学术团体、行业协会以及个人等对科技创新给予奖励。
鼓励事项
-/
def check_4201e9beaee2_57 : Rule := ⟨.encourage, "", none, "企业、科研事业单位、学术团体、行业协会以及个人等对科技创新给予奖励"⟩
theorem rule_4201e9beaee2_57 (e : Evidence) (c : Claim) :
    review check_4201e9beaee2_57 e c = .matchesText ↔ applies check_4201e9beaee2_57 e c :=
  matches_iff check_4201e9beaee2_57 e c
example : tests check_4201e9beaee2_57 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e723cb4f377c
原文节选
第六条（节选）　鼓励和支持学生及其家长、社会组织、社会公众有序参与教育督导。
鼓励与支持事项
-/
def check_e1c0a8b502c2_6 : Rule := ⟨.both, "", none, "学生及其家长、社会组织、社会公众有序参与教育督导"⟩
theorem rule_e1c0a8b502c2_6 (e : Evidence) (c : Claim) :
    review check_e1c0a8b502c2_6 e c = .matchesText ↔ applies check_e1c0a8b502c2_6 e c :=
  matches_iff check_e1c0a8b502c2_6 e c
example : tests check_e1c0a8b502c2_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第六条（节选）　本市鼓励各区、各部门、各企业事业单位建立首席数据官制度。
鼓励事项
-/
def check_73ae098bb7c2_6 : Rule := ⟨.encourage, "本市", none, "各区、各部门、各企业事业单位建立首席数据官制度"⟩
theorem rule_73ae098bb7c2_6 (e : Evidence) (c : Claim) :
    review check_73ae098bb7c2_6 e c = .matchesText ↔ applies check_73ae098bb7c2_6 e c :=
  matches_iff check_73ae098bb7c2_6 e c
example : tests check_73ae098bb7c2_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第十一条（节选）　本市支持数据相关行业协会和组织发展。
支持事项
-/
def check_73ae098bb7c2_11 : Rule := ⟨.support, "本市", none, "数据相关行业协会和组织发展"⟩
theorem rule_73ae098bb7c2_11 (e : Evidence) (c : Claim) :
    review check_73ae098bb7c2_11 e c = .matchesText ↔ applies check_73ae098bb7c2_11 e c :=
  matches_iff check_73ae098bb7c2_11 e c
example : tests check_73ae098bb7c2_11 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第八十五条（节选）　本市支持数据安全检测评估、认证等专业机构依法开展服务活动。
支持事项
-/
def check_73ae098bb7c2_85 : Rule := ⟨.support, "本市", none, "数据安全检测评估、认证等专业机构依法开展服务活动"⟩
theorem rule_73ae098bb7c2_85 (e : Evidence) (c : Claim) :
    review check_73ae098bb7c2_85 e c = .matchesText ↔ applies check_73ae098bb7c2_85 e c :=
  matches_iff check_73ae098bb7c2_85 e c
example : tests check_73ae098bb7c2_85 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第九条（节选）　鼓励志愿者和志愿服务组织参与文物普查、文物知识的宣传和讲解以及辅助服务等工作。
鼓励事项
-/
def check_016c7267f7f9_9 : Rule := ⟨.encourage, "", none, "志愿者和志愿服务组织参与文物普查、文物知识的宣传和讲解以及辅助服务等工作"⟩
theorem rule_016c7267f7f9_9 (e : Evidence) (c : Claim) :
    review check_016c7267f7f9_9 e c = .matchesText ↔ applies check_016c7267f7f9_9 e c :=
  matches_iff check_016c7267f7f9_9 e c
example : tests check_016c7267f7f9_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第十条（节选）　本市鼓励和支持文物保护的科学技术研究。
鼓励与支持事项
-/
def check_016c7267f7f9_10 : Rule := ⟨.both, "本市", none, "文物保护的科学技术研究"⟩
theorem rule_016c7267f7f9_10 (e : Evidence) (c : Claim) :
    review check_016c7267f7f9_10 e c = .matchesText ↔ applies check_016c7267f7f9_10 e c :=
  matches_iff check_016c7267f7f9_10 e c
example : tests check_016c7267f7f9_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第三十八条（节选）　鼓励各级各类教育机构利用文物资源开展教育活动。
鼓励事项
-/
def check_016c7267f7f9_38 : Rule := ⟨.encourage, "", none, "各级各类教育机构利用文物资源开展教育活动"⟩
theorem rule_016c7267f7f9_38 (e : Evidence) (c : Claim) :
    review check_016c7267f7f9_38 e c = .matchesText ↔ applies check_016c7267f7f9_38 e c :=
  matches_iff check_016c7267f7f9_38 e c
example : tests check_016c7267f7f9_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第九条（节选）　本市鼓励开展绿色设计、固体废物利用和处置技术、标准认证体系等领域的国际交流与合作。
鼓励事项
-/
def check_041a6a6c507b_9 : Rule := ⟨.encourage, "本市", none, "开展绿色设计、固体废物利用和处置技术、标准认证体系等领域的国际交流与合作"⟩
theorem rule_041a6a6c507b_9 (e : Evidence) (c : Claim) :
    review check_041a6a6c507b_9 e c = .matchesText ↔ applies check_041a6a6c507b_9 e c :=
  matches_iff check_041a6a6c507b_9 e c
example : tests check_041a6a6c507b_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第三十九条（节选）　支持符合标准的湿垃圾资源化利用产品在林业、农业等领域的应用。
支持事项
-/
def check_041a6a6c507b_39 : Rule := ⟨.support, "", none, "符合标准的湿垃圾资源化利用产品在林业、农业等领域的应用"⟩
theorem rule_041a6a6c507b_39 (e : Evidence) (c : Claim) :
    review check_041a6a6c507b_39 e c = .matchesText ↔ applies check_041a6a6c507b_39 e c :=
  matches_iff check_041a6a6c507b_39 e c
example : tests check_041a6a6c507b_39 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第五十一条（节选）　鼓励将无废城市建设内容纳入其他相关创建标准。
鼓励事项
-/
def check_041a6a6c507b_51 : Rule := ⟨.encourage, "", none, "将无废城市建设内容纳入其他相关创建标准"⟩
theorem rule_041a6a6c507b_51 (e : Evidence) (c : Claim) :
    review check_041a6a6c507b_51 e c = .matchesText ↔ applies check_041a6a6c507b_51 e c :=
  matches_iff check_041a6a6c507b_51 e c
example : tests check_041a6a6c507b_51 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第九条（节选）　鼓励社会团体和企业制定、完善具有引领性的无障碍环境建设团体标准和企业标准。
鼓励事项
-/
def check_8ffd735b1987_9 : Rule := ⟨.encourage, "", none, "社会团体和企业制定、完善具有引领性的无障碍环境建设团体标准和企业标准"⟩
theorem rule_8ffd735b1987_9 (e : Evidence) (c : Claim) :
    review check_8ffd735b1987_9 e c = .matchesText ↔ applies check_8ffd735b1987_9 e c :=
  matches_iff check_8ffd735b1987_9 e c
example : tests check_8ffd735b1987_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第四十一条（节选）　鼓励开发满足残疾人、老年人等需求的即时通讯、远程医疗、学习教育、地图导航、金融支付、网络购物和预约服务等无障碍应用程序。
鼓励事项
-/
def check_8ffd735b1987_41 : Rule := ⟨.encourage, "", none, "开发满足残疾人、老年人等需求的即时通讯、远程医疗、学习教育、地图导航、金融支付、网络购物和预约服务等无障碍应用程序"⟩
theorem rule_8ffd735b1987_41 (e : Evidence) (c : Claim) :
    review check_8ffd735b1987_41 e c = .matchesText ↔ applies check_8ffd735b1987_41 e c :=
  matches_iff check_8ffd735b1987_41 e c
example : tests check_8ffd735b1987_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第五十一条（节选）　本市鼓励邮政、快递企业为行动不便的残疾人、老年人提供上门收寄服务。
鼓励事项
-/
def check_8ffd735b1987_51 : Rule := ⟨.encourage, "本市", none, "邮政、快递企业为行动不便的残疾人、老年人提供上门收寄服务"⟩
theorem rule_8ffd735b1987_51 (e : Evidence) (c : Claim) :
    review check_8ffd735b1987_51 e c = .matchesText ↔ applies check_8ffd735b1987_51 e c :=
  matches_iff check_8ffd735b1987_51 e c
example : tests check_8ffd735b1987_51 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第六十条（节选）　本市鼓励志愿者、志愿服务组织和其他社会组织为残疾人、老年人等有无障碍需求的社会成员使用无障碍设施、便利出行、交流信息和获取社会服务等提供志愿服务。
鼓励事项
-/
def check_8ffd735b1987_60 : Rule := ⟨.encourage, "本市", none, "志愿者、志愿服务组织和其他社会组织为残疾人、老年人等有无障碍需求的社会成员使用无障碍设施、便利出行、交流信息和获取社会服务等提供志愿服务"⟩
theorem rule_8ffd735b1987_60 (e : Evidence) (c : Claim) :
    review check_8ffd735b1987_60 e c = .matchesText ↔ applies check_8ffd735b1987_60 e c :=
  matches_iff check_8ffd735b1987_60 e c
example : tests check_8ffd735b1987_60 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市服务办好中国国际进口博览会条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979ed34d6c9f
原文节选
第十三条（节选）　本市鼓励国际友好城市在进口博览会举办期间开展商品、文化、品牌等推介活动。
鼓励事项
-/
def check_ef47906d77e0_13 : Rule := ⟨.encourage, "本市", none, "国际友好城市在进口博览会举办期间开展商品、文化、品牌等推介活动"⟩
theorem rule_ef47906d77e0_13 (e : Evidence) (c : Claim) :
    review check_ef47906d77e0_13 e c = .matchesText ↔ applies check_ef47906d77e0_13 e c :=
  matches_iff check_ef47906d77e0_13 e c
example : tests check_ef47906d77e0_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市标准化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
原文节选
第十八条（节选）　鼓励团体标准、企业标准通过国家标准信息公共服务平台、本市全流程一体化在线政务服务平台向社会公开。
鼓励事项
-/
def check_d4b3f4024383_18 : Rule := ⟨.encourage, "", none, "团体标准、企业标准通过国家标准信息公共服务平台、本市全流程一体化在线政务服务平台向社会公开"⟩
theorem rule_d4b3f4024383_18 (e : Evidence) (c : Claim) :
    review check_d4b3f4024383_18 e c = .matchesText ↔ applies check_d4b3f4024383_18 e c :=
  matches_iff check_d4b3f4024383_18 e c
example : tests check_d4b3f4024383_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第四十条（节选）　鼓励和支持利用红色档案开展党史学习教育、理想信念教育、爱国主义教育等主题教育活动。
鼓励与支持事项
-/
def check_d5645e67f5b6_40 : Rule := ⟨.both, "", none, "利用红色档案开展党史学习教育、理想信念教育、爱国主义教育等主题教育活动"⟩
theorem rule_d5645e67f5b6_40 (e : Evidence) (c : Claim) :
    review check_d5645e67f5b6_40 e c = .matchesText ↔ applies check_d5645e67f5b6_40 e c :=
  matches_iff check_d5645e67f5b6_40 e c
example : tests check_d5645e67f5b6_40 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第四十八条（节选）　鼓励和支持机关、团体、企业事业单位和其他组织开展数字档案室建设。
鼓励与支持事项
-/
def check_d5645e67f5b6_48 : Rule := ⟨.both, "", none, "机关、团体、企业事业单位和其他组织开展数字档案室建设"⟩
theorem rule_d5645e67f5b6_48 (e : Evidence) (c : Claim) :
    review check_d5645e67f5b6_48 e c = .matchesText ↔ applies check_d5645e67f5b6_48 e c :=
  matches_iff check_d5645e67f5b6_48 e c
example : tests check_d5645e67f5b6_48 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第十九条（节选）　本市支持民营经济组织通过股权合作方式参与国有企业混合所有制改革。
支持事项
-/
def check_c452535b2b0c_19 : Rule := ⟨.support, "本市", none, "民营经济组织通过股权合作方式参与国有企业混合所有制改革"⟩
theorem rule_c452535b2b0c_19 (e : Evidence) (c : Claim) :
    review check_c452535b2b0c_19 e c = .matchesText ↔ applies check_c452535b2b0c_19 e c :=
  matches_iff check_c452535b2b0c_19 e c
example : tests check_c452535b2b0c_19 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第二十条（节选）　鼓励民营经济组织在本市投资设立研发中心、全球供应链管理中心、资金结算中心、贸易总部等功能性机构。
鼓励事项
-/
def check_c452535b2b0c_20 : Rule := ⟨.encourage, "", none, "民营经济组织在本市投资设立研发中心、全球供应链管理中心、资金结算中心、贸易总部等功能性机构"⟩
theorem rule_c452535b2b0c_20 (e : Evidence) (c : Claim) :
    review check_c452535b2b0c_20 e c = .matchesText ↔ applies check_c452535b2b0c_20 e c :=
  matches_iff check_c452535b2b0c_20 e c
example : tests check_c452535b2b0c_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第三十三条（节选）　本市鼓励、支持民营经济组织参与国家和市级创新平台建设以及重大攻关任务、科技项目。
鼓励与支持事项
-/
def check_c452535b2b0c_33 : Rule := ⟨.both, "本市", none, "民营经济组织参与国家和市级创新平台建设以及重大攻关任务、科技项目"⟩
theorem rule_c452535b2b0c_33 (e : Evidence) (c : Claim) :
    review check_c452535b2b0c_33 e c = .matchesText ↔ applies check_c452535b2b0c_33 e c :=
  matches_iff check_c452535b2b0c_33 e c
example : tests check_c452535b2b0c_33 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第五十四条（节选）　鼓励有条件的民营经济组织建立完善中国特色现代企业制度。
鼓励事项
-/
def check_c452535b2b0c_54 : Rule := ⟨.encourage, "", some "有条件的", "民营经济组织建立完善中国特色现代企业制度"⟩
theorem rule_c452535b2b0c_54 (e : Evidence) (c : Claim) :
    review check_c452535b2b0c_54 e c = .matchesText ↔ applies check_c452535b2b0c_54 e c :=
  matches_iff check_c452535b2b0c_54 e c
example : tests check_c452535b2b0c_54 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9
原文节选
第十六条（节选）　鼓励相关搜救中心成员单位间共享培训场地、师资等资源。
鼓励事项
-/
def check_c2f81e80b2e6_16 : Rule := ⟨.encourage, "", none, "相关搜救中心成员单位间共享培训场地、师资等资源"⟩
theorem rule_c2f81e80b2e6_16 (e : Evidence) (c : Claim) :
    review check_c2f81e80b2e6_16 e c = .matchesText ↔ applies check_c2f81e80b2e6_16 e c :=
  matches_iff check_c2f81e80b2e6_16 e c
example : tests check_c2f81e80b2e6_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9
原文节选
第十七条（节选）　本市鼓励水上搜救志愿者队伍依照有关规定参与水上搜救行动。
鼓励事项
-/
def check_c2f81e80b2e6_17 : Rule := ⟨.encourage, "本市", none, "水上搜救志愿者队伍依照有关规定参与水上搜救行动"⟩
theorem rule_c2f81e80b2e6_17 (e : Evidence) (c : Claim) :
    review check_c2f81e80b2e6_17 e c = .matchesText ↔ applies check_c2f81e80b2e6_17 e c :=
  matches_iff check_c2f81e80b2e6_17 e c
example : tests check_c2f81e80b2e6_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9
原文节选
第二十条（节选）　鼓励保险公司创新水上搜救相关保险产品和服务。
鼓励事项
-/
def check_c2f81e80b2e6_20 : Rule := ⟨.encourage, "", none, "保险公司创新水上搜救相关保险产品和服务"⟩
theorem rule_c2f81e80b2e6_20 (e : Evidence) (c : Claim) :
    review check_c2f81e80b2e6_20 e c = .matchesText ↔ applies check_c2f81e80b2e6_20 e c :=
  matches_iff check_c2f81e80b2e6_20 e c
example : tests check_c2f81e80b2e6_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac98468492e5a
原文节选
第六条（节选）　鼓励和支持事业单位、社会组织依法提供法律援助。
鼓励与支持事项
-/
def check_3d46e120560d_6 : Rule := ⟨.both, "", none, "事业单位、社会组织依法提供法律援助"⟩
theorem rule_3d46e120560d_6 (e : Evidence) (c : Claim) :
    review check_3d46e120560d_6 e c = .matchesText ↔ applies check_3d46e120560d_6 e c :=
  matches_iff check_3d46e120560d_6 e c
example : tests check_3d46e120560d_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac98468492e5a
原文节选
第二十一条（节选）　鼓励和支持高等院校、科研机构组织从事法学教育、研究工作的人员和法学专业学生提供法律援助志愿服务。
鼓励与支持事项
-/
def check_3d46e120560d_21 : Rule := ⟨.both, "", none, "高等院校、科研机构组织从事法学教育、研究工作的人员和法学专业学生提供法律援助志愿服务"⟩
theorem rule_3d46e120560d_21 (e : Evidence) (c : Claim) :
    review check_3d46e120560d_21 e c = .matchesText ↔ applies check_3d46e120560d_21 e c :=
  matches_iff check_3d46e120560d_21 e c
example : tests check_3d46e120560d_21 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第四十四条（节选）　鼓励相应境内服务者作出与跨境电商零售进口经营者承担民事连带责任的承诺。
鼓励事项
-/
def check_f4f5dee5a30b_44 : Rule := ⟨.encourage, "", none, "相应境内服务者作出与跨境电商零售进口经营者承担民事连带责任的承诺"⟩
theorem rule_f4f5dee5a30b_44 (e : Evidence) (c : Claim) :
    review check_f4f5dee5a30b_44 e c = .matchesText ↔ applies check_f4f5dee5a30b_44 e c :=
  matches_iff check_f4f5dee5a30b_44 e c
example : tests check_f4f5dee5a30b_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第六十条（节选）　鼓励经营者依法建立先行赔付、在线纠纷解决等方便快捷的消费争议处理机制。
鼓励事项
-/
def check_f4f5dee5a30b_60 : Rule := ⟨.encourage, "", none, "经营者依法建立先行赔付、在线纠纷解决等方便快捷的消费争议处理机制"⟩
theorem rule_f4f5dee5a30b_60 (e : Evidence) (c : Claim) :
    review check_f4f5dee5a30b_60 e c = .matchesText ↔ applies check_f4f5dee5a30b_60 e c :=
  matches_iff check_f4f5dee5a30b_60 e c
example : tests check_f4f5dee5a30b_60 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第七十三条（节选）　本市鼓励、支持组织和个人对损害消费者合法权益的行为进行社会监督。
鼓励与支持事项
-/
def check_f4f5dee5a30b_73 : Rule := ⟨.both, "本市", none, "组织和个人对损害消费者合法权益的行为进行社会监督"⟩
theorem rule_f4f5dee5a30b_73 (e : Evidence) (c : Claim) :
    review check_f4f5dee5a30b_73 e c = .matchesText ↔ applies check_f4f5dee5a30b_73 e c :=
  matches_iff check_f4f5dee5a30b_73 e c
example : tests check_f4f5dee5a30b_73 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第七条（节选）　本市鼓励消防科学技术研究和创新。
鼓励事项
-/
def check_7fa2c991aff9_7 : Rule := ⟨.encourage, "本市", none, "消防科学技术研究和创新"⟩
theorem rule_7fa2c991aff9_7 (e : Evidence) (c : Claim) :
    review check_7fa2c991aff9_7 e c = .matchesText ↔ applies check_7fa2c991aff9_7 e c :=
  matches_iff check_7fa2c991aff9_7 e c
example : tests check_7fa2c991aff9_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第十三条（节选）　鼓励社会资金投资建设燃气设施。
鼓励事项
-/
def check_177d5a71248a_13 : Rule := ⟨.encourage, "", none, "社会资金投资建设燃气设施"⟩
theorem rule_177d5a71248a_13 (e : Evidence) (c : Claim) :
    review check_177d5a71248a_13 e c = .matchesText ↔ applies check_177d5a71248a_13 e c :=
  matches_iff check_177d5a71248a_13 e c
example : tests check_177d5a71248a_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文节选
第二十五条（节选）　鼓励食品经营者开设低盐、低脂、低糖食品专柜；
鼓励事项
-/
def check_998b11a0c8b4_25 : Rule := ⟨.encourage, "", none, "食品经营者开设低盐、低脂、低糖食品专柜"⟩
theorem rule_998b11a0c8b4_25 (e : Evidence) (c : Claim) :
    review check_998b11a0c8b4_25 e c = .matchesText ↔ applies check_998b11a0c8b4_25 e c :=
  matches_iff check_998b11a0c8b4_25 e c
example : tests check_998b11a0c8b4_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文节选
第二十六条（节选）　鼓励含糖饮料、酒精饮料的销售者在有关商品的销售区域规范设置健康提示标识。
鼓励事项
-/
def check_998b11a0c8b4_26 : Rule := ⟨.encourage, "", none, "含糖饮料、酒精饮料的销售者在有关商品的销售区域规范设置健康提示标识"⟩
theorem rule_998b11a0c8b4_26 (e : Evidence) (c : Claim) :
    review check_998b11a0c8b4_26 e c = .matchesText ↔ applies check_998b11a0c8b4_26 e c :=
  matches_iff check_998b11a0c8b4_26 e c
example : tests check_998b11a0c8b4_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文节选
第三十五条（节选）　鼓励医疗卫生机构、企业事业单位、社会组织提供积分兑奖服务。
鼓励事项
-/
def check_998b11a0c8b4_35 : Rule := ⟨.encourage, "", none, "医疗卫生机构、企业事业单位、社会组织提供积分兑奖服务"⟩
theorem rule_998b11a0c8b4_35 (e : Evidence) (c : Claim) :
    review check_998b11a0c8b4_35 e c = .matchesText ↔ applies check_998b11a0c8b4_35 e c :=
  matches_iff check_998b11a0c8b4_35 e c
example : tests check_998b11a0c8b4_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第四十条（节选）　本市鼓励开展重点污染物排放总量指标交易。
鼓励事项
-/
def check_5065a928fc91_40 : Rule := ⟨.encourage, "本市", none, "开展重点污染物排放总量指标交易"⟩
theorem rule_5065a928fc91_40 (e : Evidence) (c : Claim) :
    review check_5065a928fc91_40 e c = .matchesText ↔ applies check_5065a928fc91_40 e c :=
  matches_iff check_5065a928fc91_40 e c
example : tests check_5065a928fc91_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第七十三条（节选）　本市鼓励和支持符合法律规定的环保社会组织依法提起环境公益诉讼。
鼓励与支持事项
-/
def check_5065a928fc91_73 : Rule := ⟨.both, "本市", none, "符合法律规定的环保社会组织依法提起环境公益诉讼"⟩
theorem rule_5065a928fc91_73 (e : Evidence) (c : Claim) :
    review check_5065a928fc91_73 e c = .matchesText ↔ applies check_5065a928fc91_73 e c :=
  matches_iff check_5065a928fc91_73 e c
example : tests check_5065a928fc91_73 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第十条（节选）　本市支持生活垃圾源头减量、分类投放、就地处置、资源化利用等方面的新技术、新工艺、新材料、新装备的研发和应用。
支持事项
-/
def check_247de5fb2342_10 : Rule := ⟨.support, "本市", none, "生活垃圾源头减量、分类投放、就地处置、资源化利用等方面的新技术、新工艺、新材料、新装备的研发和应用"⟩
theorem rule_247de5fb2342_10 (e : Evidence) (c : Claim) :
    review check_247de5fb2342_10 e c = .matchesText ↔ applies check_247de5fb2342_10 e c :=
  matches_iff check_247de5fb2342_10 e c
example : tests check_247de5fb2342_10 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第十五条（节选）　鼓励社会资本参与本市可回收物收集、运输设施建设。
鼓励事项
-/
def check_247de5fb2342_15 : Rule := ⟨.encourage, "", none, "社会资本参与本市可回收物收集、运输设施建设"⟩
theorem rule_247de5fb2342_15 (e : Evidence) (c : Claim) :
    review check_247de5fb2342_15 e c = .matchesText ↔ applies check_247de5fb2342_15 e c :=
  matches_iff check_247de5fb2342_15 e c
example : tests check_247de5fb2342_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第四十二条（节选）　鼓励志愿服务组织和志愿者开展生活垃圾分类投放的宣传、示范等活动。
鼓励事项
-/
def check_247de5fb2342_42 : Rule := ⟨.encourage, "", none, "志愿服务组织和志愿者开展生活垃圾分类投放的宣传、示范等活动"⟩
theorem rule_247de5fb2342_42 (e : Evidence) (c : Claim) :
    review check_247de5fb2342_42 e c = .matchesText ↔ applies check_247de5fb2342_42 e c :=
  matches_iff check_247de5fb2342_42 e c
example : tests check_247de5fb2342_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第八条（节选）　鼓励和支持社会组织依法开展知识产权保护国际交流合作。
鼓励与支持事项
-/
def check_e20ebd3c05f8_8 : Rule := ⟨.both, "", none, "社会组织依法开展知识产权保护国际交流合作"⟩
theorem rule_e20ebd3c05f8_8 (e : Evidence) (c : Claim) :
    review check_e20ebd3c05f8_8 e c = .matchesText ↔ applies check_e20ebd3c05f8_8 e c :=
  matches_iff check_e20ebd3c05f8_8 e c
example : tests check_e20ebd3c05f8_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第三十六条（节选）　鼓励和支持高等院校、科研机构、企业通过市场化机制引进国内外高层次知识产权保护人才。
鼓励与支持事项
-/
def check_e20ebd3c05f8_36 : Rule := ⟨.both, "", none, "高等院校、科研机构、企业通过市场化机制引进国内外高层次知识产权保护人才"⟩
theorem rule_e20ebd3c05f8_36 (e : Evidence) (c : Claim) :
    review check_e20ebd3c05f8_36 e c = .matchesText ↔ applies check_e20ebd3c05f8_36 e c :=
  matches_iff check_e20ebd3c05f8_36 e c
example : tests check_e20ebd3c05f8_36 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第四十一条（节选）　支持本市仲裁机构开展知识产权纠纷仲裁。
支持事项
-/
def check_e20ebd3c05f8_41 : Rule := ⟨.support, "", none, "本市仲裁机构开展知识产权纠纷仲裁"⟩
theorem rule_e20ebd3c05f8_41 (e : Evidence) (c : Claim) :
    review check_e20ebd3c05f8_41 e c = .matchesText ↔ applies check_e20ebd3c05f8_41 e c :=
  matches_iff check_e20ebd3c05f8_41 e c
example : tests check_e20ebd3c05f8_41 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第四十二条（节选）　鼓励行业协会、知识产权服务机构、国际贸易促进机构等依法成立行业性、专业性调解组织。
鼓励事项
-/
def check_e20ebd3c05f8_42 : Rule := ⟨.encourage, "", none, "行业协会、知识产权服务机构、国际贸易促进机构等依法成立行业性、专业性调解组织"⟩
theorem rule_e20ebd3c05f8_42 (e : Evidence) (c : Claim) :
    review check_e20ebd3c05f8_42 e c = .matchesText ↔ applies check_e20ebd3c05f8_42 e c :=
  matches_iff check_e20ebd3c05f8_42 e c
example : tests check_e20ebd3c05f8_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第二十六条（节选）　鼓励市场主体在进行生产经营、交易谈判等经济活动中参考使用信用信息、信用评分和信用评价结果。
鼓励事项
-/
def check_a75a1106ebe2_26 : Rule := ⟨.encourage, "", none, "市场主体在进行生产经营、交易谈判等经济活动中参考使用信用信息、信用评分和信用评价结果"⟩
theorem rule_a75a1106ebe2_26 (e : Evidence) (c : Claim) :
    review check_a75a1106ebe2_26 e c = .matchesText ↔ applies check_a75a1106ebe2_26 e c :=
  matches_iff check_a75a1106ebe2_26 e c
example : tests check_a75a1106ebe2_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第四十四条（节选）　支持信用服务机构引进国内外高层次信用服务人才。
支持事项
-/
def check_a75a1106ebe2_44 : Rule := ⟨.support, "", none, "信用服务机构引进国内外高层次信用服务人才"⟩
theorem rule_a75a1106ebe2_44 (e : Evidence) (c : Claim) :
    review check_a75a1106ebe2_44 e c = .matchesText ↔ applies check_a75a1106ebe2_44 e c :=
  matches_iff check_a75a1106ebe2_44 e c
example : tests check_a75a1106ebe2_44 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第七条（节选）　鼓励、支持公民、法人和其他组织参与社会救助。
鼓励与支持事项
-/
def check_f63336d1b683_7 : Rule := ⟨.both, "", none, "公民、法人和其他组织参与社会救助"⟩
theorem rule_f63336d1b683_7 (e : Evidence) (c : Claim) :
    review check_f63336d1b683_7 e c = .matchesText ↔ applies check_f63336d1b683_7 e c :=
  matches_iff check_f63336d1b683_7 e c
example : tests check_f63336d1b683_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市社区公共文化服务规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f789cc3811
原文节选
第十四条（节选）　支持社区居民在公园、绿地、广场等公共场所开展健康有益的公共文化活动。
支持事项
-/
def check_4634fbdddd88_14 : Rule := ⟨.support, "", none, "社区居民在公园、绿地、广场等公共场所开展健康有益的公共文化活动"⟩
theorem rule_4634fbdddd88_14 (e : Evidence) (c : Claim) :
    review check_4634fbdddd88_14 e c = .matchesText ↔ applies check_4634fbdddd88_14 e c :=
  matches_iff check_4634fbdddd88_14 e c
example : tests check_4634fbdddd88_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市社区公共文化服务规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f789cc3811
原文节选
第二十六条（节选）　鼓励企业事业单位、社会团体、其他组织和个人通过设立专项基金、资助项目、赞助活动、提供设施等多种形式参与社区公共文化服务。
鼓励事项
-/
def check_4634fbdddd88_26 : Rule := ⟨.encourage, "", none, "企业事业单位、社会团体、其他组织和个人通过设立专项基金、资助项目、赞助活动、提供设施等多种形式参与社区公共文化服务"⟩
theorem rule_4634fbdddd88_26 (e : Evidence) (c : Claim) :
    review check_4634fbdddd88_26 e c = .matchesText ↔ applies check_4634fbdddd88_26 e c :=
  matches_iff check_4634fbdddd88_26 e c
example : tests check_4634fbdddd88_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第四十四条（节选）　鼓励开展禁毒科研及成果转化运用。
鼓励事项
-/
def check_65323869b786_44 : Rule := ⟨.encourage, "", none, "开展禁毒科研及成果转化运用"⟩
theorem rule_65323869b786_44 (e : Evidence) (c : Claim) :
    review check_65323869b786_44 e c = .matchesText ↔ applies check_65323869b786_44 e c :=
  matches_iff check_65323869b786_44 e c
example : tests check_65323869b786_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第二十七条（节选）　支持种子企业在国外设立研发机构并申请植物新品种权。
支持事项
-/
def check_9e25e61ea8fc_27 : Rule := ⟨.support, "", none, "种子企业在国外设立研发机构并申请植物新品种权"⟩
theorem rule_9e25e61ea8fc_27 (e : Evidence) (c : Claim) :
    review check_9e25e61ea8fc_27 e c = .matchesText ↔ applies check_9e25e61ea8fc_27 e c :=
  matches_iff check_9e25e61ea8fc_27 e c
example : tests check_9e25e61ea8fc_27 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第六条（节选）　鼓励社会力量兴办科普事业。
鼓励事项
-/
def check_0001d21d3106_6 : Rule := ⟨.encourage, "", none, "社会力量兴办科普事业"⟩
theorem rule_0001d21d3106_6 (e : Evidence) (c : Claim) :
    review check_0001d21d3106_6 e c = .matchesText ↔ applies check_0001d21d3106_6 e c :=
  matches_iff check_0001d21d3106_6 e c
example : tests check_0001d21d3106_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第十一条（节选）　鼓励建立专业性科普网络平台。
鼓励事项
-/
def check_0001d21d3106_11 : Rule := ⟨.encourage, "", none, "建立专业性科普网络平台"⟩
theorem rule_0001d21d3106_11 (e : Evidence) (c : Claim) :
    review check_0001d21d3106_11 e c = .matchesText ↔ applies check_0001d21d3106_11 e c :=
  matches_iff check_0001d21d3106_11 e c
example : tests check_0001d21d3106_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第二十四条（节选）　支持有条件的工业遗产和闲置淘汰生产设施改建为科技博物馆、工业博物馆、安全体验场馆和科普创意园等科普场馆。
支持事项
-/
def check_0001d21d3106_24 : Rule := ⟨.support, "", some "有条件的", "工业遗产和闲置淘汰生产设施改建为科技博物馆、工业博物馆、安全体验场馆和科普创意园等科普场馆"⟩
theorem rule_0001d21d3106_24 (e : Evidence) (c : Claim) :
    review check_0001d21d3106_24 e c = .matchesText ↔ applies check_0001d21d3106_24 e c :=
  matches_iff check_0001d21d3106_24 e c
example : tests check_0001d21d3106_24 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第二十七条（节选）　鼓励文化创意产业园区和文化创意工作者加强具有科普特色的产品创意设计。
鼓励事项
-/
def check_0001d21d3106_27 : Rule := ⟨.encourage, "", none, "文化创意产业园区和文化创意工作者加强具有科普特色的产品创意设计"⟩
theorem rule_0001d21d3106_27 (e : Evidence) (c : Claim) :
    review check_0001d21d3106_27 e c = .matchesText ↔ applies check_0001d21d3106_27 e c :=
  matches_iff check_0001d21d3106_27 e c
example : tests check_0001d21d3106_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第三十二条（节选）　本市支持单位和个人开展图书、音视频、影视作品、舞台剧等多种形式的科普内容创作。
支持事项
-/
def check_0001d21d3106_32 : Rule := ⟨.support, "本市", none, "单位和个人开展图书、音视频、影视作品、舞台剧等多种形式的科普内容创作"⟩
theorem rule_0001d21d3106_32 (e : Evidence) (c : Claim) :
    review check_0001d21d3106_32 e c = .matchesText ↔ applies check_0001d21d3106_32 e c :=
  matches_iff check_0001d21d3106_32 e c
example : tests check_0001d21d3106_32 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第三十七条（节选）　鼓励高等学校、科研院所、职业学校、中小学校、医疗卫生机构等单位将科普工作业绩纳入员工日常业务考核和评奖评优指标。
鼓励事项
-/
def check_0001d21d3106_37 : Rule := ⟨.encourage, "", none, "高等学校、科研院所、职业学校、中小学校、医疗卫生机构等单位将科普工作业绩纳入员工日常业务考核和评奖评优指标"⟩
theorem rule_0001d21d3106_37 (e : Evidence) (c : Claim) :
    review check_0001d21d3106_37 e c = .matchesText ↔ applies check_0001d21d3106_37 e c :=
  matches_iff check_0001d21d3106_37 e c
example : tests check_0001d21d3106_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第五条（节选）　鼓励和支持企业事业单位、社会组织和个人开展公益性科普活动。
鼓励与支持事项
-/
def check_c4b09f2502ad_5 : Rule := ⟨.both, "", none, "企业事业单位、社会组织和个人开展公益性科普活动"⟩
theorem rule_c4b09f2502ad_5 (e : Evidence) (c : Claim) :
    review check_c4b09f2502ad_5 e c = .matchesText ↔ applies check_c4b09f2502ad_5 e c :=
  matches_iff check_c4b09f2502ad_5 e c
example : tests check_c4b09f2502ad_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第十一条（节选）　鼓励各类创新主体开展共性技术研究。
鼓励事项
-/
def check_c4b09f2502ad_11 : Rule := ⟨.encourage, "", none, "各类创新主体开展共性技术研究"⟩
theorem rule_c4b09f2502ad_11 (e : Evidence) (c : Claim) :
    review check_c4b09f2502ad_11 e c = .matchesText ↔ applies check_c4b09f2502ad_11 e c :=
  matches_iff check_c4b09f2502ad_11 e c
example : tests check_c4b09f2502ad_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第十九条（节选）　支持符合条件的科技企业在境内外多层次资本市场开展挂牌上市、发行债券、并购重组、再融资等活动。
支持事项
-/
def check_c4b09f2502ad_19 : Rule := ⟨.support, "", some "符合条件的", "科技企业在境内外多层次资本市场开展挂牌上市、发行债券、并购重组、再融资等活动"⟩
theorem rule_c4b09f2502ad_19 (e : Evidence) (c : Claim) :
    review check_c4b09f2502ad_19 e c = .matchesText ↔ applies check_c4b09f2502ad_19 e c :=
  matches_iff check_c4b09f2502ad_19 e c
example : tests check_c4b09f2502ad_19 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第二十八条（节选）　鼓励科学技术研究开发机构、高等学校、企业等通过人员兼职、岗位流动等多种方式实行人才交流。
鼓励事项
-/
def check_c4b09f2502ad_28 : Rule := ⟨.encourage, "", none, "科学技术研究开发机构、高等学校、企业等通过人员兼职、岗位流动等多种方式实行人才交流"⟩
theorem rule_c4b09f2502ad_28 (e : Evidence) (c : Claim) :
    review check_c4b09f2502ad_28 e c = .matchesText ↔ applies check_c4b09f2502ad_28 e c :=
  matches_iff check_c4b09f2502ad_28 e c
example : tests check_c4b09f2502ad_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第三十条（节选）　本市支持浦东新区、中国（上海）自由贸易试验区及临港新片区在科技创新领域开展先行先试。
支持事项
-/
def check_c4b09f2502ad_30 : Rule := ⟨.support, "本市", none, "浦东新区、中国（上海）自由贸易试验区及临港新片区在科技创新领域开展先行先试"⟩
theorem rule_c4b09f2502ad_30 (e : Evidence) (c : Claim) :
    review check_c4b09f2502ad_30 e c = .matchesText ↔ applies check_c4b09f2502ad_30 e c :=
  matches_iff check_c4b09f2502ad_30 e c
example : tests check_c4b09f2502ad_30 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第三十五条（节选）　鼓励国际科技组织和全球知名的科学技术研究开发机构、科技服务机构等在上海落户或者设立分支机构。
鼓励事项
-/
def check_c4b09f2502ad_35 : Rule := ⟨.encourage, "", none, "国际科技组织和全球知名的科学技术研究开发机构、科技服务机构等在上海落户或者设立分支机构"⟩
theorem rule_c4b09f2502ad_35 (e : Evidence) (c : Claim) :
    review check_c4b09f2502ad_35 e c = .matchesText ↔ applies check_c4b09f2502ad_35 e c :=
  matches_iff check_c4b09f2502ad_35 e c
example : tests check_c4b09f2502ad_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第二十六条（节选）　鼓励有条件的经营主体为农户提供粮食代储服务。
鼓励事项
-/
def check_184b7bdb6999_26 : Rule := ⟨.encourage, "", some "有条件的", "经营主体为农户提供粮食代储服务"⟩
theorem rule_184b7bdb6999_26 (e : Evidence) (c : Claim) :
    review check_184b7bdb6999_26 e c = .matchesText ↔ applies check_184b7bdb6999_26 e c :=
  matches_iff check_184b7bdb6999_26 e c
example : tests check_184b7bdb6999_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第十九条（节选）　鼓励在红色旧址、遗址、纪念设施或者场所开展加入中国共产党、中国共产主义青年团、中国少年先锋队宣誓等活动。
鼓励事项
-/
def check_37432314a98e_19 : Rule := ⟨.encourage, "", none, "在红色旧址、遗址、纪念设施或者场所开展加入中国共产党、中国共产主义青年团、中国少年先锋队宣誓等活动"⟩
theorem rule_37432314a98e_19 (e : Evidence) (c : Claim) :
    review check_37432314a98e_19 e c = .matchesText ↔ applies check_37432314a98e_19 e c :=
  matches_iff check_37432314a98e_19 e c
example : tests check_37432314a98e_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第二十三条（节选）　鼓励文艺表演团体、文艺工作者、演出场所经营单位等开展红色主题文艺作品创作、展演展映等活动。
鼓励事项
-/
def check_37432314a98e_23 : Rule := ⟨.encourage, "", none, "文艺表演团体、文艺工作者、演出场所经营单位等开展红色主题文艺作品创作、展演展映等活动"⟩
theorem rule_37432314a98e_23 (e : Evidence) (c : Claim) :
    review check_37432314a98e_23 e c = .matchesText ↔ applies check_37432314a98e_23 e c :=
  matches_iff check_37432314a98e_23 e c
example : tests check_37432314a98e_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第三十一条（节选）　鼓励红色旧址、遗址、纪念设施或者场所管理单位建立红色资源传承弘扬志愿服务队伍。
鼓励事项
-/
def check_37432314a98e_31 : Rule := ⟨.encourage, "", none, "红色旧址、遗址、纪念设施或者场所管理单位建立红色资源传承弘扬志愿服务队伍"⟩
theorem rule_37432314a98e_31 (e : Evidence) (c : Claim) :
    review check_37432314a98e_31 e c = .matchesText ↔ applies check_37432314a98e_31 e c :=
  matches_iff check_37432314a98e_31 e c
example : tests check_37432314a98e_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee6144950310
原文节选
第六条（节选）　鼓励各类学习型组织开展本组织成员的终身学习活动。
鼓励事项
-/
def check_8d9c19d30985_6 : Rule := ⟨.encourage, "", none, "各类学习型组织开展本组织成员的终身学习活动"⟩
theorem rule_8d9c19d30985_6 (e : Evidence) (c : Claim) :
    review check_8d9c19d30985_6 e c = .matchesText ↔ applies check_8d9c19d30985_6 e c :=
  matches_iff check_8d9c19d30985_6 e c
example : tests check_8d9c19d30985_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee6144950310
原文节选
第九条（节选）　本市鼓励自然人、法人或者其他组织捐助终身教育事业或者举办终身教育机构。
鼓励事项
-/
def check_8d9c19d30985_9 : Rule := ⟨.encourage, "本市", none, "自然人、法人或者其他组织捐助终身教育事业或者举办终身教育机构"⟩
theorem rule_8d9c19d30985_9 (e : Evidence) (c : Claim) :
    review check_8d9c19d30985_9 e c = .matchesText ↔ applies check_8d9c19d30985_9 e c :=
  matches_iff check_8d9c19d30985_9 e c
example : tests check_8d9c19d30985_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee6144950310
原文节选
第十条（节选）　本市鼓励各类学校、培训机构、考试机构将学习成果存入学分银行。
鼓励事项
-/
def check_8d9c19d30985_10 : Rule := ⟨.encourage, "本市", none, "各类学校、培训机构、考试机构将学习成果存入学分银行"⟩
theorem rule_8d9c19d30985_10 (e : Evidence) (c : Claim) :
    review check_8d9c19d30985_10 e c = .matchesText ↔ applies check_8d9c19d30985_10 e c :=
  matches_iff check_8d9c19d30985_10 e c
example : tests check_8d9c19d30985_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee6144950310
原文节选
第二十条（节选）　鼓励专家、学者以及其他具有专业知识和特殊技能的人员兼职从事终身教育工作。
鼓励事项
-/
def check_8d9c19d30985_20 : Rule := ⟨.encourage, "", none, "专家、学者以及其他具有专业知识和特殊技能的人员兼职从事终身教育工作"⟩
theorem rule_8d9c19d30985_20 (e : Evidence) (c : Claim) :
    review check_8d9c19d30985_20 e c = .matchesText ↔ applies check_8d9c19d30985_20 e c :=
  matches_iff check_8d9c19d30985_20 e c
example : tests check_8d9c19d30985_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第十三条（节选）　鼓励新建居住建筑按照绿色民用建筑二星级以上标准建设。
鼓励事项
-/
def check_83b95ecc25f1_13 : Rule := ⟨.encourage, "", none, "新建居住建筑按照绿色民用建筑二星级以上标准建设"⟩
theorem rule_83b95ecc25f1_13 (e : Evidence) (c : Claim) :
    review check_83b95ecc25f1_13 e c = .matchesText ↔ applies check_83b95ecc25f1_13 e c :=
  matches_iff check_83b95ecc25f1_13 e c
example : tests check_83b95ecc25f1_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第二十七条（节选）　本市鼓励既有民用建筑按照绿色建筑标准实施绿色改造。
鼓励事项
-/
def check_83b95ecc25f1_27 : Rule := ⟨.encourage, "本市", none, "既有民用建筑按照绿色建筑标准实施绿色改造"⟩
theorem rule_83b95ecc25f1_27 (e : Evidence) (c : Claim) :
    review check_83b95ecc25f1_27 e c = .matchesText ↔ applies check_83b95ecc25f1_27 e c :=
  matches_iff check_83b95ecc25f1_27 e c
example : tests check_83b95ecc25f1_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第三十条（节选）　鼓励既有工业建筑按照绿色建筑标准实施绿色改造。
鼓励事项
-/
def check_83b95ecc25f1_30 : Rule := ⟨.encourage, "", none, "既有工业建筑按照绿色建筑标准实施绿色改造"⟩
theorem rule_83b95ecc25f1_30 (e : Evidence) (c : Claim) :
    review check_83b95ecc25f1_30 e c = .matchesText ↔ applies check_83b95ecc25f1_30 e c :=
  matches_iff check_83b95ecc25f1_30 e c
example : tests check_83b95ecc25f1_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第三十六条（节选）　本市支持绿色建筑领域科技创新。
支持事项
-/
def check_83b95ecc25f1_36 : Rule := ⟨.support, "本市", none, "绿色建筑领域科技创新"⟩
theorem rule_83b95ecc25f1_36 (e : Evidence) (c : Claim) :
    review check_83b95ecc25f1_36 e c = .matchesText ↔ applies check_83b95ecc25f1_36 e c :=
  matches_iff check_83b95ecc25f1_36 e c
example : tests check_83b95ecc25f1_36 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第六十五条（节选）　鼓励职业学校、行业组织、企业参与制定职业教育国际标准。
鼓励事项
-/
def check_e2b9ecad8a81_65 : Rule := ⟨.encourage, "", none, "职业学校、行业组织、企业参与制定职业教育国际标准"⟩
theorem rule_e2b9ecad8a81_65 (e : Evidence) (c : Claim) :
    review check_e2b9ecad8a81_65 e c = .matchesText ↔ applies check_e2b9ecad8a81_65 e c :=
  matches_iff check_e2b9ecad8a81_65 e c
example : tests check_e2b9ecad8a81_65 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文节选
第十八条（节选）　鼓励相关社会团体、企业依法制定严于国家标准、行业标准、地方标准相关技术要求的节水团体标准、企业标准。
鼓励事项
-/
def check_00e95d6e8d64_18 : Rule := ⟨.encourage, "", none, "相关社会团体、企业依法制定严于国家标准、行业标准、地方标准相关技术要求的节水团体标准、企业标准"⟩
theorem rule_00e95d6e8d64_18 (e : Evidence) (c : Claim) :
    review check_00e95d6e8d64_18 e c = .matchesText ↔ applies check_00e95d6e8d64_18 e c :=
  matches_iff check_00e95d6e8d64_18 e c
example : tests check_00e95d6e8d64_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文节选
第二十七条（节选）　鼓励既有建筑因地制宜建设雨水集蓄利用设施。
鼓励事项
-/
def check_00e95d6e8d64_27 : Rule := ⟨.encourage, "", none, "既有建筑因地制宜建设雨水集蓄利用设施"⟩
theorem rule_00e95d6e8d64_27 (e : Evidence) (c : Claim) :
    review check_00e95d6e8d64_27 e c = .matchesText ↔ applies check_00e95d6e8d64_27 e c :=
  matches_iff check_00e95d6e8d64_27 e c
example : tests check_00e95d6e8d64_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文节选
第三十一条（节选）　鼓励公共机构、重点监控用水单位、高耗水行业企业、大型商业综合体等用水单位建设节水信息管理系统。
鼓励事项
-/
def check_00e95d6e8d64_31 : Rule := ⟨.encourage, "", none, "公共机构、重点监控用水单位、高耗水行业企业、大型商业综合体等用水单位建设节水信息管理系统"⟩
theorem rule_00e95d6e8d64_31 (e : Evidence) (c : Claim) :
    review check_00e95d6e8d64_31 e c = .matchesText ↔ applies check_00e95d6e8d64_31 e c :=
  matches_iff check_00e95d6e8d64_31 e c
example : tests check_00e95d6e8d64_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第五条（节选）　本市鼓励、支持开发和利用新能源、可再生能源。
鼓励与支持事项
-/
def check_0ed908e1adff_5 : Rule := ⟨.both, "本市", none, "开发和利用新能源、可再生能源"⟩
theorem rule_0ed908e1adff_5 (e : Evidence) (c : Claim) :
    review check_0ed908e1adff_5 e c = .matchesText ↔ applies check_0ed908e1adff_5 e c :=
  matches_iff check_0ed908e1adff_5 e c
example : tests check_0ed908e1adff_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第二十六条（节选）　本市鼓励用能产品的生产者、销售者向经国务院认证认可监督管理部门认可的从事节能产品认证的机构申请节能产品认证。
鼓励事项
-/
def check_0ed908e1adff_26 : Rule := ⟨.encourage, "本市", none, "用能产品的生产者、销售者向经国务院认证认可监督管理部门认可的从事节能产品认证的机构申请节能产品认证"⟩
theorem rule_0ed908e1adff_26 (e : Evidence) (c : Claim) :
    review check_0ed908e1adff_26 e c = .matchesText ↔ applies check_0ed908e1adff_26 e c :=
  matches_iff check_0ed908e1adff_26 e c
example : tests check_0ed908e1adff_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第二十八条（节选）　本市支持节能服务业的发展。
支持事项
-/
def check_0ed908e1adff_28 : Rule := ⟨.support, "本市", none, "节能服务业的发展"⟩
theorem rule_0ed908e1adff_28 (e : Evidence) (c : Claim) :
    review check_0ed908e1adff_28 e c = .matchesText ↔ applies check_0ed908e1adff_28 e c :=
  matches_iff check_0ed908e1adff_28 e c
example : tests check_0ed908e1adff_28 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第四十三条（节选）　本市鼓励开发、生产、使用低耗能、低污染的节能环保型汽车和清洁能源汽车；
鼓励事项
-/
def check_0ed908e1adff_43 : Rule := ⟨.encourage, "本市", none, "开发、生产、使用低耗能、低污染的节能环保型汽车和清洁能源汽车"⟩
theorem rule_0ed908e1adff_43 (e : Evidence) (c : Claim) :
    review check_0ed908e1adff_43 e c = .matchesText ↔ applies check_0ed908e1adff_43 e c :=
  matches_iff check_0ed908e1adff_43 e c
example : tests check_0ed908e1adff_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第九条（节选）　本市支持相关原籍地政府驻沪办事机构开展对异地商会的指导和服务。
支持事项
-/
def check_3795c534d58a_9 : Rule := ⟨.support, "本市", none, "相关原籍地政府驻沪办事机构开展对异地商会的指导和服务"⟩
theorem rule_3795c534d58a_9 (e : Evidence) (c : Claim) :
    review check_3795c534d58a_9 e c = .matchesText ↔ applies check_3795c534d58a_9 e c :=
  matches_iff check_3795c534d58a_9 e c
example : tests check_3795c534d58a_9 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第三十二条（节选）　本市支持具有产业、产品、市场等优势的行业协会、行业性商会组建全国性行业协会商会。
支持事项
-/
def check_3795c534d58a_32 : Rule := ⟨.support, "本市", none, "具有产业、产品、市场等优势的行业协会、行业性商会组建全国性行业协会商会"⟩
theorem rule_3795c534d58a_32 (e : Evidence) (c : Claim) :
    review check_3795c534d58a_32 e c = .matchesText ↔ applies check_3795c534d58a_32 e c :=
  matches_iff check_3795c534d58a_32 e c
example : tests check_3795c534d58a_32 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第三十六条（节选）　鼓励外国商会落户本市。
鼓励事项
-/
def check_3795c534d58a_36 : Rule := ⟨.encourage, "", none, "外国商会落户本市"⟩
theorem rule_3795c534d58a_36 (e : Evidence) (c : Claim) :
    review check_3795c534d58a_36 e c = .matchesText ↔ applies check_3795c534d58a_36 e c :=
  matches_iff check_3795c534d58a_36 e c
example : tests check_3795c534d58a_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文节选
第十四条（节选）　本市鼓励采用国际标准和国内外先进技术标准进行计量器具新产品开发。
鼓励事项
-/
def check_65e3201e740e_14 : Rule := ⟨.encourage, "本市", none, "采用国际标准和国内外先进技术标准进行计量器具新产品开发"⟩
theorem rule_65e3201e740e_14 (e : Evidence) (c : Claim) :
    review check_65e3201e740e_14 e c = .matchesText ↔ applies check_65e3201e740e_14 e c :=
  matches_iff check_65e3201e740e_14 e c
example : tests check_65e3201e740e_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第十一条（节选）　本市鼓励对新建轨道交通设施用地按照市场化原则实施综合开发。
鼓励事项
-/
def check_a0188ff8101d_11 : Rule := ⟨.encourage, "本市", none, "对新建轨道交通设施用地按照市场化原则实施综合开发"⟩
theorem rule_a0188ff8101d_11 (e : Evidence) (c : Claim) :
    review check_a0188ff8101d_11 e c = .matchesText ↔ applies check_a0188ff8101d_11 e c :=
  matches_iff check_a0188ff8101d_11 e c
example : tests check_a0188ff8101d_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第五十七条（节选）　鼓励电动自行车、残疾人机动（电动）轮椅车所有人投保第三者责任保险。
鼓励事项
-/
def check_6554fedcb342_57 : Rule := ⟨.encourage, "", none, "电动自行车、残疾人机动（电动）轮椅车所有人投保第三者责任保险"⟩
theorem rule_6554fedcb342_57 (e : Evidence) (c : Claim) :
    review check_6554fedcb342_57 e c = .matchesText ↔ applies check_6554fedcb342_57 e c :=
  matches_iff check_6554fedcb342_57 e c
example : tests check_6554fedcb342_57 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文节选
第二十三条（节选）　鼓励投保非机动车第三者责任保险、人身伤害保险和财产损失保险。
鼓励事项
-/
def check_6ce655c35f24_23 : Rule := ⟨.encourage, "", none, "投保非机动车第三者责任保险、人身伤害保险和财产损失保险"⟩
theorem rule_6ce655c35f24_23 (e : Evidence) (c : Claim) :
    review check_6ce655c35f24_23 e c = .matchesText ↔ applies check_6ce655c35f24_23 e c :=
  matches_iff check_6ce655c35f24_23 e c
example : tests check_6ce655c35f24_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文节选
第三十七条（节选）　鼓励电动自行车生产者、销售者采取以旧换新等方式回收废旧电动自行车。
鼓励事项
-/
def check_6ce655c35f24_37 : Rule := ⟨.encourage, "", none, "电动自行车生产者、销售者采取以旧换新等方式回收废旧电动自行车"⟩
theorem rule_6ce655c35f24_37 (e : Evidence) (c : Claim) :
    review check_6ce655c35f24_37 e c = .matchesText ↔ applies check_6ce655c35f24_37 e c :=
  matches_iff check_6ce655c35f24_37 e c
example : tests check_6ce655c35f24_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第三十四条（节选）　鼓励和支持公民、法人和其他组织整理、翻译、出版非物质文化遗产原始文献、典籍、资料等。
鼓励与支持事项
-/
def check_866ab8169fa6_34 : Rule := ⟨.both, "", none, "公民、法人和其他组织整理、翻译、出版非物质文化遗产原始文献、典籍、资料等"⟩
theorem rule_866ab8169fa6_34 (e : Evidence) (c : Claim) :
    review check_866ab8169fa6_34 e c = .matchesText ↔ applies check_866ab8169fa6_34 e c :=
  matches_iff check_866ab8169fa6_34 e c
example : tests check_866ab8169fa6_34 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市音像制品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
原文节选
第三条（节选）　鼓励传播有益于经济发展和社会进步的思想、道德、科学技术和文化知识的音像制品经营活动。
鼓励事项
-/
def check_1b77d9107148_3 : Rule := ⟨.encourage, "", none, "传播有益于经济发展和社会进步的思想、道德、科学技术和文化知识的音像制品经营活动"⟩
theorem rule_1b77d9107148_3 (e : Evidence) (c : Claim) :
    review check_1b77d9107148_3 e c = .matchesText ↔ applies check_1b77d9107148_3 e c :=
  matches_iff check_1b77d9107148_3 e c
example : tests check_1b77d9107148_3 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第十八条（节选）　鼓励和支持企业事业单位、社会组织、个人等参与预防未成年人犯罪工作。
鼓励与支持事项
-/
def check_861079669184_18 : Rule := ⟨.both, "", none, "企业事业单位、社会组织、个人等参与预防未成年人犯罪工作"⟩
theorem rule_861079669184_18 (e : Evidence) (c : Claim) :
    review check_861079669184_18 e c = .matchesText ↔ applies check_861079669184_18 e c :=
  matches_iff check_861079669184_18 e c
example : tests check_861079669184_18 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第二十二条（节选）　鼓励有条件的中小学校聘任校外法治辅导员。
鼓励事项
-/
def check_861079669184_22 : Rule := ⟨.encourage, "", some "有条件的", "中小学校聘任校外法治辅导员"⟩
theorem rule_861079669184_22 (e : Evidence) (c : Claim) :
    review check_861079669184_22 e c = .matchesText ↔ applies check_861079669184_22 e c :=
  matches_iff check_861079669184_22 e c
example : tests check_861079669184_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第二十二条（节选）　鼓励外埠优质安全的食品和食用农产品进沪销售。
鼓励事项
-/
def check_aabc3adf7d85_22 : Rule := ⟨.encourage, "", none, "外埠优质安全的食品和食用农产品进沪销售"⟩
theorem rule_aabc3adf7d85_22 (e : Evidence) (c : Claim) :
    review check_aabc3adf7d85_22 e c = .matchesText ↔ applies check_aabc3adf7d85_22 e c :=
  matches_iff check_aabc3adf7d85_22 e c
example : tests check_aabc3adf7d85_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第七十条（节选）　鼓励食品生产经营者参加食品安全责任保险。
鼓励事项
-/
def check_aabc3adf7d85_70 : Rule := ⟨.encourage, "", none, "食品生产经营者参加食品安全责任保险"⟩
theorem rule_aabc3adf7d85_70 (e : Evidence) (c : Claim) :
    review check_aabc3adf7d85_70 e c = .matchesText ↔ applies check_aabc3adf7d85_70 e c :=
  matches_iff check_aabc3adf7d85_70 e c
example : tests check_aabc3adf7d85_70 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第七十一条（节选）　鼓励重大公共活动的组织者聘请社会专业机构提供重大公共活动的食品安全保障服务。
鼓励事项
-/
def check_aabc3adf7d85_71 : Rule := ⟨.encourage, "", none, "重大公共活动的组织者聘请社会专业机构提供重大公共活动的食品安全保障服务"⟩
theorem rule_aabc3adf7d85_71 (e : Evidence) (c : Claim) :
    review check_aabc3adf7d85_71 e c = .matchesText ↔ applies check_aabc3adf7d85_71 e c :=
  matches_iff check_aabc3adf7d85_71 e c
example : tests check_aabc3adf7d85_71 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第三十二条（节选）　本市鼓励社会力量依法独立或者共同举办高水平、有特色的非营利性民办高等学校。
鼓励事项
-/
def check_5afeaa5b644d_32 : Rule := ⟨.encourage, "本市", none, "社会力量依法独立或者共同举办高水平、有特色的非营利性民办高等学校"⟩
theorem rule_5afeaa5b644d_32 (e : Evidence) (c : Claim) :
    review check_5afeaa5b644d_32 e c = .matchesText ↔ applies check_5afeaa5b644d_32 e c :=
  matches_iff check_5afeaa5b644d_32 e c
example : tests check_5afeaa5b644d_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第三十三条（节选）　本市鼓励专业机构自主或者受委托开展高等教育评估。
鼓励事项
-/
def check_5afeaa5b644d_33 : Rule := ⟨.encourage, "本市", none, "专业机构自主或者受委托开展高等教育评估"⟩
theorem rule_5afeaa5b644d_33 (e : Evidence) (c : Claim) :
    review check_5afeaa5b644d_33 e c = .matchesText ↔ applies check_5afeaa5b644d_33 e c :=
  matches_iff check_5afeaa5b644d_33 e c
example : tests check_5afeaa5b644d_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第三十六条（节选）　本市鼓励社区、科技园区等与高等学校开展文化、体育、科学研究等设施的共享合作。
鼓励事项
-/
def check_5afeaa5b644d_36 : Rule := ⟨.encourage, "本市", none, "社区、科技园区等与高等学校开展文化、体育、科学研究等设施的共享合作"⟩
theorem rule_5afeaa5b644d_36 (e : Evidence) (c : Claim) :
    review check_5afeaa5b644d_36 e c = .matchesText ↔ applies check_5afeaa5b644d_36 e c :=
  matches_iff check_5afeaa5b644d_36 e c
example : tests check_5afeaa5b644d_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第二十二条（节选）　支持金融机构为引进的境外人才提供便利的跨境金融服务。
支持事项
-/
def check_cfdad18b2283_22 : Rule := ⟨.support, "", none, "金融机构为引进的境外人才提供便利的跨境金融服务"⟩
theorem rule_cfdad18b2283_22 (e : Evidence) (c : Claim) :
    review check_cfdad18b2283_22 e c = .matchesText ↔ applies check_cfdad18b2283_22 e c :=
  matches_iff check_cfdad18b2283_22 e c
example : tests check_cfdad18b2283_22 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第二十三条（节选）　鼓励跨国公司在临港新片区内设立全球或者区域资产管理中心。
鼓励事项
-/
def check_cfdad18b2283_23 : Rule := ⟨.encourage, "", none, "跨国公司在临港新片区内设立全球或者区域资产管理中心"⟩
theorem rule_cfdad18b2283_23 (e : Evidence) (c : Claim) :
    review check_cfdad18b2283_23 e c = .matchesText ↔ applies check_cfdad18b2283_23 e c :=
  matches_iff check_cfdad18b2283_23 e c
example : tests check_cfdad18b2283_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第二十二条（节选）　本市支持在自贸试验区建设、运营金融资产登记存管系统、清算结算系统、交易设施、重要支付系统等金融基础设施。
支持事项
-/
def check_61edc11408c6_22 : Rule := ⟨.support, "本市", none, "在自贸试验区建设、运营金融资产登记存管系统、清算结算系统、交易设施、重要支付系统等金融基础设施"⟩
theorem rule_61edc11408c6_22 (e : Evidence) (c : Claim) :
    review check_61edc11408c6_22 e c = .matchesText ↔ applies check_61edc11408c6_22 e c :=
  matches_iff check_61edc11408c6_22 e c
example : tests check_61edc11408c6_22 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第二十五条（节选）　本市支持银行业金融机构基于境外机构自由贸易账户开发存款产品。
支持事项
-/
def check_61edc11408c6_25 : Rule := ⟨.support, "本市", none, "银行业金融机构基于境外机构自由贸易账户开发存款产品"⟩
theorem rule_61edc11408c6_25 (e : Evidence) (c : Claim) :
    review check_61edc11408c6_25 e c = .matchesText ↔ applies check_61edc11408c6_25 e c :=
  matches_iff check_61edc11408c6_25 e c
example : tests check_61edc11408c6_25 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第二十七条（节选）　本市支持符合条件的国际金融组织、境外金融机构以及注册在境外的非金融企业在自贸试验区依法发行债券。
支持事项
-/
def check_61edc11408c6_27 : Rule := ⟨.support, "本市", some "符合条件的", "国际金融组织、境外金融机构以及注册在境外的非金融企业在自贸试验区依法发行债券"⟩
theorem rule_61edc11408c6_27 (e : Evidence) (c : Claim) :
    review check_61edc11408c6_27 e c = .matchesText ↔ applies check_61edc11408c6_27 e c :=
  matches_iff check_61edc11408c6_27 e c
example : tests check_61edc11408c6_27 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第三十五条（节选）　鼓励开展新型标准化技术组织建设。
鼓励事项
-/
def check_61edc11408c6_35 : Rule := ⟨.encourage, "", none, "开展新型标准化技术组织建设"⟩
theorem rule_61edc11408c6_35 (e : Evidence) (c : Claim) :
    review check_61edc11408c6_35 e c = .matchesText ↔ applies check_61edc11408c6_35 e c :=
  matches_iff check_61edc11408c6_35 e c
example : tests check_61edc11408c6_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第四十八条（节选）　鼓励经营主体通过依法设立的数据交易场所进行数据交易。
鼓励事项
-/
def check_61edc11408c6_48 : Rule := ⟨.encourage, "", none, "经营主体通过依法设立的数据交易场所进行数据交易"⟩
theorem rule_61edc11408c6_48 (e : Evidence) (c : Claim) :
    review check_61edc11408c6_48 e c = .matchesText ↔ applies check_61edc11408c6_48 e c :=
  matches_iff check_61edc11408c6_48 e c
example : tests check_61edc11408c6_48 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第六十一条（节选）　支持行业协会商会、国际贸易促进组织等提供专业服务。
支持事项
-/
def check_61edc11408c6_61 : Rule := ⟨.support, "", none, "行业协会商会、国际贸易促进组织等提供专业服务"⟩
theorem rule_61edc11408c6_61 (e : Evidence) (c : Claim) :
    review check_61edc11408c6_61 e c = .matchesText ↔ applies check_61edc11408c6_61 e c :=
  matches_iff check_61edc11408c6_61 e c
example : tests check_61edc11408c6_61 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
