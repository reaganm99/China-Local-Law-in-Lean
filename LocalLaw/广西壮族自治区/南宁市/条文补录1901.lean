import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《南宁—东盟经济开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9a9851893
原文节选
第二十四条（节选）　鼓励企业、高等院校、科研机构以及其他社会组织和个人兴办科技园、行业园、创业园、创业中心等形式的创业服务机构，开发区对其建设和经营给予扶持。
政策表述与事项
-/
def check_da0d7566ae59_24 : Rule := ⟨"", [.encourage], .none, "企业、高等院校、科研机构以及其他社会组织和个人兴办科技园、行业园、创业园、创业中心等形式的创业服务机构，开发区对其建设和经营给予扶持"⟩
theorem rule_da0d7566ae59_24 (e : Evidence) (cs : List Claim) :
    review check_da0d7566ae59_24 e cs = .matchesText ↔ applies check_da0d7566ae59_24 e cs :=
  matches_iff check_da0d7566ae59_24 e cs
example : tests check_da0d7566ae59_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南宁市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e0900ffa4710e
原文节选
第十条（节选）　支持土地、人才、资本、技术、数据等要素资源向会展业聚集，构建产业链条完整、基础设施完善、生产生活配套的会展经济全产业链生态圈。
政策表述与事项
-/
def check_b283db976a91_10 : Rule := ⟨"", [.support], .none, "土地、人才、资本、技术、数据等要素资源向会展业聚集，构建产业链条完整、基础设施完善、生产生活配套的会展经济全产业链生态圈"⟩
theorem rule_b283db976a91_10 (e : Evidence) (cs : List Claim) :
    review check_b283db976a91_10 e cs = .matchesText ↔ applies check_b283db976a91_10 e cs :=
  matches_iff check_b283db976a91_10 e cs
example : tests check_b283db976a91_10 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南宁市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e0900ffa4710e
原文节选
第十六条（节选）　支持会展业品牌培育和保护，加强特色品牌会展的宣传与推广。
政策表述与事项
-/
def check_b283db976a91_16 : Rule := ⟨"", [.support], .none, "会展业品牌培育和保护，加强特色品牌会展的宣传与推广"⟩
theorem rule_b283db976a91_16 (e : Evidence) (cs : List Claim) :
    review check_b283db976a91_16 e cs = .matchesText ↔ applies check_b283db976a91_16 e cs :=
  matches_iff check_b283db976a91_16 e cs
example : tests check_b283db976a91_16 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南宁市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e0900ffa4710e
原文节选
第十七条（节选）　鼓励运用现代信息技术，促进网上会展等新兴业态发展，推动线上线下会展活动双线融合创新发展。
政策表述与事项
-/
def check_b283db976a91_17 : Rule := ⟨"", [.encourage], .none, "运用现代信息技术，促进网上会展等新兴业态发展，推动线上线下会展活动双线融合创新发展"⟩
theorem rule_b283db976a91_17 (e : Evidence) (cs : List Claim) :
    review check_b283db976a91_17 e cs = .matchesText ↔ applies check_b283db976a91_17 e cs :=
  matches_iff check_b283db976a91_17 e cs
example : tests check_b283db976a91_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文节选
第二十九条（节选）　鼓励有条件的国家机关、社会团体、企事业单位向社会开放专用停车场，实行错时共享停车，具体办法由市人民政府制定。
政策表述与资格
-/
def check_22daafd5699d_29 : Rule := ⟨"", [.encourage], .qualification "有条件的", "国家机关、社会团体、企事业单位向社会开放专用停车场，实行错时共享停车，具体办法由市人民政府制定"⟩
theorem rule_22daafd5699d_29 (e : Evidence) (cs : List Claim) :
    review check_22daafd5699d_29 e cs = .matchesText ↔ applies check_22daafd5699d_29 e cs :=
  matches_iff check_22daafd5699d_29 e cs
example : tests check_22daafd5699d_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
原文节选
第二十一条（节选）　鼓励和支持机关团体、企业事业单位利用红色旅游资源开展爱国主义和革命传统教育活动，弘扬社会主义核心价值观。
政策表述与事项
-/
def check_3a54d505a63c_21 : Rule := ⟨"", [.encourage, .support], .none, "机关团体、企业事业单位利用红色旅游资源开展爱国主义和革命传统教育活动，弘扬社会主义核心价值观"⟩
theorem rule_3a54d505a63c_21 (e : Evidence) (cs : List Claim) :
    review check_3a54d505a63c_21 e cs = .matchesText ↔ applies check_3a54d505a63c_21 e cs :=
  matches_iff check_3a54d505a63c_21 e cs
