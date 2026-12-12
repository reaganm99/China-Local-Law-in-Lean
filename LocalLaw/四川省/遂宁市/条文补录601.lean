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

/- 《遂宁市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042781a6a0e6c
原文节选
第九条（节选）　市、县（市、区）人民政府医疗保障部门应当将符合条件的医养结合机构内设的医疗机构纳入基本医保协议管理范围，不得以机构等级、建筑面积等非实质性条件限制准入。
义务与禁止
-/
def check_5c7da169b3a0_9 : Branch := ⟨.db, "", "市、县（市、区）人民政府医疗保障部门", "将符合条件的医养结合机构内设的医疗机构纳入基本医保协议管理范围", "以机构等级、建筑面积等非实质性条件限制准入"⟩
theorem rule_5c7da169b3a0_9 (e) :
    evaluate check_5c7da169b3a0_9 e = .opposed ↔ Violated check_5c7da169b3a0_9 e :=
  conflict_iff _ _
example : tests check_5c7da169b3a0_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《遂宁市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042781a6a0e6c
原文节选
第十二条（节选）　养老机构预收费的，应当按照有关规定将预先收取的养老服务费及时存入其基本存款账户，押金和会员费及时存入商业银行第三方存管的专用存款账户。
分句条件义务
-/
def check_5c7da169b3a0_12 : Branch := ⟨.d, "养老机构预收费的", "", "按照有关规定将预先收取的养老服务费及时存入其基本存款账户，押金和会员费及时存入商业银行第三方存管的专用存款账户", ""⟩
theorem rule_5c7da169b3a0_12 (e) :
    evaluate check_5c7da169b3a0_12 e = .opposed ↔ Violated check_5c7da169b3a0_12 e :=
  conflict_iff _ _
example : tests check_5c7da169b3a0_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《遂宁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d73be0e9a
原文节选
第二十三条（节选）　投放人拒不改正的，管理责任人应当向街道办事处、乡镇人民政府或者城管执法部门报告；
分句条件义务
-/
def check_b6a3b6533ec8_23 : Branch := ⟨.d, "投放人拒不改正的", "管理责任人", "向街道办事处、乡镇人民政府或者城管执法部门报告", ""⟩
theorem rule_b6a3b6533ec8_23 (e) :
    evaluate check_b6a3b6533ec8_23 e = .opposed ↔ Violated check_b6a3b6533ec8_23 e :=
  conflict_iff _ _
example : tests check_b6a3b6533ec8_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第二十三条（节选）　因建设需要临时占用的，应当依法办理审批手续；
分句条件义务
-/
def check_7a4e2b8569ae_23 : Branch := ⟨.d, "因建设需要临时占用的", "", "依法办理审批手续", ""⟩
theorem rule_7a4e2b8569ae_23 (e) :
    evaluate check_7a4e2b8569ae_23 e = .opposed ↔ Violated check_7a4e2b8569ae_23 e :=
  conflict_iff _ _
example : tests check_7a4e2b8569ae_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第五十条（节选）　任何单位和个人不得擅自加装车厢、棚架和遮雨棚等，不得擅自拆除或者改动限速器、脚踏装置等部件。
两项禁止
-/
def check_7a4e2b8569ae_50 : Branch := ⟨.bb, "", "任何单位和个人", "擅自加装车厢、棚架和遮雨棚等", "擅自拆除或者改动限速器、脚踏装置等部件"⟩
theorem rule_7a4e2b8569ae_50 (e) :
    evaluate check_7a4e2b8569ae_50 e = .opposed ↔ Violated check_7a4e2b8569ae_50 e :=
  conflict_iff _ _
example : tests check_7a4e2b8569ae_50 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《遂宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
原文节选
第二十九条（节选）　劝阻、制止无效的，应当及时报告有关行政执法部门。
分句条件义务
-/
def check_5414b83900be_29 : Branch := ⟨.d, "劝阻、制止无效的", "", "及时报告有关行政执法部门", ""⟩
theorem rule_5414b83900be_29 (e) :
    evaluate check_5414b83900be_29 e = .opposed ↔ Violated check_5414b83900be_29 e :=
  conflict_iff _ _
example : tests check_5414b83900be_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《遂宁市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427dad5160f5
原文节选
第十六条（节选）　设计单位应当按照海绵城市建设相关标准和技术规范开展建设项目的海绵城市设计，不得降低海绵城市建设管控的指标要求和海绵城市设施的建设标准。
义务与禁止
-/
def check_e854c666f069_16 : Branch := ⟨.db, "", "设计单位", "按照海绵城市建设相关标准和技术规范开展建设项目的海绵城市设计", "降低海绵城市建设管控的指标要求和海绵城市设施的建设标准"⟩
theorem rule_e854c666f069_16 (e) :
    evaluate check_e854c666f069_16 e = .opposed ↔ Violated check_e854c666f069_16 e :=
  conflict_iff _ _
example : tests check_e854c666f069_16 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《遂宁市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427dad5160f5
原文节选
第二十条（节选）　建设项目验收时，建设单位应当在竣工验收报告中载明海绵城市建设工程措施的落实情况，并提交竣工验收备案机关备案。
条件下的两项义务
-/
def check_e854c666f069_20 : Branch := ⟨.dd, "建设项目验收时", "建设单位", "在竣工验收报告中载明海绵城市建设工程措施的落实情况", "提交竣工验收备案机关备案"⟩
theorem rule_e854c666f069_20 (e) :
    evaluate check_e854c666f069_20 e = .opposed ↔ Violated check_e854c666f069_20 e :=
  conflict_iff _ _
example : tests check_e854c666f069_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文节选
第九条（节选）　在物业管理活动中，应当依法保护业主、物业使用人的个人信息，不得泄露或者用于与物业管理无关的活动。
条件下的义务与禁止
-/
def check_8fcc0df56b5b_9 : Branch := ⟨.db, "在物业管理活动中", "", "依法保护业主、物业使用人的个人信息", "泄露或者用于与物业管理无关的活动"⟩
theorem rule_8fcc0df56b5b_9 (e) :
    evaluate check_8fcc0df56b5b_9 e = .opposed ↔ Violated check_8fcc0df56b5b_9 e :=
  conflict_iff _ _
example : tests check_8fcc0df56b5b_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文节选
第三十五条（节选）　制止无效的，应当及时向有关主管部门或者街道办事处（乡镇人民政府）报告并协助处理。
分句条件义务
-/
def check_8fcc0df56b5b_35 : Branch := ⟨.d, "制止无效的", "", "及时向有关主管部门或者街道办事处（乡镇人民政府）报告并协助处理", ""⟩
theorem rule_8fcc0df56b5b_35 (e) :
    evaluate check_8fcc0df56b5b_35 e = .opposed ↔ Violated check_8fcc0df56b5b_35 e :=
  conflict_iff _ _
example : tests check_8fcc0df56b5b_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
