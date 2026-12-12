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

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第十五条（节选）　市人民政府有关行政主管部门组织编制专项规划涉及风景区的，应当符合风景区总体规划、详细规划，并征求风景区管委会的意见。
条件下的两项义务
-/
def check_423e666bec29_15 : Branch := ⟨.dd, "市人民政府有关行政主管部门组织编制专项规划涉及风景区的", "", "符合风景区总体规划、详细规划", "征求风景区管委会的意见"⟩
theorem rule_423e666bec29_15 (e) :
    evaluate check_423e666bec29_15 e = .opposed ↔ Violated check_423e666bec29_15 e :=
  conflict_iff _ _
example : tests check_423e666bec29_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第二十条（节选）　对当事人合法权益造成损失的，应当依法予以补偿。
分句条件义务
-/
def check_423e666bec29_20 : Branch := ⟨.d, "对当事人合法权益造成损失的", "", "依法予以补偿", ""⟩
theorem rule_423e666bec29_20 (e) :
    evaluate check_423e666bec29_20 e = .opposed ↔ Violated check_423e666bec29_20 e :=
  conflict_iff _ _
example : tests check_423e666bec29_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第二十八条（节选）　无法纳入的，不得新建、改建、扩建。
分句条件禁止
-/
def check_423e666bec29_28 : Branch := ⟨.b, "无法纳入的", "", "新建、改建、扩建", ""⟩
theorem rule_423e666bec29_28 (e) :
    evaluate check_423e666bec29_28 e = .opposed ↔ Violated check_423e666bec29_28 e :=
  conflict_iff _ _
example : tests check_423e666bec29_28 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第三十七条（节选）　未经公积金管理中心同意，不得披露、销毁、更改受托管理的信息、数据。
分句条件禁止
-/
def check_e181b4e11718_37 : Branch := ⟨.b, "未经公积金管理中心同意", "", "披露、销毁、更改受托管理的信息、数据", ""⟩
theorem rule_e181b4e11718_37 (e) :
    evaluate check_e181b4e11718_37 e = .opposed ↔ Violated check_e181b4e11718_37 e :=
  conflict_iff _ _
example : tests check_e181b4e11718_37 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第四十一条（节选）　房地产开发企业在房屋销售中拒绝住房公积金贷款的，市房地产开发主管部门应当责令限期改正；
分句条件义务
-/
def check_e181b4e11718_41 : Branch := ⟨.d, "房地产开发企业在房屋销售中拒绝住房公积金贷款的", "市房地产开发主管部门", "责令限期改正", ""⟩
theorem rule_e181b4e11718_41 (e) :
    evaluate check_e181b4e11718_41 e = .opposed ↔ Violated check_e181b4e11718_41 e :=
  conflict_iff _ _
example : tests check_e181b4e11718_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市专利管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e71ac6902cd
原文节选
第十九条（节选）　在本市举办专利信息发布会的，应当报经市管理专利工作的部门审查，并依法办理有关手续。
条件下的两项义务
-/
def check_fdfd0380d46d_19 : Branch := ⟨.dd, "在本市举办专利信息发布会的", "", "报经市管理专利工作的部门审查", "依法办理有关手续"⟩
theorem rule_fdfd0380d46d_19 (e) :
    evaluate check_fdfd0380d46d_19 e = .opposed ↔ Violated check_fdfd0380d46d_19 e :=
  conflict_iff _ _
example : tests check_fdfd0380d46d_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第二十条（节选）　发现重大安全隐患的，应当停止使用并及时报告其主管部门。
分句条件义务
-/
def check_7833e3d77cd0_20 : Branch := ⟨.d, "发现重大安全隐患的", "", "停止使用并及时报告其主管部门", ""⟩
theorem rule_7833e3d77cd0_20 (e) :
    evaluate check_7833e3d77cd0_20 e = .opposed ↔ Violated check_7833e3d77cd0_20 e :=
  conflict_iff _ _
example : tests check_7833e3d77cd0_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第三十八条（节选）　属于重大突发事件的，学校主管部门和有关部门应当立即向同级人民政府和上一级部门报告。
分句条件义务
-/
def check_7833e3d77cd0_38 : Branch := ⟨.d, "属于重大突发事件的", "学校主管部门和有关部门", "立即向同级人民政府和上一级部门报告", ""⟩
theorem rule_7833e3d77cd0_38 (e) :
    evaluate check_7833e3d77cd0_38 e = .opposed ↔ Violated check_7833e3d77cd0_38 e :=
  conflict_iff _ _
example : tests check_7833e3d77cd0_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文节选
第二十四条（节选）　承办单位办理议案时，应当向提出议案的代表通报议案办理情况，听取意见。
分句条件义务
-/
def check_17f5b6d06518_24 : Branch := ⟨.d, "承办单位办理议案时", "", "向提出议案的代表通报议案办理情况，听取意见", ""⟩
theorem rule_17f5b6d06518_24 (e) :
    evaluate check_17f5b6d06518_24 e = .opposed ↔ Violated check_17f5b6d06518_24 e :=
  conflict_iff _ _
example : tests check_17f5b6d06518_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第二十七条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告，并向提案人说明。
条件下的两项义务
-/
def check_e5f148387d01_27 : Branch := ⟨.dd, "不列入常务委员会会议议程的", "", "向常务委员会会议报告", "向提案人说明"⟩
theorem rule_e5f148387d01_27 (e) :
    evaluate check_e5f148387d01_27 e = .opposed ↔ Violated check_e5f148387d01_27 e :=
  conflict_iff _ _
example : tests check_e5f148387d01_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第二十八条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告，并向提案人说明。
条件下的两项义务
-/
def check_e5f148387d01_28 : Branch := ⟨.dd, "不列入常务委员会会议议程的", "", "向常务委员会会议报告", "向提案人说明"⟩
theorem rule_e5f148387d01_28 (e) :
    evaluate check_e5f148387d01_28 e = .opposed ↔ Violated check_e5f148387d01_28 e :=
  conflict_iff _ _
example : tests check_e5f148387d01_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
原文节选
第二十三条（节选）　对不符合受理条件的，应当及时告知当事人解决纠纷的其他合法途径。
分句条件义务
-/
def check_48547aa4c076_23 : Branch := ⟨.d, "对不符合受理条件的", "", "及时告知当事人解决纠纷的其他合法途径", ""⟩
theorem rule_48547aa4c076_23 (e) :
    evaluate check_48547aa4c076_23 e = .opposed ↔ Violated check_48547aa4c076_23 e :=
  conflict_iff _ _
example : tests check_48547aa4c076_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
原文节选
第二十五条（节选）　二名以上人民调解员调解的，人民调解委员会应当确定其中一人为调解主持人；
分句条件义务
-/
def check_48547aa4c076_25 : Branch := ⟨.d, "二名以上人民调解员调解的", "人民调解委员会", "确定其中一人为调解主持人", ""⟩
theorem rule_48547aa4c076_25 (e) :
    evaluate check_48547aa4c076_25 e = .opposed ↔ Violated check_48547aa4c076_25 e :=
  conflict_iff _ _
example : tests check_48547aa4c076_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
原文节选
第三十一条（节选）　当事人不能达成调解协议或者不愿意继续调解的，人民调解委员会应当向当事人下达终止调解通知书，并告知当事人其他合法解决途径。
条件下的两项义务
-/
def check_48547aa4c076_31 : Branch := ⟨.dd, "当事人不能达成调解协议或者不愿意继续调解的", "人民调解委员会", "向当事人下达终止调解通知书", "告知当事人其他合法解决途径"⟩
theorem rule_48547aa4c076_31 (e) :
    evaluate check_48547aa4c076_31 e = .opposed ↔ Violated check_48547aa4c076_31 e :=
  conflict_iff _ _
example : tests check_48547aa4c076_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市人民防空条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fffed6e6a36
原文节选
第十条（节选）　人民防空工程竣工后，建设单位应当组织联合竣工验收，并向人民防空主管部门办理竣工验收备案手续。
条件下的两项义务
-/
def check_5ddc593e2fa8_10 : Branch := ⟨.dd, "人民防空工程竣工后", "建设单位", "组织联合竣工验收", "向人民防空主管部门办理竣工验收备案手续"⟩
theorem rule_5ddc593e2fa8_10 (e) :
    evaluate check_5ddc593e2fa8_10 e = .opposed ↔ Violated check_5ddc593e2fa8_10 e :=
  conflict_iff _ _
example : tests check_5ddc593e2fa8_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市人民防空条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fffed6e6a36
原文节选
第十七条（节选）　标识破损、丢失的，设置单位和个人应当及时更换、补设。
分句条件义务
-/
def check_5ddc593e2fa8_17 : Branch := ⟨.d, "标识破损、丢失的", "设置单位和个人", "及时更换、补设", ""⟩
theorem rule_5ddc593e2fa8_17 (e) :
    evaluate check_5ddc593e2fa8_17 e = .opposed ↔ Violated check_5ddc593e2fa8_17 e :=
  conflict_iff _ _
example : tests check_5ddc593e2fa8_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市人民防空条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fffed6e6a36
原文节选
第二十一条（节选）　平时开发利用人民防空工程的，应当到所在地人民防空主管部门登记；
分句条件义务
-/
def check_5ddc593e2fa8_21 : Branch := ⟨.d, "平时开发利用人民防空工程的", "", "到所在地人民防空主管部门登记", ""⟩
theorem rule_5ddc593e2fa8_21 (e) :
    evaluate check_5ddc593e2fa8_21 e = .opposed ↔ Violated check_5ddc593e2fa8_21 e :=
  conflict_iff _ _
example : tests check_5ddc593e2fa8_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
原文节选
第二十二条（节选）　行政机关违法采取失信惩戒措施造成企业和企业经营者合法权益受到侵害的，应当采取措施消除影响，并依法承担法律责任。
条件下的两项义务
-/
def check_eea03cf3f952_22 : Branch := ⟨.dd, "行政机关违法采取失信惩戒措施造成企业和企业经营者合法权益受到侵害的", "", "采取措施消除影响", "依法承担法律责任"⟩
theorem rule_eea03cf3f952_22 (e) :
    evaluate check_eea03cf3f952_22 e = .opposed ↔ Violated check_eea03cf3f952_22 e :=
  conflict_iff _ _
