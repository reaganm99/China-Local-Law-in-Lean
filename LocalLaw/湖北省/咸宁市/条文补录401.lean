import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第三十七条（节选）　对有关专门委员会的重要审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_e2c60e2ae236_37 : Clause := .duty "对有关专门委员会的重要审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_e2c60e2ae236_37 (f : Key → Fact) :
    evaluate check_e2c60e2ae236_37 f = .opposed ↔ Opposed check_e2c60e2ae236_37 f :=
  opposed_iff _ _
example : probes check_e2c60e2ae236_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第六十条（节选）　法规明确要求有关国家机关对专门事项作出配套规定的，有关国家机关应当自法规施行之日起一年内作出规定。
条件义务
-/
def check_e2c60e2ae236_60 : Clause := .duty "法规明确要求有关国家机关对专门事项作出配套规定的" "有关国家机关" "自法规施行之日起一年内作出规定"
theorem rule_e2c60e2ae236_60 (f : Key → Fact) :
    evaluate check_e2c60e2ae236_60 f = .opposed ↔ Opposed check_e2c60e2ae236_60 f :=
  opposed_iff _ _
example : probes check_e2c60e2ae236_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第六十二条（节选）　制定和修改后的法规实施满一定期限的，法规实施机关应当向常务委员会报告法规实施情况。
条件义务
-/
def check_e2c60e2ae236_62 : Clause := .duty "制定和修改后的法规实施满一定期限的" "法规实施机关" "向常务委员会报告法规实施情况"
theorem rule_e2c60e2ae236_62 (f : Key → Fact) :
    evaluate check_e2c60e2ae236_62 f = .opposed ↔ Opposed check_e2c60e2ae236_62 f :=
  opposed_iff _ _
example : probes check_e2c60e2ae236_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文节选
第十七条（节选）　市环境卫生主管部门应当根据本地实际制定和发布农村生活垃圾分类指导目录，并适时予以调整。
并列义务
-/
def check_1e8ce9ade0f5_17 : Clause := .both "市环境卫生主管部门" "根据本地实际制定和发布农村生活垃圾分类指导目录" "适时予以调整"
theorem rule_1e8ce9ade0f5_17 (f : Key → Fact) :
    evaluate check_1e8ce9ade0f5_17 f = .opposed ↔ Opposed check_1e8ce9ade0f5_17 f :=
  opposed_iff _ _
example : probes check_1e8ce9ade0f5_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文节选
第十条（节选）　古桂花树养护责任人发生变更的，应当报经古桂花树主管部门确认后办理变更手续。
条件义务
-/
def check_1d395759dc42_10 : Clause := .duty "古桂花树养护责任人发生变更的" "" "报经古桂花树主管部门确认后办理变更手续"
theorem rule_1d395759dc42_10 (f : Key → Fact) :
    evaluate check_1d395759dc42_10 f = .opposed ↔ Opposed check_1d395759dc42_10 f :=
  opposed_iff _ _
example : probes check_1d395759dc42_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文节选
第二十三条（节选）　建设项目对古桂花树生长造成损害的，建设单位应当承担相应的复壮、抢救等费用。
条件义务
-/
def check_1d395759dc42_23 : Clause := .duty "建设项目对古桂花树生长造成损害的" "建设单位" "承担相应的复壮、抢救等费用"
theorem rule_1d395759dc42_23 (f : Key → Fact) :
    evaluate check_1d395759dc42_23 f = .opposed ↔ Opposed check_1d395759dc42_23 f :=
  opposed_iff _ _
example : probes check_1d395759dc42_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文节选
第二十五条（节选）　因保护古桂花树对有关单位或者个人造成财产损失的，市、县（市、区）人民政府应当按照有关规定给予补偿。
条件义务
-/
def check_1d395759dc42_25 : Clause := .duty "因保护古桂花树对有关单位或者个人造成财产损失的" "市、县（市、区）人民政府" "按照有关规定给予补偿"
theorem rule_1d395759dc42_25 (f : Key → Fact) :
    evaluate check_1d395759dc42_25 f = .opposed ↔ Opposed check_1d395759dc42_25 f :=
  opposed_iff _ _
