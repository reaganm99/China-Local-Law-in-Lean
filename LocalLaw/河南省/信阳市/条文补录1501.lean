import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文节选
第十三条（节选）　鼓励业主中热心公益事业、责任心强的人员以及具有财会、管理、法律等工作经验的人员积极参加业主委员会选举或者自荐为物业管理委员会成员。
鼓励事项
-/
def check_f56bef3f9b7c_13 : Rule := ⟨.encourage, "", none, "业主中热心公益事业、责任心强的人员以及具有财会、管理、法律等工作经验的人员积极参加业主委员会选举或者自荐为物业管理委员会成员"⟩
theorem rule_f56bef3f9b7c_13 (e : Evidence) (c : Claim) :
    review check_f56bef3f9b7c_13 e c = .matchesText ↔ applies check_f56bef3f9b7c_13 e c :=
  matches_iff check_f56bef3f9b7c_13 e c
example : tests check_f56bef3f9b7c_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文节选
第三十六条（节选）　鼓励、支持物业管理行业协会组织开展物业管理纠纷调解工作。
鼓励与支持事项
-/
def check_f56bef3f9b7c_36 : Rule := ⟨.both, "", none, "物业管理行业协会组织开展物业管理纠纷调解工作"⟩
theorem rule_f56bef3f9b7c_36 (e : Evidence) (c : Claim) :
    review check_f56bef3f9b7c_36 e c = .matchesText ↔ applies check_f56bef3f9b7c_36 e c :=
  matches_iff check_f56bef3f9b7c_36 e c
example : tests check_f56bef3f9b7c_36 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市信阳毛尖茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb1b798e4534c
原文节选
第二十三条（节选）　鼓励金融机构开发有利于信阳毛尖茶产业健康发展的产品和服务。
鼓励事项
-/
def check_c7aa218003b2_23 : Rule := ⟨.encourage, "", none, "金融机构开发有利于信阳毛尖茶产业健康发展的产品和服务"⟩
theorem rule_c7aa218003b2_23 (e : Evidence) (c : Claim) :
    review check_c7aa218003b2_23 e c = .matchesText ↔ applies check_c7aa218003b2_23 e c :=
  matches_iff check_c7aa218003b2_23 e c
example : tests check_c7aa218003b2_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文节选
第七条（节选）　鼓励社会资本投资建设停车场。
鼓励事项
-/
def check_878f8b2750ab_7 : Rule := ⟨.encourage, "", none, "社会资本投资建设停车场"⟩
theorem rule_878f8b2750ab_7 (e : Evidence) (c : Claim) :
    review check_878f8b2750ab_7 e c = .matchesText ↔ applies check_878f8b2750ab_7 e c :=
  matches_iff check_878f8b2750ab_7 e c
example : tests check_878f8b2750ab_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文节选
第二十二条（节选）　鼓励社会资本投资建设用于非机动车使用的充电、换电设备。
鼓励事项
-/
def check_878f8b2750ab_22 : Rule := ⟨.encourage, "", none, "社会资本投资建设用于非机动车使用的充电、换电设备"⟩
theorem rule_878f8b2750ab_22 (e : Evidence) (c : Claim) :
    review check_878f8b2750ab_22 e c = .matchesText ↔ applies check_878f8b2750ab_22 e c :=
  matches_iff check_878f8b2750ab_22 e c
example : tests check_878f8b2750ab_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
原文节选
第二十八条（节选）　鼓励有条件的物业服务企业向养老、托幼、家政等领域延伸。
鼓励事项
-/
def check_37343e54f7f2_28 : Rule := ⟨.encourage, "", some "有条件的", "物业服务企业向养老、托幼、家政等领域延伸"⟩
theorem rule_37343e54f7f2_28 (e : Evidence) (c : Claim) :
    review check_37343e54f7f2_28 e c = .matchesText ↔ applies check_37343e54f7f2_28 e c :=
  matches_iff check_37343e54f7f2_28 e c