example : tests check_3a54d505a63c_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南宁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1b8cba57f6
原文节选
第二十四条（节选）　鼓励市场开办者依法运用互联网、物联网、大数据、人工智能、云计算等现代信息技术，实现视频监控、智能支付、交易溯源、计量监管、价格监测、食品安全检验检测等智慧经营和管理。
政策表述与事项
-/
def check_2a2244430007_24 : Rule := ⟨"", [.encourage], .none, "市场开办者依法运用互联网、物联网、大数据、人工智能、云计算等现代信息技术，实现视频监控、智能支付、交易溯源、计量监管、价格监测、食品安全检验检测等智慧经营和管理"⟩
theorem rule_2a2244430007_24 (e : Evidence) (cs : List Claim) :
    review check_2a2244430007_24 e cs = .matchesText ↔ applies check_2a2244430007_24 e cs :=
  matches_iff check_2a2244430007_24 e cs
example : tests check_2a2244430007_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文节选
第三十六条（节选）　鼓励和支持在符合历史文化街区保护规划和历史建筑保护方案（图则）的前提下，利用历史文化街区和历史建筑设立博物馆、陈列馆、纪念馆、艺术馆、民俗文化展示馆等公共文化设施或者开展旅游观光、文化创意、非物质文化遗产保护、民间工艺传承、老字号经营、特色餐饮等活动。
政策表述与事项
-/
def check_341b2698eb44_36 : Rule := ⟨"", [.encourage, .support], .none, "在符合历史文化街区保护规划和历史建筑保护方案（图则）的前提下，利用历史文化街区和历史建筑设立博物馆、陈列馆、纪念馆、艺术馆、民俗文化展示馆等公共文化设施或者开展旅游观光、文化创意、非物质文化遗产保护、民间工艺传承、老字号经营、特色餐饮等活动"⟩
theorem rule_341b2698eb44_36 (e : Evidence) (cs : List Claim) :
    review check_341b2698eb44_36 e cs = .matchesText ↔ applies check_341b2698eb44_36 e cs :=
  matches_iff check_341b2698eb44_36 e cs
example : tests check_341b2698eb44_36 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文节选
第六条（节选）　鼓励企业和其他经济组织投资建设和运营城市轨道交通，投资者的合法权益受法律保护。
政策表述与事项
-/
def check_809b243de5be_6 : Rule := ⟨"", [.encourage], .none, "企业和其他经济组织投资建设和运营城市轨道交通，投资者的合法权益受法律保护"⟩
theorem rule_809b243de5be_6 (e : Evidence) (cs : List Claim) :
    review check_809b243de5be_6 e cs = .matchesText ↔ applies check_809b243de5be_6 e cs :=
  matches_iff check_809b243de5be_6 e cs
example : tests check_809b243de5be_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南宁市宾阳炮龙文化保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a25582c8674d0
原文节选
第七条（节选）　鼓励和支持宾阳炮龙文化保护行业协会发挥组织和桥梁作用，加强行业服务、行业指导和行业自律，促进宾阳炮龙文化的保护和发展。
政策表述与事项
-/
def check_b451cc6968c0_7 : Rule := ⟨"", [.encourage, .support], .none, "宾阳炮龙文化保护行业协会发挥组织和桥梁作用，加强行业服务、行业指导和行业自律，促进宾阳炮龙文化的保护和发展"⟩
theorem rule_b451cc6968c0_7 (e : Evidence) (cs : List Claim) :
    review check_b451cc6968c0_7 e cs = .matchesText ↔ applies check_b451cc6968c0_7 e cs :=
  matches_iff check_b451cc6968c0_7 e cs
example : tests check_b451cc6968c0_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南宁市宾阳炮龙文化保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a25582c8674d0
原文节选
第十三条（节选）　鼓励和支持利用宾阳炮龙老庙以及宾阳炮龙文化展示展演、传习、体验场所，培育旅游体验基地，开发互动式、体验式综合性文化旅游项目，打造具有炮龙文化特色的主题旅游、研学旅游线路。
政策表述与事项
-/
def check_b451cc6968c0_13 : Rule := ⟨"", [.encourage, .support], .none, "利用宾阳炮龙老庙以及宾阳炮龙文化展示展演、传习、体验场所，培育旅游体验基地，开发互动式、体验式综合性文化旅游项目，打造具有炮龙文化特色的主题旅游、研学旅游线路"⟩
theorem rule_b451cc6968c0_13 (e : Evidence) (cs : List Claim) :
    review check_b451cc6968c0_13 e cs = .matchesText ↔ applies check_b451cc6968c0_13 e cs :=
  matches_iff check_b451cc6968c0_13 e cs
