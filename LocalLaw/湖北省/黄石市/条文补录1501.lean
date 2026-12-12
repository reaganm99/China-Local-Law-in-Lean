import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《黄石市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b
原文节选
第十条（节选）　鼓励社会资本投资建设、运营公共停车场。
鼓励事项
-/
def check_526414e6e088_10 : Rule := ⟨.encourage, "", none, "社会资本投资建设、运营公共停车场"⟩
theorem rule_526414e6e088_10 (e : Evidence) (c : Claim) :
    review check_526414e6e088_10 e c = .matchesText ↔ applies check_526414e6e088_10 e c :=
  matches_iff check_526414e6e088_10 e c
example : tests check_526414e6e088_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b
原文节选
第十五条（节选）　鼓励利用公园、绿地、广场、道路等场地的地下空间建设公共停车场。
鼓励事项
-/
def check_526414e6e088_15 : Rule := ⟨.encourage, "", none, "利用公园、绿地、广场、道路等场地的地下空间建设公共停车场"⟩
theorem rule_526414e6e088_15 (e : Evidence) (c : Claim) :
    review check_526414e6e088_15 e c = .matchesText ↔ applies check_526414e6e088_15 e c :=
  matches_iff check_526414e6e088_15 e c
example : tests check_526414e6e088_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b
原文节选
第二十一条（节选）　鼓励专用停车场将停车数据信息接入全市智慧停车管理服务系统。
鼓励事项
-/
def check_526414e6e088_21 : Rule := ⟨.encourage, "", none, "专用停车场将停车数据信息接入全市智慧停车管理服务系统"⟩
theorem rule_526414e6e088_21 (e : Evidence) (c : Claim) :
    review check_526414e6e088_21 e c = .matchesText ↔ applies check_526414e6e088_21 e c :=
  matches_iff check_526414e6e088_21 e c
example : tests check_526414e6e088_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
原文节选
第八条（节选）　鼓励养犬相关行业协会、动物保护组织等社会团体参与文明养犬监督活动。
鼓励事项
-/
def check_10b47653f684_8 : Rule := ⟨.encourage, "", none, "养犬相关行业协会、动物保护组织等社会团体参与文明养犬监督活动"⟩
theorem rule_10b47653f684_8 (e : Evidence) (c : Claim) :
    review check_10b47653f684_8 e c = .matchesText ↔ applies check_10b47653f684_8 e c :=
  matches_iff check_10b47653f684_8 e c
example : tests check_10b47653f684_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
原文节选
第十八条（节选）　鼓励对饲养的犬只实施绝育。
鼓励事项
-/
def check_10b47653f684_18 : Rule := ⟨.encourage, "", none, "对饲养的犬只实施绝育"⟩
theorem rule_10b47653f684_18 (e : Evidence) (c : Claim) :
    review check_10b47653f684_18 e c = .matchesText ↔ applies check_10b47653f684_18 e c :=
  matches_iff check_10b47653f684_18 e c
example : tests check_10b47653f684_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
原文节选
第七条（节选）　鼓励社会公众捐助本市工业遗产保护事业。
鼓励事项
-/
def check_50efdab57984_7 : Rule := ⟨.encourage, "", none, "社会公众捐助本市工业遗产保护事业"⟩
theorem rule_50efdab57984_7 (e : Evidence) (c : Claim) :
    review check_50efdab57984_7 e c = .matchesText ↔ applies check_50efdab57984_7 e c :=
  matches_iff check_50efdab57984_7 e c
example : tests check_50efdab57984_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
原文节选
第二十六条（节选）　鼓励工业遗产保护责任人将工业遗产向公众开放。
鼓励事项
-/
def check_50efdab57984_26 : Rule := ⟨.encourage, "", none, "工业遗产保护责任人将工业遗产向公众开放"⟩
theorem rule_50efdab57984_26 (e : Evidence) (c : Claim) :
    review check_50efdab57984_26 e c = .matchesText ↔ applies check_50efdab57984_26 e c :=
  matches_iff check_50efdab57984_26 e c
