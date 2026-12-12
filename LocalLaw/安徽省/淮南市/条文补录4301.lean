import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《淮南市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b84855953404d
原文节选
第八条（节选）　餐饮服务经营者不得有下列餐饮浪费行为：（一）诱导、误导消费者超量点餐；（二）设置最低消费额，强制消费或者变相强制消费；（三）组织量大多吃、暴饮暴食等推销活动。
逐项禁令核对
-/
def check_6d7eafdbf981_8 : Rule := ⟨.prohibition, "餐饮服务经营者不得有下列餐饮浪费行为：", ["诱导、误导消费者超量点餐", "设置最低消费额，强制消费或者变相强制消费", "组织量大多吃、暴饮暴食等推销活动"]⟩
theorem rule_6d7eafdbf981_8 (e : Evidence) (k : Nat) (s : String) (h : check_6d7eafdbf981_8.items[k]? = some s) :
    (review check_6d7eafdbf981_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6d7eafdbf981_8 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_6d7eafdbf981_8 e k s h, applicable check_6d7eafdbf981_8 e k s h⟩
example : probes check_6d7eafdbf981_8 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第四十六条（节选）　禁止下列损坏、侵占城市照明设施的行为:（一）擅自接用城市道路照明电源；（二）擅自在路灯线杆上悬挂物品；（三）擅自拆除、迁移、改动城市照明设施；（四）盗窃城市照明设施；（五）其他损坏、侵占城市照明设施的行为。
逐项禁令核对
-/
def check_060a05c4725d_46 : Rule := ⟨.prohibition, "禁止下列损坏、侵占城市照明设施的行为:", ["擅自接用城市道路照明电源", "擅自在路灯线杆上悬挂物品", "擅自拆除、迁移、改动城市照明设施", "盗窃城市照明设施", "其他损坏、侵占城市照明设施的行为"]⟩
theorem rule_060a05c4725d_46 (e : Evidence) (k : Nat) (s : String) (h : check_060a05c4725d_46.items[k]? = some s) :
    (review check_060a05c4725d_46 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_060a05c4725d_46 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_060a05c4725d_46 e k s h, applicable check_060a05c4725d_46 e k s h⟩
example : probes check_060a05c4725d_46 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《淮南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c
原文节选
第十一条（节选）　公民应当自觉遵守下列社区公共文明行为规范：（一）不乱搭、乱建，不毁绿种菜；（二）不在城市居民住宅区等禁养区饲养家禽家畜；（三）不在楼道、房前屋后堆放杂物，不从建筑物向外抛洒物品；（四）不乱停、乱放车辆；（五）不乱丢、乱放垃圾；（六）法律、法规和文明公约中明确的其他社区公共文明行为规范。
逐项履行核对
-/
def check_8331c10064b1_11 : Rule := ⟨.duty, "公民应当自觉遵守下列社区公共文明行为规范：", ["不乱搭、乱建，不毁绿种菜", "不在城市居民住宅区等禁养区饲养家禽家畜", "不在楼道、房前屋后堆放杂物，不从建筑物向外抛洒物品", "不乱停、乱放车辆", "不乱丢、乱放垃圾", "法律、法规和文明公约中明确的其他社区公共文明行为规范"]⟩
theorem rule_8331c10064b1_11 (e : Evidence) (k : Nat) (s : String) (h : check_8331c10064b1_11.items[k]? = some s) :
    (review check_8331c10064b1_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8331c10064b1_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_8331c10064b1_11 e k s h, applicable check_8331c10064b1_11 e k s h⟩
example : probes check_8331c10064b1_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
