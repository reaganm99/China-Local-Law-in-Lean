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

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第六条（节选）　开发建设单位未按规定配套建设、移交中小学校幼儿园的，自然资源和规划、住房和城乡建设等部门应当将其纳入社会信用信息平台，记入企业信用档案。
分句条件义务
-/
def check_8fee1b776d0f_6 : Branch := ⟨.d, "开发建设单位未按规定配套建设、移交中小学校幼儿园的", "自然资源和规划、住房和城乡建设等部门", "将其纳入社会信用信息平台，记入企业信用档案", ""⟩
theorem rule_8fee1b776d0f_6 (e) :
    evaluate check_8fee1b776d0f_6 e = .opposed ↔ Violated check_8fee1b776d0f_6 e :=
  conflict_iff _ _
example : tests check_8fee1b776d0f_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第二十五条（节选）　新建公办学校在规划、建设体育设施时，应当在满足教学需求的前提下，使体育设施与教学、生活区域相对隔离。
分句条件义务
-/
def check_1191758c33a3_25 : Branch := ⟨.d, "新建公办学校在规划、建设体育设施时", "", "在满足教学需求的前提下，使体育设施与教学、生活区域相对隔离", ""⟩
theorem rule_1191758c33a3_25 (e) :
    evaluate check_1191758c33a3_25 e = .opposed ↔ Violated check_1191758c33a3_25 e :=
  conflict_iff _ _
example : tests check_1191758c33a3_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文节选
第二十六条（节选）　停留时间预计超出一个月的，应当到停留地县级公安机关办理犬只临时登记。
分句条件义务
-/
def check_6bfb76cfe082_26 : Branch := ⟨.d, "停留时间预计超出一个月的", "", "到停留地县级公安机关办理犬只临时登记", ""⟩
theorem rule_6bfb76cfe082_26 (e) :
    evaluate check_6bfb76cfe082_26 e = .opposed ↔ Violated check_6bfb76cfe082_26 e :=
  conflict_iff _ _
example : tests check_6bfb76cfe082_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文节选
第二十七条（节选）　继续养犬的，应当在养犬登记证注明的有效期届满前三十日内，携带犬只和养犬登记证、免疫证明到县级公安机关办理年检手续。
分句条件义务
-/
def check_6bfb76cfe082_27 : Branch := ⟨.d, "继续养犬的", "", "在养犬登记证注明的有效期届满前三十日内，携带犬只和养犬登记证、免疫证明到县级公安机关办理年检手续", ""⟩
theorem rule_6bfb76cfe082_27 (e) :
    evaluate check_6bfb76cfe082_27 e = .opposed ↔ Violated check_6bfb76cfe082_27 e :=
  conflict_iff _ _
example : tests check_6bfb76cfe082_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文节选
第三十六条（节选）　判定为犬狂犬病兴奋期有伤人倾向的，应当立即捕杀。
分句条件义务
-/
def check_6bfb76cfe082_36 : Branch := ⟨.d, "判定为犬狂犬病兴奋期有伤人倾向的", "", "立即捕杀", ""⟩
theorem rule_6bfb76cfe082_36 (e) :
    evaluate check_6bfb76cfe082_36 e = .opposed ↔ Violated check_6bfb76cfe082_36 e :=
  conflict_iff _ _
example : tests check_6bfb76cfe082_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第十条（节选）　城市公共汽车客运服务设施用地符合国家《划拨用地目录》的，应当以划拨方式供地；
分句条件义务
-/
def check_5d78b5f33c4b_10 : Branch := ⟨.d, "城市公共汽车客运服务设施用地符合国家《划拨用地目录》的", "", "以划拨方式供地", ""⟩
theorem rule_5d78b5f33c4b_10 (e) :
    evaluate check_5d78b5f33c4b_10 e = .opposed ↔ Violated check_5d78b5f33c4b_10 e :=
  conflict_iff _ _
