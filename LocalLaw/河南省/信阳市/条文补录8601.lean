import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
原文节选
第三十条（节选）　除文物保护单位外，传统村落内的传统建筑、房屋的集体土地使用权可以通过保留集体建设用地性质的方式流转；
可选事项明示除外核对
-/
def check_ef7065c37e97_30 : Rule :=
  ⟨"传统村落内的传统建筑、房屋的集体土地使用权", .option, "通过保留集体建设用地性质的方式流转", "文物保护单位"⟩
theorem rule_ef7065c37e97_30 (e : Evidence) :
    (review check_ef7065c37e97_30 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_ef7065c37e97_30.exception = .yes) ∧
    (review check_ef7065c37e97_30 e = ordinary check_ef7065c37e97_30.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_ef7065c37e97_30.exception = .no ∧ e.happened check_ef7065c37e97_30.action = .yes) :=
  ⟨exception_iff check_ef7065c37e97_30 e, main_iff check_ef7065c37e97_30 e⟩
example : tests check_ef7065c37e97_30 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .chosen, .unused, .pending] := by rfl

/- 《信阳市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b59b4a063af
原文节选
第十八条（节选）　除国家和省有关规定外，不得增设开办民宿的限制性条件。
禁止事项明示除外核对
-/
def check_ab519164291f_18 : Rule :=
  ⟨"", .ban, "增设开办民宿的限制性条件", "国家和省有关规定"⟩
theorem rule_ab519164291f_18 (e : Evidence) :
    (review check_ab519164291f_18 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_ab519164291f_18.exception = .yes) ∧
    (review check_ab519164291f_18 e = ordinary check_ab519164291f_18.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_ab519164291f_18.exception = .no ∧ e.happened check_ab519164291f_18.action = .yes) :=
  ⟨exception_iff check_ab519164291f_18 e, main_iff check_ab519164291f_18 e⟩
example : tests check_ab519164291f_18 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
