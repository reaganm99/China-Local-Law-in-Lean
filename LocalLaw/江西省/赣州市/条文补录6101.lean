import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处负责本行政区域内赣南客家围屋的保护工作，履行以下职责：（一）配合做好赣南客家围屋保护发展规划的编制；（二）加强赣南客家围屋周边环境整治；
列举前两项归类核对
-/
def check_c6344acd3aa4_5 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处负责本行政区域内赣南客家围屋的保护工作，履行以下职责", .member, "配合做好赣南客家围屋保护发展规划的编制", "加强赣南客家围屋周边环境整治"⟩
theorem rule_c6344acd3aa4_5 (e : Evidence) (i : Position) :
    review check_c6344acd3aa4_5 e i = .listed ↔
    e.applies check_c6344acd3aa4_5 i (words check_c6344acd3aa4_5 i) = .yes ∧
    e.fact check_c6344acd3aa4_5 i (words check_c6344acd3aa4_5 i) = .yes :=
  positive_iff check_c6344acd3aa4_5 e i
example : tests check_c6344acd3aa4_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《赣州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
原文节选
第十二条（节选）　监理单位应当采取下列扬尘污染防治措施：（一）将扬尘污染防治纳入工程监理细则，审查施工单位制定的扬尘污染防治实施方案；（二）对易产生扬尘污染的工序和环节进行现场监督、检查；
列举前两项分别核对
-/
def check_7c48223a669e_12 : Rule :=
  ⟨"监理单位应当采取下列扬尘污染防治措施", .must, "将扬尘污染防治纳入工程监理细则，审查施工单位制定的扬尘污染防治实施方案", "对易产生扬尘污染的工序和环节进行现场监督、检查"⟩
theorem rule_7c48223a669e_12 (e : Evidence) (i : Position) :
    review check_7c48223a669e_12 e i = .fulfilled ↔
    e.applies check_7c48223a669e_12 i (words check_7c48223a669e_12 i) = .yes ∧
    e.fact check_7c48223a669e_12 i (words check_7c48223a669e_12 i) = .yes :=
  positive_iff check_7c48223a669e_12 e i
example : tests check_7c48223a669e_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《赣州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
原文节选
第十九条（节选）　不能密闭的，贮存单位或者个人应当采取下列扬尘污染防治措施：（一）对堆场场地、路面进行硬化处理，并保持路面整洁，在出口处设置车辆冲洗设施，车辆冲洗干净后方可驶出；（二）堆场周边应当配备高于堆存物料的围挡、防风抑尘网等设施；
列举前两项分别核对
-/
def check_7c48223a669e_19 : Rule :=
  ⟨"不能密闭的，贮存单位或者个人应当采取下列扬尘污染防治措施", .must, "对堆场场地、路面进行硬化处理，并保持路面整洁，在出口处设置车辆冲洗设施，车辆冲洗干净后方可驶出", "堆场周边应当配备高于堆存物料的围挡、防风抑尘网等设施"⟩
theorem rule_7c48223a669e_19 (e : Evidence) (i : Position) :
    review check_7c48223a669e_19 e i = .fulfilled ↔
    e.applies check_7c48223a669e_19 i (words check_7c48223a669e_19 i) = .yes ∧
    e.fact check_7c48223a669e_19 i (words check_7c48223a669e_19 i) = .yes :=
  positive_iff check_7c48223a669e_19 e i
example : tests check_7c48223a669e_19 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
