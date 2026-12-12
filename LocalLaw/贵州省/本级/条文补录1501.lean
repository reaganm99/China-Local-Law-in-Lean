import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文节选
第十二条（节选）　支持担保机构为专利产业化项目提供投融资担保。
支持事项
-/
def check_51601a62dbff_12 : Rule := ⟨.support, "", none, "担保机构为专利产业化项目提供投融资担保"⟩
theorem rule_51601a62dbff_12 (e : Evidence) (c : Claim) :
    review check_51601a62dbff_12 e c = .matchesText ↔ applies check_51601a62dbff_12 e c :=
  matches_iff check_51601a62dbff_12 e c
example : tests check_51601a62dbff_12 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017ce90eaf523627
原文节选
第九条（节选）　鼓励政府举办的中医医疗机构以品牌、技术、人才等资源与社会资本合作举办多种所有制性质的中医药健康服务机构。
鼓励事项
-/
def check_4702428dd60a_9 : Rule := ⟨.encourage, "", none, "政府举办的中医医疗机构以品牌、技术、人才等资源与社会资本合作举办多种所有制性质的中医药健康服务机构"⟩
theorem rule_4702428dd60a_9 (e : Evidence) (c : Claim) :
    review check_4702428dd60a_9 e c = .matchesText ↔ applies check_4702428dd60a_9 e c :=
  matches_iff check_4702428dd60a_9 e c
example : tests check_4702428dd60a_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11d43b36022b
原文节选
第十七条（节选）　鼓励小额贷款公司、融资租赁公司、典当行等地方金融组织为中小企业提供金融服务。
鼓励事项
-/
def check_65b7053ef4fc_17 : Rule := ⟨.encourage, "", none, "小额贷款公司、融资租赁公司、典当行等地方金融组织为中小企业提供金融服务"⟩
theorem rule_65b7053ef4fc_17 (e : Evidence) (c : Claim) :
    review check_65b7053ef4fc_17 e c = .matchesText ↔ applies check_65b7053ef4fc_17 e c :=
  matches_iff check_65b7053ef4fc_17 e c
example : tests check_65b7053ef4fc_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11d43b36022b
原文节选
第二十条（节选）　支持金融机构为中小企业提供以应收账款、收费权、特许经营收益权、碳排放权、知识产权、股权、存货、机器设备等为担保品的担保融资。
支持事项
-/
def check_65b7053ef4fc_20 : Rule := ⟨.support, "", none, "金融机构为中小企业提供以应收账款、收费权、特许经营收益权、碳排放权、知识产权、股权、存货、机器设备等为担保品的担保融资"⟩
theorem rule_65b7053ef4fc_20 (e : Evidence) (c : Claim) :
    review check_65b7053ef4fc_20 e c = .matchesText ↔ applies check_65b7053ef4fc_20 e c :=
  matches_iff check_65b7053ef4fc_20 e c
example : tests check_65b7053ef4fc_20 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11d43b36022b
原文节选
第三十一条（节选）　支持中小企业较为集中的区域打造区域品牌、申请注册集体商标和证明商标。
支持事项
-/
def check_65b7053ef4fc_31 : Rule := ⟨.support, "", none, "中小企业较为集中的区域打造区域品牌、申请注册集体商标和证明商标"⟩
theorem rule_65b7053ef4fc_31 (e : Evidence) (c : Claim) :
    review check_65b7053ef4fc_31 e c = .matchesText ↔ applies check_65b7053ef4fc_31 e c :=
  matches_iff check_65b7053ef4fc_31 e c
example : tests check_65b7053ef4fc_31 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11d43b36022b
原文节选
第三十六条（节选）　鼓励中小企业参与乡村振兴和农业农村现代化建设。
鼓励事项
-/
def check_65b7053ef4fc_36 : Rule := ⟨.encourage, "", none, "中小企业参与乡村振兴和农业农村现代化建设"⟩
theorem rule_65b7053ef4fc_36 (e : Evidence) (c : Claim) :
    review check_65b7053ef4fc_36 e c = .matchesText ↔ applies check_65b7053ef4fc_36 e c :=
  matches_iff check_65b7053ef4fc_36 e c
example : tests check_65b7053ef4fc_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5573c062d
原文节选
第十四条（节选）　鼓励单位或者个人以种植纪念树、营造纪念林的方式义务植树。
鼓励事项
-/
def check_2893ef6bba5b_14 : Rule := ⟨.encourage, "", none, "单位或者个人以种植纪念树、营造纪念林的方式义务植树"⟩
theorem rule_2893ef6bba5b_14 (e : Evidence) (c : Claim) :
    review check_2893ef6bba5b_14 e c = .matchesText ↔ applies check_2893ef6bba5b_14 e c :=
  matches_iff check_2893ef6bba5b_14 e c
example : tests check_2893ef6bba5b_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第三十七条（节选）　鼓励煤炭采选企业将矿井水处理达标后回用。
鼓励事项
-/
def check_560d0390d2af_37 : Rule := ⟨.encourage, "", none, "煤炭采选企业将矿井水处理达标后回用"⟩
theorem rule_560d0390d2af_37 (e : Evidence) (c : Claim) :
    review check_560d0390d2af_37 e c = .matchesText ↔ applies check_560d0390d2af_37 e c :=
  matches_iff check_560d0390d2af_37 e c
example : tests check_560d0390d2af_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第十三条（节选）　鼓励跨行政村统筹规划乡村产业布局、基础设施建设和公共服务设施建设。
鼓励事项
-/
def check_3d4c7a530326_13 : Rule := ⟨.encourage, "", none, "跨行政村统筹规划乡村产业布局、基础设施建设和公共服务设施建设"⟩
theorem rule_3d4c7a530326_13 (e : Evidence) (c : Claim) :
    review check_3d4c7a530326_13 e c = .matchesText ↔ applies check_3d4c7a530326_13 e c :=
  matches_iff check_3d4c7a530326_13 e c
example : tests check_3d4c7a530326_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省人工影响天气条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a0f36b6f
原文节选
第十一条（节选）　鼓励人工影响天气作业单位为作业人员购买人身意外伤害保险。
鼓励事项
-/
def check_ee558237ce8d_11 : Rule := ⟨.encourage, "", none, "人工影响天气作业单位为作业人员购买人身意外伤害保险"⟩
theorem rule_ee558237ce8d_11 (e : Evidence) (c : Claim) :
    review check_ee558237ce8d_11 e c = .matchesText ↔ applies check_ee558237ce8d_11 e c :=
  matches_iff check_ee558237ce8d_11 e c
example : tests check_ee558237ce8d_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第二十八条（节选）　鼓励和支持金融机构在信贷审批、风险防范、证券发行、信用担保、保证保险等领域使用第三方信用服务产品。
鼓励与支持事项
-/
def check_dfdc5c01499e_28 : Rule := ⟨.both, "", none, "金融机构在信贷审批、风险防范、证券发行、信用担保、保证保险等领域使用第三方信用服务产品"⟩
theorem rule_dfdc5c01499e_28 (e : Evidence) (c : Claim) :
    review check_dfdc5c01499e_28 e c = .matchesText ↔ applies check_dfdc5c01499e_28 e c :=
  matches_iff check_dfdc5c01499e_28 e c
example : tests check_dfdc5c01499e_28 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第二十九条（节选）　鼓励公用企业事业单位为市场主体提供全程代办服务。
鼓励事项
-/
def check_dfdc5c01499e_29 : Rule := ⟨.encourage, "", none, "公用企业事业单位为市场主体提供全程代办服务"⟩
theorem rule_dfdc5c01499e_29 (e : Evidence) (c : Claim) :
    review check_dfdc5c01499e_29 e c = .matchesText ↔ applies check_dfdc5c01499e_29 e c :=
  matches_iff check_dfdc5c01499e_29 e c
example : tests check_dfdc5c01499e_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省优秀民族文化传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b695f6f65a04
原文节选
第十三条（节选）　鼓励社会力量依法建设民族文化博物馆、展览馆、民俗馆等。
鼓励事项
-/
def check_e4d9db9a20ae_13 : Rule := ⟨.encourage, "", none, "社会力量依法建设民族文化博物馆、展览馆、民俗馆等"⟩
theorem rule_e4d9db9a20ae_13 (e : Evidence) (c : Claim) :
    review check_e4d9db9a20ae_13 e c = .matchesText ↔ applies check_e4d9db9a20ae_13 e c :=
  matches_iff check_e4d9db9a20ae_13 e c
example : tests check_e4d9db9a20ae_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省优秀民族文化传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b695f6f65a04
原文节选
第四十一条（节选）　鼓励支持单位和个人利用优秀民族文化资源从事创业活动。
鼓励与支持事项
-/
def check_e4d9db9a20ae_41 : Rule := ⟨.both, "", none, "单位和个人利用优秀民族文化资源从事创业活动"⟩
theorem rule_e4d9db9a20ae_41 (e : Evidence) (c : Claim) :
    review check_e4d9db9a20ae_41 e c = .matchesText ↔ applies check_e4d9db9a20ae_41 e c :=
  matches_iff check_e4d9db9a20ae_41 e c
example : tests check_e4d9db9a20ae_41 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文节选
第二十六条（节选）　鼓励采用传统建造技术、传统建筑材料进行维护修缮。
鼓励事项
-/
def check_bc7c48a1e45f_26 : Rule := ⟨.encourage, "", none, "采用传统建造技术、传统建筑材料进行维护修缮"⟩
theorem rule_bc7c48a1e45f_26 (e : Evidence) (c : Claim) :
    review check_bc7c48a1e45f_26 e c = .matchesText ↔ applies check_bc7c48a1e45f_26 e c :=
  matches_iff check_bc7c48a1e45f_26 e c
example : tests check_bc7c48a1e45f_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省体育条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bed27a02b2
原文节选
第二十一条（节选）　鼓励和支持体育运动学校、体育组织等为学校、青少年宫开展体育活动提供公益性服务。
鼓励与支持事项
-/
def check_c455b91e5b79_21 : Rule := ⟨.both, "", none, "体育运动学校、体育组织等为学校、青少年宫开展体育活动提供公益性服务"⟩
theorem rule_c455b91e5b79_21 (e : Evidence) (c : Claim) :
    review check_c455b91e5b79_21 e c = .matchesText ↔ applies check_c455b91e5b79_21 e c :=
  matches_iff check_c455b91e5b79_21 e c
example : tests check_c455b91e5b79_21 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省体育条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bed27a02b2
原文节选
第四十四条（节选）　支持符合条件的民族、民间、民俗传统体育项目、传承人申报非物质文化遗产代表性项目、传承人。
支持事项
-/
def check_c455b91e5b79_44 : Rule := ⟨.support, "", some "符合条件的", "民族、民间、民俗传统体育项目、传承人申报非物质文化遗产代表性项目、传承人"⟩
theorem rule_c455b91e5b79_44 (e : Evidence) (c : Claim) :
    review check_c455b91e5b79_44 e c = .matchesText ↔ applies check_c455b91e5b79_44 e c :=
  matches_iff check_c455b91e5b79_44 e c
