import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《海口市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488ce70d454f3
原文节选
第二十条（节选）　鼓励在传统村落较为集中的区域设立传统村落集中连片保护利用示范区。
鼓励事项
-/
def check_4ad65a9a9418_20 : Rule := ⟨.encourage, "", none, "在传统村落较为集中的区域设立传统村落集中连片保护利用示范区"⟩
theorem rule_4ad65a9a9418_20 (e : Evidence) (c : Claim) :
    review check_4ad65a9a9418_20 e c = .matchesText ↔ applies check_4ad65a9a9418_20 e c :=
  matches_iff check_4ad65a9a9418_20 e c
example : tests check_4ad65a9a9418_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海口市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e2a2a22121f48
原文节选
第二十二条（节选）　鼓励社会资本参与会展业市场开发、会展场馆和配套设施建设。
鼓励事项
-/
def check_a0e81457488b_22 : Rule := ⟨.encourage, "", none, "社会资本参与会展业市场开发、会展场馆和配套设施建设"⟩
theorem rule_a0e81457488b_22 (e : Evidence) (c : Claim) :
    review check_a0e81457488b_22 e c = .matchesText ↔ applies check_a0e81457488b_22 e c :=
  matches_iff check_a0e81457488b_22 e c
example : tests check_a0e81457488b_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第七条（节选）　鼓励自然人、法人或者其他组织以多种方式参与公园建设和管理。
鼓励事项
-/
def check_91a3e2e534f7_7 : Rule := ⟨.encourage, "", none, "自然人、法人或者其他组织以多种方式参与公园建设和管理"⟩
theorem rule_91a3e2e534f7_7 (e : Evidence) (c : Claim) :
    review check_91a3e2e534f7_7 e c = .matchesText ↔ applies check_91a3e2e534f7_7 e c :=
  matches_iff check_91a3e2e534f7_7 e c
example : tests check_91a3e2e534f7_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海口市农村人居环境整治规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9b11816b49ca
原文节选
第十四条（节选）　鼓励农村生活垃圾收运处置市场化。
鼓励事项
-/
def check_11d69a996a9d_14 : Rule := ⟨.encourage, "", none, "农村生活垃圾收运处置市场化"⟩
theorem rule_11d69a996a9d_14 (e : Evidence) (c : Claim) :
    review check_11d69a996a9d_14 e c = .matchesText ↔ applies check_11d69a996a9d_14 e c :=
  matches_iff check_11d69a996a9d_14 e c
example : tests check_11d69a996a9d_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第五条（节选）　鼓励单位和个人以捐赠、资助、提供技术服务或者提出建议等方式参与历史文化名城的保护。
鼓励事项
-/
def check_606fdc3be4c2_5 : Rule := ⟨.encourage, "", none, "单位和个人以捐赠、资助、提供技术服务或者提出建议等方式参与历史文化名城的保护"⟩
theorem rule_606fdc3be4c2_5 (e : Evidence) (c : Claim) :
    review check_606fdc3be4c2_5 e c = .matchesText ↔ applies check_606fdc3be4c2_5 e c :=
  matches_iff check_606fdc3be4c2_5 e c
example : tests check_606fdc3be4c2_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第四十六条（节选）　鼓励和支持企事业单位、社会团体和个人捐赠非物质文化遗产实物。
鼓励与支持事项
-/
def check_606fdc3be4c2_46 : Rule := ⟨.both, "", none, "企事业单位、社会团体和个人捐赠非物质文化遗产实物"⟩
theorem rule_606fdc3be4c2_46 (e : Evidence) (c : Claim) :
    review check_606fdc3be4c2_46 e c = .matchesText ↔ applies check_606fdc3be4c2_46 e c :=
  matches_iff check_606fdc3be4c2_46 e c
example : tests check_606fdc3be4c2_46 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海口市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f85814ff1
原文节选
第八条（节选）　鼓励单位和个人以捐资、认养等形式参与古树名木及古树后续资源的养护。
鼓励事项
-/
def check_d1ddec3364b8_8 : Rule := ⟨.encourage, "", none, "单位和个人以捐资、认养等形式参与古树名木及古树后续资源的养护"⟩
theorem rule_d1ddec3364b8_8 (e : Evidence) (c : Claim) :
    review check_d1ddec3364b8_8 e c = .matchesText ↔ applies check_d1ddec3364b8_8 e c :=
  matches_iff check_d1ddec3364b8_8 e c
