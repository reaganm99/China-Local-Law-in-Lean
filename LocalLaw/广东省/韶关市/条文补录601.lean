import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《韶关市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a206938ac34a01
原文节选
第二十一条（节选）　改变建筑使用功能的，应当符合有关标准和规范。
分句条件义务
-/
def check_da5f5b2408cd_21 : Branch := ⟨.d, "改变建筑使用功能的", "", "符合有关标准和规范", ""⟩
theorem rule_da5f5b2408cd_21 (e) :
    evaluate check_da5f5b2408cd_21 e = .opposed ↔ Violated check_da5f5b2408cd_21 e :=
  conflict_iff _ _
example : tests check_da5f5b2408cd_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《韶关市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
原文节选
第十八条（节选）　申请的宅基地涉及占用农用地的，应当依法办理农用地转用审批手续，涉及占用林地的依法办理林地使用审批手续。
分句条件义务
-/
def check_3b9c2e28eaf3_18 : Branch := ⟨.d, "申请的宅基地涉及占用农用地的", "", "依法办理农用地转用审批手续，涉及占用林地的依法办理林地使用审批手续", ""⟩
theorem rule_3b9c2e28eaf3_18 (e) :
    evaluate check_3b9c2e28eaf3_18 e = .opposed ↔ Violated check_3b9c2e28eaf3_18 e :=
  conflict_iff _ _
example : tests check_3b9c2e28eaf3_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《韶关市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
原文节选
第二十六条（节选）　农村村民异地建设住房或者购买本村村民住房的，应当与集体经济组织签订拆除旧房和退还原有宅基地协议书，并明确拆除旧房和退还原宅基地的时间。
条件下的两项义务
-/
def check_3b9c2e28eaf3_26 : Branch := ⟨.dd, "农村村民异地建设住房或者购买本村村民住房的", "", "与集体经济组织签订拆除旧房和退还原有宅基地协议书", "明确拆除旧房和退还原宅基地的时间"⟩
theorem rule_3b9c2e28eaf3_26 (e) :
    evaluate check_3b9c2e28eaf3_26 e = .opposed ↔ Violated check_3b9c2e28eaf3_26 e :=
  conflict_iff _ _
example : tests check_3b9c2e28eaf3_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《韶关市农村饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957414a13605
原文节选
第十三条（节选）　任何单位和个人不得拆除、覆盖、擅自移动、涂改和损坏界碑、界桩、警示标志和隔离防护等农村饮用水水源保护设施，不得破坏灌木、荆棘等围蔽取水口隔离带植物。
两项禁止
-/
def check_8221f45b0d5c_13 : Branch := ⟨.bb, "", "任何单位和个人", "拆除、覆盖、擅自移动、涂改和损坏界碑、界桩、警示标志和隔离防护等农村饮用水水源保护设施", "破坏灌木、荆棘等围蔽取水口隔离带植物"⟩
theorem rule_8221f45b0d5c_13 (e) :
    evaluate check_8221f45b0d5c_13 e = .opposed ↔ Violated check_8221f45b0d5c_13 e :=
  conflict_iff _ _
example : tests check_8221f45b0d5c_13 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第十五条（节选）　拟设定行政许可、行政处罚、行政强制以及其他涉及社会公众切身利益等内容的，应当通过听证会、论证会等形式听取意见，并向制定机关作出书面说明。
条件下的两项义务
-/
def check_a8ca1805338b_15 : Branch := ⟨.dd, "拟设定行政许可、行政处罚、行政强制以及其他涉及社会公众切身利益等内容的", "", "通过听证会、论证会等形式听取意见", "向制定机关作出书面说明"⟩
theorem rule_a8ca1805338b_15 (e) :
    evaluate check_a8ca1805338b_15 e = .opposed ↔ Violated check_a8ca1805338b_15 e :=
  conflict_iff _ _
example : tests check_a8ca1805338b_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
原文节选
第十三条（节选）　在城镇集中建设区域内进行管线铺设、道路开挖、管道清污等作业的，施工单位应当按照市政工程围蔽标准作业，及时清运建筑垃圾。
分句条件义务
-/
def check_48c968b262ab_13 : Branch := ⟨.d, "在城镇集中建设区域内进行管线铺设、道路开挖、管道清污等作业的", "施工单位", "按照市政工程围蔽标准作业，及时清运建筑垃圾", ""⟩
theorem rule_48c968b262ab_13 (e) :
    evaluate check_48c968b262ab_13 e = .opposed ↔ Violated check_48c968b262ab_13 e :=
  conflict_iff _ _
example : tests check_48c968b262ab_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
原文节选
第二十一条（节选）　建筑垃圾消纳场达到原设计容量或者因其他原因需关闭时，应当经市、县（市、区）人民政府环境卫生行政主管部门会同生态环境行政主管部门论证同意后核准，并采取防止污染环境的措施。
条件下的两项义务
-/
def check_48c968b262ab_21 : Branch := ⟨.dd, "建筑垃圾消纳场达到原设计容量或者因其他原因需关闭时", "", "经市、县（市、区）人民政府环境卫生行政主管部门会同生态环境行政主管部门论证同意后核准", "采取防止污染环境的措施"⟩
theorem rule_48c968b262ab_21 (e) :
    evaluate check_48c968b262ab_21 e = .opposed ↔ Violated check_48c968b262ab_21 e :=
  conflict_iff _ _
example : tests check_48c968b262ab_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
原文节选
第三十条（节选）　运输车辆带泥上路、沿途泄露、撒漏、随意倾倒建筑垃圾造成环境污染的，市、县（市）人民政府环境卫生主管部门应当责令其立即清理；
分句条件义务
-/
def check_48c968b262ab_30 : Branch := ⟨.d, "运输车辆带泥上路、沿途泄露、撒漏、随意倾倒建筑垃圾造成环境污染的", "市、县（市）人民政府环境卫生主管部门", "责令其立即清理", ""⟩
theorem rule_48c968b262ab_30 (e) :
    evaluate check_48c968b262ab_30 e = .opposed ↔ Violated check_48c968b262ab_30 e :=
  conflict_iff _ _
example : tests check_48c968b262ab_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《韶关市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b
原文节选
第八条（节选）　确需变更的，应当按照原编制审批程序报送审批、备案。
分句条件义务
-/
def check_696130ab9e2d_8 : Branch := ⟨.d, "确需变更的", "", "按照原编制审批程序报送审批、备案", ""⟩
theorem rule_696130ab9e2d_8 (e) :
    evaluate check_696130ab9e2d_8 e = .opposed ↔ Violated check_696130ab9e2d_8 e :=
  conflict_iff _ _
example : tests check_696130ab9e2d_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
