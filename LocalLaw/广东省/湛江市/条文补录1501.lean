import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第三十条（节选）　鼓励供水、供电、供气、通信网络、邮政等公用企事业单位为市场主体提供上门服务、网上办理、移动支付、线上查询等便利业务。
鼓励事项
-/
def check_5f37970b3d5d_30 : Rule := ⟨.encourage, "", none, "供水、供电、供气、通信网络、邮政等公用企事业单位为市场主体提供上门服务、网上办理、移动支付、线上查询等便利业务"⟩
theorem rule_5f37970b3d5d_30 (e : Evidence) (c : Claim) :
    review check_5f37970b3d5d_30 e c = .matchesText ↔ applies check_5f37970b3d5d_30 e c :=
  matches_iff check_5f37970b3d5d_30 e c
example : tests check_5f37970b3d5d_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文节选
第二十四条（节选）　鼓励和支持党员业主成为物业管理委员会的成员。
鼓励与支持事项
-/
def check_fe565ba2ea69_24 : Rule := ⟨.both, "", none, "党员业主成为物业管理委员会的成员"⟩
theorem rule_fe565ba2ea69_24 (e : Evidence) (c : Claim) :
    review check_fe565ba2ea69_24 e c = .matchesText ↔ applies check_fe565ba2ea69_24 e c :=
  matches_iff check_fe565ba2ea69_24 e c
example : tests check_fe565ba2ea69_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湛江市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e
原文节选
第十七条（节选）　鼓励单位和个人主动置换和报废不符合国家标准的电动自行车。
鼓励事项
-/
def check_78d00f07eaef_17 : Rule := ⟨.encourage, "", none, "单位和个人主动置换和报废不符合国家标准的电动自行车"⟩
theorem rule_78d00f07eaef_17 (e : Evidence) (c : Claim) :
    review check_78d00f07eaef_17 e c = .matchesText ↔ applies check_78d00f07eaef_17 e c :=
  matches_iff check_78d00f07eaef_17 e c
example : tests check_78d00f07eaef_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湛江市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e
原文节选
第十八条（节选）　鼓励电动自行车所有人购买第三者责任险等相关保险；
鼓励事项
-/
def check_78d00f07eaef_18 : Rule := ⟨.encourage, "", none, "电动自行车所有人购买第三者责任险等相关保险"⟩
theorem rule_78d00f07eaef_18 (e : Evidence) (c : Claim) :
    review check_78d00f07eaef_18 e c = .matchesText ↔ applies check_78d00f07eaef_18 e c :=
  matches_iff check_78d00f07eaef_18 e c
example : tests check_78d00f07eaef_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湛江市红树林湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e6ad55e0f35
原文节选
第五条（节选）　鼓励公民、法人和其他组织以投资、捐资、认种、认养、志愿服务等方式参与红树林的保护。
鼓励事项
-/
def check_40ff8699c5b7_5 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织以投资、捐资、认种、认养、志愿服务等方式参与红树林的保护"⟩
theorem rule_40ff8699c5b7_5 (e : Evidence) (c : Claim) :
    review check_40ff8699c5b7_5 e c = .matchesText ↔ applies check_40ff8699c5b7_5 e c :=
  matches_iff check_40ff8699c5b7_5 e c
example : tests check_40ff8699c5b7_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《湛江市鹤地水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdb362cd5270
原文节选
第十五条（节选）　鼓励在鹤地水库饮用水水源保护区种植水源涵养林和水土保持林。
鼓励事项
-/
def check_ee0619a55864_15 : Rule := ⟨.encourage, "", none, "在鹤地水库饮用水水源保护区种植水源涵养林和水土保持林"⟩
theorem rule_ee0619a55864_15 (e : Evidence) (c : Claim) :
    review check_ee0619a55864_15 e c = .matchesText ↔ applies check_ee0619a55864_15 e c :=
  matches_iff check_ee0619a55864_15 e c
example : tests check_ee0619a55864_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
