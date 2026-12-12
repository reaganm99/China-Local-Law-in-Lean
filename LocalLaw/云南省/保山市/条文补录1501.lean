import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《保山市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc15fcb435a5a
原文节选
第十九条（节选）　鼓励广播、电视、报刊、网络等媒体开展乡村清洁公益宣传。
鼓励事项
-/
def check_84cd01a5f514_19 : Rule := ⟨.encourage, "", none, "广播、电视、报刊、网络等媒体开展乡村清洁公益宣传"⟩
theorem rule_84cd01a5f514_19 (e : Evidence) (c : Claim) :
    review check_84cd01a5f514_19 e c = .matchesText ↔ applies check_84cd01a5f514_19 e c :=
  matches_iff check_84cd01a5f514_19 e c
example : tests check_84cd01a5f514_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第十条（节选）　鼓励村（居）民委员会将闲置厂房、公共设施、集体用房等设置或者改造为养老服务设施。
鼓励事项
-/
def check_a71f237d9f2d_10 : Rule := ⟨.encourage, "", none, "村（居）民委员会将闲置厂房、公共设施、集体用房等设置或者改造为养老服务设施"⟩
theorem rule_a71f237d9f2d_10 (e : Evidence) (c : Claim) :
    review check_a71f237d9f2d_10 e c = .matchesText ↔ applies check_a71f237d9f2d_10 e c :=
  matches_iff check_a71f237d9f2d_10 e c
example : tests check_a71f237d9f2d_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第二十八条（节选）　鼓励和支持各类医疗机构与养老机构建立预约就诊、双向转接、急症急救等合作机制。
鼓励与支持事项
-/
def check_a71f237d9f2d_28 : Rule := ⟨.both, "", none, "各类医疗机构与养老机构建立预约就诊、双向转接、急症急救等合作机制"⟩
theorem rule_a71f237d9f2d_28 (e : Evidence) (c : Claim) :
    review check_a71f237d9f2d_28 e c = .matchesText ↔ applies check_a71f237d9f2d_28 e c :=
  matches_iff check_a71f237d9f2d_28 e c
example : tests check_a71f237d9f2d_28 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第三十四条（节选）　支持有条件的集体经济组织、村（居）民委员会依法将集体经济收益按照一定比例用于养老服务。
支持事项
-/
def check_a71f237d9f2d_34 : Rule := ⟨.support, "", some "有条件的", "集体经济组织、村（居）民委员会依法将集体经济收益按照一定比例用于养老服务"⟩
theorem rule_a71f237d9f2d_34 (e : Evidence) (c : Claim) :
    review check_a71f237d9f2d_34 e c = .matchesText ↔ applies check_a71f237d9f2d_34 e c :=
  matches_iff check_a71f237d9f2d_34 e c
example : tests check_a71f237d9f2d_34 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《保山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a85c9ae65f0
原文节选
第六条（节选）　鼓励村民委员会、居民委员会将文明行为规范纳入村规民约、居民公约。
鼓励事项
-/
def check_124ce75c09d8_6 : Rule := ⟨.encourage, "", none, "村民委员会、居民委员会将文明行为规范纳入村规民约、居民公约"⟩
theorem rule_124ce75c09d8_6 (e : Evidence) (c : Claim) :
    review check_124ce75c09d8_6 e c = .matchesText ↔ applies check_124ce75c09d8_6 e c :=
  matches_iff check_124ce75c09d8_6 e c
example : tests check_124ce75c09d8_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《保山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a85c9ae65f0
原文节选
第二十五条（节选）　鼓励和支持国家机关、社会团体、企业事业单位和其他社会组织结合实际向社会开放本单位卫生间、停车泊位等设施。
鼓励与支持事项
-/
def check_124ce75c09d8_25 : Rule := ⟨.both, "", none, "国家机关、社会团体、企业事业单位和其他社会组织结合实际向社会开放本单位卫生间、停车泊位等设施"⟩
theorem rule_124ce75c09d8_25 (e : Evidence) (c : Claim) :
    review check_124ce75c09d8_25 e c = .matchesText ↔ applies check_124ce75c09d8_25 e c :=
  matches_iff check_124ce75c09d8_25 e c
example : tests check_124ce75c09d8_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