example : tests check_c455b91e5b79_44 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第二十四条（节选）　鼓励企业与研究开发机构、高等院校联合申报科技项目。
鼓励事项
-/
def check_cbe903034ad2_24 : Rule := ⟨.encourage, "", none, "企业与研究开发机构、高等院校联合申报科技项目"⟩
theorem rule_cbe903034ad2_24 (e : Evidence) (c : Claim) :
    review check_cbe903034ad2_24 e c = .matchesText ↔ applies check_cbe903034ad2_24 e c :=
  matches_iff check_cbe903034ad2_24 e c
example : tests check_cbe903034ad2_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第三十一条（节选）　鼓励保险机构为科技成果转化提供保险服务。
鼓励事项
-/
def check_cbe903034ad2_31 : Rule := ⟨.encourage, "", none, "保险机构为科技成果转化提供保险服务"⟩
theorem rule_cbe903034ad2_31 (e : Evidence) (c : Claim) :
    review check_cbe903034ad2_31 e c = .matchesText ↔ applies check_cbe903034ad2_31 e c :=
  matches_iff check_cbe903034ad2_31 e c
example : tests check_cbe903034ad2_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第三十七条（节选）　鼓励向高新技术企业、科技型中小微企业以及其他从事科技成果转化活动的当事人采购应用先进科技成果的产品、技术和服务。
鼓励事项
-/
def check_cbe903034ad2_37 : Rule := ⟨.encourage, "", none, "向高新技术企业、科技型中小微企业以及其他从事科技成果转化活动的当事人采购应用先进科技成果的产品、技术和服务"⟩
theorem rule_cbe903034ad2_37 (e : Evidence) (c : Claim) :
    review check_cbe903034ad2_37 e c = .matchesText ↔ applies check_cbe903034ad2_37 e c :=
  matches_iff check_cbe903034ad2_37 e c
example : tests check_cbe903034ad2_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d057edd5c56c0
原文节选
第七条（节选）　鼓励和支持国家机关、企业事业单位和社会组织参与全民阅读促进工作。
鼓励与支持事项
-/
def check_7fc973665ef2_7 : Rule := ⟨.both, "", none, "国家机关、企业事业单位和社会组织参与全民阅读促进工作"⟩
theorem rule_7fc973665ef2_7 (e : Evidence) (c : Claim) :
    review check_7fc973665ef2_7 e c = .matchesText ↔ applies check_7fc973665ef2_7 e c :=
  matches_iff check_7fc973665ef2_7 e c
example : tests check_7fc973665ef2_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d057edd5c56c0
原文节选
第十九条（节选）　鼓励通信运营商免费发送促进全民阅读公益信息。
鼓励事项
-/
def check_7fc973665ef2_19 : Rule := ⟨.encourage, "", none, "通信运营商免费发送促进全民阅读公益信息"⟩
theorem rule_7fc973665ef2_19 (e : Evidence) (c : Claim) :
    review check_7fc973665ef2_19 e c = .matchesText ↔ applies check_7fc973665ef2_19 e c :=
  matches_iff check_7fc973665ef2_19 e c
example : tests check_7fc973665ef2_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d057edd5c56c0
原文节选
第二十一条（节选）　鼓励开展家庭阅读。
鼓励事项
-/
def check_7fc973665ef2_21 : Rule := ⟨.encourage, "", none, "开展家庭阅读"⟩
theorem rule_7fc973665ef2_21 (e : Evidence) (c : Claim) :
    review check_7fc973665ef2_21 e c = .matchesText ↔ applies check_7fc973665ef2_21 e c :=
  matches_iff check_7fc973665ef2_21 e c
example : tests check_7fc973665ef2_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d057edd5c56c0
原文节选
第二十五条（节选）　鼓励村（居）民委员会、养老院、福利院、老年大学等为老年人提供阅读服务。
鼓励事项
-/
def check_7fc973665ef2_25 : Rule := ⟨.encourage, "", none, "村（居）民委员会、养老院、福利院、老年大学等为老年人提供阅读服务"⟩
theorem rule_7fc973665ef2_25 (e : Evidence) (c : Claim) :
    review check_7fc973665ef2_25 e c = .matchesText ↔ applies check_7fc973665ef2_25 e c :=
  matches_iff check_7fc973665ef2_25 e c
example : tests check_7fc973665ef2_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d057edd5c56c0
原文节选
第三十一条（节选）　鼓励和支持地方特色出版物、盲文出版物、大号字体出版物和有声出版物的创作、出版和传播；
鼓励与支持事项
-/
def check_7fc973665ef2_31 : Rule := ⟨.both, "", none, "地方特色出版物、盲文出版物、大号字体出版物和有声出版物的创作、出版和传播"⟩
theorem rule_7fc973665ef2_31 (e : Evidence) (c : Claim) :
    review check_7fc973665ef2_31 e c = .matchesText ↔ applies check_7fc973665ef2_31 e c :=
  matches_iff check_7fc973665ef2_31 e c
example : tests check_7fc973665ef2_31 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d057edd5c56c0
原文节选
第三十五条（节选）　鼓励出版发行企业在高等院校和其他高等教育机构开办校园书店。
鼓励事项
-/
def check_7fc973665ef2_35 : Rule := ⟨.encourage, "", none, "出版发行企业在高等院校和其他高等教育机构开办校园书店"⟩
theorem rule_7fc973665ef2_35 (e : Evidence) (c : Claim) :
    review check_7fc973665ef2_35 e c = .matchesText ↔ applies check_7fc973665ef2_35 e c :=
  matches_iff check_7fc973665ef2_35 e c
example : tests check_7fc973665ef2_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文节选
第四十八条（节选）　鼓励和支持学校图书馆、科研机构图书馆、其他类型图书馆以及社会组织和个人设立的图书馆向社会公众开放。
鼓励与支持事项
-/
def check_3b1abaed1961_48 : Rule := ⟨.both, "", none, "学校图书馆、科研机构图书馆、其他类型图书馆以及社会组织和个人设立的图书馆向社会公众开放"⟩
theorem rule_3b1abaed1961_48 (e : Evidence) (c : Claim) :
    review check_3b1abaed1961_48 e c = .matchesText ↔ applies check_3b1abaed1961_48 e c :=
  matches_iff check_3b1abaed1961_48 e c
example : tests check_3b1abaed1961_48 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0fc856e58f4
原文节选
第二十条（节选）　支持城乡居民开展健康文明的群众性文化体育活动。
支持事项
-/
def check_9e8339ab0789_20 : Rule := ⟨.support, "", none, "城乡居民开展健康文明的群众性文化体育活动"⟩
theorem rule_9e8339ab0789_20 (e : Evidence) (c : Claim) :
    review check_9e8339ab0789_20 e c = .matchesText ↔ applies check_9e8339ab0789_20 e c :=
  matches_iff check_9e8339ab0789_20 e c
example : tests check_9e8339ab0789_20 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0fc856e58f4
原文节选
第四十九条（节选）　鼓励和支持文化专业人员、高校毕业生和志愿者到基层从事公共文化服务工作。
鼓励与支持事项
-/
def check_9e8339ab0789_49 : Rule := ⟨.both, "", none, "文化专业人员、高校毕业生和志愿者到基层从事公共文化服务工作"⟩
theorem rule_9e8339ab0789_49 (e : Evidence) (c : Claim) :
    review check_9e8339ab0789_49 e c = .matchesText ↔ applies check_9e8339ab0789_49 e c :=
  matches_iff check_9e8339ab0789_49 e c
example : tests check_9e8339ab0789_49 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第六十条（节选）　鼓励有条件的行政村依法将集体经济收益按照一定比例用于解决本村老年人的养老服务需求。
鼓励事项
-/
def check_452161a4cf5b_60 : Rule := ⟨.encourage, "", some "有条件的", "行政村依法将集体经济收益按照一定比例用于解决本村老年人的养老服务需求"⟩
theorem rule_452161a4cf5b_60 (e : Evidence) (c : Claim) :
    review check_452161a4cf5b_60 e c = .matchesText ↔ applies check_452161a4cf5b_60 e c :=
  matches_iff check_452161a4cf5b_60 e c
example : tests check_452161a4cf5b_60 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文节选
第四十八条（节选）　鼓励和支持科研院所、高等院校的种业科研人员到企业开展科技创新。
鼓励与支持事项
-/
def check_b2202d0dd9e2_48 : Rule := ⟨.both, "", none, "科研院所、高等院校的种业科研人员到企业开展科技创新"⟩
theorem rule_b2202d0dd9e2_48 (e : Evidence) (c : Claim) :
    review check_b2202d0dd9e2_48 e c = .matchesText ↔ applies check_b2202d0dd9e2_48 e c :=
  matches_iff check_b2202d0dd9e2_48 e c
example : tests check_b2202d0dd9e2_48 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecabc3a2d3867
原文节选
第二十五条（节选）　鼓励组建或者引入专业化供水单位对本行政区域内农村供水工程实行统一经营管理。
鼓励事项
-/
def check_3d1bfafba0a0_25 : Rule := ⟨.encourage, "", none, "组建或者引入专业化供水单位对本行政区域内农村供水工程实行统一经营管理"⟩
theorem rule_3d1bfafba0a0_25 (e : Evidence) (c : Claim) :
    review check_3d1bfafba0a0_25 e c = .matchesText ↔ applies check_3d1bfafba0a0_25 e c :=
  matches_iff check_3d1bfafba0a0_25 e c
example : tests check_3d1bfafba0a0_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd675a3e69
原文节选
第十一条（节选）　鼓励和支持农村中介组织依法利用集体资产进行各种农产品的流通活动。
鼓励与支持事项
-/
def check_32375b969118_11 : Rule := ⟨.both, "", none, "农村中介组织依法利用集体资产进行各种农产品的流通活动"⟩
theorem rule_32375b969118_11 (e : Evidence) (c : Claim) :
    review check_32375b969118_11 e c = .matchesText ↔ applies check_32375b969118_11 e c :=
  matches_iff check_32375b969118_11 e c
example : tests check_32375b969118_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee8ebd292ee4
原文节选
第二十条（节选）　鼓励和支持华侨投资企业依法通过信贷、发行股票和债券等方式融资。
鼓励与支持事项
-/
def check_4e438a91b81e_20 : Rule := ⟨.both, "", none, "华侨投资企业依法通过信贷、发行股票和债券等方式融资"⟩
theorem rule_4e438a91b81e_20 (e : Evidence) (c : Claim) :
    review check_4e438a91b81e_20 e c = .matchesText ↔ applies check_4e438a91b81e_20 e c :=
  matches_iff check_4e438a91b81e_20 e c
example : tests check_4e438a91b81e_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee8ebd292ee4
原文节选
第二十四条（节选）　鼓励和支持华侨及其投资企业进行专利申请、商标注册、著作权登记等。
鼓励与支持事项
-/
def check_4e438a91b81e_24 : Rule := ⟨.both, "", none, "华侨及其投资企业进行专利申请、商标注册、著作权登记等"⟩
theorem rule_4e438a91b81e_24 (e : Evidence) (c : Claim) :
    review check_4e438a91b81e_24 e c = .matchesText ↔ applies check_4e438a91b81e_24 e c :=
  matches_iff check_4e438a91b81e_24 e c
