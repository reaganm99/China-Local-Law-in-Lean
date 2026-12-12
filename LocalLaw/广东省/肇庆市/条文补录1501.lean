import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《肇庆市供电设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2c2042c0e5c
原文节选
第十条（节选）　鼓励支持符合条件要求的老旧小区安装充电设施。
鼓励与支持事项
-/
def check_0ce5bdf6fc37_10 : Rule := ⟨.both, "", none, "符合条件要求的老旧小区安装充电设施"⟩
theorem rule_0ce5bdf6fc37_10 (e : Evidence) (c : Claim) :
    review check_0ce5bdf6fc37_10 e c = .matchesText ↔ applies check_0ce5bdf6fc37_10 e c :=
  matches_iff check_0ce5bdf6fc37_10 e c
example : tests check_0ce5bdf6fc37_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第三条（节选）　鼓励、支持市场主体、社会力量参与养老服务；
鼓励与支持事项
-/
def check_f491f052fffd_3 : Rule := ⟨.both, "", none, "市场主体、社会力量参与养老服务"⟩
theorem rule_f491f052fffd_3 (e : Evidence) (c : Claim) :
    review check_f491f052fffd_3 e c = .matchesText ↔ applies check_f491f052fffd_3 e c :=
  matches_iff check_f491f052fffd_3 e c
example : tests check_f491f052fffd_3 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第十二条（节选）　鼓励和支持有条件的农村集体经济组织将集体经济收益按一定比例用于养老服务。
鼓励与支持事项
-/
def check_f491f052fffd_12 : Rule := ⟨.both, "", some "有条件的", "农村集体经济组织将集体经济收益按一定比例用于养老服务"⟩
theorem rule_f491f052fffd_12 (e : Evidence) (c : Claim) :
    review check_f491f052fffd_12 e c = .matchesText ↔ applies check_f491f052fffd_12 e c :=
  matches_iff check_f491f052fffd_12 e c
example : tests check_f491f052fffd_12 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第二十六条（节选）　鼓励社会资本投资兴办养老机构或者通过公建民营、委托管理等方式运营政府设立的养老机构。
鼓励事项
-/
def check_f491f052fffd_26 : Rule := ⟨.encourage, "", none, "社会资本投资兴办养老机构或者通过公建民营、委托管理等方式运营政府设立的养老机构"⟩
theorem rule_f491f052fffd_26 (e : Evidence) (c : Claim) :
    review check_f491f052fffd_26 e c = .matchesText ↔ applies check_f491f052fffd_26 e c :=
  matches_iff check_f491f052fffd_26 e c
example : tests check_f491f052fffd_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第三十三条（节选）　支持医疗卫生机构按规定设立养老机构。
支持事项
-/
def check_f491f052fffd_33 : Rule := ⟨.support, "", none, "医疗卫生机构按规定设立养老机构"⟩
theorem rule_f491f052fffd_33 (e : Evidence) (c : Claim) :
    review check_f491f052fffd_33 e c = .matchesText ↔ applies check_f491f052fffd_33 e c :=
  matches_iff check_f491f052fffd_33 e c
example : tests check_f491f052fffd_33 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第三十四条（节选）　鼓励退休医务人员到提供医养结合服务的医疗卫生机构和养老服务机构开展志愿服务。
鼓励事项
-/
def check_f491f052fffd_34 : Rule := ⟨.encourage, "", none, "退休医务人员到提供医养结合服务的医疗卫生机构和养老服务机构开展志愿服务"⟩
theorem rule_f491f052fffd_34 (e : Evidence) (c : Claim) :
    review check_f491f052fffd_34 e c = .matchesText ↔ applies check_f491f052fffd_34 e c :=
  matches_iff check_f491f052fffd_34 e c
example : tests check_f491f052fffd_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《肇庆市农业水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a206826a914bfb
原文节选
第五条（节选）　鼓励农村集体经济组织依法通过合同明确农业生产经营者的农业水污染防治责任。
鼓励事项
-/
def check_9a6424013e15_5 : Rule := ⟨.encourage, "", none, "农村集体经济组织依法通过合同明确农业生产经营者的农业水污染防治责任"⟩
theorem rule_9a6424013e15_5 (e : Evidence) (c : Claim) :
    review check_9a6424013e15_5 e c = .matchesText ↔ applies check_9a6424013e15_5 e c :=
  matches_iff check_9a6424013e15_5 e c
