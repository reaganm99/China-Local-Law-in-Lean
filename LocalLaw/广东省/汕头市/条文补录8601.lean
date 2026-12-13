import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《汕头市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
原文节选
第二十五条（节选）　公墓服务单位应当凭火化证明或遗体安葬证明出售墓穴或骨灰存放格位，但为死者健在的配偶留作合葬的墓穴除外。
义务事项明示除外核对
-/
def check_f739e30f605d_25 : Rule :=
  ⟨"公墓服务单位", .duty, "凭火化证明或遗体安葬证明出售墓穴或骨灰存放格位", "为死者健在的配偶留作合葬的墓穴"⟩
theorem rule_f739e30f605d_25 (e : Evidence) :
    (review check_f739e30f605d_25 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_f739e30f605d_25.exception = .yes) ∧
    (review check_f739e30f605d_25 e = ordinary check_f739e30f605d_25.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_f739e30f605d_25.exception = .no ∧ e.happened check_f739e30f605d_25.action = .yes) :=
  ⟨exception_iff check_f739e30f605d_25 e, main_iff check_f739e30f605d_25 e⟩
example : tests check_f739e30f605d_25 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