example : probes check_1d395759dc42_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文节选
第三十三条（节选）　因利用需要改变古民居用途的，应当报县（市、区）人民政府文物行政主管部门审查备案。
条件义务
-/
def check_d2cb3a6c9dc7_33 : Clause := .duty "因利用需要改变古民居用途的" "" "报县（市、区）人民政府文物行政主管部门审查备案"
theorem rule_d2cb3a6c9dc7_33 (f : Key → Fact) :
    evaluate check_d2cb3a6c9dc7_33 f = .opposed ↔ Opposed check_d2cb3a6c9dc7_33 f :=
  opposed_iff _ _
example : probes check_d2cb3a6c9dc7_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸宁市地热资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
原文节选
第十七条（节选）　确需变更的，应当经原审批机关批准。
条件义务
-/
def check_78057e6cea68_17 : Clause := .duty "确需变更的" "" "经原审批机关批准"
theorem rule_78057e6cea68_17 (f : Key → Fact) :
    evaluate check_78057e6cea68_17 f = .opposed ↔ Opposed check_78057e6cea68_17 f :=
  opposed_iff _ _
example : probes check_78057e6cea68_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸宁市城区山体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed
原文节选
第十一条（节选）　其他专项规划、控制性详细规划涉及山体的，应当与山体保护规划相衔接。
条件义务
-/
def check_a8a6ce332521_11 : Clause := .duty "其他专项规划、控制性详细规划涉及山体的" "" "与山体保护规划相衔接"
theorem rule_a8a6ce332521_11 (f : Key → Fact) :
    evaluate check_a8a6ce332521_11 f = .opposed ↔ Opposed check_a8a6ce332521_11 f :=
  opposed_iff _ _
example : probes check_a8a6ce332521_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸宁市城区山体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed
原文节选
第二十五条（节选）　因实施山体保护致使单位和个人合法权益受到损害的，应当依法给予补偿。
条件义务
-/
def check_a8a6ce332521_25 : Clause := .duty "因实施山体保护致使单位和个人合法权益受到损害的" "" "依法给予补偿"
theorem rule_a8a6ce332521_25 (f : Key → Fact) :
    evaluate check_a8a6ce332521_25 f = .opposed ↔ Opposed check_a8a6ce332521_25 f :=
  opposed_iff _ _
example : probes check_a8a6ce332521_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文节选
第六条（节选）　城市管理相关单位应当在规定期限内处理，并及时反馈处理情况。
并列义务
-/
def check_750efd66a66d_6 : Clause := .both "城市管理相关单位" "在规定期限内处理" "及时反馈处理情况"
theorem rule_750efd66a66d_6 (f : Key → Fact) :
    evaluate check_750efd66a66d_6 f = .opposed ↔ Opposed check_750efd66a66d_6 f :=
  opposed_iff _ _
example : probes check_750efd66a66d_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文节选
第二十七条（节选）　因工程建设或者其他原因需要迁移、拆除城市照明设施、接用路灯电源、占用路灯线杆的，应当经城市照明主管部门同意。
条件义务
-/
def check_750efd66a66d_27 : Clause := .duty "因工程建设或者其他原因需要迁移、拆除城市照明设施、接用路灯电源、占用路灯线杆的" "" "经城市照明主管部门同意"
theorem rule_750efd66a66d_27 (f : Key → Fact) :
    evaluate check_750efd66a66d_27 f = .opposed ↔ Opposed check_750efd66a66d_27 f :=
  opposed_iff _ _
example : probes check_750efd66a66d_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文节选
第四十七条（节选）　市、县（市、区）城市管理工作领导小组及其办事机构应当定期对城市管理相关单位和下级人民政府的城市管理工作进行检查考核，并公布考核结果。
并列义务
-/
def check_750efd66a66d_47 : Clause := .both "市、县（市、区）城市管理工作领导小组及其办事机构" "定期对城市管理相关单位和下级人民政府的城市管理工作进行检查考核" "公布考核结果"
theorem rule_750efd66a66d_47 (f : Key → Fact) :
    evaluate check_750efd66a66d_47 f = .opposed ↔ Opposed check_750efd66a66d_47 f :=
  opposed_iff _ _
