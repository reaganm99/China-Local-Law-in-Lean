import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第十三条（节选）　鼓励本市学校、科研机构等单位与海外相关机构开展联合办学、项目研究和人才培养合作。
鼓励事项
-/
def check_dc288d5eb02b_13 : Rule := ⟨.encourage, "", none, "本市学校、科研机构等单位与海外相关机构开展联合办学、项目研究和人才培养合作"⟩
theorem rule_dc288d5eb02b_13 (e : Evidence) (c : Claim) :
    review check_dc288d5eb02b_13 e c = .matchesText ↔ applies check_dc288d5eb02b_13 e c :=
  matches_iff check_dc288d5eb02b_13 e c
example : tests check_dc288d5eb02b_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第十四条（节选）　鼓励人才以兼职、项目合作、技术咨询等形式来本市创新创业。
鼓励事项
-/
def check_dc288d5eb02b_14 : Rule := ⟨.encourage, "", none, "人才以兼职、项目合作、技术咨询等形式来本市创新创业"⟩
theorem rule_dc288d5eb02b_14 (e : Evidence) (c : Claim) :
    review check_dc288d5eb02b_14 e c = .matchesText ↔ applies check_dc288d5eb02b_14 e c :=
  matches_iff check_dc288d5eb02b_14 e c
example : tests check_dc288d5eb02b_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第十七条（节选）　鼓励政府性融资担保、再担保机构与商业性融资担保机构合作开展中小企业融资担保业务。
鼓励事项
-/
def check_2def7840c361_17 : Rule := ⟨.encourage, "", none, "政府性融资担保、再担保机构与商业性融资担保机构合作开展中小企业融资担保业务"⟩
theorem rule_2def7840c361_17 (e : Evidence) (c : Claim) :
    review check_2def7840c361_17 e c = .matchesText ↔ applies check_2def7840c361_17 e c :=
  matches_iff check_2def7840c361_17 e c
example : tests check_2def7840c361_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第五十一条（节选）　鼓励热门文旅场所提供现场投诉处置服务。
鼓励事项
-/
def check_b5ae21e98051_51 : Rule := ⟨.encourage, "", none, "热门文旅场所提供现场投诉处置服务"⟩
theorem rule_b5ae21e98051_51 (e : Evidence) (c : Claim) :
    review check_b5ae21e98051_51 e c = .matchesText ↔ applies check_b5ae21e98051_51 e c :=
  matches_iff check_b5ae21e98051_51 e c
example : tests check_b5ae21e98051_51 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第三十六条（节选）　鼓励基层医疗卫生机构为居家社区养老服务提供健康支撑。
鼓励事项
-/
def check_0b0128ef2a8e_36 : Rule := ⟨.encourage, "", none, "基层医疗卫生机构为居家社区养老服务提供健康支撑"⟩
theorem rule_0b0128ef2a8e_36 (e : Evidence) (c : Claim) :
    review check_0b0128ef2a8e_36 e c = .matchesText ↔ applies check_0b0128ef2a8e_36 e c :=
  matches_iff check_0b0128ef2a8e_36 e c
example : tests check_0b0128ef2a8e_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第三十九条（节选）　鼓励相关运行企业加大优惠力度。
鼓励事项
-/
def check_0b0128ef2a8e_39 : Rule := ⟨.encourage, "", none, "相关运行企业加大优惠力度"⟩
theorem rule_0b0128ef2a8e_39 (e : Evidence) (c : Claim) :
    review check_0b0128ef2a8e_39 e c = .matchesText ↔ applies check_0b0128ef2a8e_39 e c :=
  matches_iff check_0b0128ef2a8e_39 e c
