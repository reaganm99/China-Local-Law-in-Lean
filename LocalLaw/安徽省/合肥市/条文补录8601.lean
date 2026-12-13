import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《合肥市三河历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda0a41c69
原文节选
第九条（节选）　在核心保护区内，不得进行新建、扩建活动，但是新建、扩建必要的基础设施、公共服务设施和恢复原有历史建筑除外。
禁止事项明示除外核对
-/
def check_bc246a44de47_9 : Rule :=
  ⟨"在核心保护区内，", .ban, "进行新建、扩建活动", "新建、扩建必要的基础设施、公共服务设施和恢复原有历史建筑"⟩
theorem rule_bc246a44de47_9 (e : Evidence) :
    (review check_bc246a44de47_9 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_bc246a44de47_9.exception = .yes) ∧
    (review check_bc246a44de47_9 e = ordinary check_bc246a44de47_9.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_bc246a44de47_9.exception = .no ∧ e.happened check_bc246a44de47_9.action = .yes) :=
  ⟨exception_iff check_bc246a44de47_9 e, main_iff check_bc246a44de47_9 e⟩
example : tests check_bc246a44de47_9 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第十八条（节选）　除法律、法规有明确规定的情形外，窗口工作人员不得拒收申请人提交的申请资料；
禁止事项明示除外核对
-/
def check_b99e924cb398_18 : Rule :=
  ⟨"窗口工作人员", .ban, "拒收申请人提交的申请资料", "法律、法规有明确规定的情形"⟩
theorem rule_b99e924cb398_18 (e : Evidence) :
    (review check_b99e924cb398_18 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_b99e924cb398_18.exception = .yes) ∧
    (review check_b99e924cb398_18 e = ordinary check_b99e924cb398_18.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_b99e924cb398_18.exception = .no ∧ e.happened check_b99e924cb398_18.action = .yes) :=
  ⟨exception_iff check_b99e924cb398_18 e, main_iff check_b99e924cb398_18 e⟩
example : tests check_b99e924cb398_18 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
