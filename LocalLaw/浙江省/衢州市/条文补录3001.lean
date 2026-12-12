import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第四十五条（节选）　公告应当载明制定机关、通过时间、批准机关、批准时间和施行日期。
明示记载内容核对
-/
def check_d830d133f043_45 : Rule := ⟨"公告", .record, none, "载明", "制定机关、通过时间、批准机关、批准时间和施行日期", []⟩
theorem rule_d830d133f043_45 (e : Evidence) :
    review check_d830d133f043_45 e = .unmet ↔ deficient check_d830d133f043_45 e :=
  gap_iff check_d830d133f043_45 e
example : tests check_d830d133f043_45 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《衢州市工业固体废物管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215ab6fb81f58
原文节选
第十三条（节选）　受托方应当提供相关材料，
文书及材料核对
-/
def check_411f5f8d79e5_13 : Rule := ⟨"受托方", .submit, none, "提供", "相关材料", []⟩
theorem rule_411f5f8d79e5_13 (e : Evidence) :
    review check_411f5f8d79e5_13 e = .unmet ↔ deficient check_411f5f8d79e5_13 e :=
  gap_iff check_411f5f8d79e5_13 e
example : tests check_411f5f8d79e5_13 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
