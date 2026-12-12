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

/- 《阳江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144
原文节选
第十条（节选）　因国家利益、社会公共利益等确需改变政策承诺、合同约定的，应当依照法定权限和程序进行，并对市场主体因此受到的损失依法予以公平、合理、及时的补偿。
条件下的两项义务
-/
def check_04431e27f7f3_10 : Branch := ⟨.dd, "因国家利益、社会公共利益等确需改变政策承诺、合同约定的", "", "依照法定权限和程序进行", "对市场主体因此受到的损失依法予以公平、合理、及时的补偿"⟩
theorem rule_04431e27f7f3_10 (e) :
    evaluate check_04431e27f7f3_10 e = .opposed ↔ Violated check_04431e27f7f3_10 e :=
  conflict_iff _ _
example : tests check_04431e27f7f3_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阳江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144
原文节选
第二十四条（节选）　逾期未补齐的，应当终止办理并通知申请人。
分句条件义务
-/
def check_04431e27f7f3_24 : Branch := ⟨.d, "逾期未补齐的", "", "终止办理并通知申请人", ""⟩
theorem rule_04431e27f7f3_24 (e) :
    evaluate check_04431e27f7f3_24 e = .opposed ↔ Violated check_04431e27f7f3_24 e :=
  conflict_iff _ _
example : tests check_04431e27f7f3_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阳江市公园绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2f8b9d85f37
原文节选
第十四条（节选）　新建、改建、扩建公园绿地项目竣工后，建设单位应当及时组织验收，并通知项目所在地的城市绿化主管部门；
条件下的两项义务
-/
def check_556298360920_14 : Branch := ⟨.dd, "新建、改建、扩建公园绿地项目竣工后", "建设单位", "及时组织验收", "通知项目所在地的城市绿化主管部门"⟩
theorem rule_556298360920_14 (e) :
    evaluate check_556298360920_14 e = .opposed ↔ Violated check_556298360920_14 e :=
  conflict_iff _ _
example : tests check_556298360920_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阳江市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f2bd3a1f0e1d
原文节选
第十三条（节选）　发现违反上述规定的，任何单位和个人应当及时向村民委员会报告或者向镇人民政府、街道办事处报告；
分句条件义务
-/
def check_aa080c3b1eb4_13 : Branch := ⟨.d, "发现违反上述规定的", "任何单位和个人", "及时向村民委员会报告或者向镇人民政府、街道办事处报告", ""⟩
theorem rule_aa080c3b1eb4_13 (e) :
    evaluate check_aa080c3b1eb4_13 e = .opposed ↔ Violated check_aa080c3b1eb4_13 e :=
  conflict_iff _ _
example : tests check_aa080c3b1eb4_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第二十条（节选）　拟设定行政许可、行政处罚、行政强制以及涉及社会公众切身利益等内容的，应当通过论证会、听证会等形式公开听取意见，并向制定机关作出书面说明。
条件下的两项义务
-/
def check_39c4f781ddd1_20 : Branch := ⟨.dd, "拟设定行政许可、行政处罚、行政强制以及涉及社会公众切身利益等内容的", "", "通过论证会、听证会等形式公开听取意见", "向制定机关作出书面说明"⟩
theorem rule_39c4f781ddd1_20 (e) :
    evaluate check_39c4f781ddd1_20 e = .opposed ↔ Violated check_39c4f781ddd1_20 e :=
  conflict_iff _ _
example : tests check_39c4f781ddd1_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阳江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e76c02800f8
原文节选
第二十一条（节选）　不能密闭的，应当设置不低于堆放物高度的严密围挡，并采取有效覆盖、喷淋等措施防治扬尘污染。
条件下的两项义务
-/
def check_d72094e7abe1_21 : Branch := ⟨.dd, "不能密闭的", "", "设置不低于堆放物高度的严密围挡", "采取有效覆盖、喷淋等措施防治扬尘污染"⟩
theorem rule_d72094e7abe1_21 (e) :
    evaluate check_d72094e7abe1_21 e = .opposed ↔ Violated check_d72094e7abe1_21 e :=
  conflict_iff _ _