example : tests check_b451cc6968c0_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南宁市宾阳炮龙文化保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a25582c8674d0
原文节选
第十七条（节选）　鼓励和支持学校将宾阳炮龙文化纳入特色教学实践活动，组织学生参加宾阳炮龙文化研学活动。
政策表述与事项
-/
def check_b451cc6968c0_17 : Rule := ⟨"", [.encourage, .support], .none, "学校将宾阳炮龙文化纳入特色教学实践活动，组织学生参加宾阳炮龙文化研学活动"⟩
theorem rule_b451cc6968c0_17 (e : Evidence) (cs : List Claim) :
    review check_b451cc6968c0_17 e cs = .matchesText ↔ applies check_b451cc6968c0_17 e cs :=
  matches_iff check_b451cc6968c0_17 e cs
example : tests check_b451cc6968c0_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南宁市居家社区养老服务规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2849f351e27
原文节选
第九条（节选）　支持农村集体经济组织依法使用本集体经济组织所有的建设用地自建，或者以建设用地使用权入股、联营等方式与其他社会力量共同建设居家社区养老服务设施。
政策表述与事项
-/
def check_ee41caa27c41_9 : Rule := ⟨"", [.support], .none, "农村集体经济组织依法使用本集体经济组织所有的建设用地自建，或者以建设用地使用权入股、联营等方式与其他社会力量共同建设居家社区养老服务设施"⟩
theorem rule_ee41caa27c41_9 (e : Evidence) (cs : List Claim) :
    review check_ee41caa27c41_9 e cs = .matchesText ↔ applies check_ee41caa27c41_9 e cs :=
  matches_iff check_ee41caa27c41_9 e cs
example : tests check_ee41caa27c41_9 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南宁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b07ebfb7c675b
原文节选
第五条（节选）　鼓励交通场站、文化体育场馆、医疗机构、旅游景区、商业街区等公共场所以及公共交通工具的管理单位，通过其设置或者管理的广告牌、宣传栏、公共视听载体等设施，开展志愿服务公益宣传活动。
政策表述与事项
-/
def check_7f8e15064049_5 : Rule := ⟨"", [.encourage], .none, "交通场站、文化体育场馆、医疗机构、旅游景区、商业街区等公共场所以及公共交通工具的管理单位，通过其设置或者管理的广告牌、宣传栏、公共视听载体等设施，开展志愿服务公益宣传活动"⟩
theorem rule_7f8e15064049_5 (e : Evidence) (cs : List Claim) :
    review check_7f8e15064049_5 e cs = .matchesText ↔ applies check_7f8e15064049_5 e cs :=
  matches_iff check_7f8e15064049_5 e cs
example : tests check_7f8e15064049_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南宁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b07ebfb7c675b
原文节选
第十五条（节选）　鼓励村（社区）引进社会工作者、志愿服务组织招募社会工作者，发挥社会工作者的专业优势，推动志愿服务规范发展。
政策表述与事项
-/
def check_7f8e15064049_15 : Rule := ⟨"", [.encourage], .none, "村（社区）引进社会工作者、志愿服务组织招募社会工作者，发挥社会工作者的专业优势，推动志愿服务规范发展"⟩
theorem rule_7f8e15064049_15 (e : Evidence) (cs : List Claim) :
    review check_7f8e15064049_15 e cs = .matchesText ↔ applies check_7f8e15064049_15 e cs :=
  matches_iff check_7f8e15064049_15 e cs
example : tests check_7f8e15064049_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南宁市扬美古镇保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2
原文节选
第三十条（节选）　鼓励农村集体经济组织利用闲置的土地、房屋等资源，发展具有扬美文化旅游特色的产业。
政策表述与事项
-/
def check_7983f969d207_30 : Rule := ⟨"", [.encourage], .none, "农村集体经济组织利用闲置的土地、房屋等资源，发展具有扬美文化旅游特色的产业"⟩
theorem rule_7983f969d207_30 (e : Evidence) (cs : List Claim) :
    review check_7983f969d207_30 e cs = .matchesText ↔ applies check_7983f969d207_30 e cs :=
  matches_iff check_7983f969d207_30 e cs
example : tests check_7983f969d207_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南宁市民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
原文节选
第十八条（节选）　鼓励和支持民族中等职业学校同发达地区企业联合办学或者应发达地区企业的要求，为其培养专门技术人才。
政策表述与事项
-/
def check_e5cc2164df2d_18 : Rule := ⟨"", [.encourage, .support], .none, "民族中等职业学校同发达地区企业联合办学或者应发达地区企业的要求，为其培养专门技术人才"⟩
theorem rule_e5cc2164df2d_18 (e : Evidence) (cs : List Claim) :
    review check_e5cc2164df2d_18 e cs = .matchesText ↔ applies check_e5cc2164df2d_18 e cs :=
  matches_iff check_e5cc2164df2d_18 e cs
