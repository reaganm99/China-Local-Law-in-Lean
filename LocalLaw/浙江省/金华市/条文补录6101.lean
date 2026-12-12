import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
原文节选
第十二条（节选）　公民应当自觉遵守下列社区文明行为规范：（一）邻里之间团结友爱，和睦相处，依法、友善处理矛盾纠纷；（二）按规定准确分类投放生活垃圾；
列举前两项分别核对
-/
def check_801df106f9dd_12 : Rule :=
  ⟨"公民应当自觉遵守下列社区文明行为规范", .must, "邻里之间团结友爱，和睦相处，依法、友善处理矛盾纠纷", "按规定准确分类投放生活垃圾"⟩
theorem rule_801df106f9dd_12 (e : Evidence) (i : Position) :
    review check_801df106f9dd_12 e i = .fulfilled ↔
    e.applies check_801df106f9dd_12 i (words check_801df106f9dd_12 i) = .yes ∧
    e.fact check_801df106f9dd_12 i (words check_801df106f9dd_12 i) = .yes :=
  positive_iff check_801df106f9dd_12 e i
example : tests check_801df106f9dd_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文节选
第二十八条（节选）　物业服务人应当按照物业服务合同约定提供服务，并履行下列义务：（一）及时向业主、非业主物业使用人告知安全、合理使用物业的注意事项；（二）定期听取业主的意见和建议，接受业主监督，改进和完善服务；
列举前两项归类核对
-/
def check_9d30557dfcb1_28 : Rule :=
  ⟨"物业服务人应当按照物业服务合同约定提供服务，并履行下列义务", .member, "及时向业主、非业主物业使用人告知安全、合理使用物业的注意事项", "定期听取业主的意见和建议，接受业主监督，改进和完善服务"⟩
theorem rule_9d30557dfcb1_28 (e : Evidence) (i : Position) :
    review check_9d30557dfcb1_28 e i = .listed ↔
    e.applies check_9d30557dfcb1_28 i (words check_9d30557dfcb1_28 i) = .yes ∧
    e.fact check_9d30557dfcb1_28 i (words check_9d30557dfcb1_28 i) = .yes :=
  positive_iff check_9d30557dfcb1_28 e i
example : tests check_9d30557dfcb1_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文节选
第三十条（节选）　物业服务人应当公开并及时更新下列有关信息：（一）物业服务人的基本情况、负责人及其联系方式、服务内容和标准、收费项目和标准、物业服务投诉电话等；（二）每季度公共水电费用分摊情况、受委托管理的物业经营性收益收支与物业维修资金使用情况；
列举前两项分别核对
-/
def check_9d30557dfcb1_30 : Rule :=
  ⟨"物业服务人应当公开并及时更新下列有关信息", .must, "物业服务人的基本情况、负责人及其联系方式、服务内容和标准、收费项目和标准、物业服务投诉电话等", "每季度公共水电费用分摊情况、受委托管理的物业经营性收益收支与物业维修资金使用情况"⟩
theorem rule_9d30557dfcb1_30 (e : Evidence) (i : Position) :
    review check_9d30557dfcb1_30 e i = .fulfilled ↔
    e.applies check_9d30557dfcb1_30 i (words check_9d30557dfcb1_30 i) = .yes ∧
    e.fact check_9d30557dfcb1_30 i (words check_9d30557dfcb1_30 i) = .yes :=
  positive_iff check_9d30557dfcb1_30 e i
example : tests check_9d30557dfcb1_30 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
