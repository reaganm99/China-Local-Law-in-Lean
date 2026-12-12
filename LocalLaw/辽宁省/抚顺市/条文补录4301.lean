import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文节选
第十二条（节选）　提出地方性法规案，应当同时提出下列材料：（一）地方性法规草案文本；（二）地方性法规草案说明；（三）制定地方性法规的法律、法规依据；（四）其他必要的资料。
逐项履行核对
-/
def check_b5313527971d_12 : Rule := ⟨.duty, "提出地方性法规案，应当同时提出下列材料：", ["地方性法规草案文本", "地方性法规草案说明", "制定地方性法规的法律、法规依据", "其他必要的资料"]⟩
theorem rule_b5313527971d_12 (e : Evidence) (k : Nat) (s : String) (h : check_b5313527971d_12.items[k]? = some s) :
    (review check_b5313527971d_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b5313527971d_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_b5313527971d_12 e k s h, applicable check_b5313527971d_12 e k s h⟩
example : probes check_b5313527971d_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《抚顺市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca
原文节选
第三十条（节选）　任何单位和个人，不得有下列影响道路停车泊位使用的行为：（一）阻挠、妨碍道路停车泊位的使用；（二）在道路停车设施、设备上张贴悬挂广告、招牌、标语等；（三）占用道路停车泊位进行机动车清洗、装饰、修理等活动；（四）损坏道路停车设施、设备；（五）法律、法规规定禁止的其他行为。
逐项禁令核对
-/
def check_6ed75a1ca7b4_30 : Rule := ⟨.prohibition, "任何单位和个人，不得有下列影响道路停车泊位使用的行为：", ["阻挠、妨碍道路停车泊位的使用", "在道路停车设施、设备上张贴悬挂广告、招牌、标语等", "占用道路停车泊位进行机动车清洗、装饰、修理等活动", "损坏道路停车设施、设备", "法律、法规规定禁止的其他行为"]⟩
theorem rule_6ed75a1ca7b4_30 (e : Evidence) (k : Nat) (s : String) (h : check_6ed75a1ca7b4_30.items[k]? = some s) :
    (review check_6ed75a1ca7b4_30 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6ed75a1ca7b4_30 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_6ed75a1ca7b4_30 e k s h, applicable check_6ed75a1ca7b4_30 e k s h⟩
example : probes check_6ed75a1ca7b4_30 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《抚顺市矿山地质环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe511c3f73
原文节选
第十四条（节选）　采矿权人在矿山生产过程中或者在停办和关闭矿山前，应当根据矿山地质环境保护与综合治理方案，履行下列矿山地质环境治理和恢复义务：（一）整修被损坏的道路、建筑、地面设施，达到安全、可利用的状态；（二）整治被破坏的土地，达到种植、养殖或者其他可供利用的状态；（三）整修露天采矿场的边坡、断面并恢复植被，消除安全隐患，达到与周围环境相协调；（四）采取有效技术措施，使地下井巷、采空区达到安全状态；（五）依法处理矿山开采废弃物；（六）解决因采矿导致的地下水水位下降所造成的群众饮水问题；（七）法律、法规规定的其他矿山地质环境治理和恢复义务。
逐项履行核对
-/
def check_c77d50ab62f6_14 : Rule := ⟨.duty, "采矿权人在矿山生产过程中或者在停办和关闭矿山前，应当根据矿山地质环境保护与综合治理方案，履行下列矿山地质环境治理和恢复义务：", ["整修被损坏的道路、建筑、地面设施，达到安全、可利用的状态", "整治被破坏的土地，达到种植、养殖或者其他可供利用的状态", "整修露天采矿场的边坡、断面并恢复植被，消除安全隐患，达到与周围环境相协调", "采取有效技术措施，使地下井巷、采空区达到安全状态", "依法处理矿山开采废弃物", "解决因采矿导致的地下水水位下降所造成的群众饮水问题", "法律、法规规定的其他矿山地质环境治理和恢复义务"]⟩
theorem rule_c77d50ab62f6_14 (e : Evidence) (k : Nat) (s : String) (h : check_c77d50ab62f6_14.items[k]? = some s) :
    (review check_c77d50ab62f6_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c77d50ab62f6_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_c77d50ab62f6_14 e k s h, applicable check_c77d50ab62f6_14 e k s h⟩
example : probes check_c77d50ab62f6_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