example : tests check_eea03cf3f952_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文节选
第三十二条（节选）　住房租赁企业、房地产经纪机构等在互联网信息服务平台上发布房源信息、推荐房源的，应当向互联网信息服务平台提交机构信息、从业人员信息、通过住房租赁管理服务平台或者房地产经纪服务平台取得的房源核验信息；
分句条件义务
-/
def check_6d3113ccfabc_32 : Branch := ⟨.d, "住房租赁企业、房地产经纪机构等在互联网信息服务平台上发布房源信息、推荐房源的", "", "向互联网信息服务平台提交机构信息、从业人员信息、通过住房租赁管理服务平台或者房地产经纪服务平台取得的房源核验信息", ""⟩
theorem rule_6d3113ccfabc_32 (e) :
    evaluate check_6d3113ccfabc_32 e = .opposed ↔ Violated check_6d3113ccfabc_32 e :=
  conflict_iff _ _
example : tests check_6d3113ccfabc_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第三十四条（节选）　发生突发事件时，供水单位应当立即采取措施，并向水行政主管部门报告。
条件下的两项义务
-/
def check_91bbf04d9f30_34 : Branch := ⟨.dd, "发生突发事件时", "供水单位", "立即采取措施", "向水行政主管部门报告"⟩
theorem rule_91bbf04d9f30_34 (e) :
    evaluate check_91bbf04d9f30_34 e = .opposed ↔ Violated check_91bbf04d9f30_34 e :=
  conflict_iff _ _
example : tests check_91bbf04d9f30_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文节选
第十八条（节选）　任何单位和个人不得擅自改变住宅区体育场地设施的建设项目和功能，不得缩小其建设规模和降低其用地指标。
两项禁止
-/
def check_bb68b8c52b37_18 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变住宅区体育场地设施的建设项目和功能", "缩小其建设规模和降低其用地指标"⟩
theorem rule_bb68b8c52b37_18 (e) :
    evaluate check_bb68b8c52b37_18 e = .opposed ↔ Violated check_bb68b8c52b37_18 e :=
  conflict_iff _ _
example : tests check_bb68b8c52b37_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文节选
第二十一条（节选）　需要收取费用的，应当对未成年人、学生、六十岁以上的公民、残疾人和现役军人实行免费或者优惠。
分句条件义务
-/
def check_bb68b8c52b37_21 : Branch := ⟨.d, "需要收取费用的", "", "对未成年人、学生、六十岁以上的公民、残疾人和现役军人实行免费或者优惠", ""⟩
theorem rule_bb68b8c52b37_21 (e) :
    evaluate check_bb68b8c52b37_21 e = .opposed ↔ Violated check_bb68b8c52b37_21 e :=
  conflict_iff _ _
example : tests check_bb68b8c52b37_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文节选
第三十二条（节选）　经营游泳、潜水、攀岩、滑雪等高危险性体育健身项目的，应当按照国家有关规定取得所在区体育主管部门的许可，并依法办理工商登记手续。
条件下的两项义务
-/
def check_bb68b8c52b37_32 : Branch := ⟨.dd, "经营游泳、潜水、攀岩、滑雪等高危险性体育健身项目的", "", "按照国家有关规定取得所在区体育主管部门的许可", "依法办理工商登记手续"⟩
theorem rule_bb68b8c52b37_32 (e) :
    evaluate check_bb68b8c52b37_32 e = .opposed ↔ Violated check_bb68b8c52b37_32 e :=
  conflict_iff _ _
example : tests check_bb68b8c52b37_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第十一条（节选）　确实无法安排在首期的，应当在住宅总规模完成百分之五十之前同步建设完成。
分句条件义务
-/
def check_44df46b30abd_11 : Branch := ⟨.d, "确实无法安排在首期的", "", "在住宅总规模完成百分之五十之前同步建设完成", ""⟩
theorem rule_44df46b30abd_11 (e) :
    evaluate check_44df46b30abd_11 e = .opposed ↔ Violated check_44df46b30abd_11 e :=
  conflict_iff _ _
example : tests check_44df46b30abd_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第三十六条（节选）　养老机构应当合理设置服务区域和床位数量，不得超出实际服务能力开展养老服务。
义务与禁止
-/
def check_44df46b30abd_36 : Branch := ⟨.db, "", "养老机构", "合理设置服务区域和床位数量", "超出实际服务能力开展养老服务"⟩
theorem rule_44df46b30abd_36 (e) :
    evaluate check_44df46b30abd_36 e = .opposed ↔ Violated check_44df46b30abd_36 e :=
  conflict_iff _ _
example : tests check_44df46b30abd_36 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《武汉市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223759d0823d2
原文节选
第二十五条（节选）　依法属于其他部门处理的，应当及时移送。
分句条件义务
-/
def check_365204189779_25 : Branch := ⟨.d, "依法属于其他部门处理的", "", "及时移送", ""⟩
theorem rule_365204189779_25 (e) :
    evaluate check_365204189779_25 e = .opposed ↔ Violated check_365204189779_25 e :=
  conflict_iff _ _
example : tests check_365204189779_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市农业机械化促进办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286afdcc2981
原文节选
第十六条（节选）　没有国家标准、行业标准或者地方标准的，应当符合合同约定的质量标准。
分句条件义务
-/
def check_e964c7842c5b_16 : Branch := ⟨.d, "没有国家标准、行业标准或者地方标准的", "", "符合合同约定的质量标准", ""⟩
theorem rule_e964c7842c5b_16 (e) :
    evaluate check_e964c7842c5b_16 e = .opposed ↔ Violated check_e964c7842c5b_16 e :=
  conflict_iff _ _
example : tests check_e964c7842c5b_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第十六条（节选）　确因不可抗力或者情况发生变化需要调整或者撤销的，应当分别由市规划主管部门和市房屋主管部门会同相关部门提请专家委员会评审；
分句条件义务
-/
def check_a8199ea501d2_16 : Branch := ⟨.d, "确因不可抗力或者情况发生变化需要调整或者撤销的", "", "分别由市规划主管部门和市房屋主管部门会同相关部门提请专家委员会评审", ""⟩
theorem rule_a8199ea501d2_16 (e) :
    evaluate check_a8199ea501d2_16 e = .opposed ↔ Violated check_a8199ea501d2_16 e :=
  conflict_iff _ _
example : tests check_a8199ea501d2_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第三十八条（节选）　确需变更的，应当经市房屋主管部门会同规划、文物主管部门批准。
分句条件义务
-/
def check_a8199ea501d2_38 : Branch := ⟨.d, "确需变更的", "", "经市房屋主管部门会同规划、文物主管部门批准", ""⟩
theorem rule_a8199ea501d2_38 (e) :
    evaluate check_a8199ea501d2_38 e = .opposed ↔ Violated check_a8199ea501d2_38 e :=
  conflict_iff _ _
example : tests check_a8199ea501d2_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第三十九条（节选）　在优秀历史建筑上设置牌匾、景观灯光等外部设施的，应当符合保护图则要求，并与该建筑外部造型及周围环境相协调。
条件下的两项义务
-/
def check_a8199ea501d2_39 : Branch := ⟨.dd, "在优秀历史建筑上设置牌匾、景观灯光等外部设施的", "", "符合保护图则要求", "与该建筑外部造型及周围环境相协调"⟩
theorem rule_a8199ea501d2_39 (e) :
    evaluate check_a8199ea501d2_39 e = .opposed ↔ Violated check_a8199ea501d2_39 e :=
  conflict_iff _ _
example : tests check_a8199ea501d2_39 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第四十七条（节选）　利用优秀历史建筑从事经营活动的，应当符合保护图则规定的用途；
分句条件义务
-/
def check_a8199ea501d2_47 : Branch := ⟨.d, "利用优秀历史建筑从事经营活动的", "", "符合保护图则规定的用途", ""⟩
theorem rule_a8199ea501d2_47 (e) :
    evaluate check_a8199ea501d2_47 e = .opposed ↔ Violated check_a8199ea501d2_47 e :=
  conflict_iff _ _
example : tests check_a8199ea501d2_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866eb0b25af
原文节选
第十八条（节选）　未经古树名木行政主管部门核实注销的，养护责任人不得擅自处理。
分句条件禁止
-/
def check_c600f3dcce7b_18 : Branch := ⟨.b, "未经古树名木行政主管部门核实注销的", "养护责任人", "擅自处理", ""⟩
theorem rule_c600f3dcce7b_18 (e) :
    evaluate check_c600f3dcce7b_18 e = .opposed ↔ Violated check_c600f3dcce7b_18 e :=
  conflict_iff _ _
example : tests check_c600f3dcce7b_18 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文节选
第九条（节选）　单位和个人应当配合地质灾害防治和地质环境保护工作，不得妨碍或者阻挠地质灾害防治和地质环境保护工作。
义务与禁止
-/
def check_e1a445aef35f_9 : Branch := ⟨.db, "", "单位和个人", "配合地质灾害防治和地质环境保护工作", "妨碍或者阻挠地质灾害防治和地质环境保护工作"⟩
theorem rule_e1a445aef35f_9 (e) :
    evaluate check_e1a445aef35f_9 e = .opposed ↔ Violated check_e1a445aef35f_9 e :=
  conflict_iff _ _
example : tests check_e1a445aef35f_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文节选
第十八条（节选）　任何单位和个人不得侵占、损毁、损坏或者擅自移动地质灾害监测设施，不得妨碍地质灾害监测设施的正常使用。
两项禁止
-/
def check_e1a445aef35f_18 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、损毁、损坏或者擅自移动地质灾害监测设施", "妨碍地质灾害监测设施的正常使用"⟩
theorem rule_e1a445aef35f_18 (e) :
    evaluate check_e1a445aef35f_18 e = .opposed ↔ Violated check_e1a445aef35f_18 e :=
  conflict_iff _ _
