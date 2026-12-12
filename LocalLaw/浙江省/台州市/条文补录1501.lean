import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《台州市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c565239e0827
原文节选
第二十六条（节选）　鼓励金融机构对其认定的信用状况良好的企业在贷款额度、费率利率、还款方式、抵押减免等方面给予优惠或者便利。
鼓励事项
-/
def check_e1917e0f8ae2_26 : Rule := ⟨.encourage, "", none, "金融机构对其认定的信用状况良好的企业在贷款额度、费率利率、还款方式、抵押减免等方面给予优惠或者便利"⟩
theorem rule_e1917e0f8ae2_26 (e : Evidence) (c : Claim) :
    review check_e1917e0f8ae2_26 e c = .matchesText ↔ applies check_e1917e0f8ae2_26 e c :=
  matches_iff check_e1917e0f8ae2_26 e c
example : tests check_e1917e0f8ae2_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《台州市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c565239e0827
原文节选
第二十九条（节选）　鼓励市场主体对其认定的信用状况良好的企业采取优惠便利、增加交易机会等降低市场交易成本的措施。
鼓励事项
-/
def check_e1917e0f8ae2_29 : Rule := ⟨.encourage, "", none, "市场主体对其认定的信用状况良好的企业采取优惠便利、增加交易机会等降低市场交易成本的措施"⟩
theorem rule_e1917e0f8ae2_29 (e : Evidence) (c : Claim) :
    review check_e1917e0f8ae2_29 e c = .matchesText ↔ applies check_e1917e0f8ae2_29 e c :=
  matches_iff check_e1917e0f8ae2_29 e c
example : tests check_e1917e0f8ae2_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文节选
第二十八条（节选）　支持农村集体经济组织利用传统建筑、自然资源等发展乡村旅游。
支持事项
-/
def check_eb7ff3bd2059_28 : Rule := ⟨.support, "", none, "农村集体经济组织利用传统建筑、自然资源等发展乡村旅游"⟩
theorem rule_eb7ff3bd2059_28 (e : Evidence) (c : Claim) :
    review check_eb7ff3bd2059_28 e c = .matchesText ↔ applies check_eb7ff3bd2059_28 e c :=
  matches_iff check_eb7ff3bd2059_28 e c
example : tests check_eb7ff3bd2059_28 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《台州市共富工坊建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8baec20468c
原文节选
第十五条（节选）　鼓励、支持保险机构开发共富工坊安全生产责任险、意外伤害险等保险产品。
鼓励与支持事项
-/
def check_b7a5371a28f7_15 : Rule := ⟨.both, "", none, "保险机构开发共富工坊安全生产责任险、意外伤害险等保险产品"⟩
theorem rule_b7a5371a28f7_15 (e : Evidence) (c : Claim) :
    review check_b7a5371a28f7_15 e c = .matchesText ↔ applies check_b7a5371a28f7_15 e c :=
  matches_iff check_b7a5371a28f7_15 e c
example : tests check_b7a5371a28f7_15 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文节选
第九条（节选）　鼓励单位和个人为市容环境卫生作业人员提供便利。
鼓励事项
-/
def check_4a0e015fb313_9 : Rule := ⟨.encourage, "", none, "单位和个人为市容环境卫生作业人员提供便利"⟩
theorem rule_4a0e015fb313_9 (e : Evidence) (c : Claim) :
    review check_4a0e015fb313_9 e c = .matchesText ↔ applies check_4a0e015fb313_9 e c :=
  matches_iff check_4a0e015fb313_9 e c
example : tests check_4a0e015fb313_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《台州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679
原文节选
第三十一条（节选）　支持国有资本、社会资本盘活存量资产。
支持事项
-/
def check_4464008d9449_31 : Rule := ⟨.support, "", none, "国有资本、社会资本盘活存量资产"⟩
theorem rule_4464008d9449_31 (e : Evidence) (c : Claim) :
    review check_4464008d9449_31 e c = .matchesText ↔ applies check_4464008d9449_31 e c :=
  matches_iff check_4464008d9449_31 e c
example : tests check_4464008d9449_31 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第七条（节选）　鼓励自然人、法人和非法人组织参与投资城市轨道交通建设、运营和综合开发。
鼓励事项
-/
def check_b709531ec42e_7 : Rule := ⟨.encourage, "", none, "自然人、法人和非法人组织参与投资城市轨道交通建设、运营和综合开发"⟩
theorem rule_b709531ec42e_7 (e : Evidence) (c : Claim) :
    review check_b709531ec42e_7 e c = .matchesText ↔ applies check_b709531ec42e_7 e c :=
  matches_iff check_b709531ec42e_7 e c
example : tests check_b709531ec42e_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《台州市小微企业普惠金融服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
原文节选
第六条（节选）　支持保险业金融机构完善服务小微企业机构体系。
支持事项
-/
def check_bc11b548a2a2_6 : Rule := ⟨.support, "", none, "保险业金融机构完善服务小微企业机构体系"⟩
theorem rule_bc11b548a2a2_6 (e : Evidence) (c : Claim) :
    review check_bc11b548a2a2_6 e c = .matchesText ↔ applies check_bc11b548a2a2_6 e c :=
  matches_iff check_bc11b548a2a2_6 e c