example : probes check_750efd66a66d_47 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第三十八条（节选）　国家机关、社会团体、企业事业单位和其他组织应当将文明行为规范纳入本单位职业规范要求、岗位培训和考核内容，并在工作场所采取必要措施引导和促进文明行为。
并列义务
-/
def check_fadb820f5d6d_38 : Clause := .both "国家机关、社会团体、企业事业单位和其他组织" "将文明行为规范纳入本单位职业规范要求、岗位培训和考核内容" "在工作场所采取必要措施引导和促进文明行为"
theorem rule_fadb820f5d6d_38 (f : Key → Fact) :
    evaluate check_fadb820f5d6d_38 f = .opposed ↔ Opposed check_fadb820f5d6d_38 f :=
  opposed_iff _ _
example : probes check_fadb820f5d6d_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《咸宁市淦河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167
原文节选
第九条（节选）　市人民政府生态环境主管部门应当商有关主管部门确定淦河流域实行排污许可重点管理的企业事业单位和其他生产经营者名录，并向社会公布。
并列义务
-/
def check_a89886fb643f_9 : Clause := .both "市人民政府生态环境主管部门" "商有关主管部门确定淦河流域实行排污许可重点管理的企业事业单位和其他生产经营者名录" "向社会公布"
theorem rule_a89886fb643f_9 (f : Key → Fact) :
    evaluate check_a89886fb643f_9 f = .opposed ↔ Opposed check_a89886fb643f_9 f :=
  opposed_iff _ _
example : probes check_a89886fb643f_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《咸宁市淦河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167
原文节选
第十四条（节选）　农村生活污水未纳入城乡污水收集处理管网的，应当因地制宜建设集中式、分散式污水处理设施或者采取污水资源化利用措施进行处理。
条件义务
-/
def check_a89886fb643f_14 : Clause := .duty "农村生活污水未纳入城乡污水收集处理管网的" "" "因地制宜建设集中式、分散式污水处理设施或者采取污水资源化利用措施进行处理"
theorem rule_a89886fb643f_14 (f : Key → Fact) :
    evaluate check_a89886fb643f_14 f = .opposed ↔ Opposed check_a89886fb643f_14 f :=
  opposed_iff _ _
example : probes check_a89886fb643f_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸宁市淦河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167
原文节选
第二十五条（节选）　项目已经建成或者正在建设的，应当依法予以改造、转产、搬迁或者关闭。
条件义务
-/
def check_a89886fb643f_25 : Clause := .duty "项目已经建成或者正在建设的" "" "依法予以改造、转产、搬迁或者关闭"
theorem rule_a89886fb643f_25 (f : Key → Fact) :
    evaluate check_a89886fb643f_25 f = .opposed ↔ Opposed check_a89886fb643f_25 f :=
  opposed_iff _ _
example : probes check_a89886fb643f_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸宁市西凉湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae41deb62444
原文节选
第十八条（节选）　建设项目未依法进行环境影响评价的，不得开工建设。
条件禁止
-/
def check_d9d13e4a2565_18 : Clause := .ban "建设项目未依法进行环境影响评价的" "" "开工建设"
theorem rule_d9d13e4a2565_18 (f : Key → Fact) :
    evaluate check_d9d13e4a2565_18 f = .opposed ↔ Opposed check_d9d13e4a2565_18 f :=
  opposed_iff _ _
example : probes check_d9d13e4a2565_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第三十九条（节选）　因项目建设造成生态环境破坏和地质灾害的，建设单位应当依法承担修复和赔偿责任。
条件义务
-/
def check_4f9ed77475b2_39 : Clause := .duty "因项目建设造成生态环境破坏和地质灾害的" "建设单位" "依法承担修复和赔偿责任"
theorem rule_4f9ed77475b2_39 (f : Key → Fact) :
    evaluate check_4f9ed77475b2_39 f = .opposed ↔ Opposed check_4f9ed77475b2_39 f :=
  opposed_iff _ _
example : probes check_4f9ed77475b2_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
