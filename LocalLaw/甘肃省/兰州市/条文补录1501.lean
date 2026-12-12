import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《兰州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4ea110935b0
原文节选
第十七条（节选）　鼓励吸烟者停止吸烟一天。
鼓励事项
-/
def check_0910a5af7287_17 : Rule := ⟨.encourage, "", none, "吸烟者停止吸烟一天"⟩
theorem rule_0910a5af7287_17 (e : Evidence) (c : Claim) :
    review check_0910a5af7287_17 e c = .matchesText ↔ applies check_0910a5af7287_17 e c :=
  matches_iff check_0910a5af7287_17 e c
example : tests check_0910a5af7287_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
原文节选
第八条（节选）　支持和鼓励民间犬只救助机构和爱犬人士依法从事犬只救助活动。
鼓励与支持事项
-/
def check_f2baaa8d7e87_8 : Rule := ⟨.both, "", none, "民间犬只救助机构和爱犬人士依法从事犬只救助活动"⟩
theorem rule_f2baaa8d7e87_8 (e : Evidence) (c : Claim) :
    review check_f2baaa8d7e87_8 e c = .matchesText ↔ applies check_f2baaa8d7e87_8 e c :=
  matches_iff check_f2baaa8d7e87_8 e c
example : tests check_f2baaa8d7e87_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第三十七条（节选）　鼓励发展医疗卫生机构与养老机构之间的相互服务转介、医师多点执业、会诊、医疗培训指导等合作机制。
鼓励事项
-/
def check_e0f019f0edb5_37 : Rule := ⟨.encourage, "", none, "发展医疗卫生机构与养老机构之间的相互服务转介、医师多点执业、会诊、医疗培训指导等合作机制"⟩
theorem rule_e0f019f0edb5_37 (e : Evidence) (c : Claim) :
    review check_e0f019f0edb5_37 e c = .matchesText ↔ applies check_e0f019f0edb5_37 e c :=
  matches_iff check_e0f019f0edb5_37 e c
example : tests check_e0f019f0edb5_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第四十二条（节选）　鼓励有条件的县（区）建立养老护理岗位补贴制度。
鼓励事项
-/
def check_e0f019f0edb5_42 : Rule := ⟨.encourage, "", some "有条件的", "县（区）建立养老护理岗位补贴制度"⟩
theorem rule_e0f019f0edb5_42 (e : Evidence) (c : Claim) :
    review check_e0f019f0edb5_42 e c = .matchesText ↔ applies check_e0f019f0edb5_42 e c :=
  matches_iff check_e0f019f0edb5_42 e c
example : tests check_e0f019f0edb5_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第四十四条（节选）　鼓励支持医疗卫生机构的专业技术人员向养老服务机构流动。
鼓励与支持事项
-/
def check_e0f019f0edb5_44 : Rule := ⟨.both, "", none, "医疗卫生机构的专业技术人员向养老服务机构流动"⟩
theorem rule_e0f019f0edb5_44 (e : Evidence) (c : Claim) :
    review check_e0f019f0edb5_44 e c = .matchesText ↔ applies check_e0f019f0edb5_44 e c :=
  matches_iff check_e0f019f0edb5_44 e c
example : tests check_e0f019f0edb5_44 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第四十八条（节选）　鼓励有条件的地区加大优惠力度。
鼓励事项
-/
def check_e0f019f0edb5_48 : Rule := ⟨.encourage, "", some "有条件的", "地区加大优惠力度"⟩
theorem rule_e0f019f0edb5_48 (e : Evidence) (c : Claim) :
    review check_e0f019f0edb5_48 e c = .matchesText ↔ applies check_e0f019f0edb5_48 e c :=
  matches_iff check_e0f019f0edb5_48 e c
example : tests check_e0f019f0edb5_48 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第五十九条（节选）　鼓励以家庭为单位制定应急预案。
鼓励事项
-/
def check_8329ec8dcfcf_59 : Rule := ⟨.encourage, "", none, "以家庭为单位制定应急预案"⟩
theorem rule_8329ec8dcfcf_59 (e : Evidence) (c : Claim) :
    review check_8329ec8dcfcf_59 e c = .matchesText ↔ applies check_8329ec8dcfcf_59 e c :=
  matches_iff check_8329ec8dcfcf_59 e c