example : tests check_0b0128ef2a8e_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文节选
第二十一条（节选）　鼓励和支持社会资本参与建设和经营建筑垃圾中转调配场所、资源化利用场所或者设施。
鼓励与支持事项
-/
def check_3024b1473153_21 : Rule := ⟨.both, "", none, "社会资本参与建设和经营建筑垃圾中转调配场所、资源化利用场所或者设施"⟩
theorem rule_3024b1473153_21 (e : Evidence) (c : Claim) :
    review check_3024b1473153_21 e c = .matchesText ↔ applies check_3024b1473153_21 e c :=
  matches_iff check_3024b1473153_21 e c
example : tests check_3024b1473153_21 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文节选
第二十九条（节选）　鼓励通过村规民约对村内建筑垃圾的堆放、收集、运输、利用、处置等进行规范和约束。
鼓励事项
-/
def check_3024b1473153_29 : Rule := ⟨.encourage, "", none, "通过村规民约对村内建筑垃圾的堆放、收集、运输、利用、处置等进行规范和约束"⟩
theorem rule_3024b1473153_29 (e : Evidence) (c : Claim) :
    review check_3024b1473153_29 e c = .matchesText ↔ applies check_3024b1473153_29 e c :=
  matches_iff check_3024b1473153_29 e c
example : tests check_3024b1473153_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文节选
第十五条（节选）　鼓励企业事业单位、基层群众性自治组织和其他组织为开展志愿服务提供场所和其他便利条件。
鼓励事项
-/
def check_1aff33edb91e_15 : Rule := ⟨.encourage, "", none, "企业事业单位、基层群众性自治组织和其他组织为开展志愿服务提供场所和其他便利条件"⟩
theorem rule_1aff33edb91e_15 (e : Evidence) (c : Claim) :
    review check_1aff33edb91e_15 e c = .matchesText ↔ applies check_1aff33edb91e_15 e c :=
  matches_iff check_1aff33edb91e_15 e c
example : tests check_1aff33edb91e_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文节选
第三十一条（节选）　鼓励沿街单位厕所向社会公众免费开放。
鼓励事项
-/
def check_1aff33edb91e_31 : Rule := ⟨.encourage, "", none, "沿街单位厕所向社会公众免费开放"⟩
theorem rule_1aff33edb91e_31 (e : Evidence) (c : Claim) :
    review check_1aff33edb91e_31 e c = .matchesText ↔ applies check_1aff33edb91e_31 e c :=
  matches_iff check_1aff33edb91e_31 e c
example : tests check_1aff33edb91e_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第四十条（节选）　鼓励搭乘公共交通工具出行。
鼓励事项
-/
def check_ce0b4a0c23b1_40 : Rule := ⟨.encourage, "", none, "搭乘公共交通工具出行"⟩
theorem rule_ce0b4a0c23b1_40 (e : Evidence) (c : Claim) :
    review check_ce0b4a0c23b1_40 e c = .matchesText ↔ applies check_ce0b4a0c23b1_40 e c :=
  matches_iff check_ce0b4a0c23b1_40 e c
example : tests check_ce0b4a0c23b1_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文节选
第二十七条（节选）　鼓励火灾高危单位消防安全管理人取得注册消防工程师执业资格。
鼓励事项
-/
def check_499aab650e6e_27 : Rule := ⟨.encourage, "", none, "火灾高危单位消防安全管理人取得注册消防工程师执业资格"⟩
theorem rule_499aab650e6e_27 (e : Evidence) (c : Claim) :
    review check_499aab650e6e_27 e c = .matchesText ↔ applies check_499aab650e6e_27 e c :=
  matches_iff check_499aab650e6e_27 e c
example : tests check_499aab650e6e_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第二十一条（节选）　支持企业、科研机构、高等学校等通过市场化的机制发现和引进各类科技人才。
支持事项
-/
def check_84f95c50e780_21 : Rule := ⟨.support, "", none, "企业、科研机构、高等学校等通过市场化的机制发现和引进各类科技人才"⟩
theorem rule_84f95c50e780_21 (e : Evidence) (c : Claim) :
    review check_84f95c50e780_21 e c = .matchesText ↔ applies check_84f95c50e780_21 e c :=
  matches_iff check_84f95c50e780_21 e c