example : tests check_37343e54f7f2_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
原文节选
第三十条（节选）　鼓励村民新建住房配套建设无害化卫生厕所。
鼓励事项
-/
def check_37343e54f7f2_30 : Rule := ⟨.encourage, "", none, "村民新建住房配套建设无害化卫生厕所"⟩
theorem rule_37343e54f7f2_30 (e : Evidence) (c : Claim) :
    review check_37343e54f7f2_30 e c = .matchesText ↔ applies check_37343e54f7f2_30 e c :=
  matches_iff check_37343e54f7f2_30 e c
example : tests check_37343e54f7f2_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
原文节选
第三十一条（节选）　支持跨区域共享生活垃圾处理设施。
支持事项
-/
def check_37343e54f7f2_31 : Rule := ⟨.support, "", none, "跨区域共享生活垃圾处理设施"⟩
theorem rule_37343e54f7f2_31 (e : Evidence) (c : Claim) :
    review check_37343e54f7f2_31 e c = .matchesText ↔ applies check_37343e54f7f2_31 e c :=
  matches_iff check_37343e54f7f2_31 e c
example : tests check_37343e54f7f2_31 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第八条（节选）　鼓励公民、法人和其他组织依法参与城乡社区治理。
鼓励事项
-/
def check_dc728825f41d_8 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织依法参与城乡社区治理"⟩
theorem rule_dc728825f41d_8 (e : Evidence) (c : Claim) :
    review check_dc728825f41d_8 e c = .matchesText ↔ applies check_dc728825f41d_8 e c :=
  matches_iff check_dc728825f41d_8 e c
example : tests check_dc728825f41d_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第十三条（节选）　鼓励支持社会资本投资建设城乡社区综合服务设施。
鼓励与支持事项
-/
def check_dc728825f41d_13 : Rule := ⟨.both, "", none, "社会资本投资建设城乡社区综合服务设施"⟩
theorem rule_dc728825f41d_13 (e : Evidence) (c : Claim) :
    review check_dc728825f41d_13 e c = .matchesText ↔ applies check_dc728825f41d_13 e c :=
  matches_iff check_dc728825f41d_13 e c
example : tests check_dc728825f41d_13 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第二十条（节选）　鼓励物业服务企业以及其他企业发展居家和社区养老服务。
鼓励事项
-/
def check_dc728825f41d_20 : Rule := ⟨.encourage, "", none, "物业服务企业以及其他企业发展居家和社区养老服务"⟩
theorem rule_dc728825f41d_20 (e : Evidence) (c : Claim) :
    review check_dc728825f41d_20 e c = .matchesText ↔ applies check_dc728825f41d_20 e c :=
  matches_iff check_dc728825f41d_20 e c
example : tests check_dc728825f41d_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市城市道路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301680bf7698b003b
原文节选
第七条（节选）　鼓励公民、法人或者其他组织投资建设停车场。
鼓励事项
-/
def check_946462194ae8_7 : Rule := ⟨.encourage, "", none, "公民、法人或者其他组织投资建设停车场"⟩
theorem rule_946462194ae8_7 (e : Evidence) (c : Claim) :
    review check_946462194ae8_7 e c = .matchesText ↔ applies check_946462194ae8_7 e c :=
  matches_iff check_946462194ae8_7 e c
example : tests check_946462194ae8_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
原文节选
第二十一条（节选）　鼓励单位和个人开展、参与公益慈善活动。
鼓励事项
-/
def check_75bcef496782_21 : Rule := ⟨.encourage, "", none, "单位和个人开展、参与公益慈善活动"⟩
theorem rule_75bcef496782_21 (e : Evidence) (c : Claim) :
    review check_75bcef496782_21 e c = .matchesText ↔ applies check_75bcef496782_21 e c :=
  matches_iff check_75bcef496782_21 e c
