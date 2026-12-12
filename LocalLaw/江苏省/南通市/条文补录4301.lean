import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第四十七条（节选）　任何单位和个人不得有下列妨碍停车场经营管理秩序的行为：（一）通过擅自设置地桩、地锁等障碍物、擅自施划标线等方式侵占公共场地，作为停车泊位使用；（二）通过擅自圈地、划片等方式侵占公共场地，作为停车泊位收费；（三）擅自利用免费的公共停车场、道路临时停车泊位收费；（四）违反法律、法规规定的其他行为。
逐项禁令核对
-/
def check_ce0b4a0c23b1_47 : Rule := ⟨.prohibition, "任何单位和个人不得有下列妨碍停车场经营管理秩序的行为：", ["通过擅自设置地桩、地锁等障碍物、擅自施划标线等方式侵占公共场地，作为停车泊位使用", "通过擅自圈地、划片等方式侵占公共场地，作为停车泊位收费", "擅自利用免费的公共停车场、道路临时停车泊位收费", "违反法律、法规规定的其他行为"]⟩
theorem rule_ce0b4a0c23b1_47 (e : Evidence) (k : Nat) (s : String) (h : check_ce0b4a0c23b1_47.items[k]? = some s) :
    (review check_ce0b4a0c23b1_47 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ce0b4a0c23b1_47 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_ce0b4a0c23b1_47 e k s h, applicable check_ce0b4a0c23b1_47 e k s h⟩
example : probes check_ce0b4a0c23b1_47 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
原文节选
第五条（节选）　企业应当发挥质量管理主体作用，弘扬张謇式企业家精神和工匠精神，开展下列质量促进活动：（一）制订企业质量发展计划，建设质量文化；（二）加强质量基础设施投入，开展质量技术创新与攻关，提高产品、工程和服务品质；（三）完善质量标准体系，信守质量承诺；（四）实施品牌发展战略，加强知识产权保护，提高竞争力；（五）建立健全质量服务、缺陷产品召回机制，按照规定及时报告质量安全事故；（六）其他质量促进活动。
逐项履行核对
-/
def check_e331550be6ae_5 : Rule := ⟨.duty, "企业应当发挥质量管理主体作用，弘扬张謇式企业家精神和工匠精神，开展下列质量促进活动：", ["制订企业质量发展计划，建设质量文化", "加强质量基础设施投入，开展质量技术创新与攻关，提高产品、工程和服务品质", "完善质量标准体系，信守质量承诺", "实施品牌发展战略，加强知识产权保护，提高竞争力", "建立健全质量服务、缺陷产品召回机制，按照规定及时报告质量安全事故", "其他质量促进活动"]⟩
theorem rule_e331550be6ae_5 (e : Evidence) (k : Nat) (s : String) (h : check_e331550be6ae_5.items[k]? = some s) :
    (review check_e331550be6ae_5 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e331550be6ae_5 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_e331550be6ae_5 e k s h, applicable check_e331550be6ae_5 e k s h⟩
example : probes check_e331550be6ae_5 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
原文节选
第六条（节选）　行业协会等组织应当加强行业自律，开展下列质量促进活动：（一）加强质量公益宣传，提供质量咨询服务，开展技术交流研讨，总结推广行业先进质量管理方法；（二）完善质量信号传递反馈机制，开展产品质量比较试验、综合评价、体验式调查，引导理性消费选择；（三）依法参与质量纠纷调解、重大质量事故调查等活动；（四）及时向有关部门报告发现的质量安全等问题；（五）其他质量促进活动。
逐项履行核对
-/
def check_e331550be6ae_6 : Rule := ⟨.duty, "行业协会等组织应当加强行业自律，开展下列质量促进活动：", ["加强质量公益宣传，提供质量咨询服务，开展技术交流研讨，总结推广行业先进质量管理方法", "完善质量信号传递反馈机制，开展产品质量比较试验、综合评价、体验式调查，引导理性消费选择", "依法参与质量纠纷调解、重大质量事故调查等活动", "及时向有关部门报告发现的质量安全等问题", "其他质量促进活动"]⟩
theorem rule_e331550be6ae_6 (e : Evidence) (k : Nat) (s : String) (h : check_e331550be6ae_6.items[k]? = some s) :
    (review check_e331550be6ae_6 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e331550be6ae_6 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_e331550be6ae_6 e k s h, applicable check_e331550be6ae_6 e k s h⟩
example : probes check_e331550be6ae_6 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
