import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文节选
第十四条（节选）　个人申请养犬登记，应当向公安机关提交下列材料：（一）养犬登记申请书；（二）养犬人身份证明；
按引导语核对前两项义务
-/
def check_3d12b3eb342e_14 : Rule :=
  ⟨"个人申请养犬登记，应当向公安机关提交下列材料", .must, "养犬登记申请书", "养犬人身份证明"⟩
theorem rule_3d12b3eb342e_14 (e : Evidence) (i : Position) :
    review check_3d12b3eb342e_14 e i = .fulfilled ↔
    e.applies check_3d12b3eb342e_14 i (words check_3d12b3eb342e_14 i) = .yes ∧
    e.fact check_3d12b3eb342e_14 i (words check_3d12b3eb342e_14 i) = .yes :=
  positive_iff check_3d12b3eb342e_14 e i
example : tests check_3d12b3eb342e_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文节选
第二十六条（节选）　公安机关对养犬行为，开展下列监督管理工作：（一）开展养犬行为巡查监督；（二）受理对违反规定养犬行为的投诉和举报；
按引导语核对前两项的归属
-/
def check_3d12b3eb342e_26 : Rule :=
  ⟨"公安机关对养犬行为，开展下列监督管理工作", .member, "开展养犬行为巡查监督", "受理对违反规定养犬行为的投诉和举报"⟩
theorem rule_3d12b3eb342e_26 (e : Evidence) (i : Position) :
    review check_3d12b3eb342e_26 e i = .listed ↔
    e.applies check_3d12b3eb342e_26 i (words check_3d12b3eb342e_26 i) = .yes ∧
    e.fact check_3d12b3eb342e_26 i (words check_3d12b3eb342e_26 i) = .yes :=
  positive_iff check_3d12b3eb342e_26 e i
example : tests check_3d12b3eb342e_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
原文节选
第七条（节选）　公民应当遵守公共秩序文明行为规范：（一）在公共场所衣着整洁，举止得体，语言文明，不大声喧哗；（二）等候服务依次排队，使用电梯先出后进，使用楼梯靠右上下；
按引导语核对前两项的归属
-/
def check_4bd7faafca9d_7 : Rule :=
  ⟨"公民应当遵守公共秩序文明行为规范", .member, "在公共场所衣着整洁，举止得体，语言文明，不大声喧哗", "等候服务依次排队，使用电梯先出后进，使用楼梯靠右上下"⟩
theorem rule_4bd7faafca9d_7 (e : Evidence) (i : Position) :
    review check_4bd7faafca9d_7 e i = .listed ↔
    e.applies check_4bd7faafca9d_7 i (words check_4bd7faafca9d_7 i) = .yes ∧
    e.fact check_4bd7faafca9d_7 i (words check_4bd7faafca9d_7 i) = .yes :=
  positive_iff check_4bd7faafca9d_7 e i
example : tests check_4bd7faafca9d_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
原文节选
第八条（节选）　公民应当遵守绿色健康文明行为规范：（一）文明入厕，不随地便溺，保持公共厕所清洁卫生；（二）爱护环境和市政公共设施，不破坏花草树木、园林景观、人行步道等公物，不随地吐痰、不乱扔果皮、纸屑、烟头、口香糖等废弃物；
按引导语核对前两项的归属
-/
def check_4bd7faafca9d_8 : Rule :=
  ⟨"公民应当遵守绿色健康文明行为规范", .member, "文明入厕，不随地便溺，保持公共厕所清洁卫生", "爱护环境和市政公共设施，不破坏花草树木、园林景观、人行步道等公物，不随地吐痰、不乱扔果皮、纸屑、烟头、口香糖等废弃物"⟩
theorem rule_4bd7faafca9d_8 (e : Evidence) (i : Position) :
    review check_4bd7faafca9d_8 e i = .listed ↔
    e.applies check_4bd7faafca9d_8 i (words check_4bd7faafca9d_8 i) = .yes ∧
    e.fact check_4bd7faafca9d_8 i (words check_4bd7faafca9d_8 i) = .yes :=
  positive_iff check_4bd7faafca9d_8 e i
example : tests check_4bd7faafca9d_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文节选
第十四条（节选）　任何组织和个人，均不得从事下列活动：（一）刻划、涂污、损坏煤矿文化遗产；（二）损坏煤矿文化遗产的保护标志或者界线标志；
按引导语核对前两项禁止事项
-/
def check_734a06b70d45_14 : Rule :=
  ⟨"任何组织和个人，均不得从事下列活动", .ban, "刻划、涂污、损坏煤矿文化遗产", "损坏煤矿文化遗产的保护标志或者界线标志"⟩
theorem rule_734a06b70d45_14 (e : Evidence) (i : Position) :
    review check_734a06b70d45_14 e i = .prohibited ↔
    e.applies check_734a06b70d45_14 i (words check_734a06b70d45_14 i) = .yes ∧
    e.fact check_734a06b70d45_14 i (words check_734a06b70d45_14 i) = .yes :=
  positive_iff check_734a06b70d45_14 e i
example : tests check_734a06b70d45_14 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