example : tests check_d1ddec3364b8_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海口市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b99e50ca1319
原文节选
第十三条（节选）　鼓励企业事业单位、社会组织和个人依法兴办居家养老服务机构。
鼓励事项
-/
def check_53b99561f587_13 : Rule := ⟨.encourage, "", none, "企业事业单位、社会组织和个人依法兴办居家养老服务机构"⟩
theorem rule_53b99561f587_13 (e : Evidence) (c : Claim) :
    review check_53b99561f587_13 e c = .matchesText ↔ applies check_53b99561f587_13 e c :=
  matches_iff check_53b99561f587_13 e c
example : tests check_53b99561f587_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海口市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b99e50ca1319
原文节选
第十六条（节选）　鼓励企业事业单位、社会组织和个人兴办兼具医疗卫生资质和养老服务能力的医养结合机构。
鼓励事项
-/
def check_53b99561f587_16 : Rule := ⟨.encourage, "", none, "企业事业单位、社会组织和个人兴办兼具医疗卫生资质和养老服务能力的医养结合机构"⟩
theorem rule_53b99561f587_16 (e : Evidence) (c : Claim) :
    review check_53b99561f587_16 e c = .matchesText ↔ applies check_53b99561f587_16 e c :=
  matches_iff check_53b99561f587_16 e c
example : tests check_53b99561f587_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第八条（节选）　鼓励国内外企业和其他组织以及个人投资建设城市市政设施。
鼓励事项
-/
def check_49e1a0e23cd7_8 : Rule := ⟨.encourage, "", none, "国内外企业和其他组织以及个人投资建设城市市政设施"⟩
theorem rule_49e1a0e23cd7_8 (e : Evidence) (c : Claim) :
    review check_49e1a0e23cd7_8 e c = .matchesText ↔ applies check_49e1a0e23cd7_8 e c :=
  matches_iff check_49e1a0e23cd7_8 e c
example : tests check_49e1a0e23cd7_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第八条（节选）　鼓励通信运营商、广告运营商向社会免费发布志愿服务公益宣传信息。
鼓励事项
-/
def check_fd2b0c6a2d57_8 : Rule := ⟨.encourage, "", none, "通信运营商、广告运营商向社会免费发布志愿服务公益宣传信息"⟩
theorem rule_fd2b0c6a2d57_8 (e : Evidence) (c : Claim) :
    review check_fd2b0c6a2d57_8 e c = .matchesText ↔ applies check_fd2b0c6a2d57_8 e c :=
  matches_iff check_fd2b0c6a2d57_8 e c
example : tests check_fd2b0c6a2d57_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第二十九条（节选）　鼓励企业事业单位、基层群众性自治组织和其他组织为开展志愿服务提供场所和其他便利条件。
鼓励事项
-/
def check_fd2b0c6a2d57_29 : Rule := ⟨.encourage, "", none, "企业事业单位、基层群众性自治组织和其他组织为开展志愿服务提供场所和其他便利条件"⟩
theorem rule_fd2b0c6a2d57_29 (e : Evidence) (c : Claim) :
    review check_fd2b0c6a2d57_29 e c = .matchesText ↔ applies check_fd2b0c6a2d57_29 e c :=
  matches_iff check_fd2b0c6a2d57_29 e c
example : tests check_fd2b0c6a2d57_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第三十六条（节选）　鼓励对志愿服务活动进行捐赠、资助。
鼓励事项
-/
def check_fd2b0c6a2d57_36 : Rule := ⟨.encourage, "", none, "对志愿服务活动进行捐赠、资助"⟩
theorem rule_fd2b0c6a2d57_36 (e : Evidence) (c : Claim) :
    review check_fd2b0c6a2d57_36 e c = .matchesText ↔ applies check_fd2b0c6a2d57_36 e c :=
  matches_iff check_fd2b0c6a2d57_36 e c
example : tests check_fd2b0c6a2d57_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第三十七条（节选）　鼓励住宅房屋装饰装修时实施白蚁预防处理。
鼓励事项
-/
def check_60382a2061a4_37 : Rule := ⟨.encourage, "", none, "住宅房屋装饰装修时实施白蚁预防处理"⟩
theorem rule_60382a2061a4_37 (e : Evidence) (c : Claim) :
    review check_60382a2061a4_37 e c = .matchesText ↔ applies check_60382a2061a4_37 e c :=
  matches_iff check_60382a2061a4_37 e c
example : tests check_60382a2061a4_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海口市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
原文节选
第九条（节选）　鼓励推广和使用先进、实用的扬尘污染防治新技术、新设备。
鼓励事项
-/
def check_11e05a88ce23_9 : Rule := ⟨.encourage, "", none, "推广和使用先进、实用的扬尘污染防治新技术、新设备"⟩
theorem rule_11e05a88ce23_9 (e : Evidence) (c : Claim) :
    review check_11e05a88ce23_9 e c = .matchesText ↔ applies check_11e05a88ce23_9 e c :=
  matches_iff check_11e05a88ce23_9 e c
