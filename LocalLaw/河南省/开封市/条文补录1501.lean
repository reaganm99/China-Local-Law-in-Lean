import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
原文节选
第三十一条（节选）　支持在新能源、金融、知识产权、电子商务等专业领域建立调解、仲裁等非诉讼纠纷解决机制。
支持事项
-/
def check_d65569935e14_31 : Rule := ⟨.support, "", none, "在新能源、金融、知识产权、电子商务等专业领域建立调解、仲裁等非诉讼纠纷解决机制"⟩
theorem rule_d65569935e14_31 (e : Evidence) (c : Claim) :
    review check_d65569935e14_31 e c = .matchesText ↔ applies check_d65569935e14_31 e c :=
  matches_iff check_d65569935e14_31 e c
example : tests check_d65569935e14_31 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文节选
第三十条（节选）　鼓励公益性机构停车场的免费停放时间适当延长。
鼓励事项
-/
def check_222aa06450e5_30 : Rule := ⟨.encourage, "", none, "公益性机构停车场的免费停放时间适当延长"⟩
theorem rule_222aa06450e5_30 (e : Evidence) (c : Claim) :
    review check_222aa06450e5_30 e c = .matchesText ↔ applies check_222aa06450e5_30 e c :=
  matches_iff check_222aa06450e5_30 e c
example : tests check_222aa06450e5_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文节选
第十六条（节选）　鼓励建设林荫停车场。
鼓励事项
-/
def check_025ff1eca78b_16 : Rule := ⟨.encourage, "", none, "建设林荫停车场"⟩
theorem rule_025ff1eca78b_16 (e : Evidence) (c : Claim) :
    review check_025ff1eca78b_16 e c = .matchesText ↔ applies check_025ff1eca78b_16 e c :=
  matches_iff check_025ff1eca78b_16 e c
example : tests check_025ff1eca78b_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《开封市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c
原文节选
第六条（节选）　支持家庭成员参加养老照护技能培训。
支持事项
-/
def check_31f37b2dcf2a_6 : Rule := ⟨.support, "", none, "家庭成员参加养老照护技能培训"⟩
theorem rule_31f37b2dcf2a_6 (e : Evidence) (c : Claim) :
    review check_31f37b2dcf2a_6 e c = .matchesText ↔ applies check_31f37b2dcf2a_6 e c :=
  matches_iff check_31f37b2dcf2a_6 e c
example : tests check_31f37b2dcf2a_6 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《开封市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c
原文节选
第八条（节选）　鼓励和支持国有企业、事业单位盘活闲置房产开展居家社区养老服务；
鼓励与支持事项
-/
def check_31f37b2dcf2a_8 : Rule := ⟨.both, "", none, "国有企业、事业单位盘活闲置房产开展居家社区养老服务"⟩
theorem rule_31f37b2dcf2a_8 (e : Evidence) (c : Claim) :
    review check_31f37b2dcf2a_8 e c = .matchesText ↔ applies check_31f37b2dcf2a_8 e c :=
  matches_iff check_31f37b2dcf2a_8 e c
example : tests check_31f37b2dcf2a_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《开封市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c
原文节选
第二十一条（节选）　鼓励社会力量兴办康复辅助器具社区租赁服务企业。
鼓励事项
-/
def check_31f37b2dcf2a_21 : Rule := ⟨.encourage, "", none, "社会力量兴办康复辅助器具社区租赁服务企业"⟩
theorem rule_31f37b2dcf2a_21 (e : Evidence) (c : Claim) :
    review check_31f37b2dcf2a_21 e c = .matchesText ↔ applies check_31f37b2dcf2a_21 e c :=
  matches_iff check_31f37b2dcf2a_21 e c
example : tests check_31f37b2dcf2a_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《开封市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c
原文节选
第二十三条（节选）　鼓励国家机关工作人员和企业事业单位职工、在校学生等参加居家社区养老志愿服务活动。
鼓励事项
-/
def check_31f37b2dcf2a_23 : Rule := ⟨.encourage, "", none, "国家机关工作人员和企业事业单位职工、在校学生等参加居家社区养老志愿服务活动"⟩
theorem rule_31f37b2dcf2a_23 (e : Evidence) (c : Claim) :
    review check_31f37b2dcf2a_23 e c = .matchesText ↔ applies check_31f37b2dcf2a_23 e c :=
  matches_iff check_31f37b2dcf2a_23 e c
