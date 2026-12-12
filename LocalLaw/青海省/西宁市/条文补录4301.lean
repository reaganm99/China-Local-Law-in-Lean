import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文节选
第二十六条（节选）　用户享有下列权利：（一）安全、连续用水；（二）使用符合国家生活饮用水卫生标准的水；（三）查询用水业务办理、用水量、水质、水价和水费信息；（四）对供水服务有异议的，可以向供水行政主管部门或者供水企业投诉；（五）法律、法规规定的其他权利。
逐项权利核对
-/
def check_a9b90ffd6e59_26 : Rule := ⟨.right, "用户享有下列权利：", ["安全、连续用水", "使用符合国家生活饮用水卫生标准的水", "查询用水业务办理、用水量、水质、水价和水费信息", "对供水服务有异议的，可以向供水行政主管部门或者供水企业投诉", "法律、法规规定的其他权利"]⟩
theorem rule_a9b90ffd6e59_26 (e : Evidence) (k : Nat) (s : String) (h : check_a9b90ffd6e59_26.items[k]? = some s) :
    (review check_a9b90ffd6e59_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a9b90ffd6e59_26 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_a9b90ffd6e59_26 e k s h, applicable check_a9b90ffd6e59_26 e k s h⟩
example : probes check_a9b90ffd6e59_26 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文节选
第二十一条（节选）　旅行社为旅游者提供包价旅游合同的产品和服务不得有下列情形：（一）未与旅游者签订书面包价旅游合同；（二）在旅游行程开始前未向旅游者提供双方签订的符合法律、法规规定的包价旅游合同文本；（三）未经旅游者书面同意，委托其他旅行社接待旅游者；（四）未经旅游者同意，擅自变更旅游行程安排；（五）向旅游者索取包价旅游合同以外的费用；（六）获取其他经营者给予的人头费、停车费、购物返利等不正当利益；（七）使用未取得旅游客运资质的交通工具；（八）对旅游者隐瞒接受委托的旅行社的相关信息；（九）以不合理的低价组织旅游活动或者为组团社组织的不合理低价旅游团队提供地接服务；（十）擅自指定购物场所；（十一）欺骗、胁迫旅游者购物或者参加需要另行付费的游览项目；（十二）违反法律、法规规定的其他行为。
逐项禁令核对
-/
def check_282bce5024c0_21 : Rule := ⟨.prohibition, "旅行社为旅游者提供包价旅游合同的产品和服务不得有下列情形：", ["未与旅游者签订书面包价旅游合同", "在旅游行程开始前未向旅游者提供双方签订的符合法律、法规规定的包价旅游合同文本", "未经旅游者书面同意，委托其他旅行社接待旅游者", "未经旅游者同意，擅自变更旅游行程安排", "向旅游者索取包价旅游合同以外的费用", "获取其他经营者给予的人头费、停车费、购物返利等不正当利益", "使用未取得旅游客运资质的交通工具", "对旅游者隐瞒接受委托的旅行社的相关信息", "以不合理的低价组织旅游活动或者为组团社组织的不合理低价旅游团队提供地接服务", "擅自指定购物场所", "欺骗、胁迫旅游者购物或者参加需要另行付费的游览项目", "违反法律、法规规定的其他行为"]⟩
theorem rule_282bce5024c0_21 (e : Evidence) (k : Nat) (s : String) (h : check_282bce5024c0_21.items[k]? = some s) :
    (review check_282bce5024c0_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_282bce5024c0_21 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_282bce5024c0_21 e k s h, applicable check_282bce5024c0_21 e k s h⟩
example : probes check_282bce5024c0_21 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文节选
第二十三条（节选）　景区、景点经营不得有下列情形：（一）超过景区主管部门核定的最大承载量接待旅游者；（二）使用未取得许可生产并经检验合格的特种设备；（三）特种设备的安全管理人员、作业人员未按照国家有关规定取得相应资格，且未经必要的安全教育和技能培训从事相关工作；（四）捆绑销售或者变相涨价；（五）利用公共资源建设的景区门票不执行政府定价或者政府指导价；（六）未经许可经营高空、高速、水上、潜水、探险等高风险旅游项目；（七）未在大型游乐设施的入口处等显著位置张贴乘客须知、安全注意事项和警示标志、注明设备的运动特点、乘客范围、禁忌事宜等；（八）未开展应急救援预案演练；（九）未落实垃圾分类相关规定；（十）违反法律、法规规定的其他行为。
逐项禁令核对
-/
def check_282bce5024c0_23 : Rule := ⟨.prohibition, "景区、景点经营不得有下列情形：", ["超过景区主管部门核定的最大承载量接待旅游者", "使用未取得许可生产并经检验合格的特种设备", "特种设备的安全管理人员、作业人员未按照国家有关规定取得相应资格，且未经必要的安全教育和技能培训从事相关工作", "捆绑销售或者变相涨价", "利用公共资源建设的景区门票不执行政府定价或者政府指导价", "未经许可经营高空、高速、水上、潜水、探险等高风险旅游项目", "未在大型游乐设施的入口处等显著位置张贴乘客须知、安全注意事项和警示标志、注明设备的运动特点、乘客范围、禁忌事宜等", "未开展应急救援预案演练", "未落实垃圾分类相关规定", "违反法律、法规规定的其他行为"]⟩
theorem rule_282bce5024c0_23 (e : Evidence) (k : Nat) (s : String) (h : check_282bce5024c0_23.items[k]? = some s) :
    (review check_282bce5024c0_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_282bce5024c0_23 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_282bce5024c0_23 e k s h, applicable check_282bce5024c0_23 e k s h⟩
example : probes check_282bce5024c0_23 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第十五条（节选）　业主在物业管理活动中，享有下列权利：（一）按照物业服务合同的约定，接受物业服务人提供的服务；（二）提议召开业主大会会议，并就物业管理的有关事项提出建议；（三）提出制定和修改管理规约、业主大会议事规则的建议；（四）参加业主大会会议，行使投票权；（五）选举业主委员会成员，并享有被选举权；（六）监督业主委员会或者物业管理委员会的工作；（七）监督物业服务人履行物业服务合同；（八）对物业共有共用区域、部位或者设施设备和相关场地使用情况以及业主共有资金管理使用享有知情权、监督权和收益权；（九）监督专项维修资金的管理和使用；（十）法律、法规规定的其他权利。
逐项权利核对
-/
def check_0e50ab69a8e7_15 : Rule := ⟨.right, "业主在物业管理活动中，享有下列权利：", ["按照物业服务合同的约定，接受物业服务人提供的服务", "提议召开业主大会会议，并就物业管理的有关事项提出建议", "提出制定和修改管理规约、业主大会议事规则的建议", "参加业主大会会议，行使投票权", "选举业主委员会成员，并享有被选举权", "监督业主委员会或者物业管理委员会的工作", "监督物业服务人履行物业服务合同", "对物业共有共用区域、部位或者设施设备和相关场地使用情况以及业主共有资金管理使用享有知情权、监督权和收益权", "监督专项维修资金的管理和使用", "法律、法规规定的其他权利"]⟩
theorem rule_0e50ab69a8e7_15 (e : Evidence) (k : Nat) (s : String) (h : check_0e50ab69a8e7_15.items[k]? = some s) :
    (review check_0e50ab69a8e7_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0e50ab69a8e7_15 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_0e50ab69a8e7_15 e k s h, applicable check_0e50ab69a8e7_15 e k s h⟩
example : probes check_0e50ab69a8e7_15 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第二十八条（节选）　业主委员会委员、候补委员应当符合下列条件：（一）具有完全民事行为能力;（二）遵守国家有关法律、法规、管理规约、业主大会议事规则，模范履行业主义务;（三）热心公益事业，责任心强，公正廉洁;（四）具有一定的组织能力和文化水平;（五）具有与履行职责相适应的工作时间;（六）本人及其近亲属未在本物业管理区域内的物业服务企业从事物业服务；（七）个人无不良信用信息，未被列入严重失信主体名单。
逐项履行核对
-/
def check_0e50ab69a8e7_28 : Rule := ⟨.duty, "业主委员会委员、候补委员应当符合下列条件：", ["具有完全民事行为能力", "遵守国家有关法律、法规、管理规约、业主大会议事规则，模范履行业主义务", "热心公益事业，责任心强，公正廉洁", "具有一定的组织能力和文化水平", "具有与履行职责相适应的工作时间", "本人及其近亲属未在本物业管理区域内的物业服务企业从事物业服务", "个人无不良信用信息，未被列入严重失信主体名单"]⟩
theorem rule_0e50ab69a8e7_28 (e : Evidence) (k : Nat) (s : String) (h : check_0e50ab69a8e7_28.items[k]? = some s) :
    (review check_0e50ab69a8e7_28 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0e50ab69a8e7_28 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_0e50ab69a8e7_28 e k s h, applicable check_0e50ab69a8e7_28 e k s h⟩
example : probes check_0e50ab69a8e7_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
