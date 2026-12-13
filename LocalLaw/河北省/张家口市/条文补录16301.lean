import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文节选
第二十八条（节选）　物业服务人应当做好以下安全管理事项：（一）配合有关单位建设电动汽车和电动自行车充电基础设施，防止因不规范充电引发安全事故；（二）加强对小区内车辆的管理，对阻碍正常通行的各类车辆与杂物及时疏导和清理，保持地下车库清洁畅通，机动车进出停放有序；
按引导语核对前两项义务
-/
def check_6bddf5aebdfd_28 : Rule :=
  ⟨"物业服务人应当做好以下安全管理事项", .must, "配合有关单位建设电动汽车和电动自行车充电基础设施，防止因不规范充电引发安全事故", "加强对小区内车辆的管理，对阻碍正常通行的各类车辆与杂物及时疏导和清理，保持地下车库清洁畅通，机动车进出停放有序"⟩
theorem rule_6bddf5aebdfd_28 (e : Evidence) (i : Position) :
    review check_6bddf5aebdfd_28 e i = .fulfilled ↔
    e.applies check_6bddf5aebdfd_28 i (words check_6bddf5aebdfd_28 i) = .yes ∧
    e.fact check_6bddf5aebdfd_28 i (words check_6bddf5aebdfd_28 i) = .yes :=
  positive_iff check_6bddf5aebdfd_28 e i
example : tests check_6bddf5aebdfd_28 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《张家口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185764156465d6a
原文节选
第十五条（节选）　在维护社区管理秩序方面，公民应当自觉遵守下列规范：（一）邻里之间和睦相处，团结互助；（二）不损坏公用设施，不占用公共区域，不私接管线，不乱搭乱建，不乱堆乱放；
按引导语核对前两项义务
-/
def check_29ecb65061d1_15 : Rule :=
  ⟨"在维护社区管理秩序方面，公民应当自觉遵守下列规范", .must, "邻里之间和睦相处，团结互助", "不损坏公用设施，不占用公共区域，不私接管线，不乱搭乱建，不乱堆乱放"⟩
theorem rule_29ecb65061d1_15 (e : Evidence) (i : Position) :
    review check_29ecb65061d1_15 e i = .fulfilled ↔
    e.applies check_29ecb65061d1_15 i (words check_29ecb65061d1_15 i) = .yes ∧
    e.fact check_29ecb65061d1_15 i (words check_29ecb65061d1_15 i) = .yes :=
  positive_iff check_29ecb65061d1_15 e i
example : tests check_29ecb65061d1_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第二十条（节选）　物业管理区域内的以下部分属于业主共有：（一）道路、绿地，但是属于城市公共道路、城市公共绿地或者明示属于私人所有的除外；（二）占用业主共有的道路或者其他场地用于停放机动车辆的车位；
按引导语核对前两项的归属
-/
def check_499e39475d2a_20 : Rule :=
  ⟨"物业管理区域内的以下部分属于业主共有", .member, "道路、绿地，但是属于城市公共道路、城市公共绿地或者明示属于私人所有的除外", "占用业主共有的道路或者其他场地用于停放机动车辆的车位"⟩
theorem rule_499e39475d2a_20 (e : Evidence) (i : Position) :
    review check_499e39475d2a_20 e i = .listed ↔
    e.applies check_499e39475d2a_20 i (words check_499e39475d2a_20 i) = .yes ∧
    e.fact check_499e39475d2a_20 i (words check_499e39475d2a_20 i) = .yes :=
  positive_iff check_499e39475d2a_20 e i
example : tests check_499e39475d2a_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第三十一条（节选）　业主委员会由业主大会依法选举产生，履行业主大会赋予的职责，执行业主大会决定的事项，接受业主大会和业主的监督，具体职责如下：（一）召集业主大会会议，报告物业管理的实施情况，业主委员会履职情况；（二）业主大会作出决定三十日内，代表业主大会与选聘的物业服务人签订、续签或者解除物业服务合同，公开物业服务事项和物业服务费交纳标准；
按引导语核对前两项义务
-/
def check_499e39475d2a_31 : Rule :=
  ⟨"业主委员会由业主大会依法选举产生，履行业主大会赋予的职责，执行业主大会决定的事项，接受业主大会和业主的监督，具体职责如下", .must, "召集业主大会会议，报告物业管理的实施情况，业主委员会履职情况", "业主大会作出决定三十日内，代表业主大会与选聘的物业服务人签订、续签或者解除物业服务合同，公开物业服务事项和物业服务费交纳标准"⟩
theorem rule_499e39475d2a_31 (e : Evidence) (i : Position) :
    review check_499e39475d2a_31 e i = .fulfilled ↔
    e.applies check_499e39475d2a_31 i (words check_499e39475d2a_31 i) = .yes ∧
    e.fact check_499e39475d2a_31 i (words check_499e39475d2a_31 i) = .yes :=
  positive_iff check_499e39475d2a_31 e i
example : tests check_499e39475d2a_31 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