example : tests check_4e438a91b81e_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d019a7055b
原文节选
第七条（节选）　鼓励社会资本投入、参与古茶树保护和开发利用。
鼓励事项
-/
def check_6ef9cc845d8f_7 : Rule := ⟨.encourage, "", none, "社会资本投入、参与古茶树保护和开发利用"⟩
theorem rule_6ef9cc845d8f_7 (e : Evidence) (c : Claim) :
    review check_6ef9cc845d8f_7 e c = .matchesText ↔ applies check_6ef9cc845d8f_7 e c :=
  matches_iff check_6ef9cc845d8f_7 e c
example : tests check_6ef9cc845d8f_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第三十一条（节选）　鼓励支持商品生产者、经营者和消费者使用可降解塑料制品进行商品预包装和盛装携提物品。
鼓励与支持事项
-/
def check_8be41f09ca4b_31 : Rule := ⟨.both, "", none, "商品生产者、经营者和消费者使用可降解塑料制品进行商品预包装和盛装携提物品"⟩
theorem rule_8be41f09ca4b_31 (e : Evidence) (c : Claim) :
    review check_8be41f09ca4b_31 e c = .matchesText ↔ applies check_8be41f09ca4b_31 e c :=
  matches_iff check_8be41f09ca4b_31 e c
example : tests check_8be41f09ca4b_31 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第三十九条（节选）　鼓励使用易降解的农膜、化肥包装物、果袋等农业投入品。
鼓励事项
-/
def check_8be41f09ca4b_39 : Rule := ⟨.encourage, "", none, "使用易降解的农膜、化肥包装物、果袋等农业投入品"⟩
theorem rule_8be41f09ca4b_39 (e : Evidence) (c : Claim) :
    review check_8be41f09ca4b_39 e c = .matchesText ↔ applies check_8be41f09ca4b_39 e c :=
  matches_iff check_8be41f09ca4b_39 e c
example : tests check_8be41f09ca4b_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c46be60546
原文节选
第八条（节选）　鼓励和支持少数民族学习和使用国家通用语言文字。
鼓励与支持事项
-/
def check_16e2b46b2076_8 : Rule := ⟨.both, "", none, "少数民族学习和使用国家通用语言文字"⟩
theorem rule_16e2b46b2076_8 (e : Evidence) (c : Claim) :
    review check_16e2b46b2076_8 e c = .matchesText ↔ applies check_16e2b46b2076_8 e c :=
  matches_iff check_16e2b46b2076_8 e c
example : tests check_16e2b46b2076_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第五十三条（节选）　鼓励进城落户的农村村民依法自愿有偿退出宅基地。
鼓励事项
-/
def check_8fb18be3bb51_53 : Rule := ⟨.encourage, "", none, "进城落户的农村村民依法自愿有偿退出宅基地"⟩
theorem rule_8fb18be3bb51_53 (e : Evidence) (c : Claim) :
    review check_8fb18be3bb51_53 e c = .matchesText ↔ applies check_8fb18be3bb51_53 e c :=
  matches_iff check_8fb18be3bb51_53 e c
example : tests check_8fb18be3bb51_53 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eff7b7191d47
原文节选
第六条（节选）　鼓励编纂部门志、行业志、专题志等志书和部门年鉴、行业年鉴、专题年鉴等年鉴。
鼓励事项
-/
def check_351b49f9a7e9_6 : Rule := ⟨.encourage, "", none, "编纂部门志、行业志、专题志等志书和部门年鉴、行业年鉴、专题年鉴等年鉴"⟩
theorem rule_351b49f9a7e9_6 (e : Evidence) (c : Claim) :
    review check_351b49f9a7e9_6 e c = .matchesText ↔ applies check_351b49f9a7e9_6 e c :=
  matches_iff check_351b49f9a7e9_6 e c
example : tests check_351b49f9a7e9_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eff7b7191d47
原文节选
第十九条（节选）　鼓励建设数字方志馆。
鼓励事项
-/
def check_351b49f9a7e9_19 : Rule := ⟨.encourage, "", none, "建设数字方志馆"⟩
theorem rule_351b49f9a7e9_19 (e : Evidence) (c : Claim) :
    review check_351b49f9a7e9_19 e c = .matchesText ↔ applies check_351b49f9a7e9_19 e c :=
  matches_iff check_351b49f9a7e9_19 e c
example : tests check_351b49f9a7e9_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eff7b7191d47
原文节选
第二十五条（节选）　鼓励和支持单位、个人从事地方志文献开发和研究。
鼓励与支持事项
-/
def check_351b49f9a7e9_25 : Rule := ⟨.both, "", none, "单位、个人从事地方志文献开发和研究"⟩
theorem rule_351b49f9a7e9_25 (e : Evidence) (c : Claim) :
    review check_351b49f9a7e9_25 e c = .matchesText ↔ applies check_351b49f9a7e9_25 e c :=
  matches_iff check_351b49f9a7e9_25 e c
example : tests check_351b49f9a7e9_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第二十八条（节选）　鼓励出租汽车客运采取电召服务、专用点候车等方式运营。
鼓励事项
-/
def check_92abd2f60118_28 : Rule := ⟨.encourage, "", none, "出租汽车客运采取电召服务、专用点候车等方式运营"⟩
theorem rule_92abd2f60118_28 (e : Evidence) (c : Claim) :
    review check_92abd2f60118_28 e c = .matchesText ↔ applies check_92abd2f60118_28 e c :=
  matches_iff check_92abd2f60118_28 e c
example : tests check_92abd2f60118_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文节选
第四十条（节选）　鼓励燃气经营者和燃气用户投保燃气事故责任保险。
鼓励事项
-/
def check_fd9490a6d090_40 : Rule := ⟨.encourage, "", none, "燃气经营者和燃气用户投保燃气事故责任保险"⟩
theorem rule_fd9490a6d090_40 (e : Evidence) (c : Claim) :
    review check_fd9490a6d090_40 e c = .matchesText ↔ applies check_fd9490a6d090_40 e c :=
  matches_iff check_fd9490a6d090_40 e c
example : tests check_fd9490a6d090_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第三十八条（节选）　鼓励有条件的企业依法设立扶贫公益基金和开展扶贫公益信托。
鼓励事项
-/
def check_fbfe4831ebdb_38 : Rule := ⟨.encourage, "", some "有条件的", "企业依法设立扶贫公益基金和开展扶贫公益信托"⟩
theorem rule_fbfe4831ebdb_38 (e : Evidence) (c : Claim) :
    review check_fbfe4831ebdb_38 e c = .matchesText ↔ applies check_fbfe4831ebdb_38 e c :=
  matches_iff check_fbfe4831ebdb_38 e c
example : tests check_fbfe4831ebdb_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第四十三条（节选）　鼓励参与扶贫开发活动的各类主体通过公开竞争的方式承接政府扶贫开发公共服务、承担扶贫开发项目的实施。
鼓励事项
-/
def check_fbfe4831ebdb_43 : Rule := ⟨.encourage, "", none, "参与扶贫开发活动的各类主体通过公开竞争的方式承接政府扶贫开发公共服务、承担扶贫开发项目的实施"⟩
theorem rule_fbfe4831ebdb_43 (e : Evidence) (c : Claim) :
    review check_fbfe4831ebdb_43 e c = .matchesText ↔ applies check_fbfe4831ebdb_43 e c :=
  matches_iff check_fbfe4831ebdb_43 e c
example : tests check_fbfe4831ebdb_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第七十五条（节选）　支持民主党派对精准扶贫、精准脱贫全过程开展监督。
支持事项
-/
def check_fbfe4831ebdb_75 : Rule := ⟨.support, "", none, "民主党派对精准扶贫、精准脱贫全过程开展监督"⟩
theorem rule_fbfe4831ebdb_75 (e : Evidence) (c : Claim) :
    review check_fbfe4831ebdb_75 e c = .matchesText ↔ applies check_fbfe4831ebdb_75 e c :=
  matches_iff check_fbfe4831ebdb_75 e c
example : tests check_fbfe4831ebdb_75 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117001877c4e
原文节选
第三十一条（节选）　鼓励和支持数据中心运营主体在本省设立制造基地、区域总部和运营中心。
鼓励与支持事项
-/
def check_825fbb2010b8_31 : Rule := ⟨.both, "", none, "数据中心运营主体在本省设立制造基地、区域总部和运营中心"⟩
theorem rule_825fbb2010b8_31 (e : Evidence) (c : Claim) :
    review check_825fbb2010b8_31 e c = .matchesText ↔ applies check_825fbb2010b8_31 e c :=
  matches_iff check_825fbb2010b8_31 e c
example : tests check_825fbb2010b8_31 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117001877c4e
原文节选
第三十六条（节选）　鼓励和支持符合条件的大数据企业依法进入资本市场融资。
鼓励与支持事项
-/
def check_825fbb2010b8_36 : Rule := ⟨.both, "", some "符合条件的", "大数据企业依法进入资本市场融资"⟩
theorem rule_825fbb2010b8_36 (e : Evidence) (c : Claim) :
    review check_825fbb2010b8_36 e c = .matchesText ↔ applies check_825fbb2010b8_36 e c :=
  matches_iff check_825fbb2010b8_36 e c
example : tests check_825fbb2010b8_36 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977797ffb435ab
原文节选
第二十一条（节选）　鼓励幼儿园在保证安全的前提下利用当地自然资源和优秀文化资源自制玩教具。
鼓励事项
-/
def check_6a8eee119388_21 : Rule := ⟨.encourage, "", none, "幼儿园在保证安全的前提下利用当地自然资源和优秀文化资源自制玩教具"⟩
theorem rule_6a8eee119388_21 (e : Evidence) (c : Claim) :
    review check_6a8eee119388_21 e c = .matchesText ↔ applies check_6a8eee119388_21 e c :=
  matches_iff check_6a8eee119388_21 e c
example : tests check_6a8eee119388_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第八条（节选）　鼓励、支持单位和个人在安顺屯堡村寨内从事有利于安顺屯堡文化遗产保护的生态建设。
鼓励与支持事项
-/
def check_f0a9db752601_8 : Rule := ⟨.both, "", none, "单位和个人在安顺屯堡村寨内从事有利于安顺屯堡文化遗产保护的生态建设"⟩
theorem rule_f0a9db752601_8 (e : Evidence) (c : Claim) :
    review check_f0a9db752601_8 e c = .matchesText ↔ applies check_f0a9db752601_8 e c :=
  matches_iff check_f0a9db752601_8 e c
example : tests check_f0a9db752601_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第二十八条（节选）　鼓励社会各界加大对安顺屯堡文化遗产资源的旅游开发投入。
鼓励事项
-/
def check_f0a9db752601_28 : Rule := ⟨.encourage, "", none, "社会各界加大对安顺屯堡文化遗产资源的旅游开发投入"⟩
theorem rule_f0a9db752601_28 (e : Evidence) (c : Claim) :
    review check_f0a9db752601_28 e c = .matchesText ↔ applies check_f0a9db752601_28 e c :=
  matches_iff check_f0a9db752601_28 e c
