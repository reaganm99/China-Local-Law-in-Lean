import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《安康市化龙山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae62c87003f
原文节选
第十九条（节选）　涉及修筑设施的，还应当经国务院林业主管部门或者省人民政府林业主管部门同意，但原有居民必要的生产生活活动、原有线性基础设施的运行维护活动以及化龙山保护区管理机构依据自然保护区规划修筑管护巡护、科研观测、科普宣传、防灾减灾等设施的除外。
义务事项明示除外核对
-/
def check_bc198767c740_19 : Rule :=
  ⟨"涉及修筑设施的，还", .duty, "经国务院林业主管部门或者省人民政府林业主管部门同意", "原有居民必要的生产生活活动、原有线性基础设施的运行维护活动以及化龙山保护区管理机构依据自然保护区规划修筑管护巡护、科研观测、科普宣传、防灾减灾等设施的"⟩
theorem rule_bc198767c740_19 (e : Evidence) :
    (review check_bc198767c740_19 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_bc198767c740_19.exception = .yes) ∧
    (review check_bc198767c740_19 e = ordinary check_bc198767c740_19.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_bc198767c740_19.exception = .no ∧ e.happened check_bc198767c740_19.action = .yes) :=
  ⟨exception_iff check_bc198767c740_19 e, main_iff check_bc198767c740_19 e⟩
example : tests check_bc198767c740_19 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
