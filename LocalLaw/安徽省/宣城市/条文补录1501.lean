import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《宣城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560dd979f3f61
原文节选
第十七条（节选）　支持经济困难的失能、残疾、高龄等老年人家庭实施适老化改造。
支持事项
-/
def check_045075261cb0_17 : Rule := ⟨.support, "", none, "经济困难的失能、残疾、高龄等老年人家庭实施适老化改造"⟩
theorem rule_045075261cb0_17 (e : Evidence) (c : Claim) :
    review check_045075261cb0_17 e c = .matchesText ↔ applies check_045075261cb0_17 e c :=
  matches_iff check_045075261cb0_17 e c
example : tests check_045075261cb0_17 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宣城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560dd979f3f61
原文节选
第十九条（节选）　鼓励老年助餐服务企业（组织）根据老年人年龄、经济状况等条件设定不同层次的优惠政策。
鼓励事项
-/
def check_045075261cb0_19 : Rule := ⟨.encourage, "", none, "老年助餐服务企业（组织）根据老年人年龄、经济状况等条件设定不同层次的优惠政策"⟩
theorem rule_045075261cb0_19 (e : Evidence) (c : Claim) :
    review check_045075261cb0_19 e c = .matchesText ↔ applies check_045075261cb0_19 e c :=
  matches_iff check_045075261cb0_19 e c
example : tests check_045075261cb0_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宣城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560dd979f3f61
原文节选
第二十条（节选）　鼓励低龄健康老年人帮助其他有需要的老年人。
鼓励事项
-/
def check_045075261cb0_20 : Rule := ⟨.encourage, "", none, "低龄健康老年人帮助其他有需要的老年人"⟩
theorem rule_045075261cb0_20 (e : Evidence) (c : Claim) :
    review check_045075261cb0_20 e c = .matchesText ↔ applies check_045075261cb0_20 e c :=
  matches_iff check_045075261cb0_20 e c
example : tests check_045075261cb0_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宣城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560dd979f3f61
原文节选
第二十一条（节选）　鼓励有条件的居民委员会、村民委员会、集体经济组织依法将集体经济收益用于本地老年人的居家养老服务需求。
鼓励事项
-/
def check_045075261cb0_21 : Rule := ⟨.encourage, "", some "有条件的", "居民委员会、村民委员会、集体经济组织依法将集体经济收益用于本地老年人的居家养老服务需求"⟩
theorem rule_045075261cb0_21 (e : Evidence) (c : Claim) :
    review check_045075261cb0_21 e c = .matchesText ↔ applies check_045075261cb0_21 e c :=
  matches_iff check_045075261cb0_21 e c
example : tests check_045075261cb0_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宣城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560dd979f3f61
原文节选
第二十四条（节选）　鼓励在居家养老服务中采用信息化、智慧化产品。
鼓励事项
-/
def check_045075261cb0_24 : Rule := ⟨.encourage, "", none, "在居家养老服务中采用信息化、智慧化产品"⟩
theorem rule_045075261cb0_24 (e : Evidence) (c : Claim) :
    review check_045075261cb0_24 e c = .matchesText ↔ applies check_045075261cb0_24 e c :=
  matches_iff check_045075261cb0_24 e c
example : tests check_045075261cb0_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第十九条（节选）　鼓励企业、社会组织对其职工、会员的文明行为进行表彰奖励。
鼓励事项
-/
def check_ee2f43aacf4d_19 : Rule := ⟨.encourage, "", none, "企业、社会组织对其职工、会员的文明行为进行表彰奖励"⟩
theorem rule_ee2f43aacf4d_19 (e : Evidence) (c : Claim) :
    review check_ee2f43aacf4d_19 e c = .matchesText ↔ applies check_ee2f43aacf4d_19 e c :=
  matches_iff check_ee2f43aacf4d_19 e c
example : tests check_ee2f43aacf4d_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第二十三条（节选）　鼓励公民为需要急救的人员拨打急救电话呼救；
鼓励事项
-/
def check_ee2f43aacf4d_23 : Rule := ⟨.encourage, "", none, "公民为需要急救的人员拨打急救电话呼救"⟩
theorem rule_ee2f43aacf4d_23 (e : Evidence) (c : Claim) :
    review check_ee2f43aacf4d_23 e c = .matchesText ↔ applies check_ee2f43aacf4d_23 e c :=
  matches_iff check_ee2f43aacf4d_23 e c
example : tests check_ee2f43aacf4d_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第二十五条（节选）　鼓励、支持公民参加志愿服务活动和依法设立志愿服务组织。
鼓励与支持事项
-/
def check_ee2f43aacf4d_25 : Rule := ⟨.both, "", none, "公民参加志愿服务活动和依法设立志愿服务组织"⟩
theorem rule_ee2f43aacf4d_25 (e : Evidence) (c : Claim) :
    review check_ee2f43aacf4d_25 e c = .matchesText ↔ applies check_ee2f43aacf4d_25 e c :=
  matches_iff check_ee2f43aacf4d_25 e c
example : tests check_ee2f43aacf4d_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第二十六条（节选）　鼓励在公共场所及女职工集中的国家机关、企事业单位配备独立的母婴室。
鼓励事项
-/
def check_ee2f43aacf4d_26 : Rule := ⟨.encourage, "", none, "在公共场所及女职工集中的国家机关、企事业单位配备独立的母婴室"⟩
theorem rule_ee2f43aacf4d_26 (e : Evidence) (c : Claim) :
    review check_ee2f43aacf4d_26 e c = .matchesText ↔ applies check_ee2f43aacf4d_26 e c :=
  matches_iff check_ee2f43aacf4d_26 e c
example : tests check_ee2f43aacf4d_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第二十八条（节选）　鼓励和支持开展文明城市、文明单位、文明村镇（社区）、文明家庭、文明校园、文明市民等群众性精神文明创建活动。
鼓励与支持事项
-/
def check_ee2f43aacf4d_28 : Rule := ⟨.both, "", none, "开展文明城市、文明单位、文明村镇（社区）、文明家庭、文明校园、文明市民等群众性精神文明创建活动"⟩
theorem rule_ee2f43aacf4d_28 (e : Evidence) (c : Claim) :
    review check_ee2f43aacf4d_28 e c = .matchesText ↔ applies check_ee2f43aacf4d_28 e c :=
  matches_iff check_ee2f43aacf4d_28 e c
example : tests check_ee2f43aacf4d_28 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