example : tests check_f0a9db752601_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第三十条（节选）　鼓励屯堡村寨村(居)民通过生产经营传统工艺品、艺术表演、民俗展示、参与开发等方式获得收益。
鼓励事项
-/
def check_f0a9db752601_30 : Rule := ⟨.encourage, "", none, "屯堡村寨村(居)民通过生产经营传统工艺品、艺术表演、民俗展示、参与开发等方式获得收益"⟩
theorem rule_f0a9db752601_30 (e : Evidence) (c : Claim) :
    review check_f0a9db752601_30 e c = .matchesText ↔ applies check_f0a9db752601_30 e c :=
  matches_iff check_f0a9db752601_30 e c
example : tests check_f0a9db752601_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第四条（节选）　鼓励妇女自尊、自信、自立、自强。
鼓励事项
-/
def check_8c87335f528a_4 : Rule := ⟨.encourage, "", none, "妇女自尊、自信、自立、自强"⟩
theorem rule_8c87335f528a_4 (e : Evidence) (c : Claim) :
    review check_8c87335f528a_4 e c = .matchesText ↔ applies check_8c87335f528a_4 e c :=
  matches_iff check_8c87335f528a_4 e c
example : tests check_8c87335f528a_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第二十二条（节选）　鼓励超市、商场、影院等人员聚集的经营场所配备满足妇女需要的公共厕所和母婴室等设施。
鼓励事项
-/
def check_8c87335f528a_22 : Rule := ⟨.encourage, "", none, "超市、商场、影院等人员聚集的经营场所配备满足妇女需要的公共厕所和母婴室等设施"⟩
theorem rule_8c87335f528a_22 (e : Evidence) (c : Claim) :
    review check_8c87335f528a_22 e c = .matchesText ↔ applies check_8c87335f528a_22 e c :=
  matches_iff check_8c87335f528a_22 e c
example : tests check_8c87335f528a_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7be830895
原文节选
第二十二条（节选）　鼓励和支持民族自治地方保护和建设具有民族特色的街区和建筑。
鼓励与支持事项
-/
def check_3c5c2a096c79_22 : Rule := ⟨.both, "", none, "民族自治地方保护和建设具有民族特色的街区和建筑"⟩
theorem rule_3c5c2a096c79_22 (e : Evidence) (c : Claim) :
    review check_3c5c2a096c79_22 e c = .matchesText ↔ applies check_3c5c2a096c79_22 e c :=
  matches_iff check_3c5c2a096c79_22 e c
example : tests check_3c5c2a096c79_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae0dd2614d6
原文节选
第十一条（节选）　鼓励单位和个人依法依规开发、利用水能资源。
鼓励事项
-/
def check_76fa98a93921_11 : Rule := ⟨.encourage, "", none, "单位和个人依法依规开发、利用水能资源"⟩
theorem rule_76fa98a93921_11 (e : Evidence) (c : Claim) :
    review check_76fa98a93921_11 e c = .matchesText ↔ applies check_76fa98a93921_11 e c :=
  matches_iff check_76fa98a93921_11 e c
example : tests check_76fa98a93921_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文节选
第三十三条（节选）　鼓励和支持在开发区发展加工贸易企业。
鼓励与支持事项
-/
def check_0a3fa4418af9_33 : Rule := ⟨.both, "", none, "在开发区发展加工贸易企业"⟩
theorem rule_0a3fa4418af9_33 (e : Evidence) (c : Claim) :
    review check_0a3fa4418af9_33 e c = .matchesText ↔ applies check_0a3fa4418af9_33 e c :=
  matches_iff check_0a3fa4418af9_33 e c
example : tests check_0a3fa4418af9_33 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915a05b6a917b9
原文节选
第十四条（节选）　鼓励社会公众以电子支付或者其他合法的形式开展捐赠。
鼓励事项
-/
def check_d6c709412b76_14 : Rule := ⟨.encourage, "", none, "社会公众以电子支付或者其他合法的形式开展捐赠"⟩
theorem rule_d6c709412b76_14 (e : Evidence) (c : Claim) :
    review check_d6c709412b76_14 e c = .matchesText ↔ applies check_d6c709412b76_14 e c :=
  matches_iff check_d6c709412b76_14 e c
example : tests check_d6c709412b76_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915a05b6a917b9
原文节选
第二十九条（节选）　鼓励慈善组织与城乡社区组织合作开展有关慈善活动。
鼓励事项
-/
def check_d6c709412b76_29 : Rule := ⟨.encourage, "", none, "慈善组织与城乡社区组织合作开展有关慈善活动"⟩
theorem rule_d6c709412b76_29 (e : Evidence) (c : Claim) :
    review check_d6c709412b76_29 e c = .matchesText ↔ applies check_d6c709412b76_29 e c :=
  matches_iff check_d6c709412b76_29 e c
example : tests check_d6c709412b76_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第四十三条（节选）　支持市、县级人民政府政务服务管理机构根据经济社会发展需要,推进跨省政务服务协作。
支持事项
-/
def check_8c04426c8c57_43 : Rule := ⟨.support, "", none, "市、县级人民政府政务服务管理机构根据经济社会发展需要,推进跨省政务服务协作"⟩
theorem rule_8c04426c8c57_43 (e : Evidence) (c : Claim) :
    review check_8c04426c8c57_43 e c = .matchesText ↔ applies check_8c04426c8c57_43 e c :=
  matches_iff check_8c04426c8c57_43 e c
example : tests check_8c04426c8c57_43 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第四十五条（节选）　鼓励政务服务机构提供紧急办理、上门办理、节假日办理等便民服务,具体措施由各级政务服务中心会同政务服务机构规定和公布。
鼓励事项
-/
def check_8c04426c8c57_45 : Rule := ⟨.encourage, "", none, "政务服务机构提供紧急办理、上门办理、节假日办理等便民服务,具体措施由各级政务服务中心会同政务服务机构规定和公布"⟩
theorem rule_8c04426c8c57_45 (e : Evidence) (c : Claim) :
    review check_8c04426c8c57_45 e c = .matchesText ↔ applies check_8c04426c8c57_45 e c :=
  matches_iff check_8c04426c8c57_45 e c
example : tests check_8c04426c8c57_45 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第五十五条（节选）　支持新闻媒体及时、准确宣传报道政务服务改革措施和成效,为优化营商环境创造良好的舆论氛围。
支持事项
-/
def check_8c04426c8c57_55 : Rule := ⟨.support, "", none, "新闻媒体及时、准确宣传报道政务服务改革措施和成效,为优化营商环境创造良好的舆论氛围"⟩
theorem rule_8c04426c8c57_55 (e : Evidence) (c : Claim) :
    review check_8c04426c8c57_55 e c = .matchesText ↔ applies check_8c04426c8c57_55 e c :=
  matches_iff check_8c04426c8c57_55 e c
example : tests check_8c04426c8c57_55 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文节选
第十条（节选）　鼓励各市、州人民政府通过全省统一的政府数据共享平台归集、管理和维护本行政区域的基础数据、主题数据。
鼓励事项
-/
def check_edf5d9e01731_10 : Rule := ⟨.encourage, "", none, "各市、州人民政府通过全省统一的政府数据共享平台归集、管理和维护本行政区域的基础数据、主题数据"⟩
theorem rule_edf5d9e01731_10 (e : Evidence) (c : Claim) :
    review check_edf5d9e01731_10 e c = .matchesText ↔ applies check_edf5d9e01731_10 e c :=
  matches_iff check_edf5d9e01731_10 e c
example : tests check_edf5d9e01731_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省教师条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe798c061f7
原文节选
第三十二条（节选）　鼓励和支持社会组织和个人向依法成立的教师奖励基金组织提供捐助。
鼓励与支持事项
-/
def check_94309a0da2f0_32 : Rule := ⟨.both, "", none, "社会组织和个人向依法成立的教师奖励基金组织提供捐助"⟩
theorem rule_94309a0da2f0_32 (e : Evidence) (c : Claim) :
    review check_94309a0da2f0_32 e c = .matchesText ↔ applies check_94309a0da2f0_32 e c :=
  matches_iff check_94309a0da2f0_32 e c
example : tests check_94309a0da2f0_32 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文节选
第九条（节选）　鼓励数据流通交易主体通过依法设立的数据交易场所进行场内交易。
鼓励事项
-/
def check_10153274ecca_9 : Rule := ⟨.encourage, "", none, "数据流通交易主体通过依法设立的数据交易场所进行场内交易"⟩
theorem rule_10153274ecca_9 (e : Evidence) (c : Claim) :
    review check_10153274ecca_9 e c = .matchesText ↔ applies check_10153274ecca_9 e c :=
  matches_iff check_10153274ecca_9 e c
example : tests check_10153274ecca_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文节选
第十二条（节选）　鼓励各级国有企业依法依规运用自主运营或者授权运营等形式运营本单位数据。
鼓励事项
-/
def check_10153274ecca_12 : Rule := ⟨.encourage, "", none, "各级国有企业依法依规运用自主运营或者授权运营等形式运营本单位数据"⟩
theorem rule_10153274ecca_12 (e : Evidence) (c : Claim) :
    review check_10153274ecca_12 e c = .matchesText ↔ applies check_10153274ecca_12 e c :=
  matches_iff check_10153274ecca_12 e c
example : tests check_10153274ecca_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文节选
第二十六条（节选）　鼓励和支持数据流通交易主体以及企业、高等院校、科研机构、行业组织等开展或者参与数据流通交易国家标准、行业标准、地方标准、团体标准、企业标准的制定。
鼓励与支持事项
-/
def check_10153274ecca_26 : Rule := ⟨.both, "", none, "数据流通交易主体以及企业、高等院校、科研机构、行业组织等开展或者参与数据流通交易国家标准、行业标准、地方标准、团体标准、企业标准的制定"⟩
theorem rule_10153274ecca_26 (e : Evidence) (c : Claim) :
    review check_10153274ecca_26 e c = .matchesText ↔ applies check_10153274ecca_26 e c :=
  matches_iff check_10153274ecca_26 e c
example : tests check_10153274ecca_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文节选
第二十七条（节选）　支持在金融、教育、税务、医疗、文旅、体育、人力资源、住建、通信、能源、交通、气象、公共资源交易、水利、生态环境、自然资源、农业农村等领域培育行业性、产业化数据商。
支持事项
-/
def check_10153274ecca_27 : Rule := ⟨.support, "", none, "在金融、教育、税务、医疗、文旅、体育、人力资源、住建、通信、能源、交通、气象、公共资源交易、水利、生态环境、自然资源、农业农村等领域培育行业性、产业化数据商"⟩
theorem rule_10153274ecca_27 (e : Evidence) (c : Claim) :
    review check_10153274ecca_27 e c = .matchesText ↔ applies check_10153274ecca_27 e c :=
  matches_iff check_10153274ecca_27 e c
