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

/- 《广西壮族自治区收据管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db
原文节选
第十六条（节选）　财政部没有规定的，必须使用本办法规定的收据。
分句条件义务
-/
def check_a4b86dedb239_16 : Branch := ⟨.d, "财政部没有规定的", "", "使用本办法规定的收据", ""⟩
theorem rule_a4b86dedb239_16 (e) :
    evaluate check_a4b86dedb239_16 e = .opposed ↔ Violated check_a4b86dedb239_16 e :=
  conflict_iff _ _
example : tests check_a4b86dedb239_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第六条（节选）　国家工作人员不得违反国家规定参与河道采砂经营活动，不得纵容、包庇河道采砂违法行为。
两项禁止
-/
def check_ef0837f3a3ad_6 : Branch := ⟨.bb, "", "国家工作人员", "违反国家规定参与河道采砂经营活动", "纵容、包庇河道采砂违法行为"⟩
theorem rule_ef0837f3a3ad_6 (e) :
    evaluate check_ef0837f3a3ad_6 e = .opposed ↔ Violated check_ef0837f3a3ad_6 e :=
  conflict_iff _ _
example : tests check_ef0837f3a3ad_6 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第五十三条（节选）　消费者与经营者采取和解的方式解决消费者权益争议的，不得违反法律、法规的规定，不得损害社会公共利益和他人合法权益。
条件下的两项禁止
-/
def check_806d2f66e240_53 : Branch := ⟨.bb, "消费者与经营者采取和解的方式解决消费者权益争议的", "", "违反法律、法规的规定", "损害社会公共利益和他人合法权益"⟩
theorem rule_806d2f66e240_53 (e) :
    evaluate check_806d2f66e240_53 e = .opposed ↔ Violated check_806d2f66e240_53 e :=
  conflict_iff _ _
example : tests check_806d2f66e240_53 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第四十三条（节选）　燃气设施抢险、抢修时，有关单位和个人应当配合，不得阻挠或者干扰抢险、抢修。
条件下的义务与禁止
-/
def check_b298f7706940_43 : Branch := ⟨.db, "燃气设施抢险、抢修时", "有关单位和个人", "配合", "阻挠或者干扰抢险、抢修"⟩
theorem rule_b298f7706940_43 (e) :
    evaluate check_b298f7706940_43 e = .opposed ↔ Violated check_b298f7706940_43 e :=
  conflict_iff _ _
example : tests check_b298f7706940_43 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第二十条（节选）　未经验收或者验收不合格的，不得接入公用电信网。
分句条件禁止
-/
def check_26eca55bd551_20 : Branch := ⟨.b, "未经验收或者验收不合格的", "", "接入公用电信网", ""⟩
theorem rule_26eca55bd551_20 (e) :
    evaluate check_26eca55bd551_20 e = .opposed ↔ Violated check_26eca55bd551_20 e :=
  conflict_iff _ _
example : tests check_26eca55bd551_20 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第三十七条（节选）　需要通过管制地段的，有关部门应当予以特准通行。
分句条件义务
-/
def check_26eca55bd551_37 : Branch := ⟨.d, "需要通过管制地段的", "有关部门", "予以特准通行", ""⟩
theorem rule_26eca55bd551_37 (e) :
    evaluate check_26eca55bd551_37 e = .opposed ↔ Violated check_26eca55bd551_37 e :=
  conflict_iff _ _
example : tests check_26eca55bd551_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第三十条（节选）　按照国家有关规定经再次诊断或者鉴定不能确定为严重精神障碍患者的，应当通过严重精神障碍信息系统进行修正。
分句条件义务
-/
def check_84890e31113d_30 : Branch := ⟨.d, "按照国家有关规定经再次诊断或者鉴定不能确定为严重精神障碍患者的", "", "通过严重精神障碍信息系统进行修正", ""⟩
theorem rule_84890e31113d_30 (e) :
    evaluate check_84890e31113d_30 e = .opposed ↔ Violated check_84890e31113d_30 e :=
  conflict_iff _ _
example : tests check_84890e31113d_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第四十三条（节选）　精神障碍患者的监护人怠于履行监护职责的，应当承担法律责任；
分句条件义务
-/
def check_84890e31113d_43 : Branch := ⟨.d, "精神障碍患者的监护人怠于履行监护职责的", "", "承担法律责任", ""⟩
theorem rule_84890e31113d_43 (e) :
    evaluate check_84890e31113d_43 e = .opposed ↔ Violated check_84890e31113d_43 e :=
  conflict_iff _ _
example : tests check_84890e31113d_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第三十三条（节选）　夜间使用软连接牵引时，应当在牵引装置上设置反光标识。
分句条件义务
-/
def check_2ae4e0e4396f_33 : Branch := ⟨.d, "夜间使用软连接牵引时", "", "在牵引装置上设置反光标识", ""⟩
theorem rule_2ae4e0e4396f_33 (e) :
    evaluate check_2ae4e0e4396f_33 e = .opposed ↔ Violated check_2ae4e0e4396f_33 e :=
  conflict_iff _ _
example : tests check_2ae4e0e4396f_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第二十七条（节选）　未成年人被决定送至专门学校的，其父母或者其他监护人应当支持配合，不得妨碍阻挠。
条件下的义务与禁止
-/
def check_7fb4ee274020_27 : Branch := ⟨.db, "未成年人被决定送至专门学校的", "其父母或者其他监护人", "支持配合", "妨碍阻挠"⟩
theorem rule_7fb4ee274020_27 (e) :
    evaluate check_7fb4ee274020_27 e = .opposed ↔ Violated check_7fb4ee274020_27 e :=
  conflict_iff _ _
example : tests check_7fb4ee274020_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
