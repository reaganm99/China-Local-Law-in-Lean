import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文节选
第三十一条（节选）　大型客货车不得进入住宅区停放。但为清运垃圾、为住宅区内的住户或者商户提供运输服务的车辆需要临时出入的除外。
禁止事项明示除外核对
-/
def check_ed070bb04c60_31 : Rule :=
  ⟨"大型客货车", .ban, "进入住宅区停放", "为清运垃圾、为住宅区内的住户或者商户提供运输服务的车辆需要临时出入的"⟩
theorem rule_ed070bb04c60_31 (e : Evidence) :
    (review check_ed070bb04c60_31 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_ed070bb04c60_31.exception = .yes) ∧
    (review check_ed070bb04c60_31 e = ordinary check_ed070bb04c60_31.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_ed070bb04c60_31.exception = .no ∧ e.happened check_ed070bb04c60_31.action = .yes) :=
  ⟨exception_iff check_ed070bb04c60_31 e, main_iff check_ed070bb04c60_31 e⟩
example : tests check_ed070bb04c60_31 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
原文节选
第二十三条（节选）　在历史文化街区核心保护范围内，不得进行新建、扩建活动。但是，新建、扩建必要的基础设施和公共服务设施除外。
禁止事项明示除外核对
-/
def check_c0619fd4103b_23 : Rule :=
  ⟨"在历史文化街区核心保护范围内，", .ban, "进行新建、扩建活动", "新建、扩建必要的基础设施和公共服务设施"⟩
theorem rule_c0619fd4103b_23 (e : Evidence) :
    (review check_c0619fd4103b_23 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_c0619fd4103b_23.exception = .yes) ∧
    (review check_c0619fd4103b_23 e = ordinary check_c0619fd4103b_23.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_c0619fd4103b_23.exception = .no ∧ e.happened check_c0619fd4103b_23.action = .yes) :=
  ⟨exception_iff check_c0619fd4103b_23 e, main_iff check_c0619fd4103b_23 e⟩
example : tests check_c0619fd4103b_23 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第二十四条（节选）　市区内禁止饲养鸡、鸭、鹅、兔、羊、猪等家畜家禽；因教学、科研以及其他特殊需要饲养的除外。
禁止事项明示除外核对
-/
def check_0375b653bad7_24 : Rule :=
  ⟨"市区内", .ban, "饲养鸡、鸭、鹅、兔、羊、猪等家畜家禽", "因教学、科研以及其他特殊需要饲养的"⟩
theorem rule_0375b653bad7_24 (e : Evidence) :
    (review check_0375b653bad7_24 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_0375b653bad7_24.exception = .yes) ∧
    (review check_0375b653bad7_24 e = ordinary check_0375b653bad7_24.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_0375b653bad7_24.exception = .no ∧ e.happened check_0375b653bad7_24.action = .yes) :=
  ⟨exception_iff check_0375b653bad7_24 e, main_iff check_0375b653bad7_24 e⟩
example : tests check_0375b653bad7_24 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文节选
第十八条（节选）　满二年未动工开发的，可以无偿收回土地使用权。但是，因不可抗力或者政府、政府有关部门的行为或者动工开发必需的前期工作造成动工开发迟延的除外。
可选事项明示除外核对
-/
def check_1b968d79ad37_18 : Rule :=
  ⟨"满二年未动工开发的，", .option, "无偿收回土地使用权", "因不可抗力或者政府、政府有关部门的行为或者动工开发必需的前期工作造成动工开发迟延的"⟩
theorem rule_1b968d79ad37_18 (e : Evidence) :
    (review check_1b968d79ad37_18 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_1b968d79ad37_18.exception = .yes) ∧
    (review check_1b968d79ad37_18 e = ordinary check_1b968d79ad37_18.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_1b968d79ad37_18.exception = .no ∧ e.happened check_1b968d79ad37_18.action = .yes) :=
  ⟨exception_iff check_1b968d79ad37_18 e, main_iff check_1b968d79ad37_18 e⟩
example : tests check_1b968d79ad37_18 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .chosen, .unused, .pending] := by rfl

/- 《银川市贺兰山岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288395e23c02
原文节选
第十六条（节选）　禁止任何单位和个人拓印贺兰山岩画，但是文物保护研究单位作为科研资料除外。
禁止事项明示除外核对
-/
def check_00cc04e32c86_16 : Rule :=
  ⟨"", .ban, "任何单位和个人拓印贺兰山岩画", "文物保护研究单位作为科研资料"⟩
theorem rule_00cc04e32c86_16 (e : Evidence) :
    (review check_00cc04e32c86_16 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_00cc04e32c86_16.exception = .yes) ∧
    (review check_00cc04e32c86_16 e = ordinary check_00cc04e32c86_16.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_00cc04e32c86_16.exception = .no ∧ e.happened check_00cc04e32c86_16.action = .yes) :=
  ⟨exception_iff check_00cc04e32c86_16 e, main_iff check_00cc04e32c86_16 e⟩
example : tests check_00cc04e32c86_16 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