example : tests check_11e05a88ce23_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第九条（节选）　鼓励物业服务企业或者其他管理者安装智能管控系统等阻止电动自行车进入电梯的设施。
鼓励事项
-/
def check_bb1b3e249e94_9 : Rule := ⟨.encourage, "", none, "物业服务企业或者其他管理者安装智能管控系统等阻止电动自行车进入电梯的设施"⟩
theorem rule_bb1b3e249e94_9 (e : Evidence) (c : Claim) :
    review check_bb1b3e249e94_9 e c = .matchesText ↔ applies check_bb1b3e249e94_9 e c :=
  matches_iff check_bb1b3e249e94_9 e c
example : tests check_bb1b3e249e94_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第十六条（节选）　鼓励火灾高危单位聘用取得注册消防工程师执业资格或者工程类中级以上专业技术职称的人员担任消防安全管理人。
鼓励事项
-/
def check_bb1b3e249e94_16 : Rule := ⟨.encourage, "", none, "火灾高危单位聘用取得注册消防工程师执业资格或者工程类中级以上专业技术职称的人员担任消防安全管理人"⟩
theorem rule_bb1b3e249e94_16 (e : Evidence) (c : Claim) :
    review check_bb1b3e249e94_16 e c = .matchesText ↔ applies check_bb1b3e249e94_16 e c :=
  matches_iff check_bb1b3e249e94_16 e c
example : tests check_bb1b3e249e94_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第八条（节选）　鼓励国内外组织和个人通过捐赠、资助等形式参与爱国卫生工作。
鼓励事项
-/
def check_6b5b02c7cf71_8 : Rule := ⟨.encourage, "", none, "国内外组织和个人通过捐赠、资助等形式参与爱国卫生工作"⟩
theorem rule_6b5b02c7cf71_8 (e : Evidence) (c : Claim) :
    review check_6b5b02c7cf71_8 e c = .matchesText ↔ applies check_6b5b02c7cf71_8 e c :=
  matches_iff check_6b5b02c7cf71_8 e c
example : tests check_6b5b02c7cf71_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海口市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3
原文节选
第九条（节选）　鼓励国（境）内外组织和个人通过公益宣传、志愿服务、捐赠、投资等形式参与生活垃圾分类管理工作。
鼓励事项
-/
def check_3275fa3ccb9d_9 : Rule := ⟨.encourage, "", none, "国（境）内外组织和个人通过公益宣传、志愿服务、捐赠、投资等形式参与生活垃圾分类管理工作"⟩
theorem rule_3275fa3ccb9d_9 (e : Evidence) (c : Claim) :
    review check_3275fa3ccb9d_9 e c = .matchesText ↔ applies check_3275fa3ccb9d_9 e c :=
  matches_iff check_3275fa3ccb9d_9 e c
example : tests check_3275fa3ccb9d_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海口市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3
原文节选
第二十一条（节选）　鼓励商场、超市、便利店等经营场所设置便民回收点。
鼓励事项
-/
def check_3275fa3ccb9d_21 : Rule := ⟨.encourage, "", none, "商场、超市、便利店等经营场所设置便民回收点"⟩
theorem rule_3275fa3ccb9d_21 (e : Evidence) (c : Claim) :
    review check_3275fa3ccb9d_21 e c = .matchesText ↔ applies check_3275fa3ccb9d_21 e c :=
  matches_iff check_3275fa3ccb9d_21 e c
example : tests check_3275fa3ccb9d_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海口市社区居民委员会服务场所建设保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c62144ce2
原文节选
第十六条（节选）　鼓励单位、个人捐赠财产或者采取其他方式资助社区居委会服务场所建设。
鼓励事项
-/
def check_55762765ede7_16 : Rule := ⟨.encourage, "", none, "单位、个人捐赠财产或者采取其他方式资助社区居委会服务场所建设"⟩
theorem rule_55762765ede7_16 (e : Evidence) (c : Claim) :
    review check_55762765ede7_16 e c = .matchesText ↔ applies check_55762765ede7_16 e c :=
  matches_iff check_55762765ede7_16 e c
example : tests check_55762765ede7_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第十六条（节选）　鼓励单位和个人利用互联网等媒体开展科普活动。
鼓励事项
-/
def check_beea3571e9a6_16 : Rule := ⟨.encourage, "", none, "单位和个人利用互联网等媒体开展科普活动"⟩
theorem rule_beea3571e9a6_16 (e : Evidence) (c : Claim) :
    review check_beea3571e9a6_16 e c = .matchesText ↔ applies check_beea3571e9a6_16 e c :=
  matches_iff check_beea3571e9a6_16 e c