example : tests check_75bcef496782_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
原文节选
第二十六条（节选）　鼓励机关、企业事业单位和其他社会组织对其职工、成员的文明行为进行奖励。
鼓励事项
-/
def check_75bcef496782_26 : Rule := ⟨.encourage, "", none, "机关、企业事业单位和其他社会组织对其职工、成员的文明行为进行奖励"⟩
theorem rule_75bcef496782_26 (e : Evidence) (c : Claim) :
    review check_75bcef496782_26 e c = .matchesText ↔ applies check_75bcef496782_26 e c :=
  matches_iff check_75bcef496782_26 e c
example : tests check_75bcef496782_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b59b4a063af
原文节选
第八条（节选）　鼓励公民、法人和其他组织参与民宿发展工作。
鼓励事项
-/
def check_ab519164291f_8 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织参与民宿发展工作"⟩
theorem rule_ab519164291f_8 (e : Evidence) (c : Claim) :
    review check_ab519164291f_8 e c = .matchesText ↔ applies check_ab519164291f_8 e c :=
  matches_iff check_ab519164291f_8 e c
example : tests check_ab519164291f_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b59b4a063af
原文节选
第九条（节选）　鼓励有条件的县、区人民政府编制民宿发展专项规划。
鼓励事项
-/
def check_ab519164291f_9 : Rule := ⟨.encourage, "", some "有条件的", "县、区人民政府编制民宿发展专项规划"⟩
theorem rule_ab519164291f_9 (e : Evidence) (c : Claim) :
    review check_ab519164291f_9 e c = .matchesText ↔ applies check_ab519164291f_9 e c :=
  matches_iff check_ab519164291f_9 e c
example : tests check_ab519164291f_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9
原文节选
第二十八条（节选）　鼓励对红色资源进行传承利用。
鼓励事项
-/
def check_9d14e8868137_28 : Rule := ⟨.encourage, "", none, "对红色资源进行传承利用"⟩
theorem rule_9d14e8868137_28 (e : Evidence) (c : Claim) :
    review check_9d14e8868137_28 e c = .matchesText ↔ applies check_9d14e8868137_28 e c :=
  matches_iff check_9d14e8868137_28 e c
example : tests check_9d14e8868137_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9
原文节选
第三十一条（节选）　鼓励社会各界开展与红色资源有关的理论和应用研究。
鼓励事项
-/
def check_9d14e8868137_31 : Rule := ⟨.encourage, "", none, "社会各界开展与红色资源有关的理论和应用研究"⟩
theorem rule_9d14e8868137_31 (e : Evidence) (c : Claim) :
    review check_9d14e8868137_31 e c = .matchesText ↔ applies check_9d14e8868137_31 e c :=
  matches_iff check_9d14e8868137_31 e c
example : tests check_9d14e8868137_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9
原文节选
第三十三条（节选）　鼓励和支持社会资本参与红色资源的保护和利用。
鼓励与支持事项
-/
def check_9d14e8868137_33 : Rule := ⟨.both, "", none, "社会资本参与红色资源的保护和利用"⟩
theorem rule_9d14e8868137_33 (e : Evidence) (c : Claim) :
    review check_9d14e8868137_33 e c = .matchesText ↔ applies check_9d14e8868137_33 e c :=
  matches_iff check_9d14e8868137_33 e c
example : tests check_9d14e8868137_33 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9
原文节选
第三十四条（节选）　鼓励和支持依托红色资源建立红色教育培训现场教学点和研学旅游基地。
鼓励与支持事项
-/
def check_9d14e8868137_34 : Rule := ⟨.both, "", none, "依托红色资源建立红色教育培训现场教学点和研学旅游基地"⟩
theorem rule_9d14e8868137_34 (e : Evidence) (c : Claim) :
    review check_9d14e8868137_34 e c = .matchesText ↔ applies check_9d14e8868137_34 e c :=
  matches_iff check_9d14e8868137_34 e c
example : tests check_9d14e8868137_34 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
