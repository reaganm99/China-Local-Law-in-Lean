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

/- 《辽阳市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d
原文节选
第七条（节选）　有关部门接到举报后，应当及时处理，并将处理结果告知举报人。
条件下的两项义务
-/
def check_43395950b01d_7 : Branch := ⟨.dd, "有关部门接到举报后", "", "及时处理", "将处理结果告知举报人"⟩
theorem rule_43395950b01d_7 (e) :
    evaluate check_43395950b01d_7 e = .opposed ↔ Violated check_43395950b01d_7 e :=
  conflict_iff _ _
example : tests check_43395950b01d_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第三十七条（节选）　没有采纳的，应当向有关的专门委员会反馈。
分句条件义务
-/
def check_4aa6790e2e10_37 : Branch := ⟨.d, "没有采纳的", "", "向有关的专门委员会反馈", ""⟩
theorem rule_4aa6790e2e10_37 (e) :
    evaluate check_4aa6790e2e10_37 e = .opposed ↔ Violated check_4aa6790e2e10_37 e :=
  conflict_iff _ _
example : tests check_4aa6790e2e10_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第四十九条（节选）　地方性法规公布后，应当及时在市人民代表大会常务委员会会刊、网站以及《辽阳日报》上刊载，并上传至辽宁省法规规章规范性文件数据库。
条件下的两项义务
-/
def check_4aa6790e2e10_49 : Branch := ⟨.dd, "地方性法规公布后", "", "及时在市人民代表大会常务委员会会刊、网站以及《辽阳日报》上刊载", "上传至辽宁省法规规章规范性文件数据库"⟩
theorem rule_4aa6790e2e10_49 (e) :
    evaluate check_4aa6790e2e10_49 e = .opposed ↔ Violated check_4aa6790e2e10_49 e :=
  conflict_iff _ _
example : tests check_4aa6790e2e10_49 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第四十三条（节选）　已有的民房确实达到使用年限或者经鉴定为危房的，应当以维修（加固）为主；
分句条件义务
-/
def check_bfe44ea86808_43 : Branch := ⟨.d, "已有的民房确实达到使用年限或者经鉴定为危房的", "", "以维修（加固）为主", ""⟩
theorem rule_bfe44ea86808_43 (e) :
    evaluate check_bfe44ea86808_43 e = .opposed ↔ Violated check_bfe44ea86808_43 e :=
  conflict_iff _ _
example : tests check_bfe44ea86808_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第五十三条（节选）　对不属于本部门职责范围的，应当移交有关部门处理，并告知当事人。
条件下的两项义务
-/
def check_bfe44ea86808_53 : Branch := ⟨.dd, "对不属于本部门职责范围的", "", "移交有关部门处理", "告知当事人"⟩
theorem rule_bfe44ea86808_53 (e) :
    evaluate check_bfe44ea86808_53 e = .opposed ↔ Violated check_bfe44ea86808_53 e :=
  conflict_iff _ _
example : tests check_bfe44ea86808_53 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文节选
第九条（节选）　被查处的单位和个人应当予以配合，不得妨碍和阻挠。
义务与禁止
-/
def check_3e34c64940f9_9 : Branch := ⟨.db, "", "被查处的单位和个人", "予以配合", "妨碍和阻挠"⟩
theorem rule_3e34c64940f9_9 (e) :
    evaluate check_3e34c64940f9_9 e = .opposed ↔ Violated check_3e34c64940f9_9 e :=
  conflict_iff _ _
example : tests check_3e34c64940f9_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b48490083
原文节选
第十条（节选）　机动车行经人行横道时，应当减速行驶；
分句条件义务
-/
def check_94b247d91894_10 : Branch := ⟨.d, "机动车行经人行横道时", "", "减速行驶", ""⟩
theorem rule_94b247d91894_10 (e) :
    evaluate check_94b247d91894_10 e = .opposed ↔ Violated check_94b247d91894_10 e :=
  conflict_iff _ _
example : tests check_94b247d91894_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
原文节选
第二十九条（节选）　各级人民政府和有关部门应当严格规范涉及民营经济组织行政执法行为，不得干扰民营经济组织正常生产经营活动或者侵害民营经济组织合法权益。
义务与禁止
-/
def check_ff4d8589746a_29 : Branch := ⟨.db, "", "各级人民政府和有关部门", "严格规范涉及民营经济组织行政执法行为", "干扰民营经济组织正常生产经营活动或者侵害民营经济组织合法权益"⟩
theorem rule_ff4d8589746a_29 (e) :
    evaluate check_ff4d8589746a_29 e = .opposed ↔ Violated check_ff4d8589746a_29 e :=
  conflict_iff _ _