example : tests check_e1a445aef35f_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文节选
第二十条（节选）　确实无法避让的，应当采取防治措施。
分句条件义务
-/
def check_e1a445aef35f_20 : Branch := ⟨.d, "确实无法避让的", "", "采取防治措施", ""⟩
theorem rule_e1a445aef35f_20 (e) :
    evaluate check_e1a445aef35f_20 e = .opposed ↔ Violated check_e1a445aef35f_20 e :=
  conflict_iff _ _
example : tests check_e1a445aef35f_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文节选
第二十九条（节选）　地质灾害发生后，市、区人民政府应当根据灾情级别及时启动突发地质灾害应急预案；
分句条件义务
-/
def check_e1a445aef35f_29 : Branch := ⟨.d, "地质灾害发生后", "市、区人民政府", "根据灾情级别及时启动突发地质灾害应急预案", ""⟩
theorem rule_e1a445aef35f_29 (e) :
    evaluate check_e1a445aef35f_29 e = .opposed ↔ Violated check_e1a445aef35f_29 e :=
  conflict_iff _ _
example : tests check_e1a445aef35f_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文节选
第三十八条（节选）　确需修改的，市自然资源主管部门应当对原规划的实施情况进行总结，并向市人民政府报告；
条件下的两项义务
-/
def check_e1a445aef35f_38 : Branch := ⟨.dd, "确需修改的", "市自然资源主管部门", "对原规划的实施情况进行总结", "向市人民政府报告"⟩
theorem rule_e1a445aef35f_38 (e) :
    evaluate check_e1a445aef35f_38 e = .opposed ↔ Violated check_e1a445aef35f_38 e :=
  conflict_iff _ _
example : tests check_e1a445aef35f_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第四十二条（节选）　不具备条件的，应当同步配套建设交通及基础设施。
分句条件义务
-/
def check_052e8e0f0cf3_42 : Branch := ⟨.d, "不具备条件的", "", "同步配套建设交通及基础设施", ""⟩
theorem rule_052e8e0f0cf3_42 (e) :
    evaluate check_052e8e0f0cf3_42 e = .opposed ↔ Violated check_052e8e0f0cf3_42 e :=
  conflict_iff _ _
example : tests check_052e8e0f0cf3_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文节选
第八条（节选）　确需变更的，应当报经原审批部门批准。
分句条件义务
-/
def check_2312fd1bb6b7_8 : Branch := ⟨.d, "确需变更的", "", "报经原审批部门批准", ""⟩
theorem rule_2312fd1bb6b7_8 (e) :
    evaluate check_2312fd1bb6b7_8 e = .opposed ↔ Violated check_2312fd1bb6b7_8 e :=
  conflict_iff _ _
example : tests check_2312fd1bb6b7_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文节选
第十条（节选）　确需变更的，应当报经原审批部门批准。
分句条件义务
-/
def check_2312fd1bb6b7_10 : Branch := ⟨.d, "确需变更的", "", "报经原审批部门批准", ""⟩
theorem rule_2312fd1bb6b7_10 (e) :
    evaluate check_2312fd1bb6b7_10 e = .opposed ↔ Violated check_2312fd1bb6b7_10 e :=
  conflict_iff _ _
example : tests check_2312fd1bb6b7_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文节选
第十二条（节选）　任何单位和个人不得擅自改变公园用地性质，不得占用公园用地。
两项禁止
-/
def check_2312fd1bb6b7_12 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变公园用地性质", "占用公园用地"⟩
theorem rule_2312fd1bb6b7_12 (e) :
    evaluate check_2312fd1bb6b7_12 e = .opposed ↔ Violated check_2312fd1bb6b7_12 e :=
  conflict_iff _ _
example : tests check_2312fd1bb6b7_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文节选
第二十七条（节选）　需要封闭城市桥梁、隧道以及相关水域的，公安机关交通管理部门或者地方海事管理机构应当及时发布有关通告。
分句条件义务
-/
def check_3bfa5491c2b0_27 : Branch := ⟨.d, "需要封闭城市桥梁、隧道以及相关水域的", "公安机关交通管理部门或者地方海事管理机构", "及时发布有关通告", ""⟩
theorem rule_3bfa5491c2b0_27 (e) :
    evaluate check_3bfa5491c2b0_27 e = .opposed ↔ Violated check_3bfa5491c2b0_27 e :=
  conflict_iff _ _
example : tests check_3bfa5491c2b0_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第十四条（节选）　确需变更的，应当依照法定程序进行。
分句条件义务
-/
def check_3af3303b7a9b_14 : Branch := ⟨.d, "确需变更的", "", "依照法定程序进行", ""⟩
theorem rule_3af3303b7a9b_14 (e) :
    evaluate check_3af3303b7a9b_14 e = .opposed ↔ Violated check_3af3303b7a9b_14 e :=
  conflict_iff _ _
example : tests check_3af3303b7a9b_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第五十五条（节选）　受聘人员有过错的，应当追究其责任。
分句条件义务
-/
def check_3af3303b7a9b_55 : Branch := ⟨.d, "受聘人员有过错的", "", "追究其责任", ""⟩
theorem rule_3af3303b7a9b_55 (e) :
    evaluate check_3af3303b7a9b_55 e = .opposed ↔ Violated check_3af3303b7a9b_55 e :=
  conflict_iff _ _
example : tests check_3af3303b7a9b_55 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第二十三条（节选）　绿化工程完工后，建设单位应当组织绿化工程的设计、施工、监理等有关单位进行竣工验收，并将相关资料报送绿化主管部门；
条件下的两项义务
-/
def check_141d63126827_23 : Branch := ⟨.dd, "绿化工程完工后", "建设单位", "组织绿化工程的设计、施工、监理等有关单位进行竣工验收", "将相关资料报送绿化主管部门"⟩
theorem rule_141d63126827_23 (e) :
    evaluate check_141d63126827_23 e = .opposed ↔ Violated check_141d63126827_23 e :=
  conflict_iff _ _
example : tests check_141d63126827_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第二十四条（节选）　建设单位应当如实公示住宅项目配套绿地比例、绿地面积，不得将用地范围外的其他绿地或者临时性绿地作为其配套绿地对外进行虚假宣传。
义务与禁止
-/
def check_141d63126827_24 : Branch := ⟨.db, "", "建设单位", "如实公示住宅项目配套绿地比例、绿地面积", "将用地范围外的其他绿地或者临时性绿地作为其配套绿地对外进行虚假宣传"⟩
theorem rule_141d63126827_24 (e) :
    evaluate check_141d63126827_24 e = .opposed ↔ Violated check_141d63126827_24 e :=
  conflict_iff _ _
example : tests check_141d63126827_24 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第三十条（节选）　建设养护期满后，建设单位应当与养护管理责任人签订养护管理责任移交协议书，并在协议书中载明绿化养护面积、植物品种、数量等。
条件下的两项义务
-/
def check_141d63126827_30 : Branch := ⟨.dd, "建设养护期满后", "建设单位", "与养护管理责任人签订养护管理责任移交协议书", "在协议书中载明绿化养护面积、植物品种、数量等"⟩
theorem rule_141d63126827_30 (e) :
    evaluate check_141d63126827_30 e = .opposed ↔ Violated check_141d63126827_30 e :=
  conflict_iff _ _
example : tests check_141d63126827_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第三十三条（节选）　树木生长影响采光、通风、居住安全和管线、交通信号等公共设施安全和正常使用的，养护管理责任人应当及时组织修剪；
分句条件义务
-/
def check_141d63126827_33 : Branch := ⟨.d, "树木生长影响采光、通风、居住安全和管线、交通信号等公共设施安全和正常使用的", "养护管理责任人", "及时组织修剪", ""⟩
theorem rule_141d63126827_33 (e) :
    evaluate check_141d63126827_33 e = .opposed ↔ Violated check_141d63126827_33 e :=
  conflict_iff _ _
example : tests check_141d63126827_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第四十三条（节选）　经批准临时占用城市绿地以及移栽、砍伐树木的，施工单位应当在现场设立告示牌，注明批准机关、批准项目、批准期限、施工单位、施工负责人以及监督电话等。
分句条件义务
-/
def check_141d63126827_43 : Branch := ⟨.d, "经批准临时占用城市绿地以及移栽、砍伐树木的", "施工单位", "在现场设立告示牌，注明批准机关、批准项目、批准期限、施工单位、施工负责人以及监督电话等", ""⟩
theorem rule_141d63126827_43 (e) :
    evaluate check_141d63126827_43 e = .opposed ↔ Violated check_141d63126827_43 e :=
  conflict_iff _ _
example : tests check_141d63126827_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第四十七条（节选）　市政、通讯、电力、交通等公共设施建设影响城市绿化的，建设单位应当在设计、施工前，会同绿化主管部门或者养护管理责任人确定保护绿化的措施。
分句条件义务
-/
def check_141d63126827_47 : Branch := ⟨.d, "市政、通讯、电力、交通等公共设施建设影响城市绿化的", "建设单位", "在设计、施工前，会同绿化主管部门或者养护管理责任人确定保护绿化的措施", ""⟩
theorem rule_141d63126827_47 (e) :
    evaluate check_141d63126827_47 e = .opposed ↔ Violated check_141d63126827_47 e :=
  conflict_iff _ _
example : tests check_141d63126827_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5
原文节选
第三十条（节选）　发现供水设施设备漏水或者接到漏水报告后，应当在两小时内到达现场，及时修复。
分句条件义务
-/
def check_6282b8a740fe_30 : Branch := ⟨.d, "发现供水设施设备漏水或者接到漏水报告后", "", "在两小时内到达现场，及时修复", ""⟩
theorem rule_6282b8a740fe_30 (e) :
    evaluate check_6282b8a740fe_30 e = .opposed ↔ Violated check_6282b8a740fe_30 e :=
  conflict_iff _ _
