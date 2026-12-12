import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第九条（节选）　鼓励和支持志愿者组织和志愿者开展旅游咨询、文明引导、游览讲解、秩序维持、应急救援等公益服务。
鼓励与支持事项
-/
def check_6d8022041311_9 : Rule := ⟨.both, "", none, "志愿者组织和志愿者开展旅游咨询、文明引导、游览讲解、秩序维持、应急救援等公益服务"⟩
theorem rule_6d8022041311_9 (e : Evidence) (c : Claim) :
    review check_6d8022041311_9 e c = .matchesText ↔ applies check_6d8022041311_9 e c :=
  matches_iff check_6d8022041311_9 e c
example : tests check_6d8022041311_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第十四条（节选）　鼓励依法利用存量集体建设用地和闲置农房发展休闲农业和乡村旅游产业。
鼓励事项
-/
def check_6d8022041311_14 : Rule := ⟨.encourage, "", none, "依法利用存量集体建设用地和闲置农房发展休闲农业和乡村旅游产业"⟩
theorem rule_6d8022041311_14 (e : Evidence) (c : Claim) :
    review check_6d8022041311_14 e c = .matchesText ↔ applies check_6d8022041311_14 e c :=
  matches_iff check_6d8022041311_14 e c
example : tests check_6d8022041311_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第十六条（节选）　鼓励停车设施经营者或者管理者配套建设停车（寻车）导视系统。
鼓励事项
-/
def check_6d8022041311_16 : Rule := ⟨.encourage, "", none, "停车设施经营者或者管理者配套建设停车（寻车）导视系统"⟩
theorem rule_6d8022041311_16 (e : Evidence) (c : Claim) :
    review check_6d8022041311_16 e c = .matchesText ↔ applies check_6d8022041311_16 e c :=
  matches_iff check_6d8022041311_16 e c
example : tests check_6d8022041311_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第二十五条（节选）　鼓励和支持机关、企业事业单位、社会团体以及其他社会组织利用红色旅游资源开展爱国主义和革命传统教育活动。
鼓励与支持事项
-/
def check_6d8022041311_25 : Rule := ⟨.both, "", none, "机关、企业事业单位、社会团体以及其他社会组织利用红色旅游资源开展爱国主义和革命传统教育活动"⟩
theorem rule_6d8022041311_25 (e : Evidence) (c : Claim) :
    review check_6d8022041311_25 e c = .matchesText ↔ applies check_6d8022041311_25 e c :=
  matches_iff check_6d8022041311_25 e c
example : tests check_6d8022041311_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《日照市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b
原文节选
第二十二条（节选）　鼓励有条件的中医医疗机构开展社区和居家中医药健康养老服务。
鼓励事项
-/
def check_3d1a6aedcaf1_22 : Rule := ⟨.encourage, "", some "有条件的", "中医医疗机构开展社区和居家中医药健康养老服务"⟩
theorem rule_3d1a6aedcaf1_22 (e : Evidence) (c : Claim) :
    review check_3d1a6aedcaf1_22 e c = .matchesText ↔ applies check_3d1a6aedcaf1_22 e c :=
  matches_iff check_3d1a6aedcaf1_22 e c
example : tests check_3d1a6aedcaf1_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《日照市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b
原文节选
第二十四条（节选）　支持开展有益于老年人身心健康的文化体育活动。
支持事项
-/
def check_3d1a6aedcaf1_24 : Rule := ⟨.support, "", none, "开展有益于老年人身心健康的文化体育活动"⟩
theorem rule_3d1a6aedcaf1_24 (e : Evidence) (c : Claim) :
    review check_3d1a6aedcaf1_24 e c = .matchesText ↔ applies check_3d1a6aedcaf1_24 e c :=
  matches_iff check_3d1a6aedcaf1_24 e c
