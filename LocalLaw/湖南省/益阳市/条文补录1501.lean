import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《益阳市安化黑茶文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161bb5a74930448
原文节选
第十一条（节选）　鼓励有关单位和个人将其收藏的安化黑茶文物捐赠给国有文物收藏单位或者出借给国有文物收藏单位展览和研究。
鼓励事项
-/
def check_7b9782f5cf34_11 : Rule := ⟨.encourage, "", none, "有关单位和个人将其收藏的安化黑茶文物捐赠给国有文物收藏单位或者出借给国有文物收藏单位展览和研究"⟩
theorem rule_7b9782f5cf34_11 (e : Evidence) (c : Claim) :
    review check_7b9782f5cf34_11 e c = .matchesText ↔ applies check_7b9782f5cf34_11 e c :=
  matches_iff check_7b9782f5cf34_11 e c
example : tests check_7b9782f5cf34_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《益阳市安化黑茶文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161bb5a74930448
原文节选
第二十四条（节选）　鼓励和支持报刊、广播、电视、网络等新闻媒体宣传安化黑茶文化遗产及其保护工作。
鼓励与支持事项
-/
def check_7b9782f5cf34_24 : Rule := ⟨.both, "", none, "报刊、广播、电视、网络等新闻媒体宣传安化黑茶文化遗产及其保护工作"⟩
theorem rule_7b9782f5cf34_24 (e : Evidence) (c : Claim) :
    review check_7b9782f5cf34_24 e c = .matchesText ↔ applies check_7b9782f5cf34_24 e c :=
  matches_iff check_7b9782f5cf34_24 e c
example : tests check_7b9782f5cf34_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《益阳市安化黑茶文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161bb5a74930448
原文节选
第二十五条（节选）　鼓励和支持公民、法人和其他组织开发、制作体现安化黑茶文化特色的旅游产品。
鼓励与支持事项
-/
def check_7b9782f5cf34_25 : Rule := ⟨.both, "", none, "公民、法人和其他组织开发、制作体现安化黑茶文化特色的旅游产品"⟩
theorem rule_7b9782f5cf34_25 (e : Evidence) (c : Claim) :
    review check_7b9782f5cf34_25 e c = .matchesText ↔ applies check_7b9782f5cf34_25 e c :=
  matches_iff check_7b9782f5cf34_25 e c
example : tests check_7b9782f5cf34_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《益阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5afb1e521d1a
原文节选
第二十二条（节选）　鼓励村民委员会、居民委员会、行业协会将文明行为促进的相关内容纳入村规民约、居民公约、行规行约。
鼓励事项
-/
def check_9c19719dea49_22 : Rule := ⟨.encourage, "", none, "村民委员会、居民委员会、行业协会将文明行为促进的相关内容纳入村规民约、居民公约、行规行约"⟩
theorem rule_9c19719dea49_22 (e : Evidence) (c : Claim) :
    review check_9c19719dea49_22 e c = .matchesText ↔ applies check_9c19719dea49_22 e c :=
  matches_iff check_9c19719dea49_22 e c
example : tests check_9c19719dea49_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《益阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01951d8a14d16603
原文节选
第九条（节选）　鼓励商业设施、写字楼、旅游景区、体育场馆等在空闲时段向社会开放停车设施。
鼓励事项
-/
def check_107252bc72e6_9 : Rule := ⟨.encourage, "", none, "商业设施、写字楼、旅游景区、体育场馆等在空闲时段向社会开放停车设施"⟩
theorem rule_107252bc72e6_9 (e : Evidence) (c : Claim) :
    review check_107252bc72e6_9 e c = .matchesText ↔ applies check_107252bc72e6_9 e c :=
  matches_iff check_107252bc72e6_9 e c
example : tests check_107252bc72e6_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第四条（节选）　鼓励将资江保护纳入村规民约、居民公约。
鼓励事项
-/
def check_3903067399c5_4 : Rule := ⟨.encourage, "", none, "将资江保护纳入村规民约、居民公约"⟩
theorem rule_3903067399c5_4 (e : Evidence) (c : Claim) :
    review check_3903067399c5_4 e c = .matchesText ↔ applies check_3903067399c5_4 e c :=
  matches_iff check_3903067399c5_4 e c
example : tests check_3903067399c5_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
