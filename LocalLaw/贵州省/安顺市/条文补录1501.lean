import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《安顺市一流旅游城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990977674e5469
原文节选
第二十九条（节选）　鼓励旅游集散中心、旅游者服务中心、旅游驿站、景区、主题公园、旅游酒店、机场、高铁站、高速公路服务区等设立本地旅游特色商品展示、销售区域。
鼓励事项
-/
def check_285f6b16bec4_29 : Rule := ⟨.encourage, "", none, "旅游集散中心、旅游者服务中心、旅游驿站、景区、主题公园、旅游酒店、机场、高铁站、高速公路服务区等设立本地旅游特色商品展示、销售区域"⟩
theorem rule_285f6b16bec4_29 (e : Evidence) (c : Claim) :
    review check_285f6b16bec4_29 e c = .matchesText ↔ applies check_285f6b16bec4_29 e c :=
  matches_iff check_285f6b16bec4_29 e c
example : tests check_285f6b16bec4_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安顺市一流旅游城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990977674e5469
原文节选
第三十七条（节选）　鼓励机关、企事业单位在双休日、法定节假日和旅游高峰期间免费开放自用的停车场和厕所。
鼓励事项
-/
def check_285f6b16bec4_37 : Rule := ⟨.encourage, "", none, "机关、企事业单位在双休日、法定节假日和旅游高峰期间免费开放自用的停车场和厕所"⟩
theorem rule_285f6b16bec4_37 (e : Evidence) (c : Claim) :
    review check_285f6b16bec4_37 e c = .matchesText ↔ applies check_285f6b16bec4_37 e c :=
  matches_iff check_285f6b16bec4_37 e c
example : tests check_285f6b16bec4_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安顺市亚鲁王非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060e3548040bc
原文节选
第七条（节选）　鼓励单位和个人保护和传承亚鲁王非物质文化遗产。
鼓励事项
-/
def check_4ffdf117a502_7 : Rule := ⟨.encourage, "", none, "单位和个人保护和传承亚鲁王非物质文化遗产"⟩
theorem rule_4ffdf117a502_7 (e : Evidence) (c : Claim) :
    review check_4ffdf117a502_7 e c = .matchesText ↔ applies check_4ffdf117a502_7 e c :=
  matches_iff check_4ffdf117a502_7 e c
example : tests check_4ffdf117a502_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安顺市亚鲁王非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060e3548040bc
原文节选
第二十七条（节选）　鼓励、支持图书馆、文化馆、博物馆、科技馆、非遗馆等公共文化机构和专业学术研究机构、高等院校依法开展亚鲁王非物质文化遗产的整理、研究、学术交流和亚鲁王非物质文化遗产代表性项目的宣传、展示活动。
鼓励与支持事项
-/
def check_4ffdf117a502_27 : Rule := ⟨.both, "", none, "图书馆、文化馆、博物馆、科技馆、非遗馆等公共文化机构和专业学术研究机构、高等院校依法开展亚鲁王非物质文化遗产的整理、研究、学术交流和亚鲁王非物质文化遗产代表性项目的宣传、展示活动"⟩
theorem rule_4ffdf117a502_27 (e : Evidence) (c : Claim) :
    review check_4ffdf117a502_27 e c = .matchesText ↔ applies check_4ffdf117a502_27 e c :=
  matches_iff check_4ffdf117a502_27 e c
example : tests check_4ffdf117a502_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安顺市亚鲁王非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060e3548040bc
原文节选
第三十条（节选）　鼓励依法利用亚鲁王非物质文化遗产资源发展旅游业。
鼓励事项
-/
def check_4ffdf117a502_30 : Rule := ⟨.encourage, "", none, "依法利用亚鲁王非物质文化遗产资源发展旅游业"⟩
theorem rule_4ffdf117a502_30 (e : Evidence) (c : Claim) :
    review check_4ffdf117a502_30 e c = .matchesText ↔ applies check_4ffdf117a502_30 e c :=
  matches_iff check_4ffdf117a502_30 e c
example : tests check_4ffdf117a502_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安顺市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154
原文节选
第十二条（节选）　鼓励农村公路沿线配套设置招呼站、交通驿站、旅游观景台（点）、特色产品展示场（馆）等设施。
鼓励事项
-/
def check_561d2a8daa56_12 : Rule := ⟨.encourage, "", none, "农村公路沿线配套设置招呼站、交通驿站、旅游观景台（点）、特色产品展示场（馆）等设施"⟩
theorem rule_561d2a8daa56_12 (e : Evidence) (c : Claim) :
    review check_561d2a8daa56_12 e c = .matchesText ↔ applies check_561d2a8daa56_12 e c :=
  matches_iff check_561d2a8daa56_12 e c
example : tests check_561d2a8daa56_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安顺市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154
原文节选
第二十六条（节选）　鼓励探索多形式、市场化的农村公路养护模式。
鼓励事项
-/
def check_561d2a8daa56_26 : Rule := ⟨.encourage, "", none, "探索多形式、市场化的农村公路养护模式"⟩
theorem rule_561d2a8daa56_26 (e : Evidence) (c : Claim) :
    review check_561d2a8daa56_26 e c = .matchesText ↔ applies check_561d2a8daa56_26 e c :=
  matches_iff check_561d2a8daa56_26 e c