example : tests check_6282b8a740fe_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第三十一条（节选）　纠纷化解组织收到当事人纠纷化解申请后，应当按照职责及时予以处理；
分句条件义务
-/
def check_a15f76180be2_31 : Branch := ⟨.d, "纠纷化解组织收到当事人纠纷化解申请后", "", "按照职责及时予以处理", ""⟩
theorem rule_a15f76180be2_31 (e) :
    evaluate check_a15f76180be2_31 e = .opposed ↔ Violated check_a15f76180be2_31 e :=
  conflict_iff _ _
example : tests check_a15f76180be2_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文节选
第十二条（节选）　不予批准的，应当书面说明理由。
分句条件义务
-/
def check_95f689ff31a6_12 : Branch := ⟨.d, "不予批准的", "", "书面说明理由", ""⟩
theorem rule_95f689ff31a6_12 (e) :
    evaluate check_95f689ff31a6_12 e = .opposed ↔ Violated check_95f689ff31a6_12 e :=
  conflict_iff _ _
example : tests check_95f689ff31a6_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文节选
第十三条（节选）　宗教活动场所在登记前，应当依法建立管理组织，实行民主管理。
分句条件义务
-/
def check_95f689ff31a6_13 : Branch := ⟨.d, "宗教活动场所在登记前", "", "依法建立管理组织，实行民主管理", ""⟩
theorem rule_95f689ff31a6_13 (e) :
    evaluate check_95f689ff31a6_13 e = .opposed ↔ Violated check_95f689ff31a6_13 e :=
  conflict_iff _ _
example : tests check_95f689ff31a6_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f23594f84
原文节选
第二十二条（节选）　任何单位和个人不得歧视中小企业，不得附加不平等的交易条件。
两项禁止
-/
def check_c73a0e131120_22 : Branch := ⟨.bb, "", "任何单位和个人", "歧视中小企业", "附加不平等的交易条件"⟩
theorem rule_c73a0e131120_22 (e) :
    evaluate check_c73a0e131120_22 e = .opposed ↔ Violated check_c73a0e131120_22 e :=
  conflict_iff _ _
example : tests check_c73a0e131120_22 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第二十一条（节选）　未依法进行或者未通过节能评估、水资源论证、用地预审和生态环境影响评价的，建设单位不得开工建设；
分句条件禁止
-/
def check_f13be06f7fe1_21 : Branch := ⟨.b, "未依法进行或者未通过节能评估、水资源论证、用地预审和生态环境影响评价的", "建设单位", "开工建设", ""⟩
theorem rule_f13be06f7fe1_21 (e) :
    evaluate check_f13be06f7fe1_21 e = .opposed ↔ Violated check_f13be06f7fe1_21 e :=
  conflict_iff _ _
example : tests check_f13be06f7fe1_21 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第三十一条（节选）　不具备条件的，应当委托具备条件的单位进行综合利用或者无害化处理。
分句条件义务
-/
def check_f13be06f7fe1_31 : Branch := ⟨.d, "不具备条件的", "", "委托具备条件的单位进行综合利用或者无害化处理", ""⟩
theorem rule_f13be06f7fe1_31 (e) :
    evaluate check_f13be06f7fe1_31 e = .opposed ↔ Violated check_f13be06f7fe1_31 e :=
  conflict_iff _ _
example : tests check_f13be06f7fe1_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第三十三条（节选）　不具备条件的，应当委托具备条件的单位进行综合利用或者无害化处理。
分句条件义务
-/
def check_f13be06f7fe1_33 : Branch := ⟨.d, "不具备条件的", "", "委托具备条件的单位进行综合利用或者无害化处理", ""⟩
theorem rule_f13be06f7fe1_33 (e) :
    evaluate check_f13be06f7fe1_33 e = .opposed ↔ Violated check_f13be06f7fe1_33 e :=
  conflict_iff _ _
example : tests check_f13be06f7fe1_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第三十条（节选）　企业被兼并、撤销、解散或者破产时，应当妥善安排残疾职工的生活，并通过多种渠道促进其重新就业。
条件下的两项义务
-/
def check_088f7da97324_30 : Branch := ⟨.dd, "企业被兼并、撤销、解散或者破产时", "", "妥善安排残疾职工的生活", "通过多种渠道促进其重新就业"⟩
theorem rule_088f7da97324_30 (e) :
    evaluate check_088f7da97324_30 e = .opposed ↔ Violated check_088f7da97324_30 e :=
  conflict_iff _ _
example : tests check_088f7da97324_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第三十六条（节选）　进入导向车道后，不得变更车道；
分句条件禁止
-/
def check_d0d85bf6baa2_36 : Branch := ⟨.b, "进入导向车道后", "", "变更车道", ""⟩
theorem rule_d0d85bf6baa2_36 (e) :
    evaluate check_d0d85bf6baa2_36 e = .opposed ↔ Violated check_d0d85bf6baa2_36 e :=
  conflict_iff _ _
example : tests check_d0d85bf6baa2_36 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第三十七条（节选）　车辆行经人行横道时，应当减速行驶；
分句条件义务
-/
def check_d0d85bf6baa2_37 : Branch := ⟨.d, "车辆行经人行横道时", "", "减速行驶", ""⟩
theorem rule_d0d85bf6baa2_37 (e) :
    evaluate check_d0d85bf6baa2_37 e = .opposed ↔ Violated check_d0d85bf6baa2_37 e :=
  conflict_iff _ _
example : tests check_d0d85bf6baa2_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文节选
第三十七条（节选）　任何单位和个人不得违法收费，不得垄断客运业务。
两项禁止
-/
def check_4def67cc9945_37 : Branch := ⟨.bb, "", "任何单位和个人", "违法收费", "垄断客运业务"⟩
theorem rule_4def67cc9945_37 (e) :
    evaluate check_4def67cc9945_37 e = .opposed ↔ Violated check_4def67cc9945_37 e :=
  conflict_iff _ _
example : tests check_4def67cc9945_37 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文节选
第三条（节选）　任何组织和个人不得侵犯少数民族公民的合法权益，不得破坏民族团结、损害民族关系。
两项禁止
-/
def check_99f506cd5744_3 : Branch := ⟨.bb, "", "任何组织和个人", "侵犯少数民族公民的合法权益", "破坏民族团结、损害民族关系"⟩
theorem rule_99f506cd5744_3 (e) :
    evaluate check_99f506cd5744_3 e = .opposed ↔ Violated check_99f506cd5744_3 e :=
  conflict_iff _ _
example : tests check_99f506cd5744_3 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第二十条（节选）　其他企业、事业单位的职工在一百人以上的，应当实行职工代表大会制度；
分句条件义务
-/
def check_045fd4103b9f_20 : Branch := ⟨.d, "其他企业、事业单位的职工在一百人以上的", "", "实行职工代表大会制度", ""⟩
theorem rule_045fd4103b9f_20 (e) :
    evaluate check_045fd4103b9f_20 e = .opposed ↔ Violated check_045fd4103b9f_20 e :=
  conflict_iff _ _
example : tests check_045fd4103b9f_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第五十条（节选）　不予许可的，应当书面向申请人说明理由。
分句条件义务
-/
def check_9ac0f760eb03_50 : Branch := ⟨.d, "不予许可的", "", "书面向申请人说明理由", ""⟩
theorem rule_9ac0f760eb03_50 (e) :
    evaluate check_9ac0f760eb03_50 e = .opposed ↔ Violated check_9ac0f760eb03_50 e :=
  conflict_iff _ _
example : tests check_9ac0f760eb03_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第五十一条（节选）　受理公民、法人或者其他组织投诉的，应当依法办理，并将处理情况回复投诉人。
条件下的两项义务
-/
def check_9ac0f760eb03_51 : Branch := ⟨.dd, "受理公民、法人或者其他组织投诉的", "", "依法办理", "将处理情况回复投诉人"⟩
theorem rule_9ac0f760eb03_51 (e) :
    evaluate check_9ac0f760eb03_51 e = .opposed ↔ Violated check_9ac0f760eb03_51 e :=
  conflict_iff _ _
example : tests check_9ac0f760eb03_51 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第五十四条（节选）　当事人不在场的，城市管理执法部门应当在事后立即通知当事人，并依法作出处理。
条件下的两项义务
-/
def check_9ac0f760eb03_54 : Branch := ⟨.dd, "当事人不在场的", "城市管理执法部门", "在事后立即通知当事人", "依法作出处理"⟩
theorem rule_9ac0f760eb03_54 (e) :
    evaluate check_9ac0f760eb03_54 e = .opposed ↔ Violated check_9ac0f760eb03_54 e :=
  conflict_iff _ _
example : tests check_9ac0f760eb03_54 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第十六条（节选）　城乡建设、旅游开发涉及府澴河流域文化遗产的，应当依法加强保护和管理，不得对文化遗产造成损害。
条件下的义务与禁止
-/
def check_adeab8e113c9_16 : Branch := ⟨.db, "城乡建设、旅游开发涉及府澴河流域文化遗产的", "", "依法加强保护和管理", "对文化遗产造成损害"⟩
theorem rule_adeab8e113c9_16 (e) :
    evaluate check_adeab8e113c9_16 e = .opposed ↔ Violated check_adeab8e113c9_16 e :=
  conflict_iff _ _
example : tests check_adeab8e113c9_16 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第四十九条（节选）　任何单位和个人违反国家规定造成府澴河流域生态环境损害的，应当按照有关规定对受损的生态环境进行修复或者开展替代性修复，承担生态环境损害赔偿责任。
分句条件义务
-/
def check_adeab8e113c9_49 : Branch := ⟨.d, "任何单位和个人违反国家规定造成府澴河流域生态环境损害的", "", "按照有关规定对受损的生态环境进行修复或者开展替代性修复，承担生态环境损害赔偿责任", ""⟩
theorem rule_adeab8e113c9_49 (e) :
    evaluate check_adeab8e113c9_49 e = .opposed ↔ Violated check_adeab8e113c9_49 e :=
  conflict_iff _ _
