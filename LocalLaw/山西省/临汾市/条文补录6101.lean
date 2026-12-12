import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第十七条（节选）　主席团的主要职责是：（一）主持代表大会会议；（二）领导代表大会各委员会的工作；
列举前两项归类核对
-/
def check_b6a7b4277352_17 : Rule :=
  ⟨"主席团的主要职责是", .member, "主持代表大会会议", "领导代表大会各委员会的工作"⟩
theorem rule_b6a7b4277352_17 (e : Evidence) (i : Position) :
    review check_b6a7b4277352_17 e i = .listed ↔
    e.applies check_b6a7b4277352_17 i (words check_b6a7b4277352_17 i) = .yes ∧
    e.fact check_b6a7b4277352_17 i (words check_b6a7b4277352_17 i) = .yes :=
  positive_iff check_b6a7b4277352_17 e i
example : tests check_b6a7b4277352_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《临汾市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf
原文节选
第十三条（节选）　管理责任人应当履行下列管理责任：（一）在醒目位置设置装修垃圾管理责任标志牌，明确装修垃圾管理责任人及联系方式；（二）设置装修垃圾临时贮存场所，临时贮存场所应当采取防尘、防渗等措施，符合环境保护的要求；
列举前两项分别核对
-/
def check_c74753939a5b_13 : Rule :=
  ⟨"管理责任人应当履行下列管理责任", .must, "在醒目位置设置装修垃圾管理责任标志牌，明确装修垃圾管理责任人及联系方式", "设置装修垃圾临时贮存场所，临时贮存场所应当采取防尘、防渗等措施，符合环境保护的要求"⟩
theorem rule_c74753939a5b_13 (e : Evidence) (i : Position) :
    review check_c74753939a5b_13 e i = .fulfilled ↔
    e.applies check_c74753939a5b_13 i (words check_c74753939a5b_13 i) = .yes ∧
    e.fact check_c74753939a5b_13 i (words check_c74753939a5b_13 i) = .yes :=
  positive_iff check_c74753939a5b_13 e i
example : tests check_c74753939a5b_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《临汾市建筑工程施工扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239dc4002932
原文节选
第十二条（节选）　建筑工程施工单位应当采取下列扬尘污染防治措施：（一）施工场地边界应当设置硬质封闭围挡，并采取覆盖、分段作业、择时施工等抑尘措施；（二）施工现场的出入口、主要道路、物料堆放场地等应当进行硬化处理；
列举前两项分别核对
-/
def check_d3f127b8f70e_12 : Rule :=
  ⟨"建筑工程施工单位应当采取下列扬尘污染防治措施", .must, "施工场地边界应当设置硬质封闭围挡，并采取覆盖、分段作业、择时施工等抑尘措施", "施工现场的出入口、主要道路、物料堆放场地等应当进行硬化处理"⟩
theorem rule_d3f127b8f70e_12 (e : Evidence) (i : Position) :
    review check_d3f127b8f70e_12 e i = .fulfilled ↔
    e.applies check_d3f127b8f70e_12 i (words check_d3f127b8f70e_12 i) = .yes ∧
    e.fact check_d3f127b8f70e_12 i (words check_d3f127b8f70e_12 i) = .yes :=
  positive_iff check_d3f127b8f70e_12 e i
example : tests check_d3f127b8f70e_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
