import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第十九条（节选）　鼓励对企业上市挂牌、发债等产生的相关费用给予适当补助。
鼓励事项
-/
def check_cc0a9c3d7703_19 : Rule := ⟨.encourage, "", none, "对企业上市挂牌、发债等产生的相关费用给予适当补助"⟩
theorem rule_cc0a9c3d7703_19 (e : Evidence) (c : Claim) :
    review check_cc0a9c3d7703_19 e c = .matchesText ↔ applies check_cc0a9c3d7703_19 e c :=
  matches_iff check_cc0a9c3d7703_19 e c
example : tests check_cc0a9c3d7703_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文节选
第二十七条（节选）　鼓励建设免费停车设施。
鼓励事项
-/
def check_b966712276a8_27 : Rule := ⟨.encourage, "", none, "建设免费停车设施"⟩
theorem rule_b966712276a8_27 (e : Evidence) (c : Claim) :
    review check_b966712276a8_27 e c = .matchesText ↔ applies check_b966712276a8_27 e c :=
  matches_iff check_b966712276a8_27 e c
example : tests check_b966712276a8_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文节选
第三十条（节选）　鼓励居民住宅小区周边商业、办公等区域的停车设施经营者或者管理者与住宅小区居民共享停车资源。
鼓励事项
-/
def check_b966712276a8_30 : Rule := ⟨.encourage, "", none, "居民住宅小区周边商业、办公等区域的停车设施经营者或者管理者与住宅小区居民共享停车资源"⟩
theorem rule_b966712276a8_30 (e : Evidence) (c : Claim) :
    review check_b966712276a8_30 e c = .matchesText ↔ applies check_b966712276a8_30 e c :=
  matches_iff check_b966712276a8_30 e c
example : tests check_b966712276a8_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第七条（节选）　鼓励公民、法人和其他组织为全民健身提供赞助和捐赠。
鼓励事项
-/
def check_538ab0144956_7 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织为全民健身提供赞助和捐赠"⟩
theorem rule_538ab0144956_7 (e : Evidence) (c : Claim) :
    review check_538ab0144956_7 e c = .matchesText ↔ applies check_538ab0144956_7 e c :=
  matches_iff check_538ab0144956_7 e c
example : tests check_538ab0144956_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第三十七条（节选）　鼓励社会力量和社会资本投资建设全民健身设施、举办全民健身赛事活动、开展全民健身市场化运营服务。
鼓励事项
-/
def check_538ab0144956_37 : Rule := ⟨.encourage, "", none, "社会力量和社会资本投资建设全民健身设施、举办全民健身赛事活动、开展全民健身市场化运营服务"⟩
theorem rule_538ab0144956_37 (e : Evidence) (c : Claim) :
    review check_538ab0144956_37 e c = .matchesText ↔ applies check_538ab0144956_37 e c :=
  matches_iff check_538ab0144956_37 e c
example : tests check_538ab0144956_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第四十条（节选）　鼓励全民健身活动的组织者、健身场所的管理者和参加全民健身活动的公民依法投保有关责任保险、意外伤害保险。
鼓励事项
-/
def check_538ab0144956_40 : Rule := ⟨.encourage, "", none, "全民健身活动的组织者、健身场所的管理者和参加全民健身活动的公民依法投保有关责任保险、意外伤害保险"⟩
theorem rule_538ab0144956_40 (e : Evidence) (c : Claim) :
    review check_538ab0144956_40 e c = .matchesText ↔ applies check_538ab0144956_40 e c :=
  matches_iff check_538ab0144956_40 e c
example : tests check_538ab0144956_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c2e313801
原文节选
第二条（节选）　鼓励创建无吸烟单位。
鼓励事项
-/
def check_454495fa6375_2 : Rule := ⟨.encourage, "", none, "创建无吸烟单位"⟩
theorem rule_454495fa6375_2 (e : Evidence) (c : Claim) :
    review check_454495fa6375_2 e c = .matchesText ↔ applies check_454495fa6375_2 e c :=
  matches_iff check_454495fa6375_2 e c
