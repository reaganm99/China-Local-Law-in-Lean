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

/- 《铜川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266
原文节选
第十条（节选）　单位和个人不得乱倒垃圾、污水、粪便，不得乱弃动物尸体。
两项禁止
-/
def check_f20c5e627f87_10 : Branch := ⟨.bb, "", "单位和个人", "乱倒垃圾、污水、粪便", "乱弃动物尸体"⟩
theorem rule_f20c5e627f87_10 (e) :
    evaluate check_f20c5e627f87_10 e = .opposed ↔ Violated check_f20c5e627f87_10 e :=
  conflict_iff _ _
example : tests check_f20c5e627f87_10 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《铜川市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348e3feb67dab
原文节选
第十三条（节选）　建设单位在施工期间损害防洪工程、观测、管理等设施的，应当负责修复；
分句条件义务
-/
def check_a8855950f0cf_13 : Branch := ⟨.d, "建设单位在施工期间损害防洪工程、观测、管理等设施的", "", "负责修复", ""⟩
theorem rule_a8855950f0cf_13 (e) :
    evaluate check_a8855950f0cf_13 e = .opposed ↔ Violated check_a8855950f0cf_13 e :=
  conflict_iff _ _
example : tests check_a8855950f0cf_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《铜川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6478bd34be9
原文节选
第十六条（节选）　建设项目竣工后，建设单位应当将海绵城市设施纳入建设项目工程质量验收范围，并统一进行联合验收。
条件下的两项义务
-/
def check_68bf4bd9a833_16 : Branch := ⟨.dd, "建设项目竣工后", "建设单位", "将海绵城市设施纳入建设项目工程质量验收范围", "统一进行联合验收"⟩
theorem rule_68bf4bd9a833_16 (e) :
    evaluate check_68bf4bd9a833_16 e = .opposed ↔ Violated check_68bf4bd9a833_16 e :=
  conflict_iff _ _
example : tests check_68bf4bd9a833_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第二十一条（节选）　确需关闭、闲置或者拆除的，应当经所在地环境卫生主管部门商市、县（区）生态环境主管部门同意后核准，并采取防止污染环境的措施。
条件下的两项义务
-/
def check_b3e9e3a88205_21 : Branch := ⟨.dd, "确需关闭、闲置或者拆除的", "", "经所在地环境卫生主管部门商市、县（区）生态环境主管部门同意后核准", "采取防止污染环境的措施"⟩
theorem rule_b3e9e3a88205_21 (e) :
    evaluate check_b3e9e3a88205_21 e = .opposed ↔ Violated check_b3e9e3a88205_21 e :=
  conflict_iff _ _
example : tests check_b3e9e3a88205_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第四十九条（节选）　对实名举报的，应当反馈处理结果等情况。
分句条件义务
-/
def check_b3e9e3a88205_49 : Branch := ⟨.d, "对实名举报的", "", "反馈处理结果等情况", ""⟩
theorem rule_b3e9e3a88205_49 (e) :
    evaluate check_b3e9e3a88205_49 e = .opposed ↔ Violated check_b3e9e3a88205_49 e :=
  conflict_iff _ _
example : tests check_b3e9e3a88205_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
