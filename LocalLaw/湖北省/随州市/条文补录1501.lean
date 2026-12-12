import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《随州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bd69571228
原文节选
第八条（节选）　鼓励社会力量通过多种方式参与历史文化街区和历史建筑保护工作。
鼓励事项
-/
def check_9c8f83b0b965_8 : Rule := ⟨.encourage, "", none, "社会力量通过多种方式参与历史文化街区和历史建筑保护工作"⟩
theorem rule_9c8f83b0b965_8 (e : Evidence) (c : Claim) :
    review check_9c8f83b0b965_8 e c = .matchesText ↔ applies check_9c8f83b0b965_8 e c :=
  matches_iff check_9c8f83b0b965_8 e c
example : tests check_9c8f83b0b965_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《随州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3
原文节选
第三十四条（节选）　鼓励村（居）民委员会将文明行为规范纳入村规民约、居民公约和自治章程。
鼓励事项
-/
def check_33408a3b4faf_34 : Rule := ⟨.encourage, "", none, "村（居）民委员会将文明行为规范纳入村规民约、居民公约和自治章程"⟩
theorem rule_33408a3b4faf_34 (e : Evidence) (c : Claim) :
    review check_33408a3b4faf_34 e c = .matchesText ↔ applies check_33408a3b4faf_34 e c :=
  matches_iff check_33408a3b4faf_34 e c
example : tests check_33408a3b4faf_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
原文节选
第十二条（节选）　鼓励电动自行车生产者、销售者等市场主体采取以旧换新、折价回购等方式回收废旧或者不符合强制性国家标准的电动自行车。
鼓励事项
-/
def check_fb02ac69ccf7_12 : Rule := ⟨.encourage, "", none, "电动自行车生产者、销售者等市场主体采取以旧换新、折价回购等方式回收废旧或者不符合强制性国家标准的电动自行车"⟩
theorem rule_fb02ac69ccf7_12 (e : Evidence) (c : Claim) :
    review check_fb02ac69ccf7_12 e c = .matchesText ↔ applies check_fb02ac69ccf7_12 e c :=
  matches_iff check_fb02ac69ccf7_12 e c
example : tests check_fb02ac69ccf7_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
原文节选
第十三条（节选）　鼓励电动自行车维修者提供废旧蓄电池回收服务。
鼓励事项
-/
def check_fb02ac69ccf7_13 : Rule := ⟨.encourage, "", none, "电动自行车维修者提供废旧蓄电池回收服务"⟩
theorem rule_fb02ac69ccf7_13 (e : Evidence) (c : Claim) :
    review check_fb02ac69ccf7_13 e c = .matchesText ↔ applies check_fb02ac69ccf7_13 e c :=
  matches_iff check_fb02ac69ccf7_13 e c
example : tests check_fb02ac69ccf7_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