example : tests check_adeab8e113c9_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市建筑节能与新型墙体材料应用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d
原文节选
第十一条（节选）　没有国家标准、行业标准的，生产企业应当制定企业标准作为产品生产依据，并按照国家规定开展企业标准自我声明公开。
条件下的两项义务
-/
def check_72b048b017f6_11 : Branch := ⟨.dd, "没有国家标准、行业标准的", "生产企业", "制定企业标准作为产品生产依据", "按照国家规定开展企业标准自我声明公开"⟩
theorem rule_72b048b017f6_11 (e) :
    evaluate check_72b048b017f6_11 e = .opposed ↔ Violated check_72b048b017f6_11 e :=
  conflict_iff _ _
example : tests check_72b048b017f6_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市建筑节能与新型墙体材料应用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d
原文节选
第十八条（节选）　施工单位应当严格按照经审查合格的施工图设计文件和建筑节能施工技术规程进行施工，不得使用不合格或者不符合设计要求的建筑节能材料、产品、设备。
义务与禁止
-/
def check_72b048b017f6_18 : Branch := ⟨.db, "", "施工单位", "严格按照经审查合格的施工图设计文件和建筑节能施工技术规程进行施工", "使用不合格或者不符合设计要求的建筑节能材料、产品、设备"⟩
theorem rule_72b048b017f6_18 (e) :
    evaluate check_72b048b017f6_18 e = .opposed ↔ Violated check_72b048b017f6_18 e :=
  conflict_iff _ _
example : tests check_72b048b017f6_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第四十二条（节选）　因志愿服务对象或者第三人的原因受到损害的，志愿服务组织应当协助志愿者维护其合法权益；
分句条件义务
-/
def check_365b5dc7a592_42 : Branch := ⟨.d, "因志愿服务对象或者第三人的原因受到损害的", "志愿服务组织", "协助志愿者维护其合法权益", ""⟩
theorem rule_365b5dc7a592_42 (e) :
    evaluate check_365b5dc7a592_42 e = .opposed ↔ Violated check_365b5dc7a592_42 e :=
  conflict_iff _ _
example : tests check_365b5dc7a592_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第二十四条（节选）　进行房屋安全鉴定时，有关单位或者个人应当积极协助、配合，不得阻挠、干扰鉴定人员的正常鉴定活动。
条件下的义务与禁止
-/
def check_de65460be91e_24 : Branch := ⟨.db, "进行房屋安全鉴定时", "有关单位或者个人", "积极协助、配合", "阻挠、干扰鉴定人员的正常鉴定活动"⟩
theorem rule_de65460be91e_24 (e) :
    evaluate check_de65460be91e_24 e = .opposed ↔ Violated check_de65460be91e_24 e :=
  conflict_iff _ _
example : tests check_de65460be91e_24 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第三十四条（节选）　对成片房屋超过设计使用年限或者已经鉴定为危险房屋的，区房屋主管部门应当及时向区人民政府报告，并提出具体处理意见。
条件下的两项义务
-/
def check_de65460be91e_34 : Branch := ⟨.dd, "对成片房屋超过设计使用年限或者已经鉴定为危险房屋的", "区房屋主管部门", "及时向区人民政府报告", "提出具体处理意见"⟩
theorem rule_de65460be91e_34 (e) :
    evaluate check_de65460be91e_34 e = .opposed ↔ Violated check_de65460be91e_34 e :=
  conflict_iff _ _
example : tests check_de65460be91e_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第三十七条（节选）　发现房屋安全隐患的，应当责成房屋安全责任人及时治理，并通报房屋所在地的区房屋主管部门。
条件下的两项义务
-/
def check_de65460be91e_37 : Branch := ⟨.dd, "发现房屋安全隐患的", "", "责成房屋安全责任人及时治理", "通报房屋所在地的区房屋主管部门"⟩
theorem rule_de65460be91e_37 (e) :
    evaluate check_de65460be91e_37 e = .opposed ↔ Violated check_de65460be91e_37 e :=
  conflict_iff _ _
example : tests check_de65460be91e_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第四十一条（节选）　发现重大安全隐患的，应当及时向区人民政府和市房屋主管部门报告。
分句条件义务
-/
def check_de65460be91e_41 : Branch := ⟨.d, "发现重大安全隐患的", "", "及时向区人民政府和市房屋主管部门报告", ""⟩
theorem rule_de65460be91e_41 (e) :
    evaluate check_de65460be91e_41 e = .opposed ↔ Violated check_de65460be91e_41 e :=
  conflict_iff _ _
example : tests check_de65460be91e_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文节选
第十三条（节选）　已建成居住区的托育服务设施不能满足本区域内托育服务需求的，区人民政府应当通过改建、购置、置换、租赁等方式，补充完善托育服务设施。
分句条件义务
-/
def check_a361da0f0272_13 : Branch := ⟨.d, "已建成居住区的托育服务设施不能满足本区域内托育服务需求的", "区人民政府", "通过改建、购置、置换、租赁等方式，补充完善托育服务设施", ""⟩
theorem rule_a361da0f0272_13 (e) :
    evaluate check_a361da0f0272_13 e = .opposed ↔ Violated check_a361da0f0272_13 e :=
  conflict_iff _ _
example : tests check_a361da0f0272_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
原文节选
第十四条（节选）　对难以判明是否已成年的，烟草制品经营者应当要求其出示身份证件；
分句条件义务
-/
def check_a55396d5dbd2_14 : Branch := ⟨.d, "对难以判明是否已成年的", "烟草制品经营者", "要求其出示身份证件", ""⟩
theorem rule_a55396d5dbd2_14 (e) :
    evaluate check_a55396d5dbd2_14 e = .opposed ↔ Violated check_a55396d5dbd2_14 e :=
  conflict_iff _ _
example : tests check_a55396d5dbd2_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf
原文节选
第十五条（节选）　建设单位或者个人在建设工程放线前，应当在建设施工场地醒目位置公示建设工程规划许可内容及附图，并在建设工程竣工经规划条件核实合格后予以撤除。
条件下的两项义务
-/
def check_382b34c31b66_15 : Branch := ⟨.dd, "建设单位或者个人在建设工程放线前", "", "在建设施工场地醒目位置公示建设工程规划许可内容及附图", "在建设工程竣工经规划条件核实合格后予以撤除"⟩
theorem rule_382b34c31b66_15 (e) :
    evaluate check_382b34c31b66_15 e = .opposed ↔ Violated check_382b34c31b66_15 e :=
  conflict_iff _ _
example : tests check_382b34c31b66_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市文物保护若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867ce302685
原文节选
第十二条（节选）　经批准在文物保护单位建设控制地带内进行建设工程或者其他作业的，应当严格执行文物保护措施，不得危及文物本体的安全。
条件下的义务与禁止
-/
def check_11341d9b6433_12 : Branch := ⟨.db, "经批准在文物保护单位建设控制地带内进行建设工程或者其他作业的", "", "严格执行文物保护措施", "危及文物本体的安全"⟩
theorem rule_11341d9b6433_12 (e) :
    evaluate check_11341d9b6433_12 e = .opposed ↔ Violated check_11341d9b6433_12 e :=
  conflict_iff _ _
example : tests check_11341d9b6433_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市文物保护若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867ce302685
原文节选
第十五条（节选）　保护管理责任人在对文物保护单位进行修缮前，应当将修缮方案报文物行政主管部门审查，并按审查同意的方案进行维修。
条件下的两项义务
-/
def check_11341d9b6433_15 : Branch := ⟨.dd, "保护管理责任人在对文物保护单位进行修缮前", "", "将修缮方案报文物行政主管部门审查", "按审查同意的方案进行维修"⟩
theorem rule_11341d9b6433_15 (e) :
    evaluate check_11341d9b6433_15 e = .opposed ↔ Violated check_11341d9b6433_15 e :=
  conflict_iff _ _
example : tests check_11341d9b6433_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第九条（节选）　父母或者其他监护人在作出与未成年人权益有关的决定时，应当根据未成年人的年龄和智力发展状况，告知其本人并听取意见。
分句条件义务
-/
def check_486b456528a5_9 : Branch := ⟨.d, "父母或者其他监护人在作出与未成年人权益有关的决定时", "", "根据未成年人的年龄和智力发展状况，告知其本人并听取意见", ""⟩
theorem rule_486b456528a5_9 (e) :
    evaluate check_486b456528a5_9 e = .opposed ↔ Violated check_486b456528a5_9 e :=
  conflict_iff _ _
example : tests check_486b456528a5_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第十一条（节选）　父母或者其他监护人发现未成年人有不良行为的，应当进行教育、纠正；
分句条件义务
-/
def check_486b456528a5_11 : Branch := ⟨.d, "父母或者其他监护人发现未成年人有不良行为的", "", "进行教育、纠正", ""⟩
theorem rule_486b456528a5_11 (e) :
    evaluate check_486b456528a5_11 e = .opposed ↔ Violated check_486b456528a5_11 e :=
  conflict_iff _ _
example : tests check_486b456528a5_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第二十八条（节选）　教育部门应当建立科学的教育评估体系并定期进行考核，不得把升学率作为考核学校工作的指标。
义务与禁止
-/
def check_486b456528a5_28 : Branch := ⟨.db, "", "教育部门", "建立科学的教育评估体系并定期进行考核", "把升学率作为考核学校工作的指标"⟩
theorem rule_486b456528a5_28 (e) :
    evaluate check_486b456528a5_28 e = .opposed ↔ Violated check_486b456528a5_28 e :=
  conflict_iff _ _
