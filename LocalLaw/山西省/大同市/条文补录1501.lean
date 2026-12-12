import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《云冈石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d
原文节选
第六条（节选）　鼓励通过捐赠等方式设立云冈石窟保护社会基金。
鼓励事项
-/
def check_200a2db448db_6 : Rule := ⟨.encourage, "", none, "通过捐赠等方式设立云冈石窟保护社会基金"⟩
theorem rule_200a2db448db_6 (e : Evidence) (c : Claim) :
    review check_200a2db448db_6 e c = .matchesText ↔ applies check_200a2db448db_6 e c :=
  matches_iff check_200a2db448db_6 e c
example : tests check_200a2db448db_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大同土林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773c9d776e468e
原文节选
第二十三条（节选）　鼓励、支持公民、法人或者其他组织参与大同土林的保护和利用工作。
鼓励与支持事项
-/
def check_441f4910760c_23 : Rule := ⟨.both, "", none, "公民、法人或者其他组织参与大同土林的保护和利用工作"⟩
theorem rule_441f4910760c_23 (e : Evidence) (c : Claim) :
    review check_441f4910760c_23 e c = .matchesText ↔ applies check_441f4910760c_23 e c :=
  matches_iff check_441f4910760c_23 e c
example : tests check_441f4910760c_23 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大同市促进博物馆发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5b563d63379e
原文节选
第九条（节选）　鼓励利用公共场馆、闲置厂区厂房、历史建筑等空间为非国有博物馆提供馆舍。
鼓励事项
-/
def check_40e50f5f2d1b_9 : Rule := ⟨.encourage, "", none, "利用公共场馆、闲置厂区厂房、历史建筑等空间为非国有博物馆提供馆舍"⟩
theorem rule_40e50f5f2d1b_9 (e : Evidence) (c : Claim) :
    review check_40e50f5f2d1b_9 e c = .matchesText ↔ applies check_40e50f5f2d1b_9 e c :=
  matches_iff check_40e50f5f2d1b_9 e c
example : tests check_40e50f5f2d1b_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大同市促进博物馆发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5b563d63379e
原文节选
第二十四条（节选）　鼓励条件成熟的博物馆积极申报创建国家级旅游景区。
鼓励事项
-/
def check_40e50f5f2d1b_24 : Rule := ⟨.encourage, "", none, "条件成熟的博物馆积极申报创建国家级旅游景区"⟩
theorem rule_40e50f5f2d1b_24 (e : Evidence) (c : Claim) :
    review check_40e50f5f2d1b_24 e c = .matchesText ↔ applies check_40e50f5f2d1b_24 e c :=
  matches_iff check_40e50f5f2d1b_24 e c
example : tests check_40e50f5f2d1b_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大同市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a
原文节选
第三十条（节选）　鼓励优先购买再生资源利用产品。
鼓励事项
-/
def check_b32ac3500a45_30 : Rule := ⟨.encourage, "", none, "优先购买再生资源利用产品"⟩
theorem rule_b32ac3500a45_30 (e : Evidence) (c : Claim) :
    review check_b32ac3500a45_30 e c = .matchesText ↔ applies check_b32ac3500a45_30 e c :=
  matches_iff check_b32ac3500a45_30 e c
example : tests check_b32ac3500a45_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第五条（节选）　鼓励国内外投资者投资建设城市供热设施和从事城市供热生产经营活动。
鼓励事项
-/
def check_972a537b5bc5_5 : Rule := ⟨.encourage, "", none, "国内外投资者投资建设城市供热设施和从事城市供热生产经营活动"⟩
theorem rule_972a537b5bc5_5 (e : Evidence) (c : Claim) :
    review check_972a537b5bc5_5 e c = .matchesText ↔ applies check_972a537b5bc5_5 e c :=
  matches_iff check_972a537b5bc5_5 e c
example : tests check_972a537b5bc5_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大同市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
原文节选
第十五条（节选）　鼓励建设露天林荫停车场。
鼓励事项
-/
def check_5b060620975d_15 : Rule := ⟨.encourage, "", none, "建设露天林荫停车场"⟩
theorem rule_5b060620975d_15 (e : Evidence) (c : Claim) :
    review check_5b060620975d_15 e c = .matchesText ↔ applies check_5b060620975d_15 e c :=
  matches_iff check_5b060620975d_15 e c