example : tests check_8329ec8dcfcf_59 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文节选
第六条（节选）　鼓励、支持客运出租汽车行业推广使用纯电动、天然气等环保节能车辆和先进技术装备。
鼓励与支持事项
-/
def check_b5f79c8eeb78_6 : Rule := ⟨.both, "", none, "客运出租汽车行业推广使用纯电动、天然气等环保节能车辆和先进技术装备"⟩
theorem rule_b5f79c8eeb78_6 (e : Evidence) (c : Claim) :
    review check_b5f79c8eeb78_6 e c = .matchesText ↔ applies check_b5f79c8eeb78_6 e c :=
  matches_iff check_b5f79c8eeb78_6 e c
example : tests check_b5f79c8eeb78_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文节选
第七条（节选）　鼓励出租汽车行业协会等第三方机构参与客运出租汽车服务质量信誉考核工作。
鼓励事项
-/
def check_b5f79c8eeb78_7 : Rule := ⟨.encourage, "", none, "出租汽车行业协会等第三方机构参与客运出租汽车服务质量信誉考核工作"⟩
theorem rule_b5f79c8eeb78_7 (e : Evidence) (c : Claim) :
    review check_b5f79c8eeb78_7 e c = .matchesText ↔ applies check_b5f79c8eeb78_7 e c :=
  matches_iff check_b5f79c8eeb78_7 e c
example : tests check_b5f79c8eeb78_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第七条（节选）　鼓励公民、法人和其他组织投资市政设施的建设、经营和养护。
鼓励事项
-/
def check_2d08586e9de8_7 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织投资市政设施的建设、经营和养护"⟩
theorem rule_2d08586e9de8_7 (e : Evidence) (c : Claim) :
    review check_2d08586e9de8_7 e c = .matchesText ↔ applies check_2d08586e9de8_7 e c :=
  matches_iff check_2d08586e9de8_7 e c
example : tests check_2d08586e9de8_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第二十一条（节选）　鼓励市政设施维护管理机构或者养护维修单位购买市政设施公众责任险。
鼓励事项
-/
def check_2d08586e9de8_21 : Rule := ⟨.encourage, "", none, "市政设施维护管理机构或者养护维修单位购买市政设施公众责任险"⟩
theorem rule_2d08586e9de8_21 (e : Evidence) (c : Claim) :
    review check_2d08586e9de8_21 e c = .matchesText ↔ applies check_2d08586e9de8_21 e c :=
  matches_iff check_2d08586e9de8_21 e c
example : tests check_2d08586e9de8_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第三十七条（节选）　鼓励、支持单位和个人依法参加扶贫、济困、助学、助医、赈灾等公益慈善活动。
鼓励与支持事项
-/
def check_24ab4220355f_37 : Rule := ⟨.both, "", none, "单位和个人依法参加扶贫、济困、助学、助医、赈灾等公益慈善活动"⟩
theorem rule_24ab4220355f_37 (e : Evidence) (c : Claim) :
    review check_24ab4220355f_37 e c = .matchesText ↔ applies check_24ab4220355f_37 e c :=
  matches_iff check_24ab4220355f_37 e c
example : tests check_24ab4220355f_37 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03dbb30df764d
原文节选
第九条（节选）　鼓励和支持高排放机动车、非道路移动机械等提前报废。
鼓励与支持事项
-/
def check_cb1297de6897_9 : Rule := ⟨.both, "", none, "高排放机动车、非道路移动机械等提前报废"⟩
theorem rule_cb1297de6897_9 (e : Evidence) (c : Claim) :
    review check_cb1297de6897_9 e c = .matchesText ↔ applies check_cb1297de6897_9 e c :=
  matches_iff check_cb1297de6897_9 e c