example : tests check_486b456528a5_28 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第五十条（节选）　任何组织或者个人不得体罚、变相体罚、殴打或者虐待未成年人，不得组织、胁迫、诱骗、利用未成年人乞讨或者参加营利性和其他不利于身心健康的表演活动。
两项禁止
-/
def check_486b456528a5_50 : Branch := ⟨.bb, "", "任何组织或者个人", "体罚、变相体罚、殴打或者虐待未成年人", "组织、胁迫、诱骗、利用未成年人乞讨或者参加营利性和其他不利于身心健康的表演活动"⟩
theorem rule_486b456528a5_50 (e) :
    evaluate check_486b456528a5_50 e = .opposed ↔ Violated check_486b456528a5_50 e :=
  conflict_iff _ _
example : tests check_486b456528a5_50 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第五十二条（节选）　报道涉及未成年人事件时，应当安排熟悉未成年人身心特点的从业人员进行报道，不得直接采访未成年当事人。
条件下的义务与禁止
-/
def check_486b456528a5_52 : Branch := ⟨.db, "报道涉及未成年人事件时", "", "安排熟悉未成年人身心特点的从业人员进行报道", "直接采访未成年当事人"⟩
theorem rule_486b456528a5_52 (e) :
    evaluate check_486b456528a5_52 e = .opposed ↔ Violated check_486b456528a5_52 e :=
  conflict_iff _ _
example : tests check_486b456528a5_52 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第五十三条（节选）　未经其本人同意，任何组织或者个人不得擅自开拆、查阅。
分句条件禁止
-/
def check_486b456528a5_53 : Branch := ⟨.b, "未经其本人同意", "任何组织或者个人", "擅自开拆、查阅", ""⟩
theorem rule_486b456528a5_53 (e) :
    evaluate check_486b456528a5_53 e = .opposed ↔ Violated check_486b456528a5_53 e :=
  conflict_iff _ _
example : tests check_486b456528a5_53 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第六十一条（节选）　父母或者其他监护人因外出务工、服刑或者其他特殊原因不能履行对未成年人监护职责的，应当委托有监护能力的人代为监护，并为其生活、教育提供保障。
条件下的两项义务
-/
def check_486b456528a5_61 : Branch := ⟨.dd, "父母或者其他监护人因外出务工、服刑或者其他特殊原因不能履行对未成年人监护职责的", "", "委托有监护能力的人代为监护", "为其生活、教育提供保障"⟩
theorem rule_486b456528a5_61 (e) :
    evaluate check_486b456528a5_61 e = .opposed ↔ Violated check_486b456528a5_61 e :=
  conflict_iff _ _
example : tests check_486b456528a5_61 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文节选
第二十六条（节选）　排放不合格的，不得使用。
分句条件禁止
-/
def check_3e1c0df76e8c_26 : Branch := ⟨.b, "排放不合格的", "", "使用", ""⟩
theorem rule_3e1c0df76e8c_26 (e) :
    evaluate check_3e1c0df76e8c_26 e = .opposed ↔ Violated check_3e1c0df76e8c_26 e :=
  conflict_iff _ _
example : tests check_3e1c0df76e8c_26 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181821b26290182237298e623c8
原文节选
第十条（节选）　林业部门批准采伐方案后，应当将采伐方案抄送水行政部门，共同监督采伐单位实施采伐区水土保持措施。
分句条件义务
-/
def check_e86d94a9dbed_10 : Branch := ⟨.d, "林业部门批准采伐方案后", "", "将采伐方案抄送水行政部门，共同监督采伐单位实施采伐区水土保持措施", ""⟩
theorem rule_e86d94a9dbed_10 (e) :
    evaluate check_e86d94a9dbed_10 e = .opposed ↔ Violated check_e86d94a9dbed_10 e :=
  conflict_iff _ _
example : tests check_e86d94a9dbed_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第八条（节选）　因上一层次水资源保护规划修改或者有法律、法规规定事由确需修改水资源保护规划的，应当报原审批机关批准；
分句条件义务
-/
def check_41e768e84e07_8 : Branch := ⟨.d, "因上一层次水资源保护规划修改或者有法律、法规规定事由确需修改水资源保护规划的", "", "报原审批机关批准", ""⟩
theorem rule_41e768e84e07_8 (e) :
    evaluate check_41e768e84e07_8 e = .opposed ↔ Violated check_41e768e84e07_8 e :=
  conflict_iff _ _
example : tests check_41e768e84e07_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第九条（节选）　市发展改革、经济与信息化主管部门制定本市产业政策、投资项目指导目录时，应当综合考虑区域水资源条件和水污染防治要求，并征求市水行政、生态环境主管部门的意见。
条件下的两项义务
-/
def check_41e768e84e07_9 : Branch := ⟨.dd, "市发展改革、经济与信息化主管部门制定本市产业政策、投资项目指导目录时", "", "综合考虑区域水资源条件和水污染防治要求", "征求市水行政、生态环境主管部门的意见"⟩
theorem rule_41e768e84e07_9 (e) :
    evaluate check_41e768e84e07_9 e = .opposed ↔ Violated check_41e768e84e07_9 e :=
  conflict_iff _ _
example : tests check_41e768e84e07_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第二十三条（节选）　建设项目需要疏干排水或者施工降水的，建设单位应当向水行政主管部门申请领取取水许可证，按照有关规定缴纳水资源税。
分句条件义务
-/
def check_41e768e84e07_23 : Branch := ⟨.d, "建设项目需要疏干排水或者施工降水的", "建设单位", "向水行政主管部门申请领取取水许可证，按照有关规定缴纳水资源税", ""⟩
theorem rule_41e768e84e07_23 (e) :
    evaluate check_41e768e84e07_23 e = .opposed ↔ Violated check_41e768e84e07_23 e :=
  conflict_iff _ _
example : tests check_41e768e84e07_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第二十六条（节选）　从事涉水工程建设以及利用江河、湖泊、水库和人工水道从事养殖、旅游、水上运动、水上运输等活动的，不得影响本水功能区以及相邻水功能区的水域使用功能，不得降低水功能区水质。
条件下的两项禁止
-/
def check_41e768e84e07_26 : Branch := ⟨.bb, "从事涉水工程建设以及利用江河、湖泊、水库和人工水道从事养殖、旅游、水上运动、水上运输等活动的", "", "影响本水功能区以及相邻水功能区的水域使用功能", "降低水功能区水质"⟩
theorem rule_41e768e84e07_26 (e) :
    evaluate check_41e768e84e07_26 e = .opposed ↔ Violated check_41e768e84e07_26 e :=
  conflict_iff _ _
example : tests check_41e768e84e07_26 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
原文节选
第二十六条（节选）　当经济状况发生变化时，应当及时告知法律援助人员或者法律援助机构。
分句条件义务
-/
def check_f08b8d734dc0_26 : Branch := ⟨.d, "当经济状况发生变化时", "", "及时告知法律援助人员或者法律援助机构", ""⟩
theorem rule_f08b8d734dc0_26 (e) :
    evaluate check_f08b8d734dc0_26 e = .opposed ↔ Violated check_f08b8d734dc0_26 e :=
  conflict_iff _ _
example : tests check_f08b8d734dc0_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
原文节选
第三十五条（节选）　受援人以欺骗等方式获得法律援助的，应当支付法律服务费用；
分句条件义务
-/
def check_f08b8d734dc0_35 : Branch := ⟨.d, "受援人以欺骗等方式获得法律援助的", "", "支付法律服务费用", ""⟩
theorem rule_f08b8d734dc0_35 (e) :
    evaluate check_f08b8d734dc0_35 e = .opposed ↔ Violated check_f08b8d734dc0_35 e :=
  conflict_iff _ _
example : tests check_f08b8d734dc0_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第二十条（节选）　在对地下管线进行普查、整测时，市人民政府有关部门以及管线产权单位和管理、使用单位应当在各自的职责范围内，做好地下管线原始资料提供、实地调查、测绘成果核实等协助工作；
分句条件义务
-/
def check_b34aa2023799_20 : Branch := ⟨.d, "在对地下管线进行普查、整测时", "市人民政府有关部门以及管线产权单位和管理、使用单位", "在各自的职责范围内，做好地下管线原始资料提供、实地调查、测绘成果核实等协助工作", ""⟩
theorem rule_b34aa2023799_20 (e) :
    evaluate check_b34aa2023799_20 e = .opposed ↔ Violated check_b34aa2023799_20 e :=
  conflict_iff _ _
example : tests check_b34aa2023799_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第二十三条（节选）　测绘项目实行承发包的，发包单位不得向不具有相应资质等级的单位发包，不得低于测绘成本发包。
条件下的两项禁止
-/
def check_b34aa2023799_23 : Branch := ⟨.bb, "测绘项目实行承发包的", "发包单位", "向不具有相应资质等级的单位发包", "低于测绘成本发包"⟩
theorem rule_b34aa2023799_23 (e) :
    evaluate check_b34aa2023799_23 e = .opposed ↔ Violated check_b34aa2023799_23 e :=
  conflict_iff _ _
example : tests check_b34aa2023799_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第二十八条（节选）　有关单位或者个人应当予以协助，不得妨碍和阻挠。
义务与禁止
-/
def check_b34aa2023799_28 : Branch := ⟨.db, "", "有关单位或者个人", "予以协助", "妨碍和阻挠"⟩
theorem rule_b34aa2023799_28 (e) :
    evaluate check_b34aa2023799_28 e = .opposed ↔ Violated check_b34aa2023799_28 e :=
  conflict_iff _ _
example : tests check_b34aa2023799_28 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第三十条（节选）　属于基础测绘成果的，应当汇交测绘成果副本；
分句条件义务
-/
def check_b34aa2023799_30 : Branch := ⟨.d, "属于基础测绘成果的", "", "汇交测绘成果副本", ""⟩
theorem rule_b34aa2023799_30 (e) :
    evaluate check_b34aa2023799_30 e = .opposed ↔ Violated check_b34aa2023799_30 e :=
  conflict_iff _ _
example : tests check_b34aa2023799_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第三十一条（节选）　财政部门在对使用财政资金的建设项目进行结算审查时，应当查验测绘成果汇交凭证；
分句条件义务
-/
def check_b34aa2023799_31 : Branch := ⟨.d, "财政部门在对使用财政资金的建设项目进行结算审查时", "", "查验测绘成果汇交凭证", ""⟩
theorem rule_b34aa2023799_31 (e) :
    evaluate check_b34aa2023799_31 e = .opposed ↔ Violated check_b34aa2023799_31 e :=
  conflict_iff _ _
