import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第三十八条（节选）　在历史文化街区核心保护范围内，不得进行新建、扩建活动。新建、扩建必要的基础设施和公共服务设施除外。
禁止事项明示除外核对
-/
def check_826390397154_38 : Rule :=
  ⟨"在历史文化街区核心保护范围内，", .ban, "进行新建、扩建活动", "新建、扩建必要的基础设施和公共服务设施"⟩
theorem rule_826390397154_38 (e : Evidence) :
    (review check_826390397154_38 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_826390397154_38.exception = .yes) ∧
    (review check_826390397154_38 e = ordinary check_826390397154_38.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_826390397154_38.exception = .no ∧ e.happened check_826390397154_38.action = .yes) :=
  ⟨exception_iff check_826390397154_38 e, main_iff check_826390397154_38 e⟩
example : tests check_826390397154_38 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文节选
第三十四条（节选）　通过房地产经纪机构促成存量房买卖的，应当对购房款进行资金监管，但是房屋交易当事人明确表示放弃资金监管的除外；
义务事项明示除外核对
-/
def check_149080b38a14_34 : Rule :=
  ⟨"通过房地产经纪机构促成存量房买卖的，", .duty, "对购房款进行资金监管", "房屋交易当事人明确表示放弃资金监管的"⟩
theorem rule_149080b38a14_34 (e : Evidence) :
    (review check_149080b38a14_34 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_149080b38a14_34.exception = .yes) ∧
    (review check_149080b38a14_34 e = ordinary check_149080b38a14_34.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_149080b38a14_34.exception = .no ∧ e.happened check_149080b38a14_34.action = .yes) :=
  ⟨exception_iff check_149080b38a14_34 e, main_iff check_149080b38a14_34 e⟩
example : tests check_149080b38a14_34 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
