# 咸阳市地方性法规

[返回陕西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **13 件**。其中 13 件合计 **578 条**，0 件条数待核。已开始 13 件，含 543 条规则和 13 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [咸阳市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f)

索引公布日 2025-05-29，施行日 2025-09-01。

> 第三条　坚持市场化、法治化、国际化原则，充分发挥市场在资源配置中的决定性作用，降低制度性交易成本，为各类市场主体营造公平竞争的市场环境、高效便利的政务环境、公正透明的法治环境，激发市场活力和社会创造力，增强发展动力。

[第 3 条 · 营商环境原则 · 查看 Lean 形式化](咸阳市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 营商环境原则。市场化、法治化和国际化共同构成条文明列的原则。 -/
def states_all_principles (marketOriented lawBased international : Bool) : Bool :=
  marketOriented && lawBased && international

theorem states_all_principles_requires_international (marketOriented lawBased : Bool) :
    states_all_principles marketOriented lawBased false = false := by
  simp [states_all_principles]

example : states_all_principles true true true = true := by decide
example : states_all_principles true true false = false := by decide
```

</details>

> 第十五条　加强园区营商环境建设，推行服务管家机制，围绕园区企业开办、融资信贷、贸易投资、纠纷解决、企业退出等方面建立全生命周期服务模式。对企业注册登记、证照办理、政策落实、劳务信息、科技创新、专利申请等事项开展个性化、差异化帮办代办等服务。

[第 15 条 · 园区服务管家 · 查看 Lean 形式化](咸阳市优化营商环境条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 园区服务管家。以园区企业开办、融资信贷、贸易投资、纠纷解决和退出识别所列企业全生命周期事项。 -/
def is_park_service_stage (startup financing tradeInvestment disputeResolution exit : Bool) : Bool :=
  startup || financing || tradeInvestment || disputeResolution || exit

theorem is_park_service_stage_accepts_exit (startup financing tradeInvestment disputeResolution : Bool) :
    is_park_service_stage startup financing tradeInvestment disputeResolution true = true := by
  simp [is_park_service_stage, Bool.or_assoc]

example : is_park_service_stage false false false false true = true := by decide
example : is_park_service_stage false false false false false = false := by decide
```

</details>

> 第十八条　强化公平竞争审查，建立举报处理和回应机制，定期公布审查结果。加强反垄断和反不正当竞争执法，清理取消企业在资质资格获取、招标投标、政府采购、权益保护等方面存在的差别化待遇，防止通过划分企业等级、增设证明事项、设立项目库、注册、认证、认定等滥用行政权力的行为排除和限制竞争。

[第 18 条 · 公平竞争审查 · 查看 Lean 形式化](咸阳市优化营商环境条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公平竞争审查。将审查结果定期公布与举报处理回应机制结合，用以判定两项程序安排是否齐备。 -/
def has_review_accountability (reportHandlingAndResponse regularPublication : Bool) : Bool :=
  reportHandlingAndResponse && regularPublication

theorem has_review_accountability_requires_regularPublication (reportHandlingAndResponse : Bool) :
    has_review_accountability reportHandlingAndResponse false = false := by
  simp [has_review_accountability]

example : has_review_accountability true true = true := by decide
example : has_review_accountability true false = false := by decide
```

</details>

> 第十九条　推进政府采购电子化交易，简化政府采购工作流程，加大信息公开力度，依法保障各类市场主体平等参与政府采购活动的权利，降低政府采购成本。落实采购人主体责任，优化监管模式，推进政府采购智慧监管，压缩采购合同签订、履约验收和采购资金支付周期。

[第 19 条 · 政府采购履约过程 · 查看 Lean 形式化](咸阳市优化营商环境条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府采购履约过程。合同签订、履约验收和资金支付都在压缩周期的要求内。 -/
def is_procurement_cycle_stage (contractSigning performanceAcceptance payment : Bool) : Bool :=
  contractSigning || performanceAcceptance || payment

theorem is_procurement_cycle_stage_accepts_payment (contractSigning performanceAcceptance : Bool) :
    is_procurement_cycle_stage contractSigning performanceAcceptance true = true := by
  simp [is_procurement_cycle_stage]

example : is_procurement_cycle_stage false false true = true := by decide
example : is_procurement_cycle_stage false false false = false := by decide
```

</details>

> 第二十条　完善人力资源管理服务机制，优化人力资源配置，保障市场主体用工稳定。
> 降低人力资源服务机构市场准入门槛，建立劳动力市场信用体系并实现跨地区、跨业务共享。构建和谐劳动关系，引导大中型企业配备劳动关系协调员，为新注册企业提供用工指导，提高用工管理水平，畅通劳动者维权渠道。

[第 20 条 · 信用体系的信息共享 · 查看 Lean 形式化](咸阳市优化营商环境条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信用体系的信息共享。劳动力市场信用体系的信息共享涉及跨地区、跨业务两个维度。 -/
def has_credit_sharing_dimensions (acrossRegions acrossBusinessLines : Bool) : Bool :=
  acrossRegions && acrossBusinessLines

theorem has_credit_sharing_dimensions_requires_acrossBusinessLines (acrossRegions : Bool) :
    has_credit_sharing_dimensions acrossRegions false = false := by
  simp [has_credit_sharing_dimensions]

example : has_credit_sharing_dimensions true true = true := by decide
example : has_credit_sharing_dimensions true false = false := by decide
```

</details>

> 第二十三条　优化市场主体注销办理流程，精简申请材料、压缩办理时间、降低注销成本，依托国家企业信用信息公示系统，推广实施经营主体注销电子化登记。

[第 23 条 · 注销电子化登记 · 查看 Lean 形式化](咸阳市优化营商环境条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 注销电子化登记。条文以国家企业信用信息公示系统为载体推广经营主体注销电子化登记。 -/
def is_electronic_cancellation_measure (electronicCancellation usesNationalDisclosureSystem : Bool) : Bool :=
  electronicCancellation && usesNationalDisclosureSystem

theorem is_electronic_cancellation_measure_requires_usesNationalDisclosureSystem (electronicCancellation : Bool) :
    is_electronic_cancellation_measure electronicCancellation false = false := by
  simp [is_electronic_cancellation_measure]

example : is_electronic_cancellation_measure true true = true := by decide
example : is_electronic_cancellation_measure true false = false := by decide
```

</details>

> 第三十二条　建立和完善政务服务事项容缺受理制度，对风险可控、纠错成本低且能够通过事中、事后监管有效防范风险的政务服务事项，实行容缺受理机制。

[第 32 条 · 容缺受理条件 · 查看 Lean 形式化](咸阳市优化营商环境条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 容缺受理条件。容缺受理针对风险可控、纠错成本低且能够通过事中事后监管防范风险的政务服务事项。 -/
def allows_acceptance_with_missing_materials (riskControllable correctionLowCost effectiveSupervision : Bool) : Bool :=
  riskControllable && correctionLowCost && effectiveSupervision

theorem allows_acceptance_with_missing_materials_requires_effectiveSupervision (riskControllable correctionLowCost : Bool) :
    allows_acceptance_with_missing_materials riskControllable correctionLowCost false = false := by
  simp [allows_acceptance_with_missing_materials]

example : allows_acceptance_with_missing_materials true true true = true := by decide
example : allows_acceptance_with_missing_materials true true false = false := by decide
```

</details>

> 第三十四条　本市全面推行证明事项和涉企经营许可事项告知承诺制，但直接涉及国家安全、国家秘密、公共安全、金融业审慎监管、生态环境保护和直接关系人身健康、生命财产安全等行业、领域除外。
> 申请人的承诺和履约信息共享至本省信用信息平台，作为差异化分类监管的重要依据。

[第 34 条 · 证明事项与涉企经营许可的告知承诺 · 查看 Lean 形式化](咸阳市优化营商环境条例.lean#L117)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 证明事项与涉企经营许可的告知承诺。事项属于证明或涉企经营许可且未落入法定除外范围时，纳入本市推行范围。是否除外由输入标明。 -/
def is_commitment_eligible (coveredMatter outsideExceptions : Bool) : Bool :=
  coveredMatter && outsideExceptions

theorem is_commitment_eligible_requires_outsideExceptions (coveredMatter : Bool) :
    is_commitment_eligible coveredMatter false = false := by
  simp [is_commitment_eligible]

example : is_commitment_eligible true true = true := by decide
example : is_commitment_eligible true false = false := by decide
```

</details>

> 第四十九条　完善调解、仲裁、行政裁决、行政复议、诉讼等有机衔接、相互协调的多元化纠纷解决机制，发挥各级非诉讼争议解决中心功能，支持在金融、建设工程、知识产权等专业领域建立纠纷解决机构，为当事人提供高效、便捷的纠纷解决途径。

[第 49 条 · 多元化纠纷解决 · 查看 Lean 形式化](咸阳市优化营商环境条例.lean#L133)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 多元化纠纷解决。识别条文列举的五类相互衔接的纠纷解决途径。 -/
def is_listed_dispute_route (mediation arbitration administrativeAdjudication administrativeReconsideration litigation : Bool) : Bool :=
  mediation || arbitration || administrativeAdjudication || administrativeReconsideration || litigation

theorem is_listed_dispute_route_accepts_litigation (mediation arbitration administrativeAdjudication administrativeReconsideration : Bool) :
    is_listed_dispute_route mediation arbitration administrativeAdjudication administrativeReconsideration true = true := by
  simp [is_listed_dispute_route, Bool.or_assoc]

example : is_listed_dispute_route false false false false true = true := by decide
example : is_listed_dispute_route false false false false false = false := by decide
```

</details>

> 第五十五条　推进本市与西安市在下列事项中协同开展高效便捷的跨区域政务环境建设：
> （一）政务服务标准化的建设、政务服务无差别的受理、同标准的办理；
> （二）跨区域通办政务服务事项范围的完善，联网通办的推行；
> （三）数据资源共享平台的建设、政务服务信息系统整合的对接和政务服务结果的联网互认；
> （四）政务服务热线的联动，全天候受理和快速处理反馈市场主体诉求。

[第 55 条 · 跨区域服务同标准 · 查看 Lean 形式化](咸阳市优化营商环境条例.lean#L148)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨区域服务同标准。第一项同时列明服务标准化、无差别受理、同标准办理。 -/
def has_cross_region_service_standards (standardizedService equalAcceptance sameProcessingStandards : Bool) : Bool :=
  standardizedService && equalAcceptance && sameProcessingStandards

theorem has_cross_region_service_standards_requires_sameProcessingStandards (standardizedService equalAcceptance : Bool) :
    has_cross_region_service_standards standardizedService equalAcceptance false = false := by
  simp [has_cross_region_service_standards]

example : has_cross_region_service_standards true true true = true := by decide
example : has_cross_region_service_standards true true false = false := by decide
```

</details>

> 第五十六条　推进本市与西安市在下列事项中协同开展统一开放的跨区域市场环境建设：
> （一）市场准入和商事登记制度的完善，构建一体化服务体系；
> （二）产业集聚扶持共享政策的制定，建设西安—咸阳一体化产业公共服务平台；
> （三）信用体系的建设，构建公共信用制度；
> （四）科技创新投融资体系的建设，促进区域内市场主体融资便利化，鼓励支持金融机构加强跨区域合作；
> （五）加强科技创新的合作，依托秦创原创新驱动平台，促进创新政策的协同、创新资源的共享、创新成果的转化。

[第 56 条 · 跨区域科技创新合作 · 查看 Lean 形式化](咸阳市优化营商环境条例.lean#L167)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨区域科技创新合作。第五项在秦创原平台上推进创新政策协同、资源共享和成果转化。 -/
def has_innovation_cooperation_elements (policyCoordination resourceSharing resultsTransfer : Bool) : Bool :=
  policyCoordination && resourceSharing && resultsTransfer

theorem has_innovation_cooperation_elements_requires_resultsTransfer (policyCoordination resourceSharing : Bool) :
    has_innovation_cooperation_elements policyCoordination resourceSharing false = false := by
  simp [has_innovation_cooperation_elements]

example : has_innovation_cooperation_elements true true true = true := by decide
example : has_innovation_cooperation_elements true true false = false := by decide
```

</details>

> 第五十七条　推进本市与西安市在下列事项中协同开展公平公正的跨区域法治环境建设：
> （一）制定与市场主体生产经营活动密切相关的地方性法规、规章、规范性文件；
> （二）监管执法的协同，监管规则标准的统一，联动执法的配合，监管执法信息的公开共享；
> （三）破产案件的协作和信息共享；
> （四）跨区域知识产权保护平台建设。

[第 57 条 · 跨区域法治协同 · 查看 Lean 形式化](咸阳市优化营商环境条例.lean#L187)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨区域法治协同。协调范围包括与市场主体经营密切相关的制度制定、监管执法、破产协作和知识产权保护平台。 -/
def is_cross_region_legal_item (businessRelatedRulemaking enforcementCoordination bankruptcyCooperation ipProtectionPlatform : Bool) : Bool :=
  businessRelatedRulemaking || enforcementCoordination || bankruptcyCooperation || ipProtectionPlatform

theorem is_cross_region_legal_item_accepts_ipProtectionPlatform (businessRelatedRulemaking enforcementCoordination bankruptcyCooperation : Bool) :
    is_cross_region_legal_item businessRelatedRulemaking enforcementCoordination bankruptcyCooperation true = true := by
  simp [is_cross_region_legal_item, Bool.or_assoc]

example : is_cross_region_legal_item false false false true = true := by decide
example : is_cross_region_legal_item false false false false = false := by decide
```

</details>

### [咸阳市促进中医药发展若干规定](https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa29b4a52d12)

索引公布日 2025-03-27，施行日 2025-07-01。

> 第一条　为了促进中医药传承创新发展，建设中医药强市，保护人民健康，根据《中华人民共和国中医药法》《陕西省中医药条例》等法律法规，结合本市实际，制定本规定。

[第 1 条 · 立法目的 · 查看 Lean 形式化](咸阳市促进中医药发展若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。用独立标志表示促进传承创新发展、建设中医药强市和保护人民健康三个目标。 -/
def states_all_purposes (inheritanceAndInnovation strongCity publicHealth : Bool) : Bool :=
  inheritanceAndInnovation && strongCity && publicHealth

theorem states_all_purposes_requires_publicHealth (inheritanceAndInnovation strongCity : Bool) :
    states_all_purposes inheritanceAndInnovation strongCity false = false := by
  simp [states_all_purposes]

example : states_all_purposes true true true = true := by decide
example : states_all_purposes true true false = false := by decide
```

</details>

> 第五条　支持在咸省属中医药大学创建国家双一流大学，发挥在咸省属中医药大学及其附属医院、中医药博物馆优势，建设中医药产业园、中医药科技园、中医药文化产业园，支持符合条件的县（市、区）建设健康产业园等中医药产业集群。
> 聚焦中药材种植养殖加工、中药制造、中医医疗、中医药科研和人才培养，推进政校企院联动，打造一批有影响力的名企、名药、名院、名科、名医及文化宣传教育基地，构建咸阳中医药特色品牌。

[第 5 条 · 县级产业园建设支持 · 查看 Lean 形式化](咸阳市促进中医药发展若干规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级产业园建设支持。用县级辖区和符合条件标志识别条文明确列举的支持对象。 -/
def is_county_park_support_target (countyLevel qualified : Bool) : Bool :=
  countyLevel && qualified

theorem is_county_park_support_target_requires_qualified (countyLevel : Bool) :
    is_county_park_support_target countyLevel false = false := by
  simp [is_county_park_support_target]

example : is_county_park_support_target true true = true := by decide
example : is_county_park_support_target true false = false := by decide
```

</details>

> 第六条　卫生健康主管部门应当会同发展改革、财政等部门采取下列措施，完善中医药服务体系，加强中医药服务能力建设：
> （一）支持县（市、区）中医医院改善办院条件，培育中医优势专科，提升急诊急救能力，加强老年病科、康复科、治未病科等科室建设，推动县级中医医院逐步达到二级甲等以上水平；
> （二）支持政府举办的综合医院、专科医院、妇幼保健机构和有条件的专科医院建立中西医协同发展机制和多学科诊疗体系，设置中医床位和中药房，加强其他临床科室中医药服务能力建设；
> （三）支持镇卫生院和社区卫生服务中心申报建设示范中医馆；
> （四）支持有条件的村卫生室、社区卫生服务站申报建设中医阁（堂）；
> （五）支持民营特色医疗机构建设中医学术流派传承工作室，加入中医药学会等组织，开展交流合作；
> （六）法律、法规规定的其他措施。

[第 6 条 · 中医阁申报建设支持 · 查看 Lean 形式化](咸阳市促进中医药发展若干规定.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中医阁申报建设支持。条文第四项将有条件的村卫生室和社区卫生服务站列为支持对象。这里由输入标识机构属于这两类之一。 -/
def is_declaration_support_target (listedPrimaryCareSite qualified : Bool) : Bool :=
  listedPrimaryCareSite && qualified

theorem is_declaration_support_target_requires_qualified (listedPrimaryCareSite : Bool) :
    is_declaration_support_target listedPrimaryCareSite false = false := by
  simp [is_declaration_support_target]

example : is_declaration_support_target true true = true := by decide
example : is_declaration_support_target true false = false := by decide
```

</details>

> 第十一条　农业农村主管部门应当会同林业、自然资源、科学技术、财政、发展改革、市场监督管理等部门采取下列措施，促进中药材种植养殖发展：
> （一）科学利用符合规定的林地、荒山、荒坡、园地、草地等土质资源发展中药材生态种植，探索粮药、果药、林药、药药间作套种模式，结合当地水土、气候和市场需求，扩大中药材种植面积；
> （二）培育丹参、连翘、荆芥、金银花、柴胡等优势种植品种，支持申请国家农产品地理标志、申报国家地理标志保护产品，注册地理标志商标，打造咸阳特色秦药品牌；
> （三）支持建设中药材良种繁育基地、种植养殖基地和初加工基地，加强基地基础设施建设，推广采用绿色、有机农产品标准进行种植养殖，推进中药材种植养殖和加工标准化、规模化、集约化；
> （四）支持成立中药材种植养殖行业协会，指导科学种植养殖，适时采收，如法加工，合理储运；
> （五）支持与大专院校和科研院所开展技术合作，培养中药材标准化种植养殖能手、产地初加工实用技术骨干，培育农业科技特派员；
> （六）法律、法规规定的其他措施。

[第 11 条 · 特色秦药品牌的地理标志支持 · 查看 Lean 形式化](咸阳市促进中医药发展若干规定.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特色秦药品牌的地理标志支持。本条只表示对优势种植品种申请地理标志保护产品的支持事项。 -/
def is_gi_application_support_item (advantageousVariety seeksProtectedProduct : Bool) : Bool :=
  advantageousVariety && seeksProtectedProduct

theorem is_gi_application_support_item_requires_seeksProtectedProduct (advantageousVariety : Bool) :
    is_gi_application_support_item advantageousVariety false = false := by
  simp [is_gi_application_support_item]

example : is_gi_application_support_item true true = true := by decide
example : is_gi_application_support_item true false = false := by decide
```

</details>

> 第十二条　市、县（市、区）人民政府及其有关部门应当采取下列措施，促进中医药产业发展：
> （一）支持中药企业采用协议委托、定向采购或者牵头组建中药材种植养殖专业合作社等方式，开展定制化生产、订单化销售，向中药材产地延伸产业链；
> （二）鼓励高等院校、科研机构、医疗机构、中药生产企业运用现代科学技术和传统中药研究方法，开展中药材、中药饮片、中成药的研究开发和临床应用，支持中药生产企业生产中药配方颗粒，支持运用传统工艺炮制中药饮片；
> （三）支持中医药企业自主研发或者基于中医经典名方、名老中医经验方、医疗机构中药制剂等研发中药新药，运用新技术、新工艺、新剂型改良已上市中药品种，开展中医医疗器械和中药制药设备研发；
> （四）鼓励以中药材为原材料的药膳、食品、化妆品、保健品、中兽药等新产品的研究开发和市场推广，延伸中医药产业链；
> （五）加强中药资源循环利用研究，对医疗机构、中药工业等产生的非药用部位、废弃物、副产物等实现高值化利用，推进中药产业绿色发展；
> （六）鼓励挖掘中医药文化旅游资源，开发旬邑、永寿、彬州等县（市、区）的中药材观赏、康养保健、科普研学等项目，推动中医药旅游与乡村旅游、研学旅游融合发展；
> （七）法律、法规规定的其他措施。

[第 12 条 · 文化旅游资源开发 · 查看 Lean 形式化](咸阳市促进中医药发展若干规定.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文化旅游资源开发。用康养、观赏、研学等项目是否属于第六项所述文化旅游项目，以及是否以中医药文化旅游资源为基础两个标志识别该项。 -/
def is_cultural_tourism_item (usesCulturalResources listedTourismProject : Bool) : Bool :=
  usesCulturalResources && listedTourismProject

theorem is_cultural_tourism_item_requires_listedTourismProject (usesCulturalResources : Bool) :
    is_cultural_tourism_item usesCulturalResources false = false := by
  simp [is_cultural_tourism_item]

example : is_cultural_tourism_item true true = true := by decide
example : is_cultural_tourism_item true false = false := by decide
```

</details>

> 第十三条　科学技术、工业和信息化、财政等主管部门应当加快中药科技型企业培育，对新建成的科研平台按照有关规定给予奖励。
> 对新认定的省级“工业精品”以及通过国家级两化融合贯标认证并获得证书和通过国家级数据能力成熟度评估贯标三级、二级认证并获得证书等的中药企业按照有关规定给予奖励。
> 对新认定的国家级和省级技术创新示范企业、质量标杆企业、工业品牌培育试点示范企业、服务型制造试点示范企业、工业设计中心和省级专精特新中小企业、民营经济转型升级示范企业等中药企业按照有关规定给予奖励。

[第 13 条 · 认证相关奖励类型 · 查看 Lean 形式化](咸阳市促进中医药发展若干规定.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 认证相关奖励类型。第二款列举取得国家级两化融合贯标认证证书的中药企业，实际奖励依照有关规定。 -/
def is_integration_certification_reward_type (medicineEnterprise hasNationalIntegrationCertificate : Bool) : Bool :=
  medicineEnterprise && hasNationalIntegrationCertificate

theorem is_integration_certification_reward_type_requires_hasNationalIntegrationCertificate (medicineEnterprise : Bool) :
    is_integration_certification_reward_type medicineEnterprise false = false := by
  simp [is_integration_certification_reward_type]

example : is_integration_certification_reward_type true true = true := by decide
example : is_integration_certification_reward_type true false = false := by decide
```

</details>

> 第十五条　科学技术主管部门应当支持高校科研院所产学研合作，建设中医药实验室、中药创新共性技术研发平台、中医药医工交叉研究院、现代中医药概念验证中心及中试基地、“一带一路”中医药科研合作平台和国际交流项目，支持中药资源产业化协同创新中心与中医药企业开展协同创新，推动校院企合作创新，提升中医药产业发展水平。
> 科学技术、卫生健康等主管部门应当支持高等院校、科研机构、医疗机构、企业等围绕基础研究、临床研究、中医康养等方面加强中医药科研工作，推动中医药科技成果转化。

[第 15 条 · 产学研合作支持 · 查看 Lean 形式化](咸阳市促进中医药发展若干规定.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产学研合作支持。以高校科研院所产学研合作及项目属于本条所列建设方向作为该类科研建设支持的标志。 -/
def is_research_cooperation_item (universityInstituteCollaboration listedProject : Bool) : Bool :=
  universityInstituteCollaboration && listedProject

theorem is_research_cooperation_item_requires_listedProject (universityInstituteCollaboration : Bool) :
    is_research_cooperation_item universityInstituteCollaboration false = false := by
  simp [is_research_cooperation_item]

example : is_research_cooperation_item true true = true := by decide
example : is_research_cooperation_item true false = false := by decide
```

</details>

> 第十八条　卫生健康、人力资源和社会保障等主管部门应当采取下列措施，发挥我市名中医优势，促进名中医学术经验传承：
> （一）支持特色中医学术流派传承工作室建设，依法保护中医流派知识产权；
> （二）培育新建一批中医学术流派传承工作室，鼓励、支持传承人开展传承活动，收集整理并妥善保存有关学术资料，培养后继人才；
> （三）支持中、省名中医在各级医疗机构设立工作站；
> （四）开展市级名中医评选工作，建设市级名中医工作室；
> （五）建立县（市、区）中医医院基层名老中医药专家工作室；
> （六）建立健全卫生健康主管部门统筹，各医疗机构和中医药学会领办、基层医疗机构广泛参与的名中医学术经验传承机制。

[第 18 条 · 市级名中医传承措施 · 查看 Lean 形式化](咸阳市促进中医药发展若干规定.lean#L139)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级名中医传承措施。将市级名中医评选和建设市级名中医工作室识别为第四项的措施。 -/
def is_municipal_inheritance_measure (municipalSelection municipalStudio : Bool) : Bool :=
  municipalSelection || municipalStudio

theorem is_municipal_inheritance_measure_accepts_municipalStudio (municipalSelection : Bool) :
    is_municipal_inheritance_measure municipalSelection true = true := by
  simp [is_municipal_inheritance_measure]

example : is_municipal_inheritance_measure false true = true := by decide
example : is_municipal_inheritance_measure false false = false := by decide
```

</details>

> 第十九条　卫生健康主管部门应当会同科学技术、教育、文化和旅游等部门和在咸省属中医药大学采取下列措施，弘扬中医药文化：
> （一）支持符合条件的中医药博物馆创建国家一级博物馆；
> （二）支持建设中医药文化宣传教育基地，建设中医药健康旅游示范基地；
> （三）支持社会力量建设中医药特色博物馆、展览馆、纪念馆、科普馆、药用植物园等中医药文化宣传教育基地，开设网络课程，开展中医药相关科普作品创作；
> （四）指导中小学校开展通俗易懂的中医药知识科普教育，支持创建省级、市级中医药文化传播示范学校，推进中医药文化进校园，支持高等院校、职业学校、老年大学等加强中医药文化素质教育，推广中医传统体育保健项目；
> （五）支持建设中医药文化体验街区，每年立春、立夏、立秋、立冬等节气开展千名中医下基层、中医药文化集市、中医药膏方节等各类中医药主题活动；
> （六）加强中医药海外中心建设，吸引优质留学生生源，拓展与“一带一路”沿线国家中医药合作，推动中医药文化国际交流；
> （七）法律、法规规定的其他措施。

[第 19 条 · 博物馆创建支持 · 查看 Lean 形式化](咸阳市促进中医药发展若干规定.lean#L160)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 博物馆创建支持。第一项支持符合条件的中医药博物馆创建国家一级博物馆。 -/
def is_museum_upgrade_support_item (eligibleMedicineMuseum seeksNationalFirstGrade : Bool) : Bool :=
  eligibleMedicineMuseum && seeksNationalFirstGrade

theorem is_museum_upgrade_support_item_requires_seeksNationalFirstGrade (eligibleMedicineMuseum : Bool) :
    is_museum_upgrade_support_item eligibleMedicineMuseum false = false := by
  simp [is_museum_upgrade_support_item]

example : is_museum_upgrade_support_item true true = true := by decide
example : is_museum_upgrade_support_item true false = false := by decide
```

</details>

> 第二十四条　违反本规定的其他行为，依照《中华人民共和国中医药法》及相关法律、法规的规定处罚。

[第 24 条 · 其他违法行为处罚依据 · 查看 Lean 形式化](咸阳市促进中医药发展若干规定.lean#L182)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他违法行为处罚依据。对违反本规定的其他行为，条文指向中医药法及相关法律法规。此处判定是否落入该转致条款。 -/
def uses_external_penalty_rules (violatesProvisions isOtherViolation : Bool) : Bool :=
  violatesProvisions && isOtherViolation

theorem uses_external_penalty_rules_requires_isOtherViolation (violatesProvisions : Bool) :
    uses_external_penalty_rules violatesProvisions false = false := by
  simp [uses_external_penalty_rules]

example : uses_external_penalty_rules true true = true := by decide
example : uses_external_penalty_rules true false = false := by decide
```

</details>

### [咸阳市地方立法条例](https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0)

按索引 2024-08-07 公布版本，2024-08-07 施行。

> 第三十三条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改情况的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当通过适当方式向社会通报。

[第 33 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](咸阳市地方立法条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide
```

</details>

### [咸阳市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b)

索引公布日 2023-05-08，施行日 2023-07-01。

> 第三条　本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。

[第 3 条 · 生活垃圾定义 · 查看 Lean 形式化](咸阳市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾定义。固体废物来自日常生活、服务日常生活的活动，或依法视为生活垃圾的，属于该定义。 -/
def is_domestic_waste (solidWaste qualifyingOriginOrLegalDeeming : Bool) : Bool :=
  solidWaste && qualifyingOriginOrLegalDeeming

theorem is_domestic_waste_requires_qualifyingOriginOrLegalDeeming (solidWaste : Bool) :
    is_domestic_waste solidWaste false = false := by
  simp [is_domestic_waste]

example : is_domestic_waste true true = true := by decide
example : is_domestic_waste true false = false := by decide
```

</details>

> 第八条　环境卫生主管部门是本行政区域内生活垃圾分类管理的主管部门，负责生活垃圾管理工作的督促指导以及生活垃圾分类投放、分类收集、分类运输、分类处理的监督管理等工作。
> 发展与改革、工业和信息化、教育、科技、公安、财政、自然资源、生态环境、住房和城乡建设、交通运输、农业农村、商务、文化旅游、市场监督管理、机关事务管理、邮政管理等部门按照各自职责做好生活垃圾分类管理相关工作。

[第 8 条 · 环境卫生主管部门 · 查看 Lean 形式化](咸阳市生活垃圾分类管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环境卫生主管部门。条文安排行政区域内的环境卫生主管部门对分类投放、收集、运输和处理实施监督管理。 -/
def is_sanitation_supervision_stage (sortedDisposal sortedCollection sortedTransport sortedTreatment : Bool) : Bool :=
  sortedDisposal || sortedCollection || sortedTransport || sortedTreatment

theorem is_sanitation_supervision_stage_accepts_sortedTreatment (sortedDisposal sortedCollection sortedTransport : Bool) :
    is_sanitation_supervision_stage sortedDisposal sortedCollection sortedTransport true = true := by
  simp [is_sanitation_supervision_stage, Bool.or_assoc]

example : is_sanitation_supervision_stage false false false true = true := by decide
example : is_sanitation_supervision_stage false false false false = false := by decide
```

</details>

> 第二十条　纳入本市城乡规划的生活垃圾收集、转运、处理、应急处置设施建设用地，未经法定程序，任何单位和个人不得擅自占用或者改变用途。

[第 20 条 · 规划设施用地保护 · 查看 Lean 形式化](咸阳市生活垃圾分类管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划设施用地保护。规划纳入的设施建设用地未经法定程序，禁止擅自占用或者改变用途。 -/
def is_land_use_violation (plannedFacilityLand lacksLegalProcedure occupationOrRepurposing : Bool) : Bool :=
  plannedFacilityLand && lacksLegalProcedure && occupationOrRepurposing

theorem is_land_use_violation_requires_occupationOrRepurposing (plannedFacilityLand lacksLegalProcedure : Bool) :
    is_land_use_violation plannedFacilityLand lacksLegalProcedure false = false := by
  simp [is_land_use_violation]

example : is_land_use_violation true true true = true := by decide
example : is_land_use_violation true true false = false := by decide
```

</details>

> 第三十五条　本市生活垃圾分为以下四类：
> （一）可回收物，是指适宜回收和资源利用的生活垃圾，包括纸类、塑料、金属、玻璃、织物等；
> （二）有害垃圾，是指对人体健康或者自然环境造成直接或者潜在危害的生活垃圾，包括废充电电池、废灯管、弃置药品、废水银产品、废日用化学品等；
> （三）厨余垃圾，是指易腐烂的、含有机质的生活垃圾，包括家庭厨余垃圾、餐厨垃圾和其他厨余垃圾。主要包括食材废料、剩菜剩饭、菜根菜叶、果皮、废弃食用油脂等；
> （四）其他垃圾，是指除可回收物、有害垃圾和厨余垃圾外的生活垃圾，包括卫生用纸、一次性餐具、烟蒂、清扫渣土等。
> 农村地区的生活垃圾分类可以根据国家有关标准并结合本地实际适当调整。

[第 35 条 · 农村分类的适当调整 · 查看 Lean 形式化](咸阳市生活垃圾分类管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村分类的适当调整。农村地区的分类调整可以根据国家有关标准并结合本地实际进行。 -/
def is_rural_classification_adjustment (ruralArea basedOnNationalStandards reflectsLocalConditions : Bool) : Bool :=
  ruralArea && basedOnNationalStandards && reflectsLocalConditions

theorem is_rural_classification_adjustment_requires_reflectsLocalConditions (ruralArea basedOnNationalStandards : Bool) :
    is_rural_classification_adjustment ruralArea basedOnNationalStandards false = false := by
  simp [is_rural_classification_adjustment]

example : is_rural_classification_adjustment true true true = true := by decide
example : is_rural_classification_adjustment true true false = false := by decide
```

</details>

> 第四十五条　生活垃圾收集、运输单位应当按照技术标准、行业规范和操作规程进行收集、运输，并遵守下列作业要求：
> （一）向社会公布服务电话以及分类收集、分类运输时间及运输去向等信息；
> （二）配备符合要求的收集、运输设备和作业人员，并保持运输工具功能完好、标识明显、外观整洁；
> （三）按照规定的时间、路线和要求分类收集、分类运输生活垃圾；
> （四）及时将生活垃圾运送至集中收集设施或者符合规定的中转、处理场所，不得遗撒、滴漏污水，不得随意倾倒、丢弃、堆放生活垃圾；
> （五）建立管理台账，记录生活垃圾来源、种类、数量、去向等；
> （六）国家、省和本市的其他规定。

[第 45 条 · 分类收运台账 · 查看 Lean 形式化](咸阳市生活垃圾分类管理条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分类收运台账。收集运输单位应建立台账，记录生活垃圾来源、种类、数量、去向。 -/
def has_transport_ledger_fields (sourceRecorded categoryRecorded amountRecorded destinationRecorded : Bool) : Bool :=
  sourceRecorded && categoryRecorded && amountRecorded && destinationRecorded

theorem has_transport_ledger_fields_requires_destinationRecorded (sourceRecorded categoryRecorded amountRecorded : Bool) :
    has_transport_ledger_fields sourceRecorded categoryRecorded amountRecorded false = false := by
  simp [has_transport_ledger_fields, Bool.and_assoc]

example : has_transport_ledger_fields true true true true = true := by decide
example : has_transport_ledger_fields true true true false = false := by decide
```

</details>

> 第四十六条　生活垃圾处理单位应当按照国家、省和本市有关规定和技术标准分类处理生活垃圾：
> （一）可回收物由再生资源回收利用企业，采取资源化回收、利用等方式处理；
> （二）有害垃圾按照相关规定进行无害化处理；属于危险废物的，按照危险废物处理；
> （三）厨余垃圾采用生化处理、脱水后焚烧等方式进行资源化利用、无害化处理；
> （四）其他垃圾应当由符合规定的生活垃圾终端处理单位进行处理。

[第 46 条 · 其他垃圾终端处理 · 查看 Lean 形式化](咸阳市生活垃圾分类管理条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他垃圾终端处理。第四项要求其他垃圾由符合规定的生活垃圾终端处理单位处理。 -/
def uses_compliant_residual_treatment (residualWaste compliantTerminalOperator : Bool) : Bool :=
  residualWaste && compliantTerminalOperator

theorem uses_compliant_residual_treatment_requires_compliantTerminalOperator (residualWaste : Bool) :
    uses_compliant_residual_treatment residualWaste false = false := by
  simp [uses_compliant_residual_treatment]

example : uses_compliant_residual_treatment true true = true := by decide
example : uses_compliant_residual_treatment true false = false := by decide
```

</details>

> 第四十七条　生活垃圾处理单位应当按照技术标准、行业规范和操作规程进行处理，并遵守下列作业要求：
> （一）按照规定配置处理设施以及管理、操作人员；
> （二）保持生活垃圾处理设施、设备正常运行，对接收的生活垃圾及时进行处理，防止或者减少对周边环境造成污染；
> （三）按照技术标准分类处理生活垃圾，不得将已分类的生活垃圾混合处理；
> （四）对废水、废气、废渣、噪声、土壤采取污染防治措施，对周边环境造成污染的，按照规定进行修复；
> （五）建立管理台账，定期向环境卫生主管部门报送接收、处理生活垃圾的来源、数量、类别等信息；
> （六）定期向社会公开年度环境报告书、生活垃圾处理设施主要污染物排放数据、环境检测等信息；
> （七）有关生活垃圾分类处理的其他作业要求。

[第 47 条 · 处理信息定期报送 · 查看 Lean 形式化](咸阳市生活垃圾分类管理条例.lean#L117)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处理信息定期报送。第五项要求将接收和处理的生活垃圾来源、数量、类别等信息，定期报送环境卫生主管部门。 -/
def has_treatment_reporting_elements (sourceAmountCategory periodicReport sanitationAuthority : Bool) : Bool :=
  sourceAmountCategory && periodicReport && sanitationAuthority

theorem has_treatment_reporting_elements_requires_sanitationAuthority (sourceAmountCategory periodicReport : Bool) :
    has_treatment_reporting_elements sourceAmountCategory periodicReport false = false := by
  simp [has_treatment_reporting_elements]

example : has_treatment_reporting_elements true true true = true := by decide
example : has_treatment_reporting_elements true true false = false := by decide
```

</details>

> 第六十九条　建筑垃圾、工业固体废物、农业固体废物和危险废物的管理依照相关法律、法规执行。

[第 69 条 · 其他废物管理依据 · 查看 Lean 形式化](咸阳市生活垃圾分类管理条例.lean#L139)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他废物管理依据。条文将建筑垃圾、工业固体废物、农业固体废物、危险废物指向相关法律法规。 -/
def is_separately_regulated_waste (constructionWaste industrialSolidWaste agricultureSolidWaste hazardousWaste : Bool) : Bool :=
  constructionWaste || industrialSolidWaste || agricultureSolidWaste || hazardousWaste

theorem is_separately_regulated_waste_accepts_hazardousWaste (constructionWaste industrialSolidWaste agricultureSolidWaste : Bool) :
    is_separately_regulated_waste constructionWaste industrialSolidWaste agricultureSolidWaste true = true := by
  simp [is_separately_regulated_waste, Bool.or_assoc]

example : is_separately_regulated_waste false false false true = true := by decide
example : is_separately_regulated_waste false false false false = false := by decide
```

</details>

### [咸阳市非物质文化遗产条例](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b4494db0ff9)

索引公布日 2023-10-29，施行日 2024-01-01。

> 第四条　非物质文化遗产保护、保存工作坚持以社会主义核心价值观为引领，贯彻保护为主、抢救第一、合理利用、传承发展的方针，按照属地和分级管理相结合的原则，注重其真实性、整体性和传承性。巩固党委领导、政府负责、部门协同、社会参与的工作格局。

[第 4 条 · 非遗保护保存的管理原则 · 查看 Lean 形式化](咸阳市非物质文化遗产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非遗保护保存的管理原则。条文规定属地与分级管理相结合，并要求关注真实性、整体性、传承性。 -/
def has_heritage_management_elements (territorialManagement tieredManagement authenticity integrity transmission : Bool) : Bool :=
  territorialManagement && tieredManagement && authenticity && integrity && transmission

theorem has_heritage_management_elements_requires_transmission (territorialManagement tieredManagement authenticity integrity : Bool) :
    has_heritage_management_elements territorialManagement tieredManagement authenticity integrity false = false := by
  simp [has_heritage_management_elements, Bool.and_assoc]

example : has_heritage_management_elements true true true true true = true := by decide
example : has_heritage_management_elements true true true true false = false := by decide
```

</details>

### [咸阳市彬州大佛寺石窟保护条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e531dc40db1)

索引公布日 2026-01-22。

> 第三十二条　本条例自2026年6月1日起施行。

[第 32 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260601 day

theorem boundary : ¬ started 20260531 ∧ started 20260601 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [咸阳市优化营商环境条例](原文/咸阳市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L135) · [3](咸阳市优化营商环境条例.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 6 条 · 可选行为记录](条文补录9901.lean#L31) · [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 8 条 · 加强工作](条文补录1701.lean#L25) · [第 9 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 10 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 11 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L13) · [15](咸阳市优化营商环境条例.lean#L26) · [第 16 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 17 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [18](咸阳市优化营商环境条例.lean#L41) · [19](咸阳市优化营商环境条例.lean#L56) · [20](咸阳市优化营商环境条例.lean#L71) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L26) · [23](咸阳市优化营商环境条例.lean#L87) · [第 24 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 25 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 26 条 · 健全或完善事项](条文补录1601.lean#L77) · [第 27 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 28 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 31 条 · 健全或完善事项](条文补录1601.lean#L90) · [32](咸阳市优化营商环境条例.lean#L102) · [第 33 条 · 另有规定例外核对](条文补录8001.lean#L41) · [34](咸阳市优化营商环境条例.lean#L117) · [第 35 条 · 明示途径核对](条文补录2701.lean#L12) · [第 36 条 · 义务](行为规范001.lean#L49) · [第 37 条 · 分句条件禁止](条文补录601.lean#L40) · [第 38 条 · 义务](行为规范001.lean#L53) · [第 39 条 · 义务](行为规范001.lean#L57) · [第 40 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 41 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 42 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 43 条 · 层级履行核对](条文补录4701.lean#L13) · [第 44 条 · 层级履行核对](条文补录4701.lean#L28) · [第 45 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 46 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 47 条 · 并列两项任务](条文补录1101.lean#L130) · [第 48 条 · 阶段义务](条文补录501.lean#L15) · [49](咸阳市优化营商环境条例.lean#L133) · [第 50 条 · 报告报送要求](条文补录2401.lean#L11) · [第 51 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 52 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 53 条 · 分句条件义务](条文补录601.lean#L53) · [第 54 条 · 法律法规转致](条文补录1001.lean#L65) · [55](咸阳市优化营商环境条例.lean#L148) · [56](咸阳市优化营商环境条例.lean#L167) · [57](咸阳市优化营商环境条例.lean#L187) · [第 58 条 · 施行日](条文补录001.lean#L90) |
| [咸阳市促进中医药发展若干规定](原文/咸阳市促进中医药发展若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa29b4a52d12) | 25 | [1](咸阳市促进中医药发展若干规定.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L152) · [第 3 条 · 并列四项任务](条文补录1101.lean#L143) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [5](咸阳市促进中医药发展若干规定.lean#L26) · [6](咸阳市促进中医药发展若干规定.lean#L42) · [第 7 条 · 义务](行为规范001.lean#L64) · [第 8 条 · 义务](行为规范001.lean#L68) · [第 9 条 · 义务](行为规范001.lean#L72) · [第 10 条 · 并列两项任务](条文补录1101.lean#L156) · [11](咸阳市促进中医药发展若干规定.lean#L63) · [12](咸阳市促进中医药发展若干规定.lean#L84) · [13](咸阳市促进中医药发展若干规定.lean#L106) · [第 14 条 · 义务](行为规范001.lean#L76) · [15](咸阳市促进中医药发展若干规定.lean#L123) · [第 16 条 · 支持职责核对](条文补录2801.lean#L13) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L64) · [18](咸阳市促进中医药发展若干规定.lean#L139) · [19](咸阳市促进中医药发展若干规定.lean#L160) · [第 20 条 · 普遍禁止](条文补录701.lean#L14) · [第 21 条 · 义务](行为规范001.lean#L80) · [第 22 条 · 义务](行为规范001.lean#L84) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L78) · [24](咸阳市促进中医药发展若干规定.lean#L182) · [第 25 条 · 施行日](条文补录001.lean#L103) |
| [咸阳市地方立法条例](原文/咸阳市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0) | 85 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 5 条 · 并列两项任务](条文补录1101.lean#L221) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 7 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 8 条 · 按项核对地方立法事项](条文补录9301.lean#L46) · [第 9 条 · 可选决策程序](条文补录3101.lean#L40) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 11 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 13 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 14 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 15 条 · 派员职责核对](条文补录2801.lean#L78) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 17 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 18 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 19 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 21 条 · 过半数](条文补录101.lean#L65) · [第 22 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 23 条 · 条件义务](条文补录401.lean#L54) · [第 24 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L96) · [第 26 条 · 可选行为记录](条文补录9901.lean#L50) · [第 27 条 · 派员职责核对](条文补录2801.lean#L91) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 29 条 · 条件义务](条文补录401.lean#L67) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 31 条 · 阶段义务](条文补录501.lean#L41) · [第 32 条 · 报告报送要求](条文补录2401.lean#L24) · [33](咸阳市地方立法条例.lean#L13) · [第 34 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 35 条 · 可选事项正反记录核对](条文补录9701.lean#L72) · [第 36 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 37 条 · 过半数](条文补录101.lean#L78) · [第 38 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 39 条 · 可选办理方式](条文补录3101.lean#L110) · [第 40 条 · 条件义务](条文补录401.lean#L80) · [第 41 条 · 可选申请及提议](条文补录3101.lean#L124) · [第 42 条 · 及时办理](条文补录1201.lean#L26) · [第 43 条 · 及时办理](条文补录1201.lean#L39) · [第 44 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 45 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 46 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 47 条 · 决定审批主体](条文补录2201.lean#L25) · [第 48 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 49 条 · 过半数](条文补录101.lean#L93) · [第 50 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 51 条 · 办理程度核对](条文补录2501.lean#L52) · [第 52 条 · 督促职责核对](条文补录2801.lean#L104) · [第 53 条 · 义务](行为规范001.lean#L106) · [第 54 条 · 阶段义务](条文补录501.lean#L54) · [第 55 条 · 清单义务适用](条文补录2001.lean#L27) · [第 56 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 57 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 58 条 · 数量下限](条文补录101.lean#L106) · [第 59 条 · 阶段义务](条文补录501.lean#L67) · [第 60 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 61 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 62 条 · 条件义务](条文补录401.lean#L93) · [第 63 条 · 义务](行为规范001.lean#L110) · [第 64 条 · 阶段义务](条文补录501.lean#L80) · [第 65 条 · 义务](行为规范001.lean#L114) · [第 66 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 67 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 68 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 69 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 70 条 · 衔接关系核对](条文补录2701.lean#L64) · [第 74 条 · 当时授权分支核对](条文补录3701.lean#L40) · [第 75 条 · 过半数](条文补录101.lean#L118) · [第 76 条 · 任一情形](条文补录001.lean#L129) · [第 77 条 · 日数余量](条文补录001.lean#L147) · [第 78 条 · 日数余量](条文补录001.lean#L160) · [第 79 条 · 前件和对应事项之同时办理](条文补录19501.lean#L8) · [第 80 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 81 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 82 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 83 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 84 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 85 条 · 施行日](条文补录14201.lean#L31) |
| [咸阳市生活垃圾分类管理条例](原文/咸阳市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L239) · [3](咸阳市生活垃圾分类管理条例.lean#L11) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 5 条 · 并列两项任务](条文补录1101.lean#L260) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L311) · [第 7 条 · 并列两项任务](条文补录1101.lean#L273) · [8](咸阳市生活垃圾分类管理条例.lean#L26) · [第 9 条 · 并列两项任务](条文补录1101.lean#L286) · [第 10 条 · 义务](行为规范001.lean#L198) · [第 11 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 12 条 · 将字限定与同案行为核对](条文补录8101.lean#L56) · [第 13 条 · 并列两项任务](条文补录1101.lean#L299) · [第 14 条 · 义务](行为规范001.lean#L202) · [第 15 条 · 条件义务](条文补录401.lean#L197) · [第 16 条 · 统筹职责核对](条文补录2801.lean#L156) · [第 17 条 · 衔接关系核对](条文补录2701.lean#L116) · [第 18 条 · 会同办理义务核对](条文补录4401.lean#L28) · [第 19 条 · 会同办理义务核对](条文补录4401.lean#L44) · [20](咸阳市生活垃圾分类管理条例.lean#L42) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 22 条 · 标准规范核对](条文补录1401.lean#L52) · [第 23 条 · 条件禁止](条文补录401.lean#L210) · [第 24 条 · 禁止](行为规范001.lean#L206) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 27 条 · 办理程度核对](条文补录2501.lean#L65) · [第 28 条 · 会同办理](条文补录1201.lean#L78) · [第 29 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 30 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 31 条 · 可选行为及其限定核对](条文补录7601.lean#L92) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 33 条 · 鼓励事项](条文补录1501.lean#L82) · [第 34 条 · 义务](行为规范001.lean#L210) · [35](咸阳市生活垃圾分类管理条例.lean#L57) · [第 36 条 · 禁令中的两个并列分支](条文补录14803.lean#L12) · [第 37 条 · 制度运行与推行核对](条文补录14801.lean#L11) · [第 38 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 39 条 · 分项义务](条文补录301.lean#L255) · [第 40 条 · 并列两项任务](条文补录1101.lean#L312) · [第 41 条 · 周期办理](条文补录1201.lean#L117) · [第 42 条 · 层级权限核对](条文补录4701.lean#L118) · [第 43 条 · 义务](行为规范001.lean#L214) · [第 44 条 · 依明示要求办理](条文补录1801.lean#L129) · [45](咸阳市生活垃圾分类管理条例.lean#L77) · [46](咸阳市生活垃圾分类管理条例.lean#L98) · [47](咸阳市生活垃圾分类管理条例.lean#L117) · [第 48 条 · 条件义务](条文补录401.lean#L223) · [第 49 条 · 提前量](条文补录101.lean#L185) · [第 50 条 · 义务](行为规范001.lean#L218) · [第 51 条 · 义务](行为规范001.lean#L222) · [第 52 条 · 义务](行为规范001.lean#L226) · [第 53 条 · 义务](行为规范001.lean#L230) · [第 54 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 55 条 · 义务](行为规范001.lean#L234) · [第 56 条 · 责令事项核对](条文补录2601.lean#L26) · [第 57 条 · 分句条件义务](条文补录601.lean#L118) · [第 58 条 · 罚款区间](条文补录001.lean#L422) · [第 59 条 · 罚款区间](条文补录001.lean#L435) · [第 60 条 · 罚款区间](条文补录001.lean#L448) · [第 61 条 · 罚款区间](条文补录001.lean#L461) · [第 62 条 · 罚款区间](条文补录001.lean#L476) · [第 63 条 · 罚款区间](数值规则.lean#L57) · [第 64 条 · 罚款区间](条文补录001.lean#L496) · [第 65 条 · 罚款区间](条文补录001.lean#L513) · [第 66 条 · 罚款区间](条文补录001.lean#L530) · [第 67 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 68 条 · 处理依据转引核对](条文补录13701.lean#L11) · [69](咸阳市生活垃圾分类管理条例.lean#L139) · [第 70 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 71 条 · 授权范围和办理记录](条文补录10901.lean#L29) · [第 72 条 · 施行日](条文补录001.lean#L543) |
| [咸阳市非物质文化遗产条例](原文/咸阳市非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b4494db0ff9) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [4](咸阳市非物质文化遗产条例.lean#L11) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L337) · [第 6 条 · 直接负责事项](条文补录801.lean#L86) · [第 7 条 · 组织活动](条文补录1701.lean#L77) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 9 条 · 数量下限](条文补录101.lean#L196) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 11 条 · 义务](行为规范001.lean#L241) · [第 12 条 · 并列义务](条文补录401.lean#L236) · [第 13 条 · 义务](行为规范001.lean#L245) · [第 14 条 · 周期办理](条文补录1201.lean#L130) · [第 15 条 · 逐项权限核对](条文补录4301.lean#L28) · [第 16 条 · 条件义务](条文补录401.lean#L249) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 18 条 · 纳入或列入事项](条文补录1601.lean#L350) · [第 19 条 · 义务](行为规范001.lean#L249) · [第 20 条 · 鼓励事项](条文补录1501.lean#L110) · [第 21 条 · 任一情形](条文补录001.lean#L556) · [第 22 条 · 法律法规转致](条文补录1001.lean#L247) · [第 23 条 · 施行日](条文补录001.lean#L573) |
| [咸阳市东庄水库库区周边管理条例](原文/咸阳市东庄水库库区周边管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197e92026b8198e) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 条件义务](条文补录401.lean#L15) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 分项义务](条文补录301.lean#L14) · [第 7 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 9 条 · 并列两项任务](条文补录1101.lean#L13) · [第 10 条 · 并列两项任务](条文补录1101.lean#L26) · [第 11 条 · 并列依据核对](条文补录2301.lean#L12) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 15 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 16 条 · 并列三项任务](条文补录1101.lean#L39) · [第 18 条 · 并列两项任务](条文补录1101.lean#L52) · [第 19 条 · 清单禁止适用](条文补录2001.lean#L13) · [第 20 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 21 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 22 条 · 并列行为核对](条文补录2301.lean#L26) · [第 23 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 24 条 · 并列两项任务](条文补录1101.lean#L65) · [第 25 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 26 条 · 义务](行为规范001.lean#L12) · [第 27 条 · 义务](行为规范001.lean#L16) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 29 条 · 并列两项任务](条文补录1101.lean#L78) · [第 30 条 · 主体权利行使](条文补录901.lean#L12) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 32 条 · 法律法规转致](条文补录1001.lean#L26) · [第 34 条 · 施行日](条文补录001.lean#L14) |
| [咸阳市中小学校幼儿园周边交通安全治理规定](原文/咸阳市中小学校幼儿园周边交通安全治理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196aa2612175a14) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 4 条 · 并列四项任务](条文补录1101.lean#L91) · [第 5 条 · 分项义务](条文补录301.lean#L36) · [第 6 条 · 分项义务](条文补录301.lean#L57) · [第 7 条 · 分项义务](条文补录301.lean#L77) · [第 8 条 · 分项义务](条文补录301.lean#L98) · [第 9 条 · 分项义务](条文补录301.lean#L116) · [第 10 条 · 鼓励事项](条文补录1501.lean#L12) · [第 14 条 · 数量下限](条文补录101.lean#L13) · [第 15 条 · 分句条件义务](条文补录601.lean#L14) · [第 16 条 · 单项政策用词核对](条文补录14805.lean#L10) · [第 17 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 18 条 · 义务](行为规范001.lean#L23) · [第 19 条 · 义务](行为规范001.lean#L27) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 21 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 25 条 · 法律法规转致](条文补录1001.lean#L52) · [第 26 条 · 施行日](条文补录001.lean#L27) |
| [咸阳市人民代表大会常务委员会规范性文件备案审查规定](原文/咸阳市人民代表大会常务委员会规范性文件备案审查规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913b42dc003a8) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 4 条 · 并列两项任务](条文补录1101.lean#L104) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L34) · [第 7 条 · 期限余量](数值规则.lean#L11) · [第 8 条 · 条件义务](条文补录401.lean#L28) · [第 9 条 · 工作日数余量](条文补录001.lean#L40) · [第 10 条 · 义务](行为规范001.lean#L38) · [第 11 条 · 义务](行为规范001.lean#L42) · [第 12 条 · 条件许可行为](条文补录901.lean#L25) · [第 13 条 · 办理管理主体](条文补录2201.lean#L12) · [第 14 条 · 任一情形](条文补录001.lean#L53) · [第 15 条 · 任一情形](条文补录001.lean#L71) · [第 16 条 · 条件许可行为](条文补录901.lean#L38) · [第 17 条 · 条件义务](条文补录401.lean#L41) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 22 条 · 数量上限](条文补录101.lean#L24) · [第 23 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 24 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 25 条 · 同句分段核对义务与可选行为](条文补录13001.lean#L12) · [第 26 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 27 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 28 条 · 可选行为记录](条文补录9901.lean#L12) · [第 29 条 · 分句条件义务](条文补录601.lean#L27) · [第 30 条 · 并列三项任务](条文补录1101.lean#L117) · [第 31 条 · 逐年办理](条文补录1201.lean#L13) · [第 32 条 · 施行日](条文补录14201.lean#L14) |
| [咸阳市促进科技成果转化条例](原文/咸阳市促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L168) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 8 条 · 义务](行为规范001.lean#L91) · [第 9 条 · 义务](行为规范001.lean#L95) · [第 10 条 · 并列两项任务](条文补录1101.lean#L169) · [第 11 条 · 听取职责核对](条文补录2801.lean#L26) · [第 12 条 · 并列行为核对](条文补录2301.lean#L40) · [第 13 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 15 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 17 条 · 逐项权限核对](条文补录4301.lean#L12) · [第 18 条 · 支持职责核对](条文补录2801.lean#L39) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 20 条 · 支持事项](条文补录1501.lean#L26) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 24 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 25 条 · 并列两项任务](条文补录1101.lean#L182) · [第 26 条 · 义务](行为规范001.lean#L99) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 28 条 · 并列原则核对](条文补录1401.lean#L13) · [第 29 条 · 加强工作](条文补录1701.lean#L51) · [第 30 条 · 签署事项核对](条文补录3001.lean#L12) · [第 31 条 · 推动职责核对](条文补录2801.lean#L52) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 33 条 · 办理程度核对](条文补录2501.lean#L39) · [第 34 条 · 比例下限](条文补录101.lean#L36) · [第 35 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 36 条 · 并列三项任务](条文补录1101.lean#L195) · [第 37 条 · 许可条件与方式](条文补录2101.lean#L25) · [第 38 条 · 明示途径核对](条文补录2701.lean#L51) · [第 39 条 · 加强工作](条文补录1701.lean#L64) · [第 40 条 · 健全或完善事项](条文补录1601.lean#L181) · [第 41 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 42 条 · 并列两项任务](条文补录1101.lean#L208) · [第 43 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 45 条 · 阶段义务](条文补录501.lean#L28) · [第 46 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 47 条 · 可选办理方式](条文补录3101.lean#L26) · [第 48 条 · 层级履行核对](条文补录4701.lean#L43) · [第 49 条 · 倍数罚款](条文补录101.lean#L50) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 51 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 52 条 · 法律法规转致](条文补录1001.lean#L104) · [第 54 条 · 施行日](条文补录001.lean#L116) |
| [咸阳市城区养犬管理条例](原文/咸阳市城区养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361) | 55 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 组织职责核对](条文补录2801.lean#L117) · [第 6 条 · 清单义务适用](条文补录2001.lean#L41) · [第 7 条 · 条件义务](条文补录401.lean#L106) · [第 8 条 · 鼓励事项](条文补录1501.lean#L40) · [第 9 条 · 明示途径核对](条文补录2701.lean#L103) · [第 10 条 · 鼓励事项](条文补录1501.lean#L54) · [第 11 条 · 并列主体的权利行使](条文补录14806.lean#L11) · [第 13 条 · 社会公开](条文补录1201.lean#L52) · [第 14 条 · 工作日数余量](条文补录001.lean#L173) · [第 15 条 · 分项义务](条文补录301.lean#L184) · [第 16 条 · 清单义务适用](条文补录2001.lean#L55) · [第 17 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 18 条 · 日数余量](条文补录001.lean#L189) · [第 19 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 20 条 · 条件义务](条文补录401.lean#L119) · [第 21 条 · 义务](行为规范001.lean#L121) · [第 22 条 · 周期办理](条文补录1201.lean#L65) · [第 23 条 · 禁止](行为规范001.lean#L125) · [第 24 条 · 适用语境与履行义务](条文补录14807.lean#L11) · [第 25 条 · 分项义务](条文补录301.lean#L204) · [第 26 条 · 数量上限](条文补录101.lean#L131) · [第 27 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L46) · [第 28 条 · 机构身份与应办事项记录](条文补录14802.lean#L10) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 30 条 · 条件义务](条文补录401.lean#L132) · [第 31 条 · 义务](行为规范001.lean#L129) · [第 32 条 · 条件义务](条文补录401.lean#L145) · [第 33 条 · 条件义务](条文补录401.lean#L158) · [第 36 条 · 层级履行核对](条文补录4701.lean#L58) · [第 37 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 39 条 · 条件许可行为](条文补录901.lean#L51) · [第 40 条 · 数量下限](条文补录101.lean#L147) · [第 41 条 · 条件下的义务与禁止](条文补录601.lean#L66) · [第 42 条 · 罚款区间](条文补录001.lean#L205) · [第 43 条 · 罚款区间](条文补录001.lean#L218) · [第 44 条 · 罚款区间](条文补录001.lean#L231) · [第 45 条 · 罚款区间](条文补录001.lean#L244) · [第 46 条 · 罚款区间](条文补录001.lean#L257) · [第 47 条 · 罚款区间](条文补录001.lean#L270) · [第 48 条 · 罚款区间](条文补录001.lean#L283) · [第 49 条 · 罚款区间](条文补录001.lean#L297) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 51 条 · 法律法规转致](条文补录1001.lean#L130) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 53 条 · 定义的列明主体择一核对](条文补录7301.lean#L41) · [第 54 条 · 期限余量](数值规则.lean#L31) · [第 55 条 · 施行日](条文补录001.lean#L310) |
| [咸阳市大气污染防治条例](原文/咸阳市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L223) · [第 3 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 5 条 · 职责分工事项](条文补录801.lean#L41) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 7 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 8 条 · 并列三项任务](条文补录1101.lean#L234) · [第 9 条 · 义务](行为规范001.lean#L136) · [第 10 条 · 义务](行为规范001.lean#L140) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 12 条 · 层级履行核对](条文补录4701.lean#L73) · [第 13 条 · 义务](行为规范001.lean#L144) · [第 14 条 · 制定编制主体](条文补录2201.lean#L38) · [第 15 条 · 义务](行为规范001.lean#L148) · [第 16 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 17 条 · 并列义务](条文补录401.lean#L171) · [第 18 条 · 提前量](条文补录101.lean#L162) · [第 19 条 · 阶段义务](条文补录501.lean#L93) · [第 20 条 · 义务](行为规范001.lean#L152) · [第 21 条 · 义务](行为规范001.lean#L156) · [第 22 条 · 义务](行为规范001.lean#L160) · [第 23 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L80) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 25 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 27 条 · 层级履行核对](条文补录4701.lean#L88) · [第 29 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 30 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L97) · [第 31 条 · 制定文件](条文补录1601.lean#L233) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 33 条 · 期限余量](数值规则.lean#L44) · [第 34 条 · 条件禁止](条文补录401.lean#L184) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 37 条 · 标准规范核对](条文补录1401.lean#L26) · [第 38 条 · 层级履行核对](条文补录4701.lean#L103) · [第 39 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 40 条 · 分句条件义务](条文补录601.lean#L79) · [第 41 条 · 分句条件义务](条文补录601.lean#L92) · [第 42 条 · 并列行为核对](条文补录2301.lean#L54) · [第 43 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 44 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 45 条 · 义务](行为规范001.lean#L164) · [第 46 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 47 条 · 制定文件](条文补录1601.lean#L272) · [第 48 条 · 义务](行为规范001.lean#L168) · [第 49 条 · 两项措施逐项核对](条文补录14804.lean#L12) · [第 50 条 · 罚款区间](条文补录001.lean#L323) · [第 51 条 · 罚款区间](条文补录001.lean#L336) · [第 52 条 · 罚款区间](条文补录001.lean#L351) · [第 53 条 · 责令事项核对](条文补录2601.lean#L12) · [第 54 条 · 罚款区间](条文补录001.lean#L367) · [第 55 条 · 罚款区间](条文补录001.lean#L382) · [第 56 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 57 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 58 条 · 施行日](条文补录001.lean#L395) |
| [咸阳市彬州大佛寺石窟保护条例](原文/咸阳市彬州大佛寺石窟保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e531dc40db1) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L26) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L285) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 义务](行为规范001.lean#L175) · [第 7 条 · 鼓励事项](条文补录1501.lean#L68) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 9 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 10 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 15 条 · 禁止行为与对象同案核对](条文补录7601.lean#L60) · [第 16 条 · 义务](行为规范001.lean#L179) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 18 条 · 阶段义务](条文补录501.lean#L106) · [第 19 条 · 义务](行为规范001.lean#L183) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 21 条 · 义务](行为规范001.lean#L187) · [第 22 条 · 并列四项任务](条文补录1101.lean#L247) · [第 24 条 · 工作日数余量](条文补录001.lean#L408) · [第 25 条 · 义务](行为规范001.lean#L191) · [第 26 条 · 规定要求核对](条文补录1401.lean#L39) · [第 27 条 · 罚款上限](条文补录101.lean#L174) · [第 28 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 30 条 · 法律法规转致](条文补录1001.lean#L169) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L182) · [32](施行日期.lean#L1) |
| [咸阳市秸秆露天焚烧管理和综合利用条例](原文/咸阳市秸秆露天焚烧管理和综合利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64b8bf4343c) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 并列公开核对](条文补录2301.lean#L68) · [第 6 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 7 条 · 直接负责事项](条文补录801.lean#L71) · [第 8 条 · 鼓励事项](条文补录1501.lean#L96) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 10 条 · 组织职责核对](条文补录2801.lean#L169) · [第 11 条 · 明确事项核对](条文补录3001.lean#L25) · [第 12 条 · 并列四项任务](条文补录1101.lean#L325) · [第 13 条 · 并列三项任务](条文补录1101.lean#L338) · [第 14 条 · 并列两项任务](条文补录1101.lean#L351) · [第 15 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 16 条 · 层级履行核对](条文补录4701.lean#L133) · [第 17 条 · 分句条件义务](条文补录601.lean#L131) · [第 18 条 · 罚款区间](数值规则.lean#L70) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 20 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 22 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 23 条 · 法律法规转致](条文补录1001.lean#L234) · [第 24 条 · 施行日](条文补录14201.lean#L48) |