example : tests check_31f37b2dcf2a_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《开封市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef9a1ec05824
原文节选
第二十四条（节选）　鼓励国家机关、群团组织、企业事业单位、社会组织向社会公众免费开放厕所、停车泊位、体育设施等；
鼓励事项
-/
def check_5f2e532f03ce_24 : Rule := ⟨.encourage, "", none, "国家机关、群团组织、企业事业单位、社会组织向社会公众免费开放厕所、停车泊位、体育设施等"⟩
theorem rule_5f2e532f03ce_24 (e : Evidence) (c : Claim) :
    review check_5f2e532f03ce_24 e c = .matchesText ↔ applies check_5f2e532f03ce_24 e c :=
  matches_iff check_5f2e532f03ce_24 e c
example : tests check_5f2e532f03ce_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《开封市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef9a1ec05824
原文节选
第二十五条（节选）　鼓励自媒体创作、传播积极健康、向上向善的文化产品。
鼓励事项
-/
def check_5f2e532f03ce_25 : Rule := ⟨.encourage, "", none, "自媒体创作、传播积极健康、向上向善的文化产品"⟩
theorem rule_5f2e532f03ce_25 (e : Evidence) (c : Claim) :
    review check_5f2e532f03ce_25 e c = .matchesText ↔ applies check_5f2e532f03ce_25 e c :=
  matches_iff check_5f2e532f03ce_25 e c
example : tests check_5f2e532f03ce_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文节选
第三十五条（节选）　鼓励在城市水域内航行或者停泊的船舶使用清洁能源。
鼓励事项
-/
def check_f8defeea56dd_35 : Rule := ⟨.encourage, "", none, "在城市水域内航行或者停泊的船舶使用清洁能源"⟩
theorem rule_f8defeea56dd_35 (e : Evidence) (c : Claim) :
    review check_f8defeea56dd_35 e c = .matchesText ↔ applies check_f8defeea56dd_35 e c :=
  matches_iff check_f8defeea56dd_35 e c
example : tests check_f8defeea56dd_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文节选
第八条（节选）　鼓励和支持公民、法人和其他组织参与贾鲁河流域生态环境保护和修复、资源开发和节约利用、促进高质量发展的活动。
鼓励与支持事项
-/
def check_f66a9407ccef_8 : Rule := ⟨.both, "", none, "公民、法人和其他组织参与贾鲁河流域生态环境保护和修复、资源开发和节约利用、促进高质量发展的活动"⟩
theorem rule_f66a9407ccef_8 (e : Evidence) (c : Claim) :
    review check_f66a9407ccef_8 e c = .matchesText ↔ applies check_f66a9407ccef_8 e c :=
  matches_iff check_f66a9407ccef_8 e c
example : tests check_f66a9407ccef_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文节选
第三十六条（节选）　鼓励在贾鲁河水域内航行或者停泊的船舶使用符合国家标准的清洁能源。
鼓励事项
-/
def check_f66a9407ccef_36 : Rule := ⟨.encourage, "", none, "在贾鲁河水域内航行或者停泊的船舶使用符合国家标准的清洁能源"⟩
theorem rule_f66a9407ccef_36 (e : Evidence) (c : Claim) :
    review check_f66a9407ccef_36 e c = .matchesText ↔ applies check_f66a9407ccef_36 e c :=
  matches_iff check_f66a9407ccef_36 e c
example : tests check_f66a9407ccef_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文节选
第四十五条（节选）　鼓励高等院校、文化事业单位和个人从事贾鲁河流域文化遗产保护科学研究。
鼓励事项
-/
def check_f66a9407ccef_45 : Rule := ⟨.encourage, "", none, "高等院校、文化事业单位和个人从事贾鲁河流域文化遗产保护科学研究"⟩
theorem rule_f66a9407ccef_45 (e : Evidence) (c : Claim) :
    review check_f66a9407ccef_45 e c = .matchesText ↔ applies check_f66a9407ccef_45 e c :=
  matches_iff check_f66a9407ccef_45 e c
example : tests check_f66a9407ccef_45 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
