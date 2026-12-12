import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文节选
第五十条（节选）　鼓励通过协商、调解、仲裁或者诉讼等方式解决物业服务合同纠纷。
鼓励事项
-/
def check_a0526a89e243_50 : Rule := ⟨.encourage, "", none, "通过协商、调解、仲裁或者诉讼等方式解决物业服务合同纠纷"⟩
theorem rule_a0526a89e243_50 (e : Evidence) (c : Claim) :
    review check_a0526a89e243_50 e c = .matchesText ↔ applies check_a0526a89e243_50 e c :=
  matches_iff check_a0526a89e243_50 e c
example : tests check_a0526a89e243_50 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《揭阳市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944911c5f4040b
原文节选
第二十一条（节选）　鼓励和支持公益性阅读组织通过举办阅读指导、图书展览、阅读讲座、读书沙龙等形式参与促进全民阅读。
鼓励与支持事项
-/
def check_83cae6f57241_21 : Rule := ⟨.both, "", none, "公益性阅读组织通过举办阅读指导、图书展览、阅读讲座、读书沙龙等形式参与促进全民阅读"⟩
theorem rule_83cae6f57241_21 (e : Evidence) (c : Claim) :
    review check_83cae6f57241_21 e c = .matchesText ↔ applies check_83cae6f57241_21 e c :=
  matches_iff check_83cae6f57241_21 e c
example : tests check_83cae6f57241_21 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《揭阳市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9522c59c2e9c
原文节选
第二十条（节选）　鼓励和支持公民、法人和其他组织通过捐赠、捐助等方式参与潮剧保护传承。
鼓励与支持事项
-/
def check_2b20791d0025_20 : Rule := ⟨.both, "", none, "公民、法人和其他组织通过捐赠、捐助等方式参与潮剧保护传承"⟩
theorem rule_2b20791d0025_20 (e : Evidence) (c : Claim) :
    review check_2b20791d0025_20 e c = .matchesText ↔ applies check_2b20791d0025_20 e c :=
  matches_iff check_2b20791d0025_20 e c
example : tests check_2b20791d0025_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第十九条（节选）　鼓励产生餐厨垃圾的单位对餐厨垃圾进行分选、脱水等预处理。
鼓励事项
-/
def check_f77949ce1559_19 : Rule := ⟨.encourage, "", none, "产生餐厨垃圾的单位对餐厨垃圾进行分选、脱水等预处理"⟩
theorem rule_f77949ce1559_19 (e : Evidence) (c : Claim) :
    review check_f77949ce1559_19 e c = .matchesText ↔ applies check_f77949ce1559_19 e c :=
  matches_iff check_f77949ce1559_19 e c
example : tests check_f77949ce1559_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第二十九条（节选）　鼓励村（居）民委员会推动将生活垃圾源头减量和分类投放等要求纳入村规民约和居民公约。
鼓励事项
-/
def check_f77949ce1559_29 : Rule := ⟨.encourage, "", none, "村（居）民委员会推动将生活垃圾源头减量和分类投放等要求纳入村规民约和居民公约"⟩
theorem rule_f77949ce1559_29 (e : Evidence) (c : Claim) :
    review check_f77949ce1559_29 e c = .matchesText ↔ applies check_f77949ce1559_29 e c :=
  matches_iff check_f77949ce1559_29 e c
example : tests check_f77949ce1559_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