example : tests check_454495fa6375_2 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
原文节选
第三十九条（节选）　鼓励公园管理单位应用电子智慧屏、二维码植物标牌、自助售卖设施等智能化方式为游客提供导览讲解、科普宣传、便捷购物等服务。
鼓励事项
-/
def check_89b2e074d9b3_39 : Rule := ⟨.encourage, "", none, "公园管理单位应用电子智慧屏、二维码植物标牌、自助售卖设施等智能化方式为游客提供导览讲解、科普宣传、便捷购物等服务"⟩
theorem rule_89b2e074d9b3_39 (e : Evidence) (c : Claim) :
    review check_89b2e074d9b3_39 e c = .matchesText ↔ applies check_89b2e074d9b3_39 e c :=
  matches_iff check_89b2e074d9b3_39 e c
example : tests check_89b2e074d9b3_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文节选
第十九条（节选）　鼓励养犬人对所养犬只实施绝育措施。
鼓励事项
-/
def check_f99258281e6d_19 : Rule := ⟨.encourage, "", none, "养犬人对所养犬只实施绝育措施"⟩
theorem rule_f99258281e6d_19 (e : Evidence) (c : Claim) :
    review check_f99258281e6d_19 e c = .matchesText ↔ applies check_f99258281e6d_19 e c :=
  matches_iff check_f99258281e6d_19 e c
example : tests check_f99258281e6d_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781e9abac0f29
原文节选
第七条（节选）　鼓励以环境无害化方式回收处理再生资源；
鼓励事项
-/
def check_ec3a1caf3f7f_7 : Rule := ⟨.encourage, "", none, "以环境无害化方式回收处理再生资源"⟩
theorem rule_ec3a1caf3f7f_7 (e : Evidence) (c : Claim) :
    review check_ec3a1caf3f7f_7 e c = .matchesText ↔ applies check_ec3a1caf3f7f_7 e c :=
  matches_iff check_ec3a1caf3f7f_7 e c
example : tests check_ec3a1caf3f7f_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第五条（节选）　鼓励有条件的地区发展城乡一体化供水。
鼓励事项
-/
def check_6b8c23510926_5 : Rule := ⟨.encourage, "", some "有条件的", "地区发展城乡一体化供水"⟩
theorem rule_6b8c23510926_5 (e : Evidence) (c : Claim) :
    review check_6b8c23510926_5 e c = .matchesText ↔ applies check_6b8c23510926_5 e c :=
  matches_iff check_6b8c23510926_5 e c
example : tests check_6b8c23510926_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第八条（节选）　鼓励城市供水和节约用水技术的研发应用与推广。
鼓励事项
-/
def check_6b8c23510926_8 : Rule := ⟨.encourage, "", none, "城市供水和节约用水技术的研发应用与推广"⟩
theorem rule_6b8c23510926_8 (e : Evidence) (c : Claim) :
    review check_6b8c23510926_8 e c = .matchesText ↔ applies check_6b8c23510926_8 e c :=
  matches_iff check_6b8c23510926_8 e c
example : tests check_6b8c23510926_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第三十四条（节选）　鼓励通过认捐、认养等多种形式资助古树名木保护事业。
鼓励事项
-/
def check_0e413a032353_34 : Rule := ⟨.encourage, "", none, "通过认捐、认养等多种形式资助古树名木保护事业"⟩
theorem rule_0e413a032353_34 (e : Evidence) (c : Claim) :
    review check_0e413a032353_34 e c = .matchesText ↔ applies check_0e413a032353_34 e c :=
  matches_iff check_0e413a032353_34 e c
example : tests check_0e413a032353_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
原文节选
第十条（节选）　鼓励社会资本投资建设市政工程设施。
鼓励事项
-/
def check_58a254635a00_10 : Rule := ⟨.encourage, "", none, "社会资本投资建设市政工程设施"⟩
theorem rule_58a254635a00_10 (e : Evidence) (c : Claim) :
    review check_58a254635a00_10 e c = .matchesText ↔ applies check_58a254635a00_10 e c :=
  matches_iff check_58a254635a00_10 e c
example : tests check_58a254635a00_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第三十二条（节选）　鼓励社会资本通过公开公平公正的方式参与城市更新活动；
鼓励事项
-/
def check_f15c3b689913_32 : Rule := ⟨.encourage, "", none, "社会资本通过公开公平公正的方式参与城市更新活动"⟩
theorem rule_f15c3b689913_32 (e : Evidence) (c : Claim) :
    review check_f15c3b689913_32 e c = .matchesText ↔ applies check_f15c3b689913_32 e c :=
  matches_iff check_f15c3b689913_32 e c
