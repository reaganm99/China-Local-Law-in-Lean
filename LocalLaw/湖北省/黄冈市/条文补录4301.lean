import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文节选
第十一条（节选）　公民应当文明旅游，遵守下列行为规范：（一）尊重当地风俗习惯、文化传统和宗教信仰；（二）不破坏英雄烈士纪念设施等革命遗址遗迹，自觉维护纪念英雄烈士的环境和氛围；（三）爱护景区景点公共设施，不在文物古迹、风景名胜等旅游资源上涂写、刻画；（四）服从景区景点管理，不擅自进入尚未开放的区域和景区、景点游玩，不从事危及自身以及他人人身财产安全的活动；（五）其他文明旅游的行为规范。
逐项履行核对
-/
def check_32969c8180e7_11 : Rule := ⟨.duty, "公民应当文明旅游，遵守下列行为规范：", ["尊重当地风俗习惯、文化传统和宗教信仰", "不破坏英雄烈士纪念设施等革命遗址遗迹，自觉维护纪念英雄烈士的环境和氛围", "爱护景区景点公共设施，不在文物古迹、风景名胜等旅游资源上涂写、刻画", "服从景区景点管理，不擅自进入尚未开放的区域和景区、景点游玩，不从事危及自身以及他人人身财产安全的活动", "其他文明旅游的行为规范"]⟩
theorem rule_32969c8180e7_11 (e : Evidence) (k : Nat) (s : String) (h : check_32969c8180e7_11.items[k]? = some s) :
    (review check_32969c8180e7_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_32969c8180e7_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_32969c8180e7_11 e k s h, applicable check_32969c8180e7_11 e k s h⟩
example : probes check_32969c8180e7_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文节选
第十二条（节选）　公民应当主动维护社区秩序，参与文明社区建设，遵守下列行为规范：（一）不在共用区域堆放、吊挂影响他人生活、危害他人安全的物品；（二）不占用消防通道，不占用他人车位，不妨碍他人正常通行；（三）进行装修装饰作业时，不影响他人正常生活、工作；（四）不擅自接拉电线，不在建筑物共用通道、楼梯间、安全出口等区域停放电动自行车或者为电动自行车充电；（五）其他维护社区秩序的文明行为规范。
逐项履行核对
-/
def check_32969c8180e7_12 : Rule := ⟨.duty, "公民应当主动维护社区秩序，参与文明社区建设，遵守下列行为规范：", ["不在共用区域堆放、吊挂影响他人生活、危害他人安全的物品", "不占用消防通道，不占用他人车位，不妨碍他人正常通行", "进行装修装饰作业时，不影响他人正常生活、工作", "不擅自接拉电线，不在建筑物共用通道、楼梯间、安全出口等区域停放电动自行车或者为电动自行车充电", "其他维护社区秩序的文明行为规范"]⟩
theorem rule_32969c8180e7_12 (e : Evidence) (k : Nat) (s : String) (h : check_32969c8180e7_12.items[k]? = some s) :
    (review check_32969c8180e7_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_32969c8180e7_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_32969c8180e7_12 e k s h, applicable check_32969c8180e7_12 e k s h⟩
example : probes check_32969c8180e7_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文节选
第十三条（节选）　公民应当维护乡村文明，保护乡村环境，遵守下列行为规范：（一）移风易俗，文明节俭操办婚丧事宜，自觉抵制人情风，不参与封建迷信活动；（二）保持房前屋后卫生、整洁，及时清理畜禽粪便；（三）遵守道路交通安全规定，不在道路上打场晒粮、堆放柴草、土石等杂物；（四）不向水体及岸边排放污水、倾倒垃圾；（五）遵守乡村规划，不违法建造、改造房屋；（六）其他维护乡村文明的行为规范。
逐项履行核对
-/
def check_32969c8180e7_13 : Rule := ⟨.duty, "公民应当维护乡村文明，保护乡村环境，遵守下列行为规范：", ["移风易俗，文明节俭操办婚丧事宜，自觉抵制人情风，不参与封建迷信活动", "保持房前屋后卫生、整洁，及时清理畜禽粪便", "遵守道路交通安全规定，不在道路上打场晒粮、堆放柴草、土石等杂物", "不向水体及岸边排放污水、倾倒垃圾", "遵守乡村规划，不违法建造、改造房屋", "其他维护乡村文明的行为规范"]⟩
theorem rule_32969c8180e7_13 (e : Evidence) (k : Nat) (s : String) (h : check_32969c8180e7_13.items[k]? = some s) :
    (review check_32969c8180e7_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_32969c8180e7_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_32969c8180e7_13 e k s h, applicable check_32969c8180e7_13 e k s h⟩
example : probes check_32969c8180e7_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《黄冈市白莲河库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04751cb3e32fb
原文节选
第十一条（节选）　白莲河库区管理机构作为市人民政府的派出机构，履行下列水环境保护职责：（一）贯彻实施库区水环境保护有关的法律法规和政策；（二）保护水资源、保持水质；（三）协助做好库区水环境监测和预警工作；（四）在库区水域及岸线范围内依法行使相对集中行政处罚权；（五）法律法规规定的其他事项。
逐项分工核对
-/
def check_4d5783b3d225_11 : Rule := ⟨.responsibility, "白莲河库区管理机构作为市人民政府的派出机构，履行下列水环境保护职责：", ["贯彻实施库区水环境保护有关的法律法规和政策", "保护水资源、保持水质", "协助做好库区水环境监测和预警工作", "在库区水域及岸线范围内依法行使相对集中行政处罚权", "法律法规规定的其他事项"]⟩
theorem rule_4d5783b3d225_11 (e : Evidence) (k : Nat) (s : String) (h : check_4d5783b3d225_11.items[k]? = some s) :
    (review check_4d5783b3d225_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4d5783b3d225_11 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_4d5783b3d225_11 e k s h, applicable check_4d5783b3d225_11 e k s h⟩
example : probes check_4d5783b3d225_11 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《黄冈市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d18c5c370958
原文节选
第十四条（节选）　公民、法人和其他组织不得实施下列行为：（一）违法在建(构)筑物加层、开挖地下室、在外墙开门开窗搭建建(构)筑物、在公共区域搭建建(构)筑物等;（二）违法改变建（构）筑物规划审批用途；（三）其他违法建设行为。
逐项禁令核对
-/
def check_3d4d48a10e05_14 : Rule := ⟨.prohibition, "公民、法人和其他组织不得实施下列行为：", ["违法在建(构)筑物加层、开挖地下室、在外墙开门开窗搭建建(构)筑物、在公共区域搭建建(构)筑物等", "违法改变建（构）筑物规划审批用途", "其他违法建设行为"]⟩
theorem rule_3d4d48a10e05_14 (e : Evidence) (k : Nat) (s : String) (h : check_3d4d48a10e05_14.items[k]? = some s) :
    (review check_3d4d48a10e05_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3d4d48a10e05_14 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_3d4d48a10e05_14 e k s h, applicable check_3d4d48a10e05_14 e k s h⟩
example : probes check_3d4d48a10e05_14 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