example : tests check_5d78b5f33c4b_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第二十六条（节选）　发生破损、污损的，应当及时修复；
分句条件义务
-/
def check_85481e54e05b_26 : Branch := ⟨.d, "发生破损、污损的", "", "及时修复", ""⟩
theorem rule_85481e54e05b_26 (e) :
    evaluate check_85481e54e05b_26 e = .opposed ↔ Violated check_85481e54e05b_26 e :=
  conflict_iff _ _
example : tests check_85481e54e05b_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第十五条（节选）　未取得排污许可证的，不得向大气排放污染物。
分句条件禁止
-/
def check_a1c784951de7_15 : Branch := ⟨.b, "未取得排污许可证的", "", "向大气排放污染物", ""⟩
theorem rule_a1c784951de7_15 (e) :
    evaluate check_a1c784951de7_15 e = .opposed ↔ Violated check_a1c784951de7_15 e :=
  conflict_iff _ _
example : tests check_a1c784951de7_15 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第二十五条（节选）　不符合大气污染防治标准或者要求的，不得生产、进口、销售或者使用。
分句条件禁止
-/
def check_a1c784951de7_25 : Branch := ⟨.b, "不符合大气污染防治标准或者要求的", "", "生产、进口、销售或者使用", ""⟩
theorem rule_a1c784951de7_25 (e) :
    evaluate check_a1c784951de7_25 e = .opposed ↔ Violated check_a1c784951de7_25 e :=
  conflict_iff _ _
example : tests check_a1c784951de7_25 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第二十六条（节选）　不能密闭的，应当设置不低于堆放物高度的严密围挡，并采取有效覆盖措施防治扬尘污染。
条件下的两项义务
-/
def check_a1c784951de7_26 : Branch := ⟨.dd, "不能密闭的", "", "设置不低于堆放物高度的严密围挡", "采取有效覆盖措施防治扬尘污染"⟩
theorem rule_a1c784951de7_26 (e) :
    evaluate check_a1c784951de7_26 e = .opposed ↔ Violated check_a1c784951de7_26 e :=
  conflict_iff _ _
example : tests check_a1c784951de7_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第十七条（节选）　未经许可，任何单位和个人不得经营快递业务。
分句条件禁止
-/
def check_21a3c99fbc5d_17 : Branch := ⟨.b, "未经许可", "任何单位和个人", "经营快递业务", ""⟩
theorem rule_21a3c99fbc5d_17 (e) :
    evaluate check_21a3c99fbc5d_17 e = .opposed ↔ Violated check_21a3c99fbc5d_17 e :=
  conflict_iff _ _
example : tests check_21a3c99fbc5d_17 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第二十六条（节选）　寄件人交寄贵重物品的，应当事先声明；
分句条件义务
-/
def check_21a3c99fbc5d_26 : Branch := ⟨.d, "寄件人交寄贵重物品的", "", "事先声明", ""⟩
theorem rule_21a3c99fbc5d_26 (e) :
    evaluate check_21a3c99fbc5d_26 e = .opposed ↔ Violated check_21a3c99fbc5d_26 e :=
  conflict_iff _ _
example : tests check_21a3c99fbc5d_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第二十八条（节选）　对于不能上门投递或者上门投递需要另行加收费用的，应当在揽收时事先告知寄件人或者与寄件人达成加收费用协议。
分句条件义务
-/
def check_21a3c99fbc5d_28 : Branch := ⟨.d, "对于不能上门投递或者上门投递需要另行加收费用的", "", "在揽收时事先告知寄件人或者与寄件人达成加收费用协议", ""⟩
theorem rule_21a3c99fbc5d_28 (e) :
    evaluate check_21a3c99fbc5d_28 e = .opposed ↔ Violated check_21a3c99fbc5d_28 e :=
  conflict_iff _ _