example : tests check_bc11b548a2a2_6 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《台州市小微企业普惠金融服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
原文节选
第十条（节选）　支持小微企业以动产或者权利进行担保融资。
支持事项
-/
def check_bc11b548a2a2_10 : Rule := ⟨.support, "", none, "小微企业以动产或者权利进行担保融资"⟩
theorem rule_bc11b548a2a2_10 (e : Evidence) (c : Claim) :
    review check_bc11b548a2a2_10 e c = .matchesText ↔ applies check_bc11b548a2a2_10 e c :=
  matches_iff check_bc11b548a2a2_10 e c
example : tests check_bc11b548a2a2_10 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《台州市小微企业普惠金融服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
原文节选
第二十条（节选）　鼓励网格化社会治理与社区化经营有效联动、相互促进。
鼓励事项
-/
def check_bc11b548a2a2_20 : Rule := ⟨.encourage, "", none, "网格化社会治理与社区化经营有效联动、相互促进"⟩
theorem rule_bc11b548a2a2_20 (e : Evidence) (c : Claim) :
    review check_bc11b548a2a2_20 e c = .matchesText ↔ applies check_bc11b548a2a2_20 e c :=
  matches_iff check_bc11b548a2a2_20 e c
example : tests check_bc11b548a2a2_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文节选
第十五条（节选）　鼓励农村集体经济组织依法使用集体土地为本组织成员建设非营利性居家养老服务用房。
鼓励事项
-/
def check_173307afd12c_15 : Rule := ⟨.encourage, "", none, "农村集体经济组织依法使用集体土地为本组织成员建设非营利性居家养老服务用房"⟩
theorem rule_173307afd12c_15 (e : Evidence) (c : Claim) :
    review check_173307afd12c_15 e c = .matchesText ↔ applies check_173307afd12c_15 e c :=
  matches_iff check_173307afd12c_15 e c
example : tests check_173307afd12c_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文节选
第二十条（节选）　鼓励老年人家庭进行日常生活设施适老化改造。
鼓励事项
-/
def check_173307afd12c_20 : Rule := ⟨.encourage, "", none, "老年人家庭进行日常生活设施适老化改造"⟩
theorem rule_173307afd12c_20 (e : Evidence) (c : Claim) :
    review check_173307afd12c_20 e c = .matchesText ↔ applies check_173307afd12c_20 e c :=
  matches_iff check_173307afd12c_20 e c
example : tests check_173307afd12c_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文节选
第二十六条（节选）　鼓励物业服务人、家政服务企业等为居家老年人提供送餐助餐、上门照护、定期巡访、紧急呼叫等服务。
鼓励事项
-/
def check_173307afd12c_26 : Rule := ⟨.encourage, "", none, "物业服务人、家政服务企业等为居家老年人提供送餐助餐、上门照护、定期巡访、紧急呼叫等服务"⟩
theorem rule_173307afd12c_26 (e : Evidence) (c : Claim) :
    review check_173307afd12c_26 e c = .matchesText ↔ applies check_173307afd12c_26 e c :=
  matches_iff check_173307afd12c_26 e c
example : tests check_173307afd12c_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文节选
第二十八条（节选）　鼓励养老机构和居家养老服务机构依法举办老年康复医院、老年护理院、安宁疗护中心等医疗机构。
鼓励事项
-/
def check_173307afd12c_28 : Rule := ⟨.encourage, "", none, "养老机构和居家养老服务机构依法举办老年康复医院、老年护理院、安宁疗护中心等医疗机构"⟩
theorem rule_173307afd12c_28 (e : Evidence) (c : Claim) :
    review check_173307afd12c_28 e c = .matchesText ↔ applies check_173307afd12c_28 e c :=
  matches_iff check_173307afd12c_28 e c
example : tests check_173307afd12c_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《台州市提高技术工人待遇扩大中等收入群体 若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2cd8fdbb5213
原文节选
第八条（节选）　鼓励行业协会、职业院校、社会培训组织开展职业技能培训。
鼓励事项
-/
def check_027ae7662446_8 : Rule := ⟨.encourage, "", none, "行业协会、职业院校、社会培训组织开展职业技能培训"⟩
theorem rule_027ae7662446_8 (e : Evidence) (c : Claim) :
    review check_027ae7662446_8 e c = .matchesText ↔ applies check_027ae7662446_8 e c :=
  matches_iff check_027ae7662446_8 e c
example : tests check_027ae7662446_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《台州市提高技术工人待遇扩大中等收入群体 若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2cd8fdbb5213
原文节选
第十一条（节选）　鼓励行业协会、职业院校、其他社会组织开展职业技能竞赛。
鼓励事项
-/
def check_027ae7662446_11 : Rule := ⟨.encourage, "", none, "行业协会、职业院校、其他社会组织开展职业技能竞赛"⟩
theorem rule_027ae7662446_11 (e : Evidence) (c : Claim) :
    review check_027ae7662446_11 e c = .matchesText ↔ applies check_027ae7662446_11 e c :=
  matches_iff check_027ae7662446_11 e c