example : tests check_10153274ecca_27 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第三十条（节选）　鼓励国家机关、企业事业单位、社会组织对其职工、会员的文明行为进行表彰奖励。
鼓励事项
-/
def check_0b7bbd2bd614_30 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位、社会组织对其职工、会员的文明行为进行表彰奖励"⟩
theorem rule_0b7bbd2bd614_30 (e : Evidence) (c : Claim) :
    review check_0b7bbd2bd614_30 e c = .matchesText ↔ applies check_0b7bbd2bd614_30 e c :=
  matches_iff check_0b7bbd2bd614_30 e c
example : tests check_0b7bbd2bd614_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300d0d8f56851
原文节选
第七条（节选）　鼓励和支持单位和个人建立与本省历史文物、少数民族文物等相关、具有地方特点的专题博物馆。
鼓励与支持事项
-/
def check_75e862d2e613_7 : Rule := ⟨.both, "", none, "单位和个人建立与本省历史文物、少数民族文物等相关、具有地方特点的专题博物馆"⟩
theorem rule_75e862d2e613_7 (e : Evidence) (c : Claim) :
    review check_75e862d2e613_7 e c = .matchesText ↔ applies check_75e862d2e613_7 e c :=
  matches_iff check_75e862d2e613_7 e c
example : tests check_75e862d2e613_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efe488fdd470d
原文节选
第九条（节选）　鼓励农村建设工程使用新型墙体材料。
鼓励事项
-/
def check_4a6f1fae5f98_9 : Rule := ⟨.encourage, "", none, "农村建设工程使用新型墙体材料"⟩
theorem rule_4a6f1fae5f98_9 (e : Evidence) (c : Claim) :
    review check_4a6f1fae5f98_9 e c = .matchesText ↔ applies check_4a6f1fae5f98_9 e c :=
  matches_iff check_4a6f1fae5f98_9 e c
example : tests check_4a6f1fae5f98_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efe488fdd470d
原文节选
第十一条（节选）　鼓励科研机构、大专院校、企业和个人研发科技含量高、拥有自主知识产权、经济适用、节能环保的新型墙体材料以及相关技术、设备和工艺。
鼓励事项
-/
def check_4a6f1fae5f98_11 : Rule := ⟨.encourage, "", none, "科研机构、大专院校、企业和个人研发科技含量高、拥有自主知识产权、经济适用、节能环保的新型墙体材料以及相关技术、设备和工艺"⟩
theorem rule_4a6f1fae5f98_11 (e : Evidence) (c : Claim) :
    review check_4a6f1fae5f98_11 e c = .matchesText ↔ applies check_4a6f1fae5f98_11 e c :=
  matches_iff check_4a6f1fae5f98_11 e c
example : tests check_4a6f1fae5f98_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第八条（节选）　鼓励依法利用废弃矿山、工厂闲置土地等进行旅游开发。
鼓励事项
-/
def check_c368abf7ef45_8 : Rule := ⟨.encourage, "", none, "依法利用废弃矿山、工厂闲置土地等进行旅游开发"⟩
theorem rule_c368abf7ef45_8 (e : Evidence) (c : Claim) :
    review check_c368abf7ef45_8 e c = .matchesText ↔ applies check_c368abf7ef45_8 e c :=
  matches_iff check_c368abf7ef45_8 e c
example : tests check_c368abf7ef45_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第三十二条（节选）　鼓励和支持发展旅游用品、户外休闲用品和旅游装备制造业。
鼓励与支持事项
-/
def check_c368abf7ef45_32 : Rule := ⟨.both, "", none, "发展旅游用品、户外休闲用品和旅游装备制造业"⟩
theorem rule_c368abf7ef45_32 (e : Evidence) (c : Claim) :
    review check_c368abf7ef45_32 e c = .matchesText ↔ applies check_c368abf7ef45_32 e c :=
  matches_iff check_c368abf7ef45_32 e c
example : tests check_c368abf7ef45_32 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第三十四条（节选）　鼓励旅游商品经营者为旅游者购买商品提供包装、运送等配套服务。
鼓励事项
-/
def check_c368abf7ef45_34 : Rule := ⟨.encourage, "", none, "旅游商品经营者为旅游者购买商品提供包装、运送等配套服务"⟩
theorem rule_c368abf7ef45_34 (e : Evidence) (c : Claim) :
    review check_c368abf7ef45_34 e c = .matchesText ↔ applies check_c368abf7ef45_34 e c :=
  matches_iff check_c368abf7ef45_34 e c
example : tests check_c368abf7ef45_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第九条（节选）　各级人民政府鼓励和支持社会组织、社会工作者参与未成年人保护。
鼓励与支持事项
-/
def check_89d8fa268aac_9 : Rule := ⟨.both, "各级人民政府", none, "社会组织、社会工作者参与未成年人保护"⟩
theorem rule_89d8fa268aac_9 (e : Evidence) (c : Claim) :
    review check_89d8fa268aac_9 e c = .matchesText ↔ applies check_89d8fa268aac_9 e c :=
  matches_iff check_89d8fa268aac_9 e c
example : tests check_89d8fa268aac_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省未成年人家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282de7087139
原文节选
第十条（节选）　鼓励利用微博、微信和手机客户端等开展家庭教育信息交流。
鼓励事项
-/
def check_fa3cc8e38677_10 : Rule := ⟨.encourage, "", none, "利用微博、微信和手机客户端等开展家庭教育信息交流"⟩
theorem rule_fa3cc8e38677_10 (e : Evidence) (c : Claim) :
    review check_fa3cc8e38677_10 e c = .matchesText ↔ applies check_fa3cc8e38677_10 e c :=
  matches_iff check_fa3cc8e38677_10 e c
example : tests check_fa3cc8e38677_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省未成年人家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282de7087139
原文节选
第二十七条（节选）　鼓励高等院校设置家庭教育相关专业或者开设家庭教育课程；
鼓励事项
-/
def check_fa3cc8e38677_27 : Rule := ⟨.encourage, "", none, "高等院校设置家庭教育相关专业或者开设家庭教育课程"⟩
theorem rule_fa3cc8e38677_27 (e : Evidence) (c : Claim) :
    review check_fa3cc8e38677_27 e c = .matchesText ↔ applies check_fa3cc8e38677_27 e c :=
  matches_iff check_fa3cc8e38677_27 e c
example : tests check_fa3cc8e38677_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省未成年人家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282de7087139
原文节选
第二十九条（节选）　鼓励和支持家庭教育服务机构开展公益性的家庭教育服务活动。
鼓励与支持事项
-/
def check_fa3cc8e38677_29 : Rule := ⟨.both, "", none, "家庭教育服务机构开展公益性的家庭教育服务活动"⟩
theorem rule_fa3cc8e38677_29 (e : Evidence) (c : Claim) :
    review check_fa3cc8e38677_29 e c = .matchesText ↔ applies check_fa3cc8e38677_29 e c :=
  matches_iff check_fa3cc8e38677_29 e c
example : tests check_fa3cc8e38677_29 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省未成年人家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282de7087139
原文节选
第三十条（节选）　鼓励和支持社会服务机构和志愿服务组织、志愿者开展家庭教育志愿服务活动。
鼓励与支持事项
-/
def check_fa3cc8e38677_30 : Rule := ⟨.both, "", none, "社会服务机构和志愿服务组织、志愿者开展家庭教育志愿服务活动"⟩
theorem rule_fa3cc8e38677_30 (e : Evidence) (c : Claim) :
    review check_fa3cc8e38677_30 e c = .matchesText ↔ applies check_fa3cc8e38677_30 e c :=
  matches_iff check_fa3cc8e38677_30 e c
example : tests check_fa3cc8e38677_30 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省未成年人家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282de7087139
原文节选
第三十二条（节选）　鼓励家庭教育服务机构、心理咨询机构开展与家庭教育相关的心理疏导、危机干预等指导服务。
鼓励事项
-/
def check_fa3cc8e38677_32 : Rule := ⟨.encourage, "", none, "家庭教育服务机构、心理咨询机构开展与家庭教育相关的心理疏导、危机干预等指导服务"⟩
theorem rule_fa3cc8e38677_32 (e : Evidence) (c : Claim) :
    review check_fa3cc8e38677_32 e c = .matchesText ↔ applies check_fa3cc8e38677_32 e c :=
  matches_iff check_fa3cc8e38677_32 e c
example : tests check_fa3cc8e38677_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文节选
第三十三条（节选）　县级以上人民政府鼓励保险机构开展林木种苗生产保险。
鼓励事项
-/
def check_bf9b91065aed_33 : Rule := ⟨.encourage, "县级以上人民政府", none, "保险机构开展林木种苗生产保险"⟩
theorem rule_bf9b91065aed_33 (e : Evidence) (c : Claim) :
    review check_bf9b91065aed_33 e c = .matchesText ↔ applies check_bf9b91065aed_33 e c :=
  matches_iff check_bf9b91065aed_33 e c
example : tests check_bf9b91065aed_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第十八条（节选）　鼓励单位和个人将属于其所有的对国家和社会具有重要保存价值的档案捐献给国家档案馆。
鼓励事项
-/
def check_97a7792f7b11_18 : Rule := ⟨.encourage, "", none, "单位和个人将属于其所有的对国家和社会具有重要保存价值的档案捐献给国家档案馆"⟩
theorem rule_97a7792f7b11_18 (e : Evidence) (c : Claim) :
    review check_97a7792f7b11_18 e c = .matchesText ↔ applies check_97a7792f7b11_18 e c :=
  matches_iff check_97a7792f7b11_18 e c
example : tests check_97a7792f7b11_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c349a90424
原文节选
第七条（节选）　鼓励志愿服务组织、志愿者为残疾人提供志愿服务。
鼓励事项
-/
def check_0cb752a9e8f6_7 : Rule := ⟨.encourage, "", none, "志愿服务组织、志愿者为残疾人提供志愿服务"⟩
theorem rule_0cb752a9e8f6_7 (e : Evidence) (c : Claim) :
    review check_0cb752a9e8f6_7 e c = .matchesText ↔ applies check_0cb752a9e8f6_7 e c :=
  matches_iff check_0cb752a9e8f6_7 e c
example : tests check_0cb752a9e8f6_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省民族乡保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b75056e72
原文节选
第二十八条（节选）　支持民族乡保留村小学及必要的教学点。
支持事项
-/
def check_ed8ac5f24ffd_28 : Rule := ⟨.support, "", none, "民族乡保留村小学及必要的教学点"⟩
theorem rule_ed8ac5f24ffd_28 (e : Evidence) (c : Claim) :
    review check_ed8ac5f24ffd_28 e c = .matchesText ↔ applies check_ed8ac5f24ffd_28 e c :=
  matches_iff check_ed8ac5f24ffd_28 e c
example : tests check_ed8ac5f24ffd_28 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第七条（节选）　鼓励农村个人建房采取节能措施。
鼓励事项
-/
def check_0149c14be79d_7 : Rule := ⟨.encourage, "", none, "农村个人建房采取节能措施"⟩
theorem rule_0149c14be79d_7 (e : Evidence) (c : Claim) :
    review check_0149c14be79d_7 e c = .matchesText ↔ applies check_0149c14be79d_7 e c :=
  matches_iff check_0149c14be79d_7 e c