example : tests check_f15c3b689913_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文节选
第二十五条（节选）　鼓励推行执法文书电子化。
鼓励事项
-/
def check_9a37abb5fb9a_25 : Rule := ⟨.encourage, "", none, "推行执法文书电子化"⟩
theorem rule_9a37abb5fb9a_25 (e : Evidence) (c : Claim) :
    review check_9a37abb5fb9a_25 e c = .matchesText ↔ applies check_9a37abb5fb9a_25 e c :=
  matches_iff check_9a37abb5fb9a_25 e c
example : tests check_9a37abb5fb9a_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第七条（节选）　鼓励和支持企业、高等学校、科研机构、学术团体、行业协会、产业联盟、基金会、智库等组织和个人参与数字经济发展活动。
鼓励与支持事项
-/
def check_fc1a52ed38b8_7 : Rule := ⟨.both, "", none, "企业、高等学校、科研机构、学术团体、行业协会、产业联盟、基金会、智库等组织和个人参与数字经济发展活动"⟩
theorem rule_fc1a52ed38b8_7 (e : Evidence) (c : Claim) :
    review check_fc1a52ed38b8_7 e c = .matchesText ↔ applies check_fc1a52ed38b8_7 e c :=
  matches_iff check_fc1a52ed38b8_7 e c
example : tests check_fc1a52ed38b8_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第二十二条（节选）　鼓励个人利用电子商务等新型平台就业创业。
鼓励事项
-/
def check_fc1a52ed38b8_22 : Rule := ⟨.encourage, "", none, "个人利用电子商务等新型平台就业创业"⟩
theorem rule_fc1a52ed38b8_22 (e : Evidence) (c : Claim) :
    review check_fc1a52ed38b8_22 e c = .matchesText ↔ applies check_fc1a52ed38b8_22 e c :=
  matches_iff check_fc1a52ed38b8_22 e c
example : tests check_fc1a52ed38b8_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第五十七条（节选）　支持举办数字经济领域国际国内展览、论坛、赛事等活动；
支持事项
-/
def check_fc1a52ed38b8_57 : Rule := ⟨.support, "", none, "举办数字经济领域国际国内展览、论坛、赛事等活动"⟩
theorem rule_fc1a52ed38b8_57 (e : Evidence) (c : Claim) :
    review check_fc1a52ed38b8_57 e c = .matchesText ↔ applies check_fc1a52ed38b8_57 e c :=
  matches_iff check_fc1a52ed38b8_57 e c
example : tests check_fc1a52ed38b8_57 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第七条（节选）　鼓励、支持单位、社会团体和个人以出资、捐资、科学研究、志愿服务等形式参与河道生态治理、利用和保护。
鼓励与支持事项
-/
def check_9f9076951686_7 : Rule := ⟨.both, "", none, "单位、社会团体和个人以出资、捐资、科学研究、志愿服务等形式参与河道生态治理、利用和保护"⟩
theorem rule_9f9076951686_7 (e : Evidence) (c : Claim) :
    review check_9f9076951686_7 e c = .matchesText ↔ applies check_9f9076951686_7 e c :=
  matches_iff check_9f9076951686_7 e c
example : tests check_9f9076951686_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第九条（节选）　鼓励支持社会组织和个人通过慈善捐赠、志愿服务等方式参与滹沱河保护和治理公益活动。
鼓励与支持事项
-/
def check_63307f983d56_9 : Rule := ⟨.both, "", none, "社会组织和个人通过慈善捐赠、志愿服务等方式参与滹沱河保护和治理公益活动"⟩
theorem rule_63307f983d56_9 (e : Evidence) (c : Claim) :
    review check_63307f983d56_9 e c = .matchesText ↔ applies check_63307f983d56_9 e c :=
  matches_iff check_63307f983d56_9 e c