example : tests check_beea3571e9a6_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第三十三条（节选）　鼓励大学生、专家、学者和专业技术人员参与各种科普志愿活动。
鼓励事项
-/
def check_beea3571e9a6_33 : Rule := ⟨.encourage, "", none, "大学生、专家、学者和专业技术人员参与各种科普志愿活动"⟩
theorem rule_beea3571e9a6_33 (e : Evidence) (c : Claim) :
    review check_beea3571e9a6_33 e c = .matchesText ↔ applies check_beea3571e9a6_33 e c :=
  matches_iff check_beea3571e9a6_33 e c
example : tests check_beea3571e9a6_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海口市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddccc1a40e4c
原文节选
第十条（节选）　支持设立投资主体多元化、管理制度现代化、运行模式市场化和用人机制灵活化的新型研发机构。
支持事项
-/
def check_199af14e04bf_10 : Rule := ⟨.support, "", none, "设立投资主体多元化、管理制度现代化、运行模式市场化和用人机制灵活化的新型研发机构"⟩
theorem rule_199af14e04bf_10 (e : Evidence) (c : Claim) :
    review check_199af14e04bf_10 e c = .matchesText ↔ applies check_199af14e04bf_10 e c :=
  matches_iff check_199af14e04bf_10 e c
example : tests check_199af14e04bf_10 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海口市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddccc1a40e4c
原文节选
第十三条（节选）　鼓励、支持企业独立或者联合高等学校、科研机构和社会组织开展面向行业、产业共性技术问题的应用基础研究。
鼓励与支持事项
-/
def check_199af14e04bf_13 : Rule := ⟨.both, "", none, "企业独立或者联合高等学校、科研机构和社会组织开展面向行业、产业共性技术问题的应用基础研究"⟩
theorem rule_199af14e04bf_13 (e : Evidence) (c : Claim) :
    review check_199af14e04bf_13 e c = .matchesText ↔ applies check_199af14e04bf_13 e c :=
  matches_iff check_199af14e04bf_13 e c
example : tests check_199af14e04bf_13 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海口市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddccc1a40e4c
原文节选
第二十一条（节选）　鼓励高等学校、科研机构、企业和其他组织建立科技人才双向流动机制。
鼓励事项
-/
def check_199af14e04bf_21 : Rule := ⟨.encourage, "", none, "高等学校、科研机构、企业和其他组织建立科技人才双向流动机制"⟩
theorem rule_199af14e04bf_21 (e : Evidence) (c : Claim) :
    review check_199af14e04bf_21 e c = .matchesText ↔ applies check_199af14e04bf_21 e c :=
  matches_iff check_199af14e04bf_21 e c
example : tests check_199af14e04bf_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海口市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2ac2cdce1d82
原文节选
第十七条（节选）　支持将具有本地特色的非物质文化遗产知识融入中小学校素质教育内容；
支持事项
-/
def check_52658ddc8f99_17 : Rule := ⟨.support, "", none, "将具有本地特色的非物质文化遗产知识融入中小学校素质教育内容"⟩
theorem rule_52658ddc8f99_17 (e : Evidence) (c : Claim) :
    review check_52658ddc8f99_17 e c = .matchesText ↔ applies check_52658ddc8f99_17 e c :=
  matches_iff check_52658ddc8f99_17 e c
example : tests check_52658ddc8f99_17 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海口市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2ac2cdce1d82
原文节选
第十九条（节选）　鼓励开展与非物质文化遗产有关的科学技术研究、文化艺术创作以及文献、典籍、资料的整理、翻译、出版等活动。
鼓励事项
-/
def check_52658ddc8f99_19 : Rule := ⟨.encourage, "", none, "开展与非物质文化遗产有关的科学技术研究、文化艺术创作以及文献、典籍、资料的整理、翻译、出版等活动"⟩
theorem rule_52658ddc8f99_19 (e : Evidence) (c : Claim) :
    review check_52658ddc8f99_19 e c = .matchesText ↔ applies check_52658ddc8f99_19 e c :=
  matches_iff check_52658ddc8f99_19 e c
example : tests check_52658ddc8f99_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海口市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2ac2cdce1d82
原文节选
第二十一条（节选）　鼓励开发与非物质文化遗产代表性项目相关的特色主题旅游线路、研学旅游产品等。
鼓励事项
-/
def check_52658ddc8f99_21 : Rule := ⟨.encourage, "", none, "开发与非物质文化遗产代表性项目相关的特色主题旅游线路、研学旅游产品等"⟩
theorem rule_52658ddc8f99_21 (e : Evidence) (c : Claim) :
    review check_52658ddc8f99_21 e c = .matchesText ↔ applies check_52658ddc8f99_21 e c :=
  matches_iff check_52658ddc8f99_21 e c
example : tests check_52658ddc8f99_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