example : tests check_9a6424013e15_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《肇庆市农业水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a206826a914bfb
原文节选
第十条（节选）　鼓励采取种植和养殖相结合的方式就近就地消纳利用畜禽粪污等养殖废弃物。
鼓励事项
-/
def check_9a6424013e15_10 : Rule := ⟨.encourage, "", none, "采取种植和养殖相结合的方式就近就地消纳利用畜禽粪污等养殖废弃物"⟩
theorem rule_9a6424013e15_10 (e : Evidence) (c : Claim) :
    review check_9a6424013e15_10 e c = .matchesText ↔ applies check_9a6424013e15_10 e c :=
  matches_iff check_9a6424013e15_10 e c
example : tests check_9a6424013e15_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第二十七条（节选）　鼓励企业运用市场化模式参与农业废弃物综合回收利用。
鼓励事项
-/
def check_2049b3595901_27 : Rule := ⟨.encourage, "", none, "企业运用市场化模式参与农业废弃物综合回收利用"⟩
theorem rule_2049b3595901_27 (e : Evidence) (c : Claim) :
    review check_2049b3595901_27 e c = .matchesText ↔ applies check_2049b3595901_27 e c :=
  matches_iff check_2049b3595901_27 e c
example : tests check_2049b3595901_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文节选
第九条（节选）　鼓励广播、电视、报刊、互联网等大众传播媒介安排市容和环境卫生方面的公益性宣传教育内容。
鼓励事项
-/
def check_6d9a4a2ff15a_9 : Rule := ⟨.encourage, "", none, "广播、电视、报刊、互联网等大众传播媒介安排市容和环境卫生方面的公益性宣传教育内容"⟩
theorem rule_6d9a4a2ff15a_9 (e : Evidence) (c : Claim) :
    review check_6d9a4a2ff15a_9 e c = .matchesText ↔ applies check_6d9a4a2ff15a_9 e c :=
  matches_iff check_6d9a4a2ff15a_9 e c
example : tests check_6d9a4a2ff15a_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文节选
第十条（节选）　鼓励支持单位和个人参加市容和环境卫生志愿服务、公益活动。
鼓励与支持事项
-/
def check_6d9a4a2ff15a_10 : Rule := ⟨.both, "", none, "单位和个人参加市容和环境卫生志愿服务、公益活动"⟩
theorem rule_6d9a4a2ff15a_10 (e : Evidence) (c : Claim) :
    review check_6d9a4a2ff15a_10 e c = .matchesText ↔ applies check_6d9a4a2ff15a_10 e c :=
  matches_iff check_6d9a4a2ff15a_10 e c
example : tests check_6d9a4a2ff15a_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文节选
第三十八条（节选）　鼓励机关、团体、企事业单位对外开放其厕所。
鼓励事项
-/
def check_6d9a4a2ff15a_38 : Rule := ⟨.encourage, "", none, "机关、团体、企事业单位对外开放其厕所"⟩
theorem rule_6d9a4a2ff15a_38 (e : Evidence) (c : Claim) :
    review check_6d9a4a2ff15a_38 e c = .matchesText ↔ applies check_6d9a4a2ff15a_38 e c :=
  matches_iff check_6d9a4a2ff15a_38 e c
example : tests check_6d9a4a2ff15a_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文节选
第二十七条（节选）　鼓励优先采用可回收、可降解的包装材料。
鼓励事项
-/
def check_6b16d6615c3e_27 : Rule := ⟨.encourage, "", none, "优先采用可回收、可降解的包装材料"⟩
theorem rule_6b16d6615c3e_27 (e : Evidence) (c : Claim) :
    review check_6b16d6615c3e_27 e c = .matchesText ↔ applies check_6b16d6615c3e_27 e c :=
  matches_iff check_6b16d6615c3e_27 e c
