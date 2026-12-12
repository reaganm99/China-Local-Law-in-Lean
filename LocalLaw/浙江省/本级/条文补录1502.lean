import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《浙江省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd
原文节选
第三十五条（节选）　支持院前医疗急救运用先进医疗科学技术和人工智能等其他前沿技术。
支持事项
-/
def check_eadb481e1c82_35 : Rule := ⟨.support, "", none, "院前医疗急救运用先进医疗科学技术和人工智能等其他前沿技术"⟩
theorem rule_eadb481e1c82_35 (e : Evidence) (c : Claim) :
    review check_eadb481e1c82_35 e c = .matchesText ↔ applies check_eadb481e1c82_35 e c :=
  matches_iff check_eadb481e1c82_35 e c
example : tests check_eadb481e1c82_35 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文节选
第三十五条（节选）　鼓励、支持企业事业单位、团体和个人开展非物质文化遗产相关内容的科研活动；
鼓励与支持事项
-/
def check_27d97e437ab1_35 : Rule := ⟨.both, "", none, "企业事业单位、团体和个人开展非物质文化遗产相关内容的科研活动"⟩
theorem rule_27d97e437ab1_35 (e : Evidence) (c : Claim) :
    review check_27d97e437ab1_35 e c = .matchesText ↔ applies check_27d97e437ab1_35 e c :=
  matches_iff check_27d97e437ab1_35 e c
example : tests check_27d97e437ab1_35 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文节选
第三十六条（节选）　鼓励、支持以弘扬优秀非物质文化遗产为目的的文学艺术创作；
鼓励与支持事项
-/
def check_27d97e437ab1_36 : Rule := ⟨.both, "", none, "以弘扬优秀非物质文化遗产为目的的文学艺术创作"⟩
theorem rule_27d97e437ab1_36 (e : Evidence) (c : Claim) :
    review check_27d97e437ab1_36 e c = .matchesText ↔ applies check_27d97e437ab1_36 e c :=
  matches_iff check_27d97e437ab1_36 e c
example : tests check_27d97e437ab1_36 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f46d3519
原文节选
第二十三条（节选）　鼓励和支持公民、法人和其他组织为家庭暴力受害人提供救助服务。
鼓励与支持事项
-/
def check_87c4c658a4ee_23 : Rule := ⟨.both, "", none, "公民、法人和其他组织为家庭暴力受害人提供救助服务"⟩
theorem rule_87c4c658a4ee_23 (e : Evidence) (c : Claim) :
    review check_87c4c658a4ee_23 e c = .matchesText ↔ applies check_87c4c658a4ee_23 e c :=
  matches_iff check_87c4c658a4ee_23 e c
example : tests check_87c4c658a4ee_23 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省食品安全数字化追溯规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a5994e1e21
原文节选
第十七条（节选）　鼓励食品和食用农产品生产者将产品追溯码印刷、粘贴在产品包装、容器、标签标识上。
鼓励事项
-/
def check_d3d79a263e8a_17 : Rule := ⟨.encourage, "", none, "食品和食用农产品生产者将产品追溯码印刷、粘贴在产品包装、容器、标签标识上"⟩
theorem rule_d3d79a263e8a_17 (e : Evidence) (c : Claim) :
    review check_d3d79a263e8a_17 e c = .matchesText ↔ applies check_d3d79a263e8a_17 e c :=
  matches_iff check_d3d79a263e8a_17 e c
example : tests check_d3d79a263e8a_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省高新技术促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b765d97ad4
原文节选
第二十条（节选）　鼓励保险机构开展高新技术研究开发、成果转化及产业化的保险业务。
鼓励事项
-/
def check_1eb9bd6134b5_20 : Rule := ⟨.encourage, "", none, "保险机构开展高新技术研究开发、成果转化及产业化的保险业务"⟩
theorem rule_1eb9bd6134b5_20 (e : Evidence) (c : Claim) :
    review check_1eb9bd6134b5_20 e c = .matchesText ↔ applies check_1eb9bd6134b5_20 e c :=
  matches_iff check_1eb9bd6134b5_20 e c
example : tests check_1eb9bd6134b5_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
