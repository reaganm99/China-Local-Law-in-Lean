import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《昌都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3
原文节选
第十五条（节选）　公民应当文明旅游，自觉遵守下列行为规范：（一）遵守旅游管理规范，尊重当地风俗习惯、文化传统和宗教信仰；（二）爱护文物古迹、风景名胜等旅游资源和旅游设施，不喷涂、刻画、粘贴、攀爬，不违反规定拍摄、触摸；（三）服从景区景点工作人员的引导和管理，不从事危及人身财产安全的活动；（四）法律、法规的其他规定。
逐项履行核对
-/
def check_e4ea37d0610d_15 : Rule := ⟨.duty, "公民应当文明旅游，自觉遵守下列行为规范：", ["遵守旅游管理规范，尊重当地风俗习惯、文化传统和宗教信仰", "爱护文物古迹、风景名胜等旅游资源和旅游设施，不喷涂、刻画、粘贴、攀爬，不违反规定拍摄、触摸", "服从景区景点工作人员的引导和管理，不从事危及人身财产安全的活动", "法律、法规的其他规定"]⟩
theorem rule_e4ea37d0610d_15 (e : Evidence) (k : Nat) (s : String) (h : check_e4ea37d0610d_15.items[k]? = some s) :
    (review check_e4ea37d0610d_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e4ea37d0610d_15 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_e4ea37d0610d_15 e k s h, applicable check_e4ea37d0610d_15 e k s h⟩
example : probes check_e4ea37d0610d_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《昌都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3
原文节选
第十八条（节选）　公民应当维护社区文明，自觉遵守下列行为规范：（一）不从建（构）筑物中向外抛掷物品，不违法搭建，不侵占公共场地、疏散通道、安全出口、消防通道、无障碍设施；（二）进行装修装饰、聚会聚餐、健身歌舞等活动时，采取有效措施避免影响他人正常生活；（三）遵守电动车辆管理有关规定，电动车辆不进入电梯，不在建筑内的共用走道、楼梯间、安全出口处等公共区域停放，不私拉乱接电线为电动车充电；（四）法律、法规的其他规定。
逐项履行核对
-/
def check_e4ea37d0610d_18 : Rule := ⟨.duty, "公民应当维护社区文明，自觉遵守下列行为规范：", ["不从建（构）筑物中向外抛掷物品，不违法搭建，不侵占公共场地、疏散通道、安全出口、消防通道、无障碍设施", "进行装修装饰、聚会聚餐、健身歌舞等活动时，采取有效措施避免影响他人正常生活", "遵守电动车辆管理有关规定，电动车辆不进入电梯，不在建筑内的共用走道、楼梯间、安全出口处等公共区域停放，不私拉乱接电线为电动车充电", "法律、法规的其他规定"]⟩
theorem rule_e4ea37d0610d_18 (e : Evidence) (k : Nat) (s : String) (h : check_e4ea37d0610d_18.items[k]? = some s) :
    (review check_e4ea37d0610d_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e4ea37d0610d_18 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_e4ea37d0610d_18 e k s h, applicable check_e4ea37d0610d_18 e k s h⟩
example : probes check_e4ea37d0610d_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
