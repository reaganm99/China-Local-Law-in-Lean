import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文节选
第十二条（节选）　鼓励企业、社会团体以及其他组织和个人投资、捐资或者以其他方式参与九洲江流域水质保护工作。
鼓励事项
-/
def check_5958eb69a7e1_12 : Rule := ⟨.encourage, "", none, "企业、社会团体以及其他组织和个人投资、捐资或者以其他方式参与九洲江流域水质保护工作"⟩
theorem rule_5958eb69a7e1_12 (e : Evidence) (c : Claim) :
    review check_5958eb69a7e1_12 e c = .matchesText ↔ applies check_5958eb69a7e1_12 e c :=
  matches_iff check_5958eb69a7e1_12 e c
example : tests check_5958eb69a7e1_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文节选
第三十一条（节选）　鼓励企业、社会团体、集体经济组织和个人参与传统村落保护和利用。
鼓励事项
-/
def check_654e8fc2e62e_31 : Rule := ⟨.encourage, "", none, "企业、社会团体、集体经济组织和个人参与传统村落保护和利用"⟩
theorem rule_654e8fc2e62e_31 (e : Evidence) (c : Claim) :
    review check_654e8fc2e62e_31 e c = .matchesText ↔ applies check_654e8fc2e62e_31 e c :=
  matches_iff check_654e8fc2e62e_31 e c
example : tests check_654e8fc2e62e_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《玉林市北流河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b088a10fc6b3e
原文节选
第六条（节选）　鼓励企业、社会团体以及其他组织和个人投资、捐资或者以其他方式参与北流河流域生态环境保护工作。
鼓励事项
-/
def check_2494185dbe1c_6 : Rule := ⟨.encourage, "", none, "企业、社会团体以及其他组织和个人投资、捐资或者以其他方式参与北流河流域生态环境保护工作"⟩
theorem rule_2494185dbe1c_6 (e : Evidence) (c : Claim) :
    review check_2494185dbe1c_6 e c = .matchesText ↔ applies check_2494185dbe1c_6 e c :=
  matches_iff check_2494185dbe1c_6 e c
example : tests check_2494185dbe1c_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文节选
第九条（节选）　鼓励企业、社会团体以及其他组织和个人投资、捐资或者以其他方式参与南流江流域水环境保护工作。
鼓励事项
-/
def check_1a77aa2fed82_9 : Rule := ⟨.encourage, "", none, "企业、社会团体以及其他组织和个人投资、捐资或者以其他方式参与南流江流域水环境保护工作"⟩
theorem rule_1a77aa2fed82_9 (e : Evidence) (c : Claim) :
    review check_1a77aa2fed82_9 e c = .matchesText ↔ applies check_1a77aa2fed82_9 e c :=
  matches_iff check_1a77aa2fed82_9 e c
example : tests check_1a77aa2fed82_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《玉林市文化和旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d
原文节选
第八条（节选）　鼓励和支持公民、法人和其他组织通过研究、展示、传承、捐赠、投资、志愿服务、建言献策等方式参与文化和旅游融合发展工作。
鼓励与支持事项
-/
def check_7fd1e2458ee1_8 : Rule := ⟨.both, "", none, "公民、法人和其他组织通过研究、展示、传承、捐赠、投资、志愿服务、建言献策等方式参与文化和旅游融合发展工作"⟩
theorem rule_7fd1e2458ee1_8 (e : Evidence) (c : Claim) :
    review check_7fd1e2458ee1_8 e c = .matchesText ↔ applies check_7fd1e2458ee1_8 e c :=
  matches_iff check_7fd1e2458ee1_8 e c
example : tests check_7fd1e2458ee1_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《玉林市文化和旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d
原文节选
第十九条（节选）　鼓励和支持结合特色街区、旅游景点组织开展桂南采茶戏、广西八音、玉林山歌、玉林羽毛画、啀戏等非物质文化遗产的展示、表演与体验活动。
鼓励与支持事项
-/
def check_7fd1e2458ee1_19 : Rule := ⟨.both, "", none, "结合特色街区、旅游景点组织开展桂南采茶戏、广西八音、玉林山歌、玉林羽毛画、啀戏等非物质文化遗产的展示、表演与体验活动"⟩
theorem rule_7fd1e2458ee1_19 (e : Evidence) (c : Claim) :
    review check_7fd1e2458ee1_19 e c = .matchesText ↔ applies check_7fd1e2458ee1_19 e c :=
  matches_iff check_7fd1e2458ee1_19 e c
example : tests check_7fd1e2458ee1_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《玉林市文化和旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d
原文节选
第二十二条（节选）　鼓励和支持结合当地民间庆典、民俗传承等传统文化依法开展旅游相关活动。
鼓励与支持事项
-/
def check_7fd1e2458ee1_22 : Rule := ⟨.both, "", none, "结合当地民间庆典、民俗传承等传统文化依法开展旅游相关活动"⟩
theorem rule_7fd1e2458ee1_22 (e : Evidence) (c : Claim) :
    review check_7fd1e2458ee1_22 e c = .matchesText ↔ applies check_7fd1e2458ee1_22 e c :=
  matches_iff check_7fd1e2458ee1_22 e c
example : tests check_7fd1e2458ee1_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《玉林市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a9007d944d8
原文节选
第六条（节选）　鼓励在村规民约、居民公约中纳入秸秆露天禁烧和综合利用的约定。
鼓励事项
-/
def check_3d3bfb6d609e_6 : Rule := ⟨.encourage, "", none, "在村规民约、居民公约中纳入秸秆露天禁烧和综合利用的约定"⟩
theorem rule_3d3bfb6d609e_6 (e : Evidence) (c : Claim) :
    review check_3d3bfb6d609e_6 e c = .matchesText ↔ applies check_3d3bfb6d609e_6 e c :=
  matches_iff check_3d3bfb6d609e_6 e c
example : tests check_3d3bfb6d609e_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《玉林市苏烟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca3cdc410eb2
原文节选
第十条（节选）　鼓励、支持公民、法人和其他组织参与苏烟水库饮用水水源保护活动。
鼓励与支持事项
-/
def check_f9cf6eaa915d_10 : Rule := ⟨.both, "", none, "公民、法人和其他组织参与苏烟水库饮用水水源保护活动"⟩
theorem rule_f9cf6eaa915d_10 (e : Evidence) (c : Claim) :
    review check_f9cf6eaa915d_10 e c = .matchesText ↔ applies check_f9cf6eaa915d_10 e c :=
  matches_iff check_f9cf6eaa915d_10 e c
example : tests check_f9cf6eaa915d_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