example : tests check_b34aa2023799_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第十二条（节选）　未经审查或者审查不合格的，不得使用。
分句条件禁止
-/
def check_6d4f35d209c5_12 : Branch := ⟨.b, "未经审查或者审查不合格的", "", "使用", ""⟩
theorem rule_6d4f35d209c5_12 (e) :
    evaluate check_6d4f35d209c5_12 e = .opposed ↔ Violated check_6d4f35d209c5_12 e :=
  conflict_iff _ _
example : tests check_6d4f35d209c5_12 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第十三条（节选）　因燃气工程施工或者燃气设施检修对市政设施、建（构）筑物、绿化等造成损坏的，应当及时修复；
分句条件义务
-/
def check_6d4f35d209c5_13 : Branch := ⟨.d, "因燃气工程施工或者燃气设施检修对市政设施、建（构）筑物、绿化等造成损坏的", "", "及时修复", ""⟩
theorem rule_6d4f35d209c5_13 (e) :
    evaluate check_6d4f35d209c5_13 e = .opposed ↔ Violated check_6d4f35d209c5_13 e :=
  conflict_iff _ _
example : tests check_6d4f35d209c5_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第十九条（节选）　瓶装气经营者应当根据购销成本合理确定燃气销售价格，不得串通涨价、变相涨价、哄抬价格或者实施其他价格违法行为。
义务与禁止
-/
def check_6d4f35d209c5_19 : Branch := ⟨.db, "", "瓶装气经营者", "根据购销成本合理确定燃气销售价格", "串通涨价、变相涨价、哄抬价格或者实施其他价格违法行为"⟩
theorem rule_6d4f35d209c5_19 (e) :
    evaluate check_6d4f35d209c5_19 e = .opposed ↔ Violated check_6d4f35d209c5_19 e :=
  conflict_iff _ _
example : tests check_6d4f35d209c5_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第三十一条（节选）　任何单位和个人不得侵占、毁损、擅自拆除或者移动燃气设施，不得毁损、覆盖、涂改、擅自拆除或者移动燃气设施安全警示标志。
两项禁止
-/
def check_6d4f35d209c5_31 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、毁损、擅自拆除或者移动燃气设施", "毁损、覆盖、涂改、擅自拆除或者移动燃气设施安全警示标志"⟩
theorem rule_6d4f35d209c5_31 (e) :
    evaluate check_6d4f35d209c5_31 e = .opposed ↔ Violated check_6d4f35d209c5_31 e :=
  conflict_iff _ _
example : tests check_6d4f35d209c5_31 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第三十三条（节选）　建设单位在开工前，应当查明建设工程施工范围内地下燃气设施的相关情况；
分句条件义务
-/
def check_6d4f35d209c5_33 : Branch := ⟨.d, "建设单位在开工前", "", "查明建设工程施工范围内地下燃气设施的相关情况", ""⟩
theorem rule_6d4f35d209c5_33 (e) :
    evaluate check_6d4f35d209c5_33 e = .opposed ↔ Violated check_6d4f35d209c5_33 e :=
  conflict_iff _ _
example : tests check_6d4f35d209c5_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第三十五条（节选）　燃气设施达到使用年限或者老化、损坏等不符合安全要求的，必须及时更换；
分句条件义务
-/
def check_6d4f35d209c5_35 : Branch := ⟨.d, "燃气设施达到使用年限或者老化、损坏等不符合安全要求的", "", "及时更换", ""⟩
theorem rule_6d4f35d209c5_35 (e) :
    evaluate check_6d4f35d209c5_35 e = .opposed ↔ Violated check_6d4f35d209c5_35 e :=
  conflict_iff _ _
example : tests check_6d4f35d209c5_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第三十八条（节选）　逾期未改正或者再次检查仍不符合标准的，应当取消其卫生称号。
分句条件义务
-/
def check_bdb807bda002_38 : Branch := ⟨.d, "逾期未改正或者再次检查仍不符合标准的", "", "取消其卫生称号", ""⟩
theorem rule_bdb807bda002_38 (e) :
    evaluate check_bdb807bda002_38 e = .opposed ↔ Violated check_bdb807bda002_38 e :=
  conflict_iff _ _
example : tests check_bdb807bda002_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第十五条（节选）　住宅物业及同一物业管理区域内非住宅物业的建设单位在业主、业主大会首次选聘物业服务企业前，应当按照国家、省、市相关规定，通过招投标方式选聘前期物业服务企业。
分句条件义务
-/
def check_e20e554c4e88_15 : Branch := ⟨.d, "住宅物业及同一物业管理区域内非住宅物业的建设单位在业主、业主大会首次选聘物业服务企业前", "", "按照国家、省、市相关规定，通过招投标方式选聘前期物业服务企业", ""⟩
theorem rule_e20e554c4e88_15 (e) :
    evaluate check_e20e554c4e88_15 e = .opposed ↔ Violated check_e20e554c4e88_15 e :=
  conflict_iff _ _
example : tests check_e20e554c4e88_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第十九条（节选）　建设单位对示范文本作出修改的，不得减损业主的合法权益。
分句条件禁止
-/
def check_e20e554c4e88_19 : Branch := ⟨.b, "建设单位对示范文本作出修改的", "", "减损业主的合法权益", ""⟩
theorem rule_e20e554c4e88_19 (e) :
    evaluate check_e20e554c4e88_19 e = .opposed ↔ Violated check_e20e554c4e88_19 e :=
  conflict_iff _ _
example : tests check_e20e554c4e88_19 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第二十八条（节选）　采用书面征求意见的，应当将征求意见书直接送达业主；
分句条件义务
-/
def check_e20e554c4e88_28 : Branch := ⟨.d, "采用书面征求意见的", "", "将征求意见书直接送达业主", ""⟩
theorem rule_e20e554c4e88_28 (e) :
    evaluate check_e20e554c4e88_28 e = .opposed ↔ Violated check_e20e554c4e88_28 e :=
  conflict_iff _ _
example : tests check_e20e554c4e88_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第三十九条（节选）　管理规约规定或者业主大会决定聘请专业机构对公共收益的收支情况进行审计的，业主委员会应当及时组织审计；
分句条件义务
-/
def check_e20e554c4e88_39 : Branch := ⟨.d, "管理规约规定或者业主大会决定聘请专业机构对公共收益的收支情况进行审计的", "业主委员会", "及时组织审计", ""⟩
theorem rule_e20e554c4e88_39 (e) :
    evaluate check_e20e554c4e88_39 e = .opposed ↔ Violated check_e20e554c4e88_39 e :=
  conflict_iff _ _
example : tests check_e20e554c4e88_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第四十八条（节选）　实行酬金制收费方式的，物业服务企业应当对物业服务的各项资金的收支建立台账，向业主公开并接受业主委员会的核查。
分句条件义务
-/
def check_e20e554c4e88_48 : Branch := ⟨.d, "实行酬金制收费方式的", "物业服务企业", "对物业服务的各项资金的收支建立台账，向业主公开并接受业主委员会的核查", ""⟩
theorem rule_e20e554c4e88_48 (e) :
    evaluate check_e20e554c4e88_48 e = .opposed ↔ Violated check_e20e554c4e88_48 e :=
  conflict_iff _ _
example : tests check_e20e554c4e88_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第六十六条（节选）　专业经营单位不得强制物业服务企业代收费用，不得因物业服务企业拒绝代收费用而停止向最终用户提供服务。
两项禁止
-/
def check_e20e554c4e88_66 : Branch := ⟨.bb, "", "专业经营单位", "强制物业服务企业代收费用", "因物业服务企业拒绝代收费用而停止向最终用户提供服务"⟩
theorem rule_e20e554c4e88_66 (e) :
    evaluate check_e20e554c4e88_66 e = .opposed ↔ Violated check_e20e554c4e88_66 e :=
  conflict_iff _ _
example : tests check_e20e554c4e88_66 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《武汉市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
原文节选
第四十一条（节选）　知识产权权利人应当遵循诚实信用原则，不得滥用知识产权损害社会公共利益和他人合法权益。
义务与禁止
-/
def check_be4e22bd5afe_41 : Branch := ⟨.db, "", "知识产权权利人", "遵循诚实信用原则", "滥用知识产权损害社会公共利益和他人合法权益"⟩
theorem rule_be4e22bd5afe_41 (e) :
    evaluate check_be4e22bd5afe_41 e = .opposed ↔ Violated check_be4e22bd5afe_41 e :=
  conflict_iff _ _
example : tests check_be4e22bd5afe_41 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第三十一条（节选）　医疗机构发现住院治疗的精神障碍者未办理出院手续擅自离院的，应当立即寻找并及时通知其监护人或者近亲属；
分句条件义务
-/
def check_61745e5b11f8_31 : Branch := ⟨.d, "医疗机构发现住院治疗的精神障碍者未办理出院手续擅自离院的", "", "立即寻找并及时通知其监护人或者近亲属", ""⟩
theorem rule_61745e5b11f8_31 (e) :
    evaluate check_61745e5b11f8_31 e = .opposed ↔ Violated check_61745e5b11f8_31 e :=
  conflict_iff _ _
example : tests check_61745e5b11f8_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第三十二条（节选）　精神障碍者或者疑似精神障碍者有严重危害公共安全、他人人身安全行为的，事发地公安机关应当依法委托有资质的鉴定机构对其进行精神障碍鉴定；
分句条件义务
-/
def check_61745e5b11f8_32 : Branch := ⟨.d, "精神障碍者或者疑似精神障碍者有严重危害公共安全、他人人身安全行为的", "事发地公安机关", "依法委托有资质的鉴定机构对其进行精神障碍鉴定", ""⟩
theorem rule_61745e5b11f8_32 (e) :
    evaluate check_61745e5b11f8_32 e = .opposed ↔ Violated check_61745e5b11f8_32 e :=
  conflict_iff _ _