example : tests check_ff4d8589746a_29 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
原文节选
第三十二条（节选）　各级人民政府和有关部门应当履行与民营经济组织依法签订的各类合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由不履行、不完全履行或者迟延履行约定义务。
义务与禁止
-/
def check_ff4d8589746a_32 : Branch := ⟨.db, "", "各级人民政府和有关部门", "履行与民营经济组织依法签订的各类合同", "以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由不履行、不完全履行或者迟延履行约定义务"⟩
theorem rule_ff4d8589746a_32 (e) :
    evaluate check_ff4d8589746a_32 e = .opposed ↔ Violated check_ff4d8589746a_32 e :=
  conflict_iff _ _
example : tests check_ff4d8589746a_32 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
原文节选
第三十八条（节选）　民营经济组织采取欺诈等手段骗取享受本市优惠政策的，应当责令其退回已获资金，并将其违法行为记入不良信用记录。
条件下的两项义务
-/
def check_ff4d8589746a_38 : Branch := ⟨.dd, "民营经济组织采取欺诈等手段骗取享受本市优惠政策的", "", "责令其退回已获资金", "将其违法行为记入不良信用记录"⟩
theorem rule_ff4d8589746a_38 (e) :
    evaluate check_ff4d8589746a_38 e = .opposed ↔ Violated check_ff4d8589746a_38 e :=
  conflict_iff _ _
example : tests check_ff4d8589746a_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽阳市汤河水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba84de4a71056
原文节选
第十八条（节选）　发现异常情况的，应当及时向本级人民政府报告，并采取有效措施防止水源污染。
条件下的两项义务
-/
def check_474d8c5b5e06_18 : Branch := ⟨.dd, "发现异常情况的", "", "及时向本级人民政府报告", "采取有效措施防止水源污染"⟩
theorem rule_474d8c5b5e06_18 (e) :
    evaluate check_474d8c5b5e06_18 e = .opposed ↔ Violated check_474d8c5b5e06_18 e :=
  conflict_iff _ _
example : tests check_474d8c5b5e06_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽阳市汤河水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba84de4a71056
原文节选
第二十三条（节选）　生态环境部门接到报告后，应当立即报告本级人民政府，并通报有关部门。
条件下的两项义务
-/
def check_474d8c5b5e06_23 : Branch := ⟨.dd, "生态环境部门接到报告后", "", "立即报告本级人民政府", "通报有关部门"⟩
theorem rule_474d8c5b5e06_23 (e) :
    evaluate check_474d8c5b5e06_23 e = .opposed ↔ Violated check_474d8c5b5e06_23 e :=
  conflict_iff _ _
example : tests check_474d8c5b5e06_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽阳市汤河水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba84de4a71056
原文节选
第二十五条（节选）　对不属于本部门职责范围的，应当及时移交有关部门依法查处。
分句条件义务
-/
def check_474d8c5b5e06_25 : Branch := ⟨.d, "对不属于本部门职责范围的", "", "及时移交有关部门依法查处", ""⟩
theorem rule_474d8c5b5e06_25 (e) :
    evaluate check_474d8c5b5e06_25 e = .opposed ↔ Violated check_474d8c5b5e06_25 e :=
  conflict_iff _ _
example : tests check_474d8c5b5e06_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
原文节选
第十四条（节选）　确有必要关闭、闲置或者拆除的，应当经所在地的市、县级人民政府环境卫生主管部门商所在地生态环境主管部门同意后核准，并采取防止污染环境的措施。
条件下的两项义务
-/
def check_83e6d764a761_14 : Branch := ⟨.dd, "确有必要关闭、闲置或者拆除的", "", "经所在地的市、县级人民政府环境卫生主管部门商所在地生态环境主管部门同意后核准", "采取防止污染环境的措施"⟩
theorem rule_83e6d764a761_14 (e) :
    evaluate check_83e6d764a761_14 e = .opposed ↔ Violated check_83e6d764a761_14 e :=
  conflict_iff _ _
example : tests check_83e6d764a761_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
原文节选
第三十二条（节选）　生活垃圾分类处置单位发现收集、运输单位交付的生活垃圾不符合分类要求的，应当及时告知收集、运输单位改正；
分句条件义务
-/
def check_83e6d764a761_32 : Branch := ⟨.d, "生活垃圾分类处置单位发现收集、运输单位交付的生活垃圾不符合分类要求的", "", "及时告知收集、运输单位改正", ""⟩
theorem rule_83e6d764a761_32 (e) :
    evaluate check_83e6d764a761_32 e = .opposed ↔ Violated check_83e6d764a761_32 e :=
  conflict_iff _ _
example : tests check_83e6d764a761_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
