import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《淮北市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd
原文节选
第四条（节选）　鼓励家庭成员与老年人共同居住或者就近居住；
鼓励事项
-/
def check_3ac151d1dd43_4 : Rule := ⟨.encourage, "", none, "家庭成员与老年人共同居住或者就近居住"⟩
theorem rule_3ac151d1dd43_4 (e : Evidence) (c : Claim) :
    review check_3ac151d1dd43_4 e c = .matchesText ↔ applies check_3ac151d1dd43_4 e c :=
  matches_iff check_3ac151d1dd43_4 e c
example : tests check_3ac151d1dd43_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮北市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd
原文节选
第二十五条（节选）　鼓励和支持居家养老服务机构投保责任保险。
鼓励与支持事项
-/
def check_3ac151d1dd43_25 : Rule := ⟨.both, "", none, "居家养老服务机构投保责任保险"⟩
theorem rule_3ac151d1dd43_25 (e : Evidence) (c : Claim) :
    review check_3ac151d1dd43_25 e c = .matchesText ↔ applies check_3ac151d1dd43_25 e c :=
  matches_iff check_3ac151d1dd43_25 e c
example : tests check_3ac151d1dd43_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮北市建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc61f7e67077c
原文节选
第七条（节选）　鼓励新建居住建筑实施全装修方式。
鼓励事项
-/
def check_0ce9a52758d8_7 : Rule := ⟨.encourage, "", none, "新建居住建筑实施全装修方式"⟩
theorem rule_0ce9a52758d8_7 (e : Evidence) (c : Claim) :
    review check_0ce9a52758d8_7 e c = .matchesText ↔ applies check_0ce9a52758d8_7 e c :=
  matches_iff check_0ce9a52758d8_7 e c
example : tests check_0ce9a52758d8_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第十七条（节选）　鼓励单位和个人将收藏的淮海战役可移动红色物质资源捐赠或者出借给收藏、研究单位进行展览和研究。
鼓励事项
-/
def check_d47625cdd606_17 : Rule := ⟨.encourage, "", none, "单位和个人将收藏的淮海战役可移动红色物质资源捐赠或者出借给收藏、研究单位进行展览和研究"⟩
theorem rule_d47625cdd606_17 (e : Evidence) (c : Claim) :
    review check_d47625cdd606_17 e c = .matchesText ↔ applies check_d47625cdd606_17 e c :=
  matches_iff check_d47625cdd606_17 e c
example : tests check_d47625cdd606_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第二十四条（节选）　鼓励在淮海战役旧址、遗址、代表性建筑、纪念设施或者场所开展参观学习、缅怀纪念、入党入团入队仪式、主题党日、现场党课等活动。
鼓励事项
-/
def check_d47625cdd606_24 : Rule := ⟨.encourage, "", none, "在淮海战役旧址、遗址、代表性建筑、纪念设施或者场所开展参观学习、缅怀纪念、入党入团入队仪式、主题党日、现场党课等活动"⟩
theorem rule_d47625cdd606_24 (e : Evidence) (c : Claim) :
    review check_d47625cdd606_24 e c = .matchesText ↔ applies check_d47625cdd606_24 e c :=
  matches_iff check_d47625cdd606_24 e c
example : tests check_d47625cdd606_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第二十七条（节选）　鼓励文艺表演团体、文艺工作者、演出场所经营单位等开展淮海战役红色主题文艺作品创作、展演展映等活动。
鼓励事项
-/
def check_d47625cdd606_27 : Rule := ⟨.encourage, "", none, "文艺表演团体、文艺工作者、演出场所经营单位等开展淮海战役红色主题文艺作品创作、展演展映等活动"⟩
theorem rule_d47625cdd606_27 (e : Evidence) (c : Claim) :
    review check_d47625cdd606_27 e c = .matchesText ↔ applies check_d47625cdd606_27 e c :=
  matches_iff check_d47625cdd606_27 e c
