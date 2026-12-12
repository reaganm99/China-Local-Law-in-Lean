import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《商洛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0
原文节选
第二十四条（节选）　鼓励依法登记的犬类保护协会、动物保护组织依法收容救助犬只。
鼓励事项
-/
def check_2c9f7054c36e_24 : Rule := ⟨.encourage, "", none, "依法登记的犬类保护协会、动物保护组织依法收容救助犬只"⟩
theorem rule_2c9f7054c36e_24 (e : Evidence) (c : Claim) :
    review check_2c9f7054c36e_24 e c = .matchesText ↔ applies check_2c9f7054c36e_24 e c :=
  matches_iff check_2c9f7054c36e_24 e c
example : tests check_2c9f7054c36e_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第二十八条（节选）　鼓励生产、销售、使用节能和新能源机动车。
鼓励事项
-/
def check_b5e6b62656eb_28 : Rule := ⟨.encourage, "", none, "生产、销售、使用节能和新能源机动车"⟩
theorem rule_b5e6b62656eb_28 (e : Evidence) (c : Claim) :
    review check_b5e6b62656eb_28 e c = .matchesText ↔ applies check_b5e6b62656eb_28 e c :=
  matches_iff check_b5e6b62656eb_28 e c
example : tests check_b5e6b62656eb_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《商洛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193491d02ef445d
原文节选
第七条（节选）　鼓励居民委员会、村民委员会依照法定程序将文明行为规范纳入居民公约、自治章程和村规民约。
鼓励事项
-/
def check_230b6b215b5e_7 : Rule := ⟨.encourage, "", none, "居民委员会、村民委员会依照法定程序将文明行为规范纳入居民公约、自治章程和村规民约"⟩
theorem rule_230b6b215b5e_7 (e : Evidence) (c : Claim) :
    review check_230b6b215b5e_7 e c = .matchesText ↔ applies check_230b6b215b5e_7 e c :=
  matches_iff check_230b6b215b5e_7 e c
example : tests check_230b6b215b5e_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《商洛市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ab208994bb0
原文节选
第十条（节选）　鼓励公民、法人和其他组织向市、县（区）文化主管部门提供陕南民歌资源信息。
鼓励事项
-/
def check_b5ce8fb7e257_10 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织向市、县（区）文化主管部门提供陕南民歌资源信息"⟩
theorem rule_b5ce8fb7e257_10 (e : Evidence) (c : Claim) :
    review check_b5ce8fb7e257_10 e c = .matchesText ↔ applies check_b5ce8fb7e257_10 e c :=
  matches_iff check_b5ce8fb7e257_10 e c
example : tests check_b5ce8fb7e257_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《商洛市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ab670144ffc
原文节选
第十九条（节选）　鼓励和支持具有展示条件的公共场所管理者、经营者依法宣传、展示非物质文化遗产项目。
鼓励与支持事项
-/
def check_3a9cfdb4771e_19 : Rule := ⟨.both, "", none, "具有展示条件的公共场所管理者、经营者依法宣传、展示非物质文化遗产项目"⟩
theorem rule_3a9cfdb4771e_19 (e : Evidence) (c : Claim) :
    review check_3a9cfdb4771e_19 e c = .matchesText ↔ applies check_3a9cfdb4771e_19 e c :=
  matches_iff check_3a9cfdb4771e_19 e c
example : tests check_3a9cfdb4771e_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《商洛市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ab670144ffc
原文节选
第二十五条（节选）　鼓励社会力量以市场化方式参与非物质文化遗产保护、保存和开发利用。
鼓励事项
-/
def check_3a9cfdb4771e_25 : Rule := ⟨.encourage, "", none, "社会力量以市场化方式参与非物质文化遗产保护、保存和开发利用"⟩
theorem rule_3a9cfdb4771e_25 (e : Evidence) (c : Claim) :
    review check_3a9cfdb4771e_25 e c = .matchesText ↔ applies check_3a9cfdb4771e_25 e c :=
  matches_iff check_3a9cfdb4771e_25 e c
example : tests check_3a9cfdb4771e_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
