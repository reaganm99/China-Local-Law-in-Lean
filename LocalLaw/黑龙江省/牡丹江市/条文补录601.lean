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

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第十五条（节选）　常务委员会举行会议时，常务委员会组成人员应当出席会议；
分句条件义务
-/
def check_10f051256158_15 : Branch := ⟨.d, "常务委员会举行会议时", "常务委员会组成人员", "出席会议", ""⟩
theorem rule_10f051256158_15 (e) :
    evaluate check_10f051256158_15 e = .opposed ↔ Violated check_10f051256158_15 e :=
  conflict_iff _ _
example : tests check_10f051256158_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第十八条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
分句条件义务
-/
def check_10f051256158_18 : Branch := ⟨.d, "不列入常务委员会会议议程的", "", "向常务委员会会议报告或者向提案人说明", ""⟩
theorem rule_10f051256158_18 (e) :
    evaluate check_10f051256158_18 e = .opposed ↔ Violated check_10f051256158_18 e :=
  conflict_iff _ _
example : tests check_10f051256158_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第三十六条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复；
分句条件义务
-/
def check_10f051256158_36 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关的负责人到会答复", ""⟩
theorem rule_10f051256158_36 (e) :
    evaluate check_10f051256158_36 e = .opposed ↔ Violated check_10f051256158_36 e :=
  conflict_iff _ _
example : tests check_10f051256158_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第五十四条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复；
分句条件义务
-/
def check_4644d65bf309_54 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关的负责人到会答复", ""⟩
theorem rule_4644d65bf309_54 (e) :
    evaluate check_4644d65bf309_54 e = .opposed ↔ Violated check_4644d65bf309_54 e :=
  conflict_iff _ _
example : tests check_4644d65bf309_54 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《牡丹江市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438f633868e2
原文节选
第二十八条（节选）　为保证管线安全使用需要修剪树木时，应当在城市绿化行政主管部门指导下，按照兼顾管线安全使用和树木正常生长的原则进行修剪。
分句条件义务
-/
def check_cbc12a4c2d66_28 : Branch := ⟨.d, "为保证管线安全使用需要修剪树木时", "", "在城市绿化行政主管部门指导下，按照兼顾管线安全使用和树木正常生长的原则进行修剪", ""⟩
theorem rule_cbc12a4c2d66_28 (e) :
    evaluate check_cbc12a4c2d66_28 e = .opposed ↔ Violated check_cbc12a4c2d66_28 e :=
  conflict_iff _ _
example : tests check_cbc12a4c2d66_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《牡丹江市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
原文节选
第十五条（节选）　任何单位和个人不得擅自迁移、拆除不可移动红色文化遗存，不得污损、破坏不可移动红色文化遗存及其附属设施和保护标志。
两项禁止
-/
def check_a2f0d393d55a_15 : Branch := ⟨.bb, "", "任何单位和个人", "擅自迁移、拆除不可移动红色文化遗存", "污损、破坏不可移动红色文化遗存及其附属设施和保护标志"⟩
theorem rule_a2f0d393d55a_15 (e) :
    evaluate check_a2f0d393d55a_15 e = .opposed ↔ Violated check_a2f0d393d55a_15 e :=
  conflict_iff _ _
example : tests check_a2f0d393d55a_15 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《牡丹江市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
原文节选
第二十四条（节选）　发生突发事件造成或者可能造成不可移动红色文化遗存重大损失时，保护责任人应当立即采取救护措施，并及时向所在地人民政府报告。
条件下的两项义务
-/
def check_a2f0d393d55a_24 : Branch := ⟨.dd, "发生突发事件造成或者可能造成不可移动红色文化遗存重大损失时", "保护责任人", "立即采取救护措施", "及时向所在地人民政府报告"⟩
theorem rule_a2f0d393d55a_24 (e) :
    evaluate check_a2f0d393d55a_24 e = .opposed ↔ Violated check_a2f0d393d55a_24 e :=
  conflict_iff _ _
example : tests check_a2f0d393d55a_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《牡丹江市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438e0e3b68cf
原文节选
第十六条（节选）　餐厨废弃物收运、处置企业擅自停业、歇业的，市人民政府环境卫生主管部门应当依法采取有效措施督促其履行义务；
分句条件义务
-/
def check_124fd57301a6_16 : Branch := ⟨.d, "餐厨废弃物收运、处置企业擅自停业、歇业的", "市人民政府环境卫生主管部门", "依法采取有效措施督促其履行义务", ""⟩
theorem rule_124fd57301a6_16 (e) :
    evaluate check_124fd57301a6_16 e = .opposed ↔ Violated check_124fd57301a6_16 e :=
  conflict_iff _ _
example : tests check_124fd57301a6_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《镜泊湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9b058fd4e1b
原文节选
第三十条（节选）　对实名举报、投诉的，应当反馈处理结果。
分句条件义务
-/
def check_7621443fc67e_30 : Branch := ⟨.d, "对实名举报、投诉的", "", "反馈处理结果", ""⟩
theorem rule_7621443fc67e_30 (e) :
    evaluate check_7621443fc67e_30 e = .opposed ↔ Violated check_7621443fc67e_30 e :=
  conflict_iff _ _
example : tests check_7621443fc67e_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