example : tests check_3d1a6aedcaf1_24 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《日照市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b
原文节选
第三十三条（节选）　支持养老机构设立老年医院、康复医疗中心、护理中心等医疗机构或者在其内部设置门诊部、医务室、护理站等医疗卫生服务场所。
支持事项
-/
def check_3d1a6aedcaf1_33 : Rule := ⟨.support, "", none, "养老机构设立老年医院、康复医疗中心、护理中心等医疗机构或者在其内部设置门诊部、医务室、护理站等医疗卫生服务场所"⟩
theorem rule_3d1a6aedcaf1_33 (e : Evidence) (c : Claim) :
    review check_3d1a6aedcaf1_33 e c = .matchesText ↔ applies check_3d1a6aedcaf1_33 e c :=
  matches_iff check_3d1a6aedcaf1_33 e c
example : tests check_3d1a6aedcaf1_33 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《日照市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b
原文节选
第三十四条（节选）　鼓励中医医师在养老机构提供保健咨询和调理养生服务。
鼓励事项
-/
def check_3d1a6aedcaf1_34 : Rule := ⟨.encourage, "", none, "中医医师在养老机构提供保健咨询和调理养生服务"⟩
theorem rule_3d1a6aedcaf1_34 (e : Evidence) (c : Claim) :
    review check_3d1a6aedcaf1_34 e c = .matchesText ↔ applies check_3d1a6aedcaf1_34 e c :=
  matches_iff check_3d1a6aedcaf1_34 e c
example : tests check_3d1a6aedcaf1_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文节选
第二十二条（节选）　鼓励使用纳入国家、省公布的低挥发性有机物含量产品目录的产品。
鼓励事项
-/
def check_0246cfbb068a_22 : Rule := ⟨.encourage, "", none, "使用纳入国家、省公布的低挥发性有机物含量产品目录的产品"⟩
theorem rule_0246cfbb068a_22 (e : Evidence) (c : Claim) :
    review check_0246cfbb068a_22 e c = .matchesText ↔ applies check_0246cfbb068a_22 e c :=
  matches_iff check_0246cfbb068a_22 e c
example : tests check_0246cfbb068a_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文节选
第八条（节选）　鼓励、支持茶行业社会组织以及企业制定严于国家、行业、地方标准的团体标准、企业标准。
鼓励与支持事项
-/
def check_c8919a5c769c_8 : Rule := ⟨.both, "", none, "茶行业社会组织以及企业制定严于国家、行业、地方标准的团体标准、企业标准"⟩
theorem rule_c8919a5c769c_8 (e : Evidence) (c : Claim) :
    review check_c8919a5c769c_8 e c = .matchesText ↔ applies check_c8919a5c769c_8 e c :=
  matches_iff check_c8919a5c769c_8 e c
example : tests check_c8919a5c769c_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第五条（节选）　鼓励对违法停车、违法从事停车经营、擅自设置障碍物等行为进行举报。
鼓励事项
-/
def check_59751a7ced43_5 : Rule := ⟨.encourage, "", none, "对违法停车、违法从事停车经营、擅自设置障碍物等行为进行举报"⟩
theorem rule_59751a7ced43_5 (e : Evidence) (c : Claim) :
    review check_59751a7ced43_5 e c = .matchesText ↔ applies check_59751a7ced43_5 e c :=
  matches_iff check_59751a7ced43_5 e c
example : tests check_59751a7ced43_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第二十九条（节选）　鼓励对社会开放的专用停车场将停车数据信息接入全市统一的智慧停车管理平台。
鼓励事项
-/
def check_59751a7ced43_29 : Rule := ⟨.encourage, "", none, "对社会开放的专用停车场将停车数据信息接入全市统一的智慧停车管理平台"⟩
theorem rule_59751a7ced43_29 (e : Evidence) (c : Claim) :
    review check_59751a7ced43_29 e c = .matchesText ↔ applies check_59751a7ced43_29 e c :=
  matches_iff check_59751a7ced43_29 e c