example : tests check_e5cc2164df2d_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南宁市水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4
原文节选
第二十三条（节选）　鼓励天然养殖，减少水体污染。
政策表述与事项
-/
def check_1577178cee66_23 : Rule := ⟨"", [.encourage], .none, "天然养殖，减少水体污染"⟩
theorem rule_1577178cee66_23 (e : Evidence) (cs : List Claim) :
    review check_1577178cee66_23 e cs = .matchesText ↔ applies check_1577178cee66_23 e cs :=
  matches_iff check_1577178cee66_23 e cs
example : tests check_1577178cee66_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第十九条（节选）　倡导国家机关、企事业单位和其他组织组织本单位人员开展工间（前）操和业余健身活动。
政策表述与事项
-/
def check_5c3f6b84805c_19 : Rule := ⟨"", [.advocate], .none, "国家机关、企事业单位和其他组织组织本单位人员开展工间（前）操和业余健身活动"⟩
theorem rule_5c3f6b84805c_19 (e : Evidence) (cs : List Claim) :
    review check_5c3f6b84805c_19 e cs = .matchesText ↔ applies check_5c3f6b84805c_19 e cs :=
  matches_iff check_5c3f6b84805c_19 e cs
example : tests check_5c3f6b84805c_19 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文节选
第二十九条（节选）　鼓励有条件的生活垃圾分类投放管理责任人招聘、招募培训教员、指导（督导）员、志愿者参与生活垃圾分类管理活动，进行生活垃圾分类宣传教育，对生活垃圾分类投放情况进行检查，对违反规定投放和收集生活垃圾的行为进行劝阻、纠正。
政策表述与资格
-/
def check_6a263c1c4962_29 : Rule := ⟨"", [.encourage], .qualification "有条件的", "生活垃圾分类投放管理责任人招聘、招募培训教员、指导（督导）员、志愿者参与生活垃圾分类管理活动，进行生活垃圾分类宣传教育，对生活垃圾分类投放情况进行检查，对违反规定投放和收集生活垃圾的行为进行劝阻、纠正"⟩
theorem rule_6a263c1c4962_29 (e : Evidence) (cs : List Claim) :
    review check_6a263c1c4962_29 e cs = .matchesText ↔ applies check_6a263c1c4962_29 e cs :=
  matches_iff check_6a263c1c4962_29 e cs
example : tests check_6a263c1c4962_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文节选
第三十二条（节选）　鼓励单位和个人使用可循环利用物品，减少使用或者不使用一次性消费用品；
政策表述与事项
-/
def check_6a263c1c4962_32 : Rule := ⟨"", [.encourage], .none, "单位和个人使用可循环利用物品，减少使用或者不使用一次性消费用品"⟩
theorem rule_6a263c1c4962_32 (e : Evidence) (cs : List Claim) :
    review check_6a263c1c4962_32 e cs = .matchesText ↔ applies check_6a263c1c4962_32 e cs :=
  matches_iff check_6a263c1c4962_32 e cs
example : tests check_6a263c1c4962_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文节选
第三十九条（节选）　鼓励和支持生活垃圾源头减量、分类处置的科技创新和先进技术、工艺的研究开发、转化应用，提高生活垃圾源头减量和分类处置的科技水平。
政策表述与事项
-/
def check_6a263c1c4962_39 : Rule := ⟨"", [.encourage, .support], .none, "生活垃圾源头减量、分类处置的科技创新和先进技术、工艺的研究开发、转化应用，提高生活垃圾源头减量和分类处置的科技水平"⟩
theorem rule_6a263c1c4962_39 (e : Evidence) (cs : List Claim) :
    review check_6a263c1c4962_39 e cs = .matchesText ↔ applies check_6a263c1c4962_39 e cs :=
  matches_iff check_6a263c1c4962_39 e cs
example : tests check_6a263c1c4962_39 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文节选
第二十五条（节选）　倡导电动自行车驾驶人佩戴安全头盔。
政策表述与事项
-/
def check_35a80e532b79_25 : Rule := ⟨"", [.advocate], .none, "电动自行车驾驶人佩戴安全头盔"⟩
theorem rule_35a80e532b79_25 (e : Evidence) (cs : List Claim) :
    review check_35a80e532b79_25 e cs = .matchesText ↔ applies check_35a80e532b79_25 e cs :=
  matches_iff check_35a80e532b79_25 e cs