example : tests check_61745e5b11f8_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第四十一条（节选）　精神障碍者病情稳定后，应当及时解除保护性约束措施。
分句条件义务
-/
def check_61745e5b11f8_41 : Branch := ⟨.d, "精神障碍者病情稳定后", "", "及时解除保护性约束措施", ""⟩
theorem rule_61745e5b11f8_41 (e) :
    evaluate check_61745e5b11f8_41 e = .opposed ↔ Violated check_61745e5b11f8_41 e :=
  conflict_iff _ _
example : tests check_61745e5b11f8_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市蔬菜农药残留监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862415bec09f6
原文节选
第十六条（节选）　对不属于本部门处理的，应当及时移送其他相关部门。
分句条件义务
-/
def check_640f15fe7b1d_16 : Branch := ⟨.d, "对不属于本部门处理的", "", "及时移送其他相关部门", ""⟩
theorem rule_640f15fe7b1d_16 (e) :
    evaluate check_640f15fe7b1d_16 e = .opposed ↔ Violated check_640f15fe7b1d_16 e :=
  conflict_iff _ _
example : tests check_640f15fe7b1d_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文节选
第十八条（节选）　司法机关和有关部门对见义勇为人员及其近亲属因受到威胁而申请保护其人身、财产安全的，应当及时采取措施依法予以保护；
分句条件义务
-/
def check_1de8a7f27c28_18 : Branch := ⟨.d, "司法机关和有关部门对见义勇为人员及其近亲属因受到威胁而申请保护其人身、财产安全的", "", "及时采取措施依法予以保护", ""⟩
theorem rule_1de8a7f27c28_18 (e) :
    evaluate check_1de8a7f27c28_18 e = .opposed ↔ Violated check_1de8a7f27c28_18 e :=
  conflict_iff _ _
example : tests check_1de8a7f27c28_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文节选
第二十三条（节选）　符合专项救助和临时救助条件的，民政主管部门、卫生健康主管部门和平安建设主管机关应当按照国家有关规定优先给予救助，确保其家庭生活水平不低于本市城镇居民家庭平均生活标准。
分句条件义务
-/
def check_1de8a7f27c28_23 : Branch := ⟨.d, "符合专项救助和临时救助条件的", "民政主管部门、卫生健康主管部门和平安建设主管机关", "按照国家有关规定优先给予救助，确保其家庭生活水平不低于本市城镇居民家庭平均生活标准", ""⟩
theorem rule_1de8a7f27c28_23 (e) :
    evaluate check_1de8a7f27c28_23 e = .opposed ↔ Violated check_1de8a7f27c28_23 e :=
  conflict_iff _ _
example : tests check_1de8a7f27c28_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文节选
第二十四条（节选）　见义勇为人员申请从事个体经营活动的，市场监督管理、税务等有关部门应当依法优先办理证照，依法减免有关费用。
分句条件义务
-/
def check_1de8a7f27c28_24 : Branch := ⟨.d, "见义勇为人员申请从事个体经营活动的", "市场监督管理、税务等有关部门", "依法优先办理证照，依法减免有关费用", ""⟩
theorem rule_1de8a7f27c28_24 (e) :
    evaluate check_1de8a7f27c28_24 e = .opposed ↔ Violated check_1de8a7f27c28_24 e :=
  conflict_iff _ _
example : tests check_1de8a7f27c28_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文节选
第二十五条（节选）　参加高级中等教育招生考试的，教育主管部门应当给予一定优待。
分句条件义务
-/
def check_1de8a7f27c28_25 : Branch := ⟨.d, "参加高级中等教育招生考试的", "教育主管部门", "给予一定优待", ""⟩
theorem rule_1de8a7f27c28_25 (e) :
    evaluate check_1de8a7f27c28_25 e = .opposed ↔ Violated check_1de8a7f27c28_25 e :=
  conflict_iff _ _
example : tests check_1de8a7f27c28_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第二十条（节选）　造成损害的，应当依法予以补偿或者赔偿。
分句条件义务
-/
def check_172e9ad8f38b_20 : Branch := ⟨.d, "造成损害的", "", "依法予以补偿或者赔偿", ""⟩
theorem rule_172e9ad8f38b_20 (e) :
    evaluate check_172e9ad8f38b_20 e = .opposed ↔ Violated check_172e9ad8f38b_20 e :=
  conflict_iff _ _
example : tests check_172e9ad8f38b_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第二十一条（节选）　轨道交通建设需要迁移管线的，轨道交通建设单位应当与管线权属单位协商确定管线迁移方案，并依法给予迁移补偿；
条件下的两项义务
-/
def check_172e9ad8f38b_21 : Branch := ⟨.dd, "轨道交通建设需要迁移管线的", "轨道交通建设单位", "与管线权属单位协商确定管线迁移方案", "依法给予迁移补偿"⟩
theorem rule_172e9ad8f38b_21 (e) :
    evaluate check_172e9ad8f38b_21 e = .opposed ↔ Violated check_172e9ad8f38b_21 e :=
  conflict_iff _ _
example : tests check_172e9ad8f38b_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第四十条（节选）　流浪乞讨人员在车站、列车内滞留的，轨道交通运营单位应当告知救助站，并配合救助站做好救助工作；
条件下的两项义务
-/
def check_172e9ad8f38b_40 : Branch := ⟨.dd, "流浪乞讨人员在车站、列车内滞留的", "轨道交通运营单位", "告知救助站", "配合救助站做好救助工作"⟩
theorem rule_172e9ad8f38b_40 (e) :
    evaluate check_172e9ad8f38b_40 e = .opposed ↔ Violated check_172e9ad8f38b_40 e :=
  conflict_iff _ _
example : tests check_172e9ad8f38b_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市防洪管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb60fab1935a2
原文节选
第十条（节选）　单位和个人因生产、生活需要使用自然高地的，应当采取保护措施，不得影响防洪安全。
条件下的义务与禁止
-/
def check_2c2158b685c1_10 : Branch := ⟨.db, "单位和个人因生产、生活需要使用自然高地的", "", "采取保护措施", "影响防洪安全"⟩
theorem rule_2c2158b685c1_10 (e) :
    evaluate check_2c2158b685c1_10 e = .opposed ↔ Violated check_2c2158b685c1_10 e :=
  conflict_iff _ _
example : tests check_2c2158b685c1_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市防洪管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb60fab1935a2
原文节选
第十一条（节选）　限期使用的，应当按期退出。
分句条件义务
-/
def check_2c2158b685c1_11 : Branch := ⟨.d, "限期使用的", "", "按期退出", ""⟩
theorem rule_2c2158b685c1_11 (e) :
    evaluate check_2c2158b685c1_11 e = .opposed ↔ Violated check_2c2158b685c1_11 e :=
  conflict_iff _ _
example : tests check_2c2158b685c1_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市防洪管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb60fab1935a2
原文节选
第十七条（节选）　确需超重通行的，应当先报经涵闸管理单位同意，并采取安全措施；
条件下的两项义务
-/
def check_2c2158b685c1_17 : Branch := ⟨.dd, "确需超重通行的", "", "先报经涵闸管理单位同意", "采取安全措施"⟩
theorem rule_2c2158b685c1_17 (e) :
    evaluate check_2c2158b685c1_17 e = .opposed ↔ Violated check_2c2158b685c1_17 e :=
  conflict_iff _ _
example : tests check_2c2158b685c1_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文节选
第三十六条（节选）　对监督检查中发现的问题或者评估不合格的，应当及时纠正并予以处理。
分句条件义务
-/
def check_4d444733aee1_36 : Branch := ⟨.d, "对监督检查中发现的问题或者评估不合格的", "", "及时纠正并予以处理", ""⟩
theorem rule_4d444733aee1_36 (e) :
    evaluate check_4d444733aee1_36 e = .opposed ↔ Violated check_4d444733aee1_36 e :=
  conflict_iff _ _
example : tests check_4d444733aee1_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文节选
第九条（节选）　市人民政府及各部门、各单位在接受预算审查监督时，应当予以配合，并提供必要的条件和资料。
条件下的两项义务
-/
def check_335eeeeaddca_9 : Branch := ⟨.dd, "市人民政府及各部门、各单位在接受预算审查监督时", "", "予以配合", "提供必要的条件和资料"⟩
theorem rule_335eeeeaddca_9 (e) :
    evaluate check_335eeeeaddca_9 e = .opposed ↔ Violated check_335eeeeaddca_9 e :=
  conflict_iff _ _
example : tests check_335eeeeaddca_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文节选
第三十九条（节选）　市审计机关在研究提出年度预算、决算审计监督重点项目时，应当征求财政经济委员会、预算工作委员会的意见，并将确定的审计项目计划报送财政经济委员会、预算工作委员会。
条件下的两项义务
-/
def check_335eeeeaddca_39 : Branch := ⟨.dd, "市审计机关在研究提出年度预算、决算审计监督重点项目时", "", "征求财政经济委员会、预算工作委员会的意见", "将确定的审计项目计划报送财政经济委员会、预算工作委员会"⟩
theorem rule_335eeeeaddca_39 (e) :
    evaluate check_335eeeeaddca_39 e = .opposed ↔ Violated check_335eeeeaddca_39 e :=
  conflict_iff _ _
example : tests check_335eeeeaddca_39 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武汉市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128057bb8471f
原文节选
第十四条（节选）　发现涉嫌职务犯罪的，应当及时移送检察机关；
分句条件义务
-/
def check_2017ff9a155f_14 : Branch := ⟨.d, "发现涉嫌职务犯罪的", "", "及时移送检察机关", ""⟩
theorem rule_2017ff9a155f_14 (e) :
    evaluate check_2017ff9a155f_14 e = .opposed ↔ Violated check_2017ff9a155f_14 e :=
  conflict_iff _ _
example : tests check_2017ff9a155f_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