example : tests check_027ae7662446_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《台州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005
原文节选
第二十条（节选）　鼓励沿街单位向社会免费开放厕所。
鼓励事项
-/
def check_25db63ff0069_20 : Rule := ⟨.encourage, "", none, "沿街单位向社会免费开放厕所"⟩
theorem rule_25db63ff0069_20 (e : Evidence) (c : Claim) :
    review check_25db63ff0069_20 e c = .matchesText ↔ applies check_25db63ff0069_20 e c :=
  matches_iff check_25db63ff0069_20 e c
example : tests check_25db63ff0069_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《台州市母婴设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9207dac04bb9
原文节选
第八条（节选）　鼓励商务楼宇、工业园区的管理单位统一建设母婴室等母婴设施。
鼓励事项
-/
def check_f51160a49b48_8 : Rule := ⟨.encourage, "", none, "商务楼宇、工业园区的管理单位统一建设母婴室等母婴设施"⟩
theorem rule_f51160a49b48_8 (e : Evidence) (c : Claim) :
    review check_f51160a49b48_8 e c = .matchesText ↔ applies check_f51160a49b48_8 e c :=
  matches_iff check_f51160a49b48_8 e c
example : tests check_f51160a49b48_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《台州市海洋塑料废弃物治理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0574de82928
原文节选
第十一条（节选）　鼓励船舶对航行、作业过程中发现的海漂垃圾进行打捞、收集。
鼓励事项
-/
def check_938631de3541_11 : Rule := ⟨.encourage, "", none, "船舶对航行、作业过程中发现的海漂垃圾进行打捞、收集"⟩
theorem rule_938631de3541_11 (e : Evidence) (c : Claim) :
    review check_938631de3541_11 e c = .matchesText ↔ applies check_938631de3541_11 e c :=
  matches_iff check_938631de3541_11 e c
example : tests check_938631de3541_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《台州市海洋塑料废弃物治理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0574de82928
原文节选
第十九条（节选）　鼓励金融机构为海洋塑料废弃物治理相关企业等市场主体提供绿色信贷、绿色债券等绿色金融产品。
鼓励事项
-/
def check_938631de3541_19 : Rule := ⟨.encourage, "", none, "金融机构为海洋塑料废弃物治理相关企业等市场主体提供绿色信贷、绿色债券等绿色金融产品"⟩
theorem rule_938631de3541_19 (e : Evidence) (c : Claim) :
    review check_938631de3541_19 e c = .matchesText ↔ applies check_938631de3541_19 e c :=
  matches_iff check_938631de3541_19 e c
example : tests check_938631de3541_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《台州市海洋塑料废弃物治理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0574de82928
原文节选
第二十条（节选）　鼓励社会资本参与海洋塑料废弃物的再生利用。
鼓励事项
-/
def check_938631de3541_20 : Rule := ⟨.encourage, "", none, "社会资本参与海洋塑料废弃物的再生利用"⟩
theorem rule_938631de3541_20 (e : Evidence) (c : Claim) :
    review check_938631de3541_20 e c = .matchesText ↔ applies check_938631de3541_20 e c :=
  matches_iff check_938631de3541_20 e c
example : tests check_938631de3541_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《台州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e2eb723bef
原文节选
第十四条（节选）　鼓励单位和个人依法通过捐赠、设立基金等方式参与校企合作。
鼓励事项
-/
def check_1893699d781c_14 : Rule := ⟨.encourage, "", none, "单位和个人依法通过捐赠、设立基金等方式参与校企合作"⟩
theorem rule_1893699d781c_14 (e : Evidence) (c : Claim) :
    review check_1893699d781c_14 e c = .matchesText ↔ applies check_1893699d781c_14 e c :=
  matches_iff check_1893699d781c_14 e c
example : tests check_1893699d781c_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《台州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e2eb723bef
原文节选
第二十条（节选）　鼓励企业为实习学生购买补充意外伤害保险。
鼓励事项
-/
def check_1893699d781c_20 : Rule := ⟨.encourage, "", none, "企业为实习学生购买补充意外伤害保险"⟩
theorem rule_1893699d781c_20 (e : Evidence) (c : Claim) :
    review check_1893699d781c_20 e c = .matchesText ↔ applies check_1893699d781c_20 e c :=
  matches_iff check_1893699d781c_20 e c
example : tests check_1893699d781c_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《台州府城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1a9c0b17707
原文节选
第七条（节选）　鼓励民间组织参与城墙保护宣传工作。
鼓励事项
-/
def check_898bf84f1a66_7 : Rule := ⟨.encourage, "", none, "民间组织参与城墙保护宣传工作"⟩
theorem rule_898bf84f1a66_7 (e : Evidence) (c : Claim) :
    review check_898bf84f1a66_7 e c = .matchesText ↔ applies check_898bf84f1a66_7 e c :=
  matches_iff check_898bf84f1a66_7 e c
example : tests check_898bf84f1a66_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
