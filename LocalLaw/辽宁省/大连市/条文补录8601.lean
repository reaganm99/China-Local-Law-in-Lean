import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文节选
第二十三条（节选）　客运出租汽车经营者及驾驶员应当在营运号牌和经营资格证规定的区域内营运，但运送跨区域直达和返程搭载乘客的除外。
义务事项明示除外核对
-/
def check_968474dd1085_23 : Rule :=
  ⟨"客运出租汽车经营者及驾驶员", .duty, "在营运号牌和经营资格证规定的区域内营运", "运送跨区域直达和返程搭载乘客的"⟩
theorem rule_968474dd1085_23 (e : Evidence) :
    (review check_968474dd1085_23 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_968474dd1085_23.exception = .yes) ∧
    (review check_968474dd1085_23 e = ordinary check_968474dd1085_23.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_968474dd1085_23.exception = .no ∧ e.happened check_968474dd1085_23.action = .yes) :=
  ⟨exception_iff check_968474dd1085_23 e, main_iff check_968474dd1085_23 e⟩
example : tests check_968474dd1085_23 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《大连市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
原文节选
第二十一条（节选）　志愿服务组织应当避免安排志愿者从事需要承担重大管理责任、经济责任或者具有较高风险的志愿服务活动；但志愿服务组织与志愿者另有约定的除外。
义务事项明示除外核对
-/
def check_674908747713_21 : Rule :=
  ⟨"志愿服务组织", .duty, "避免安排志愿者从事需要承担重大管理责任、经济责任或者具有较高风险的志愿服务活动", "志愿服务组织与志愿者另有约定的"⟩
theorem rule_674908747713_21 (e : Evidence) :
    (review check_674908747713_21 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_674908747713_21.exception = .yes) ∧
    (review check_674908747713_21 e = ordinary check_674908747713_21.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_674908747713_21.exception = .no ∧ e.happened check_674908747713_21.action = .yes) :=
  ⟨exception_iff check_674908747713_21 e, main_iff check_674908747713_21 e⟩
example : tests check_674908747713_21 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
