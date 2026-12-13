import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《武汉市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
原文节选
第二十六条（节选）　人民调解委员会调解纠纷，根据需要可以公开进行，但是涉及当事人的隐私、商业秘密或者当事人不同意公开调解的除外。
可选事项明示除外核对
-/
def check_48547aa4c076_26 : Rule :=
  ⟨"人民调解委员会调解纠纷，根据需要", .option, "公开进行", "涉及当事人的隐私、商业秘密或者当事人不同意公开调解的"⟩
theorem rule_48547aa4c076_26 (e : Evidence) :
    (review check_48547aa4c076_26 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_48547aa4c076_26.exception = .yes) ∧
    (review check_48547aa4c076_26 e = ordinary check_48547aa4c076_26.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_48547aa4c076_26.exception = .no ∧ e.happened check_48547aa4c076_26.action = .yes) :=
  ⟨exception_iff check_48547aa4c076_26 e, main_iff check_48547aa4c076_26 e⟩
example : tests check_48547aa4c076_26 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .chosen, .unused, .pending] := by rfl

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第三十六条（节选）　禁止经营、加工无采伐许可证采伐的木材，但农村居民采伐自留地和房前屋后个人所有的零星林木除外。
禁止事项明示除外核对
-/
def check_5119c85ef7da_36 : Rule :=
  ⟨"", .ban, "经营、加工无采伐许可证采伐的木材", "农村居民采伐自留地和房前屋后个人所有的零星林木"⟩
theorem rule_5119c85ef7da_36 (e : Evidence) :
    (review check_5119c85ef7da_36 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_5119c85ef7da_36.exception = .yes) ∧
    (review check_5119c85ef7da_36 e = ordinary check_5119c85ef7da_36.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_5119c85ef7da_36.exception = .no ∧ e.happened check_5119c85ef7da_36.action = .yes) :=
  ⟨exception_iff check_5119c85ef7da_36 e, main_iff check_5119c85ef7da_36 e⟩
example : tests check_5119c85ef7da_36 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
