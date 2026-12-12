import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《梧州市六堡茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017dfb105db0051f
原文节选
第七条（节选）　鼓励和支持公民、法人和其他组织依法参与六堡茶文化的保护、传承、发展和利用工作。
鼓励与支持事项
-/
def check_679791455ea8_7 : Rule := ⟨.both, "", none, "公民、法人和其他组织依法参与六堡茶文化的保护、传承、发展和利用工作"⟩
theorem rule_679791455ea8_7 (e : Evidence) (c : Claim) :
    review check_679791455ea8_7 e c = .matchesText ↔ applies check_679791455ea8_7 e c :=
  matches_iff check_679791455ea8_7 e c
example : tests check_679791455ea8_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《梧州市六堡茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017dfb105db0051f
原文节选
第二十九条（节选）　鼓励梧州市六堡茶相关企业、行业协会、农民专业合作社或者农户依法申请使用地理标志专用标志。
鼓励事项
-/
def check_679791455ea8_29 : Rule := ⟨.encourage, "", none, "梧州市六堡茶相关企业、行业协会、农民专业合作社或者农户依法申请使用地理标志专用标志"⟩
theorem rule_679791455ea8_29 (e : Evidence) (c : Claim) :
    review check_679791455ea8_29 e c = .matchesText ↔ applies check_679791455ea8_29 e c :=
  matches_iff check_679791455ea8_29 e c
example : tests check_679791455ea8_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《梧州市六堡茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017dfb105db0051f
原文节选
第三十条（节选）　鼓励和支持报刊、广播、电视、网络等新闻媒体宣传六堡茶文化。
鼓励与支持事项
-/
def check_679791455ea8_30 : Rule := ⟨.both, "", none, "报刊、广播、电视、网络等新闻媒体宣传六堡茶文化"⟩
theorem rule_679791455ea8_30 (e : Evidence) (c : Claim) :
    review check_679791455ea8_30 e c = .matchesText ↔ applies check_679791455ea8_30 e c :=
  matches_iff check_679791455ea8_30 e c
example : tests check_679791455ea8_30 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《梧州市六堡茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017dfb105db0051f
原文节选
第三十二条（节选）　鼓励和支持开展与六堡茶文化相关的传统民俗节庆活动。
鼓励与支持事项
-/
def check_679791455ea8_32 : Rule := ⟨.both, "", none, "开展与六堡茶文化相关的传统民俗节庆活动"⟩
theorem rule_679791455ea8_32 (e : Evidence) (c : Claim) :
    review check_679791455ea8_32 e c = .matchesText ↔ applies check_679791455ea8_32 e c :=
  matches_iff check_679791455ea8_32 e c
example : tests check_679791455ea8_32 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《梧州市宝石加工环境污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe47a2d95f5c
原文节选
第八条（节选）　鼓励和支持公众参与宝石加工环境污染防治工作。
鼓励与支持事项
-/
def check_eced47e0f1b6_8 : Rule := ⟨.both, "", none, "公众参与宝石加工环境污染防治工作"⟩
theorem rule_eced47e0f1b6_8 (e : Evidence) (c : Claim) :
    review check_eced47e0f1b6_8 e c = .matchesText ↔ applies check_eced47e0f1b6_8 e c :=
  matches_iff check_eced47e0f1b6_8 e c
example : tests check_eced47e0f1b6_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《梧州市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a878ee0d6e
原文节选
第二十条（节选）　鼓励村（居）民委员会以及业主委员会依法将文明城市建设要求纳入村规民约、居民公约、管理规约等社会规范。
鼓励事项
-/
def check_1e87e22ea954_20 : Rule := ⟨.encourage, "", none, "村（居）民委员会以及业主委员会依法将文明城市建设要求纳入村规民约、居民公约、管理规约等社会规范"⟩
theorem rule_1e87e22ea954_20 (e : Evidence) (c : Claim) :
    review check_1e87e22ea954_20 e c = .matchesText ↔ applies check_1e87e22ea954_20 e c :=
  matches_iff check_1e87e22ea954_20 e c
example : tests check_1e87e22ea954_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《梧州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e
原文节选
第二十七条（节选）　鼓励和支持在符合国土空间规划和生态环境保护等要求的前提下依法利用荒地、荒坡、荒滩、老旧工矿厂房等开发文化旅游项目。
鼓励与支持事项
-/
def check_45404e6a94eb_27 : Rule := ⟨.both, "", none, "在符合国土空间规划和生态环境保护等要求的前提下依法利用荒地、荒坡、荒滩、老旧工矿厂房等开发文化旅游项目"⟩
theorem rule_45404e6a94eb_27 (e : Evidence) (c : Claim) :
    review check_45404e6a94eb_27 e c = .matchesText ↔ applies check_45404e6a94eb_27 e c :=
  matches_iff check_45404e6a94eb_27 e c
example : tests check_45404e6a94eb_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《梧州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949a0c61574d5
原文节选
第二十三条（节选）　鼓励社会各界积极参与和开展与红色文化遗存有关的学习宣传、理论研究、学术交流等活动。
鼓励事项
-/
def check_63389f3fca5b_23 : Rule := ⟨.encourage, "", none, "社会各界积极参与和开展与红色文化遗存有关的学习宣传、理论研究、学术交流等活动"⟩
theorem rule_63389f3fca5b_23 (e : Evidence) (c : Claim) :
    review check_63389f3fca5b_23 e c = .matchesText ↔ applies check_63389f3fca5b_23 e c :=
  matches_iff check_63389f3fca5b_23 e c
example : tests check_63389f3fca5b_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《梧州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949a0c61574d5
原文节选
第二十八条（节选）　鼓励志愿者和志愿服务组织参与红色文化遗存的保护工作。
鼓励事项
-/
def check_63389f3fca5b_28 : Rule := ⟨.encourage, "", none, "志愿者和志愿服务组织参与红色文化遗存的保护工作"⟩
theorem rule_63389f3fca5b_28 (e : Evidence) (c : Claim) :
    review check_63389f3fca5b_28 e c = .matchesText ↔ applies check_63389f3fca5b_28 e c :=
  matches_iff check_63389f3fca5b_28 e c
example : tests check_63389f3fca5b_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《梧州市藤县狮舞传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198caee829e547b
原文节选
第七条（节选）　鼓励和支持公民、法人和其他组织通过研究、收藏、展示、捐赠、资助、志愿服务等方式参与藤县狮舞传承发展工作。
鼓励与支持事项
-/
def check_e83b47643908_7 : Rule := ⟨.both, "", none, "公民、法人和其他组织通过研究、收藏、展示、捐赠、资助、志愿服务等方式参与藤县狮舞传承发展工作"⟩
theorem rule_e83b47643908_7 (e : Evidence) (c : Claim) :
    review check_e83b47643908_7 e c = .matchesText ↔ applies check_e83b47643908_7 e c :=
  matches_iff check_e83b47643908_7 e c
example : tests check_e83b47643908_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《梧州市藤县狮舞传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198caee829e547b
原文节选
第二十二条（节选）　支持高层次人才参加国有院团、艺术院校公开招聘和引进。
支持事项
-/
def check_e83b47643908_22 : Rule := ⟨.support, "", none, "高层次人才参加国有院团、艺术院校公开招聘和引进"⟩
theorem rule_e83b47643908_22 (e : Evidence) (c : Claim) :
    review check_e83b47643908_22 e c = .matchesText ↔ applies check_e83b47643908_22 e c :=
  matches_iff check_e83b47643908_22 e c
example : tests check_e83b47643908_22 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
