import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《自贡市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1538db04f39db
原文节选
第七条（节选）　鼓励社会力量通过多种方式参与山体保护。
鼓励事项
-/
def check_4fb45ad8b517_7 : Rule := ⟨.encourage, "", none, "社会力量通过多种方式参与山体保护"⟩
theorem rule_4fb45ad8b517_7 (e : Evidence) (c : Claim) :
    review check_4fb45ad8b517_7 e c = .matchesText ↔ applies check_4fb45ad8b517_7 e c :=
  matches_iff check_4fb45ad8b517_7 e c
example : tests check_4fb45ad8b517_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《自贡市彩灯文化保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0a98fc2379
原文节选
第七条（节选）　鼓励和支持公民、法人和其他组织参与彩灯文化保护工作。
鼓励与支持事项
-/
def check_0c4a4018ba94_7 : Rule := ⟨.both, "", none, "公民、法人和其他组织参与彩灯文化保护工作"⟩
theorem rule_0c4a4018ba94_7 (e : Evidence) (c : Claim) :
    review check_0c4a4018ba94_7 e c = .matchesText ↔ applies check_0c4a4018ba94_7 e c :=
  matches_iff check_0c4a4018ba94_7 e c
example : tests check_0c4a4018ba94_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《自贡市彩灯文化保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0a98fc2379
原文节选
第十七条（节选）　鼓励开展与彩灯文化相关的文史研究、艺术创作。
鼓励事项
-/
def check_0c4a4018ba94_17 : Rule := ⟨.encourage, "", none, "开展与彩灯文化相关的文史研究、艺术创作"⟩
theorem rule_0c4a4018ba94_17 (e : Evidence) (c : Claim) :
    review check_0c4a4018ba94_17 e c = .matchesText ↔ applies check_0c4a4018ba94_17 e c :=
  matches_iff check_0c4a4018ba94_17 e c
example : tests check_0c4a4018ba94_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《自贡市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019043359bbe49b0
原文节选
第七条（节选）　鼓励企业事业单位、社会团体和个人通过设立基金、捐赠、开展志愿活动等形式参与恐龙地质遗迹保护工作。
鼓励事项
-/
def check_270f8c71081a_7 : Rule := ⟨.encourage, "", none, "企业事业单位、社会团体和个人通过设立基金、捐赠、开展志愿活动等形式参与恐龙地质遗迹保护工作"⟩
theorem rule_270f8c71081a_7 (e : Evidence) (c : Claim) :
    review check_270f8c71081a_7 e c = .matchesText ↔ applies check_270f8c71081a_7 e c :=
  matches_iff check_270f8c71081a_7 e c
example : tests check_270f8c71081a_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《自贡市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538d82db34c8
原文节选
第十九条（节选）　鼓励户外广告设置人在户外广告设施空置期发布公益广告。
鼓励事项
-/
def check_fc82d0858a7d_19 : Rule := ⟨.encourage, "", none, "户外广告设置人在户外广告设施空置期发布公益广告"⟩
theorem rule_fc82d0858a7d_19 (e : Evidence) (c : Claim) :
    review check_fc82d0858a7d_19 e c = .matchesText ↔ applies check_fc82d0858a7d_19 e c :=
  matches_iff check_fc82d0858a7d_19 e c
example : tests check_fc82d0858a7d_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《自贡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1
原文节选
第十七条（节选）　鼓励社会团体、企业事业单位和个人采取通过设立社会基金、提供志愿服务、举办公益性宣传教育活动等方式参与恐龙、井盐、彩灯、扎染、龚扇、剪纸等自然与文化资源宣传、保护工作。
鼓励事项
-/
def check_268e43b731d9_17 : Rule := ⟨.encourage, "", none, "社会团体、企业事业单位和个人采取通过设立社会基金、提供志愿服务、举办公益性宣传教育活动等方式参与恐龙、井盐、彩灯、扎染、龚扇、剪纸等自然与文化资源宣传、保护工作"⟩
theorem rule_268e43b731d9_17 (e : Evidence) (c : Claim) :
    review check_268e43b731d9_17 e c = .matchesText ↔ applies check_268e43b731d9_17 e c :=
  matches_iff check_268e43b731d9_17 e c
example : tests check_268e43b731d9_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《自贡市机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9d6903f5220
原文节选
第七条（节选）　鼓励和支持社会力量依法投资建设、改造、经营机动车公共停车场。
鼓励与支持事项
-/
def check_dea53478dd04_7 : Rule := ⟨.both, "", none, "社会力量依法投资建设、改造、经营机动车公共停车场"⟩
theorem rule_dea53478dd04_7 (e : Evidence) (c : Claim) :
    review check_dea53478dd04_7 e c = .matchesText ↔ applies check_dea53478dd04_7 e c :=
  matches_iff check_dea53478dd04_7 e c
example : tests check_dea53478dd04_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《自贡市机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9d6903f5220
原文节选
第二十四条（节选）　鼓励机关、社会团体、企业事业单位和其他组织办公场所的停车场在非工作时间向社会开放。
鼓励事项
-/
def check_dea53478dd04_24 : Rule := ⟨.encourage, "", none, "机关、社会团体、企业事业单位和其他组织办公场所的停车场在非工作时间向社会开放"⟩
theorem rule_dea53478dd04_24 (e : Evidence) (c : Claim) :
    review check_dea53478dd04_24 e c = .matchesText ↔ applies check_dea53478dd04_24 e c :=
  matches_iff check_dea53478dd04_24 e c
example : tests check_dea53478dd04_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文节选
第三十四条（节选）　鼓励指导老旧住宅小区业主依法选聘物业服务人。
鼓励事项
-/
def check_7e556fc8ed1b_34 : Rule := ⟨.encourage, "", none, "指导老旧住宅小区业主依法选聘物业服务人"⟩
theorem rule_7e556fc8ed1b_34 (e : Evidence) (c : Claim) :
    review check_7e556fc8ed1b_34 e c = .matchesText ↔ applies check_7e556fc8ed1b_34 e c :=
  matches_iff check_7e556fc8ed1b_34 e c
example : tests check_7e556fc8ed1b_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《自贡市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d54a43603
原文节选
第六条（节选）　鼓励将畜禽养殖污染防治纳入村规民约、居民公约。
鼓励事项
-/
def check_a80637c54d00_6 : Rule := ⟨.encourage, "", none, "将畜禽养殖污染防治纳入村规民约、居民公约"⟩
theorem rule_a80637c54d00_6 (e : Evidence) (c : Claim) :
    review check_a80637c54d00_6 e c = .matchesText ↔ applies check_a80637c54d00_6 e c :=
  matches_iff check_a80637c54d00_6 e c
example : tests check_a80637c54d00_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