example : tests check_cb1297de6897_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第四十四条（节选）　鼓励志愿者、志愿服务组织参与气象灾害防御科普宣传、应急演练和灾害救援等活动。
鼓励事项
-/
def check_dd3e8bf2a08b_44 : Rule := ⟨.encourage, "", none, "志愿者、志愿服务组织参与气象灾害防御科普宣传、应急演练和灾害救援等活动"⟩
theorem rule_dd3e8bf2a08b_44 (e : Evidence) (c : Claim) :
    review check_dd3e8bf2a08b_44 e c = .matchesText ↔ applies check_dd3e8bf2a08b_44 e c :=
  matches_iff check_dd3e8bf2a08b_44 e c
example : tests check_dd3e8bf2a08b_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文节选
第九条（节选）　鼓励志愿者组织和志愿者参与河道保护、宣传教育活动。
鼓励事项
-/
def check_f772148ff8c2_9 : Rule := ⟨.encourage, "", none, "志愿者组织和志愿者参与河道保护、宣传教育活动"⟩
theorem rule_f772148ff8c2_9 (e : Evidence) (c : Claim) :
    review check_f772148ff8c2_9 e c = .matchesText ↔ applies check_f772148ff8c2_9 e c :=
  matches_iff check_f772148ff8c2_9 e c
example : tests check_f772148ff8c2_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市田字型基层治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082
原文节选
第二十三条（节选）　鼓励企业事业单位、社会团体以及其他社会组织依法设立调解组织。
鼓励事项
-/
def check_a6cc13ee45bf_23 : Rule := ⟨.encourage, "", none, "企业事业单位、社会团体以及其他社会组织依法设立调解组织"⟩
theorem rule_a6cc13ee45bf_23 (e : Evidence) (c : Claim) :
    review check_a6cc13ee45bf_23 e c = .matchesText ↔ applies check_a6cc13ee45bf_23 e c :=
  matches_iff check_a6cc13ee45bf_23 e c
example : tests check_a6cc13ee45bf_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市田字型基层治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082
原文节选
第二十九条（节选）　鼓励支持村（居）民建立生活、养老、特困等互助小组。
鼓励与支持事项
-/
def check_a6cc13ee45bf_29 : Rule := ⟨.both, "", none, "村（居）民建立生活、养老、特困等互助小组"⟩
theorem rule_a6cc13ee45bf_29 (e : Evidence) (c : Claim) :
    review check_a6cc13ee45bf_29 e c = .matchesText ↔ applies check_a6cc13ee45bf_29 e c :=
  matches_iff check_a6cc13ee45bf_29 e c
example : tests check_a6cc13ee45bf_29 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第九条（节选）　鼓励国内外组织或者个人在本市设立科学技术进步奖项。
鼓励事项
-/
def check_7e245bdd920b_9 : Rule := ⟨.encourage, "", none, "国内外组织或者个人在本市设立科学技术进步奖项"⟩
theorem rule_7e245bdd920b_9 (e : Evidence) (c : Claim) :
    review check_7e245bdd920b_9 e c = .matchesText ↔ applies check_7e245bdd920b_9 e c :=
  matches_iff check_7e245bdd920b_9 e c
example : tests check_7e245bdd920b_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第二十六条（节选）　鼓励公民、法人和其他组织依法在本市设立科学技术研究开发机构；
鼓励事项
-/
def check_7e245bdd920b_26 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织依法在本市设立科学技术研究开发机构"⟩
theorem rule_7e245bdd920b_26 (e : Evidence) (c : Claim) :
    review check_7e245bdd920b_26 e c = .matchesText ↔ applies check_7e245bdd920b_26 e c :=
  matches_iff check_7e245bdd920b_26 e c
example : tests check_7e245bdd920b_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第三十三条（节选）　鼓励企业经营者按照管理要素、科技人员、技术要素参与分配；
鼓励事项
-/
def check_7e245bdd920b_33 : Rule := ⟨.encourage, "", none, "企业经营者按照管理要素、科技人员、技术要素参与分配"⟩
theorem rule_7e245bdd920b_33 (e : Evidence) (c : Claim) :
    review check_7e245bdd920b_33 e c = .matchesText ↔ applies check_7e245bdd920b_33 e c :=
  matches_iff check_7e245bdd920b_33 e c