example : tests check_d72094e7abe1_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阳江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186df4d51457c2e
原文节选
第十三条（节选）　通过没有交通信号的交叉路口、行经人行横道时，应当主动礼让行人；
分句条件义务
-/
def check_f9df0532b0de_13 : Branch := ⟨.d, "通过没有交通信号的交叉路口、行经人行横道时", "", "主动礼让行人", ""⟩
theorem rule_f9df0532b0de_13 (e) :
    evaluate check_f9df0532b0de_13 e = .opposed ↔ Violated check_f9df0532b0de_13 e :=
  conflict_iff _ _
example : tests check_f9df0532b0de_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阳江市春砂仁保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b5f7ea56951
原文节选
第十五条（节选）　地理标志专用标志合法使用人不得在地理标志产品产地范围外生产的产品上使用地理标志专用标志，不得在保护公告的产品品种以外的产品品种上使用地理标志专用标志。
两项禁止
-/
def check_d2e7cee29fa4_15 : Branch := ⟨.bb, "", "地理标志专用标志合法使用人", "在地理标志产品产地范围外生产的产品上使用地理标志专用标志", "在保护公告的产品品种以外的产品品种上使用地理标志专用标志"⟩
theorem rule_d2e7cee29fa4_15 (e) :
    evaluate check_d2e7cee29fa4_15 e = .opposed ↔ Violated check_d2e7cee29fa4_15 e :=
  conflict_iff _ _
example : tests check_d2e7cee29fa4_15 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《阳江市漠阳江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9212f8b6946
原文节选
第十二条（节选）　改建建设项目的，不得增加排污量。
分句条件禁止
-/
def check_324fa73f4996_12 : Branch := ⟨.b, "改建建设项目的", "", "增加排污量", ""⟩
theorem rule_324fa73f4996_12 (e) :
    evaluate check_324fa73f4996_12 e = .opposed ↔ Violated check_324fa73f4996_12 e :=
  conflict_iff _ _
example : tests check_324fa73f4996_12 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阳江市漠阳江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9212f8b6946
原文节选
第二十六条（节选）　不能就近运至无害化处理设施处理的，应当纳入农村生活垃圾收运处理系统。
分句条件义务
-/
def check_324fa73f4996_26 : Branch := ⟨.d, "不能就近运至无害化处理设施处理的", "", "纳入农村生活垃圾收运处理系统", ""⟩
theorem rule_324fa73f4996_26 (e) :
    evaluate check_324fa73f4996_26 e = .opposed ↔ Violated check_324fa73f4996_26 e :=
  conflict_iff _ _
example : tests check_324fa73f4996_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阳江市漠阳江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9212f8b6946
原文节选
第三十六条（节选）　县级行政区域交接断面水质发生异常时，相关县级人民政府生态环境主管部门应当及时互相通报，并将处理结果向市人民政府报告。
条件下的两项义务
-/
def check_324fa73f4996_36 : Branch := ⟨.dd, "县级行政区域交接断面水质发生异常时", "相关县级人民政府生态环境主管部门", "及时互相通报", "将处理结果向市人民政府报告"⟩
theorem rule_324fa73f4996_36 (e) :
    evaluate check_324fa73f4996_36 e = .opposed ↔ Violated check_324fa73f4996_36 e :=
  conflict_iff _ _
example : tests check_324fa73f4996_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《阳江市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a772eaf7e0a43
原文节选
第二十条（节选）　采取公司与农户合作模式进行养殖的，公司应当对农户进行环境污染防治技术指导和政策宣传，协助农户对畜禽养殖废弃物进行资源化利用和无害化处理。
分句条件义务
-/
def check_7819ce498627_20 : Branch := ⟨.d, "采取公司与农户合作模式进行养殖的", "公司", "对农户进行环境污染防治技术指导和政策宣传，协助农户对畜禽养殖废弃物进行资源化利用和无害化处理", ""⟩
theorem rule_7819ce498627_20 (e) :
    evaluate check_7819ce498627_20 e = .opposed ↔ Violated check_7819ce498627_20 e :=
  conflict_iff _ _
example : tests check_7819ce498627_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