example : tests check_0149c14be79d_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第二十四条（节选）　鼓励民营经济组织依法直接融资。
鼓励事项
-/
def check_8717252db81a_24 : Rule := ⟨.encourage, "", none, "民营经济组织依法直接融资"⟩
theorem rule_8717252db81a_24 (e : Evidence) (c : Claim) :
    review check_8717252db81a_24 e c = .matchesText ↔ applies check_8717252db81a_24 e c :=
  matches_iff check_8717252db81a_24 e c
example : tests check_8717252db81a_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第二十七条（节选）　鼓励、支持民营经济组织在推动科技创新、培育新质生产力、建设现代化产业体系中积极发挥作用。
鼓励与支持事项
-/
def check_8717252db81a_27 : Rule := ⟨.both, "", none, "民营经济组织在推动科技创新、培育新质生产力、建设现代化产业体系中积极发挥作用"⟩
theorem rule_8717252db81a_27 (e : Evidence) (c : Claim) :
    review check_8717252db81a_27 e c = .matchesText ↔ applies check_8717252db81a_27 e c :=
  matches_iff check_8717252db81a_27 e c
example : tests check_8717252db81a_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第七条（节选）　鼓励、支持一切组织和个人对损害消费者合法权益的行为进行社会监督。
鼓励与支持事项
-/
def check_e89378e5bdcf_7 : Rule := ⟨.both, "", none, "一切组织和个人对损害消费者合法权益的行为进行社会监督"⟩
theorem rule_e89378e5bdcf_7 (e : Evidence) (c : Claim) :
    review check_e89378e5bdcf_7 e c = .matchesText ↔ applies check_e89378e5bdcf_7 e c :=
  matches_iff check_e89378e5bdcf_7 e c
example : tests check_e89378e5bdcf_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adc7d1b5e9c
原文节选
第七条（节选）　鼓励、支持单位和个人以宣传教育、志愿服务、捐赠等形式开展或者参与湿地保护活动。
鼓励与支持事项
-/
def check_e9596a42e5c3_7 : Rule := ⟨.both, "", none, "单位和个人以宣传教育、志愿服务、捐赠等形式开展或者参与湿地保护活动"⟩
theorem rule_e9596a42e5c3_7 (e : Evidence) (c : Claim) :
    review check_e9596a42e5c3_7 e c = .matchesText ↔ applies check_e9596a42e5c3_7 e c :=
  matches_iff check_e9596a42e5c3_7 e c
example : tests check_e9596a42e5c3_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第五十二条（节选）　鼓励企业事业单位和其他生产经营者自愿公开相关生态环境信息。
鼓励事项
-/
def check_99ecb89ee271_52 : Rule := ⟨.encourage, "", none, "企业事业单位和其他生产经营者自愿公开相关生态环境信息"⟩
theorem rule_99ecb89ee271_52 (e : Evidence) (c : Claim) :
    review check_99ecb89ee271_52 e c = .matchesText ↔ applies check_99ecb89ee271_52 e c :=
  matches_iff check_99ecb89ee271_52 e c
example : tests check_99ecb89ee271_52 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5b9fcb974164
原文节选
第五条（节选）　鼓励新闻媒体开展矛盾纠纷多元化解法律知识和典型案例的公益宣传。
鼓励事项
-/
def check_5c30ecbae853_5 : Rule := ⟨.encourage, "", none, "新闻媒体开展矛盾纠纷多元化解法律知识和典型案例的公益宣传"⟩
theorem rule_5c30ecbae853_5 (e : Evidence) (c : Claim) :
    review check_5c30ecbae853_5 e c = .matchesText ↔ applies check_5c30ecbae853_5 e c :=
  matches_iff check_5c30ecbae853_5 e c
example : tests check_5c30ecbae853_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5b9fcb974164
原文节选
第六条（节选）　鼓励和支持公道正派、热心调解、群众认可的社会人士、专业人士和有法律工作经历的退休人员等参与矛盾纠纷多元化解志愿服务。
鼓励与支持事项
-/
def check_5c30ecbae853_6 : Rule := ⟨.both, "", none, "公道正派、热心调解、群众认可的社会人士、专业人士和有法律工作经历的退休人员等参与矛盾纠纷多元化解志愿服务"⟩
theorem rule_5c30ecbae853_6 (e : Evidence) (c : Claim) :
    review check_5c30ecbae853_6 e c = .matchesText ↔ applies check_5c30ecbae853_6 e c :=
  matches_iff check_5c30ecbae853_6 e c
example : tests check_5c30ecbae853_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第二十三条（节选）　鼓励探矿权人对勘查区域内的矿产资源开展综合勘查、综合评价。
鼓励事项
-/
def check_7d8b127ab40a_23 : Rule := ⟨.encourage, "", none, "探矿权人对勘查区域内的矿产资源开展综合勘查、综合评价"⟩
theorem rule_7d8b127ab40a_23 (e : Evidence) (c : Claim) :
    review check_7d8b127ab40a_23 e c = .matchesText ↔ applies check_7d8b127ab40a_23 e c :=
  matches_iff check_7d8b127ab40a_23 e c
example : tests check_7d8b127ab40a_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第四十条（节选）　鼓励、支持社会资本采取自主投资、与政府合作、公益参与等模式开展历史遗留矿山生态修复与利用。
鼓励与支持事项
-/
def check_7d8b127ab40a_40 : Rule := ⟨.both, "", none, "社会资本采取自主投资、与政府合作、公益参与等模式开展历史遗留矿山生态修复与利用"⟩
theorem rule_7d8b127ab40a_40 (e : Evidence) (c : Claim) :
    review check_7d8b127ab40a_40 e c = .matchesText ↔ applies check_7d8b127ab40a_40 e c :=
  matches_iff check_7d8b127ab40a_40 e c
example : tests check_7d8b127ab40a_40 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第四十四条（节选）　鼓励金融机构对信用状况良好的信用主体在融资授信、利率费率、还款方式等方面给予优惠或者便利；
鼓励事项
-/
def check_12718b360098_44 : Rule := ⟨.encourage, "", none, "金融机构对信用状况良好的信用主体在融资授信、利率费率、还款方式等方面给予优惠或者便利"⟩
theorem rule_12718b360098_44 (e : Evidence) (c : Claim) :
    review check_12718b360098_44 e c = .matchesText ↔ applies check_12718b360098_44 e c :=
  matches_iff check_12718b360098_44 e c
example : tests check_12718b360098_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838c393764621c
原文节选
第二十五条（节选）　鼓励公民、法人和其他组织捐赠财产资助社会科学普及事业。
鼓励事项
-/
def check_fe6b11dfd193_25 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织捐赠财产资助社会科学普及事业"⟩
theorem rule_fe6b11dfd193_25 (e : Evidence) (c : Claim) :
    review check_fe6b11dfd193_25 e c = .matchesText ↔ applies check_fe6b11dfd193_25 e c :=
  matches_iff check_fe6b11dfd193_25 e c
example : tests check_fe6b11dfd193_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862e94d38d1e97
原文节选
第六条（节选）　鼓励社会力量采取依法设立科普基金、资助科普项目等方式参与科学技术普及、学术研究交流、人才培养、决策咨询等活动。
鼓励事项
-/
def check_bd5939e331e1_6 : Rule := ⟨.encourage, "", none, "社会力量采取依法设立科普基金、资助科普项目等方式参与科学技术普及、学术研究交流、人才培养、决策咨询等活动"⟩
theorem rule_bd5939e331e1_6 (e : Evidence) (c : Claim) :
    review check_bd5939e331e1_6 e c = .matchesText ↔ applies check_bd5939e331e1_6 e c :=
  matches_iff check_bd5939e331e1_6 e c
example : tests check_bd5939e331e1_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862e94d38d1e97
原文节选
第十二条（节选）　鼓励引进省外优秀科技人才到学会任职、兼职。
鼓励事项
-/
def check_bd5939e331e1_12 : Rule := ⟨.encourage, "", none, "引进省外优秀科技人才到学会任职、兼职"⟩
theorem rule_bd5939e331e1_12 (e : Evidence) (c : Claim) :
    review check_bd5939e331e1_12 e c = .matchesText ↔ applies check_bd5939e331e1_12 e c :=
  matches_iff check_bd5939e331e1_12 e c
example : tests check_bd5939e331e1_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省科学技术资金投入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3249b947594
原文节选
第十二条（节选）　鼓励非银行金融机构按照国家有关规定开展科技投资、信贷、保险和租赁业务。
鼓励事项
-/
def check_4f9d5559754f_12 : Rule := ⟨.encourage, "", none, "非银行金融机构按照国家有关规定开展科技投资、信贷、保险和租赁业务"⟩
theorem rule_4f9d5559754f_12 (e : Evidence) (c : Claim) :
    review check_4f9d5559754f_12 e c = .matchesText ↔ applies check_4f9d5559754f_12 e c :=
  matches_iff check_4f9d5559754f_12 e c
example : tests check_4f9d5559754f_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文节选
第二十九条（节选）　支持高等学校、科学技术研究开发机构、企业聘用具有博士学位或者高级专业技术职称及其他急需的专业技术人才。
支持事项
-/
def check_48c96caf5639_29 : Rule := ⟨.support, "", none, "高等学校、科学技术研究开发机构、企业聘用具有博士学位或者高级专业技术职称及其他急需的专业技术人才"⟩
theorem rule_48c96caf5639_29 (e : Evidence) (c : Claim) :
    review check_48c96caf5639_29 e c = .matchesText ↔ applies check_48c96caf5639_29 e c :=
  matches_iff check_48c96caf5639_29 e c
example : tests check_48c96caf5639_29 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文节选
第三十一条（节选）　鼓励、支持企业事业单位和社会组织建立健全科学技术人员激励机制。
鼓励与支持事项
-/
def check_48c96caf5639_31 : Rule := ⟨.both, "", none, "企业事业单位和社会组织建立健全科学技术人员激励机制"⟩
theorem rule_48c96caf5639_31 (e : Evidence) (c : Claim) :
    review check_48c96caf5639_31 e c = .matchesText ↔ applies check_48c96caf5639_31 e c :=
  matches_iff check_48c96caf5639_31 e c
example : tests check_48c96caf5639_31 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文节选
第三十四条（节选）　鼓励、支持本省科学技术研究开发机构、高等学校、企业在省内外设立科学技术研究开发机构、分支机构。
鼓励与支持事项
-/
def check_48c96caf5639_34 : Rule := ⟨.both, "", none, "本省科学技术研究开发机构、高等学校、企业在省内外设立科学技术研究开发机构、分支机构"⟩
theorem rule_48c96caf5639_34 (e : Evidence) (c : Claim) :
    review check_48c96caf5639_34 e c = .matchesText ↔ applies check_48c96caf5639_34 e c :=
  matches_iff check_48c96caf5639_34 e c
