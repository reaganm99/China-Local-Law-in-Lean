import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《淮北市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd
原文节选
第十八条（节选）　村民委员会、居民委员会应当协助政府做好下列居家养老服务工作：（一）登记居家老年人基本信息，了解服务需求，收集意见建议，宣传居家养老服务政策，提供居家养老服务信息；（二）协助建立老年人互助组织，开展居家养老志愿服务和老年人文化、体育和健身等活动;（三）教育和引导村民、居民依法履行赡养和扶养义务；（四）其他居家养老服务相关工作。
逐项履行核对
-/
def check_3ac151d1dd43_18 : Rule := ⟨.duty, "村民委员会、居民委员会应当协助政府做好下列居家养老服务工作：", ["登记居家老年人基本信息，了解服务需求，收集意见建议，宣传居家养老服务政策，提供居家养老服务信息", "协助建立老年人互助组织，开展居家养老志愿服务和老年人文化、体育和健身等活动", "教育和引导村民、居民依法履行赡养和扶养义务", "其他居家养老服务相关工作"]⟩
theorem rule_3ac151d1dd43_18 (e : Evidence) (k : Nat) (s : String) (h : check_3ac151d1dd43_18.items[k]? = some s) :
    (review check_3ac151d1dd43_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3ac151d1dd43_18 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_3ac151d1dd43_18 e k s h, applicable check_3ac151d1dd43_18 e k s h⟩
example : probes check_3ac151d1dd43_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《淮北市建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc61f7e67077c
原文节选
第十条（节选）　建筑装饰装修活动中,禁止下列行为:（一）未经原设计单位或者具有相应资质等级的设计单位提出设计方案,擅自实施涉及建筑主体、承重结构变动的装修工程；（二）在装修过程中，擅自变动房屋建筑主体和承重结构；（三）损坏建筑物原有公共节能设施和无障碍设施；（四）侵占公共空间或者损害公共部位和设施；（五）改变建筑物、构筑物结构和配套设施,侵害他人合法权益;（六）在建筑物底层开挖拓展使用空间；（七）未经燃气企业同意擅自拆卸、改装燃气管道或者设施；（八）未经自然资源和规划部门批准，擅自搭建建筑物、构筑物或者改变建筑物使用功能、原外观设计；（九）擅自拆除与消防安全有关的建筑设施、建筑构配件；（十）其他影响建筑物、构筑物结构或者使用安全的行为。
逐项禁令核对
-/
def check_0ce9a52758d8_10 : Rule := ⟨.prohibition, "建筑装饰装修活动中,禁止下列行为:", ["未经原设计单位或者具有相应资质等级的设计单位提出设计方案,擅自实施涉及建筑主体、承重结构变动的装修工程", "在装修过程中，擅自变动房屋建筑主体和承重结构", "损坏建筑物原有公共节能设施和无障碍设施", "侵占公共空间或者损害公共部位和设施", "改变建筑物、构筑物结构和配套设施,侵害他人合法权益", "在建筑物底层开挖拓展使用空间", "未经燃气企业同意擅自拆卸、改装燃气管道或者设施", "未经自然资源和规划部门批准，擅自搭建建筑物、构筑物或者改变建筑物使用功能、原外观设计", "擅自拆除与消防安全有关的建筑设施、建筑构配件", "其他影响建筑物、构筑物结构或者使用安全的行为"]⟩
theorem rule_0ce9a52758d8_10 (e : Evidence) (k : Nat) (s : String) (h : check_0ce9a52758d8_10.items[k]? = some s) :
    (review check_0ce9a52758d8_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0ce9a52758d8_10 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_0ce9a52758d8_10 e k s h, applicable check_0ce9a52758d8_10 e k s h⟩
example : probes check_0ce9a52758d8_10 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《淮北市建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc61f7e67077c
原文节选
第二十一条（节选）　物业服务企业在装饰装修管理活动中,不得有下列行为:（一）指派装饰装修企业或者限制其他装饰装修企业及施工作业人员进入本物业管理区域;（二）强行推销装饰装修材料或者限制装修人购置的装饰装修材料进入本物业管理区域;（三）违背装修人意愿直接或者间接提供各种与装饰装修活动相关的有偿服务;（四）违反约定收取装修保证金、押金等性质的费用。
逐项禁令核对
-/
def check_0ce9a52758d8_21 : Rule := ⟨.prohibition, "物业服务企业在装饰装修管理活动中,不得有下列行为:", ["指派装饰装修企业或者限制其他装饰装修企业及施工作业人员进入本物业管理区域", "强行推销装饰装修材料或者限制装修人购置的装饰装修材料进入本物业管理区域", "违背装修人意愿直接或者间接提供各种与装饰装修活动相关的有偿服务", "违反约定收取装修保证金、押金等性质的费用"]⟩
theorem rule_0ce9a52758d8_21 (e : Evidence) (k : Nat) (s : String) (h : check_0ce9a52758d8_21.items[k]? = some s) :
    (review check_0ce9a52758d8_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0ce9a52758d8_21 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_0ce9a52758d8_21 e k s h, applicable check_0ce9a52758d8_21 e k s h⟩
example : probes check_0ce9a52758d8_21 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
