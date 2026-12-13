import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文节选
第二十六条（节选）　禁止在外围控制区入湖河流设置入河排污口，但经依法批准的生活污水处理项目除外。
禁止事项明示除外核对
-/
def check_fd93cda3a578_26 : Rule :=
  ⟨"", .ban, "在外围控制区入湖河流设置入河排污口", "经依法批准的生活污水处理项目"⟩
theorem rule_fd93cda3a578_26 (e : Evidence) :
    (review check_fd93cda3a578_26 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_fd93cda3a578_26.exception = .yes) ∧
    (review check_fd93cda3a578_26 e = ordinary check_fd93cda3a578_26.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_fd93cda3a578_26.exception = .no ∧ e.happened check_fd93cda3a578_26.action = .yes) :=
  ⟨exception_iff check_fd93cda3a578_26 e, main_iff check_fd93cda3a578_26 e⟩
example : tests check_fd93cda3a578_26 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