example : tests check_48c96caf5639_34 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文节选
第三十九条（节选）　支持科技型企业通过上市挂牌、发行债券、发行知识产权证券化产品等方式进行融资。
支持事项
-/
def check_48c96caf5639_39 : Rule := ⟨.support, "", none, "科技型企业通过上市挂牌、发行债券、发行知识产权证券化产品等方式进行融资"⟩
theorem rule_48c96caf5639_39 (e : Evidence) (c : Claim) :
    review check_48c96caf5639_39 e c = .matchesText ↔ applies check_48c96caf5639_39 e c :=
  matches_iff check_48c96caf5639_39 e c
example : tests check_48c96caf5639_39 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文节选
第十三条（节选）　鼓励在饮用水水源保护区使用非机动船和非燃油机动船。
鼓励事项
-/
def check_cc8208665eda_13 : Rule := ⟨.encourage, "", none, "在饮用水水源保护区使用非机动船和非燃油机动船"⟩
theorem rule_cc8208665eda_13 (e : Evidence) (c : Claim) :
    review check_cc8208665eda_13 e c = .matchesText ↔ applies check_cc8208665eda_13 e c :=
  matches_iff check_cc8208665eda_13 e c
example : tests check_cc8208665eda_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第三十条（节选）　鼓励文艺表演团体、文艺工作者、演出经纪机构、演出场所经营单位等开展红色主题文艺作品创作、展演等活动。
鼓励事项
-/
def check_de3c6091d0b1_30 : Rule := ⟨.encourage, "", none, "文艺表演团体、文艺工作者、演出经纪机构、演出场所经营单位等开展红色主题文艺作品创作、展演等活动"⟩
theorem rule_de3c6091d0b1_30 (e : Evidence) (c : Claim) :
    review check_de3c6091d0b1_30 e c = .matchesText ↔ applies check_de3c6091d0b1_30 e c :=
  matches_iff check_de3c6091d0b1_30 e c
example : tests check_de3c6091d0b1_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第三十二条（节选）　鼓励博物馆、档案馆、图书馆、美术馆以及其他组织和个人将其所有或者保管的红色资源向社会开放或者公布。
鼓励事项
-/
def check_de3c6091d0b1_32 : Rule := ⟨.encourage, "", none, "博物馆、档案馆、图书馆、美术馆以及其他组织和个人将其所有或者保管的红色资源向社会开放或者公布"⟩
theorem rule_de3c6091d0b1_32 (e : Evidence) (c : Claim) :
    review check_de3c6091d0b1_32 e c = .matchesText ↔ applies check_de3c6091d0b1_32 e c :=
  matches_iff check_de3c6091d0b1_32 e c
example : tests check_de3c6091d0b1_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文节选
第二十五条（节选）　鼓励和支持社会信息资源的拥有者参与合作开发。
鼓励与支持事项
-/
def check_5cb2b48239ab_25 : Rule := ⟨.both, "", none, "社会信息资源的拥有者参与合作开发"⟩
theorem rule_5cb2b48239ab_25 (e : Evidence) (c : Claim) :
    review check_5cb2b48239ab_25 e c = .matchesText ↔ applies check_5cb2b48239ab_25 e c :=
  matches_iff check_5cb2b48239ab_25 e c
example : tests check_5cb2b48239ab_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e3cf54ea6
原文节选
第二十九条（节选）　鼓励为有特殊困难、行动不便的老年人提供特别服务或者上门服务。
鼓励事项
-/
def check_cf0eaed83d48_29 : Rule := ⟨.encourage, "", none, "为有特殊困难、行动不便的老年人提供特别服务或者上门服务"⟩
theorem rule_cf0eaed83d48_29 (e : Evidence) (c : Claim) :
    review check_cf0eaed83d48_29 e c = .matchesText ↔ applies check_cf0eaed83d48_29 e c :=
  matches_iff check_cf0eaed83d48_29 e c
example : tests check_cf0eaed83d48_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e3cf54ea6
原文节选
第三十二条（节选）　鼓励非政府投资的相关场所对老年人实行免费。
鼓励事项
-/
def check_cf0eaed83d48_32 : Rule := ⟨.encourage, "", none, "非政府投资的相关场所对老年人实行免费"⟩
theorem rule_cf0eaed83d48_32 (e : Evidence) (c : Claim) :
    review check_cf0eaed83d48_32 e c = .matchesText ↔ applies check_cf0eaed83d48_32 e c :=
  matches_iff check_cf0eaed83d48_32 e c
example : tests check_cf0eaed83d48_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e3cf54ea6
原文节选
第三十三条（节选）　鼓励商业保险公司开展老年人长期护理保险、人身健康保险、意外伤害保险和住房反向抵押养老保险等相关业务。
鼓励事项
-/
def check_cf0eaed83d48_33 : Rule := ⟨.encourage, "", none, "商业保险公司开展老年人长期护理保险、人身健康保险、意外伤害保险和住房反向抵押养老保险等相关业务"⟩
theorem rule_cf0eaed83d48_33 (e : Evidence) (c : Claim) :
    review check_cf0eaed83d48_33 e c = .matchesText ↔ applies check_cf0eaed83d48_33 e c :=
  matches_iff check_cf0eaed83d48_33 e c
example : tests check_cf0eaed83d48_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862eb01a602898
原文节选
第八条（节选）　鼓励、支持志愿服务组织和志愿者依法为老年教育提供服务。
鼓励与支持事项
-/
def check_ea27cbe79a97_8 : Rule := ⟨.both, "", none, "志愿服务组织和志愿者依法为老年教育提供服务"⟩
theorem rule_ea27cbe79a97_8 (e : Evidence) (c : Claim) :
    review check_ea27cbe79a97_8 e c = .matchesText ↔ applies check_ea27cbe79a97_8 e c :=
  matches_iff check_ea27cbe79a97_8 e c
example : tests check_ea27cbe79a97_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862eb01a602898
原文节选
第十三条（节选）　鼓励居家社区养老服务组织开展形式多样的老年教育活动。
鼓励事项
-/
def check_ea27cbe79a97_13 : Rule := ⟨.encourage, "", none, "居家社区养老服务组织开展形式多样的老年教育活动"⟩
theorem rule_ea27cbe79a97_13 (e : Evidence) (c : Claim) :
    review check_ea27cbe79a97_13 e c = .matchesText ↔ applies check_ea27cbe79a97_13 e c :=
  matches_iff check_ea27cbe79a97_13 e c
example : tests check_ea27cbe79a97_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文节选
第三十四条（节选）　支持产教融合型企业、规模以上企业、龙头企业参与产教融合共同体建设。
支持事项
-/
def check_9955a6bf07c3_34 : Rule := ⟨.support, "", none, "产教融合型企业、规模以上企业、龙头企业参与产教融合共同体建设"⟩
theorem rule_9955a6bf07c3_34 (e : Evidence) (c : Claim) :
    review check_9955a6bf07c3_34 e c = .matchesText ↔ applies check_9955a6bf07c3_34 e c :=
  matches_iff check_9955a6bf07c3_34 e c
example : tests check_9955a6bf07c3_34 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文节选
第三十七条（节选）　鼓励社会力量与职业学校采取多种形式合作举办实体性的二级学院、产业学院、生产性实习实训基地、技能培训基地等。
鼓励事项
-/
def check_9955a6bf07c3_37 : Rule := ⟨.encourage, "", none, "社会力量与职业学校采取多种形式合作举办实体性的二级学院、产业学院、生产性实习实训基地、技能培训基地等"⟩
theorem rule_9955a6bf07c3_37 (e : Evidence) (c : Claim) :
    review check_9955a6bf07c3_37 e c = .matchesText ↔ applies check_9955a6bf07c3_37 e c :=
  matches_iff check_9955a6bf07c3_37 e c
example : tests check_9955a6bf07c3_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第八条（节选）　鼓励具备专业知识、技能的志愿者在政府的统一领导下有序参与自然灾害防治工作。
鼓励事项
-/
def check_46c6e8b741f1_8 : Rule := ⟨.encourage, "", none, "具备专业知识、技能的志愿者在政府的统一领导下有序参与自然灾害防治工作"⟩
theorem rule_46c6e8b741f1_8 (e : Evidence) (c : Claim) :
    review check_46c6e8b741f1_8 e c = .matchesText ↔ applies check_46c6e8b741f1_8 e c :=
  matches_iff check_46c6e8b741f1_8 e c
example : tests check_46c6e8b741f1_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第四十九条（节选）　鼓励和支持公民、法人和其他组织依法参与救灾捐赠、志愿服务等活动。
鼓励与支持事项
-/
def check_46c6e8b741f1_49 : Rule := ⟨.both, "", none, "公民、法人和其他组织依法参与救灾捐赠、志愿服务等活动"⟩
theorem rule_46c6e8b741f1_49 (e : Evidence) (c : Claim) :
    review check_46c6e8b741f1_49 e c = .matchesText ↔ applies check_46c6e8b741f1_49 e c :=
  matches_iff check_46c6e8b741f1_49 e c
example : tests check_46c6e8b741f1_49 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32909a719eb
原文节选
第二十五条（节选）　鼓励新建居民小区安装再生水回用设施。
鼓励事项
-/
def check_ee156d4894e9_25 : Rule := ⟨.encourage, "", none, "新建居民小区安装再生水回用设施"⟩
theorem rule_ee156d4894e9_25 (e : Evidence) (c : Claim) :
    review check_ee156d4894e9_25 e c = .matchesText ↔ applies check_ee156d4894e9_25 e c :=
  matches_iff check_ee156d4894e9_25 e c
example : tests check_ee156d4894e9_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第十一条（节选）　鼓励企业制定严于国家标准、行业标准、地方标准的企业节能标准。
鼓励事项
-/
def check_ff441e9bcb99_11 : Rule := ⟨.encourage, "", none, "企业制定严于国家标准、行业标准、地方标准的企业节能标准"⟩
theorem rule_ff441e9bcb99_11 (e : Evidence) (c : Claim) :
    review check_ff441e9bcb99_11 e c = .matchesText ↔ applies check_ff441e9bcb99_11 e c :=
  matches_iff check_ff441e9bcb99_11 e c
example : tests check_ff441e9bcb99_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第二十条（节选）　鼓励工业园区按照能源梯级利用的原则采用热电联产方式集中供热。
鼓励事项
-/
def check_ff441e9bcb99_20 : Rule := ⟨.encourage, "", none, "工业园区按照能源梯级利用的原则采用热电联产方式集中供热"⟩
theorem rule_ff441e9bcb99_20 (e : Evidence) (c : Claim) :
    review check_ff441e9bcb99_20 e c = .matchesText ↔ applies check_ff441e9bcb99_20 e c :=
  matches_iff check_ff441e9bcb99_20 e c
example : tests check_ff441e9bcb99_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第三十九条（节选）　鼓励重点用能单位加快实施能量系统优化、余热余压利用、电机系统节能、燃煤锅炉（窑炉）改造、节约替代石油等重点节能工程。
鼓励事项
-/
def check_ff441e9bcb99_39 : Rule := ⟨.encourage, "", none, "重点用能单位加快实施能量系统优化、余热余压利用、电机系统节能、燃煤锅炉（窑炉）改造、节约替代石油等重点节能工程"⟩
theorem rule_ff441e9bcb99_39 (e : Evidence) (c : Claim) :
    review check_ff441e9bcb99_39 e c = .matchesText ↔ applies check_ff441e9bcb99_39 e c :=
  matches_iff check_ff441e9bcb99_39 e c