example : tests check_84f95c50e780_21 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第四十七条（节选）　支持老旧商业设施、闲置楼宇、存量工业房产等按照有关规定转型为创新创业载体。
支持事项
-/
def check_84f95c50e780_47 : Rule := ⟨.support, "", none, "老旧商业设施、闲置楼宇、存量工业房产等按照有关规定转型为创新创业载体"⟩
theorem rule_84f95c50e780_47 (e : Evidence) (c : Claim) :
    review check_84f95c50e780_47 e c = .matchesText ↔ applies check_84f95c50e780_47 e c :=
  matches_iff check_84f95c50e780_47 e c
example : tests check_84f95c50e780_47 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南通市网络餐饮服务食品安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ac6588463f8
原文节选
第七条（节选）　鼓励入网餐饮服务提供者在第三方平台、自建网站的经营活动主页面显著位置以视频形式实时公开食品加工制作现场。
鼓励事项
-/
def check_c4a38278fade_7 : Rule := ⟨.encourage, "", none, "入网餐饮服务提供者在第三方平台、自建网站的经营活动主页面显著位置以视频形式实时公开食品加工制作现场"⟩
theorem rule_c4a38278fade_7 (e : Evidence) (c : Claim) :
    review check_c4a38278fade_7 e c = .matchesText ↔ applies check_c4a38278fade_7 e c :=
  matches_iff check_c4a38278fade_7 e c
example : tests check_c4a38278fade_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
原文节选
第八条（节选）　支持政府投资基金、各合作基金等投向产业技术改造升级、技术创新、质量项目及技术成果转化。
支持事项
-/
def check_e331550be6ae_8 : Rule := ⟨.support, "", none, "政府投资基金、各合作基金等投向产业技术改造升级、技术创新、质量项目及技术成果转化"⟩
theorem rule_e331550be6ae_8 (e : Evidence) (c : Claim) :
    review check_e331550be6ae_8 e c = .matchesText ↔ applies check_e331550be6ae_8 e c :=
  matches_iff check_e331550be6ae_8 e c
example : tests check_e331550be6ae_8 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
原文节选
第十条（节选）　鼓励小微企业和个体工商户加入产业质量合作社。
鼓励事项
-/
def check_e331550be6ae_10 : Rule := ⟨.encourage, "", none, "小微企业和个体工商户加入产业质量合作社"⟩
theorem rule_e331550be6ae_10 (e : Evidence) (c : Claim) :
    review check_e331550be6ae_10 e c = .matchesText ↔ applies check_e331550be6ae_10 e c :=
  matches_iff check_e331550be6ae_10 e c
example : tests check_e331550be6ae_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
原文节选
第二十四条（节选）　支持在重要行业、战略性新兴产业、关键共性技术等领域利用自主创新技术制定团体标准、企业标准。
支持事项
-/
def check_e331550be6ae_24 : Rule := ⟨.support, "", none, "在重要行业、战略性新兴产业、关键共性技术等领域利用自主创新技术制定团体标准、企业标准"⟩
theorem rule_e331550be6ae_24 (e : Evidence) (c : Claim) :
    review check_e331550be6ae_24 e c = .matchesText ↔ applies check_e331550be6ae_24 e c :=
  matches_iff check_e331550be6ae_24 e c
example : tests check_e331550be6ae_24 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
原文节选
第三十条（节选）　鼓励企业申报省重点培育和发展的国际品牌、中华老字号、江苏精品等。
鼓励事项
-/
def check_e331550be6ae_30 : Rule := ⟨.encourage, "", none, "企业申报省重点培育和发展的国际品牌、中华老字号、江苏精品等"⟩
theorem rule_e331550be6ae_30 (e : Evidence) (c : Claim) :
    review check_e331550be6ae_30 e c = .matchesText ↔ applies check_e331550be6ae_30 e c :=
  matches_iff check_e331550be6ae_30 e c
example : tests check_e331550be6ae_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