example : tests check_5b060620975d_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大同市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019407389e4b272b
原文节选
第二十五条（节选）　鼓励污水处理再生利用。
鼓励事项
-/
def check_81893798a640_25 : Rule := ⟨.encourage, "", none, "污水处理再生利用"⟩
theorem rule_81893798a640_25 (e : Evidence) (c : Claim) :
    review check_81893798a640_25 e c = .matchesText ↔ applies check_81893798a640_25 e c :=
  matches_iff check_81893798a640_25 e c
example : tests check_81893798a640_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文节选
第三十五条（节选）　鼓励社会资本投资建设公共停车场；
鼓励事项
-/
def check_945a181b61ed_35 : Rule := ⟨.encourage, "", none, "社会资本投资建设公共停车场"⟩
theorem rule_945a181b61ed_35 (e : Evidence) (c : Claim) :
    review check_945a181b61ed_35 e c = .matchesText ↔ applies check_945a181b61ed_35 e c :=
  matches_iff check_945a181b61ed_35 e c
example : tests check_945a181b61ed_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
原文节选
第三十八条（节选）　鼓励临时性房屋建筑和农民自建自用住宅建筑采用节能措施。
鼓励事项
-/
def check_f8c9cf8043e2_38 : Rule := ⟨.encourage, "", none, "临时性房屋建筑和农民自建自用住宅建筑采用节能措施"⟩
theorem rule_f8c9cf8043e2_38 (e : Evidence) (c : Claim) :
    review check_f8c9cf8043e2_38 e c = .matchesText ↔ applies check_f8c9cf8043e2_38 e c :=
  matches_iff check_f8c9cf8043e2_38 e c
example : tests check_f8c9cf8043e2_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大同市散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288da0da4408
原文节选
第十一条（节选）　鼓励企业在预拌混凝土的生产过程中使用粉煤灰、钢渣、矿渣等工业固体废弃物。
鼓励事项
-/
def check_7eb7bb3d4109_11 : Rule := ⟨.encourage, "", none, "企业在预拌混凝土的生产过程中使用粉煤灰、钢渣、矿渣等工业固体废弃物"⟩
theorem rule_7eb7bb3d4109_11 (e : Evidence) (c : Claim) :
    review check_7eb7bb3d4109_11 e c = .matchesText ↔ applies check_7eb7bb3d4109_11 e c :=
  matches_iff check_7eb7bb3d4109_11 e c
example : tests check_7eb7bb3d4109_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大同市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768e7c24b31daf
原文节选
第十六条（节选）　鼓励机关、企业事业单位、团体和其他组织对单位职工、会员的文明行为进行表彰奖励。
鼓励事项
-/
def check_bfb042dda410_16 : Rule := ⟨.encourage, "", none, "机关、企业事业单位、团体和其他组织对单位职工、会员的文明行为进行表彰奖励"⟩
theorem rule_bfb042dda410_16 (e : Evidence) (c : Claim) :
    review check_bfb042dda410_16 e c = .matchesText ↔ applies check_bfb042dda410_16 e c :=
  matches_iff check_bfb042dda410_16 e c
example : tests check_bfb042dda410_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第十二条（节选）　鼓励城镇和乡村居民依法从事餐饮、民宿、土特产等旅游经营。
鼓励事项
-/
def check_6749ea80942f_12 : Rule := ⟨.encourage, "", none, "城镇和乡村居民依法从事餐饮、民宿、土特产等旅游经营"⟩
theorem rule_6749ea80942f_12 (e : Evidence) (c : Claim) :
    review check_6749ea80942f_12 e c = .matchesText ↔ applies check_6749ea80942f_12 e c :=
  matches_iff check_6749ea80942f_12 e c
example : tests check_6749ea80942f_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大同市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b680a006bf8
原文节选
第二十七条（节选）　鼓励、支持机关、团体、企业事业单位以及其他组织开展数字档案室建设。
鼓励与支持事项
-/
def check_ce4ce292a7cb_27 : Rule := ⟨.both, "", none, "机关、团体、企业事业单位以及其他组织开展数字档案室建设"⟩
theorem rule_ce4ce292a7cb_27 (e : Evidence) (c : Claim) :
    review check_ce4ce292a7cb_27 e c = .matchesText ↔ applies check_ce4ce292a7cb_27 e c :=
  matches_iff check_ce4ce292a7cb_27 e c
