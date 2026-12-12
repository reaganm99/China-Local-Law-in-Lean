import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第五十三条（节选）　鼓励居民循环用水和使用节水型生活用水器具。
鼓励事项
-/
def check_1483ca679844_53 : Rule := ⟨.encourage, "", none, "居民循环用水和使用节水型生活用水器具"⟩
theorem rule_1483ca679844_53 (e : Evidence) (c : Claim) :
    review check_1483ca679844_53 e c = .matchesText ↔ applies check_1483ca679844_53 e c :=
  matches_iff check_1483ca679844_53 e c
example : tests check_1483ca679844_53 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《汕头市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e42cbd211d4c
原文节选
第七条（节选）　鼓励和支持社会力量通过捐赠、创办服务机构、提供志愿服务等方式参与爱国卫生工作。
鼓励与支持事项
-/
def check_35bcfddca7e8_7 : Rule := ⟨.both, "", none, "社会力量通过捐赠、创办服务机构、提供志愿服务等方式参与爱国卫生工作"⟩
theorem rule_35bcfddca7e8_7 (e : Evidence) (c : Claim) :
    review check_35bcfddca7e8_7 e c = .matchesText ↔ applies check_35bcfddca7e8_7 e c :=
  matches_iff check_35bcfddca7e8_7 e c
example : tests check_35bcfddca7e8_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《汕头市练江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b5459da6441
原文节选
第十二条（节选）　鼓励单位和个人通过项目投资、公益捐赠、志愿活动等方式积极参与练江流域水污染防治。
鼓励事项
-/
def check_1a86ba00de2b_12 : Rule := ⟨.encourage, "", none, "单位和个人通过项目投资、公益捐赠、志愿活动等方式积极参与练江流域水污染防治"⟩
theorem rule_1a86ba00de2b_12 (e : Evidence) (c : Claim) :
    review check_1a86ba00de2b_12 e c = .matchesText ↔ applies check_1a86ba00de2b_12 e c :=
  matches_iff check_1a86ba00de2b_12 e c
example : tests check_1a86ba00de2b_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
原文节选
第二十八条（节选）　鼓励自然人、法人和其他组织对青年志愿服务组织及其服务活动进行捐赠。
鼓励事项
-/
def check_5c67d4ab7ea2_28 : Rule := ⟨.encourage, "", none, "自然人、法人和其他组织对青年志愿服务组织及其服务活动进行捐赠"⟩
theorem rule_5c67d4ab7ea2_28 (e : Evidence) (c : Claim) :
    review check_5c67d4ab7ea2_28 e c = .matchesText ↔ applies check_5c67d4ab7ea2_28 e c :=
  matches_iff check_5c67d4ab7ea2_28 e c
example : tests check_5c67d4ab7ea2_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
原文节选
第三十二条（节选）　鼓励国家机关和企事业单位在同等条件下优先录用、聘用、录取有突出贡献的青年志愿者。
鼓励事项
-/
def check_5c67d4ab7ea2_32 : Rule := ⟨.encourage, "", none, "国家机关和企事业单位在同等条件下优先录用、聘用、录取有突出贡献的青年志愿者"⟩
theorem rule_5c67d4ab7ea2_32 (e : Evidence) (c : Claim) :
    review check_5c67d4ab7ea2_32 e c = .matchesText ↔ applies check_5c67d4ab7ea2_32 e c :=
  matches_iff check_5c67d4ab7ea2_32 e c
example : tests check_5c67d4ab7ea2_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
