import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《东营市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe
原文节选
第七条（节选）　公民应当自觉遵守公共秩序，维护公共环境卫生，爱护公共设施，并遵守下列公共场所文明行为规范：（一）衣着得体，举止文明，使用礼貌用语，轻声接打电话，不大声喧哗，不争吵谩骂；（二）等候服务时依次排队，使用电梯时先下后上，乘坐自动扶梯依次有序，上下楼梯时靠右侧行走；
按引导语核对前两项义务
-/
def check_e77ecc27275b_7 : Rule :=
  ⟨"公民应当自觉遵守公共秩序，维护公共环境卫生，爱护公共设施，并遵守下列公共场所文明行为规范", .must, "衣着得体，举止文明，使用礼貌用语，轻声接打电话，不大声喧哗，不争吵谩骂", "等候服务时依次排队，使用电梯时先下后上，乘坐自动扶梯依次有序，上下楼梯时靠右侧行走"⟩
theorem rule_e77ecc27275b_7 (e : Evidence) (i : Position) :
    review check_e77ecc27275b_7 e i = .fulfilled ↔
    e.applies check_e77ecc27275b_7 i (words check_e77ecc27275b_7 i) = .yes ∧
    e.fact check_e77ecc27275b_7 i (words check_e77ecc27275b_7 i) = .yes :=
  positive_iff check_e77ecc27275b_7 e i
example : tests check_e77ecc27275b_7 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第三十条（节选）　休闲船舶航行、停泊和作业，应当遵守下列安全规定：（一）在公布的海上休闲活动区域内活动；（二）在经验收（检验）合格的码头、停泊点或者浮动设施上下乘客；
按引导语核对前两项义务
-/
def check_2e3bed6c48d0_30 : Rule :=
  ⟨"休闲船舶航行、停泊和作业，应当遵守下列安全规定", .must, "在公布的海上休闲活动区域内活动", "在经验收（检验）合格的码头、停泊点或者浮动设施上下乘客"⟩
theorem rule_2e3bed6c48d0_30 (e : Evidence) (i : Position) :
    review check_2e3bed6c48d0_30 e i = .fulfilled ↔
    e.applies check_2e3bed6c48d0_30 i (words check_2e3bed6c48d0_30 i) = .yes ∧
    e.fact check_2e3bed6c48d0_30 i (words check_2e3bed6c48d0_30 i) = .yes :=
  positive_iff check_2e3bed6c48d0_30 e i
example : tests check_2e3bed6c48d0_30 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第五十三条（节选）　本条例中下列用语的含义是：（一）船舶，是指各类排水或者非排水的船、艇、筏、水上飞行器、潜水器、移动式平台以及其他移动式装置。（二）海上设施，是指水上水下各种固定或者浮动建筑、装置和固定平台，不包括码头、防波堤等港口设施。
按引导语核对前两项的归属
-/
def check_2e3bed6c48d0_53 : Rule :=
  ⟨"本条例中下列用语的含义是", .member, "船舶，是指各类排水或者非排水的船、艇、筏、水上飞行器、潜水器、移动式平台以及其他移动式装置", "海上设施，是指水上水下各种固定或者浮动建筑、装置和固定平台，不包括码头、防波堤等港口设施"⟩
theorem rule_2e3bed6c48d0_53 (e : Evidence) (i : Position) :
    review check_2e3bed6c48d0_53 e i = .listed ↔
    e.applies check_2e3bed6c48d0_53 i (words check_2e3bed6c48d0_53 i) = .yes ∧
    e.fact check_2e3bed6c48d0_53 i (words check_2e3bed6c48d0_53 i) = .yes :=
  positive_iff check_2e3bed6c48d0_53 e i
example : tests check_2e3bed6c48d0_53 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文节选
第二十一条（节选）　生活垃圾收集、运输单位应当遵守下列规定：（一）配备符合要求的收集、运输车辆和作业人员，车辆应当密闭、整洁、完好、防渗漏，并清晰标示所运输生活垃圾的类别和运输单位名称。（二）按照生活垃圾类别、数量、作业时间等要求，将生活垃圾运输至符合规定的转运设施或者集中处理设施，不得混装混运，不得随意倾倒、丢弃、遗撒、滴漏，并避免交通拥堵和噪音扰民。
按引导语核对前两项的归属
-/
def check_6c99f1471f73_21 : Rule :=
  ⟨"生活垃圾收集、运输单位应当遵守下列规定", .member, "配备符合要求的收集、运输车辆和作业人员，车辆应当密闭、整洁、完好、防渗漏，并清晰标示所运输生活垃圾的类别和运输单位名称", "按照生活垃圾类别、数量、作业时间等要求，将生活垃圾运输至符合规定的转运设施或者集中处理设施，不得混装混运，不得随意倾倒、丢弃、遗撒、滴漏，并避免交通拥堵和噪音扰民"⟩
theorem rule_6c99f1471f73_21 (e : Evidence) (i : Position) :
    review check_6c99f1471f73_21 e i = .listed ↔
    e.applies check_6c99f1471f73_21 i (words check_6c99f1471f73_21 i) = .yes ∧
    e.fact check_6c99f1471f73_21 i (words check_6c99f1471f73_21 i) = .yes :=
  positive_iff check_6c99f1471f73_21 e i
example : tests check_6c99f1471f73_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
