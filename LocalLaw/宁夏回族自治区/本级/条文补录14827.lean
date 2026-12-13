import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第二十二条（节选）　设计文件中选用的材料构配件、设备，应当注明其规格、型号、性能等技术指标，
明示记载内容核对
-/
def check_6ee58cbdb214_22 : Rule := ⟨"设计文件中选用的材料构配件、设备，", .record, none, "注明", "其规格、型号、性能等技术指标", []⟩
theorem rule_6ee58cbdb214_22 (e : Evidence) :
    review check_6ee58cbdb214_22 e = .unmet ↔ deficient check_6ee58cbdb214_22 e :=
  gap_iff check_6ee58cbdb214_22 e
example : tests check_6ee58cbdb214_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