example : tests check_ff441e9bcb99_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文节选
第八条（节选）　鼓励和支持社会资本投入、参与茶产业发展。
鼓励与支持事项
-/
def check_4d625032bfb3_8 : Rule := ⟨.both, "", none, "社会资本投入、参与茶产业发展"⟩
theorem rule_4d625032bfb3_8 (e : Evidence) (c : Claim) :
    review check_4d625032bfb3_8 e c = .matchesText ↔ applies check_4d625032bfb3_8 e c :=
  matches_iff check_4d625032bfb3_8 e c
example : tests check_4d625032bfb3_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文节选
第二十条（节选）　鼓励、支持茶树生态种植保护区内的个体种植户、家庭农场、农民专业合作经济组织、种植企业等按照国际市场的质量标准栽培茶树。
鼓励与支持事项
-/
def check_4d625032bfb3_20 : Rule := ⟨.both, "", none, "茶树生态种植保护区内的个体种植户、家庭农场、农民专业合作经济组织、种植企业等按照国际市场的质量标准栽培茶树"⟩
theorem rule_4d625032bfb3_20 (e : Evidence) (c : Claim) :
    review check_4d625032bfb3_20 e c = .matchesText ↔ applies check_4d625032bfb3_20 e c :=
  matches_iff check_4d625032bfb3_20 e c
example : tests check_4d625032bfb3_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文节选
第三十三条（节选）　支持各类生产经营主体在传统媒体、新媒体、自媒体推广销售品牌茶叶。
支持事项
-/
def check_4d625032bfb3_33 : Rule := ⟨.support, "", none, "各类生产经营主体在传统媒体、新媒体、自媒体推广销售品牌茶叶"⟩
theorem rule_4d625032bfb3_33 (e : Evidence) (c : Claim) :
    review check_4d625032bfb3_33 e c = .matchesText ↔ applies check_4d625032bfb3_33 e c :=
  matches_iff check_4d625032bfb3_33 e c
example : tests check_4d625032bfb3_33 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文节选
第三十六条（节选）　支持茶行业社会组织、茶叶企业到境内外建立贵州茶品牌推广中心。
支持事项
-/
def check_4d625032bfb3_36 : Rule := ⟨.support, "", none, "茶行业社会组织、茶叶企业到境内外建立贵州茶品牌推广中心"⟩
theorem rule_4d625032bfb3_36 (e : Evidence) (c : Claim) :
    review check_4d625032bfb3_36 e c = .matchesText ↔ applies check_4d625032bfb3_36 e c :=
  matches_iff check_4d625032bfb3_36 e c
example : tests check_4d625032bfb3_36 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文节选
第五十二条（节选）　鼓励引导金融机构开发、创新适合茶产业发展的金融产品和服务。
鼓励事项
-/
def check_4d625032bfb3_52 : Rule := ⟨.encourage, "", none, "引导金融机构开发、创新适合茶产业发展的金融产品和服务"⟩
theorem rule_4d625032bfb3_52 (e : Evidence) (c : Claim) :
    review check_4d625032bfb3_52 e c = .matchesText ↔ applies check_4d625032bfb3_52 e c :=
  matches_iff check_4d625032bfb3_52 e c
example : tests check_4d625032bfb3_52 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第七条（节选）　鼓励单位和个人向见义勇为基金会（协会）、见义勇为人员进行捐赠或者捐助。
鼓励事项
-/
def check_fd11b7e61055_7 : Rule := ⟨.encourage, "", none, "单位和个人向见义勇为基金会（协会）、见义勇为人员进行捐赠或者捐助"⟩
theorem rule_fd11b7e61055_7 (e : Evidence) (c : Claim) :
    review check_fd11b7e61055_7 e c = .matchesText ↔ applies check_fd11b7e61055_7 e c :=
  matches_iff check_fd11b7e61055_7 e c
example : tests check_fd11b7e61055_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第七十四条（节选）　鼓励公民、法人、社会组织和新闻媒体等社会各方面对赤水河流域的保护进行监督。
鼓励事项
-/
def check_346715be7abf_74 : Rule := ⟨.encourage, "", none, "公民、法人、社会组织和新闻媒体等社会各方面对赤水河流域的保护进行监督"⟩
theorem rule_346715be7abf_74 (e : Evidence) (c : Claim) :
    review check_346715be7abf_74 e c = .matchesText ↔ applies check_346715be7abf_74 e c :=
  matches_iff check_346715be7abf_74 e c
example : tests check_346715be7abf_74 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省赤水河流域酱香型白酒生产环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae3f52c1506
原文节选
第二十三条（节选）　鼓励赤水河流域酱香型白酒生产企业、高等院校、科研机构、相关污染治理企业开展酱香型白酒生产环境保护适用技术的研究和推广应用。
鼓励事项
-/
def check_8d2333d41077_23 : Rule := ⟨.encourage, "", none, "赤水河流域酱香型白酒生产企业、高等院校、科研机构、相关污染治理企业开展酱香型白酒生产环境保护适用技术的研究和推广应用"⟩
theorem rule_8d2333d41077_23 (e : Evidence) (c : Claim) :
    review check_8d2333d41077_23 e c = .matchesText ↔ applies check_8d2333d41077_23 e c :=
  matches_iff check_8d2333d41077_23 e c
example : tests check_8d2333d41077_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文节选
第二十五条（节选）　鼓励客运站经营者实行联网售票。
鼓励事项
-/
def check_af7c70afe5e8_25 : Rule := ⟨.encourage, "", none, "客运站经营者实行联网售票"⟩
theorem rule_af7c70afe5e8_25 (e : Evidence) (c : Claim) :
    review check_af7c70afe5e8_25 e c = .matchesText ↔ applies check_af7c70afe5e8_25 e c :=
  matches_iff check_af7c70afe5e8_25 e c
example : tests check_af7c70afe5e8_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文节选
第六条（节选）　鼓励将保护野生动物的内容纳入村规民约、居民公约。
鼓励事项
-/
def check_e5c89c2fbe26_6 : Rule := ⟨.encourage, "", none, "将保护野生动物的内容纳入村规民约、居民公约"⟩
theorem rule_e5c89c2fbe26_6 (e : Evidence) (c : Claim) :
    review check_e5c89c2fbe26_6 e c = .matchesText ↔ applies check_e5c89c2fbe26_6 e c :=
  matches_iff check_e5c89c2fbe26_6 e c
example : tests check_e5c89c2fbe26_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文节选
第二十二条（节选）　鼓励有条件的组织和个人投保野生动物致害商业保险。
鼓励事项
-/
def check_e5c89c2fbe26_22 : Rule := ⟨.encourage, "", some "有条件的", "组织和个人投保野生动物致害商业保险"⟩
theorem rule_e5c89c2fbe26_22 (e : Evidence) (c : Claim) :
    review check_e5c89c2fbe26_22 e c = .matchesText ↔ applies check_e5c89c2fbe26_22 e c :=
  matches_iff check_e5c89c2fbe26_22 e c
example : tests check_e5c89c2fbe26_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第三十八条（节选）　鼓励和支持教育机构以开设相关课程等形式开展传播、弘扬优秀非物质文化遗产活动。
鼓励与支持事项
-/
def check_7fb59c48724e_38 : Rule := ⟨.both, "", none, "教育机构以开设相关课程等形式开展传播、弘扬优秀非物质文化遗产活动"⟩
theorem rule_7fb59c48724e_38 (e : Evidence) (c : Claim) :
    review check_7fb59c48724e_38 e c = .matchesText ↔ applies check_7fb59c48724e_38 e c :=
  matches_iff check_7fb59c48724e_38 e c
example : tests check_7fb59c48724e_38 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第三十七条（节选）　鼓励风景名胜区建立讲解员制度。
鼓励事项
-/
def check_5398ec2875e1_37 : Rule := ⟨.encourage, "", none, "风景名胜区建立讲解员制度"⟩
theorem rule_5398ec2875e1_37 (e : Evidence) (c : Claim) :
    review check_5398ec2875e1_37 e c = .matchesText ↔ applies check_5398ec2875e1_37 e c :=
  matches_iff check_5398ec2875e1_37 e c
example : tests check_5398ec2875e1_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第四十九条（节选）　鼓励食品生产加工小作坊、小餐饮和食品摊贩从业人员制作、销售直接入口食品时佩戴口罩。
鼓励事项
-/
def check_fe71c29d6ed8_49 : Rule := ⟨.encourage, "", none, "食品生产加工小作坊、小餐饮和食品摊贩从业人员制作、销售直接入口食品时佩戴口罩"⟩
theorem rule_fe71c29d6ed8_49 (e : Evidence) (c : Claim) :
    review check_fe71c29d6ed8_49 e c = .matchesText ↔ applies check_fe71c29d6ed8_49 e c :=
  matches_iff check_fe71c29d6ed8_49 e c
example : tests check_fe71c29d6ed8_49 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第五十八条（节选）　鼓励乡镇人民政府、街道办事处设立固定的农村集体聚餐举办场所。
鼓励事项
-/
def check_fe71c29d6ed8_58 : Rule := ⟨.encourage, "", none, "乡镇人民政府、街道办事处设立固定的农村集体聚餐举办场所"⟩
theorem rule_fe71c29d6ed8_58 (e : Evidence) (c : Claim) :
    review check_fe71c29d6ed8_58 e c = .matchesText ↔ applies check_fe71c29d6ed8_58 e c :=
  matches_iff check_fe71c29d6ed8_58 e c
example : tests check_fe71c29d6ed8_58 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第六十五条（节选）　鼓励入网餐饮服务提供者在经营者信息页面的显著位置以视频形式实时公开食品加工制作现场。
鼓励事项
-/
def check_fe71c29d6ed8_65 : Rule := ⟨.encourage, "", none, "入网餐饮服务提供者在经营者信息页面的显著位置以视频形式实时公开食品加工制作现场"⟩
theorem rule_fe71c29d6ed8_65 (e : Evidence) (c : Claim) :
    review check_fe71c29d6ed8_65 e c = .matchesText ↔ applies check_fe71c29d6ed8_65 e c :=
  matches_iff check_fe71c29d6ed8_65 e c
example : tests check_fe71c29d6ed8_65 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc0d8b1ad8
原文节选
第九条（节选）　支持单位和个人以多种方式转化高新技术成果。
支持事项
-/
def check_bb0aaecca007_9 : Rule := ⟨.support, "", none, "单位和个人以多种方式转化高新技术成果"⟩
theorem rule_bb0aaecca007_9 (e : Evidence) (c : Claim) :
    review check_bb0aaecca007_9 e c = .matchesText ↔ applies check_bb0aaecca007_9 e c :=
  matches_iff check_bb0aaecca007_9 e c
example : tests check_bb0aaecca007_9 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