example : tests check_21a3c99fbc5d_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第三十五条（节选）　经营快递业务的企业为电子商务平台内经营者提供快递服务的，电子商务平台经营者应当为其提供必要的信息，不得利用服务协议、交易规则以及技术等手段进行不合理限制或者附加不合理条件。
条件下的义务与禁止
-/
def check_21a3c99fbc5d_35 : Branch := ⟨.db, "经营快递业务的企业为电子商务平台内经营者提供快递服务的", "电子商务平台经营者", "为其提供必要的信息", "利用服务协议、交易规则以及技术等手段进行不合理限制或者附加不合理条件"⟩
theorem rule_21a3c99fbc5d_35 (e) :
    evaluate check_21a3c99fbc5d_35 e = .opposed ↔ Violated check_21a3c99fbc5d_35 e :=
  conflict_iff _ _
example : tests check_21a3c99fbc5d_35 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第四十条（节选）　使用统一的商标、字号或者快递运单经营快递业务的，商标、字号或者快递运单所属企业应当对使用其商标、字号或者快递运单的企业的安全保障实行统一管理，监督使用其商标、字号或者快递运单的企业执行安全管理制度。
分句条件义务
-/
def check_21a3c99fbc5d_40 : Branch := ⟨.d, "使用统一的商标、字号或者快递运单经营快递业务的", "商标、字号或者快递运单所属企业", "对使用其商标、字号或者快递运单的企业的安全保障实行统一管理，监督使用其商标、字号或者快递运单的企业执行安全管理制度", ""⟩
theorem rule_21a3c99fbc5d_40 (e) :
    evaluate check_21a3c99fbc5d_40 e = .opposed ↔ Violated check_21a3c99fbc5d_40 e :=
  conflict_iff _ _
example : tests check_21a3c99fbc5d_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《保定市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600
原文节选
第二十一条（节选）　不能按期办结的，应当说明理由并报告阶段性工作情况。
分句条件义务
-/
def check_4ef4e43f5313_21 : Branch := ⟨.d, "不能按期办结的", "", "说明理由并报告阶段性工作情况", ""⟩
theorem rule_4ef4e43f5313_21 (e) :
    evaluate check_4ef4e43f5313_21 e = .opposed ↔ Violated check_4ef4e43f5313_21 e :=
  conflict_iff _ _
example : tests check_4ef4e43f5313_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文节选
第三十二条（节选）　不实行分餐制的，应当提供公勺公筷。
分句条件义务
-/
def check_2d968b67fcb9_32 : Branch := ⟨.d, "不实行分餐制的", "", "提供公勺公筷", ""⟩
theorem rule_2d968b67fcb9_32 (e) :
    evaluate check_2d968b67fcb9_32 e = .opposed ↔ Violated check_2d968b67fcb9_32 e :=
  conflict_iff _ _
example : tests check_2d968b67fcb9_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《保定市白石山景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb4102cd5467
原文节选
第二十一条（节选）　在白石山景区从事导游工作的，应当按照规定取得导游证件，文明服务。
分句条件义务
-/
def check_0fd1376cb0b7_21 : Branch := ⟨.d, "在白石山景区从事导游工作的", "", "按照规定取得导游证件，文明服务", ""⟩
theorem rule_0fd1376cb0b7_21 (e) :
    evaluate check_0fd1376cb0b7_21 e = .opposed ↔ Violated check_0fd1376cb0b7_21 e :=
  conflict_iff _ _
example : tests check_0fd1376cb0b7_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《保定市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117cee767d5e
原文节选
第十二条（节选）　发展改革、工业和信息化、人力资源和社会保障、自然资源和规划、科技等有关部门在制定产业发展规划、产业激励政策时，应当将促进企业参与职业教育产教融合、培养高素质技术技能人才作为重要内容，加强指导、支持和服务。
分句条件义务
-/
def check_47a37fefe171_12 : Branch := ⟨.d, "发展改革、工业和信息化、人力资源和社会保障、自然资源和规划、科技等有关部门在制定产业发展规划、产业激励政策时", "", "将促进企业参与职业教育产教融合、培养高素质技术技能人才作为重要内容，加强指导、支持和服务", ""⟩
theorem rule_47a37fefe171_12 (e) :
    evaluate check_47a37fefe171_12 e = .opposed ↔ Violated check_47a37fefe171_12 e :=
  conflict_iff _ _
example : tests check_47a37fefe171_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
