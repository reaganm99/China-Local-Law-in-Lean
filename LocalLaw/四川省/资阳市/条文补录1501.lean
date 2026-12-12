import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《资阳市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d896e075c
原文节选
第八条（节选）　鼓励社会力量通过志愿服务等方式参与山体保护。
鼓励事项
-/
def check_a770aac2e55d_8 : Rule := ⟨.encourage, "", none, "社会力量通过志愿服务等方式参与山体保护"⟩
theorem rule_a770aac2e55d_8 (e : Evidence) (c : Claim) :
    review check_a770aac2e55d_8 e c = .matchesText ↔ applies check_a770aac2e55d_8 e c :=
  matches_iff check_a770aac2e55d_8 e c
example : tests check_a770aac2e55d_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文节选
第九条（节选）　鼓励、支持单位和个人向需要帮助的环卫工人提供便利服务。
鼓励与支持事项
-/
def check_c5a06f06bd49_9 : Rule := ⟨.both, "", none, "单位和个人向需要帮助的环卫工人提供便利服务"⟩
theorem rule_c5a06f06bd49_9 (e : Evidence) (c : Claim) :
    review check_c5a06f06bd49_9 e c = .matchesText ↔ applies check_c5a06f06bd49_9 e c :=
  matches_iff check_c5a06f06bd49_9 e c
example : tests check_c5a06f06bd49_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《资阳市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df012c261d0f
原文节选
第十八条（节选）　鼓励自然人、法人和非法人组织以多种方式参与农贸市场建设。
鼓励事项
-/
def check_7783ed141a44_18 : Rule := ⟨.encourage, "", none, "自然人、法人和非法人组织以多种方式参与农贸市场建设"⟩
theorem rule_7783ed141a44_18 (e : Evidence) (c : Claim) :
    review check_7783ed141a44_18 e c = .matchesText ↔ applies check_7783ed141a44_18 e c :=
  matches_iff check_7783ed141a44_18 e c
example : tests check_7783ed141a44_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《资阳市城区建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d269c7958
原文节选
第十三条（节选）　鼓励建筑垃圾运输企业采用新型环保智能运输车辆。
鼓励事项
-/
def check_5652cb56fbaf_13 : Rule := ⟨.encourage, "", none, "建筑垃圾运输企业采用新型环保智能运输车辆"⟩
theorem rule_5652cb56fbaf_13 (e : Evidence) (c : Claim) :
    review check_5652cb56fbaf_13 e c = .matchesText ↔ applies check_5652cb56fbaf_13 e c :=
  matches_iff check_5652cb56fbaf_13 e c
example : tests check_5652cb56fbaf_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《资阳市城区建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d269c7958
原文节选
第十六条（节选）　鼓励社会资本投资建设和经营建筑垃圾消纳场所。
鼓励事项
-/
def check_5652cb56fbaf_16 : Rule := ⟨.encourage, "", none, "社会资本投资建设和经营建筑垃圾消纳场所"⟩
theorem rule_5652cb56fbaf_16 (e : Evidence) (c : Claim) :
    review check_5652cb56fbaf_16 e c = .matchesText ↔ applies check_5652cb56fbaf_16 e c :=
  matches_iff check_5652cb56fbaf_16 e c
example : tests check_5652cb56fbaf_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《资阳市安岳石刻保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee8ca2ef4b6d
原文节选
第十四条（节选）　鼓励将新技术、新方法运用于安岳石刻的保护。
鼓励事项
-/
def check_6ddd552e21a3_14 : Rule := ⟨.encourage, "", none, "将新技术、新方法运用于安岳石刻的保护"⟩
theorem rule_6ddd552e21a3_14 (e : Evidence) (c : Claim) :
    review check_6ddd552e21a3_14 e c = .matchesText ↔ applies check_6ddd552e21a3_14 e c :=
  matches_iff check_6ddd552e21a3_14 e c
example : tests check_6ddd552e21a3_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《资阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976
原文节选
第二十条（节选）　鼓励国家机关、企事业单位、社会团体、其他组织和个人为志愿服务等公益活动提供场所和其他便利条件。
鼓励事项
-/
def check_8467c397cbfe_20 : Rule := ⟨.encourage, "", none, "国家机关、企事业单位、社会团体、其他组织和个人为志愿服务等公益活动提供场所和其他便利条件"⟩
theorem rule_8467c397cbfe_20 (e : Evidence) (c : Claim) :
    review check_8467c397cbfe_20 e c = .matchesText ↔ applies check_8467c397cbfe_20 e c :=
  matches_iff check_8467c397cbfe_20 e c
example : tests check_8467c397cbfe_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