example : tests check_50efdab57984_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04646fb5b671f
原文节选
第十九条（节选）　鼓励为他人提供力所能及的帮助。
鼓励事项
-/
def check_c5c7a528b6c9_19 : Rule := ⟨.encourage, "", none, "为他人提供力所能及的帮助"⟩
theorem rule_c5c7a528b6c9_19 (e : Evidence) (c : Claim) :
    review check_c5c7a528b6c9_19 e c = .matchesText ↔ applies check_c5c7a528b6c9_19 e c :=
  matches_iff check_c5c7a528b6c9_19 e c
example : tests check_c5c7a528b6c9_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04646fb5b671f
原文节选
第二十四条（节选）　鼓励和支持开展全民科普、全民健身、全民阅读、全民艺术普及和优秀传统文化传承及优良家风培育活动。
鼓励与支持事项
-/
def check_c5c7a528b6c9_24 : Rule := ⟨.both, "", none, "开展全民科普、全民健身、全民阅读、全民艺术普及和优秀传统文化传承及优良家风培育活动"⟩
theorem rule_c5c7a528b6c9_24 (e : Evidence) (c : Claim) :
    review check_c5c7a528b6c9_24 e c = .matchesText ↔ applies check_c5c7a528b6c9_24 e c :=
  matches_iff check_c5c7a528b6c9_24 e c
example : tests check_c5c7a528b6c9_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0
原文节选
第二十七条（节选）　鼓励以工程总承包和装配式建设等方式加装电梯。
鼓励事项
-/
def check_5f2d3d3fe0f5_27 : Rule := ⟨.encourage, "", none, "以工程总承包和装配式建设等方式加装电梯"⟩
theorem rule_5f2d3d3fe0f5_27 (e : Evidence) (c : Claim) :
    review check_5f2d3d3fe0f5_27 e c = .matchesText ↔ applies check_5f2d3d3fe0f5_27 e c :=
  matches_iff check_5f2d3d3fe0f5_27 e c
example : tests check_5f2d3d3fe0f5_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095832af01e5f
原文节选
第六条（节选）　鼓励利用矿山废石、尾矿等生产满足海绵城市建设需要的材料。
鼓励事项
-/
def check_1dc2b558c1ff_6 : Rule := ⟨.encourage, "", none, "利用矿山废石、尾矿等生产满足海绵城市建设需要的材料"⟩
theorem rule_1dc2b558c1ff_6 (e : Evidence) (c : Claim) :
    review check_1dc2b558c1ff_6 e c = .matchesText ↔ applies check_1dc2b558c1ff_6 e c :=
  matches_iff check_1dc2b558c1ff_6 e c
example : tests check_1dc2b558c1ff_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1
原文节选
第十条（节选）　鼓励电动自行车生产者、销售者采取以旧换新、折价回购等方式回收不符合国家安全技术标准的电动自行车。
鼓励事项
-/
def check_0f57e5f208ac_10 : Rule := ⟨.encourage, "", none, "电动自行车生产者、销售者采取以旧换新、折价回购等方式回收不符合国家安全技术标准的电动自行车"⟩
theorem rule_0f57e5f208ac_10 (e : Evidence) (c : Claim) :
    review check_0f57e5f208ac_10 e c = .matchesText ↔ applies check_0f57e5f208ac_10 e c :=
  matches_iff check_0f57e5f208ac_10 e c
example : tests check_0f57e5f208ac_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bcc8df2953
原文节选
第八条（节选）　鼓励利用市场化方式推进矿山生态修复。
鼓励事项
-/
def check_8b5312fe23c7_8 : Rule := ⟨.encourage, "", none, "利用市场化方式推进矿山生态修复"⟩
theorem rule_8b5312fe23c7_8 (e : Evidence) (c : Claim) :
    review check_8b5312fe23c7_8 e c = .matchesText ↔ applies check_8b5312fe23c7_8 e c :=
  matches_iff check_8b5312fe23c7_8 e c
example : tests check_8b5312fe23c7_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
