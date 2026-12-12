import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文节选
第八条（节选）　支持、鼓励物业服务企业加入行业协会。
鼓励与支持事项
-/
def check_a7d2d527fada_8 : Rule := ⟨.both, "", none, "物业服务企业加入行业协会"⟩
theorem rule_a7d2d527fada_8 (e : Evidence) (c : Claim) :
    review check_a7d2d527fada_8 e c = .matchesText ↔ applies check_a7d2d527fada_8 e c :=
  matches_iff check_a7d2d527fada_8 e c
example : tests check_a7d2d527fada_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文节选
第九条（节选）　支持社会资本参与老旧小区综合整治和物业管理。
支持事项
-/
def check_a7d2d527fada_9 : Rule := ⟨.support, "", none, "社会资本参与老旧小区综合整治和物业管理"⟩
theorem rule_a7d2d527fada_9 (e : Evidence) (c : Claim) :
    review check_a7d2d527fada_9 e c = .matchesText ↔ applies check_a7d2d527fada_9 e c :=
  matches_iff check_a7d2d527fada_9 e c
example : tests check_a7d2d527fada_9 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宜春市居民住宅区消防安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3a36fe054f11
原文节选
第七条（节选）　鼓励机关、团体、企业事业单位和其他组织建设电动自行车充电设施并对社会开放。
鼓励事项
-/
def check_480bd6c2e2fc_7 : Rule := ⟨.encourage, "", none, "机关、团体、企业事业单位和其他组织建设电动自行车充电设施并对社会开放"⟩
theorem rule_480bd6c2e2fc_7 (e : Evidence) (c : Claim) :
    review check_480bd6c2e2fc_7 e c = .matchesText ↔ applies check_480bd6c2e2fc_7 e c :=
  matches_iff check_480bd6c2e2fc_7 e c
example : tests check_480bd6c2e2fc_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宜春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c
原文节选
第十八条（节选）　鼓励机关、社会团体、企业事业单位和其他组织对其工作人员的文明行为进行表彰。
鼓励事项
-/
def check_380079c54302_18 : Rule := ⟨.encourage, "", none, "机关、社会团体、企业事业单位和其他组织对其工作人员的文明行为进行表彰"⟩
theorem rule_380079c54302_18 (e : Evidence) (c : Claim) :
    review check_380079c54302_18 e c = .matchesText ↔ applies check_380079c54302_18 e c :=
  matches_iff check_380079c54302_18 e c
example : tests check_380079c54302_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宜春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c
原文节选
第十九条（节选）　鼓励、支持开展文明村镇、文明单位、文明家庭、文明校园、文明社区、文明窗口、文明商户等各类群众性精神文明创建活动。
鼓励与支持事项
-/
def check_380079c54302_19 : Rule := ⟨.both, "", none, "开展文明村镇、文明单位、文明家庭、文明校园、文明社区、文明窗口、文明商户等各类群众性精神文明创建活动"⟩
theorem rule_380079c54302_19 (e : Evidence) (c : Claim) :
    review check_380079c54302_19 e c = .matchesText ↔ applies check_380079c54302_19 e c :=
  matches_iff check_380079c54302_19 e c
example : tests check_380079c54302_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宜春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c
原文节选
第二十三条（节选）　鼓励相关单位在公共场所设置急救设施。
鼓励事项
-/
def check_380079c54302_23 : Rule := ⟨.encourage, "", none, "相关单位在公共场所设置急救设施"⟩
theorem rule_380079c54302_23 (e : Evidence) (c : Claim) :
    review check_380079c54302_23 e c = .matchesText ↔ applies check_380079c54302_23 e c :=
  matches_iff check_380079c54302_23 e c
example : tests check_380079c54302_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文节选
第八条（节选）　鼓励工会、共青团、妇联、志愿者组织、环保组织等做好生活垃圾分类的宣传、培训和动员工作。
鼓励事项
-/
def check_7f6cc3eec192_8 : Rule := ⟨.encourage, "", none, "工会、共青团、妇联、志愿者组织、环保组织等做好生活垃圾分类的宣传、培训和动员工作"⟩
theorem rule_7f6cc3eec192_8 (e : Evidence) (c : Claim) :
    review check_7f6cc3eec192_8 e c = .matchesText ↔ applies check_7f6cc3eec192_8 e c :=
  matches_iff check_7f6cc3eec192_8 e c
example : tests check_7f6cc3eec192_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江西武功山风景名胜区——宜春明月山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
原文节选
第十二条（节选）　鼓励旅游者自带垃圾下山。
鼓励事项
-/
def check_18a097ee3813_12 : Rule := ⟨.encourage, "", none, "旅游者自带垃圾下山"⟩
theorem rule_18a097ee3813_12 (e : Evidence) (c : Claim) :
    review check_18a097ee3813_12 e c = .matchesText ↔ applies check_18a097ee3813_12 e c :=
  matches_iff check_18a097ee3813_12 e c
example : tests check_18a097ee3813_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
