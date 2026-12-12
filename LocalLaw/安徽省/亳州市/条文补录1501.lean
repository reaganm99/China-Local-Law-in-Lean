import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文节选
第十六条（节选）　鼓励、支持业主大会选聘信用良好、服务专业、需求适配、合规经营的优质物业服务企业。
鼓励与支持事项
-/
def check_fc821af5943a_16 : Rule := ⟨.both, "", none, "业主大会选聘信用良好、服务专业、需求适配、合规经营的优质物业服务企业"⟩
theorem rule_fc821af5943a_16 (e : Evidence) (c : Claim) :
    review check_fc821af5943a_16 e c = .matchesText ↔ applies check_fc821af5943a_16 e c :=
  matches_iff check_fc821af5943a_16 e c
example : tests check_fc821af5943a_16 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文节选
第三十二条（节选）　鼓励金融机构为老旧住宅小区改造提供专项贷款。
鼓励事项
-/
def check_fc821af5943a_32 : Rule := ⟨.encourage, "", none, "金融机构为老旧住宅小区改造提供专项贷款"⟩
theorem rule_fc821af5943a_32 (e : Evidence) (c : Claim) :
    review check_fc821af5943a_32 e c = .matchesText ↔ applies check_fc821af5943a_32 e c :=
  matches_iff check_fc821af5943a_32 e c
example : tests check_fc821af5943a_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《亳州市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560aef4893e8f
原文节选
第九条（节选）　鼓励社会力量参与停车场建设和管理。
鼓励事项
-/
def check_cec91aac5cfd_9 : Rule := ⟨.encourage, "", none, "社会力量参与停车场建设和管理"⟩
theorem rule_cec91aac5cfd_9 (e : Evidence) (c : Claim) :
    review check_cec91aac5cfd_9 e c = .matchesText ↔ applies check_cec91aac5cfd_9 e c :=
  matches_iff check_cec91aac5cfd_9 e c
example : tests check_cec91aac5cfd_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《亳州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d640f14136c
原文节选
第十四条（节选）　支持符合条件的养老机构利用自身资源优势提供嵌入式居家养老服务。
支持事项
-/
def check_6008dd937911_14 : Rule := ⟨.support, "", some "符合条件的", "养老机构利用自身资源优势提供嵌入式居家养老服务"⟩
theorem rule_6008dd937911_14 (e : Evidence) (c : Claim) :
    review check_6008dd937911_14 e c = .matchesText ↔ applies check_6008dd937911_14 e c :=
  matches_iff check_6008dd937911_14 e c
example : tests check_6008dd937911_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《亳州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d640f14136c
原文节选
第二十条（节选）　鼓励市场主体根据市场需求提供个性化的养老服务和产品。
鼓励事项
-/
def check_6008dd937911_20 : Rule := ⟨.encourage, "", none, "市场主体根据市场需求提供个性化的养老服务和产品"⟩
theorem rule_6008dd937911_20 (e : Evidence) (c : Claim) :
    review check_6008dd937911_20 e c = .matchesText ↔ applies check_6008dd937911_20 e c :=
  matches_iff check_6008dd937911_20 e c
example : tests check_6008dd937911_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《亳州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08507f38a2ae3
原文节选
第十八条（节选）　鼓励用人单位在选调、招聘录用工作中将文明行为记录作为参考。
鼓励事项
-/
def check_6f4199595f01_18 : Rule := ⟨.encourage, "", none, "用人单位在选调、招聘录用工作中将文明行为记录作为参考"⟩
theorem rule_6f4199595f01_18 (e : Evidence) (c : Claim) :
    review check_6f4199595f01_18 e c = .matchesText ↔ applies check_6f4199595f01_18 e c :=
  matches_iff check_6f4199595f01_18 e c
example : tests check_6f4199595f01_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《亳州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad
原文节选
第十一条（节选）　支持依法利用荒地、荒坡、荒滩、废河道（沟、塘）、空置房产等开发旅游项目。
支持事项
-/
def check_a488190405c7_11 : Rule := ⟨.support, "", none, "依法利用荒地、荒坡、荒滩、废河道（沟、塘）、空置房产等开发旅游项目"⟩
theorem rule_a488190405c7_11 (e : Evidence) (c : Claim) :
    review check_a488190405c7_11 e c = .matchesText ↔ applies check_a488190405c7_11 e c :=
  matches_iff check_a488190405c7_11 e c
example : tests check_a488190405c7_11 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《亳州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad
原文节选
第十四条（节选）　鼓励依托非物质文化遗产项目、民间艺术、手工艺、传统节日等开展民俗旅游。
鼓励事项
-/
def check_a488190405c7_14 : Rule := ⟨.encourage, "", none, "依托非物质文化遗产项目、民间艺术、手工艺、传统节日等开展民俗旅游"⟩
theorem rule_a488190405c7_14 (e : Evidence) (c : Claim) :
    review check_a488190405c7_14 e c = .matchesText ↔ applies check_a488190405c7_14 e c :=
  matches_iff check_a488190405c7_14 e c
example : tests check_a488190405c7_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《亳州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad
原文节选
第十九条（节选）　鼓励和支持依托亳州中药、白酒等工业资源开发特色工艺流程展示、工业观光、工业文化体验等工业旅游项目和产品。
鼓励与支持事项
-/
def check_a488190405c7_19 : Rule := ⟨.both, "", none, "依托亳州中药、白酒等工业资源开发特色工艺流程展示、工业观光、工业文化体验等工业旅游项目和产品"⟩
theorem rule_a488190405c7_19 (e : Evidence) (c : Claim) :
    review check_a488190405c7_19 e c = .matchesText ↔ applies check_a488190405c7_19 e c :=
  matches_iff check_a488190405c7_19 e c
example : tests check_a488190405c7_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