example : tests check_ce4ce292a7cb_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大同市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8
原文节选
第六条（节选）　鼓励、支持水污染防治的科学技术研究和先进适用技术的推广应用。
鼓励与支持事项
-/
def check_e3b261dde8e6_6 : Rule := ⟨.both, "", none, "水污染防治的科学技术研究和先进适用技术的推广应用"⟩
theorem rule_e3b261dde8e6_6 (e : Evidence) (c : Claim) :
    review check_e3b261dde8e6_6 e c = .matchesText ↔ applies check_e3b261dde8e6_6 e c :=
  matches_iff check_e3b261dde8e6_6 e c
example : tests check_e3b261dde8e6_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大同市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8
原文节选
第三十五条（节选）　鼓励再生水、雨水用于河渠补水。
鼓励事项
-/
def check_e3b261dde8e6_35 : Rule := ⟨.encourage, "", none, "再生水、雨水用于河渠补水"⟩
theorem rule_e3b261dde8e6_35 (e : Evidence) (c : Claim) :
    review check_e3b261dde8e6_35 e c = .matchesText ↔ applies check_e3b261dde8e6_35 e c :=
  matches_iff check_e3b261dde8e6_35 e c
example : tests check_e3b261dde8e6_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大同市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bec2b37490b8f
原文节选
第六条（节选）　鼓励单位和个人依法通过捐赠、资助、志愿服务等方式参与湿地保护活动。
鼓励事项
-/
def check_cf50ac249548_6 : Rule := ⟨.encourage, "", none, "单位和个人依法通过捐赠、资助、志愿服务等方式参与湿地保护活动"⟩
theorem rule_cf50ac249548_6 (e : Evidence) (c : Claim) :
    review check_cf50ac249548_6 e c = .matchesText ↔ applies check_cf50ac249548_6 e c :=
  matches_iff check_cf50ac249548_6 e c
example : tests check_cf50ac249548_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第三条（节选）　鼓励机关、企事业单位和其他组织推行物业管理。
鼓励事项
-/
def check_e3545483c009_3 : Rule := ⟨.encourage, "", none, "机关、企事业单位和其他组织推行物业管理"⟩
theorem rule_e3545483c009_3 (e : Evidence) (c : Claim) :
    review check_e3545483c009_3 e c = .matchesText ↔ applies check_e3545483c009_3 e c :=
  matches_iff check_e3545483c009_3 e c
example : tests check_e3545483c009_3 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大同市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812
原文节选
第十四条（节选）　鼓励社会资本参与本市可回收物收集、运输、处理设施建设。
鼓励事项
-/
def check_08e395906c66_14 : Rule := ⟨.encourage, "", none, "社会资本参与本市可回收物收集、运输、处理设施建设"⟩
theorem rule_08e395906c66_14 (e : Evidence) (c : Claim) :
    review check_08e395906c66_14 e c = .matchesText ↔ applies check_08e395906c66_14 e c :=
  matches_iff check_08e395906c66_14 e c
example : tests check_08e395906c66_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大同市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59
原文节选
第二十五条（节选）　鼓励电动自行车所有人投保第三者责任保险、人身伤害保险和财产损失保险。
鼓励事项
-/
def check_e5991f501558_25 : Rule := ⟨.encourage, "", none, "电动自行车所有人投保第三者责任保险、人身伤害保险和财产损失保险"⟩
theorem rule_e5991f501558_25 (e : Evidence) (c : Claim) :
    review check_e5991f501558_25 e c = .matchesText ↔ applies check_e5991f501558_25 e c :=
  matches_iff check_e5991f501558_25 e c
example : tests check_e5991f501558_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《大同市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
原文节选
第五条（节选）　鼓励居民住宅小区和学校、幼儿园、机场、车站、医院、商场、体育场馆、展览馆、公园等公众聚集场所的电梯使用单位投保电梯安全责任保险。
鼓励事项
-/
def check_939d1fcd30ea_5 : Rule := ⟨.encourage, "", none, "居民住宅小区和学校、幼儿园、机场、车站、医院、商场、体育场馆、展览馆、公园等公众聚集场所的电梯使用单位投保电梯安全责任保险"⟩
theorem rule_939d1fcd30ea_5 (e : Evidence) (c : Claim) :
    review check_939d1fcd30ea_5 e c = .matchesText ↔ applies check_939d1fcd30ea_5 e c :=
  matches_iff check_939d1fcd30ea_5 e c
example : tests check_939d1fcd30ea_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
