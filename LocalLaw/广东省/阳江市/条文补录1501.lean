import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《阳江市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f2bd3a1f0e1d
原文节选
第十条（节选）　鼓励村民采取直接还田、堆肥、生产沼气等方式就地就近处置有机可堆肥垃圾。
鼓励事项
-/
def check_aa080c3b1eb4_10 : Rule := ⟨.encourage, "", none, "村民采取直接还田、堆肥、生产沼气等方式就地就近处置有机可堆肥垃圾"⟩
theorem rule_aa080c3b1eb4_10 (e : Evidence) (c : Claim) :
    review check_aa080c3b1eb4_10 e c = .matchesText ↔ applies check_aa080c3b1eb4_10 e c :=
  matches_iff check_aa080c3b1eb4_10 e c
example : tests check_aa080c3b1eb4_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阳江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab5466a561e3
原文节选
第十一条（节选）　鼓励商品生产者、销售者、快递企业采取积分奖励等方式回收包装物。
鼓励事项
-/
def check_adb7afb56c52_11 : Rule := ⟨.encourage, "", none, "商品生产者、销售者、快递企业采取积分奖励等方式回收包装物"⟩
theorem rule_adb7afb56c52_11 (e : Evidence) (c : Claim) :
    review check_adb7afb56c52_11 e c = .matchesText ↔ applies check_adb7afb56c52_11 e c :=
  matches_iff check_adb7afb56c52_11 e c
example : tests check_adb7afb56c52_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阳江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab5466a561e3
原文节选
第十五条（节选）　鼓励有条件的单位、住宅小区设置大件垃圾临时存放点。
鼓励事项
-/
def check_adb7afb56c52_15 : Rule := ⟨.encourage, "", some "有条件的", "单位、住宅小区设置大件垃圾临时存放点"⟩
theorem rule_adb7afb56c52_15 (e : Evidence) (c : Claim) :
    review check_adb7afb56c52_15 e c = .matchesText ↔ applies check_adb7afb56c52_15 e c :=
  matches_iff check_adb7afb56c52_15 e c
example : tests check_adb7afb56c52_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阳江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab5466a561e3
原文节选
第二十二条（节选）　鼓励社会各界向城市生活垃圾分类事业捐助资金和设施设备。
鼓励事项
-/
def check_adb7afb56c52_22 : Rule := ⟨.encourage, "", none, "社会各界向城市生活垃圾分类事业捐助资金和设施设备"⟩
theorem rule_adb7afb56c52_22 (e : Evidence) (c : Claim) :
    review check_adb7afb56c52_22 e c = .matchesText ↔ applies check_adb7afb56c52_22 e c :=
  matches_iff check_adb7afb56c52_22 e c
example : tests check_adb7afb56c52_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阳江市春砂仁保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b5f7ea56951
原文节选
第十一条（节选）　鼓励创新林地整合模式促进阳春砂规模种植。
鼓励事项
-/
def check_d2e7cee29fa4_11 : Rule := ⟨.encourage, "", none, "创新林地整合模式促进阳春砂规模种植"⟩
theorem rule_d2e7cee29fa4_11 (e : Evidence) (c : Claim) :
    review check_d2e7cee29fa4_11 e c = .matchesText ↔ applies check_d2e7cee29fa4_11 e c :=
  matches_iff check_d2e7cee29fa4_11 e c
example : tests check_d2e7cee29fa4_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阳江市水产养殖尾水污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194ded876aa037b
原文节选
第二十一条（节选）　支持符合法律规定的机关和有关组织依法对水产养殖尾水污染水环境、破坏水生态等损害社会公共利益的行为提起公益诉讼。
支持事项
-/
def check_9c88f3b46281_21 : Rule := ⟨.support, "", none, "符合法律规定的机关和有关组织依法对水产养殖尾水污染水环境、破坏水生态等损害社会公共利益的行为提起公益诉讼"⟩
theorem rule_9c88f3b46281_21 (e : Evidence) (c : Claim) :
    review check_9c88f3b46281_21 e c = .matchesText ↔ applies check_9c88f3b46281_21 e c :=
  matches_iff check_9c88f3b46281_21 e c
example : tests check_9c88f3b46281_21 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阳江市漠阳江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9212f8b6946
原文节选
第九条（节选）　鼓励和支持公民、法人和其他组织通过开展志愿服务、成立民间环保组织等方式参与漠阳江流域水质保护。
鼓励与支持事项
-/
def check_324fa73f4996_9 : Rule := ⟨.both, "", none, "公民、法人和其他组织通过开展志愿服务、成立民间环保组织等方式参与漠阳江流域水质保护"⟩
theorem rule_324fa73f4996_9 (e : Evidence) (c : Claim) :
    review check_324fa73f4996_9 e c = .matchesText ↔ applies check_324fa73f4996_9 e c :=
  matches_iff check_324fa73f4996_9 e c
example : tests check_324fa73f4996_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
