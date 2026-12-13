import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文节选
第七条（节选）　住宅小区内的住宅、非住宅业主，以及住宅小区外与单幢住宅结构相连的非住宅的业主，应当交存住宅专项维修资金。但一个住宅业主所有且与其他物业不具有共用部位、共用设施设备的除外。
义务事项明示除外核对
-/
def check_28d1f0f418bf_7 : Rule :=
  ⟨"住宅小区内的住宅、非住宅业主，以及住宅小区外与单幢住宅结构相连的非住宅的业主，", .duty, "交存住宅专项维修资金", "一个住宅业主所有且与其他物业不具有共用部位、共用设施设备的"⟩
theorem rule_28d1f0f418bf_7 (e : Evidence) :
    (review check_28d1f0f418bf_7 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_28d1f0f418bf_7.exception = .yes) ∧
    (review check_28d1f0f418bf_7 e = ordinary check_28d1f0f418bf_7.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_28d1f0f418bf_7.exception = .no ∧ e.happened check_28d1f0f418bf_7.action = .yes) :=
  ⟨exception_iff check_28d1f0f418bf_7 e, main_iff check_28d1f0f418bf_7 e⟩
example : tests check_28d1f0f418bf_7 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
