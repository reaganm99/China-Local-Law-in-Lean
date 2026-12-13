import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文节选
第二十六条（节选）　除公共供水项目和村民饮用水项目外，大明山内禁止新（扩）建其他饮用水生产场所。
禁止事项明示除外核对
-/
def check_594d0714b7a3_26 : Rule :=
  ⟨"大明山内", .ban, "新（扩）建其他饮用水生产场所", "公共供水项目和村民饮用水项目"⟩
theorem rule_594d0714b7a3_26 (e : Evidence) :
    (review check_594d0714b7a3_26 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_594d0714b7a3_26.exception = .yes) ∧
    (review check_594d0714b7a3_26 e = ordinary check_594d0714b7a3_26.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_594d0714b7a3_26.exception = .no ∧ e.happened check_594d0714b7a3_26.action = .yes) :=
  ⟨exception_iff check_594d0714b7a3_26 e, main_iff check_594d0714b7a3_26 e⟩
example : tests check_594d0714b7a3_26 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文节选
第二十一条（节选）　禁止非道路移动机械在道路上行驶，但依法已申领机动车行驶牌证的拖拉机等车辆除外。
禁止事项明示除外核对
-/
def check_c0ea741b3101_21 : Rule :=
  ⟨"", .ban, "非道路移动机械在道路上行驶", "依法已申领机动车行驶牌证的拖拉机等车辆"⟩
theorem rule_c0ea741b3101_21 (e : Evidence) :
    (review check_c0ea741b3101_21 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_c0ea741b3101_21.exception = .yes) ∧
    (review check_c0ea741b3101_21 e = ordinary check_c0ea741b3101_21.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_c0ea741b3101_21.exception = .no ∧ e.happened check_c0ea741b3101_21.action = .yes) :=
  ⟨exception_iff check_c0ea741b3101_21 e, main_iff check_c0ea741b3101_21 e⟩
example : tests check_c0ea741b3101_21 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
