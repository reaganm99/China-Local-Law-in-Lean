import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《四川省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b55b3792d1c
原文节选
第十九条（节选）　建设工程设计文件中选用的材料、构配件、设备，应当注明规格、型号、性能等技术指标，
明示记载内容核对
-/
def check_0173abf23bc5_19 : Rule := ⟨"建设工程设计文件中选用的材料、构配件、设备，", .record, none, "注明", "规格、型号、性能等技术指标", []⟩
theorem rule_0173abf23bc5_19 (e : Evidence) :
    review check_0173abf23bc5_19 e = .unmet ↔ deficient check_0173abf23bc5_19 e :=
  gap_iff check_0173abf23bc5_19 e
example : tests check_0173abf23bc5_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第十八条（节选）　因特殊情况不能直接履行植树义务的单位和个人，应当提出申请，
文书及材料核对
-/
def check_1da57659e7a6_18 : Rule := ⟨"因特殊情况不能直接履行植树义务的单位和个人，", .submit, none, "提出", "申请", []⟩
theorem rule_1da57659e7a6_18 (e : Evidence) :
    review check_1da57659e7a6_18 e = .unmet ↔ deficient check_1da57659e7a6_18 e :=
  gap_iff check_1da57659e7a6_18 e
example : tests check_1da57659e7a6_18 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