example : tests check_d47625cdd606_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第二十八条（节选）　鼓励档案馆、党史馆、博物馆、纪念馆、图书馆等收藏单位或者个人开展专题展览、公益讲座、阅读推广等传承弘扬活动。
鼓励事项
-/
def check_d47625cdd606_28 : Rule := ⟨.encourage, "", none, "档案馆、党史馆、博物馆、纪念馆、图书馆等收藏单位或者个人开展专题展览、公益讲座、阅读推广等传承弘扬活动"⟩
theorem rule_d47625cdd606_28 (e : Evidence) (c : Claim) :
    review check_d47625cdd606_28 e c = .matchesText ↔ applies check_d47625cdd606_28 e c :=
  matches_iff check_d47625cdd606_28 e c
example : tests check_d47625cdd606_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第二十九条（节选）　鼓励淮海战役旧址、遗址、代表性建筑、纪念设施或者场所管理单位与国家机关、社会团体、企业事业单位、基层群众性自治组织、驻地部队和其他组织等开展合作共建。
鼓励事项
-/
def check_d47625cdd606_29 : Rule := ⟨.encourage, "", none, "淮海战役旧址、遗址、代表性建筑、纪念设施或者场所管理单位与国家机关、社会团体、企业事业单位、基层群众性自治组织、驻地部队和其他组织等开展合作共建"⟩
theorem rule_d47625cdd606_29 (e : Evidence) (c : Claim) :
    review check_d47625cdd606_29 e c = .matchesText ↔ applies check_d47625cdd606_29 e c :=
  matches_iff check_d47625cdd606_29 e c
example : tests check_d47625cdd606_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮北市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c453d3d844ec9
原文节选
第十七条（节选）　鼓励高等院校、科研机构、企业等主体通过市场化机制引进各类科技人才和高层次科技团队。
鼓励事项
-/
def check_d14acd4ec34f_17 : Rule := ⟨.encourage, "", none, "高等院校、科研机构、企业等主体通过市场化机制引进各类科技人才和高层次科技团队"⟩
theorem rule_d14acd4ec34f_17 (e : Evidence) (c : Claim) :
    review check_d14acd4ec34f_17 e c = .matchesText ↔ applies check_d14acd4ec34f_17 e c :=
  matches_iff check_d14acd4ec34f_17 e c
example : tests check_d14acd4ec34f_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮北市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c453d3d844ec9
原文节选
第二十一条（节选）　支持将老旧商业设施、闲置楼宇、存量工业房产等按照规定转型为孵化载体。
支持事项
-/
def check_d14acd4ec34f_21 : Rule := ⟨.support, "", none, "将老旧商业设施、闲置楼宇、存量工业房产等按照规定转型为孵化载体"⟩
theorem rule_d14acd4ec34f_21 (e : Evidence) (c : Claim) :
    review check_d14acd4ec34f_21 e c = .matchesText ↔ applies check_d14acd4ec34f_21 e c :=
  matches_iff check_d14acd4ec34f_21 e c
example : tests check_d14acd4ec34f_21 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文节选
第二十三条（节选）　鼓励发展屋顶绿化、垂直绿化等多种形式的立体绿化和开放式绿化。
鼓励事项
-/
def check_846c0842bf23_23 : Rule := ⟨.encourage, "", none, "发展屋顶绿化、垂直绿化等多种形式的立体绿化和开放式绿化"⟩
theorem rule_846c0842bf23_23 (e : Evidence) (c : Claim) :
    review check_846c0842bf23_23 e c = .matchesText ↔ applies check_846c0842bf23_23 e c :=
  matches_iff check_846c0842bf23_23 e c
example : tests check_846c0842bf23_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《淮北市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b60f4248d00f9
原文节选
第十二条（节选）　鼓励电动自行车驾驶人投保第三者责任保险、人身伤害保险和财产损失保险。
鼓励事项
-/
def check_b6fb4ffae0f5_12 : Rule := ⟨.encourage, "", none, "电动自行车驾驶人投保第三者责任保险、人身伤害保险和财产损失保险"⟩
theorem rule_b6fb4ffae0f5_12 (e : Evidence) (c : Claim) :
    review check_b6fb4ffae0f5_12 e c = .matchesText ↔ applies check_b6fb4ffae0f5_12 e c :=
  matches_iff check_b6fb4ffae0f5_12 e c
example : tests check_b6fb4ffae0f5_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