example : tests check_63307f983d56_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a107c9172140
原文节选
第六条（节选）　鼓励和支持中国（河北）自由贸易试验区正定片区、石家庄高新技术产业开发区、石家庄经济技术开发区在知识产权培育创造、质量提升、转化运用、服务开放以及跨境电子商务知识产权保护等方面先行先试和制度创新。
鼓励与支持事项
-/
def check_5e48f562cb68_6 : Rule := ⟨.both, "", none, "中国（河北）自由贸易试验区正定片区、石家庄高新技术产业开发区、石家庄经济技术开发区在知识产权培育创造、质量提升、转化运用、服务开放以及跨境电子商务知识产权保护等方面先行先试和制度创新"⟩
theorem rule_5e48f562cb68_6 (e : Evidence) (c : Claim) :
    review check_5e48f562cb68_6 e c = .matchesText ↔ applies check_5e48f562cb68_6 e c :=
  matches_iff check_5e48f562cb68_6 e c
example : tests check_5e48f562cb68_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a107c9172140
原文节选
第二十四条（节选）　支持培育和引进知识产权鉴定机构。
支持事项
-/
def check_5e48f562cb68_24 : Rule := ⟨.support, "", none, "培育和引进知识产权鉴定机构"⟩
theorem rule_5e48f562cb68_24 (e : Evidence) (c : Claim) :
    review check_5e48f562cb68_24 e c = .matchesText ↔ applies check_5e48f562cb68_24 e c :=
  matches_iff check_5e48f562cb68_24 e c
example : tests check_5e48f562cb68_24 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a107c9172140
原文节选
第三十条（节选）　鼓励自然人、法人和非法人组织在合同中约定知识产权合规性承诺的内容以及相应的违约责任。
鼓励事项
-/
def check_5e48f562cb68_30 : Rule := ⟨.encourage, "", none, "自然人、法人和非法人组织在合同中约定知识产权合规性承诺的内容以及相应的违约责任"⟩
theorem rule_5e48f562cb68_30 (e : Evidence) (c : Claim) :
    review check_5e48f562cb68_30 e c = .matchesText ↔ applies check_5e48f562cb68_30 e c :=
  matches_iff check_5e48f562cb68_30 e c
example : tests check_5e48f562cb68_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906771c94abf
原文节选
第八条（节选）　鼓励社会投资的单体建筑面积大于二万平方米的大型公共建筑以及绿色建筑专项规划确定的绿色低碳发展示范区域内建筑按照二星级及以上绿色建筑标准建设。
鼓励事项
-/
def check_28825b784aff_8 : Rule := ⟨.encourage, "", none, "社会投资的单体建筑面积大于二万平方米的大型公共建筑以及绿色建筑专项规划确定的绿色低碳发展示范区域内建筑按照二星级及以上绿色建筑标准建设"⟩
theorem rule_28825b784aff_8 (e : Evidence) (c : Claim) :
    review check_28825b784aff_8 e c = .matchesText ↔ applies check_28825b784aff_8 e c :=
  matches_iff check_28825b784aff_8 e c
example : tests check_28825b784aff_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市西柏坡红色旅游区保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179071bd2de5cf0
原文节选
第二十九条（节选）　鼓励国家机关、企业事业单位和社会组织依托西柏坡红色旅游区开展爱国主义教育和革命传统教育。
鼓励事项
-/
def check_529e4f948d9e_29 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位和社会组织依托西柏坡红色旅游区开展爱国主义教育和革命传统教育"⟩
theorem rule_529e4f948d9e_29 (e : Evidence) (c : Claim) :
    review check_529e4f948d9e_29 e c = .matchesText ↔ applies check_529e4f948d9e_29 e c :=
  matches_iff check_529e4f948d9e_29 e c
example : tests check_529e4f948d9e_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第八条（节选）　鼓励自然人、法人和非法人组织依法投资轨道交通的建设和运营。
鼓励事项
-/
def check_a4c2352d23d0_8 : Rule := ⟨.encourage, "", none, "自然人、法人和非法人组织依法投资轨道交通的建设和运营"⟩
theorem rule_a4c2352d23d0_8 (e : Evidence) (c : Claim) :
    review check_a4c2352d23d0_8 e c = .matchesText ↔ applies check_a4c2352d23d0_8 e c :=
  matches_iff check_a4c2352d23d0_8 e c
example : tests check_a4c2352d23d0_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
