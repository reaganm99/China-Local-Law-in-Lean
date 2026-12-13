import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第三十条（节选）　除实行告知承诺制的事项外，办理其他政务服务事项时，符合规定条件的申请人关键性申报材料齐全且符合法定形式，受理机关应当出具受理凭证；
义务事项明示除外核对
-/
def check_0935029951d5_30 : Rule :=
  ⟨"办理其他政务服务事项时，符合规定条件的申请人关键性申报材料齐全且符合法定形式，受理机关", .duty, "出具受理凭证", "实行告知承诺制的事项"⟩
theorem rule_0935029951d5_30 (e : Evidence) :
    (review check_0935029951d5_30 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_0935029951d5_30.exception = .yes) ∧
    (review check_0935029951d5_30 e = ordinary check_0935029951d5_30.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_0935029951d5_30.exception = .no ∧ e.happened check_0935029951d5_30.action = .yes) :=
  ⟨exception_iff check_0935029951d5_30 e, main_iff check_0935029951d5_30 e⟩
example : tests check_0935029951d5_30 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
