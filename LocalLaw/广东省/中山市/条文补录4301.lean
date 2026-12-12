import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《中山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9
原文节选
第二十四条（节选）　税务、社保、医保、住房公积金等有关部门和机构在确保信息安全的前提下，应当为市场主体缴纳税费提供下列便利措施：（一）推进税费事项网上办、掌上办，拓展非接触式办税缴费服务；（二）落实国家减税降费政策，进一步精简享受优惠政策办理流程和手续；（三）充分运用信息化手段，及时对市场主体进行纳税提醒和风险提示；（四）推广全面数字化的电子发票，推行缴费凭证以及其他电子票据、电子凭证的广泛应用；（五）深化税收大数据共享应用，推动智慧税务建设，探索涉税服务事项异地通办。
逐项履行核对
-/
def check_29b4573f3cc0_24 : Rule := ⟨.duty, "税务、社保、医保、住房公积金等有关部门和机构在确保信息安全的前提下，应当为市场主体缴纳税费提供下列便利措施：", ["推进税费事项网上办、掌上办，拓展非接触式办税缴费服务", "落实国家减税降费政策，进一步精简享受优惠政策办理流程和手续", "充分运用信息化手段，及时对市场主体进行纳税提醒和风险提示", "推广全面数字化的电子发票，推行缴费凭证以及其他电子票据、电子凭证的广泛应用", "深化税收大数据共享应用，推动智慧税务建设，探索涉税服务事项异地通办"]⟩
theorem rule_29b4573f3cc0_24 (e : Evidence) (k : Nat) (s : String) (h : check_29b4573f3cc0_24.items[k]? = some s) :
    (review check_29b4573f3cc0_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_29b4573f3cc0_24 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_29b4573f3cc0_24 e k s h, applicable check_29b4573f3cc0_24 e k s h⟩
example : probes check_29b4573f3cc0_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文节选
第十条（节选）　任何单位和个人不得擅自实施下列行为：（一）改变公共停车场、专用停车场用途；（二）减少规划确定的停车泊位数量；（三）改变公共停车场的性质。
逐项禁令核对
-/
def check_f0c272dc9683_10 : Rule := ⟨.prohibition, "任何单位和个人不得擅自实施下列行为：", ["改变公共停车场、专用停车场用途", "减少规划确定的停车泊位数量", "改变公共停车场的性质"]⟩
theorem rule_f0c272dc9683_10 (e : Evidence) (k : Nat) (s : String) (h : check_f0c272dc9683_10.items[k]? = some s) :
    (review check_f0c272dc9683_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f0c272dc9683_10 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_f0c272dc9683_10 e k s h, applicable check_f0c272dc9683_10 e k s h⟩
example : probes check_f0c272dc9683_10 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文节选
第三十二条（节选）　任何单位和个人，不得有下列影响道路临时停车泊位安全和使用的行为：（一）占用道路临时停车泊位，阻挠、妨碍道路临时停车泊位的使用；（二）占用无障碍停车泊位或者设施；（三）损坏道路临时停车泊位设施、设备；（四）在道路临时停车泊位设施、设备上涂抹刻划或者张贴悬挂广告、招牌、标语等；（五）在道路临时停车泊位上从事车辆清洗、装饰、修理等经营性活动；（六）法律、法规禁止的其他行为。
逐项禁令核对
-/
def check_f0c272dc9683_32 : Rule := ⟨.prohibition, "任何单位和个人，不得有下列影响道路临时停车泊位安全和使用的行为：", ["占用道路临时停车泊位，阻挠、妨碍道路临时停车泊位的使用", "占用无障碍停车泊位或者设施", "损坏道路临时停车泊位设施、设备", "在道路临时停车泊位设施、设备上涂抹刻划或者张贴悬挂广告、招牌、标语等", "在道路临时停车泊位上从事车辆清洗、装饰、修理等经营性活动", "法律、法规禁止的其他行为"]⟩
theorem rule_f0c272dc9683_32 (e : Evidence) (k : Nat) (s : String) (h : check_f0c272dc9683_32.items[k]? = some s) :
    (review check_f0c272dc9683_32 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f0c272dc9683_32 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_f0c272dc9683_32 e k s h, applicable check_f0c272dc9683_32 e k s h⟩
example : probes check_f0c272dc9683_32 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《中山市前山河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429cd144f2c16
原文节选
第十三条（节选）　市、镇人民政府应当会同珠海市、相关区人民政府推动前山河水运高质量发展，做好下列工作：（一）开展航道项目研究论证，推进纳入国家水运发展规划；（二）推动航道项目实施；（三）改善通航条件；（四）保护航道安全。
逐项履行核对
-/
def check_07cf58786979_13 : Rule := ⟨.duty, "市、镇人民政府应当会同珠海市、相关区人民政府推动前山河水运高质量发展，做好下列工作：", ["开展航道项目研究论证，推进纳入国家水运发展规划", "推动航道项目实施", "改善通航条件", "保护航道安全"]⟩
theorem rule_07cf58786979_13 (e : Evidence) (k : Nat) (s : String) (h : check_07cf58786979_13.items[k]? = some s) :
    (review check_07cf58786979_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_07cf58786979_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_07cf58786979_13 e k s h, applicable check_07cf58786979_13 e k s h⟩
example : probes check_07cf58786979_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