example : tests check_561d2a8daa56_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安顺市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488671caa52ff
原文节选
第二十二条（节选）　鼓励社会资本参与投资建设有节约用水配套设备设施的新建、改建、扩建项目。
鼓励事项
-/
def check_6a007f76af87_22 : Rule := ⟨.encourage, "", none, "社会资本参与投资建设有节约用水配套设备设施的新建、改建、扩建项目"⟩
theorem rule_6a007f76af87_22 (e : Evidence) (c : Claim) :
    review check_6a007f76af87_22 e c = .matchesText ↔ applies check_6a007f76af87_22 e c :=
  matches_iff check_6a007f76af87_22 e c
example : tests check_6a007f76af87_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安顺市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
原文节选
第十八条（节选）　鼓励城镇建成区内临街单位和居民开展门前花草绿化和养护。
鼓励事项
-/
def check_f5f96acfdd47_18 : Rule := ⟨.encourage, "", none, "城镇建成区内临街单位和居民开展门前花草绿化和养护"⟩
theorem rule_f5f96acfdd47_18 (e : Evidence) (c : Claim) :
    review check_f5f96acfdd47_18 e c = .matchesText ↔ applies check_f5f96acfdd47_18 e c :=
  matches_iff check_f5f96acfdd47_18 e c
example : tests check_f5f96acfdd47_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文节选
第二十七条（节选）　鼓励采用节水、节能新技术和新材料建设改造卫生间。
鼓励事项
-/
def check_e20c5a812fd7_27 : Rule := ⟨.encourage, "", none, "采用节水、节能新技术和新材料建设改造卫生间"⟩
theorem rule_e20c5a812fd7_27 (e : Evidence) (c : Claim) :
    review check_e20c5a812fd7_27 e c = .matchesText ↔ applies check_e20c5a812fd7_27 e c :=
  matches_iff check_e20c5a812fd7_27 e c
example : tests check_e20c5a812fd7_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安顺市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019196a5c98d20a9
原文节选
第六条（节选）　鼓励社会资本参与海绵城市建设和管理工作。
鼓励事项
-/
def check_71817b51683f_6 : Rule := ⟨.encourage, "", none, "社会资本参与海绵城市建设和管理工作"⟩
theorem rule_71817b51683f_6 (e : Evidence) (c : Claim) :
    review check_71817b51683f_6 e c = .matchesText ↔ applies check_71817b51683f_6 e c :=
  matches_iff check_71817b51683f_6 e c
example : tests check_71817b51683f_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安顺市虹山湖公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e176b273dc
原文节选
第四条（节选）　鼓励公民、法人和其他组织以捐资或者投资等方式参与虹山湖公园的建设和保护。
鼓励事项
-/
def check_5948e66cd92b_4 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织以捐资或者投资等方式参与虹山湖公园的建设和保护"⟩
theorem rule_5948e66cd92b_4 (e : Evidence) (c : Claim) :
    review check_5948e66cd92b_4 e c = .matchesText ↔ applies check_5948e66cd92b_4 e c :=
  matches_iff check_5948e66cd92b_4 e c
example : tests check_5948e66cd92b_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安顺市虹山湖公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e176b273dc
原文节选
第十五条（节选）　鼓励单位和个人在指定区域种植与景观、景物协调的纪念树、纪念林。
鼓励事项
-/
def check_5948e66cd92b_15 : Rule := ⟨.encourage, "", none, "单位和个人在指定区域种植与景观、景物协调的纪念树、纪念林"⟩
theorem rule_5948e66cd92b_15 (e : Evidence) (c : Claim) :
    review check_5948e66cd92b_15 e c = .matchesText ↔ applies check_5948e66cd92b_15 e c :=
  matches_iff check_5948e66cd92b_15 e c
example : tests check_5948e66cd92b_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安顺市黄果树旅游景区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87c46f3769a5
原文节选
第二十九条（节选）　鼓励景区周边机关、企事业单位在双休日、法定节假日和旅游旺季向旅游者免费开放内部停车场和厕所。
鼓励事项
-/
def check_e8b59fe22a8a_29 : Rule := ⟨.encourage, "", none, "景区周边机关、企事业单位在双休日、法定节假日和旅游旺季向旅游者免费开放内部停车场和厕所"⟩
theorem rule_e8b59fe22a8a_29 (e : Evidence) (c : Claim) :
    review check_e8b59fe22a8a_29 e c = .matchesText ↔ applies check_e8b59fe22a8a_29 e c :=
  matches_iff check_e8b59fe22a8a_29 e c
example : tests check_e8b59fe22a8a_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《安顺市黄果树旅游景区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87c46f3769a5
原文节选
第三十九条（节选）　鼓励饭店、酒店、商店等旅游服务经营者为国际旅游者提供多语种服务。
鼓励事项
-/
def check_e8b59fe22a8a_39 : Rule := ⟨.encourage, "", none, "饭店、酒店、商店等旅游服务经营者为国际旅游者提供多语种服务"⟩
theorem rule_e8b59fe22a8a_39 (e : Evidence) (c : Claim) :
    review check_e8b59fe22a8a_39 e c = .matchesText ↔ applies check_e8b59fe22a8a_39 e c :=
  matches_iff check_e8b59fe22a8a_39 e c
example : tests check_e8b59fe22a8a_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