example : tests check_7e245bdd920b_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第三十五条（节选）　鼓励高等学校和科学技术研究开发机构选派科学技术人员到基层开展科学技术研究、技术创新和科学技术成果转化活动。
鼓励事项
-/
def check_7e245bdd920b_35 : Rule := ⟨.encourage, "", none, "高等学校和科学技术研究开发机构选派科学技术人员到基层开展科学技术研究、技术创新和科学技术成果转化活动"⟩
theorem rule_7e245bdd920b_35 (e : Evidence) (c : Claim) :
    review check_7e245bdd920b_35 e c = .matchesText ↔ applies check_7e245bdd920b_35 e c :=
  matches_iff check_7e245bdd920b_35 e c
example : tests check_7e245bdd920b_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文节选
第十九条（节选）　鼓励社会资本参与大景区内的生态和文物保护与修复。
鼓励事项
-/
def check_02bf2fd9aeaf_19 : Rule := ⟨.encourage, "", none, "社会资本参与大景区内的生态和文物保护与修复"⟩
theorem rule_02bf2fd9aeaf_19 (e : Evidence) (c : Claim) :
    review check_02bf2fd9aeaf_19 e c = .matchesText ↔ applies check_02bf2fd9aeaf_19 e c :=
  matches_iff check_02bf2fd9aeaf_19 e c
example : tests check_02bf2fd9aeaf_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文节选
第三十四条（节选）　鼓励和支持文化、餐饮、旅游等经营者对黄河文化集中展示展演。
鼓励与支持事项
-/
def check_02bf2fd9aeaf_34 : Rule := ⟨.both, "", none, "文化、餐饮、旅游等经营者对黄河文化集中展示展演"⟩
theorem rule_02bf2fd9aeaf_34 (e : Evidence) (c : Claim) :
    review check_02bf2fd9aeaf_34 e c = .matchesText ↔ applies check_02bf2fd9aeaf_34 e c :=
  matches_iff check_02bf2fd9aeaf_34 e c
example : tests check_02bf2fd9aeaf_34 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第十三条（节选）　鼓励、支持符合相关标准的农产品种植养殖基地申报、创建兰州牛肉拉面原材料种植养殖示范基地。
鼓励与支持事项
-/
def check_738d7c8bed5c_13 : Rule := ⟨.both, "", none, "符合相关标准的农产品种植养殖基地申报、创建兰州牛肉拉面原材料种植养殖示范基地"⟩
theorem rule_738d7c8bed5c_13 (e : Evidence) (c : Claim) :
    review check_738d7c8bed5c_13 e c = .matchesText ↔ applies check_738d7c8bed5c_13 e c :=
  matches_iff check_738d7c8bed5c_13 e c
example : tests check_738d7c8bed5c_13 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《兰州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128073e70490a
原文节选
第十八条（节选）　鼓励具有高级职称的专业技术人员、高级管理人员以及留学回国人员到开发区创业。
鼓励事项
-/
def check_b0d80e4bd7f5_18 : Rule := ⟨.encourage, "", none, "具有高级职称的专业技术人员、高级管理人员以及留学回国人员到开发区创业"⟩
theorem rule_b0d80e4bd7f5_18 (e : Evidence) (c : Claim) :
    review check_b0d80e4bd7f5_18 e c = .matchesText ↔ applies check_b0d80e4bd7f5_18 e c :=
  matches_iff check_b0d80e4bd7f5_18 e c
example : tests check_b0d80e4bd7f5_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《兰州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7795537fe
原文节选
第三十条（节选）　鼓励国内外组织和个人在高新区投资建设城市基础设施。
鼓励事项
-/
def check_946244cafcce_30 : Rule := ⟨.encourage, "", none, "国内外组织和个人在高新区投资建设城市基础设施"⟩
theorem rule_946244cafcce_30 (e : Evidence) (c : Claim) :
    review check_946244cafcce_30 e c = .matchesText ↔ applies check_946244cafcce_30 e c :=
  matches_iff check_946244cafcce_30 e c
example : tests check_946244cafcce_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
