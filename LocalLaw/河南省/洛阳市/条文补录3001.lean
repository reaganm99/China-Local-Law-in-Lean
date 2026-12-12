import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《洛阳市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328
原文节选
第七条（节选）　名录应当包括公园和广场的名称、类别、位置、面积、四至范围和管护单位等内容。
明确事项核对
-/
def check_9884e0b93c7b_7 : Rule := ⟨"名录", .specify, none, "包括", "公园和广场的名称、类别、位置、面积、四至范围和管护单位等内容", []⟩
theorem rule_9884e0b93c7b_7 (e : Evidence) :
    review check_9884e0b93c7b_7 e = .unmet ↔ deficient check_9884e0b93c7b_7 e :=
  gap_iff check_9884e0b93c7b_7 e
example : tests check_9884e0b93c7b_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文节选
第十一条（节选）　城市综合交通体系规划应当明确城市公共交通发展目标，
明确事项核对
-/
def check_f26ccb379476_11 : Rule := ⟨"城市综合交通体系规划", .specify, none, "明确", "城市公共交通发展目标", []⟩
theorem rule_f26ccb379476_11 (e : Evidence) :
    review check_f26ccb379476_11 e = .unmet ↔ deficient check_f26ccb379476_11 e :=
  gap_iff check_f26ccb379476_11 e
example : tests check_f26ccb379476_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《洛阳市城市河渠管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a
原文节选
第二条（节选）　公布的城市河渠名录应当明确河渠名称、位置、类型、范围、面积、主要功能等内容。
明确事项核对
-/
def check_cb13cb02385b_2 : Rule := ⟨"公布的城市河渠名录", .specify, none, "明确", "河渠名称、位置、类型、范围、面积、主要功能等内容", []⟩
theorem rule_cb13cb02385b_2 (e : Evidence) :
    review check_cb13cb02385b_2 e = .unmet ↔ deficient check_cb13cb02385b_2 e :=
  gap_iff check_cb13cb02385b_2 e
example : tests check_cb13cb02385b_2 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《洛阳市城市河渠管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a
原文节选
第十三条（节选）　城市河渠保护管理规划应当包括河渠总体布局、水域功能、河渠名录、管理范围、建设治理、保护措施以及规划控制线等内容。
明确事项核对
-/
def check_cb13cb02385b_13 : Rule := ⟨"城市河渠保护管理规划", .specify, none, "包括", "河渠总体布局、水域功能、河渠名录、管理范围、建设治理、保护措施以及规划控制线等内容", []⟩
theorem rule_cb13cb02385b_13 (e : Evidence) :
    review check_cb13cb02385b_13 e = .unmet ↔ deficient check_cb13cb02385b_13 e :=
  gap_iff check_cb13cb02385b_13 e
example : tests check_cb13cb02385b_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《洛阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee
原文节选
第十九条（节选）　政府投资项目实行合同管理制度，其勘察设计、施工、设备材料采购、工程监理以及其他与工程建设有关的服务应当依法订立合同。
签署事项核对
-/
def check_7af87f512e5e_19 : Rule := ⟨"政府投资项目实行合同管理制度，其勘察设计、施工、设备材料采购、工程监理以及其他与工程建设有关的服务", .sign, some "依法", "订立", "合同", []⟩
theorem rule_7af87f512e5e_19 (e : Evidence) :
    review check_7af87f512e5e_19 e = .unmet ↔ deficient check_7af87f512e5e_19 e :=
  gap_iff check_7af87f512e5e_19 e
example : tests check_7af87f512e5e_19 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文节选
第十三条（节选）　湿地名录应当明确湿地的名称、类型、保护范围、管理部门、责任单位等事项。
明确事项核对
-/
def check_feaebb307d06_13 : Rule := ⟨"湿地名录", .specify, none, "明确", "湿地的名称、类型、保护范围、管理部门、责任单位等事项", []⟩
theorem rule_feaebb307d06_13 (e : Evidence) :
    review check_feaebb307d06_13 e = .unmet ↔ deficient check_feaebb307d06_13 e :=
  gap_iff check_feaebb307d06_13 e
example : tests check_feaebb307d06_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