example : tests check_59751a7ced43_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第四十条（节选）　鼓励社会力量建立海上搜救应急队伍、参与海上搜救应急行动。
鼓励事项
-/
def check_7d936bc43c44_40 : Rule := ⟨.encourage, "", none, "社会力量建立海上搜救应急队伍、参与海上搜救应急行动"⟩
theorem rule_7d936bc43c44_40 (e : Evidence) (c : Claim) :
    review check_7d936bc43c44_40 e c = .matchesText ↔ applies check_7d936bc43c44_40 e c :=
  matches_iff check_7d936bc43c44_40 e c
example : tests check_7d936bc43c44_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第四十五条（节选）　鼓励发展离岸式水产养殖和海陆接力式水产养殖。
鼓励事项
-/
def check_12cac828da32_45 : Rule := ⟨.encourage, "", none, "发展离岸式水产养殖和海陆接力式水产养殖"⟩
theorem rule_12cac828da32_45 (e : Evidence) (c : Claim) :
    review check_12cac828da32_45 e c = .matchesText ↔ applies check_12cac828da32_45 e c :=
  matches_iff check_12cac828da32_45 e c
example : tests check_12cac828da32_45 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《日照市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
原文节选
第十六条（节选）　鼓励社会资本通过自主投资、与政府合作等方式参与海洋牧场建设；
鼓励事项
-/
def check_8be92b1744b7_16 : Rule := ⟨.encourage, "", none, "社会资本通过自主投资、与政府合作等方式参与海洋牧场建设"⟩
theorem rule_8be92b1744b7_16 (e : Evidence) (c : Claim) :
    review check_8be92b1744b7_16 e c = .matchesText ↔ applies check_8be92b1744b7_16 e c :=
  matches_iff check_8be92b1744b7_16 e c
example : tests check_8be92b1744b7_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《日照市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
原文节选
第十七条（节选）　鼓励海洋牧场经营人拓展海洋牧场功能,建设生产、观光、垂钓、餐饮、娱乐、文化、科普等多元融合发展的现代化海洋牧场。
鼓励事项
-/
def check_8be92b1744b7_17 : Rule := ⟨.encourage, "", none, "海洋牧场经营人拓展海洋牧场功能,建设生产、观光、垂钓、餐饮、娱乐、文化、科普等多元融合发展的现代化海洋牧场"⟩
theorem rule_8be92b1744b7_17 (e : Evidence) (c : Claim) :
    review check_8be92b1744b7_17 e c = .matchesText ↔ applies check_8be92b1744b7_17 e c :=
  matches_iff check_8be92b1744b7_17 e c
example : tests check_8be92b1744b7_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文节选
第二十六条（节选）　鼓励社会组织、学校和个人开展旧家电、衣物、书籍等生活用品的捐赠、交换以及其他资源循环利用的活动。
鼓励事项
-/
def check_39147acbc030_26 : Rule := ⟨.encourage, "", none, "社会组织、学校和个人开展旧家电、衣物、书籍等生活用品的捐赠、交换以及其他资源循环利用的活动"⟩
theorem rule_39147acbc030_26 (e : Evidence) (c : Claim) :
    review check_39147acbc030_26 e c = .matchesText ↔ applies check_39147acbc030_26 e c :=
  matches_iff check_39147acbc030_26 e c
example : tests check_39147acbc030_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
原文节选
第二十八条（节选）　鼓励已经硬化的停车场改造为生态停车场。
鼓励事项
-/
def check_1fb9812f3fb9_28 : Rule := ⟨.encourage, "", none, "已经硬化的停车场改造为生态停车场"⟩
theorem rule_1fb9812f3fb9_28 (e : Evidence) (c : Claim) :
    review check_1fb9812f3fb9_28 e c = .matchesText ↔ applies check_1fb9812f3fb9_28 e c :=
  matches_iff check_1fb9812f3fb9_28 e c
example : tests check_1fb9812f3fb9_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