example : tests check_35a80e532b79_25 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南宁市科技创新促进规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1f6f385814
原文节选
第十七条（节选）　市人民政府鼓励和支持企业面向东盟开展数字经济、智慧城市、人工智能、电子商务、大数据、数字化转型、卫星遥感、网络和数据安全等领域科技研发、应用示范和跨境技术合作，推进中国—东盟信息港南宁核心基地建设，完善信息基础设施，培育智能经济、共享经济、平台经济等新兴业态。
政策表述与事项
-/
def check_2148dbf131d9_17 : Rule := ⟨"市人民政府", [.encourage, .support], .none, "企业面向东盟开展数字经济、智慧城市、人工智能、电子商务、大数据、数字化转型、卫星遥感、网络和数据安全等领域科技研发、应用示范和跨境技术合作，推进中国—东盟信息港南宁核心基地建设，完善信息基础设施，培育智能经济、共享经济、平台经济等新兴业态"⟩
theorem rule_2148dbf131d9_17 (e : Evidence) (cs : List Claim) :
    review check_2148dbf131d9_17 e cs = .matchesText ↔ applies check_2148dbf131d9_17 e cs :=
  matches_iff check_2148dbf131d9_17 e cs
example : tests check_2148dbf131d9_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文节选
第四条（节选）　鼓励公民向公安机关交通管理部门举报道路交通违法行为。
政策表述与事项
-/
def check_c0ea741b3101_4 : Rule := ⟨"", [.encourage], .none, "公民向公安机关交通管理部门举报道路交通违法行为"⟩
theorem rule_c0ea741b3101_4 (e : Evidence) (cs : List Claim) :
    review check_c0ea741b3101_4 e cs = .matchesText ↔ applies check_c0ea741b3101_4 e cs :=
  matches_iff check_c0ea741b3101_4 e cs
example : tests check_c0ea741b3101_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南宁横州市茉莉花保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e03b3547d05bb
原文节选
第十条（节选）　鼓励、支持茉莉花行业协会开展相关活动，规范行业行为，推动行业自律和品牌建设。
政策表述与事项
-/
def check_849bde8cc364_10 : Rule := ⟨"", [.encourage, .support], .none, "茉莉花行业协会开展相关活动，规范行业行为，推动行业自律和品牌建设"⟩
theorem rule_849bde8cc364_10 (e : Evidence) (cs : List Claim) :
    review check_849bde8cc364_10 e cs = .matchesText ↔ applies check_849bde8cc364_10 e cs :=
  matches_iff check_849bde8cc364_10 e cs
example : tests check_849bde8cc364_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南宁横州市茉莉花保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e03b3547d05bb
原文节选
第二十一条（节选）　鼓励、支持茉莉花种植、生产加工、经营者与科研机构、高等院校联合建立科技创新与成果转化机制，开展良种选育、先进栽培、产品深加工等技术的研发和推广。
政策表述与事项
-/
def check_849bde8cc364_21 : Rule := ⟨"", [.encourage, .support], .none, "茉莉花种植、生产加工、经营者与科研机构、高等院校联合建立科技创新与成果转化机制，开展良种选育、先进栽培、产品深加工等技术的研发和推广"⟩
theorem rule_849bde8cc364_21 (e : Evidence) (cs : List Claim) :
    review check_849bde8cc364_21 e cs = .matchesText ↔ applies check_849bde8cc364_21 e cs :=
  matches_iff check_849bde8cc364_21 e cs
example : tests check_849bde8cc364_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南宁横州市茉莉花保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e03b3547d05bb
原文节选
第三十八条（节选）　鼓励传承创新茉莉花茶传统制作技艺、茉莉花复合栽培系统等非物质文化遗产、重要农业文化遗产，对列入非物质文化遗产、重要农业文化遗产名录的项目或者传承人给予保护、奖励。
政策表述与事项
-/
def check_849bde8cc364_38 : Rule := ⟨"", [.encourage], .none, "传承创新茉莉花茶传统制作技艺、茉莉花复合栽培系统等非物质文化遗产、重要农业文化遗产，对列入非物质文化遗产、重要农业文化遗产名录的项目或者传承人给予保护、奖励"⟩
theorem rule_849bde8cc364_38 (e : Evidence) (cs : List Claim) :
    review check_849bde8cc364_38 e cs = .matchesText ↔ applies check_849bde8cc364_38 e cs :=
  matches_iff check_849bde8cc364_38 e cs
example : tests check_849bde8cc364_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
