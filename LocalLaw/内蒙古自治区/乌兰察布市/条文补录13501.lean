import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《乌兰察布市见义勇为人员奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5422724cfb
原文节选
第二十七条（节选）　本市户籍居民在本市行政区域外被依法确认为见义勇为人员的，其奖励和权益保障工作参照本条例执行。
参照依据与可比性记录
-/
def check_9905b1f4c055_27 : Rule :=
  ⟨"本市户籍居民在本市行政区域外被依法确认为见义勇为人员的，其奖励和权益保障工作", "本条例", "执行", .reference⟩
theorem rule_9905b1f4c055_27 (e : Evidence) :
    documented check_9905b1f4c055_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_9905b1f4c055_27.matter = .yes ∧
      e.identified check_9905b1f4c055_27.basis = .yes ∧ e.fits check_9905b1f4c055_27.matter check_9905b1f4c055_27.basis = .yes ∧
      condition check_9905b1f4c055_27.mode e = true ∧ e.performed check_9905b1f4c055_27.basis check_9905b1f4c055_27.action = .yes :=
  documented_iff check_9905b1f4c055_27 e
example : tests check_9905b1f4c055_27 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