example : tests check_6b16d6615c3e_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文节选
第三十条（节选）　鼓励单位和个人购置可循环、易回收、可降解的产品。
鼓励事项
-/
def check_6b16d6615c3e_30 : Rule := ⟨.encourage, "", none, "单位和个人购置可循环、易回收、可降解的产品"⟩
theorem rule_6b16d6615c3e_30 (e : Evidence) (c : Claim) :
    review check_6b16d6615c3e_30 e c = .matchesText ↔ applies check_6b16d6615c3e_30 e c :=
  matches_iff check_6b16d6615c3e_30 e c
example : tests check_6b16d6615c3e_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《肇庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1
原文节选
第二十六条（节选）　鼓励公民、法人、非法人组织参加扶贫济困、救孤赈灾、助残优抚、助学恤病、义演义诊、保护生态环境等慈善公益活动。
鼓励事项
-/
def check_72aa8655c830_26 : Rule := ⟨.encourage, "", none, "公民、法人、非法人组织参加扶贫济困、救孤赈灾、助残优抚、助学恤病、义演义诊、保护生态环境等慈善公益活动"⟩
theorem rule_72aa8655c830_26 (e : Evidence) (c : Claim) :
    review check_72aa8655c830_26 e c = .matchesText ↔ applies check_72aa8655c830_26 e c :=
  matches_iff check_72aa8655c830_26 e c
example : tests check_72aa8655c830_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《肇庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1
原文节选
第二十七条（节选）　鼓励和支持公民参加志愿服务活动或者依法设立志愿服务组织。
鼓励与支持事项
-/
def check_72aa8655c830_27 : Rule := ⟨.both, "", none, "公民参加志愿服务活动或者依法设立志愿服务组织"⟩
theorem rule_72aa8655c830_27 (e : Evidence) (c : Claim) :
    review check_72aa8655c830_27 e c = .matchesText ↔ applies check_72aa8655c830_27 e c :=
  matches_iff check_72aa8655c830_27 e c
example : tests check_72aa8655c830_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《肇庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1
原文节选
第二十八条（节选）　鼓励全社会关爱空巢老人、留守儿童、失独家庭、残疾人、贫困户和外来务工人员未成年子女等特殊群体。
鼓励事项
-/
def check_72aa8655c830_28 : Rule := ⟨.encourage, "", none, "全社会关爱空巢老人、留守儿童、失独家庭、残疾人、贫困户和外来务工人员未成年子女等特殊群体"⟩
theorem rule_72aa8655c830_28 (e : Evidence) (c : Claim) :
    review check_72aa8655c830_28 e c = .matchesText ↔ applies check_72aa8655c830_28 e c :=
  matches_iff check_72aa8655c830_28 e c
example : tests check_72aa8655c830_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《肇庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1
原文节选
第二十九条（节选）　鼓励国家机关、企事业单位和社会组织所属的体育健身设施、沿街单位所属的厕所向公众开放。
鼓励事项
-/
def check_72aa8655c830_29 : Rule := ⟨.encourage, "", none, "国家机关、企事业单位和社会组织所属的体育健身设施、沿街单位所属的厕所向公众开放"⟩
theorem rule_72aa8655c830_29 (e : Evidence) (c : Claim) :
    review check_72aa8655c830_29 e c = .matchesText ↔ applies check_72aa8655c830_29 e c :=
  matches_iff check_72aa8655c830_29 e c
example : tests check_72aa8655c830_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文节选
第十三条（节选）　鼓励支持老旧小区燃气设施改造资金由政府、燃气经营企业、居民按比例分担。
鼓励与支持事项
-/
def check_bffdb70d1a41_13 : Rule := ⟨.both, "", none, "老旧小区燃气设施改造资金由政府、燃气经营企业、居民按比例分担"⟩
theorem rule_bffdb70d1a41_13 (e : Evidence) (c : Claim) :
    review check_bffdb70d1a41_13 e c = .matchesText ↔ applies check_bffdb70d1a41_13 e c :=
  matches_iff check_bffdb70d1a41_13 e c
example : tests check_bffdb70d1a41_13 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
