import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《云浮市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fcaeaf63241
原文节选
第六条（节选）　鼓励和支持公民、法人和其他组织通过捐赠、资助、志愿服务和提供场所设施等方式参与全民阅读促进活动。
鼓励与支持事项
-/
def check_e2026add92f2_6 : Rule := ⟨.both, "", none, "公民、法人和其他组织通过捐赠、资助、志愿服务和提供场所设施等方式参与全民阅读促进活动"⟩
theorem rule_e2026add92f2_6 (e : Evidence) (c : Claim) :
    review check_e2026add92f2_6 e c = .matchesText ↔ applies check_e2026add92f2_6 e c :=
  matches_iff check_e2026add92f2_6 e c
example : tests check_e2026add92f2_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文节选
第三十二条（节选）　鼓励和支持保险机构开发各类暴雨灾害保险产品。
鼓励与支持事项
-/
def check_a3bfdf7b4694_32 : Rule := ⟨.both, "", none, "保险机构开发各类暴雨灾害保险产品"⟩
theorem rule_a3bfdf7b4694_32 (e : Evidence) (c : Claim) :
    review check_a3bfdf7b4694_32 e c = .matchesText ↔ applies check_a3bfdf7b4694_32 e c :=
  matches_iff check_a3bfdf7b4694_32 e c
example : tests check_a3bfdf7b4694_32 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云浮市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948
原文节选
第八条（节选）　鼓励和支持社会公益组织和志愿者参与生活垃圾分类工作。
鼓励与支持事项
-/
def check_00da94801d25_8 : Rule := ⟨.both, "", none, "社会公益组织和志愿者参与生活垃圾分类工作"⟩
theorem rule_00da94801d25_8 (e : Evidence) (c : Claim) :
    review check_00da94801d25_8 e c = .matchesText ↔ applies check_00da94801d25_8 e c :=
  matches_iff check_00da94801d25_8 e c
example : tests check_00da94801d25_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云浮市石材生产加工污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993
原文节选
第七条（节选）　鼓励、支持石材协会等社会组织在石材废物综合利用领域积极发挥组织协调、技术指导、技术培训、市场推广和信息咨询服务等方面的作用。
鼓励与支持事项
-/
def check_4f588c050059_7 : Rule := ⟨.both, "", none, "石材协会等社会组织在石材废物综合利用领域积极发挥组织协调、技术指导、技术培训、市场推广和信息咨询服务等方面的作用"⟩
theorem rule_4f588c050059_7 (e : Evidence) (c : Claim) :
    review check_4f588c050059_7 e c = .matchesText ↔ applies check_4f588c050059_7 e c :=
  matches_iff check_4f588c050059_7 e c
example : tests check_4f588c050059_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云浮市郁南无核黄皮产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde3979d3605a
原文节选
第二十六条（节选）　鼓励和支持郁南无核黄皮生产经营者依托区域公用品牌创建企业特色品牌。
鼓励与支持事项
-/
def check_1f38f23d24cc_26 : Rule := ⟨.both, "", none, "郁南无核黄皮生产经营者依托区域公用品牌创建企业特色品牌"⟩
theorem rule_1f38f23d24cc_26 (e : Evidence) (c : Claim) :
    review check_1f38f23d24cc_26 e c = .matchesText ↔ applies check_1f38f23d24cc_26 e c :=
  matches_iff check_1f38f23d24cc_26 e c
example : tests check_1f38f23d24cc_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
