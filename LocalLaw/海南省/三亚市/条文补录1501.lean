import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《三亚市历史文化名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179b256fbbe23a4
原文节选
第八条（节选）　鼓励企事业单位、社会组织和个人通过捐赠、资助、志愿服务等形式参与历史文化名镇、名村的保护、利用工作。
鼓励事项
-/
def check_f3a2a7d50f39_8 : Rule := ⟨.encourage, "", none, "企事业单位、社会组织和个人通过捐赠、资助、志愿服务等形式参与历史文化名镇、名村的保护、利用工作"⟩
theorem rule_f3a2a7d50f39_8 (e : Evidence) (c : Claim) :
    review check_f3a2a7d50f39_8 e c = .matchesText ↔ applies check_f3a2a7d50f39_8 e c :=
  matches_iff check_f3a2a7d50f39_8 e c
example : tests check_f3a2a7d50f39_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《三亚市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bfbd76cf2340
原文节选
第十二条（节选）　鼓励国家机关、企业事业单位、人民团体和其他社会组织对其工作人员的文明行为给予褒扬。
鼓励事项
-/
def check_0dba877a5a9f_12 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位、人民团体和其他社会组织对其工作人员的文明行为给予褒扬"⟩
theorem rule_0dba877a5a9f_12 (e : Evidence) (c : Claim) :
    review check_0dba877a5a9f_12 e c = .matchesText ↔ applies check_0dba877a5a9f_12 e c :=
  matches_iff check_0dba877a5a9f_12 e c
example : tests check_0dba877a5a9f_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文节选
第九条（节选）　鼓励和支持志愿服务组织和志愿者参与爱国卫生工作。
鼓励与支持事项
-/
def check_d457c7ee24ad_9 : Rule := ⟨.both, "", none, "志愿服务组织和志愿者参与爱国卫生工作"⟩
theorem rule_d457c7ee24ad_9 (e : Evidence) (c : Claim) :
    review check_d457c7ee24ad_9 e c = .matchesText ↔ applies check_d457c7ee24ad_9 e c :=
  matches_iff check_d457c7ee24ad_9 e c
example : tests check_d457c7ee24ad_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《三亚市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eeed0c8aa43e2
原文节选
第十条（节选）　鼓励乘客电梯配备或者加装电梯运行远程监测装置、电梯应急平层装置、备用电源、视频监控、电梯机房空气调节器等设施、设备。
鼓励事项
-/
def check_c81e1785719e_10 : Rule := ⟨.encourage, "", none, "乘客电梯配备或者加装电梯运行远程监测装置、电梯应急平层装置、备用电源、视频监控、电梯机房空气调节器等设施、设备"⟩
theorem rule_c81e1785719e_10 (e : Evidence) (c : Claim) :
    review check_c81e1785719e_10 e c = .matchesText ↔ applies check_c81e1785719e_10 e c :=
  matches_iff check_c81e1785719e_10 e c
example : tests check_c81e1785719e_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
