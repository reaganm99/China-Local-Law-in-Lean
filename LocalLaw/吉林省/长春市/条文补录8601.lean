import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《长春市企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892db30497b
原文节选
第十一条（节选）　除法律、法规规定外，任何行政机关不得擅自对企业进行经济检查。
禁止事项明示除外核对
-/
def check_b9d7096a1780_11 : Rule :=
  ⟨"任何行政机关", .ban, "擅自对企业进行经济检查", "法律、法规规定"⟩
theorem rule_b9d7096a1780_11 (e : Evidence) :
    (review check_b9d7096a1780_11 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_b9d7096a1780_11.exception = .yes) ∧
    (review check_b9d7096a1780_11 e = ordinary check_b9d7096a1780_11.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_b9d7096a1780_11.exception = .no ∧ e.happened check_b9d7096a1780_11.action = .yes) :=
  ⟨exception_iff check_b9d7096a1780_11 e, main_iff check_b9d7096a1780_11 e⟩
example : tests check_b9d7096a1780_11 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文节选
第二十九条（节选）　机关、团体、企业事业单位和其他社会组织，必须将保管满10年的档案向档案馆移交。国家另有规定的和本条例第三十一条规定的除外。
义务事项明示除外核对
-/
def check_9ee2f44c6a15_29 : Rule :=
  ⟨"机关、团体、企业事业单位和其他社会组织，", .duty, "将保管满10年的档案向档案馆移交", "国家另有规定的和本条例第三十一条规定的"⟩
theorem rule_9ee2f44c6a15_29 (e : Evidence) :
    (review check_9ee2f44c6a15_29 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_9ee2f44c6a15_29.exception = .yes) ∧
    (review check_9ee2f44c6a15_29 e = ordinary check_9ee2f44c6a15_29.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_9ee2f44c6a15_29.exception = .no ∧ e.happened check_9ee2f44c6a15_29.action = .yes) :=
  ⟨exception_iff check_9ee2f44c6a15_29 e, main_iff check_9ee2f44c6a15_29 e⟩
example : tests check_9ee2f44c6a15_29 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第二十三条（节选）　个人作为统计调查对象提供统计资料的，应当由本人签字。统计调查制度规定不需要签字、加盖公章的除外。
义务事项明示除外核对
-/
def check_b878de13e74a_23 : Rule :=
  ⟨"个人作为统计调查对象提供统计资料的，", .duty, "由本人签字", "统计调查制度规定不需要签字、加盖公章的"⟩
theorem rule_b878de13e74a_23 (e : Evidence) :
    (review check_b878de13e74a_23 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_b878de13e74a_23.exception = .yes) ∧
    (review check_b878de13e74a_23 e = ordinary check_b878de13e74a_23.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_b878de13e74a_23.exception = .no ∧ e.happened check_b878de13e74a_23.action = .yes) :=
  ⟨exception_iff check_b878de13e74a_23 e, main_iff check_b878de13e74a_23 e⟩
example : tests check_b878de13e74a_23 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
