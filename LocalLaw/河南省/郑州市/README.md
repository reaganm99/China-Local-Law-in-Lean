# 郑州市地方性法规

[返回河南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 66 件**　共归档 66 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 2,842 / 2,842 个可计条号，其中 2,777 条涉及具体规则，另有 65 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [郑州市不动产登记服务条例](https://flk.npc.gov.cn/detail?id=ff80818181d8254f018210f19a222918)

索引公布日 2022-06-20，施行日 2022-10-01。

> 第四条　市、县（市)、区人民政府应当加强对不动产登记服务工作的领导，研究、协调不动产登记服务重大事项，将不动产登记工作所需经费纳入同级财政预算。

[第 4 条 · 市、县（市）、区人民政府 · 查看 Lean 形式化](郑州市不动产登记服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（市）、区人民政府。领导登记服务，研究协调重大事项，登记经费列入同级财政预算。 -/
def governmentRegistrationDuties (leadership majorMatterReview coordination sameLevelBudget : Bool) : Bool :=
  leadership && majorMatterReview && coordination && sameLevelBudget

theorem leadershipWithoutBudgetInsufficient (leadership majorMatterReview coordination : Bool) :
    governmentRegistrationDuties leadership majorMatterReview coordination false = false := by
  simp [governmentRegistrationDuties]

example : governmentRegistrationDuties true true true true = true := by decide
example : governmentRegistrationDuties true true false true = false := by decide
```

</details>

### [郑州市中医药发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cce03da359c)

索引公布日 2025-12-23，施行日 2026-03-01。

> 第一条　为了促进中医药传承创新发展，建设中医药强市，发挥中医药独特优势和作用，提升人民健康水平，根据《中华人民共和国中医药法》、《河南省中医药条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的中医药传承创新和强市建设 · 查看 Lean 形式化](郑州市中医药发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的中医药传承创新和强市建设。立法目的中的中医药传承创新和强市建设，按条文所列条件判断。 -/
def supportsLocalDevelopment (inheritance : Bool) (innovation : Bool) (strongerCity : Bool) : Bool := inheritance && innovation && strongerCity

theorem supportsLocalDevelopmentApplies : supportsLocalDevelopment true true true = true := by decide

example : supportsLocalDevelopment true true true = true := supportsLocalDevelopmentApplies
example : supportsLocalDevelopment true false true = false := by decide
```

</details>

> 第二条　本市行政区域内中医药服务、产业发展、教育科研、文化传承及保障监督等活动，适用本条例。
> 本条例未作规定的，适用有关法律、法规的规定。

[第 2 条 · 本市行政区域内的条例列举活动 · 查看 Lean 形式化](郑州市中医药发展促进条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市行政区域内的条例列举活动。本市行政区域内的条例列举活动，按条文所列条件判断。 -/
def localScope (inCity : Bool) (listedActivity : Bool) : Bool := inCity && listedActivity

theorem localScopeApplies : localScope true true = true := by decide

example : localScope true true = true := localScopeApplies
example : localScope false true = false := by decide
```

</details>

> 第三条　发展中医药事业应当遵循中医药发展规律，坚持传承和创新、保护和发展相结合，运用现代科学解读中医药学原理，发挥中医药特色优势，提升中医药防病治病能力和水平，满足人民群众日益增长的美好生活需求。

[第 3 条 · 中医药发展中的传承创新和保护发展并重 · 查看 Lean 形式化](郑州市中医药发展促进条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中医药发展中的传承创新和保护发展并重。中医药发展中的传承创新和保护发展并重，按条文所列条件判断。 -/
def developmentPrinciples (inheritance : Bool) (innovation : Bool) (protection : Bool) (development : Bool) : Bool := inheritance && innovation && protection && development

theorem developmentPrinciplesApplies : developmentPrinciples true true true true = true := by decide

example : developmentPrinciples true true true true = true := developmentPrinciplesApplies
example : developmentPrinciples true true false true = false := by decide
```

</details>

> 第九条　支持国家医学中心（中医类）建设，打造以中医特色诊疗技术为引领的针灸中心、转化中心、制剂中心等医教研基地。
> 支持中医医疗机构承接国家、省级优质医疗资源平台建设，鼓励发展中医优势专科。改善中医专科诊疗设施，推广实施中医优势病种诊疗方案和临床路径，提高重大疑难疾病专科诊疗能力和疗效水平。

[第 9 条 · 支持中医医疗机构承接国家级或省级优质医疗资源平台 · 查看 Lean 形式化](郑州市中医药发展促进条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 支持中医医疗机构承接国家级或省级优质医疗资源平台。支持中医医疗机构承接国家级或省级优质医疗资源平台，按条文所列条件判断。 -/
def platformSupported (institution : Bool) (national : Bool) (provincial : Bool) : Bool := institution && (national || provincial)

theorem platformSupportedApplies : platformSupported true false true = true := by decide

example : platformSupported true false true = true := platformSupportedApplies
example : platformSupported true false false = false := by decide
```

</details>

> 第十条　市、县（市）、区公立中医医疗机构应当发挥中医药特色优势，在硬件建设、人员配备、科研创新等方面增加投入，结合自身优势牵头组建紧密型城市医疗集团、县域医疗卫生共同体。
> 社区卫生服务中心和乡镇卫生院应当设置中医馆，社区卫生服务站和村卫生室应当设立中医阁，提升基层医疗机构中医药服务能力。

[第 10 条 · 社区卫生服务中心和乡镇卫生院设置中医馆 · 查看 Lean 形式化](郑州市中医药发展促进条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社区卫生服务中心和乡镇卫生院设置中医馆。社区卫生服务中心和乡镇卫生院设置中医馆，按条文所列条件判断。 -/
def communityHallRequired (communityCenter : Bool) (townshipCenter : Bool) : Bool := communityCenter || townshipCenter

theorem communityHallRequiredApplies : communityHallRequired false true = true := by decide

example : communityHallRequired false true = true := communityHallRequiredApplies
example : communityHallRequired false false = false := by decide
```

</details>

> 第十一条　政府举办的综合医院、妇幼保健机构、专科医院应当按照标准设置中医临床科室和中药房，合理配备中医医师、中医床位，提供中西医并重的诊疗、护理、康复、临床营养等全链条、全周期服务。二级以上综合医院应当设置国医苑，开展中西医协同旗舰医院、旗舰科室和中西医结合试点单位建设，促进中西医协同发展。
> 中医药主管部门应当建立中西医协同发展体系，科学配置中西医资源，推动医疗机构中西医联合诊疗、临床协作；完善西医学习中医制度，将中医药理论和临床应用等内容纳入非中医类别的执业医师继续教育和全科医师转岗培训内容，培养高层次中西医结合人才。

[第 11 条 · 二级以上综合医院设置国医苑 · 查看 Lean 形式化](郑州市中医药发展促进条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 二级以上综合医院设置国医苑。二级以上综合医院设置国医苑，按条文所列条件判断。 -/
def academyRequired (generalHospital : Bool) (grade : Nat) : Bool := generalHospital && decide (2 ≤ grade)

theorem academyRequiredApplies : academyRequired true 2 = true := by decide

example : academyRequired true 2 = true := academyRequiredApplies
example : academyRequired true 1 = false := by decide
```

</details>

> 第十二条　支持社会力量举办中医医疗机构，鼓励品牌化、连锁化发展。
> 社会力量举办的中医医疗机构在准入、执业、基本医疗保险、科研教学、医务人员职称评定等方面享有与政府举办的中医医疗机构同等的权利。

[第 12 条 · 社会力量举办的中医医疗机构享有同等准入权利 · 查看 Lean 形式化](郑州市中医药发展促进条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会力量举办的中医医疗机构享有同等准入权利。社会力量举办的中医医疗机构享有同等准入权利，按条文所列条件判断。 -/
def equalRights (socialSponsor : Bool) (chineseMedicineInstitution : Bool) : Bool := socialSponsor && chineseMedicineInstitution

theorem equalRightsApplies : equalRights true true = true := by decide

example : equalRights true true = true := equalRightsApplies
example : equalRights true false = false := by decide
```

</details>

> 第十三条　市、县（市）、区人民政府应当将中医医疗机构纳入传染病防治和突发公共卫生事件应急体系，加强中医药人才、设备、设施、应急药品与技术储备，建立完善中西医协同防治机制。
> 发生突发公共卫生事件时，市中医药主管部门应当在市突发公共卫生事件应急指挥机构的统一领导下，第一时间组织中医药专家研究制定防治方案，选派中医药专业技术人员参与医学救援，深度介入预防、治疗和康复全过程。

[第 13 条 · 地方政府将中医医疗机构纳入突发公共卫生事件应急体系 · 查看 Lean 形式化](郑州市中医药发展促进条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方政府将中医医疗机构纳入突发公共卫生事件应急体系。地方政府将中医医疗机构纳入突发公共卫生事件应急体系，按条文所列条件判断。 -/
def includeInstitution (localGovernment : Bool) (chineseMedicineInstitution : Bool) : Bool := localGovernment && chineseMedicineInstitution

theorem includeInstitutionApplies : includeInstitution true true = true := by decide

example : includeInstitution true true = true := includeInstitutionApplies
example : includeInstitution true false = false := by decide
```

</details>

> 第二十一条　鼓励研制中药新药和生产来源于古代经典名方的中药复方制剂。支持药品生产企业运用现代技术和工艺研发传统中成药，鼓励进行二次开发研究，提高药品质量和疗效，培育具有竞争力的中药品牌。

[第 21 条 · 中药产业发展政策以培育具有竞争力的中药品牌为目标 · 查看 Lean 形式化](郑州市中医药发展促进条例.lean#L113)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中药产业发展政策以培育具有竞争力的中药品牌为目标。中药产业发展政策以培育具有竞争力的中药品牌为目标，按条文所列条件判断。 -/
def brandPolicyObjective (medicineBrand : Bool) (competitive : Bool) : Bool := medicineBrand && competitive

theorem brandPolicyObjectiveApplies : brandPolicyObjective true true = true := by decide

example : brandPolicyObjective true true = true := brandPolicyObjectiveApplies
example : brandPolicyObjective true false = false := by decide
```

</details>

> 第二十二条　支持建设区域中药制剂中心，推动区域中药制剂规模化、标准化发展。
> 区域中药制剂中心应当建立健全质量管理体系，推动医疗机构中药制剂科研、生产、教学协调发展。

[第 22 条 · 区域中药制剂中心的质量管理体系义务 · 查看 Lean 形式化](郑州市中医药发展促进条例.lean#L125)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域中药制剂中心的质量管理体系义务。区域中药制剂中心的质量管理体系义务，按条文所列条件判断。 -/
def qualitySystemRequired (regional : Bool) (preparationCenter : Bool) : Bool := regional && preparationCenter

theorem qualitySystemRequiredApplies : qualitySystemRequired true true = true := by decide

example : qualitySystemRequired true true = true := qualitySystemRequiredApplies
example : qualitySystemRequired false true = false := by decide
```

</details>

> 第二十三条　支持医疗机构建设符合中药制剂生产规范的制剂室，推动医疗机构中药制剂共享和研发转化。
> 医疗机构配制的中药制剂品种，应当依法取得制剂批准文号。仅应用传统工艺配制的中药制剂品种，按照国家有关规定向省药品监督管理部门备案后即可配制，不需要取得制剂批准文号。
> 医疗机构配制的中药制剂，依法经省药品监督管理部门批准，可以在指定的医疗机构之间调剂使用。

[第 23 条 · 省药监部门批准后在指定医疗机构间调剂的行政许可 · 查看 Lean 形式化](郑州市中医药发展促进条例.lean#L138)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省药监部门批准后在指定医疗机构间调剂的行政许可。省药监部门批准后在指定医疗机构间调剂的行政许可，按条文所列条件判断。 -/
def transferPermitted (approved : Bool) (designatedInstitutions : Bool) : Bool := approved && designatedInstitutions

theorem transferPermittedApplies : transferPermitted true true = true := by decide

example : transferPermitted true true = true := transferPermittedApplies
example : transferPermitted true false = false := by decide
```

</details>

> 第二十七条　文化广电和旅游、中医药主管部门应当挖掘整合自然资源、中医药资源，支持企业开发医疗康复、养生保健、文化体验等以岐黄文化为特色的旅游项目。

[第 27 条 · 主管部门支持企业开发具有岐黄文化特色的旅游项目 · 查看 Lean 形式化](郑州市中医药发展促进条例.lean#L152)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门支持企业开发具有岐黄文化特色的旅游项目。主管部门支持企业开发具有岐黄文化特色的旅游项目，按条文所列条件判断。 -/
def tourismSupport (enterprise : Bool) (tourism : Bool) (culturalTheme : Bool) : Bool := enterprise && tourism && culturalTheme

theorem tourismSupportApplies : tourismSupport true true true = true := by decide

example : tourismSupport true true true = true := tourismSupportApplies
example : tourismSupport true true false = false := by decide
```

</details>

> 第三十六条　支持研发中医预防、保健、监测、检测、诊断、治疗、康复系列设备和中药生产、流通、使用、评价等环节的智能设备，创新开发可穿戴、数字化、新型智能化的中医医疗器械，以及中医健康辨识与干预设备。

[第 36 条 · 支持中药流通环节智能设备研发 · 查看 Lean 形式化](郑州市中医药发展促进条例.lean#L164)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 支持中药流通环节智能设备研发。支持中药流通环节智能设备研发，按条文所列条件判断。 -/
def smartEquipmentSupport (circulation : Bool) (intelligentEquipment : Bool) (research : Bool) : Bool := circulation && intelligentEquipment && research

theorem smartEquipmentSupportApplies : smartEquipmentSupport true true true = true := by decide

example : smartEquipmentSupport true true true = true := smartEquipmentSupportApplies
example : smartEquipmentSupport true false true = false := by decide
```

</details>

> 第四十六条　提供中医养生保健服务的非医疗机构及其人员，不得开展中医医疗活动，不得进行带有中医医疗性质的宣传，不得假借中医药理论和术语开展虚假宣传，欺骗和误导消费者，牟取不正当利益。
> 市场监督管理部门应当会同中医药主管部门等有关部门，加强对中医养生保健机构的监督管理，依法查处养生保健服务中的虚假宣传和欺诈等行为。

[第 46 条 · 非医疗机构提供养生保健服务时禁止带有中医医疗性质的宣传 · 查看 Lean 形式化](郑州市中医药发展促进条例.lean#L176)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非医疗机构提供养生保健服务时禁止带有中医医疗性质的宣传。非医疗机构提供养生保健服务时禁止带有中医医疗性质的宣传，按条文所列条件判断。 -/
def promotionProhibited (nonMedical : Bool) (wellnessService : Bool) (medicalPromotion : Bool) : Bool := nonMedical && wellnessService && medicalPromotion

theorem promotionProhibitedApplies : promotionProhibited true true true = true := by decide

example : promotionProhibited true true true = true := promotionProhibitedApplies
example : promotionProhibited true true false = false := by decide
```

</details>

> 第四十七条　中医药主管部门和其他有关部门未依照本条例规定履行职责的，由本级人民政府或者上级人民政府有关部门责令改正；情节严重的，对负有责任的领导人员和直接责任人员，依法给予处分。

[第 47 条 · 主管部门严重不履职时对责任人员依法处分 · 查看 Lean 形式化](郑州市中医药发展促进条例.lean#L189)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门严重不履职时对责任人员依法处分。主管部门严重不履职时对责任人员依法处分，按条文所列条件判断。 -/
def disciplineRequired (failedDuty : Bool) (serious : Bool) (responsible : Bool) : Bool := failedDuty && serious && responsible

theorem disciplineRequiredApplies : disciplineRequired true true true = true := by decide

example : disciplineRequired true true true = true := disciplineRequiredApplies
example : disciplineRequired true false true = false := by decide
```

</details>

### [郑州市中小学校学生人身伤害事故预防与处理条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8ee518d64e2)

索引公布日 2022-01-01，施行日 2022-01-01。

> 第一条　为有效预防和妥善处理中小学校学生人身伤害事故，保护学生和学校的合法权益，维护正常的教育教学秩序，根据《中华人民共和国教育法》、《中华人民共和国未成年人保护法》等有关法律、法规规定，结合本市实际，制定本条例。

[第 1 条 · 事故预防处理及保护学生学校权益和维持教学秩序的立法目的 · 查看 Lean 形式化](郑州市中小学校学生人身伤害事故预防与处理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 事故预防处理及保护学生学校权益和维持教学秩序的立法目的。事故预防处理及保护学生学校权益和维持教学秩序的立法目的，按条文所列条件判断。 -/
def statutoryPurposes (prevention : Bool) (handling : Bool) (rights : Bool) (order : Bool) : Bool := prevention && handling && rights && order

theorem statutoryPurposesApplies : statutoryPurposes true true true true = true := by decide

example : statutoryPurposes true true true true = true := statutoryPurposesApplies
example : statutoryPurposes true true false true = false := by decide
```

</details>

> 第六条　学生人身伤害事故的处理应当遵循及时、合法、客观公正、合理适当的原则，做到事实清楚、责任明确。

[第 6 条 · 事故处理原则中的及时合法和客观公正 · 查看 Lean 形式化](郑州市中小学校学生人身伤害事故预防与处理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 事故处理原则中的及时合法和客观公正。事故处理原则中的及时合法和客观公正，按条文所列条件判断。 -/
def properHandling (timely : Bool) (lawful : Bool) (impartial : Bool) : Bool := timely && lawful && impartial

theorem properHandlingApplies : properHandling true true true = true := by decide

example : properHandling true true true = true := properHandlingApplies
example : properHandling true false true = false := by decide
```

</details>

> 第九条　规划部门规划学校选址应当符合安全、消防、环保、卫生等要求，并按有关规定与集贸市场、交通主干道、公共娱乐场所、医院传染病病房、放射源等不利于学生学习和身心健康以及危及学生安全的场所保持安全距离。
> 学校周边不得新建产生有害气体、噪声等污染环境的项目，不得设置有毒、有害、易燃、易爆等危险品存放场所。现有的污染环境的项目和危险品存放场所，应当采取安全防护措施。

[第 9 条 · 学校周边新建污染环境项目的禁止规则 · 查看 Lean 形式化](郑州市中小学校学生人身伤害事故预防与处理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校周边新建污染环境项目的禁止规则。学校周边新建污染环境项目的禁止规则，按条文所列条件判断。 -/
def pollutingProjectProhibited (nearSchool : Bool) (newProject : Bool) (polluting : Bool) : Bool := nearSchool && newProject && polluting

theorem pollutingProjectProhibitedApplies : pollutingProjectProhibited true true true = true := by decide

example : pollutingProjectProhibited true true true = true := pollutingProjectProhibitedApplies
example : pollutingProjectProhibited true false true = false := by decide
```

</details>

> 第十七条　学校组织学生参加的劳动、实习、社会实践等教育教学活动，应当符合学生的心理、生理特点和身体健康状况，并应当在可预见的范围内采取必要的安全防范措施，保证学生活动及往返途中的安全。

[第 17 条 · 学校组织教育教学活动时对可预见风险采取必要措施 · 查看 Lean 形式化](郑州市中小学校学生人身伤害事故预防与处理条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校组织教育教学活动时对可预见风险采取必要措施。学校组织教育教学活动时对可预见风险采取必要措施，按条文所列条件判断。 -/
def safeguardsRequired (schoolOrganized : Bool) (educational : Bool) (foreseeable : Bool) : Bool := schoolOrganized && educational && foreseeable

theorem safeguardsRequiredApplies : safeguardsRequired true true true = true := by decide

example : safeguardsRequired true true true = true := safeguardsRequiredApplies
example : safeguardsRequired true true false = false := by decide
```

</details>

> 第二十四条　下列情形之一造成的学生人身伤害事故，由学校承担赔偿责任：
> （一）学校使用的教育教学设施、生活设施及设备不符合安全标准或管理、维护不当的；
> （二）学校组织的教育教学活动，未按规定对学生进行必要的安全教育且未采取必要的安全防护措施的；
> （三）学校组织的劳动、体育运动等体力活动，超出学生年龄和一般生理承受能力的；
> （四）向学生提供的药品、食品、饮用水、文具或者其他物品不符合卫生、安全标准的；
> （五）学校明知学生有不适应某种教育教学活动的特异体质或疾病，未予以必要照顾的；
> （六）学校明知学生患有需要隔离治疗的传染病但未采取有效防范措施的；
> （七）学校发现学生突发疾病或受伤害，未及时采取相应救护措施的；
> （八）教职员侮辱、殴打、体罚或者变相体罚学生的；
> （九）教职员擅离工作岗位，或者虽在工作岗位但未履行职责的；
> （十）其他依法应当由学校承担责任的情形。

[第 24 条 · 设施不合标准或管理维护不当造成事故的赔偿责任 · 查看 Lean 形式化](郑州市中小学校学生人身伤害事故预防与处理条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设施不合标准或管理维护不当造成事故的赔偿责任。设施不合标准或管理维护不当造成事故的赔偿责任，按条文所列条件判断。 -/
def facilityLiability (causedAccident : Bool) (substandard : Bool) (mismanaged : Bool) : Bool := causedAccident && (substandard || mismanaged)

theorem facilityLiabilityApplies : facilityLiability true false true = true := by decide

example : facilityLiability true false true = true := facilityLiabilityApplies
example : facilityLiability false true true = false := by decide
```

</details>

> 第二十五条　下列情形之一造成的学生人身伤害事故，学校管理并无不当的，不承担事故责任：
> （一）非因学校过错造成学生自杀、自伤的；
> （二）在学校组织的校外活动、课外活动以及住校期间，学生擅自离开集体或擅自离开学校发生事故的；
> （三）学生自行到校或放学后擅自滞留学校期间发生事故的；
> （四）其他依法不属于学校承担责任的情形。

[第 25 条 · 学校管理无不当且学生自行到校期间发生事故时免负事故责任 · 查看 Lean 形式化](郑州市中小学校学生人身伤害事故预防与处理条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校管理无不当且学生自行到校期间发生事故时免负事故责任。学校管理无不当且学生自行到校期间发生事故时免负事故责任，按条文所列条件判断。 -/
def noSchoolLiability (properManagement : Bool) (independentArrival : Bool) (accidentDuringArrival : Bool) : Bool := properManagement && independentArrival && accidentDuringArrival

theorem noSchoolLiabilityApplies : noSchoolLiability true true true = true := by decide

example : noSchoolLiability true true true = true := noSchoolLiabilityApplies
example : noSchoolLiability false true true = false := by decide
```

</details>

> 第二十七条　在学校负有管理责任的范围内，因学校和学生以外的第三人的过错造成学生人身伤害事故的，由第三人承担侵权责任；学校未尽到安全保障义务的，承担相应的补充责任。

[第 27 条 · 学校管理范围内第三人过错造成事故且学校未尽保障义务时的补充责任 · 查看 Lean 形式化](郑州市中小学校学生人身伤害事故预防与处理条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校管理范围内第三人过错造成事故且学校未尽保障义务时的补充责任。学校管理范围内第三人过错造成事故且学校未尽保障义务时的补充责任，按条文所列条件判断。 -/
def supplementalLiability (withinManagement : Bool) (thirdPartyCaused : Bool) (schoolFailed : Bool) : Bool := withinManagement && thirdPartyCaused && schoolFailed

theorem supplementalLiabilityApplies : supplementalLiability true true true = true := by decide

example : supplementalLiability true true true = true := supplementalLiabilityApplies
example : supplementalLiability true true false = false := by decide
```

</details>

> 第三十四条　学生人身伤害事故处理过程中，受伤害学生的监护人或参与事故处理的其他与受伤害学生有关的人员，不得有侮辱、殴打教职员、事故处理人员及侵占、破坏学校设施、设备的行为，不得扰乱学校正常的教育教学秩序。

[第 34 条 · 事故处理期间参与处理的有关人员不得扰乱正常教学秩序 · 查看 Lean 形式化](郑州市中小学校学生人身伤害事故预防与处理条例.lean#L110)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 事故处理期间参与处理的有关人员不得扰乱正常教学秩序。事故处理期间参与处理的有关人员不得扰乱正常教学秩序，按条文所列条件判断。 -/
def disruptionProhibited (relatedParticipant : Bool) (handling : Bool) (disruption : Bool) : Bool := relatedParticipant && handling && disruption

theorem disruptionProhibitedApplies : disruptionProhibited true true true = true := by decide

example : disruptionProhibited true true true = true := disruptionProhibitedApplies
example : disruptionProhibited true false true = false := by decide
```

</details>

> 第三十五条　学生人身伤害事故的赔偿范围和标准按照国家有关规定执行。
> 按照事故处理结果应当由学校负担的赔偿金，由学校负责筹措；学校筹措资金有困难的，由学校举办者协助筹措。
> 因学校过错发生重大、群体性学生人身伤害事故的处理所需资金，购买学校责任保险的，由责任保险赔付金解决，不足部分由学校举办者承担；未购买学校责任保险的，由学校举办者承担。

[第 35 条 · 学校筹措应负担的赔偿金困难时由举办者协助 · 查看 Lean 形式化](郑州市中小学校学生人身伤害事故预防与处理条例.lean#L122)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校筹措应负担的赔偿金困难时由举办者协助。学校筹措应负担的赔偿金困难时由举办者协助，按条文所列条件判断。 -/
def sponsorAssistance (schoolOwes : Bool) (fundingDifficult : Bool) : Bool := schoolOwes && fundingDifficult

theorem sponsorAssistanceApplies : sponsorAssistance true true = true := by decide

example : sponsorAssistance true true = true := sponsorAssistanceApplies
example : sponsorAssistance true false = false := by decide
```

</details>

> 第三十六条　发生学生人身伤害事故，学校有下列情形之一的，教育行政部门、公安机关、卫生行政部门应当责令其限期整顿；情节严重或者拒不改正的，依照有关法律、法规规定给予行政处罚。对直接负责的主管人员和其他直接责任人员由教育行政部门依法给予行政处分；构成犯罪的，依法追究刑事责任：
> （一）未按照规定履行职责，存在重大安全隐患的；
> （二）瞒报、缓报或者谎报学生人身伤害事故，造成严重后果的；
> （三）妨碍学生人身伤害事故调查或者提供虚假情况的。

[第 36 条 · 发生事故且学校妨碍调查或提供虚假情况时责令限期整顿 · 查看 Lean 形式化](郑州市中小学校学生人身伤害事故预防与处理条例.lean#L136)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发生事故且学校妨碍调查或提供虚假情况时责令限期整顿。发生事故且学校妨碍调查或提供虚假情况时责令限期整顿，按条文所列条件判断。 -/
def rectificationRequired (accident : Bool) (obstruction : Bool) (falseInformation : Bool) : Bool := accident && (obstruction || falseInformation)

theorem rectificationRequiredApplies : rectificationRequired true false true = true := by decide

example : rectificationRequired true false true = true := rectificationRequiredApplies
example : rectificationRequired true false false = false := by decide
```

</details>

> 第三十八条　受伤害学生的监护人或者其他有关人员，在事故处理过程中扰乱学校正常教育教学秩序，或者侵犯学校、教职员及事故处理人员合法权益，违反治安管理规定的，由公安机关依法处理；造成损失的，依法承担赔偿责任。

[第 38 条 · 有关人员在事故处理中扰乱教学秩序造成损失的赔偿 · 查看 Lean 形式化](郑州市中小学校学生人身伤害事故预防与处理条例.lean#L151)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关人员在事故处理中扰乱教学秩序造成损失的赔偿。有关人员在事故处理中扰乱教学秩序造成损失的赔偿，按条文所列条件判断。 -/
def civilCompensation (relatedPerson : Bool) (inProceedings : Bool) (disruption : Bool) (loss : Bool) : Bool := relatedPerson && inProceedings && disruption && loss

theorem civilCompensationApplies : civilCompensation true true true true = true := by decide

example : civilCompensation true true true true = true := civilCompensationApplies
example : civilCompensation true true true false = false := by decide
```

</details>

> 第三十九条　对学生人身伤害事故负有责任的学生，学校可以依据学籍管理的规定给予相应的处分；情节严重的，由有关部门依照有关法律、法规的规定予以处理。

[第 39 条 · 学校可依学籍管理规定处分对事故负有责任的学生 · 查看 Lean 形式化](郑州市中小学校学生人身伤害事故预防与处理条例.lean#L163)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校可依学籍管理规定处分对事故负有责任的学生。学校可依学籍管理规定处分对事故负有责任的学生，按条文所列条件判断。 -/
def schoolDisciplineMayApply (student : Bool) (responsible : Bool) (consistentWithEnrollmentRules : Bool) : Bool := student && responsible && consistentWithEnrollmentRules

theorem schoolDisciplineMayApplyApplies : schoolDisciplineMayApply true true true = true := by decide

example : schoolDisciplineMayApply true true true = true := schoolDisciplineMayApplyApplies
example : schoolDisciplineMayApply true false true = false := by decide
```

</details>

> 第四十条　本条例下列用语的含义为：
> （一）中小学校，是指本市行政区域内经批准依法设立的全日制小学、初级中学、高级中学、特殊教育学校、各类中等职业学校等教育机构。
> （二）学生，是指在本条第（一）项所列中小学校就读的受教育者。
> （三）教职员，是指本条第（一）项所列中小学校的校长、教师及其他工作人员。
> （四）教育教学活动期间，是指按照学校规定的校内活动期间和寄宿制学生住宿期间，以及学校组织安排的校外活动期间。
> （五）人身伤害，是指死亡、肢体残疾、组织器官功能障碍及其他影响人身健康的损伤。

[第 40 条 · 依法批准设于本市的全日制法定类别学校 · 查看 Lean 形式化](郑州市中小学校学生人身伤害事故预防与处理条例.lean#L175)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法批准设于本市的全日制法定类别学校。依法批准设于本市的全日制法定类别学校，按条文所列条件判断。 -/
def schoolDefinition (inCity : Bool) (approvedLawfully : Bool) (fullTime : Bool) (listedType : Bool) : Bool := inCity && approvedLawfully && fullTime && listedType

theorem schoolDefinitionApplies : schoolDefinition true true true true = true := by decide

example : schoolDefinition true true true true = true := schoolDefinitionApplies
example : schoolDefinition true false true true = false := by decide
```

</details>

> 第四十一条　技工学校的学生人身伤害事故的预防和处理工作依照本条例规定执行。

[第 41 条 · 技工学校学生伤害事故预防和处理直接适用 · 查看 Lean 形式化](郑州市中小学校学生人身伤害事故预防与处理条例.lean#L192)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 技工学校学生伤害事故预防和处理直接适用。技工学校学生伤害事故预防和处理直接适用，按条文所列条件判断。 -/
def technicalSchoolApplication (technicalSchool : Bool) (studentAccidentWork : Bool) : Bool := technicalSchool && studentAccidentWork

theorem technicalSchoolApplicationApplies : technicalSchoolApplication true true = true := by decide

example : technicalSchoolApplication true true = true := technicalSchoolApplicationApplies
example : technicalSchoolApplication false true = false := by decide
```

</details>

> 第四十二条　学前教育机构中的学龄前儿童，以及青少年宫、少年儿童活动中心、少年业余体校和其他校外教育机构的未成年学生人身伤害事故的预防与处理，参照本条例执行。

[第 42 条 · 学前教育机构学龄前儿童事故预防处理参照执行 · 查看 Lean 形式化](郑州市中小学校学生人身伤害事故预防与处理条例.lean#L204)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学前教育机构学龄前儿童事故预防处理参照执行。学前教育机构学龄前儿童事故预防处理参照执行，按条文所列条件判断。 -/
def preschoolReference (preschoolInstitution : Bool) (preschoolChild : Bool) : Bool := preschoolInstitution && preschoolChild

theorem preschoolReferenceApplies : preschoolReference true true = true := by decide

example : preschoolReference true true = true := preschoolReferenceApplies
example : preschoolReference true false = false := by decide
```

</details>

> 第四十三条　本条例自2007年1月1日起施行。

[第 43 条 · 何时开始施行 · 查看 Lean 形式化](郑州市中小学校学生人身伤害事故预防与处理条例.lean#L216)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。原文规定的2007年1月1日施行起点，按条文所列条件判断。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def commencement (date : Nat) : Bool := decide (20070101 ≤ date)

theorem commencementApplies : commencement 20070101 = true := by decide

example : commencement 20070101 = true := commencementApplies
example : commencement 20061231 = false := by decide
```

</details>

### [郑州市企业职工基本养老保险条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8b6b9007ec9)

索引公布日 2022-01-01，施行日 2022-01-01。

> 第十条　用人单位和参保人员缴纳的基本养老保险费，按照国家和省规定的比例分别记入统筹基金和个人账户，并按照国家和省规定计算利息。利息收入分别并入统筹基金和个人账户基金。

[第 10 条 · 全文 · 查看 Lean 形式化](郑州市企业职工基本养老保险条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。缴纳基本养老保险费分别按规定比例归入统筹基金和个人账户，利息计入相应基金。 -/
def pensionBooking10 (contributions coveredPayer allocationsNationalProvincial interestCalculated interestBookedToMatchingFunds : Bool) : Bool := contributions && coveredPayer && allocationsNationalProvincial && interestCalculated && interestBookedToMatchingFunds
theorem pensionBooking10Positive : pensionBooking10 true true true true true = true := rfl
example : pensionBooking10 true true true true true = true := rfl
example : pensionBooking10 true true true true false = false := rfl
```

</details>

> 第十九条　基本养老保险基金的运营应当保证基金的保值增值，除按照国家和省规定的运营方式和转定期存款外，不得利用基金从事其他任何形式的投资行为。
> 基本养老保险基金运营的所得收益全部并入基本养老保险基金。

[第 19 条 · 全文 · 查看 Lean 形式化](郑州市企业职工基本养老保险条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。基本养老保险基金只按规定方式运营或转定期，收益全部并入基金。 -/
def pensionOperation19 (basicPensionFund operation maintainsOrIncreases valueModeAllowed termDeposit earningsReturned : Bool) : Bool := basicPensionFund && operation && maintainsOrIncreases && (valueModeAllowed || termDeposit) && earningsReturned
theorem pensionOperation19Positive : pensionOperation19 true true true false true true = true := rfl
example : pensionOperation19 true true true false true true = true := rfl
example : pensionOperation19 true true true false false true = false := rfl
```

</details>

> 第二十二条　1994年12月31日前参加基本养老保险并按规定缴纳基本养老保险费的人员，从1995年1月1日起建立其基本养老保险个人账户；1995年1月1日以后缴纳基本养老保险费的人员，从本人缴费当月起建立其基本养老保险个人账户。

[第 22 条 · 全文 · 查看 Lean 形式化](郑州市企业职工基本养老保险条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。1994-12-31前参保且按规定缴费者从1995-01-01建立个人账户，1995-01-01以后缴费者自缴费当月建立。 -/
def individualAccountMonth22 (insuredByLegacyCutoff contributionsCompliant : Bool)
    (contributionDate : Nat) : Option Nat :=
  if insuredByLegacyCutoff && contributionsCompliant then some 199501
  else if 19950101 ≤ contributionDate then some (contributionDate / 100)
  else none
theorem legacyPensionStart22 : individualAccountMonth22 true true 19941231 = some 199501 := by decide
example : individualAccountMonth22 false true 19950320 = some 199503 := by decide
example : individualAccountMonth22 false true 19941231 = none := by decide
```

</details>

> 第三十条　基本养老金由统筹养老金、个人账户养老金组成。
> 退休、退职人员有视同缴费年限的，其基本养老金由统筹养老金、个人账户养老金和过渡性养老金组成。
> 2007年6月30日前在本市统筹范围内参加基本养老保险、2007年1月1日以后退休、退职的人员，其视同缴费年限发生在1994年12月31日以前的，其基本养老金由统筹养老金、个人账户养老金、过渡性养老金和过渡性补贴组成。

[第 30 条 · 全文 · 查看 Lean 形式化](郑州市企业职工基本养老保险条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。统筹与个人账户养老金为基础，视同缴费年限触发过渡性养老金；另外满足本市参保、退休退职日期及视同缴费日期三条件时加过渡性补贴。 -/
def pensionComponentCount30
    (withinMunicipalPool deemedPeriod : Bool) (insuredDate retiredDate deemedDate : Nat) : Nat :=
  2 + (if deemedPeriod then 1 else 0) +
    (if withinMunicipalPool && deemedPeriod &&
        decide (insuredDate ≤ 20070630 ∧ 20070101 ≤ retiredDate ∧ deemedDate ≤ 19941231)
     then 1 else 0)
theorem legacySupplement30 : pensionComponentCount30 true true 20070630 20070101 19941231 = 4 := by decide
example : pensionComponentCount30 true true 20070701 20070101 19941231 = 3 := by decide
example : pensionComponentCount30 true false 20070630 20070101 19941231 = 2 := by decide
```

</details>

### [郑州市公路路政管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284851cf0760)

国家库快照版本 4028abcc612777930161284851cf0760。

> 第十条　在大型公路桥梁上下游各二百米范围内不得采挖砂石、修筑堤坝、倾倒垃圾、压缩或扩宽河床、进行爆破作业等妨碍桥梁安全畅通的行为。
> 在公路隧道上方和洞口外一百米范围内不得任意取土、采石、伐木、烧窑、刷坡、爆破等妨碍隧道安全畅通的行为。

[第 10 条 · 道路桥隧保护范围的活动禁令 · 查看 Lean 形式化](郑州市公路路政管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路桥隧保护范围的活动禁令。大型公路桥梁与公路隧道法定保护范围内分别不得从事危及安全畅通的作业 -/
def roadStructureProtectionAreaBan (largeBridge bridgeProtectionArea roadTunnel tunnelProtectionArea activityThreatensSafetyOrFlow : Bool) : Bool :=
  ((largeBridge && bridgeProtectionArea) || (roadTunnel && tunnelProtectionArea)) && activityThreatensSafetyOrFlow

theorem roadStructureProtectionAreaBanBoundary :
    roadStructureProtectionAreaBan true true true true true = true ∧ roadStructureProtectionAreaBan true true true true false = false := by decide

example : roadStructureProtectionAreaBan true true true true true = true := by decide
example : roadStructureProtectionAreaBan true true true true false = false := by decide
```

</details>

> 第二十条　运输易遗漏抛撒物资的车辆，应按有关规定采取防护措施，不得污染公路。污染公路的应负责清除或承担清理费用。

[第 20 条 · 污染清理义务 · 查看 Lean 形式化](郑州市公路路政管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 污染清理义务。运输易抛撒物资的车辆污染公路时，须清除污染或承担清理费用 -/
def pollutionCleanupComplies (spillProneLoad polluted removed paidCost : Bool) : Bool :=
  !(spillProneLoad && polluted) || removed || paidCost

theorem costDueWithoutRemoval (paidCost : Bool) :
    pollutionCleanupComplies true true false paidCost = paidCost := by
  cases paidCost <;> decide

example : pollutionCleanupComplies true true true false = true := by decide
example : pollutionCleanupComplies true true false false = false := by decide
```

</details>

> 第二十三条　规划、城乡建设和土地管理部门，在公路沿线进行城市、村镇规划、建设和批准用地时，应征求交通行政管理部门意见，在公路两侧建筑红线内不得批准永久性工程设施和建筑用地。

[第 23 条 · 公路沿线规划审批 · 查看 Lean 形式化](郑州市公路路政管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公路沿线规划审批。沿线规划、建设或用地审批须征求交通行政管理部门意见，且不得批准建筑红线内的永久性工程设施和建筑用地 -/
def roadsideDecisionComplies (coveredDecision consulted prohibitedApproval : Bool) : Bool :=
  !coveredDecision || (consulted && !prohibitedApproval)

theorem consultationCannotPermitRedLineApproval :
    roadsideDecisionComplies true true true = false := by decide

example : roadsideDecisionComplies true true false = true := by decide
example : roadsideDecisionComplies true false false = false := by decide
```

</details>

> 第三十二条　本条例所称公路用地是指公路两侧边沟（或者截水沟）及边沟（或者截水沟）以外一米范围的土地，已经征用超过一米的，以实际征用宽度为准。
> 本条例所称公路两侧建筑红线内的永久性工程设施是指在地面或地下，采用耐久性建筑材料构筑的，使用期限在半年以上的各种构造物或设施。公路设施除外。

[第 32 条 · 第一款公路用地外延 · 查看 Lean 形式化](郑州市公路路政管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款公路用地外延。以边沟或截水沟外一米为基准，已经征用超过一米时按实际征用宽度 -/
def outerRoadLandWidthCm (acquiredWidthCm : Nat) : Nat :=
  max 100 acquiredWidthCm

theorem widerAcquisitionControls (width : Nat) (h : 100 < width) :
    outerRoadLandWidthCm width = width :=
  Nat.max_eq_right (Nat.le_of_lt h)

example : outerRoadLandWidthCm 150 = 150 := by decide
example : outerRoadLandWidthCm 70 ≠ 70 := by decide
```

</details>

### [郑州市农业投资保障条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb1791a84)

索引公布日 2010-12-20。

> 第十一条　上级人民政府或有关部门拨付的用于农业投资项目的资金，不计入本级财政经常性农业投资。

[第 11 条 · 全文 · 查看 Lean 形式化](郑州市农业投资保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。上级政府或部门农业项目拨款不纳入本级经常性农业投资。 -/
def agricultureFundingExcluded11 (higherGovernment higherDepartment appropriation agriculturalProject : Bool) : Bool := (higherGovernment || higherDepartment) && appropriation && agriculturalProject
theorem agricultureFundingExcluded11Positive : agricultureFundingExcluded11 false true true true = true := rfl
example : agricultureFundingExcluded11 false true true true = true := rfl
example : agricultureFundingExcluded11 true false true false = false := rfl
```

</details>

### [郑州市农村财务管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856)

索引公布日 2005-04-22。

> 第十条　因有提供虚假财务会计报告、做假帐、隐匿或者故意销毁会计资料、贪污、挪用公款、职务侵占等与会计职务有关的违法行为被依法追究刑事责任的人员，不得从事财会工作。

[第 10 条 · 刑事责任导致的财会任职限制 · 查看 Lean 形式化](郑州市农村财务管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 刑事责任导致的财会任职限制。因与会计职务有关的违法行为被依法追究刑事责任的人员不得从事财会工作 -/
def accountingWorkBarApplies (accountingRelatedOffense criminalLiabilityPursued : Bool) : Bool :=
  accountingRelatedOffense && criminalLiabilityPursued

theorem accountingOffenseWithCriminalLiabilityBarsWork (related pursued : Bool)
    (hRelated : related = true) (hPursued : pursued = true) :
    accountingWorkBarApplies related pursued = true := by
  simp [accountingWorkBarApplies, hRelated, hPursued]

example : accountingWorkBarApplies true true = true := by decide
example : accountingWorkBarApplies true false = false := by decide
example : accountingWorkBarApplies false true = false := by decide
```

</details>

> 第三十五条　违反本条例的行为，同时又违反其他法律、法规的，有关主管部门还应按照有关法律、法规的规定处罚。但同一违法行为不得重复罚款。罚款一律缴同级财政。

[第 35 条 · 同一违法行为罚款及缴库 · 查看 Lean 形式化](郑州市农村财务管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同一违法行为罚款及缴库。同一违法行为不得重复罚款，罚款一律缴同级财政 -/
def fineHandlingComplies (finesForSameViolation : Nat) (allFinesRemittedToSameLevel : Bool) : Bool :=
  decide (finesForSameViolation ≤ 1) &&
    (decide (finesForSameViolation = 0) || allFinesRemittedToSameLevel)

theorem remittanceCannotCureDuplicateFine (fines : Nat) (h : 2 ≤ fines) :
    fineHandlingComplies fines true = false := by
  have noSingleFine : ¬ fines ≤ 1 := by omega
  simp [fineHandlingComplies, noSingleFine]

example : fineHandlingComplies 1 true = true := by decide
example : fineHandlingComplies 1 false = false := by decide
example : fineHandlingComplies 2 true = false := by decide
```

</details>

### [郑州市劳动用工条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704)

索引公布日 2012-08-22。

> 第二十七条　工资分配制度应当包括以下内容：
> （一）岗位工资分配办法；
> （二）工资调整办法；
> （三）奖金、津贴、补贴分配办法；
> （四）医疗期、休假等特殊情况下的工资分配办法。

[第 27 条 · 工资分配制度的法定内容 · 查看 Lean 形式化](郑州市劳动用工条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工资分配制度的法定内容。纳入岗位工资、调整、奖金津补贴和医疗期休假等特殊工资办法 -/
def payDistributionPolicyContents (positionWages wageAdjustments bonusesAndAllowances specialCircumstanceWages : Bool) : Bool :=
  positionWages && wageAdjustments && bonusesAndAllowances && specialCircumstanceWages

theorem payDistributionPolicyContentsBoundary :
    payDistributionPolicyContents true true true true = true ∧ payDistributionPolicyContents true true true false = false := by decide

example : payDistributionPolicyContents true true true true = true := by decide
example : payDistributionPolicyContents true true true false = false := by decide
```

</details>

### [郑州市医疗卫生设施规划建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81affd6116a5)

索引公布日 2025-11-04，施行日 2025-11-04。

> 第一条　为加强医疗卫生设施的规划和建设管理，均衡配置和有效利用医疗卫生资源，促进医疗卫生事业发展，根据《中华人民共和国城乡规划法》、《医疗机构管理条例》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 加强设施规划建设管理与均衡配置资源的立法目的 · 查看 Lean 形式化](郑州市医疗卫生设施规划建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 加强设施规划建设管理与均衡配置资源的立法目的。加强设施规划建设管理与均衡配置资源的立法目的，按条文所列条件判断。 -/
def planningPurposes (planningManagement : Bool) (constructionManagement : Bool) (balancedResources : Bool) : Bool := planningManagement && constructionManagement && balancedResources

theorem planningPurposesApplies : planningPurposes true true true = true := by decide

example : planningPurposes true true true = true := planningPurposesApplies
example : planningPurposes true false true = false := by decide
```

</details>

> 第二条　本条例所称医疗卫生设施，是指由各级人民政府和社会资本投资建设的，用于诊断、治疗、康复等医疗服务的设施，以及用于疾病预防控制、医疗紧急救援等公共卫生服务的设施。

[第 2 条 · 建设投资主体和设施服务类别的定义 · 查看 Lean 形式化](郑州市医疗卫生设施规划建设管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设投资主体和设施服务类别的定义。建设投资主体和设施服务类别的定义，按条文所列条件判断。 -/
def facilityDefinition (governmentFunded : Bool) (socialCapital : Bool) (medicalService : Bool) (publicHealthService : Bool) : Bool := (governmentFunded || socialCapital) && (medicalService || publicHealthService)

theorem facilityDefinitionApplies : facilityDefinition false true false true = true := by decide

example : facilityDefinition false true false true = true := facilityDefinitionApplies
example : facilityDefinition false false true true = false := by decide
```

</details>

> 第三条　本市行政区域内医疗卫生设施的规划和建设管理工作适用本条例。

[第 3 条 · 市域内医疗卫生设施规划和建设管理的适用范围 · 查看 Lean 形式化](郑州市医疗卫生设施规划建设管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市域内医疗卫生设施规划和建设管理的适用范围。市域内医疗卫生设施规划和建设管理的适用范围，按条文所列条件判断。 -/
def managementScope (inCity : Bool) (facility : Bool) (planning : Bool) (constructionManagement : Bool) : Bool := inCity && facility && (planning || constructionManagement)

theorem managementScopeApplies : managementScope true true false true = true := by decide

example : managementScope true true false true = true := managementScopeApplies
example : managementScope false true true true = false := by decide
```

</details>

> 第九条　医疗卫生设施布局专项规划由本级人民政府提请同级人民代表大会常务委员会批准后公布实施。
> 经批准的医疗卫生设施布局专项规划应当严格执行，非经原批准程序不得变更。

[第 9 条 · 本级政府提请同级人大常委会批准后公布实施 · 查看 Lean 形式化](郑州市医疗卫生设施规划建设管理条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本级政府提请同级人大常委会批准后公布实施。本级政府提请同级人大常委会批准后公布实施，按条文所列条件判断。 -/
def planPublication (governmentSubmitted : Bool) (sameLevelApproval : Bool) : Bool := governmentSubmitted && sameLevelApproval

theorem planPublicationApplies : planPublication true true = true := by decide

example : planPublication true true = true := planPublicationApplies
example : planPublication true false = false := by decide
```

</details>

> 第十二条　因调整城乡规划或者扩建、搬迁、合并医疗卫生设施等原因，需对原医疗卫生设施用地进行调整的，由市和县（市）、上街区城乡规划主管部门征求同级卫生行政部门意见后提出调整方案，报同级人民政府批准后实施。

[第 12 条 · 设施用地调整方案实施前征求同级卫生部门意见并由同级政府批准 · 查看 Lean 形式化](郑州市医疗卫生设施规划建设管理条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设施用地调整方案实施前征求同级卫生部门意见并由同级政府批准。设施用地调整方案实施前征求同级卫生部门意见并由同级政府批准，按条文所列条件判断。 -/
def adjustmentImplementation (consulted : Bool) (proposed : Bool) (approved : Bool) : Bool := consulted && proposed && approved

theorem adjustmentImplementationApplies : adjustmentImplementation true true true = true := by decide

example : adjustmentImplementation true true true = true := adjustmentImplementationApplies
example : adjustmentImplementation false true true = false := by decide
```

</details>

> 第十四条　社区卫生服务设施应当按照下列标准进行布局：
> （一）每五万到十万人口居住区设置一处社区卫生服务中心，建筑面积不小于四千平方米。新区社区卫生服务中心宜独立占地，用地面积不小于三千平方米；旧城区改造可不单独占地；
> （二）每五千到一万二千人口居住区设置的社区卫生服务站建筑面积应为三百到四百平方米。每三千到五千人口的独立地段设置一处社区卫生服务站，建筑面积不小于一百五十平方米。

[第 14 条 · 五万至十万人口居住区社区卫生服务中心建筑面积下限 · 查看 Lean 形式化](郑州市医疗卫生设施规划建设管理条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 五万至十万人口居住区社区卫生服务中心建筑面积下限。五万至十万人口居住区社区卫生服务中心建筑面积下限，按条文所列条件判断。 -/
def centerAreaRequirement (population : Nat) (buildingArea : Nat) : Bool := decide (50000 ≤ population ∧ population ≤ 100000 ∧ 4000 ≤ buildingArea)

theorem centerAreaRequirementApplies : centerAreaRequirement 50000 4000 = true := by decide

example : centerAreaRequirement 50000 4000 = true := centerAreaRequirementApplies
example : centerAreaRequirement 50000 3999 = false := by decide
```

</details>

> 第十五条　农村医疗卫生设施应当按照下列标准进行布局：
> （一）每个乡、镇由政府设置一所卫生院，建筑面积不少于一千五百平方米；
> （二）每个行政村设置一个村卫生室，建筑面积不少于一百二十平方米。

[第 15 条 · 行政村卫生室建筑面积不低于一百二十平方米 · 查看 Lean 形式化](郑州市医疗卫生设施规划建设管理条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政村卫生室建筑面积不低于一百二十平方米。行政村卫生室建筑面积不低于一百二十平方米，按条文所列条件判断。 -/
def villageRoomArea (village : Bool) (buildingArea : Nat) : Bool := village && decide (120 ≤ buildingArea)

theorem villageRoomAreaApplies : villageRoomArea true 120 = true := by decide

example : villageRoomArea true 120 = true := villageRoomAreaApplies
example : villageRoomArea true 119 = false := by decide
```

</details>

> 第十六条　因国家、省、市重点工程和城市基础设施建设等公共利益需要，确需征收医疗卫生设施用地的，征收人应当按照医疗卫生设施布局专项规划就近予以安置或者依法给予补偿。安置后的医疗卫生设施用地和建设标准不得低于原用地面积和建设标准。

[第 16 条 · 安置后用地面积和建设标准不得下降 · 查看 Lean 形式化](郑州市医疗卫生设施规划建设管理条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 安置后用地面积和建设标准不得下降。安置后用地面积和建设标准不得下降，按条文所列条件判断。 -/
def replacementStandards (oldArea : Nat) (newArea : Nat) (standardMaintained : Bool) : Bool := decide (oldArea ≤ newArea) && standardMaintained

theorem replacementStandardsApplies : replacementStandards 100 100 true = true := by decide

example : replacementStandards 100 100 true = true := replacementStandardsApplies
example : replacementStandards 100 99 true = false := by decide
```

</details>

> 第二十二条　新建、改建、扩建建设工程毗邻已建成医疗卫生设施或者医疗卫生设施规划用地的，应当符合国家规定的消防、安全、环保等要求，不得妨碍医疗卫生设施用房的通风、采光和日照，不得危害医疗卫生设施环境。

[第 22 条 · 毗邻设施的建设工程不得妨碍设施用房日照 · 查看 Lean 形式化](郑州市医疗卫生设施规划建设管理条例.lean#L112)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 毗邻设施的建设工程不得妨碍设施用房日照。毗邻设施的建设工程不得妨碍设施用房日照，按条文所列条件判断。 -/
def daylightRequirement (adjacent : Bool) (construction : Bool) (obstructsDaylight : Bool) : Bool := adjacent && construction && obstructsDaylight

theorem daylightRequirementApplies : daylightRequirement true true true = true := by decide

example : daylightRequirement true true true = true := daylightRequirementApplies
example : daylightRequirement false true true = false := by decide
```

</details>

> 第二十三条　医疗卫生设施卫生防护距离内不得规划、建设下列场所：
> （一）易燃易爆、剧毒、腐蚀性等危险品生产、储存、使用、经营场所；
> （二）畜禽饲养、屠宰场所；
> （三）废弃物收集、储存、处理场所；
> （四）高污染、高噪音和电磁辐射场所；
> （五）其他可能危害医疗卫生设施安全、环境的场所。
> 医疗卫生设施卫生防护距离的具体标准，按照有关规定执行。

[第 23 条 · 医疗卫生设施卫生防护距离内禁规划建设废弃物处理场所 · 查看 Lean 形式化](郑州市医疗卫生设施规划建设管理条例.lean#L124)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 医疗卫生设施卫生防护距离内禁规划建设废弃物处理场所。医疗卫生设施卫生防护距离内禁规划建设废弃物处理场所，按条文所列条件判断。 -/
def wasteSiteProhibited (withinDistance : Bool) (wasteTreatmentSite : Bool) : Bool := withinDistance && wasteTreatmentSite

theorem wasteSiteProhibitedApplies : wasteSiteProhibited true true = true := by decide

example : wasteSiteProhibited true true = true := wasteSiteProhibitedApplies
example : wasteSiteProhibited false true = false := by decide
```

</details>

> 第二十七条　本条例自2012年1月1日起施行。

[第 27 条 · 何时开始施行 · 查看 Lean 形式化](郑州市医疗卫生设施规划建设管理条例.lean#L142)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。原文规定的2012年1月1日施行起点，按条文所列条件判断。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def commencement (date : Nat) : Bool := decide (20120101 ≤ date)

theorem commencementApplies : commencement 20120101 = true := by decide

example : commencement 20120101 = true := commencementApplies
example : commencement 20111231 = false := by decide
```

</details>

### [郑州市古树名木及古树后备资源保护条例](https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87)

索引公布日 2021-11-10，施行日 2022-01-01。

> 第三条　古树名木及古树后备资源保护实行分级负责、属地管理，坚持政府主导、社会参与、全面保护、科学管养的原则。

[第 3 条 · 古树名木与后备资源保护工作的管理原则 · 查看 Lean 形式化](郑州市古树名木及古树后备资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古树名木与后备资源保护工作的管理原则。分级负责、属地管理，并落实政府主导、社会参与、全面保护和科学管养。 -/
def treeProtectionPrinciples (graded territorial government participation comprehensive scientific : Bool) : Bool :=
  graded && territorial && government && participation && comprehensive && scientific

theorem treeProtectionPrinciples_rule : treeProtectionPrinciples true true true false true true = false := by
  decide

example : treeProtectionPrinciples true true true true true true = true := by decide
example : treeProtectionPrinciples false true true true true true = false := by decide
```

</details>

> 第二十条　养护责任人发现古树名木受到人为损害、发生严重病虫害或者出现生长势衰弱、濒危等异常情形的，应当及时报告区县（市）古树名木主管部门。
> 区县（市）古树名木主管部门接到报告后，应当及时组织专家和技术人员进行现场调查，并采取土壤改良、有害生物防治、树洞防腐修补、树体支撑加固等复壮抢救措施，将复壮抢救情况记入古树名木档案。

[第 20 条 · 异常发现后的报告、调查与归档 · 查看 Lean 形式化](郑州市古树名木及古树后备资源保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 异常发现后的报告、调查与归档。养护责任人发现所列异常时及时报告。主管部门接报后及时组织专家和技术人员现场调查、采取复壮抢救措施并归档。 -/
def abnormalTreeReport (humanDamage severePests weakGrowth endangered otherAbnormal : Bool) : Bool :=
  humanDamage || severePests || weakGrowth || endangered || otherAbnormal

def treeResponseComplete (reported timelySurvey experts technicians rescue recorded : Bool) : Bool :=
  !reported || (timelySurvey && experts && technicians && rescue && recorded)

theorem severePestsRequireReport : abnormalTreeReport false true false false false = true := by
  decide

example : abnormalTreeReport false false false false false = false := by decide
example : treeResponseComplete true true true true true true = true := by decide
example : treeResponseComplete true true true true true false = false := by decide
```

</details>

> 第三十七条　市、区县（市）人民政府设立的古树名木及古树后备资源保护经费，应当用于古树名木及古树后备资源的养护管理、资源普查、建档挂牌、抢救复壮、保护设施的建设维修、技术培训、养护费用补助等。

[第 37 条 · 市和区县（市）人民政府设立的专项保护经费 · 查看 Lean 形式化](郑州市古树名木及古树后备资源保护条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市和区县（市）人民政府设立的专项保护经费。经费应投向列举的用途等。本模型以另行认定的保护用途表示开放列举。 -/
def treeFundUse (maintenance census registry rescue facilities training subsidy otherProtectionUse : Bool) : Bool :=
  maintenance || census || registry || rescue || facilities || training || subsidy || otherProtectionUse

theorem treeFundUse_rule : treeFundUse false false false false false false true false = true := by
  decide

example : treeFundUse false true false false false false false false = true := by decide
example : treeFundUse false false false false false false false false = false := by decide
```

</details>

### [郑州市城乡规划管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第八十六条　规划许可前的公示、专家评审、听证时间不计入规划许可的办理时限。

[第 86 条 · 办理时限扣除 · 查看 Lean 形式化](郑州市城乡规划管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 办理时限扣除。审批前公示、专家评审及听证不计入。一件案件的每个时间单位以一个互斥程序类别标记，避免重复扣除。 -/
inductive PlanningPermitTime where
  | priorPublicNotice | priorExpertReview | priorHearing | ordinaryProcessing
def countsForPlanningPermit : PlanningPermitTime → Bool
  | .ordinaryProcessing => true
  | _ => false
def planningPermitCountedDays (dailyStages : List PlanningPermitTime) : Nat :=
  (dailyStages.filter countsForPlanningPermit).length
theorem excludesPrePermitProcessTime (dailyStages : List PlanningPermitTime) :
    planningPermitCountedDays (.priorPublicNotice :: .priorExpertReview :: .priorHearing :: dailyStages) =
      planningPermitCountedDays dailyStages := by
  rfl
example : planningPermitCountedDays [.priorPublicNotice, .ordinaryProcessing, .priorHearing] = 1 := by decide
example : planningPermitCountedDays [.priorPublicNotice, .priorExpertReview, .priorHearing] ≠ 3 := by decide
```

</details>

### [郑州市城市中小学校幼儿园规划建设管理条例](https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c34a4fcb014a)

索引公布日 2020-08-05，施行日 2020-08-05。

> 第二条　本条例所称中小学校、幼儿园，是指全日制小学、初中、普通高中、中等职业学校、特殊教育学校及幼儿园。

[第 2 条 · 学校和幼儿园定义 · 查看 Lean 形式化](郑州市城市中小学校幼儿园规划建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校和幼儿园定义。幼儿园属于定义范围。小学、初中、普通高中、中等职业学校和特殊教育学校按全日制条件判断。 -/
inductive Institution where
  | primary | juniorHigh | generalSeniorHigh | secondaryVocational
  | specialEducation | kindergarten | other

def coveredInstitution (institution : Institution) (fullTime : Bool) : Bool :=
  match institution with
  | .primary | .juniorHigh | .generalSeniorHigh | .secondaryVocational
  | .specialEducation => fullTime
  | .kindergarten => true
  | .other => false

theorem partTimeVocationalSchoolExcluded :
    coveredInstitution .secondaryVocational false = false := rfl

example : coveredInstitution .kindergarten false = true := rfl
example : coveredInstitution .other true = false := rfl
```

</details>

### [郑州市城市供水管理条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8)

索引公布日 2020-08-05，施行日 2020-08-05。

> 第五十一条　二次供水管理单位对二次供水水质每月至少检测一次；对二次供水设施每半年至少清洗、消毒一次，并建立清洗、消毒档案。

[第 51 条 · 二次供水检测、维护与档案义务 · 查看 Lean 形式化](郑州市城市供水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 二次供水检测、维护与档案义务。二次供水管理单位每月至少检测水质一次，每半年履行法定清洁维护并建档 -/
def secondaryWaterTestingInterval (secondaryWaterManager monthlyWaterQualityTesting prescribedSemiannualMaintenance maintenanceArchives : Bool) : Bool :=
  secondaryWaterManager && monthlyWaterQualityTesting && prescribedSemiannualMaintenance && maintenanceArchives

theorem secondaryWaterTestingIntervalBoundary :
    secondaryWaterTestingInterval true true true true = true ∧ secondaryWaterTestingInterval true true true false = false := by decide

example : secondaryWaterTestingInterval true true true true = true := by decide
example : secondaryWaterTestingInterval true true true false = false := by decide
```

</details>

> 第五十三条　二次供水设施清洗、消毒完毕，经依法认证的水质检测机构检测合格方可投入使用，检测结果应当向用户公布。

[第 53 条 · 维护后投用及检测结果公示 · 查看 Lean 形式化](郑州市城市供水管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 维护后投用及检测结果公示。完成法定维护的设施经依法认证机构检测合格方可使用，并公布检测结果 -/
def secondaryWaterPostMaintenanceActivation (secondaryWaterFacility maintenanceComplete legallyCertifiedTester waterQualityPass usersInformed : Bool) : Bool :=
  secondaryWaterFacility && maintenanceComplete && legallyCertifiedTester && waterQualityPass && usersInformed

theorem secondaryWaterPostMaintenanceActivationBoundary :
    secondaryWaterPostMaintenanceActivation true true true true true = true ∧ secondaryWaterPostMaintenanceActivation true true true true false = false := by decide

example : secondaryWaterPostMaintenanceActivation true true true true true = true := by decide
example : secondaryWaterPostMaintenanceActivation true true true true false = false := by decide
```

</details>

### [郑州市城市公有房屋管理条例](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c)

索引公布日 2025-11-04，施行日 2025-11-04。

> 第三条　公有房屋所有权和使用权受国家法律保护，任何单位和个人不得侵犯。

[第 3 条 · 公有房屋所有权和使用权的保护 · 查看 Lean 形式化](郑州市城市公有房屋管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公有房屋所有权和使用权的保护。任何单位和个人均不得侵犯公有房屋所有权和使用权。 -/
def publicHousingRightsRespected (ownershipInfringed useInfringed : Bool) : Bool :=
  !(ownershipInfringed || useInfringed)

theorem publicHousingRightsRespected_rule : publicHousingRightsRespected false true = false := by
  decide

example : publicHousingRightsRespected false false = true := by decide
example : publicHousingRightsRespected true false = false := by decide
```

</details>

> 第三十条　出售已出租的公有房屋，在同等条件下，承租人有优先购买权。
> 公有房屋以出售等方式转让给承租人以外的其他人时，原产权人出租房屋的权利和义务应随之转移给新产权人。

[第 30 条 · 出租公有房屋的出售和向承租人以外主体的转让 · 查看 Lean 形式化](郑州市城市公有房屋管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出租公有房屋的出售和向承租人以外主体的转让。出售已出租房屋且条件相同时，承租人优先购买。通过出售等方式向承租人以外的人转让时，出租权利义务随之转移。 -/
def tenantPurchasePriority (leased sold equalTerms : Bool) : Bool :=
  leased && sold && equalTerms

def leaseRightsAndDutiesTransfer (leased transferred recipientIsTenant : Bool) : Bool :=
  leased && transferred && !recipientIsTenant

theorem nonSaleTransferCarriesLease :
    tenantPurchasePriority true false true = false ∧ leaseRightsAndDutiesTransfer true true false = true := by
  decide

example : tenantPurchasePriority true true true = true := by decide
example : tenantPurchasePriority true true false = false := by decide
example : leaseRightsAndDutiesTransfer true true true = false := by decide
```

</details>

> 第三十九条　公有房屋所有权人应对公有房屋定期进行检查，做好修缮和养护工作，确保公有房屋安全和正常使用。

[第 39 条 · 公有房屋所有权人的检查、修缮及养护职责 · 查看 Lean 形式化](郑州市城市公有房屋管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公有房屋所有权人的检查、修缮及养护职责。所有权人应定期检查，做好修缮和养护，确保安全与正常使用。 -/
def publicHousingOwnerDuties (regularInspection repair upkeep safe normalUse : Bool) : Bool :=
  regularInspection && repair && upkeep && safe && normalUse

theorem publicHousingOwnerDuties_rule : publicHousingOwnerDuties false true true true true = false := by
  decide

example : publicHousingOwnerDuties true true true true true = true := by decide
example : publicHousingOwnerDuties true true true false true = false := by decide
```

</details>

> 第四十一条　共有公有房屋和异产毗连公有房屋的修缮，由共有人或公有异产毗连房屋相关所有权人共同负责，按有关规定承担修缮费用。

[第 41 条 · 共有及异产毗连公有房屋的修缮 · 查看 Lean 形式化](郑州市城市公有房屋管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共有及异产毗连公有房屋的修缮。两类房屋均由相关权利人共同负责，并按有关规定承担费用。 -/
def jointPublicHousingRepair (coOwned adjacentDifferentOwners jointResponsibility expensesPerRules : Bool) : Bool :=
  !(coOwned || adjacentDifferentOwners) || (jointResponsibility && expensesPerRules)

theorem jointPublicHousingRepair_rule : jointPublicHousingRepair false true true false = false := by
  decide

example : jointPublicHousingRepair true false true true = true := by decide
example : jointPublicHousingRepair true false false true = false := by decide
```

</details>

> 第四十四条　出租人需修缮已出租的公有房屋，应提前告知承租人，双方应就修缮期间的有关问题签订书面协议。

[第 44 条 · 出租人需要修缮已出租的公有房屋 · 查看 Lean 形式化](郑州市城市公有房屋管理条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出租人需要修缮已出租的公有房屋。出租人应提前告知，双方应就修缮期间有关问题签订书面协议。 -/
def leasedHousingRepairProcedure (leased repairNeeded notifiedInAdvance signedWrittenAgreement : Bool) : Bool :=
  !(leased && repairNeeded) || (notifiedInAdvance && signedWrittenAgreement)

theorem leasedHousingRepairProcedure_rule : leasedHousingRepairProcedure true true true false = false := by
  decide

example : leasedHousingRepairProcedure true true true true = true := by decide
example : leasedHousingRepairProcedure true true false true = false := by decide
```

</details>

### [郑州市城市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed8b0dadb503c)

索引公布日 2022-01-01，施行日 2022-01-01。

> 第八条　养犬实行强制免疫制度。单位和个人养犬，应当按有关规定定期到依法设立的动物防疫机构对犬只进行检疫、防疫，办理免疫证明。
> 禁止冒用、涂改、伪造、转让、买卖免疫证明。

[第 8 条 · 免疫证明管理 · 查看 Lean 形式化](郑州市城市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 免疫证明管理。禁止冒用、涂改、伪造、转让或买卖免疫证明。 -/
def dogCertificateMisuseApplies (impersonated altered forged transferred traded : Bool) : Bool :=
  impersonated || altered || forged || transferred || traded

theorem dogCertificateMisuse (impersonated altered forged traded : Bool) : dogCertificateMisuseApplies impersonated altered forged true traded = true := by
  simp [dogCertificateMisuseApplies]

example : dogCertificateMisuseApplies false false true false false = true := by decide
example : dogCertificateMisuseApplies false false false false false = false := by decide
```

</details>

> 第二十条　养犬单位或者个人，发现所养犬只有狂犬病征兆时，应当立即将犬只送至动物防疫机构留验观察，严禁丢弃。动物防疫机构对确认为狂犬病的犬只，应当立即捕杀，并对犬尸作无害化处理。留验观察和对犬尸作无害化处理的费用，由养犬人承担。

[第 20 条 · 养犬人的费用承担 · 查看 Lean 形式化](郑州市城市养犬管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬人的费用承担。留验观察和无害化处理费用由养犬人承担。 -/
def dogOwnerCostLiabilityApplies (inspectionCost disposalCost : Bool) : Bool :=
  inspectionCost || disposalCost

theorem dogOwnerCostLiability (disposal : Bool) : dogOwnerCostLiabilityApplies true disposal = true := by
  simp [dogOwnerCostLiabilityApplies]

example : dogOwnerCostLiabilityApplies false true = true := by decide
example : dogOwnerCostLiabilityApplies false false = false := by decide
```

</details>

> 第二十五条　冒用、涂改、伪造、转让、买卖养犬证、犬只标识或者免疫证明的，由城市管理行政执法部门处以二千元罚款，有违法所得的，没收违法所得。

[第 25 条 · 养犬凭证违法行为的罚款和没收 · 查看 Lean 形式化](郑州市城市养犬管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬凭证违法行为的罚款和没收。冒用、涂改、伪造、转让或买卖指定凭证或标识，由城管行政执法部门处二千元罚款，有违法所得时没收。 -/
def dogDocumentProceedsForfeitureApplies (listedViolation illegalProceeds : Bool) : Bool :=
  listedViolation && illegalProceeds

theorem dogDocumentProceedsForfeiture (violation : Bool) : dogDocumentProceedsForfeitureApplies violation false = false := by
  simp [dogDocumentProceedsForfeitureApplies]

example : dogDocumentProceedsForfeitureApplies true true = true := by decide
example : dogDocumentProceedsForfeitureApplies true false = false := by decide

def dogDocumentFine (listedViolation : Bool) : Nat :=
  if listedViolation then 2000 else 0

example : dogDocumentFine true = 2000 := by decide
example : dogDocumentFine false = 0 := by decide
```

</details>

### [郑州市城市园林绿化条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9)

索引公布日 2024-10-16，施行日 2024-10-16。

> 第十三条　在城市国有土地上建设道路防护绿地和居住区以外的公园绿地，建设用地由市、县（市）、上街区人民政府采取划拨方式供应。

[第 13 条 · 全文 · 查看 Lean 形式化](郑州市城市园林绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。城市国有土地建道路防护绿地或居住区外公园时，由法定地方政府划拨。 -/
def greenLandAllocation13 (stateOwnedUrban landForRoadProtection parkOutsideResidential cityCountyOrShangjie allocation : Bool) : Bool := stateOwnedUrban && (landForRoadProtection || parkOutsideResidential) && cityCountyOrShangjie && allocation
theorem greenLandAllocation13Positive : greenLandAllocation13 true false true true true = true := rfl
example : greenLandAllocation13 true false true true true = true := rfl
example : greenLandAllocation13 true false true true false = false := rfl
```

</details>

> 第三十四条　加强绿化植物的病虫害防治，推广生物防治技术，建立虫情、病情、疫情测报、防治制度。
> 严格执行苗木、种子检疫制度。引进的种子、苗木应当按规定经植物检疫部门检疫，未经检疫或者检疫不合格的，不得引进、种植。

[第 34 条 · 第二款行政准入 · 查看 Lean 形式化](郑州市城市园林绿化条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款行政准入。引进种子苗木须由植物检疫部门检疫，未经或不合格不得引进种植。 -/
def plantQuarantineGate34 (introducedSeedsOrSaplings competentAgency checked passed : Bool) : Bool := introducedSeedsOrSaplings && competentAgency && checked && passed
theorem plantQuarantineGate34Positive : plantQuarantineGate34 true true true true = true := rfl
example : plantQuarantineGate34 true true true true = true := rfl
example : plantQuarantineGate34 true true true false = false := rfl
```

</details>

### [郑州市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第二十三条　临街建（构）筑物需要与城市道路、广场设置分界的，应当根据城市容貌标准选用透景、半透景的围墙、栅栏或者绿篱、花坛、草坪等作为分界，但需采取特别保卫措施的单位除外。

[第 23 条 · 临街分界容貌条件和保卫例外 · 查看 Lean 形式化](郑州市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临街分界容貌条件和保卫例外。临街建筑需分界时依容貌标准选择条列开放或绿化分界，需特别保卫的单位除外 -/
def roadsideBoundaryAppearanceRule (streetFacingConstruction needsBoundaryWithRoadOrSquare requiresSpecialProtection : Bool) : Bool :=
  streetFacingConstruction && needsBoundaryWithRoadOrSquare && !requiresSpecialProtection

theorem roadsideBoundaryAppearanceRuleBoundary :
    roadsideBoundaryAppearanceRule true true false = true ∧ roadsideBoundaryAppearanceRule true true true = false := by decide

example : roadsideBoundaryAppearanceRule true true false = true := by decide
example : roadsideBoundaryAppearanceRule true true true = false := by decide
```

</details>

> 第四十二条　环境卫生专业单位应当对垃圾收集站（点）和处理场定期灭害消毒，垃圾箱（桶）应当加盖（罩），防止污染环境和蚊蝇滋生。

[第 42 条 · 垃圾收集点和处理场的卫生管理职责 · 查看 Lean 形式化](郑州市城市市容和环境卫生管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 垃圾收集点和处理场的卫生管理职责。环卫专业单位应定期维护垃圾站场卫生，按规定覆盖垃圾箱桶 -/
def publicSanitationWasteManagementDuty (sanitationProvider wasteCollectionOrTreatmentSite periodicHygiene containersCovered : Bool) : Bool :=
  sanitationProvider && wasteCollectionOrTreatmentSite && periodicHygiene && containersCovered

theorem publicSanitationWasteManagementDutyBoundary :
    publicSanitationWasteManagementDuty true true true true = true ∧ publicSanitationWasteManagementDuty true true true false = false := by decide

example : publicSanitationWasteManagementDuty true true true true = true := by decide
example : publicSanitationWasteManagementDuty true true true false = false := by decide
```

</details>

### [郑州市城市房地产市场管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45)

索引公布日 2010-12-20。

> 第八条　土地使用权转让的，其地上建筑物、其他附着物随之转移。
> 地上建筑物、其他附着物所有权转让的，其使用范围内的土地使用权随之转让。但地上建筑物、其他附着物作为动产转让的除外。

[第 8 条 · 房地一并转让 · 查看 Lean 形式化](郑州市城市房地产市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房地一并转让。转让土地使用权时地上物随转；转让地上物所有权时使用范围内土地使用权随转，但作为动产转让时除外。 -/
def buildingTransferCarriesLandApplies (attachmentOwnershipTransfers asMovable : Bool) : Bool :=
  attachmentOwnershipTransfers && !asMovable

theorem buildingTransferCarriesLand (transfers : Bool) : buildingTransferCarriesLandApplies transfers true = false := by
  simp [buildingTransferCarriesLandApplies]

example : buildingTransferCarriesLandApplies true false = true := by decide
example : buildingTransferCarriesLandApplies true true = false := by decide

def landTransferCarriesAttachments (landUseTransfers hasAttachments : Bool) : Bool :=
  landUseTransfers && hasAttachments
```

</details>

> 第十条　转让房产必须持有房屋所有权证，预售商品房必须持有商品房预售许可证。

[第 10 条 · 房产转让和商品房预售的凭证 · 查看 Lean 形式化](郑州市城市房地产市场管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房产转让和商品房预售的凭证。房产转让须持房屋所有权证，商品房预售须持商品房预售许可证。 -/
def realEstateRequiredDocumentsApplies (transfersProperty presellsCommercialHousing ownershipCertificate presalePermit : Bool) : Bool :=
  (!transfersProperty || ownershipCertificate) && (!presellsCommercialHousing || presalePermit)

theorem realEstateRequiredDocuments  : realEstateRequiredDocumentsApplies true true true false = false := by
  simp [realEstateRequiredDocumentsApplies]

example : realEstateRequiredDocumentsApplies true true true true = true := by decide
example : realEstateRequiredDocumentsApplies true true true false = false := by decide
```

</details>

> 第二十五条　共有的房地产抵押，抵押人应取得其他共有人的书面同意。

[第 25 条 · 共有房地产抵押 · 查看 Lean 形式化](郑州市城市房地产市场管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共有房地产抵押。抵押人须取得其他共有人的书面同意。 -/
def coownedMortgageConsentApplies (coowned othersWrittenConsent : Bool) : Bool :=
  !coowned || othersWrittenConsent

theorem coownedMortgageConsent  : coownedMortgageConsentApplies true false = false := by
  simp [coownedMortgageConsentApplies]

example : coownedMortgageConsentApplies true true = true := by decide
example : coownedMortgageConsentApplies true false = false := by decide
```

</details>

### [郑州市城市房地产开发经营管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6)

索引公布日 2009-11-11。

> 第十七条　商品房预售款应专款用于该预售项目的开发建设，并按工程进度使用。

[第 17 条 · 商品房预售款的专项用途及进度 · 查看 Lean 形式化](郑州市城市房地产开发经营管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商品房预售款的专项用途及进度。预售款限用于本预售项目开发建设并按工程进度使用 -/
def housingPresaleFundsEarmarked (commercialHousingPresaleFunds spentOnSameProject disbursementTracksProgress : Bool) : Bool :=
  commercialHousingPresaleFunds && spentOnSameProject && disbursementTracksProgress

theorem housingPresaleFundsEarmarkedBoundary :
    housingPresaleFundsEarmarked true true true = true ∧ housingPresaleFundsEarmarked true true false = false := by decide

example : housingPresaleFundsEarmarked true true true = true := by decide
example : housingPresaleFundsEarmarked true true false = false := by decide
```

</details>

### [郑州市城市道路交通安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c)

索引公布日 2022-01-01，施行日 2022-01-01。

> 第二条　在本市中心城区规划范围内的车辆驾驶人、行人、乘车人以及与城市道路交通活动有关的单位和个人，均应遵守本条例。

[第 2 条 · 条例遵守主体 · 查看 Lean 形式化](郑州市城市道路交通安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例遵守主体。中心城区规划范围内的车辆驾驶人、行人、乘车人及与城市道路交通活动有关的单位和个人属于遵守主体。 -/
inductive TrafficParticipant where
  | driver | pedestrian | passenger | entity | individual

def mustComply (inPlanningArea : Bool) (participant : TrafficParticipant)
    (trafficRelated : Bool) : Bool :=
  inPlanningArea && (match participant with
    | .driver | .pedestrian | .passenger => true
    | .entity | .individual => trafficRelated)

theorem driverOutsidePlanningArea (related : Bool) :
    mustComply false .driver related = false := rfl

example : mustComply true .entity true = true := rfl
example : mustComply true .individual false = false := rfl
```

</details>

> 第五条　根据城市道路交通安全管理工作需要聘用的道路交通安全协管员，负责协助交通警察维护城市道路交通秩序，对城市道路交通安全违法行为进行劝阻。
> 道路交通安全协管员应当经市公安机关交通管理部门培训合格后，方能上岗。

[第 5 条 · 协管职责与上岗条件 · 查看 Lean 形式化](郑州市城市道路交通安全管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 协管职责与上岗条件。受聘协管员承担协助交警维护交通秩序和劝阻交通安全违法行为的职责，且上岗前须经市公安机关交通管理部门培训合格。 -/
inductive AssistantActivity where
  | assistPoliceWithOrder | dissuadeTrafficViolation | independentEnforcement

def allowedOnDuty (hired trainedByCityDepartment passed : Bool) : Bool :=
  hired && trainedByCityDepartment && passed

def assignedActivity (activity : AssistantActivity) : Bool :=
  match activity with
  | .assistPoliceWithOrder | .dissuadeTrafficViolation => true
  | .independentEnforcement => false

theorem qualificationRequiredForDuty (training : Bool) :
    allowedOnDuty true training false = false := by
  cases training <;> rfl

example : allowedOnDuty true true true = true := rfl
example : allowedOnDuty true false true = false := rfl
example : assignedActivity .dissuadeTrafficViolation = true := rfl
example : assignedActivity .independentEnforcement = false := rfl
```

</details>

> 第十八条　机动车信号灯和非机动车信号灯表示：
> （一）绿灯亮时，准许车辆通行，但转弯的车辆不得妨碍被放行的直行车辆、行人通行；
> （二）黄灯亮时，车辆应依次停在停止线以外，但已越过停止线的可以继续通行；
> （三）红灯亮时，禁止车辆通行。

[第 18 条 · 车辆信号灯通行规则 · 查看 Lean 形式化](郑州市城市道路交通安全管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 车辆信号灯通行规则。绿灯允许通行，但转弯不得妨碍放行的直行车辆或行人。黄灯未越线时依次停在停止线外，已越线可继续通行。红灯禁止通行。 -/
inductive Signal where
  | green | yellow | red

inductive SignalInstruction where
  | mayProceed | stopInOrderBeforeLine | mayNotProceed

def signalInstruction (signal : Signal) (crossedLine turning obstructsReleased : Bool) :
    SignalInstruction :=
  match signal with
  | .green => if turning && obstructsReleased then .mayNotProceed else .mayProceed
  | .yellow => if crossedLine then .mayProceed else .stopInOrderBeforeLine
  | .red => .mayNotProceed

theorem yellowAllowsContinuationAfterLine (turning obstructs : Bool) :
    signalInstruction .yellow true turning obstructs = .mayProceed := rfl

example : signalInstruction .yellow false false false = .stopInOrderBeforeLine := rfl
example : signalInstruction .green false true false = .mayProceed := rfl
example : signalInstruction .green false true true = .mayNotProceed := rfl
example : signalInstruction .red true false false = .mayNotProceed := rfl
```

</details>

### [郑州市实施《中华人民共和国工会法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399)

索引公布日 1994-07-06。

> 第一条　根据《中华人民共和国工会法》和国家有关法律、法规的规定，结合本市实际情况，制定本办法。

[第 1 条 · 以工会法及有关国家法律法规为依据并结合本市实际制定 · 查看 Lean 形式化](郑州市实施《中华人民共和国工会法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 以工会法及有关国家法律法规为依据并结合本市实际制定。以工会法及有关国家法律法规为依据并结合本市实际制定，按条文所列条件判断。 -/
def enactmentBasis (tradeUnionLaw : Bool) (relevantNationalRules : Bool) (localConditions : Bool) : Bool := tradeUnionLaw && relevantNationalRules && localConditions

theorem enactmentBasisApplies : enactmentBasis true true true = true := by decide

example : enactmentBasis true true true = true := enactmentBasisApplies
example : enactmentBasis true false true = false := by decide
```

</details>

> 第七条　各级工会成立女职工委员会。女职工不足二十五人的基层工会设女职工委员。

[第 7 条 · 女职工不足二十五人的基层工会设女职工委员 · 查看 Lean 形式化](郑州市实施《中华人民共和国工会法》办法.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 女职工不足二十五人的基层工会设女职工委员。女职工不足二十五人的基层工会设女职工委员，按条文所列条件判断。 -/
def memberPosition (grassroots : Bool) (women : Nat) : Bool := grassroots && decide (women < 25)

theorem memberPositionApplies : memberPosition true 24 = true := by decide

example : memberPosition true 24 = true := memberPositionApplies
example : memberPosition true 25 = false := by decide
```

</details>

> 第八条　市、县（市）、区总工会和产业工会具有社会团体法人资格。基层工会具备《中华人民共和国民法通则》规定的法人条件的，经上一级工会审查同意，依法取得社会团体法人资格。取得社会团体法人资格的工会，其工会主席是工会的法定代表人。

[第 8 条 · 基层工会取得法人资格须具备法定条件并经上级工会审查同意 · 查看 Lean 形式化](郑州市实施《中华人民共和国工会法》办法.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层工会取得法人资格须具备法定条件并经上级工会审查同意。基层工会取得法人资格须具备法定条件并经上级工会审查同意，按条文所列条件判断。 -/
def grassrootsLegalStatus (grassroots : Bool) (statutoryConditions : Bool) (upperUnionConsents : Bool) : Bool := grassroots && statutoryConditions && upperUnionConsents

theorem grassrootsLegalStatusApplies : grassrootsLegalStatus true true true = true := by decide

example : grassrootsLegalStatus true true true = true := grassrootsLegalStatusApplies
example : grassrootsLegalStatus true true false = false := by decide
```

</details>

> 第十条　工会主席、副主席由民主选举产生。任职期间不得随意调动其工作，确因工作需要调动时，应事先征得本级工会委员会和上一级工会的同意。

[第 10 条 · 在任主席因工作需要调动须先取得本级委员会与上级工会同意 · 查看 Lean 形式化](郑州市实施《中华人民共和国工会法》办法.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 在任主席因工作需要调动须先取得本级委员会与上级工会同意。在任主席因工作需要调动须先取得本级委员会与上级工会同意，按条文所列条件判断。 -/
def transferAllowed (workNecessity : Bool) (committeeConsent : Bool) (upperConsent : Bool) : Bool := workNecessity && committeeConsent && upperConsent

theorem transferAllowedApplies : transferAllowed true true true = true := by decide

example : transferAllowed true true true = true := transferAllowedApplies
example : transferAllowed true true false = false := by decide
```

</details>

> 第十八条　市、县（市）、区总工会的法律咨询服务机构，为保护职工和工会组织的合法权益提供服务。

[第 18 条 · 地方总工会法律咨询服务机构保护职工或工会组织权益 · 查看 Lean 形式化](郑州市实施《中华人民共和国工会法》办法.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方总工会法律咨询服务机构保护职工或工会组织权益。地方总工会法律咨询服务机构保护职工或工会组织权益，按条文所列条件判断。 -/
def workerRightsConsultation (localFederationService : Bool) (workersRights : Bool) (unionRights : Bool) : Bool := localFederationService && (workersRights || unionRights)

theorem workerRightsConsultationApplies : workerRightsConsultation true false true = true := by decide

example : workerRightsConsultation true false true = true := workerRightsConsultationApplies
example : workerRightsConsultation false true true = false := by decide
```

</details>

> 第十九条　工会有权检查企业的劳动条件、安全生产和卫生设施情况并提出意见，企业行政方面应当认真处理和答复。
> 工会发现企业行政方面违章指挥，强令工人冒险作业或在生产过程中发现明显重大事故隐患和职业危害，有权提出解决的建议；当发现危及职工生命安全的情况时，有权向企业行政方面或现场指挥人员建议组织职工撤离危险现场，企业行政方面或现场指挥人员必须及时作出处理决定。
> 工会有权参加职工伤亡事故和其他严重危害职工安全和健康等问题的调查，向有关部门提出处理意见，并有权要求追究直接负责的行政领导人和有关责任人员的责任。

[第 19 条 · 企业行政方面应当处理答复工会检查后提出的意见 · 查看 Lean 形式化](郑州市实施《中华人民共和国工会法》办法.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业行政方面应当处理答复工会检查后提出的意见。企业行政方面应当处理答复工会检查后提出的意见，按条文所列条件判断。 -/
def companyResponse (unionInspection : Bool) (opinionSubmitted : Bool) : Bool := unionInspection && opinionSubmitted

theorem companyResponseApplies : companyResponse true true = true := by decide

example : companyResponse true true = true := companyResponseApplies
example : companyResponse true false = false := by decide
```

</details>

> 第二十二条　工会应当教育职工以主人翁态度对待劳动，爱护国家和企业的财产，遵守劳动纪律，完成生产任务；协助企业、事业单位和机关行政方面办好集体福利事业，做好工资、劳动保护和劳动保险工作；会同行政方面组织职工开展业余文化、技术学习、职工培训和文娱、体育活动。

[第 22 条 · 工会会同行政方面组织职工业余文化或文娱体育活动 · 查看 Lean 形式化](郑州市实施《中华人民共和国工会法》办法.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工会会同行政方面组织职工业余文化或文娱体育活动。工会会同行政方面组织职工业余文化或文娱体育活动，按条文所列条件判断。 -/
def jointActivities (jointOrganization : Bool) (cultural : Bool) (recreation : Bool) (sports : Bool) : Bool := jointOrganization && (cultural || recreation || sports)

theorem jointActivitiesApplies : jointActivities true false false true = true := by decide

example : jointActivities true false false true = true := jointActivitiesApplies
example : jointActivities true false false false = false := by decide
```

</details>

> 第二十六条　工会负责职工劳动模范、先进生产（工作）者的宣传、教育、培养、推荐和管理工作。
> 市总工会有权授予事迹突出的职工"郑州市五一劳动奖章"，授予成绩优异的企业、事业单位"郑州市五一劳动奖状"。

[第 26 条 · 市总工会可向事迹突出职工颁授郑州市五一劳动奖章 · 查看 Lean 形式化](郑州市实施《中华人民共和国工会法》办法.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市总工会可向事迹突出职工颁授郑州市五一劳动奖章。市总工会可向事迹突出职工颁授郑州市五一劳动奖章，按条文所列条件判断。 -/
def medalAuthority (municipalFederation : Bool) (worker : Bool) (distinguished : Bool) : Bool := municipalFederation && worker && distinguished

theorem medalAuthorityApplies : medalAuthority true true true = true := by decide

example : medalAuthority true true true = true := medalAuthorityApplies
example : medalAuthority true true false = false := by decide
```

</details>

> 第三十三条　基层工会根据所承担任务和职工人数等情况，应有相适应的职能工作部门和专（兼）职工作人员。

[第 33 条 · 基层工会工作机构和人员配置须考虑任务及职工人数 · 查看 Lean 形式化](郑州市实施《中华人民共和国工会法》办法.lean#L110)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层工会工作机构和人员配置须考虑任务及职工人数。基层工会工作机构和人员配置须考虑任务及职工人数，按条文所列条件判断。 -/
def staffingFactors (grassroots : Bool) (matchesTasks : Bool) (matchesHeadcount : Bool) : Bool := grassroots && matchesTasks && matchesHeadcount

theorem staffingFactorsApplies : staffingFactors true true true = true := by decide

example : staffingFactors true true true = true := staffingFactorsApplies
example : staffingFactors true false true = false := by decide
```

</details>

> 第三十四条　企业、事业单位工会不脱产的委员应有一定的时间做工会工作，其占用的生产（工作）时间应计算生产（工作）量。不脱产的委员和工会会员，因参加工会组织的会议和活动，占用生产或工作时间，其工资照发，其他待遇不受影响。

[第 34 条 · 不脱产委员或工会会员参加组织活动占用工作时间时工资照发 · 查看 Lean 形式化](郑州市实施《中华人民共和国工会法》办法.lean#L122)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不脱产委员或工会会员参加组织活动占用工作时间时工资照发。不脱产委员或工会会员参加组织活动占用工作时间时工资照发，按条文所列条件判断。 -/
def payPreserved (partTimeCommittee : Bool) (unionMember : Bool) (unionActivity : Bool) (workTime : Bool) : Bool := (partTimeCommittee || unionMember) && unionActivity && workTime

theorem payPreservedApplies : payPreserved false true true true = true := by decide

example : payPreserved false true true true = true := payPreservedApplies
example : payPreserved false true false true = false := by decide
```

</details>

> 第三十五条　企业、事业单位、机关工会委员会的专职工作人员的工资、奖励、补贴由所在单位行政方面支付。劳动保险和其他福利待遇，享受本单位职工同等待遇。

[第 35 条 · 企业事业单位机关的工会委员会专职人员工资奖励补贴由所在单位行政方面支付 · 查看 Lean 形式化](郑州市实施《中华人民共和国工会法》办法.lean#L134)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业事业单位机关的工会委员会专职人员工资奖励补贴由所在单位行政方面支付。企业事业单位机关的工会委员会专职人员工资奖励补贴由所在单位行政方面支付，按条文所列条件判断。 -/
def unitPays (coveredUnit : Bool) (fullTimeCommitteeStaff : Bool) : Bool := coveredUnit && fullTimeCommitteeStaff

theorem unitPaysApplies : unitPays true true = true := by decide

example : unitPays true true = true := unitPaysApplies
example : unitPays true false = false := by decide
```

</details>

> 第四十三条　有下列行为之一的，工会可以向有关主管部门提出控告，或者向司法机关提起诉讼。有关行政主管部门根据情节轻重，对有关单位负责人和直接责任人，分别给予批评教育、行政处分或行政处罚；构成犯罪的，依法追究刑事责任：
> （一）阻挠、限制职工行使参加和组织工会权利的；
> （二）擅自组建、撤销工会组织或将工会组织与其他部门、机构合并的；
> （三）阻挠、妨碍职工代表大会和工会会员代表大会依法行使职权的；
> （四）阻挠、限制或妨碍工会组织依法行使权利的；
> （五）工会工作人员履行职责、维护职工合法权益而对其打击报复的；
> （六）故意拖欠、漏交、少交、截留工会经费，贪污工会经费的；
> （七）侵占、挪用、任意调拨工会的财产、经费和国家拨给工会使用的不动产的；
> （八）其他违反本办法的行为。

[第 43 条 · 阻挠或限制职工依法参加和组织工会时工会可控告或起诉 · 查看 Lean 形式化](郑州市实施《中华人民共和国工会法》办法.lean#L146)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 阻挠或限制职工依法参加和组织工会时工会可控告或起诉。阻挠或限制职工依法参加和组织工会时工会可控告或起诉，按条文所列条件判断。 -/
def complaintOrSuit (obstruction : Bool) (restriction : Bool) : Bool := obstruction || restriction

theorem complaintOrSuitApplies : complaintOrSuit false true = true := by decide

example : complaintOrSuit false true = true := complaintOrSuitApplies
example : complaintOrSuit false false = false := by decide
```

</details>

### [郑州市客运出租汽车管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7)

索引公布日 2024-10-16，施行日 2024-10-16。

> 第二十八条　客运出租汽车驾驶员在营运中遇有里程计价器、标志灯发生故障、车牌号码污损或不全等情形时，应停止营运，及时修复。

[第 28 条 · 营运中设备和号牌异常的停运 · 查看 Lean 形式化](郑州市客运出租汽车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 营运中设备和号牌异常的停运。出租汽车计价器标志灯故障或牌号污损不全时停运并及时修复 -/
def taxiOperationsSuspendedForDefect (taxiInService meterFault lampFault plateDamagedOrIncomplete : Bool) : Bool :=
  taxiInService && (meterFault || lampFault || plateDamagedOrIncomplete)

theorem taxiOperationsSuspendedForDefectBoundary :
    taxiOperationsSuspendedForDefect true true true true = true ∧ taxiOperationsSuspendedForDefect false true true true = false := by decide

example : taxiOperationsSuspendedForDefect true true true true = true := by decide
example : taxiOperationsSuspendedForDefect false true true true = false := by decide
```

</details>

> 第三十六条　客运出租汽车在载客途中，经过依法收费的桥涵、路段所支付的车辆通行费，由乘客负担。

[第 36 条 · 载客途中法定通行费由乘客负担 · 查看 Lean 形式化](郑州市客运出租汽车管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 载客途中法定通行费由乘客负担。出租汽车载客经过依法收费桥涵路段实际支付的通行费由乘客承担 -/
def taxiPassengerLawfulTollLiability (hiredTaxiCarryingPassenger legallyTolledSection vehicleTollPaid : Bool) : Bool :=
  hiredTaxiCarryingPassenger && legallyTolledSection && vehicleTollPaid

theorem taxiPassengerLawfulTollLiabilityBoundary :
    taxiPassengerLawfulTollLiability true true true = true ∧ taxiPassengerLawfulTollLiability true true false = false := by decide

example : taxiPassengerLawfulTollLiability true true true = true := by decide
example : taxiPassengerLawfulTollLiability true true false = false := by decide
```

</details>

### [郑州市嵩山历史建筑群保护管理条例](https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c43e993f03ab)

索引公布日 2020-08-05，施行日 2020-08-05。

> 第二条　本条例所称嵩山历史建筑群，包括登封市行政区域内的太室阙和中岳庙、少室阙、启母阙、嵩岳寺塔、少林寺建筑群（常住院、初祖庵、塔林）、会善寺、嵩阳书院、观星台等被确定为全国重点文物保护单位和省级文物保护单位的历史建筑。

[第 2 条 · 嵩山历史建筑群定义 · 查看 Lean 形式化](郑州市嵩山历史建筑群保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 嵩山历史建筑群定义。将列明建筑及符合条件的其他历史建筑纳入判断，要求位于登封市且属于全国重点或省级文物保护单位。 -/
inductive HeritageDesignation where
  | nationalMajor | provincial | other

inductive Structure where
  | taishiQueAndZhongyueTemple | shaoshiQue | qimuQue | songyuePagoda
  | shaolinMainCompound | chuZuHermitage | pagodaForest | huishanTemple
  | songyangAcademy | observatory | otherHistoric | nonHistoric

def coveredBuilding (building : Structure) (inDengfeng : Bool)
    (designation : HeritageDesignation) : Bool :=
  inDengfeng &&
    (match building with | .nonHistoric => false | _ => true) &&
    (match designation with | .nationalMajor | .provincial => true | .other => false)

theorem provincialHistoricalBuildingCovered :
    coveredBuilding .otherHistoric true .provincial = true := rfl

example : coveredBuilding .pagodaForest true .nationalMajor = true := rfl
example : coveredBuilding .observatory false .provincial = false := rfl
example : coveredBuilding .qimuQue true .other = false := rfl
```

</details>

> 第三条　凡在嵩山历史建筑保护区域内从事保护管理、生产经营、开发建设和旅游、考察、宗教、文化等活动的组织和个人，均应遵守本条例。

[第 3 条 · 保护区活动适用范围 · 查看 Lean 形式化](郑州市嵩山历史建筑群保护管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区活动适用范围。保护区域内从事保护管理、生产经营、开发建设、旅游、考察、宗教、文化等活动的组织或个人均须遵守条例，其他活动以是否属同类适用活动为输入。 -/
inductive Actor where
  | organization | individual

inductive Activity where
  | protectionManagement | business | development | tourism | investigation
  | religion | culture | other (isCovered : Bool)

def coveredActivity (activity : Activity) : Bool :=
  match activity with
  | .other isCovered => isCovered
  | _ => true

def mustComply (inside : Bool) (actor : Actor) (activity : Activity) : Bool :=
  match actor with
  | .organization | .individual => inside && coveredActivity activity

theorem tourismInProtectionAreaCovered (actor : Actor) :
    mustComply true actor .tourism = true := by
  cases actor <;> rfl

example : mustComply true .organization .religion = true := rfl
example : mustComply false .individual .culture = false := rfl
```

</details>

### [郑州市市政工程设施管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第二十四条　禁止在城市桥涵设施及保护范围内修建影响桥涵功能与安全的建筑物、构筑物及从事爆破、挖坑取土等有碍桥涵安全的作业。

[第 24 条 · 城市桥涵保护范围内的建设及作业禁令 · 查看 Lean 形式化](郑州市市政工程设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市桥涵保护范围内的建设及作业禁令。城市桥涵设施和保护范围内不得建设影响功能安全的建筑，或进行妨害桥涵安全的活动 -/
def bridgeCulvertSafetyProhibition (onBridgeCulvertFacility withinProtectionArea unsafeConstructionAffectingFunction workEndangersSafety : Bool) : Bool :=
  (onBridgeCulvertFacility || withinProtectionArea) && (unsafeConstructionAffectingFunction || workEndangersSafety)

theorem bridgeCulvertSafetyProhibitionBoundary :
    bridgeCulvertSafetyProhibition true true true true = true ∧ bridgeCulvertSafetyProhibition true true false false = false := by decide

example : bridgeCulvertSafetyProhibition true true true true = true := by decide
example : bridgeCulvertSafetyProhibition true true false false = false := by decide
```

</details>

### [郑州市教育督导条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f13917d6)

索引公布日 2001-10-12。

> 第三条　教育督导的对象是本级人民政府的教育及其他有关行政部门、下级人民政府及其教育行政部门、本级管辖的中等以下各类教育机构。

[第 3 条 · 教育督导对象 · 查看 Lean 形式化](郑州市教育督导条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育督导对象。本级政府的教育及其他有关行政部门、下级政府及其教育行政部门和本级管辖的中等以下教育机构均为督导对象。 -/
inductive EducationSubject where
  | currentEducationDepartment | otherRelevantDepartment | lowerGovernment | lowerEducationDepartment
  | institution (underJurisdiction secondaryOrBelow : Bool)
  | other

def educationSubjectCovered : EducationSubject → Bool
  | .currentEducationDepartment | .otherRelevantDepartment | .lowerGovernment | .lowerEducationDepartment => true
  | .institution underJurisdiction secondaryOrBelow => underJurisdiction && secondaryOrBelow
  | .other => false

theorem educationInstitutionScope :
    educationSubjectCovered (.institution true false) = false ∧
    educationSubjectCovered (.institution false true) = false := by decide

example : educationSubjectCovered .lowerGovernment = true := by decide
example : educationSubjectCovered (.institution true true) = true := by decide
example : educationSubjectCovered .other = false := by decide
```

</details>

> 第十五条　教育督导分为综合督导、专项督导和随访督导。

[第 15 条 · 教育督导法定分类 · 查看 Lean 形式化](郑州市教育督导条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育督导法定分类。教育督导分为综合、专项和随访三类。 -/
inductive EducationSupervisionKind where
  | comprehensive | special | followUp | other

def educationSupervisionListed : EducationSupervisionKind → Bool
  | .comprehensive | .special | .followUp => true
  | .other => false

theorem listedEducationSupervision :
    educationSupervisionListed .comprehensive = true ∧
    educationSupervisionListed .special = true := by decide

example : educationSupervisionListed .followUp = true := by decide
example : educationSupervisionListed .other = false := by decide
```

</details>

### [郑州市机动车维修市场管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da)

索引公布日 2004-08-23。

> 第二十八条　机动车辆综合性能检测机构对其出具的检测报告的真实性、准确性、合法性负责。

[第 28 条 · 车辆综合性能报告责任 · 查看 Lean 形式化](郑州市机动车维修市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 车辆综合性能报告责任。检测机构对本机构出具报告的真实性准确性合法性负责 -/
def motorTestingAgencyReportLiability (vehicleTestingAgency reportIssuedByAgency truthfulness accuracy legality : Bool) : Bool :=
  vehicleTestingAgency && reportIssuedByAgency && (truthfulness || accuracy || legality)

theorem motorTestingAgencyReportLiabilityBoundary :
    motorTestingAgencyReportLiability true true true true true = true ∧ motorTestingAgencyReportLiability true false true true true = false := by decide

example : motorTestingAgencyReportLiability true true true true true = true := by decide
example : motorTestingAgencyReportLiability true false true true true = false := by decide
```

</details>

### [郑州市涉案物品价格鉴证条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e073cd1f5e)

索引公布日 2002-08-22。

> 第十四条　涉案物品价格鉴证机构和价格鉴证人员，对出具的涉案物品价格鉴证结论的合法性、正确性和公正性负责。对在业务活动中取得和了解的资料，负责保守秘密。

[第 14 条 · 全文 · 查看 Lean 形式化](郑州市涉案物品价格鉴证条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。鉴证机构及人员对结论合法正确公正负责，并忠实保密。 -/
def valuationDuties14 (agency appraiser lawful correct fair confidential : Bool) : Bool := (agency || appraiser) && lawful && correct && fair && confidential
theorem valuationDuties14Positive : valuationDuties14 false true true true true true = true := rfl
example : valuationDuties14 false true true true true true = true := rfl
example : valuationDuties14 false true true true true false = false := rfl
```

</details>

> 第十六条　涉案物品价格鉴证机构依法作出的价格鉴证结论，是司法机关、行政执法机关、仲裁机构办理案件的证据。

[第 16 条 · 全文 · 查看 Lean 形式化](郑州市涉案物品价格鉴证条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。鉴证机构依法作出的结论可作为司法、执法和仲裁办案证据。 -/
def valuationEvidence16 (legalValuation issuedByValuationAgency judicial administrativeEnforcement arbitration : Bool) : Bool := legalValuation && issuedByValuationAgency && (judicial || administrativeEnforcement || arbitration)
theorem valuationEvidence16Positive : valuationEvidence16 true true false false true = true := rfl
example : valuationEvidence16 true true false false true = true := rfl
example : valuationEvidence16 false true true true true = false := rfl
```

</details>

### [郑州市物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d)

索引公布日 2021-09-02，施行日 2021-10-01。

> 第四条　发挥党组织的战斗堡垒作用，构建基层党建引领社区治理下的物业管理体系，建立居（村）民委员会、业主委员会、物业服务人协调运行机制，充分调动居民参与积极性，形成社区治理合力。

[第 4 条 · 基层党建引领的物业管理 · 查看 Lean 形式化](郑州市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层党建引领的物业管理。建立居（村）民委员会、业主委员会和物业服务人协调运行机制，并促进居民参与。 -/
def communityPropertyGovernance
    (partyLeadership residentsCommittee ownersCommittee serviceProvider encouragesParticipation : Bool) :
    Bool :=
  partyLeadership && residentsCommittee && ownersCommittee &&
    serviceProvider && encouragesParticipation

theorem coordinationRequiresPropertyServiceProvider
    (partyLeadership residentsCommittee ownersCommittee encouragesParticipation : Bool) :
    communityPropertyGovernance partyLeadership residentsCommittee ownersCommittee
      false encouragesParticipation = false := by
  simp [communityPropertyGovernance]

example : communityPropertyGovernance true true true true true = true := by decide
example : communityPropertyGovernance true true true true false = false := by decide
```

</details>

> 第十一条　业主依照法律、法规规定以及管理规约、物业服务合同约定行使权利，承担义务，不得以放弃权利为由不履行义务。
> 业主转让建筑物内住宅、经营性用房，其对共有部分享有的共有和共同管理的权利一并转让。

[第 11 条 · 业主义务及转让住宅或经营性用房 · 查看 Lean 形式化](郑州市物业管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主义务及转让住宅或经营性用房。放弃权利不能免除应履行的义务；转让建筑物内住宅或经营性用房时，共有与共同管理权一并转让。 -/
def ownerMustPerform (dutyApplies : Bool) (_rightsWaived : Bool) : Prop :=
  dutyApplies = true

inductive PremisesTransfer where
  | dwelling
  | businessSpace
  | other

def jointRightsTransferRequired : PremisesTransfer → Bool
  | .dwelling | .businessSpace => true
  | .other => false

theorem waiverDoesNotDischargeDuty (dutyApplies : Bool) :
    ownerMustPerform dutyApplies true ↔ ownerMustPerform dutyApplies false := by
  rfl

example : ownerMustPerform true true := by
  unfold ownerMustPerform
  decide
example : ¬ ownerMustPerform false true := by
  unfold ownerMustPerform
  decide
example : jointRightsTransferRequired .businessSpace = true := by decide
example : jointRightsTransferRequired .other = false := by decide
```

</details>

> 第六十三条　物业服务人应当配备必要的防汛、防火、防疫等应急救援物资和设施设备，在抢险救灾、疫情防控等公共突发事件应对期间，及时采取措施，会同业主委员会积极组织开展自救和互助，维护生产生活秩序。

[第 63 条 · 公共突发事件应对期间的物业组织职责 · 查看 Lean 形式化](郑州市物业管理条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共突发事件应对期间的物业组织职责。物业服务人及时采取措施，会同业主委员会组织自救互助并维护生产生活秩序。 -/
def propertyEmergencyOrganizationComplies
    (responseUnderway timelyAction jointAction organizedSelfHelp organizedMutualAid
      maintainedOrder : Bool) : Bool :=
  !responseUnderway ||
    (timelyAction && jointAction && organizedSelfHelp && organizedMutualAid && maintainedOrder)

theorem responseRequiresOwnersCommitteeCooperation
    (timelyAction organizedSelfHelp organizedMutualAid maintainedOrder : Bool) :
    propertyEmergencyOrganizationComplies true timelyAction false organizedSelfHelp
      organizedMutualAid maintainedOrder = false := by
  simp [propertyEmergencyOrganizationComplies]

example : propertyEmergencyOrganizationComplies true true true true true true = true := by decide
example : propertyEmergencyOrganizationComplies true false true true true true = false := by decide
```

</details>

### [郑州市生态林管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第二十条　生态林林木的所有权和林地使用权可以依法转让、出租、抵押、作价入股或者作为合资、合作经营林木的出资、合作条件；但不得将林地改变为非林地。

[第 20 条 · 生态林权利交易及用途限制 · 查看 Lean 形式化](郑州市生态林管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态林权利交易及用途限制。可依法转让出租抵押入股合作，不得变林地为非林地 -/
def ecologicalForestRightsTransactions (treeOwnership forestLandUseRight lawfulTransaction convertsToNonForestLand : Bool) : Bool :=
  (treeOwnership || forestLandUseRight) && lawfulTransaction && !convertsToNonForestLand

theorem ecologicalForestRightsTransactionsBoundary :
    ecologicalForestRightsTransactions true true true false = true ∧ ecologicalForestRightsTransactions true true true true = false := by decide

example : ecologicalForestRightsTransactions true true true false = true := by decide
example : ecologicalForestRightsTransactions true true true true = false := by decide
```

</details>

### [郑州市矿产资源管理条例](https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9)

索引公布日 2020-08-05，施行日 2020-08-05。

> 第三十七条　原料主要靠收购的矿产品加工企业，对符合入选品位和生产工艺要求的矿石，均应收购，避免浪费矿产资源。

[第 37 条 · 矿产品加工企业符合条件矿石的收购义务 · 查看 Lean 形式化](郑州市矿产资源管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 矿产品加工企业符合条件矿石的收购义务。主要靠收购原料的企业，对符合入选品位及生产工艺要求矿石均应收购 -/
def orePurchaseResourceDuty (mineralProcessor mainlyPurchasesRawMaterial meetsOreGrade meetsProductionRequirements : Bool) : Bool :=
  mineralProcessor && mainlyPurchasesRawMaterial && meetsOreGrade && meetsProductionRequirements

theorem orePurchaseResourceDutyBoundary :
    orePurchaseResourceDuty true true true true = true ∧ orePurchaseResourceDuty true true true false = false := by decide

example : orePurchaseResourceDuty true true true true = true := by decide
example : orePurchaseResourceDuty true true true false = false := by decide
```

</details>

### [郑州市确定土地权属条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791)

国家库快照版本 4028abcc612777930161284884950791。

> 第七条　城市市区的土地属国有土地，但经县级以上人民政府依照法律、法规及国家有关规定划定或确认为农民集体所有的土地除外。

[第 7 条 · 市区土地所有权 · 查看 Lean 形式化](郑州市确定土地权属条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市区土地所有权。市区土地原则上属国有，依法划定或确认为集体所有者除外。 -/
def urbanCollectiveExceptionApplies (urban recognizedCollective : Bool) : Bool :=
  urban && !recognizedCollective

theorem urbanCollectiveException  : urbanCollectiveExceptionApplies true true = false := by
  simp [urbanCollectiveExceptionApplies]

example : urbanCollectiveExceptionApplies true false = true := by decide
example : urbanCollectiveExceptionApplies true true = false := by decide
```

</details>

> 第八条　土地改革时未分配给农民、没有发给农民所有权证的土地，包括耕地、林地、荒山、沙地、水面、滩涂等属国有土地。

[第 8 条 · 土地改革时未分配土地的所有权 · 查看 Lean 形式化](郑州市确定土地权属条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 土地改革时未分配土地的所有权。未分配且未发给农民所有权证的土地属国有。 -/
def unallocatedReformLandApplies (distributed issuedCertificate : Bool) : Bool :=
  !distributed && !issuedCertificate

theorem unallocatedReformLand  : unallocatedReformLandApplies true false = false := by
  simp [unallocatedReformLandApplies]

example : unallocatedReformLandApplies false false = true := by decide
example : unallocatedReformLandApplies true false = false := by decide
```

</details>

> 第九条　农村和城市郊区中国家依法接收、没收、代管、征收、征购、收归国家所有的土地及房产占地属国有土地。

[第 9 条 · 农村或市郊土地及房产占地的所有权 · 查看 Lean 形式化](郑州市确定土地权属条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村或市郊土地及房产占地的所有权。农村、市郊土地或房产占地经条列方式依法归国家时，属国有。 -/
def ruralStateLandApplies (ruralOrSuburban acquiredByListedLegalMeans : Bool) : Bool :=
  ruralOrSuburban && acquiredByListedLegalMeans

theorem ruralStateLand  : ruralStateLandApplies false true = false := by
  simp [ruralStateLandApplies]

example : ruralStateLandApplies true true = true := by decide
example : ruralStateLandApplies false true = false := by decide
```

</details>

> 第十条　经县级以上人民政府批准已征收的农民集体所有的土地属国有土地。

[第 10 条 · 已经征收的原集体所有土地 · 查看 Lean 形式化](郑州市确定土地权属条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已经征收的原集体所有土地。县级以上政府批准且已完成征收的原集体土地属国有。 -/
def completedCollectiveExpropriationApplies (collective approved completed : Bool) : Bool :=
  collective && approved && completed

theorem completedCollectiveExpropriation (collective approved : Bool) : completedCollectiveExpropriationApplies collective approved false = false := by
  simp [completedCollectiveExpropriationApplies]

example : completedCollectiveExpropriationApplies true true true = true := by decide
example : completedCollectiveExpropriationApplies true true false = false := by decide
```

</details>

> 第十一条　农民集体整建制被撤销，其人口全部转为非农业户口的，该农民集体所有的土地属国有土地。
> 城市非农业户口居民的私房占用城市市区的土地属国有土地。

[第 11 条 · 集体建制撤销和市区私房占地 · 查看 Lean 形式化](郑州市确定土地权属条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集体建制撤销和市区私房占地。集体建制撤销且人口全部转为非农业户口时，原集体土地属国有；城市非农业户口居民的市区私房占地属国有。 -/
def urbanPrivateHouseLandApplies (collectiveLand collectiveDissolved allConverted urbanPrivateHouse urbanNonAgriculturalResident : Bool) : Bool :=
  (collectiveLand && collectiveDissolved && allConverted) || (urbanPrivateHouse && urbanNonAgriculturalResident)

theorem urbanPrivateHouseLand (collectiveLand collectiveDissolved allConverted : Bool) : urbanPrivateHouseLandApplies collectiveLand collectiveDissolved allConverted true true = true := by
  simp [urbanPrivateHouseLandApplies]

example : urbanPrivateHouseLandApplies true true true false false = true := by decide
example : urbanPrivateHouseLandApplies true true false false false = false := by decide
```

</details>

> 第十二条　全民所有制单位、城镇集体所有制单位同农民集体经济组织兴办联营企业，经县级以上人民政府批准使用集体所有的土地，按国家建设征收土地的规定实行征收的，确认为国有土地。

[第 12 条 · 特定联营企业占用集体土地 · 查看 Lean 形式化](郑州市确定土地权属条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特定联营企业占用集体土地。符合单位组合、经县级以上政府批准用地并按国家建设规定征收的，确认为国有。 -/
def jointEnterpriseStateLandApplies (qualifyingJointEnterprise approvedCollectiveUse acquiredUnderStateConstructionRules : Bool) : Bool :=
  qualifyingJointEnterprise && approvedCollectiveUse && acquiredUnderStateConstructionRules

theorem jointEnterpriseStateLand (enterprise approval : Bool) : jointEnterpriseStateLandApplies enterprise approval false = false := by
  simp [jointEnterpriseStateLandApplies]

example : jointEnterpriseStateLandApplies true true true = true := by decide
example : jointEnterpriseStateLandApplies true true false = false := by decide
```

</details>

> 第十八条　县级以上人民政府主管部门直接管理的公路用地和水利设施用地，属国有土地。
> 铁路用地及其留用地，属国有土地。
> 国有电力、通讯设施用地属国家所有。但国有电力、通讯杆塔占用农民集体所有的土地，未办理征收手续的，土地仍属农民集体所有。

[第 18 条 · 公路、水利、铁路、电力和通讯用地所有权 · 查看 Lean 形式化](郑州市确定土地权属条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公路、水利、铁路、电力和通讯用地所有权。主管部门直接管理的公路水利用地及铁路用地和留用地属国有。国有电力通讯设施用地亦属国有，未经征收的集体土地杆塔占地除外。 -/
def publicInfrastructureStateLandApplies (directRoadOrWater railwayOrReserve statePowerOrTelecom towerOnCollective completedAcquisition : Bool) : Bool :=
  directRoadOrWater || railwayOrReserve || (statePowerOrTelecom && (!towerOnCollective || completedAcquisition))

theorem publicInfrastructureStateLand  : publicInfrastructureStateLandApplies false false true true false = false := by
  simp [publicInfrastructureStateLandApplies]

example : publicInfrastructureStateLandApplies false true false false false = true := by decide
example : publicInfrastructureStateLandApplies false false true true false = false := by decide
```

</details>

> 第十九条　军队使用的土地，除借用农民集体所有的土地外，属国有土地。

[第 19 条 · 借用农民集体土地的所有权例外 · 查看 Lean 形式化](郑州市确定土地权属条例.lean#L112)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 借用农民集体土地的所有权例外。属于农民集体且以借用方式使用的土地，适用本条的例外。 -/
def article19StateOwnershipApplies (coveredUse borrowedFromFarmerCollective : Bool) : Bool :=
  coveredUse && !borrowedFromFarmerCollective

theorem borrowedCollectiveLandExcludedFromStateClassification (coveredUse : Bool) :
    article19StateOwnershipApplies coveredUse true = false := by
  simp [article19StateOwnershipApplies]

example : article19StateOwnershipApplies true false = true := by decide
example : article19StateOwnershipApplies true true = false := by decide
```

</details>

> 第二十条　全民所有制单位经营管理的农牧场、林场（含园林场和园艺场）、渔场、劳改场、劳教场使用的土地，属国有土地。

[第 20 条 · 列举场所用地的所有权 · 查看 Lean 形式化](郑州市确定土地权属条例.lean#L127)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举场所用地的所有权。全民所有制单位经营管理条列场所的用地属国有。 -/
def stateManagedSiteLandApplies (listedSite stateUnitManages : Bool) : Bool :=
  listedSite && stateUnitManages

theorem stateManagedSiteLand (site : Bool) : stateManagedSiteLandApplies site false = false := by
  simp [stateManagedSiteLandApplies]

example : stateManagedSiteLandApplies true true = true := by decide
example : stateManagedSiteLandApplies true false = false := by decide
```

</details>

> 第二十四条　土地使用权确认给直接合法使用土地的单位或个人。直接使用土地的单位不具备法人资格的，土地使用权确认给具备法人资格的上级单位。

[第 24 条 · 确认土地使用权给直接使用者 · 查看 Lean 形式化](郑州市确定土地权属条例.lean#L141)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 确认土地使用权给直接使用者。直接合法使用者原则上取得确认，无法人资格的直接使用单位转由具备法人资格的上级单位取得。 -/
def lawfulDirectLandUserApplies (lawfulDirectUse individual userIsLegalPerson superiorIsLegalPerson : Bool) : Bool :=
  lawfulDirectUse && (individual || userIsLegalPerson || superiorIsLegalPerson)

theorem lawfulDirectLandUser (lawful : Bool) : lawfulDirectLandUserApplies lawful false false false = false := by
  simp [lawfulDirectLandUserApplies]

example : lawfulDirectLandUserApplies true false false true = true := by decide
example : lawfulDirectLandUserApplies true false false false = false := by decide

def landUseConfirmsToSuperior (lawful directUserIsUnit directUnitIsLegalPerson superiorIsLegalPerson : Bool) : Bool :=
  lawful && directUserIsUnit && !directUnitIsLegalPerson && superiorIsLegalPerson

def landUseConfirmsToDirectUser (lawful individual legalEntity : Bool) : Bool :=
  lawful && (individual || legalEntity)
```

</details>

> 第二十五条　由产权所有者合法使用和管理地上建筑物、构筑物所占用土地及其附属用地，其土地使用权确认给产权所有者。
> 房产管理部门的直管公房占地及其附属用地，土地使用权确认给市或县（市）房产管理部门，但座落在机关、企事业单位院内并被该单位合法使用的直管公房占地，不属房产管理部门征用的，土地使用权确认给现使用单位。

[第 25 条 · 建筑物及直管公房土地使用权 · 查看 Lean 形式化](郑州市确定土地权属条例.lean#L161)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑物及直管公房土地使用权。正当使用管理的产权人取得建筑物占地及附属用地使用权；直管公房通常确认给房管部门，院内由所属单位合法使用且未被房管部门征用的公房占地确认给该单位。 -/
def publicHousingOccupierApplies (directlyManaged insideInstitution lawfulUse acquiredByHousingAuthority : Bool) : Bool :=
  directlyManaged && insideInstitution && lawfulUse && !acquiredByHousingAuthority

theorem publicHousingOccupier (managed inside lawful : Bool) : publicHousingOccupierApplies managed inside lawful true = false := by
  simp [publicHousingOccupierApplies]

example : publicHousingOccupierApplies true true true false = true := by decide
example : publicHousingOccupierApplies true true true true = false := by decide

def housingAuthorityLandUse (managed inside lawful acquired : Bool) : Bool :=
  managed && !publicHousingOccupierApplies managed inside lawful acquired

def buildingOwnerLandUse (owns lawfullyUsesAndManages : Bool) : Bool :=
  owns && lawfullyUsesAndManages
```

</details>

> 第二十六条　在机关、企事业单位所使用的土地范围内设置的其他行政管理单位和服务性单位其使用的土地符合批准用途，并对地上建筑物拥有产权的，土地使用权确认给现使用单位。
> 经批准建造的公用设施占用其他单位的土地，其土地使用权确认给该设施管理部门。

[第 26 条 · 其他行政与服务单位及公共设施用地 · 查看 Lean 形式化](郑州市确定土地权属条例.lean#L182)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他行政与服务单位及公共设施用地。院内设置的行政或服务单位符合批准用途并拥有建筑物产权时确认给现用单位；经批准建造并占用其他单位土地的公用设施确认给管理部门。 -/
def approvedPublicFacilityManagerApplies (approvedFacility otherUnitLand : Bool) : Bool :=
  approvedFacility && otherUnitLand

theorem approvedPublicFacilityManager  : approvedPublicFacilityManagerApplies true true = true := by
  simp [approvedPublicFacilityManagerApplies]

example : approvedPublicFacilityManagerApplies true true = true := by decide
example : approvedPublicFacilityManagerApplies false true = false := by decide

def embeddedUnitLandUse (listedUnit withinHostLand approvedUse ownsBuilding : Bool) : Bool :=
  listedUnit && withinHostLand && approvedUse && ownsBuilding
```

</details>

> 第二十八条　两个以上单位或者个人共有一幢建筑物的，同一建筑群体内的建筑物产权分属两个以上单位或个人所有的，凡能够划清各自使用的土地范围的，分别确认土地使用权；无法划分使用范围的土地和公共用地，可确认土地共有使用权。

[第 28 条 · 多主体产权的建筑物用地 · 查看 Lean 形式化](郑州市确定土地权属条例.lean#L200)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 多主体产权的建筑物用地。可分清范围的土地分别确认使用权，范围不可划分或属于公共用地的可确认共有使用权。 -/
def sharedBuildingLandUseApplies (multiOwner divisible commonLand : Bool) : Bool :=
  multiOwner && (!divisible || commonLand)

theorem sharedBuildingLandUse  : sharedBuildingLandUseApplies true true true = true := by
  simp [sharedBuildingLandUseApplies]

example : sharedBuildingLandUseApplies true false false = true := by decide
example : sharedBuildingLandUseApplies true true false = false := by decide

def separateBuildingLandUse (multiOwner divisible commonLand : Bool) : Bool :=
  multiOwner && divisible && !commonLand
```

</details>

> 第二十九条　国家接收、划拨、征用的水利工程、电力工程和公用设施用地，其土地使用权确认给管理单位。

[第 29 条 · 水利、电力工程和公用设施用地 · 查看 Lean 形式化](郑州市确定土地权属条例.lean#L217)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水利、电力工程和公用设施用地。国家依列举方式取得的三类项目用地确认给管理单位。 -/
def publicWorksLandManagerApplies (listedProject stateReceivedAllocatedOrRequisitioned : Bool) : Bool :=
  listedProject && stateReceivedAllocatedOrRequisitioned

theorem publicWorksLandManager (taken : Bool) : publicWorksLandManagerApplies false taken = false := by
  simp [publicWorksLandManagerApplies]

example : publicWorksLandManagerApplies true true = true := by decide
example : publicWorksLandManagerApplies false true = false := by decide
```

</details>

> 第三十条　依法接收、征用、划拨的铁路、公路、机场及其设施用地，土地使用权确认给管理单位。

[第 30 条 · 交通用地及设施土地使用权 · 查看 Lean 形式化](郑州市确定土地权属条例.lean#L231)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交通用地及设施土地使用权。依法接收、征用或划拨的铁路、公路、机场及设施用地的使用权确认给管理单位。 -/
def transportLandManagerApplies (listedTransportLand legalListedAcquisition : Bool) : Bool :=
  listedTransportLand && legalListedAcquisition

theorem transportLandManager (listed : Bool) : transportLandManagerApplies listed false = false := by
  simp [transportLandManagerApplies]

example : transportLandManagerApplies true true = true := by decide
example : transportLandManagerApplies true false = false := by decide
```

</details>

> 第三十一条　军事设施用地，依照接收、征用或划拨手续确认土地使用权，其土地使用权变更的，经上级批准，并报市、县（市）人民政府土地管理部门变更登记，土地使用权确认给现用地者。

[第 31 条 · 土地使用权变更的批准与登记条件 · 查看 Lean 形式化](郑州市确定土地权属条例.lean#L245)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 土地使用权变更的批准与登记条件。本条适用范围内的用地发生使用权变更时，经上级批准并报市、县（市）政府土地管理部门办理变更登记，确认给现用地者。 -/
def article31ChangeConfirmationApplies
    (coveredLand useRightChanged superiorApproval changeRegistration : Bool) : Bool :=
  coveredLand && useRightChanged && superiorApproval && changeRegistration

theorem landUseChangeRequiresSuperiorApproval (coveredLand useRightChanged changeRegistration : Bool) :
    article31ChangeConfirmationApplies coveredLand useRightChanged false changeRegistration = false := by
  simp [article31ChangeConfirmationApplies]

example : article31ChangeConfirmationApplies true true true true = true := by decide
example : article31ChangeConfirmationApplies true true true false = false := by decide
```

</details>

> 第三十二条　国有农牧场、林场（含园林场和园艺场）、渔场和劳改场、劳教场使用管理的国有土地，土地使用权确认给管理单位。

[第 32 条 · 国有场所的用地确认 · 查看 Lean 形式化](郑州市确定土地权属条例.lean#L261)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国有场所的用地确认。列举国有场所使用管理的国有土地确认给管理单位。 -/
def stateSiteLandManagerApplies (listedStateSite usesAndManages stateLand : Bool) : Bool :=
  listedStateSite && usesAndManages && stateLand

theorem stateSiteLandManager (site manages : Bool) : stateSiteLandManagerApplies site manages false = false := by
  simp [stateSiteLandManagerApplies]

example : stateSiteLandManagerApplies true true true = true := by decide
example : stateSiteLandManagerApplies true true false = false := by decide
```

</details>

> 第三十四条　华侨在城市的房屋，华侨自用或由其亲属、委托代理人使用的房屋，其土地使用权确认给房屋产权人。

[第 34 条 · 华侨城市房屋土地使用权 · 查看 Lean 形式化](郑州市确定土地权属条例.lean#L275)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 华侨城市房屋土地使用权。华侨城市房屋由本人、亲属或委托代理人使用的，使用权确认给产权人。 -/
def overseasHouseOwnerApplies (overseasOwnedUrbanHouse ownUse relativeUse authorizedAgentUse : Bool) : Bool :=
  overseasOwnedUrbanHouse && (ownUse || relativeUse || authorizedAgentUse)

theorem overseasHouseOwner  : overseasHouseOwnerApplies true false true false = true := by
  simp [overseasHouseOwnerApplies]

example : overseasHouseOwnerApplies true false false true = true := by decide
example : overseasHouseOwnerApplies true false false false = false := by decide
```

</details>

> 第三十五条　由房产管理部门代管的房屋，其土地使用权确认给房产管理部门。代管关系结束后，其使用权相应转移。

[第 35 条 · 房产管理部门代管房屋 · 查看 Lean 形式化](郑州市确定土地权属条例.lean#L289)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房产管理部门代管房屋。代管关系存续时确认给房产管理部门，结束后使用权相应转移。 -/
def managedHousingTransferApplies (wasManaged managementEnded : Bool) : Bool :=
  wasManaged && managementEnded

theorem managedHousingTransfer (managed : Bool) : managedHousingTransferApplies managed false = false := by
  simp [managedHousingTransferApplies]

example : managedHousingTransferApplies true true = true := by decide
example : managedHousingTransferApplies true false = false := by decide

def housingDepartmentLandUse (wasManaged managementEnded : Bool) : Bool :=
  wasManaged && !managementEnded
```

</details>

> 第四十三条　乡（镇）、村在集体所有的土地上修建并管理的道路、水利、电力、通讯等设施用地，分别属于乡（镇）、村农民集体所有。

[第 43 条 · 乡镇村修建并管理的集体设施 · 查看 Lean 形式化](郑州市确定土地权属条例.lean#L306)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡镇村修建并管理的集体设施。在集体土地上修建且管理列举设施的乡镇或村农民集体分别享有相应所有权。 -/
def collectiveFacilityLandApplies (collectiveLand listedFacility builtByTownOrVillage managedByBuilder : Bool) : Bool :=
  collectiveLand && listedFacility && builtByTownOrVillage && managedByBuilder

theorem collectiveFacilityLand (land facility built : Bool) : collectiveFacilityLandApplies land facility built false = false := by
  simp [collectiveFacilityLandApplies]

example : collectiveFacilityLandApplies true true true true = true := by decide
example : collectiveFacilityLandApplies true true true false = false := by decide
```

</details>

> 第四十六条　全民所有制单位或城市集体所有制单位与农民集体经济组织、农民集体经济组织与农民集体经济组织联办的企事业单位使用的农民集体土地，按照乡（镇）、村建设用地的规定办理的，其集体土地使用权确认给联办企事业单位。

[第 46 条 · 联办企事业单位使用集体土地 · 查看 Lean 形式化](郑州市确定土地权属条例.lean#L320)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联办企事业单位使用集体土地。条列单位组合联办的单位使用农民集体土地并按乡镇村建设用地规定办理的，确认给联办单位。 -/
def jointOrganizationCollectiveLandApplies (listedJointOrganization usesCollectiveLand followedRuralConstructionRules : Bool) : Bool :=
  listedJointOrganization && usesCollectiveLand && followedRuralConstructionRules

theorem jointOrganizationCollectiveLand (joint usesLand : Bool) : jointOrganizationCollectiveLandApplies joint usesLand false = false := by
  simp [jointOrganizationCollectiveLandApplies]

example : jointOrganizationCollectiveLandApplies true true true = true := by decide
example : jointOrganizationCollectiveLandApplies true true false = false := by decide
```

</details>

> 第五十一条　通过购买、继承、接受馈赠房屋取得宅基地的，使用者符合使用宅基地条件的，确认其集体土地使用权。

[第 51 条 · 因取得房屋而取得宅基地 · 查看 Lean 形式化](郑州市确定土地权属条例.lean#L334)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 因取得房屋而取得宅基地。购买、继承或受赠房屋取得宅基地且符合宅基地使用条件的，确认集体土地使用权。 -/
def housingAcquisitionHomesteadApplies (obtainedThroughListedHouseTransfer meetsHomesteadConditions : Bool) : Bool :=
  obtainedThroughListedHouseTransfer && meetsHomesteadConditions

theorem housingAcquisitionHomestead (acquired : Bool) : housingAcquisitionHomesteadApplies acquired false = false := by
  simp [housingAcquisitionHomesteadApplies]

example : housingAcquisitionHomesteadApplies true true = true := by decide
example : housingAcquisitionHomesteadApplies true false = false := by decide
```

</details>

### [郑州市社会急救医疗条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5)

索引公布日 2019-01-22，施行日 2019-01-22。

> 第四条　社会急救医疗遵循统一指挥调度，就近、就急、合理施救的原则。

[第 4 条 · 社会急救工作的组织原则 · 查看 Lean 形式化](郑州市社会急救医疗条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会急救工作的组织原则。统一指挥调度并遵循就近就急合理施救 -/
def emergencyMedicalDispatchPrinciples (unifiedCommandDispatch proximityConsidered urgencyConsidered reasonableAid : Bool) : Bool :=
  unifiedCommandDispatch && proximityConsidered && urgencyConsidered && reasonableAid

theorem emergencyMedicalDispatchPrinciplesBoundary :
    emergencyMedicalDispatchPrinciples true true true true = true ∧ emergencyMedicalDispatchPrinciples true true true false = false := by decide

example : emergencyMedicalDispatchPrinciples true true true true = true := by decide
example : emergencyMedicalDispatchPrinciples true true true false = false := by decide
```

</details>

> 第十七条　紧急医疗救援机构应当设置相应数量的"120"呼救线路，配备指挥调度人员，满足公众的急救需求。
> 凡发现急、危、重伤病员的，均可以及时拨打"120"呼救。

[第 17 条 · 公众急救求助渠道 · 查看 Lean 形式化](郑州市社会急救医疗条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公众急救求助渠道。救援机构保障120线路与调度，发现急危重病人可拨打120 -/
def publicEmergencyCallAccess (discoveredUrgent discoveredCritical discoveredSevere emergencyCall120 : Bool) : Bool :=
  (discoveredUrgent || discoveredCritical || discoveredSevere) && emergencyCall120

theorem publicEmergencyCallAccessBoundary :
    publicEmergencyCallAccess true true true true = true ∧ publicEmergencyCallAccess true true true false = false := by decide

example : publicEmergencyCallAccess true true true true = true := by decide
example : publicEmergencyCallAccess true true true false = false := by decide
```

</details>

> 第三十一条　急救人员在执行急救医疗任务时，如遇到障碍，为挽救生命，可依法采取应急措施。

[第 31 条 · 急救医疗遇到障碍时权限 · 查看 Lean 形式化](郑州市社会急救医疗条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 急救医疗遇到障碍时权限。急救人员执行任务遇障碍，为挽救生命可依法采取应急措施 -/
def emergencyPersonnelLawfulResponse (emergencyMedicalPersonnel onEmergencyAssignment encounteredObstacle lifeSavingPurpose lawfulResponse : Bool) : Bool :=
  emergencyMedicalPersonnel && onEmergencyAssignment && encounteredObstacle && lifeSavingPurpose && lawfulResponse

theorem emergencyPersonnelLawfulResponseBoundary :
    emergencyPersonnelLawfulResponse true true true true true = true ∧ emergencyPersonnelLawfulResponse true true true true false = false := by decide

example : emergencyPersonnelLawfulResponse true true true true true = true := by decide
example : emergencyPersonnelLawfulResponse true true true true false = false := by decide
```

</details>

> 第三十二条　紧急医疗救援机构可依法设立公益性岗位，优先聘用有社会急救医疗工作经历的人员。
> 急救人员享有国家规定的补助、津贴和福利待遇，在晋升职称、评优评先时，享受国家和本市规定的优惠政策。

[第 32 条 · 公益性岗位聘用及急救人员待遇 · 查看 Lean 形式化](郑州市社会急救医疗条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公益性岗位聘用及急救人员待遇。依法设立公益性岗位时优先聘用具有社会急救医疗工作经历者；分别落实规定的津贴福利和职称、评优优惠。 -/
def rescueEmploymentComplies
    (publicBenefitPostsEstablished preferenceGiven subsidies allowances benefits
      promotionPreference recognitionPreference : Bool) : Bool :=
  (!publicBenefitPostsEstablished || preferenceGiven) &&
    subsidies && allowances && benefits && promotionPreference && recognitionPreference

theorem publicBenefitHiringRequiresExperiencePreference
    (subsidies allowances benefits promotionPreference recognitionPreference : Bool) :
    rescueEmploymentComplies true false subsidies allowances benefits promotionPreference
      recognitionPreference = false := by
  simp [rescueEmploymentComplies]

example : rescueEmploymentComplies false false true true true true true = true := by decide
example : rescueEmploymentComplies true true true true true false true = false := by decide
```

</details>

### [郑州市科学技术投入条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf)

索引公布日 1997-10-30。

> 第十一条　市、县（市）、区人民政府应稳定增加农业科学技术投入并逐年提高，农业发展基金每年应安排百分之三十用于农业科技成果的转化、推广。

[第 11 条 · 农业发展基金科技成果专项比例 · 查看 Lean 形式化](郑州市科学技术投入条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业发展基金科技成果专项比例。农业发展基金每年安排百分之三十用于农业科技成果转化推广 -/
def agriculturalScienceAllocationMatches (annualFundBudget plannedExpense : Nat) : Bool :=
  decide (0 < annualFundBudget ∧ 10 * plannedExpense = 3 * annualFundBudget)

theorem agricultureScienceFundAllocation :
    agriculturalScienceAllocationMatches 100 30 = true ∧
    agriculturalScienceAllocationMatches 100 29 = false := by decide

example : agriculturalScienceAllocationMatches 200 60 = true := by decide
example : agriculturalScienceAllocationMatches 200 59 = false := by decide
```

</details>

> 第十三条　对国家和省属驻郑的科研机构、高等院校、企业事业组织，向本市转化科技成果，可按规定给予贷款贴息。

[第 13 条 · 驻郑机构向本市成果转化的贴息 · 查看 Lean 形式化](郑州市科学技术投入条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 驻郑机构向本市成果转化的贴息。国家或省属驻郑且属所列类型机构向郑州转化成果，可按规定获得贷款贴息 -/
def scienceLoanSubsidyAllowed
    (nationalOrProvincial basedInZhengzhou coveredOrganization localTransfer statutoryConditions : Bool) : Bool :=
  nationalOrProvincial && basedInZhengzhou && coveredOrganization && localTransfer && statutoryConditions

theorem scienceLoanInterestSubsidyBoundary :
    scienceLoanSubsidyAllowed true true true false true = false := by decide

example : scienceLoanSubsidyAllowed true true true true true = true := by decide
example : scienceLoanSubsidyAllowed false true true true true = false := by decide
```

</details>

> 第十七条　企业应逐步增加科学技术研究开发和技术创新的投入，使科学技术研究开发投入与企业经济发展相适应。企业研究与开发费用，高新技术企业应占年产品销售收入的百分之五以上。科技企业应占年产品销售收入的百分之三以上。其他企业应占年产品销售收入的百分之一以上。企业的技术开发费用按实际发生额计入成本。
> 科研机构应从年纯收入中提取一定比例的资金，作为科技发展基金，用于研究开发的再投入。

[第 17 条 · 企业年产品销售收入与研究开发费用的最低比例 · 查看 Lean 形式化](郑州市科学技术投入条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业年产品销售收入与研究开发费用的最低比例。高新技术企业、科技企业及其他企业的最低比例分别为百分之五、百分之三和百分之一。分类由调用方提供，金额采用同一单位。 -/
inductive EnterpriseKind where
  | highTech | scienceTech | other

def rdMinimumPercent : EnterpriseKind → Nat
  | .highTech => 5
  | .scienceTech => 3
  | .other => 1

def meetsRdMinimum (kind : EnterpriseKind) (annualProductSales rdExpenses : Nat) : Prop :=
  rdMinimumPercent kind * annualProductSales ≤ 100 * rdExpenses

theorem rdMinimumIncludesEquality (kind : EnterpriseKind) (sales expenses : Nat)
    (h : rdMinimumPercent kind * sales = 100 * expenses) :
    meetsRdMinimum kind sales expenses := by
  unfold meetsRdMinimum
  exact h ▸ Nat.le_refl _

example : meetsRdMinimum .highTech 1000 50 := by
  unfold meetsRdMinimum rdMinimumPercent
  decide
example : ¬ meetsRdMinimum .highTech 1000 49 := by
  unfold meetsRdMinimum rdMinimumPercent
  decide
example : meetsRdMinimum .scienceTech 1000 30 := by
  unfold meetsRdMinimum rdMinimumPercent
  decide
example : meetsRdMinimum .other 1000 10 := by
  unfold meetsRdMinimum rdMinimumPercent
  decide
```

</details>

> 第十九条　企业科研技术开发机构凡当年上缴地方所得税超过二十万元的，由同级财政按其上缴地方所得税总额的一定比例返还企业，用于该企业技术开发机构的自身发展，具体比例由同级财政部门规定。

[第 19 条 · 企业科研技术开发机构返还所涉地方所得税门槛 · 查看 Lean 形式化](郑州市科学技术投入条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业科研技术开发机构返还所涉地方所得税门槛。实行返还的税额门槛为当年上缴地方所得税严格超过二十万元。金额以元计，机构身份作为独立输入。 -/
def qualifiesForTaxRefund (enterpriseRdInstitution : Bool) (localIncomeTaxYuan : Nat) : Prop :=
  enterpriseRdInstitution = true ∧ 200000 < localIncomeTaxYuan

theorem taxRefundExcludesThreshold (enterpriseRdInstitution : Bool) :
    ¬ qualifiesForTaxRefund enterpriseRdInstitution 200000 := by
  intro h
  exact (Nat.lt_irrefl 200000) h.2

example : qualifiesForTaxRefund true 200001 := by
  unfold qualifiesForTaxRefund
  decide
example : ¬ qualifiesForTaxRefund false 200001 := by
  unfold qualifiesForTaxRefund
  decide
example : ¬ qualifiesForTaxRefund true 199999 := by
  unfold qualifiesForTaxRefund
  decide
```

</details>

### [郑州市科学技术普及条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165)

索引公布日 2010-12-20。

> 第八条　科普工作的对象是全体公民，重点是青少年、农民、工人、国家机关工作人员以及企事业单位管理人员。

[第 8 条 · 科普工作的重点对象 · 查看 Lean 形式化](郑州市科学技术普及条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科普工作的重点对象。全体公民是科普对象，青少年、农民、工人、国家机关工作人员和企事业单位管理人员是重点。 -/
def scienceOutreachPriorityApplies (youth farmer worker governmentStaff organizationManager : Bool) : Bool :=
  youth || farmer || worker || governmentStaff || organizationManager

theorem scienceOutreachPriority (youth farmer worker staff : Bool) : scienceOutreachPriorityApplies youth farmer worker staff true = true := by
  simp [scienceOutreachPriorityApplies]

example : scienceOutreachPriorityApplies false true false false false = true := by decide
example : scienceOutreachPriorityApplies false false false false false = false := by decide
```

</details>

> 第十五条　大专院校、科研单位应当结合自身特点，组织开展科普活动，有条件的教育科研设施、科研基地、实验室应当有组织地向社会开放。

[第 15 条 · 高校科研单位的科普和开放义务 · 查看 Lean 形式化](郑州市科学技术普及条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高校科研单位的科普和开放义务。高校和科研单位应结合自身特点组织科普，有条件的教育科研设施、基地及实验室应有组织向社会开放。 -/
def organizedResearchOpeningApplies (listedFacility suitableForOpening : Bool) : Bool :=
  listedFacility && suitableForOpening

theorem organizedResearchOpening (facility : Bool) : organizedResearchOpeningApplies facility false = false := by
  simp [organizedResearchOpeningApplies]

example : organizedResearchOpeningApplies true true = true := by decide
example : organizedResearchOpeningApplies true false = false := by decide
```

</details>

> 第二十二条　每年11月11日所属的一周为本市"科普活动周"。社会各界应根据"科普活动周"确定的主题开展科普活动。

[第 22 条 · 科普活动周主题义务 · 查看 Lean 形式化](郑州市科学技术普及条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科普活动周主题义务。十一月十一日所在周是科普活动周，社会各界应按该周确定的主题开展科普活动。 -/
-- 日期归属采用当年的周历。核对活动主题时不另加举办日期条件。
def scienceWeek (calendarWeek : Nat → Nat → Nat) (week : Nat) : Bool :=
  decide (week = calendarWeek 11 11)

def scienceOutreachWeekThemeApplies (heldActivity followsSelectedTheme : Bool) : Bool :=
  heldActivity && followsSelectedTheme

theorem scienceOutreachWeekTheme (held follows : Bool) :
    scienceOutreachWeekThemeApplies held follows = true ↔ held = true ∧ follows = true := by
  simp [scienceOutreachWeekThemeApplies]

example : scienceWeek (fun m d => if m = 11 ∧ d = 11 then 46 else 45) 46 = true := by decide
example : scienceWeek (fun _ _ => 46) 45 = false := by decide
example : scienceOutreachWeekThemeApplies true true = true := by decide
example : scienceOutreachWeekThemeApplies true false = false := by decide
example : scienceOutreachWeekThemeApplies false true = false := by decide
```

</details>

> 第三十二条　科普工作者依法抵制反科学、伪科学，同封建迷信、愚昧落后现象作斗争的行为受法律保护。

[第 32 条 · 科普工作者行为保护 · 查看 Lean 形式化](郑州市科学技术普及条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科普工作者行为保护。科普工作者依法实施所列抵制行为时受到法律保护。 -/
def lawfulScienceOutreachProtectionApplies (scienceOutreachWorker listedConduct lawful : Bool) : Bool :=
  scienceOutreachWorker && listedConduct && lawful

theorem lawfulScienceOutreachProtection (worker conduct : Bool) : lawfulScienceOutreachProtectionApplies worker conduct false = false := by
  simp [lawfulScienceOutreachProtectionApplies]

example : lawfulScienceOutreachProtectionApplies true true true = true := by decide
example : lawfulScienceOutreachProtectionApplies true true false = false := by decide
```

</details>

### [郑州市轨道交通条例](https://www.zzrd.gov.cn/law/show.aspx?nid=101)

2026年6月30日市人大常委会通过修改决定，8月1日省人大常委会批准，8月13日公布第三次修正文本。

> 第三十五条　市交通运输行政主管部门和轨道交通经营单位应当建立投诉受理制度，公布投诉渠道，接受投诉，并应当自接受投诉之日起五个工作日内作出答复。
> 乘客对轨道交通经营单位答复有异议的，可以向市交通运输行政主管部门申诉，市交通运输行政主管部门应当自接受申诉之日起五个工作日内作出答复。

[第 35 条 · 第一、二款中的答复期限 · 查看 Lean 形式化](郑州市轨道交通条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 假定乘客已向经营单位投诉，对答复有异议，向主管部门申诉且已被接受。
first 和 second 分别从接受投诉、接受申诉之日起按工作日计数。没有把申诉前的等待计入，
合计十个工作日是本例的额外前提，不能当作统一办理期限。 -/
def bothTimely (first second : Nat) : Prop :=
  first ≤ 5 ∧ second ≤ 5

theorem tenDaysSplit (first second : Nat) (total : first + second = 10) :
    bothTimely first second ↔ first = 5 ∧ second = 5 := by
  unfold bothTimely
  omega

example : bothTimely 5 5 ∧ ¬ bothTimely 4 6 := by simp [bothTimely]
```

</details>

### [郑州市郑韩故城遗址保护条例](https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c4416dd603d4)

索引公布日 2020-08-05，施行日 2020-08-05。

> 第一条　为了加强对郑韩故城遗址的保护，继承和弘扬优秀历史文化，根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》等法律、法规，结合遗址现状，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](郑州市郑韩故城遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。列明加强遗址保护、继承优秀历史文化和弘扬优秀历史文化三项目的。 -/
def fulfillsPurposes (protectsSite preservesCulture promotesCulture : Bool) : Bool :=
  protectsSite && preservesCulture && promotesCulture

theorem culturalPromotionRequired :
    fulfillsPurposes true true false = false := rfl

example : fulfillsPurposes true true true = true := rfl
example : fulfillsPurposes false true true = false := rfl
```

</details>

### [郑州市集会游行示威规定](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d)

国家库快照版本 4028abcc6127779301612844c35b042d。

> 第六条　本市集会、游行、示威的主管机关，是集会、游行、示威举行地的区公安局、县（市）公安局；游行、示威路线经过本市两个以上区、县（市）的，主管机关为市公安局。

[第 6 条 · 集会、游行、示威主管机关 · 查看 Lean 形式化](郑州市集会游行示威规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集会、游行、示威主管机关。属地公安局一般主管，本市跨两个以上区、县（市）的游行或示威由市公安局主管。 -/
inductive EventKind where
  | assembly
  | march
  | demonstration

inductive CompetentAuthority where
  | localPolice
  | cityPolice
  deriving DecidableEq

def eventAuthority (kind : EventKind) (districtsOnRoute : Nat) : CompetentAuthority :=
  match kind with
  | .assembly => .localPolice
  | .march | .demonstration =>
    if 2 ≤ districtsOnRoute then .cityPolice else .localPolice

theorem singleDistrictMarchHasLocalJurisdiction (districts : Nat) (h : districts < 2) :
    eventAuthority .march districts = .localPolice := by
  simp [eventAuthority, Nat.not_le_of_gt h]

example : eventAuthority .demonstration 2 = .cityPolice := by decide
example : eventAuthority .march 1 = .localPolice := by decide
```

</details>

> 第二十七条　举行集会、游行、示威的时间限于六时至二十二时，经当地人民政府决定或者批准的除外。

[第 27 条 · 活动举行时段 · 查看 Lean 形式化](郑州市集会游行示威规定.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 活动举行时段。默认允许六时到二十二时，当地人民政府决定或批准可以例外。 -/
def eventTimeAllowed (minuteOfDay : Nat) (localDecision localApproval : Bool) : Bool :=
  (decide (360 ≤ minuteOfDay) && decide (minuteOfDay ≤ 1320)) ||
    localDecision || localApproval

theorem localApprovalPermitsTimeException (minuteOfDay : Nat) (localDecision : Bool) :
    eventTimeAllowed minuteOfDay localDecision true = true := by
  simp [eventTimeAllowed]

example : eventTimeAllowed 360 false false = true := by decide
example : eventTimeAllowed 1320 false false = true := by decide
example : eventTimeAllowed 1321 false false = false := by decide
```

</details>

### [郑州市预防职务犯罪条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9dabf2944)

索引公布日 2006-10-27。

> 第三条　预防职务犯罪应当贯彻标本兼治、综合治理、惩防并举、注重预防的方针，坚持教育、制度、监督并重的原则，实行内部预防、专门预防和社会预防等多种方法。

[第 3 条 · 预防职务犯罪的方针、原则和方法 · 查看 Lean 形式化](郑州市预防职务犯罪条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预防职务犯罪的方针、原则和方法。贯彻标本兼治、综合治理、惩防并举、注重预防的方针，兼重教育、制度、监督，并实施内部、专门、社会预防等多种方法。参数分别核对上述四项方针、三项原则和三类列举方法。 -/
def dutyCrimePreventionPolicy (causesAndSymptoms integrated punishmentAndPrevention preventionFocus education institutions oversight internal specialized social : Bool) : Bool :=
  causesAndSymptoms && integrated && punishmentAndPrevention && preventionFocus &&
    education && institutions && oversight && internal && specialized && social

theorem dutyCrimePreventionPolicy_rule : dutyCrimePreventionPolicy true true true true true true false true true true = false := by
  decide

example : dutyCrimePreventionPolicy true true true true true true true true true true = true := by decide
example : dutyCrimePreventionPolicy true true true false true true true true true true = false := by decide
```

</details>

### [郑州市高效能社会治理网格化服务管理条例](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737)

索引公布日 2026-04-10，施行日 2026-06-01。

> 第二十五条　本市在网格化服务管理工作中，聚焦公共安全、城市管理、应急响应、民生服务等领域，加强大数据、人工智能、区块链等关键数字技术在社会治理场景中的集成应用，推进行业、区域、社区等智能体建设，实现城市基础设施状态监测、重点人群关怀、风险隐患预警等智能化治理。

[第 25 条 · 网格化管理数字治理与民生服务 · 查看 Lean 形式化](郑州市高效能社会治理网格化服务管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网格化管理数字治理与民生服务。本市推进网格数字治理，覆盖公共安全、城管、应急响应和民生等 -/
def gridManagementDigitalServicePolicy (municipalGridManagement digitalServiceIntegration publicSafety cityManagement emergencyResponse residentServices : Bool) : Bool :=
  municipalGridManagement && digitalServiceIntegration && (publicSafety || cityManagement || emergencyResponse || residentServices)

theorem gridManagementDigitalServicePolicyBoundary :
    gridManagementDigitalServicePolicy true true true true true true = true ∧ gridManagementDigitalServicePolicy true false true true true true = false := by decide

example : gridManagementDigitalServicePolicy true true true true true true = true := by decide
example : gridManagementDigitalServicePolicy true false true true true true = false := by decide
```

</details>

### [郑州市极端天气应对条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88c70231e19)

索引公布日 2026-06-09。

> 第三十二条　本条例自2026年7月1日起施行。

[第 32 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260701 day

theorem boundary : ¬ started 20260630 ∧ started 20260701 := by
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
| [郑州市不动产登记服务条例](原文/郑州市不动产登记服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d8254f018210f19a222918) | 31 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [4](郑州市不动产登记服务条例.lean#L11) · [第 5 条 · 职责分工事项](条文补录801.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L157) · [第 7 条 · 条件义务](条文补录401.lean#L28) · [第 8 条 · 条件义务](条文补录401.lean#L41) · [第 9 条 · 任一情形](条文补录001.lean#L46) · [第 10 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 11 条 · 完整前件与应办分支](条文补录13201.lean#L11) · [第 12 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 13 条 · 列举情形之一](条文补录301.lean#L30) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 15 条 · 条件义务](条文补录401.lean#L54) · [第 16 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 17 条 · 条件许可行为](条文补录901.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L161) · [第 19 条 · 义务](行为规范001.lean#L165) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 21 条 · 并列行为核对](条文补录2301.lean#L26) · [第 22 条 · 义务](行为规范001.lean#L169) · [第 23 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 24 条 · 许可条件与方式](条文补录2101.lean#L25) · [第 25 条 · 主体许可行为](条文补录901.lean#L25) · [第 26 条 · 并列义务](条文补录401.lean#L67) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 29 条 · 法律法规转致](条文补录1001.lean#L65) · [第 30 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L11) · [第 31 条 · 何时开始施行](条文补录14201.lean#L14) |
| [郑州市中医药发展促进条例](原文/郑州市中医药发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cce03da359c) | 49 | [1](郑州市中医药发展促进条例.lean#L11) · [2](郑州市中医药发展促进条例.lean#L23) · [3](郑州市中医药发展促进条例.lean#L36) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 加强工作](条文补录1701.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L176) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L25) · [9](郑州市中医药发展促进条例.lean#L48) · [10](郑州市中医药发展促进条例.lean#L61) · [11](郑州市中医药发展促进条例.lean#L74) · [12](郑州市中医药发展促进条例.lean#L87) · [13](郑州市中医药发展促进条例.lean#L100) · [第 14 条 · 义务](行为规范001.lean#L180) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 16 条 · 义务](行为规范001.lean#L184) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 18 条 · 会同办理](条文补录1201.lean#L39) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 20 条 · 并列两项任务](条文补录1101.lean#L39) · [21](郑州市中医药发展促进条例.lean#L113) · [22](郑州市中医药发展促进条例.lean#L125) · [23](郑州市中医药发展促进条例.lean#L138) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 25 条 · 规定要求核对](条文补录1401.lean#L13) · [第 26 条 · 支持事项](条文补录1501.lean#L40) · [27](郑州市中医药发展促进条例.lean#L152) · [第 28 条 · 加强工作](条文补录1701.lean#L25) · [第 29 条 · 并列两项任务](条文补录1101.lean#L52) · [第 30 条 · 义务](行为规范001.lean#L188) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 32 条 · 义务](行为规范001.lean#L192) · [第 33 条 · 义务](行为规范001.lean#L196) · [第 34 条 · 义务](行为规范001.lean#L200) · [第 35 条 · 义务](行为规范001.lean#L204) · [36](郑州市中医药发展促进条例.lean#L164) · [第 37 条 · 义务](行为规范001.lean#L208) · [第 38 条 · 义务](行为规范001.lean#L212) · [第 39 条 · 并列两项任务](条文补录1101.lean#L65) · [第 40 条 · 义务](行为规范001.lean#L216) · [第 41 条 · 并列两项任务](条文补录1101.lean#L78) · [第 42 条 · 会同办理](条文补录1201.lean#L52) · [第 43 条 · 义务](行为规范001.lean#L220) · [第 44 条 · 阶段义务](条文补录501.lean#L28) · [第 45 条 · 并列三项任务](条文补录1101.lean#L91) · [46](郑州市中医药发展促进条例.lean#L176) · [47](郑州市中医药发展促进条例.lean#L189) · [第 48 条 · 法律法规转致](条文补录1001.lean#L78) · [第 49 条 · 何时开始施行](条文补录001.lean#L67) |
| [郑州市中小学校学生人身伤害事故预防与处理条例](原文/郑州市中小学校学生人身伤害事故预防与处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8ee518d64e2) | 43 | [1](郑州市中小学校学生人身伤害事故预防与处理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L65) · [第 3 条 · 直接负责事项](条文补录801.lean#L71) · [第 4 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 5 条 · 两项义务分句核对](条文补录4901.lean#L12) · [6](郑州市中小学校学生人身伤害事故预防与处理条例.lean#L23) · [第 7 条 · 分项义务](条文补录301.lean#L81) · [第 8 条 · 义务](行为规范001.lean#L227) · [9](郑州市中小学校学生人身伤害事故预防与处理条例.lean#L35) · [第 10 条 · 义务](行为规范001.lean#L231) · [第 11 条 · 标准规范核对](条文补录1401.lean#L26) · [第 12 条 · 义务](行为规范001.lean#L235) · [第 13 条 · 义务](行为规范001.lean#L239) · [第 14 条 · 加强工作](条文补录1701.lean#L38) · [第 15 条 · 义务](行为规范001.lean#L243) · [第 16 条 · 义务](行为规范001.lean#L247) · [17](郑州市中小学校学生人身伤害事故预防与处理条例.lean#L48) · [第 18 条 · 义务](行为规范001.lean#L251) · [第 19 条 · 义务](行为规范001.lean#L255) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 21 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L28) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 23 条 · 法律转致](条文补录1001.lean#L91) · [24](郑州市中小学校学生人身伤害事故预防与处理条例.lean#L60) · [25](郑州市中小学校学生人身伤害事故预防与处理条例.lean#L82) · [第 26 条 · 条件义务](条文补录401.lean#L80) · [27](郑州市中小学校学生人身伤害事故预防与处理条例.lean#L98) · [第 28 条 · 事后授权分支核对](条文补录3701.lean#L26) · [第 29 条 · 条件义务](条文补录401.lean#L93) · [第 30 条 · 条件义务](条文补录401.lean#L106) · [第 31 条 · 及时办理](条文补录1201.lean#L65) · [第 32 条 · 日数余量](条文补录001.lean#L80) · [第 33 条 · 期限余量](数值规则.lean#L24) · [34](郑州市中小学校学生人身伤害事故预防与处理条例.lean#L110) · [35](郑州市中小学校学生人身伤害事故预防与处理条例.lean#L122) · [36](郑州市中小学校学生人身伤害事故预防与处理条例.lean#L136) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L104) · [38](郑州市中小学校学生人身伤害事故预防与处理条例.lean#L151) · [39](郑州市中小学校学生人身伤害事故预防与处理条例.lean#L163) · [40](郑州市中小学校学生人身伤害事故预防与处理条例.lean#L175) · [41](郑州市中小学校学生人身伤害事故预防与处理条例.lean#L192) · [42](郑州市中小学校学生人身伤害事故预防与处理条例.lean#L204) · [43](郑州市中小学校学生人身伤害事故预防与处理条例.lean#L216) |
| [郑州市企业职工基本养老保险条例](原文/郑州市企业职工基本养老保险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8b6b9007ec9) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 5 条 · 鼓励事项](条文补录1501.lean#L54) · [第 6 条 · 义务](行为规范001.lean#L262) · [第 7 条 · 期限余量](数值规则.lean#L37) · [第 8 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 9 条 · 义务](行为规范001.lean#L266) · [10](郑州市企业职工基本养老保险条例.lean#L11) · [第 11 条 · 数量上限](条文补录101.lean#L13) · [第 12 条 · 义务](行为规范001.lean#L270) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 14 条 · 工作日数余量](条文补录001.lean#L94) · [第 15 条 · 义务](行为规范001.lean#L274) · [第 16 条 · 办理管理主体](条文补录2201.lean#L12) · [第 17 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 18 条 · 普遍禁止](条文补录701.lean#L27) · [19](郑州市企业职工基本养老保险条例.lean#L21) · [第 20 条 · 义务](行为规范001.lean#L278) · [第 21 条 · 义务](行为规范001.lean#L282) · [22](郑州市企业职工基本养老保险条例.lean#L32) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 24 条 · 前件和对应事项之期间办理](条文补录19501.lean#L8) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 26 条 · 前件和对应事项之事后办理](条文补录19501.lean#L26) · [第 27 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 28 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 29 条 · 另有规定转致核对](条文补录3301.lean#L40) · [30](郑州市企业职工基本养老保险条例.lean#L46) · [第 31 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 32 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 34 条 · 并列两项任务](条文补录1101.lean#L104) · [第 35 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 36 条 · 任一情形](条文补录001.lean#L108) · [第 37 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 38 条 · 另有规定转致核对](条文补录3301.lean#L54) · [第 39 条 · 何时开始施行](条文补录14201.lean#L42) |
| [郑州市公路路政管理条例](原文/郑州市公路路政管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284851cf0760) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 3 条 · 职责分工事项](条文补录801.lean#L116) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 5 条 · 地域和事项](条文补录301.lean#L271) · [第 6 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 9 条 · 禁止行为](条文补录001.lean#L350) · [10](郑州市公路路政管理条例.lean#L66) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 13 条 · 规定要求核对](条文补录1401.lean#L91) · [第 14 条 · 禁止](行为规范001.lean#L366) · [第 15 条 · 限定方式与禁止行为](条文补录14406.lean#L11) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 18 条 · 未办手续禁止分支](条文补录3501.lean#L13) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L91) · [20](郑州市公路路政管理条例.lean#L11) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 22 条 · 数量下限](条文补录101.lean#L46) · [23](郑州市公路路政管理条例.lean#L26) · [第 24 条 · 明确要求的前件与履行记录](条文补录17201.lean#L12) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 26 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 27 条 · 处罚条件及认定核对](条文补录14401.lean#L11) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 29 条 · 司法机关追究分支](条文补录1001.lean#L195) · [第 30 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L28) · [第 31 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [32](郑州市公路路政管理条例.lean#L40) · [第 33 条 · 指定主体实际经办的核对](条文补录14404.lean#L10) · [第 34 条 · 何时开始施行](条文补录14402.lean#L14) |
| [郑州市农业投资保障条例](原文/郑州市农业投资保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb1791a84) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 3 条 · 地域和事项](条文补录301.lean#L287) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 义务](行为规范001.lean#L35) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 8 条 · 义务](行为规范001.lean#L39) · [第 9 条 · 义务](行为规范001.lean#L43) · [第 10 条 · 比例下限](条文补录101.lean#L57) · [11](郑州市农业投资保障条例.lean#L11) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 14 条 · 义务](行为规范001.lean#L47) · [第 15 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 16 条 · 义务](行为规范001.lean#L51) · [第 17 条 · 制定编制主体](条文补录2201.lean#L51) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 19 条 · 义务](行为规范001.lean#L55) · [第 20 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 22 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 24 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 25 条 · 直接负责事项](条文补录801.lean#L146) · [第 26 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 27 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 28 条 · 义务](行为规范001.lean#L59) · [第 29 条 · 直接负责事项](条文补录801.lean#L161) · [第 30 条 · 制定编制主体](条文补录2201.lean#L64) · [第 31 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 32 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L30) · [第 33 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 34 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 35 条 · 何时开始施行](条文补录14201.lean#L84) |
| [郑州市农村财务管理条例](原文/郑州市农村财务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 办理管理主体](条文补录2201.lean#L77) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 6 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L12) · [10](郑州市农村财务管理条例.lean#L11) · [第 11 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L48) · [第 12 条 · 阶段义务](条文补录501.lean#L80) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 16 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 17 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L66) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 19 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L84) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 22 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L102) · [第 23 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 24 条 · 日数余量](条文补录001.lean#L369) · [第 25 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 26 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 27 条 · 条件权利行使](条文补录901.lean#L64) · [第 28 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 29 条 · 直接负责事项](条文补录801.lean#L176) · [第 30 条 · 列举事项的分项归属](条文补录12801.lean#L63) · [第 31 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 32 条 · 义务](行为规范001.lean#L373) · [第 33 条 · 任一情形](条文补录001.lean#L382) · [第 34 条 · 罚款区间](数值规则.lean#L93) · [35](郑州市农村财务管理条例.lean#L28) · [第 36 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 37 条 · 条件许可行为](条文补录901.lean#L77) · [第 38 条 · 转引依据与办理记录](条文补录14403.lean#L10) · [第 39 条 · 何时开始施行](条文补录14402.lean#L31) |
| [郑州市劳动用工条例](原文/郑州市劳动用工条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704) | 47 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L303) · [第 3 条 · 职责分工事项](条文补录801.lean#L191) · [第 4 条 · 义务](行为规范001.lean#L380) · [第 5 条 · 按项核对可选方式](条文补录9301.lean#L12) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 8 条 · 全部条件](条文补录001.lean#L405) · [第 9 条 · 未满周岁](条文补录101.lean#L72) · [第 10 条 · 年满周岁](条文补录101.lean#L93) · [第 11 条 · 阶段义务](条文补录501.lean#L93) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 13 条 · 期限余量](数值规则.lean#L116) · [第 14 条 · 日数余量](条文补录001.lean#L422) · [第 15 条 · 日数余量](条文补录001.lean#L436) · [第 16 条 · 义务](行为规范001.lean#L384) · [第 17 条 · 条件义务](条文补录401.lean#L145) · [第 18 条 · 任一情形](条文补录001.lean#L452) · [第 19 条 · 可选行为记录](条文补录9901.lean#L12) · [第 20 条 · 主体许可行为](条文补录901.lean#L90) · [第 21 条 · 条件义务](条文补录401.lean#L158) · [第 22 条 · 数量上限](条文补录101.lean#L114) · [第 23 条 · 数量上限](条文补录101.lean#L126) · [第 24 条 · 条件义务](条文补录401.lean#L171) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 26 条 · 前件合读与禁止行为](条文补录15301.lean#L65) · [27](郑州市劳动用工条例.lean#L11) · [第 28 条 · 清单义务适用](条文补录2001.lean#L13) · [第 29 条 · 可选行为记录](条文补录9901.lean#L31) · [第 30 条 · 日数余量](条文补录001.lean#L469) · [第 31 条 · 权利行使正反记录核对](条文补录9701.lean#L72) · [第 32 条 · 条件下的义务与禁止](条文补录601.lean#L131) · [第 33 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 34 条 · 条件义务](条文补录401.lean#L184) · [第 35 条 · 分句条件义务](条文补录601.lean#L144) · [第 36 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 37 条 · 并列两项任务](条文补录1101.lean#L182) · [第 38 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 39 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 40 条 · 条件许可行为](条文补录901.lean#L103) · [第 41 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 42 条 · 组织及个人监督权核对](条文补录4001.lean#L11) · [第 43 条 · 法律法规转致](条文补录1001.lean#L208) · [第 44 条 · 罚款上限](条文补录101.lean#L138) · [第 45 条 · 任一情形](条文补录001.lean#L483) · [第 46 条 · 列举行为行政处分核对](条文补录3401.lean#L40) · [第 47 条 · 何时开始施行](条文补录14201.lean#L98) |
| [郑州市医疗卫生设施规划建设管理条例](原文/郑州市医疗卫生设施规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81affd6116a5) | 27 | [1](郑州市医疗卫生设施规划建设管理条例.lean#L11) · [2](郑州市医疗卫生设施规划建设管理条例.lean#L23) · [3](郑州市医疗卫生设施规划建设管理条例.lean#L35) · [第 4 条 · 直接负责事项](条文补录801.lean#L206) · [第 5 条 · 并列原则核对](条文补录1401.lean#L104) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 8 条 · 数量下限](条文补录101.lean#L159) · [9](郑州市医疗卫生设施规划建设管理条例.lean#L47) · [第 10 条 · 义务](行为规范001.lean#L391) · [第 11 条 · 两项禁止](条文补录601.lean#L157) · [12](郑州市医疗卫生设施规划建设管理条例.lean#L60) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L25) · [14](郑州市医疗卫生设施规划建设管理条例.lean#L72) · [15](郑州市医疗卫生设施规划建设管理条例.lean#L86) · [16](郑州市医疗卫生设施规划建设管理条例.lean#L100) · [第 17 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 18 条 · 可选办理方式](条文补录3101.lean#L12) · [第 19 条 · 标准规范核对](条文补录1401.lean#L117) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L169) · [22](郑州市医疗卫生设施规划建设管理条例.lean#L112) · [23](郑州市医疗卫生设施规划建设管理条例.lean#L124) · [第 24 条 · 并列义务](条文补录401.lean#L197) · [第 25 条 · 任一情形](条文补录001.lean#L502) · [第 26 条 · 列举行为处分核对](条文补录3401.lean#L54) · [27](郑州市医疗卫生设施规划建设管理条例.lean#L142) |
| [郑州市古树名木及古树后备资源保护条例](原文/郑州市古树名木及古树后备资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 完整前件与适用依据分支](条文补录13201.lean#L45) · [3](郑州市古树名木及古树后备资源保护条例.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L77) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 7 条 · 鼓励事项](条文补录1501.lean#L138) · [第 8 条 · 义务](行为规范001.lean#L425) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L27) · [第 10 条 · 义务](行为规范001.lean#L429) · [第 11 条 · 工作日数余量](条文补录001.lean#L575) · [第 12 条 · 义务](行为规范001.lean#L433) · [第 13 条 · 义务](行为规范001.lean#L437) · [第 14 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 15 条 · 组织实施主体](条文补录2201.lean#L90) · [第 16 条 · 义务](行为规范001.lean#L441) · [第 17 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 18 条 · 日数余量](条文补录001.lean#L590) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [20](郑州市古树名木及古树后备资源保护条例.lean#L25) · [第 21 条 · 义务](行为规范001.lean#L445) · [第 22 条 · 同句分段核对义务与禁止](条文补录15002.lean#L12) · [第 23 条 · 义务](行为规范001.lean#L449) · [第 24 条 · 义务](行为规范001.lean#L453) · [第 25 条 · 并列两项任务](条文补录1101.lean#L221) · [第 26 条 · 周期办理](条文补录1201.lean#L130) · [第 27 条 · 禁止行为](条文补录001.lean#L604) · [第 28 条 · 分项禁止](条文补录301.lean#L319) · [第 29 条 · 制定文件](条文补录1601.lean#L155) · [第 30 条 · 期限余量](数值规则.lean#L129) · [第 31 条 · 分项义务](条文补录301.lean#L341) · [第 32 条 · 条件义务](条文补录401.lean#L223) · [第 33 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 34 条 · 相邻行为分别核对禁止与禁止](条文补录17701.lean#L12) · [第 35 条 · 及时办理](条文补录1201.lean#L143) · [第 36 条 · 条件禁止](条文补录401.lean#L236) · [37](郑州市古树名木及古树后备资源保护条例.lean#L44) · [第 38 条 · 法律法规转致](条文补录1001.lean#L247) · [第 39 条 · 罚款区间](条文补录001.lean#L625) · [第 40 条 · 罚款区间](条文补录001.lean#L638) · [第 41 条 · 罚款区间](条文补录001.lean#L653) · [第 42 条 · 罚款区间](条文补录001.lean#L666) · [第 43 条 · 罚款区间](条文补录001.lean#L679) · [第 44 条 · 罚款区间](条文补录001.lean#L692) · [第 45 条 · 罚款区间](条文补录001.lean#L705) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 47 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 48 条 · 何时开始施行](条文补录001.lean#L718) |
| [郑州市城乡规划管理条例](原文/郑州市城乡规划管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad) | 87 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L26) · [第 3 条 · 分项义务](条文补录301.lean#L362) · [第 4 条 · 办理程度核对](条文补录2501.lean#L78) · [第 5 条 · 并列行为核对](条文补录2301.lean#L54) · [第 6 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 7 条 · 本级或同级预算列入核对](条文补录12101.lean#L11) · [第 8 条 · 直接负责事项](条文补录801.lean#L236) · [第 9 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 10 条 · 组织实施主体](条文补录2201.lean#L129) · [第 11 条 · 阶段义务](条文补录501.lean#L132) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 13 条 · 分句条件义务](条文补录601.lean#L183) · [第 14 条 · 组织职责核对](条文补录2801.lean#L52) · [第 15 条 · 办理程度核对](条文补录2501.lean#L91) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 17 条 · 许可条件与依据](条文补录2101.lean#L90) · [第 18 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 19 条 · 数量下限](条文补录101.lean#L237) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 21 条 · 任一情形](条文补录001.lean#L744) · [第 22 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 23 条 · 规划方案核对](条文补录1401.lean#L130) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 25 条 · 分句条件义务](条文补录601.lean#L209) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 27 条 · 条件许可行为](条文补录901.lean#L142) · [第 28 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 29 条 · 办理管理主体](条文补录2201.lean#L142) · [第 30 条 · 数量上限](条文补录101.lean#L249) · [第 31 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 33 条 · 禁止行为逐份记录核对](条文补录9101.lean#L138) · [第 34 条 · 分句条件义务](条文补录601.lean#L222) · [第 35 条 · 数量上限](条文补录101.lean#L260) · [第 36 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 37 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L11) · [第 38 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 39 条 · 日数余量](条文补录001.lean#L761) · [第 40 条 · 条件义务](条文补录401.lean#L314) · [第 41 条 · 日数余量](条文补录001.lean#L775) · [第 42 条 · 分项义务](条文补录301.lean#L382) · [第 43 条 · 分项义务](条文补录301.lean#L403) · [第 44 条 · 期限余量](数值规则.lean#L144) · [第 45 条 · 条件义务](条文补录401.lean#L327) · [第 46 条 · 数量上限](条文补录101.lean#L271) · [第 47 条 · 条件义务](条文补录401.lean#L340) · [第 48 条 · 数量上限](条文补录101.lean#L284) · [第 49 条 · 制定编制主体](条文补录2201.lean#L155) · [第 50 条 · 义务](行为规范001.lean#L471) · [第 51 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 52 条 · 数量下限](条文补录101.lean#L295) · [第 53 条 · 单字义务词与办理场合与履行记录](条文补录18301.lean#L120) · [第 54 条 · 条件禁止](条文补录401.lean#L353) · [第 55 条 · 义务](行为规范001.lean#L475) · [第 56 条 · 日数余量](条文补录001.lean#L792) · [第 57 条 · 日数余量](条文补录001.lean#L806) · [第 58 条 · 单类引用要求核对](条文补录5201.lean#L57) · [第 59 条 · 日数余量](条文补录001.lean#L826) · [第 60 条 · 数量上限](条文补录101.lean#L306) · [第 61 条 · 明示同意或批准门槛核对](条文补录6901.lean#L10) · [第 62 条 · 并列义务](条文补录401.lean#L366) · [第 63 条 · 直接负责事项](条文补录801.lean#L251) · [第 64 条 · 直接负责事项](条文补录801.lean#L266) · [第 65 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 66 条 · 行使条件与完整事项](条文补录2101.lean#L103) · [第 67 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 68 条 · 明列前提下的处罚条件及认定核对](条文补录17101.lean#L11) · [第 69 条 · 条件权利行使](条文补录901.lean#L155) · [第 70 条 · 及时办理](条文补录1201.lean#L182) · [第 71 条 · 主体权利行使](条文补录901.lean#L168) · [第 72 条 · 任一情形](条文补录001.lean#L841) · [第 73 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 74 条 · 倍数罚款](条文补录101.lean#L317) · [第 75 条 · 条件许可行为](条文补录901.lean#L181) · [第 76 条 · 罚款区间](条文补录001.lean#L857) · [第 77 条 · 罚款区间](条文补录001.lean#L870) · [第 78 条 · 立即办理](条文补录1201.lean#L195) · [第 79 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 80 条 · 数量下限](条文补录101.lean#L331) · [第 81 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 82 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 83 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 84 条 · 按参照援引核对办理](条文补录9401.lean#L88) · [第 85 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [86](郑州市城乡规划管理条例.lean#L11) · [第 87 条 · 何时开始施行](条文补录14201.lean#L112) |
| [郑州市城市中小学校幼儿园规划建设管理条例](原文/郑州市城市中小学校幼儿园规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c34a4fcb014a) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [2](郑州市城市中小学校幼儿园规划建设管理条例.lean#L11) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 4 条 · 并列义务](条文补录401.lean#L379) · [第 5 条 · 并列原则核对](条文补录1401.lean#L143) · [第 6 条 · 按分工核对职责与协同记录](条文补录12601.lean#L43) · [第 7 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [第 8 条 · 阶段义务](条文补录501.lean#L145) · [第 9 条 · 分项义务](条文补录301.lean#L424) · [第 10 条 · 数量上限](条文补录101.lean#L343) · [第 11 条 · 规定要求核对](条文补录1401.lean#L156) · [第 12 条 · 阶段义务](条文补录501.lean#L158) · [第 13 条 · 鼓励事项](条文补录1501.lean#L152) · [第 14 条 · 并列行为核对](条文补录2301.lean#L68) · [第 15 条 · 规划方案核对](条文补录1401.lean#L169) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 17 条 · 条件义务](条文补录401.lean#L392) · [第 18 条 · 必经手续要求](条文补录3501.lean#L27) · [第 19 条 · 责令改正主体](条文补录2201.lean#L168) · [第 20 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 22 条 · 处分对象及认定核对](条文补录13701.lean#L47) · [第 23 条 · 何时开始施行](条文补录14201.lean#L126) |
| [郑州市城市供水管理条例](原文/郑州市城市供水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L443) · [第 3 条 · 直接负责事项](条文补录801.lean#L281) · [第 4 条 · 并列原则核对](条文补录1401.lean#L182) · [第 5 条 · 组织职责核对](条文补录2801.lean#L65) · [第 6 条 · 鼓励事项](条文补录1501.lean#L166) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 10 条 · 鼓励事项](条文补录1501.lean#L180) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 12 条 · 条件义务](条文补录401.lean#L405) · [第 13 条 · 擅自行为限制](条文补录1301.lean#L208) · [第 14 条 · 分句条件义务](条文补录601.lean#L248) · [第 15 条 · 日数余量](条文补录001.lean#L884) · [第 16 条 · 并列行为核对](条文补录2301.lean#L82) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L96) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 21 条 · 及时办理](条文补录1201.lean#L208) · [第 22 条 · 分句条件义务](条文补录601.lean#L261) · [第 23 条 · 条件义务](条文补录401.lean#L418) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 25 条 · 履行时间限定核对](条文补录6201.lean#L42) · [第 26 条 · 义务](行为规范001.lean#L482) · [第 27 条 · 义务](行为规范001.lean#L486) · [第 28 条 · 义务与禁止](条文补录601.lean#L274) · [第 29 条 · 提前量](条文补录101.lean#L356) · [第 30 条 · 明示途径核对](条文补录2701.lean#L64) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 32 条 · 签署事项核对](条文补录3001.lean#L38) · [第 33 条 · 期限余量](数值规则.lean#L157) · [第 34 条 · 工作日数余量](条文补录001.lean#L898) · [第 35 条 · 普遍禁止](条文补录701.lean#L40) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 37 条 · 周期办理](条文补录1201.lean#L221) · [第 38 条 · 条件许可行为](条文补录901.lean#L194) · [第 39 条 · 禁止行为](条文补录001.lean#L911) · [第 40 条 · 日数余量](条文补录001.lean#L931) · [第 41 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 42 条 · 擅自行为限制](条文补录1301.lean#L247) · [第 43 条 · 当时履责分支核对](条文补录3701.lean#L82) · [第 44 条 · 擅自行为限制](条文补录1301.lean#L260) · [第 45 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 46 条 · 办理场合与履行记录](条文补录14805.lean#L12) · [第 47 条 · 并列行为核对](条文补录2301.lean#L96) · [第 48 条 · 同一记录可选事项核对](条文补录6701.lean#L91) · [第 49 条 · 义务](行为规范001.lean#L490) · [第 50 条 · 提前量](条文补录101.lean#L369) · [51](郑州市城市供水管理条例.lean#L11) · [第 52 条 · 条件下的两项义务](条文补录601.lean#L287) · [53](郑州市城市供水管理条例.lean#L25) · [第 54 条 · 义务](行为规范001.lean#L494) · [第 55 条 · 罚款区间](条文补录001.lean#L945) · [第 56 条 · 罚款区间](条文补录001.lean#L958) · [第 57 条 · 罚款区间](条文补录001.lean#L971) · [第 58 条 · 罚款区间](条文补录001.lean#L994) · [第 59 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 61 条 · 条内完整释义与用语一致性](条文补录19401.lean#L34) · [第 62 条 · 何时开始施行](条文补录14201.lean#L140) |
| [郑州市城市公有房屋管理条例](原文/郑州市城市公有房屋管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [3](郑州市城市公有房屋管理条例.lean#L11) · [第 4 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 5 条 · 职责分工事项](条文补录801.lean#L311) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 9 条 · 直接负责事项](条文补录801.lean#L326) · [第 10 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 11 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L138) · [第 12 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L113) · [第 13 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 14 条 · 按明文援引核对办理](条文补录9401.lean#L107) · [第 15 条 · 直接负责事项](条文补录801.lean#L341) · [第 16 条 · 前件和对应事项之事实前提](条文补录19501.lean#L80) · [第 17 条 · 登记备案要求](条文补录2401.lean#L24) · [第 18 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 19 条 · 擅自行为限制](条文补录1301.lean#L286) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 21 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L156) · [第 22 条 · 明示同意或批准门槛核对](条文补录6901.lean#L40) · [第 23 条 · 任一情形](条文补录001.lean#L1076) · [第 24 条 · 同一主体整组行为的选择办理](条文补录17001.lean#L11) · [第 25 条 · 可选办理依据核对](条文补录6301.lean#L26) · [第 26 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 28 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L174) · [第 29 条 · 另有规定例外核对](条文补录8001.lean#L26) · [30](郑州市城市公有房屋管理条例.lean#L25) · [第 31 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L192) · [第 32 条 · 办理管理主体](条文补录2201.lean#L194) · [第 33 条 · 禁止行为与对象同案核对](条文补录14814.lean#L12) · [第 34 条 · 分项禁止](条文补录301.lean#L522) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 36 条 · 完整前件与排除分支](条文补录13201.lean#L62) · [第 37 条 · 及时办理](条文补录1201.lean#L247) · [第 38 条 · 未办手续禁止分支](条文补录3501.lean#L41) · [39](郑州市城市公有房屋管理条例.lean#L45) · [第 40 条 · 及时办理](条文补录1201.lean#L260) · [41](郑州市城市公有房屋管理条例.lean#L59) · [第 42 条 · 制定编制主体](条文补录2201.lean#L207) · [第 43 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [44](郑州市城市公有房屋管理条例.lean#L73) · [第 45 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 46 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 47 条 · 任一情形](条文补录001.lean#L1095) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 49 条 · 条件许可行为](条文补录901.lean#L207) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 51 条 · 参照执行与事项核对](条文补录8501.lean#L137) · [第 52 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 53 条 · 何时开始施行](条文补录14201.lean#L168) |
| [郑州市城市养犬管理条例](原文/郑州市城市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed8b0dadb503c) | 33 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L54) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 5 条 · 义务履行逐份记录核对](条文补录14815.lean#L12) · [第 6 条 · 阶段义务](条文补录501.lean#L197) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [8](郑州市城市养犬管理条例.lean#L11) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 10 条 · 全部条件](条文补录001.lean#L1113) · [第 11 条 · 工作日数余量](条文补录001.lean#L1131) · [第 12 条 · 条件义务](条文补录401.lean#L444) · [第 13 条 · 公示公开要求](条文补录2401.lean#L37) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 15 条 · 日数余量](条文补录001.lean#L1148) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 17 条 · 明示途径核对](条文补录2701.lean#L77) · [第 18 条 · 分项义务](条文补录301.lean#L543) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [20](郑州市城市养犬管理条例.lean#L26) · [第 21 条 · 期限余量](数值规则.lean#L183) · [第 22 条 · 义务和禁令分句分别核对](条文补录10301.lean#L60) · [第 23 条 · 阶段义务](条文补录501.lean#L210) · [第 24 条 · 罚款区间](条文补录001.lean#L1164) · [25](郑州市城市养犬管理条例.lean#L40) · [第 26 条 · 罚款区间](条文补录001.lean#L1177) · [第 27 条 · 罚款区间](条文补录001.lean#L1190) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 30 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 32 条 · 可选参照与事项核对](条文补录8501.lean#L151) · [第 33 条 · 何时开始施行](条文补录14201.lean#L182) |
| [郑州市城市园林绿化条例](原文/郑州市城市园林绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L165) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 4 条 · 直接负责事项](条文补录801.lean#L356) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 6 条 · 引导职责核对](条文补录2801.lean#L91) · [第 7 条 · 鼓励事项](条文补录1501.lean#L194) · [第 8 条 · 经准许或通过后的事项时序](条文补录11201.lean#L30) · [第 9 条 · 阶段禁止](条文补录501.lean#L223) · [第 10 条 · 义务和义务分句分别核对](条文补录10301.lean#L76) · [第 11 条 · 数量下限](条文补录101.lean#L393) · [第 12 条 · 分句条件义务](条文补录601.lean#L326) · [13](郑州市城市园林绿化条例.lean#L11) · [第 14 条 · 首项核对办理规定](条文补录17501.lean#L12) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L273) · [第 17 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 19 条 · 阶段义务](条文补录501.lean#L236) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 22 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 24 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 25 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L339) · [第 27 条 · 会同办理](条文补录1201.lean#L286) · [第 28 条 · 数量上限](条文补录101.lean#L409) · [第 29 条 · 征求职责核对](条文补录2801.lean#L104) · [第 30 条 · 禁止行为与对象同案核对](条文补录7601.lean#L172) · [第 31 条 · 禁止行为](条文补录001.lean#L1204) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 33 条 · 条件义务](条文补录401.lean#L457) · [34](郑州市城市园林绿化条例.lean#L21) · [第 35 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 36 条 · 列举禁令的行为命中](条文补录12801.lean#L97) · [第 37 条 · 条件义务](条文补录401.lean#L470) · [第 38 条 · 批准或同意等前提](条文补录501.lean#L249) · [第 39 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 40 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 41 条 · 期限余量](数值规则.lean#L197) · [第 42 条 · 条件义务](条文补录401.lean#L483) · [第 43 条 · 法律法规转致](条文补录1001.lean#L403) · [第 44 条 · 罚款区间](条文补录001.lean#L1226) · [第 45 条 · 罚款区间](条文补录001.lean#L1244) · [第 46 条 · 限期指令核对](条文补录2601.lean#L12) · [第 47 条 · 罚款区间](条文补录001.lean#L1257) · [第 48 条 · 罚款区间](条文补录001.lean#L1273) · [第 49 条 · 列举行为行政处分核对](条文补录3401.lean#L68) · [第 50 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 51 条 · 何时开始施行](条文补录14201.lean#L196) |
| [郑州市城市市容和环境卫生管理条例](原文/郑州市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L179) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L371) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 6 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 9 条 · 两项政策用词核对](条文补录6401.lean#L29) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 11 条 · 办理管理主体](条文补录2201.lean#L220) · [第 12 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L548) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 15 条 · 履行时间限定核对](条文补录6201.lean#L74) · [第 16 条 · 禁止](行为规范001.lean#L552) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 18 条 · 禁止](行为规范001.lean#L556) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 21 条 · 履行时间限定核对](条文补录6201.lean#L90) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L377) · [23](郑州市城市市容和环境卫生管理条例.lean#L11) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 26 条 · 条件义务](条文补录401.lean#L496) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 28 条 · 禁止行为与对象同案核对](条文补录7601.lean#L252) · [第 29 条 · 禁止行为](条文补录001.lean#L1286) · [第 30 条 · 并列行为核对](条文补录2301.lean#L110) · [第 31 条 · 行动与明示依据核对](条文补录2501.lean#L130) · [第 32 条 · 同句分段核对禁止与义务](条文补录13001.lean#L48) · [第 33 条 · 分句条件义务](条文补录601.lean#L352) · [第 34 条 · 并列原则核对](条文补录1401.lean#L208) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 36 条 · 办理管理主体](条文补录2201.lean#L233) · [第 37 条 · 条件义务](条文补录401.lean#L509) · [第 38 条 · 制定编制主体](条文补录2201.lean#L246) · [第 39 条 · 制定编制主体](条文补录2201.lean#L259) · [第 40 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L9) · [第 41 条 · 分项义务](条文补录301.lean#L568) · [42](郑州市城市市容和环境卫生管理条例.lean#L25) · [第 43 条 · 标准规范核对](条文补录1401.lean#L221) · [第 44 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 45 条 · 鼓励与支持事项](条文补录1501.lean#L208) · [第 46 条 · 擅自行为限制](条文补录1301.lean#L429) · [第 47 条 · 责任转致核对](条文补录3301.lean#L82) · [第 48 条 · 罚款区间](条文补录001.lean#L1307) · [第 49 条 · 任一情形](条文补录001.lean#L1331) · [第 50 条 · 罚款区间](条文补录001.lean#L1348) · [第 51 条 · 罚款区间](数值规则.lean#L211) · [第 52 条 · 列举行为择一核对](条文补录4201.lean#L81) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 54 条 · 制定编制主体](条文补录2201.lean#L272) · [第 55 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 56 条 · 何时开始施行](条文补录14201.lean#L210) |
| [郑州市城市房地产市场管理条例](原文/郑州市城市房地产市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 4 条 · 加强工作](条文补录1701.lean#L116) · [第 5 条 · 机构定位的正向归入](条文补录21201.lean#L12) · [第 6 条 · 按分工核对职责与配合记录](条文补录12601.lean#L59) · [第 7 条 · 同版术语与属类核对](条文补录10801.lean#L29) · [8](郑州市城市房地产市场管理条例.lean#L11) · [第 9 条 · 任一情形](条文补录001.lean#L1361) · [10](郑州市城市房地产市场管理条例.lean#L29) · [第 11 条 · 登记备案要求](条文补录2401.lean#L50) · [第 12 条 · 并列行为核对](条文补录2301.lean#L124) · [第 13 条 · 提前量](条文补录101.lean#L421) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 15 条 · 分项义务](条文补录301.lean#L588) · [第 16 条 · 单类引用要求核对](条文补录5201.lean#L87) · [第 17 条 · 条件义务](条文补录401.lean#L522) · [第 18 条 · 期限余量](数值规则.lean#L224) · [第 19 条 · 前件合读与禁止行为](条文补录15301.lean#L281) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [第 21 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 22 条 · 列举事项的分项归属](条文补录12801.lean#L114) · [第 23 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L114) · [第 24 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [25](郑州市城市房地产市场管理条例.lean#L43) · [第 26 条 · 单字义务词与办理场合与履行记录](条文补录18301.lean#L210) · [第 27 条 · 前一环节结束后的事项时序](条文补录11201.lean#L48) · [第 28 条 · 无偿办理](条文补录1201.lean#L299) · [第 29 条 · 条件禁止](条文补录401.lean#L535) · [第 30 条 · 列举情形择一核对](条文补录4201.lean#L95) · [第 31 条 · 法律法规转致](条文补录1001.lean#L429) · [第 32 条 · 条内完整释义与用语一致性](条文补录19401.lean#L52) · [第 33 条 · 任一情形](条文补录001.lean#L1382) · [第 34 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [第 35 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L228) · [第 36 条 · 公示公开要求](条文补录2401.lean#L63) · [第 37 条 · 签署事项核对](条文补录3001.lean#L51) · [第 38 条 · 列明范围的单向归入](条文补录19401.lean#L70) · [第 39 条 · 清单许可适用](条文补录2001.lean#L55) · [第 40 条 · 分项义务](条文补录301.lean#L607) · [第 41 条 · 义务](行为规范001.lean#L563) · [第 42 条 · 条件义务](条文补录401.lean#L548) · [第 43 条 · 罚款区间](条文补录001.lean#L1400) · [第 44 条 · 罚款区间](条文补录001.lean#L1413) · [第 45 条 · 限期指令核对](条文补录2601.lean#L26) · [第 46 条 · 罚款区间](条文补录001.lean#L1426) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 48 条 · 分句条件义务](条文补录601.lean#L365) · [第 49 条 · 条件许可行为](条文补录901.lean#L220) · [第 50 条 · 条件许可行为](条文补录901.lean#L233) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 52 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [第 53 条 · 可选组织及规划](条文补录3101.lean#L110) · [第 54 条 · 何时开始施行](条文补录14201.lean#L224) |
| [郑州市城市房地产开发经营管理条例](原文/郑州市城市房地产开发经营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6) | 46 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L102) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L193) · [第 3 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 4 条 · 直接负责事项](条文补录801.lean#L386) · [第 5 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 6 条 · 行动优先性核对](条文补录2501.lean#L143) · [第 7 条 · 分句条件义务](条文补录601.lean#L378) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 9 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 10 条 · 条件义务](条文补录401.lean#L561) · [第 11 条 · 义务与禁止](条文补录601.lean#L391) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 13 条 · 鼓励事项](条文补录1501.lean#L222) · [第 14 条 · 分项义务](条文补录301.lean#L630) · [第 15 条 · 符合要求核对](条文补录3801.lean#L68) · [第 16 条 · 分句条件义务](条文补录601.lean#L404) · [17](郑州市城市房地产开发经营管理条例.lean#L11) · [第 18 条 · 主体许可行为](条文补录901.lean#L246) · [第 19 条 · 条件义务](条文补录401.lean#L574) · [第 20 条 · 分句条件义务](条文补录601.lean#L417) · [第 21 条 · 条件禁止](条文补录401.lean#L587) · [第 22 条 · 期限余量](数值规则.lean#L238) · [第 23 条 · 义务](行为规范001.lean#L570) · [第 24 条 · 事前履责分支核对](条文补录3701.lean#L152) · [第 25 条 · 义务](行为规范001.lean#L574) · [第 26 条 · 义务](行为规范001.lean#L578) · [第 27 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 30 条 · 义务](行为规范001.lean#L582) · [第 31 条 · 阶段义务](条文补录501.lean#L262) · [第 32 条 · 义务](行为规范001.lean#L586) · [第 33 条 · 日数余量](条文补录001.lean#L1440) · [第 34 条 · 职责分工事项](条文补录801.lean#L401) · [第 35 条 · 加强工作](条文补录1701.lean#L129) · [第 36 条 · 罚款区间](条文补录001.lean#L1454) · [第 37 条 · 同版引条前件](条文补录10201.lean#L12) · [第 38 条 · 责令停止事项核对](条文补录8901.lean#L26) · [第 39 条 · 同版引条前件](条文补录10201.lean#L30) · [第 40 条 · 责令限期改正事项核对](条文补录8901.lean#L41) · [第 41 条 · 罚款区间](条文补录001.lean#L1467) · [第 42 条 · 罚款区间](条文补录001.lean#L1480) · [第 43 条 · 备选经办方的同案记录](条文补录12401.lean#L12) · [第 44 条 · 列举行为行政处分核对](条文补录3401.lean#L82) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 46 条 · 何时开始施行](条文补录14201.lean#L238) |
| [郑州市城市道路交通安全管理条例](原文/郑州市城市道路交通安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [2](郑州市城市道路交通安全管理条例.lean#L11) · [第 3 条 · 义务](行为规范001.lean#L608) · [第 4 条 · 直接负责事项](条文补录801.lean#L416) · [5](郑州市城市道路交通安全管理条例.lean#L31) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 8 条 · 行动合法性核对](条文补录2501.lean#L182) · [第 9 条 · 义务和禁令分句分别核对](条文补录10301.lean#L92) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 11 条 · 制定编制主体](条文补录2201.lean#L298) · [第 12 条 · 义务](行为规范001.lean#L612) · [第 13 条 · 普遍禁止](条文补录701.lean#L53) · [第 14 条 · 条件义务](条文补录401.lean#L626) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 16 条 · 数量下限](条文补录101.lean#L433) · [第 17 条 · 条件义务](条文补录401.lean#L639) · [18](郑州市城市道路交通安全管理条例.lean#L57) · [第 19 条 · 条件义务](条文补录401.lean#L652) · [第 20 条 · 同句分段核对义务与义务](条文补录13001.lean#L66) · [第 21 条 · 擅自行为限制](条文补录1301.lean#L468) · [第 22 条 · 年满周岁](条文补录101.lean#L450) · [第 23 条 · 并列禁止记录核对](条文补录10101.lean#L32) · [第 24 条 · 分句条件禁止](条文补录601.lean#L443) · [第 25 条 · 行动与明示依据核对](条文补录2501.lean#L195) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 30 条 · 条件义务](条文补录401.lean#L665) · [第 31 条 · 期限余量](数值规则.lean#L252) · [第 32 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L456) · [第 34 条 · 完整前件与指定办理分支](条文补录13201.lean#L79) · [第 35 条 · 相邻行为分别核对可选行为与可选行为](条文补录17701.lean#L48) · [第 36 条 · 处罚转致核对](条文补录3301.lean#L96) · [第 37 条 · 任一情形](条文补录001.lean#L1506) · [第 38 条 · 罚款区间](条文补录001.lean#L1528) · [第 39 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 40 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L130) · [第 41 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L147) · [第 42 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 43 条 · 指定事件之后的办理记录](条文补录13601.lean#L26) · [第 44 条 · 何时开始施行](条文补录14201.lean#L252) |
| [郑州市实施《中华人民共和国工会法》办法](原文/郑州市实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399) | 46 | [1](郑州市实施《中华人民共和国工会法》办法.lean#L11) · [第 2 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 4 条 · 单类引用要求核对](条文补录5201.lean#L102) · [第 5 条 · 机构身份与权利行使记录](条文补录13401.lean#L10) · [第 6 条 · 并列行为核对](条文补录2301.lean#L166) · [7](郑州市实施《中华人民共和国工会法》办法.lean#L23) · [8](郑州市实施《中华人民共和国工会法》办法.lean#L35) · [第 9 条 · 两项禁止](条文补录601.lean#L495) · [10](郑州市实施《中华人民共和国工会法》办法.lean#L47) · [第 11 条 · 明列依据与办理记录核对](条文补录7401.lean#L116) · [第 12 条 · 适用语境与行使权利](条文补录13801.lean#L96) · [第 13 条 · 条件权利行使](条文补录901.lean#L298) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 15 条 · 单类引用要求核对](条文补录5201.lean#L117) · [第 16 条 · 完整前件与行权分支](条文补录13201.lean#L96) · [第 17 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [18](郑州市实施《中华人民共和国工会法》办法.lean#L59) · [19](郑州市实施《中华人民共和国工会法》办法.lean#L71) · [第 20 条 · 单类引用要求核对](条文补录5201.lean#L132) · [第 21 条 · 同案两步履行核对](条文补录6001.lean#L55) · [22](郑州市实施《中华人民共和国工会法》办法.lean#L85) · [第 23 条 · 两类引用要求核对](条文补录5201.lean#L147) · [第 24 条 · 听取职责核对](条文补录2801.lean#L117) · [第 25 条 · 制度建设动作核对](条文补录7201.lean#L71) · [26](郑州市实施《中华人民共和国工会法》办法.lean#L97) · [第 27 条 · 按明文援引核对办理](条文补录9401.lean#L126) · [第 28 条 · 义务](行为规范001.lean#L66) · [第 29 条 · 并列两项任务](条文补录1101.lean#L286) · [第 30 条 · 义务履行逐份记录核对](条文补录9101.lean#L210) · [第 31 条 · 听取职责核对](条文补录2801.lean#L130) · [第 32 条 · 阶段义务](条文补录501.lean#L288) · [33](郑州市实施《中华人民共和国工会法》办法.lean#L110) · [34](郑州市实施《中华人民共和国工会法》办法.lean#L122) · [35](郑州市实施《中华人民共和国工会法》办法.lean#L134) · [第 36 条 · 纳入或列入事项](条文补录1601.lean#L324) · [第 37 条 · 可选行为记录](条文补录9901.lean#L69) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 39 条 · 两项禁止](条文补录601.lean#L508) · [第 40 条 · 义务履行逐份记录核对](条文补录9101.lean#L228) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 42 条 · 明列依据与办理记录核对](条文补录7401.lean#L131) · [43](郑州市实施《中华人民共和国工会法》办法.lean#L146) · [第 44 条 · 义务](行为规范001.lean#L70) · [第 45 条 · 地域和事项](条文补录301.lean#L725) · [第 46 条 · 何时开始施行](条文补录14201.lean#L280) |
| [郑州市客运出租汽车管理条例](原文/郑州市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L56) · [第 3 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L246) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 5 条 · 制定编制主体](条文补录2201.lean#L311) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 7 条 · 分项义务](条文补录301.lean#L741) · [第 8 条 · 日数余量](条文补录001.lean#L1593) · [第 9 条 · 全部条件](条文补录001.lean#L1609) · [第 10 条 · 全部条件](条文补录001.lean#L1628) · [第 11 条 · 分项义务](条文补录301.lean#L763) · [第 12 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L611) · [第 14 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L264) · [第 15 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 16 条 · 分项义务](条文补录301.lean#L787) · [第 17 条 · 签署事项核对](条文补录3001.lean#L64) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L637) · [第 21 条 · 适用语境与禁止行为](条文补录14819.lean#L11) · [第 22 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 25 条 · 任一情形](条文补录001.lean#L1646) · [第 26 条 · 擅自行为限制](条文补录1301.lean#L663) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L676) · [28](郑州市客运出租汽车管理条例.lean#L11) · [第 29 条 · 列举情形择一核对](条文补录4201.lean#L109) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 31 条 · 前件合读与禁止行为](条文补录15301.lean#L389) · [第 32 条 · 条件义务](条文补录401.lean#L730) · [第 33 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 34 条 · 条件下的义务与禁止](条文补录601.lean#L521) · [第 35 条 · 任一情形](条文补录001.lean#L1663) · [36](郑州市客运出租汽车管理条例.lean#L25) · [第 37 条 · 直接负责事项](条文补录801.lean#L446) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L534) · [第 39 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 40 条 · 行动合法性核对](条文补录2501.lean#L221) · [第 41 条 · 期限余量](数值规则.lean#L280) · [第 42 条 · 任一情形](条文补录001.lean#L1679) · [第 43 条 · 罚款区间](条文补录001.lean#L1695) · [第 44 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L10) · [第 45 条 · 任一情形](条文补录001.lean#L1717) · [第 46 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 47 条 · 列举情形择一核对](条文补录4201.lean#L123) · [第 48 条 · 列举情形择一核对](条文补录4201.lean#L137) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 50 条 · 条件履责分支核对](条文补录3701.lean#L250) · [第 51 条 · 条件许可行为](条文补录901.lean#L311) · [第 52 条 · 列举行为择一核对](条文补录4201.lean#L151) · [第 53 条 · 何时开始施行](条文补录14201.lean#L297) |
| [郑州市嵩山历史建筑群保护管理条例](原文/郑州市嵩山历史建筑群保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c43e993f03ab) | 32 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [2](郑州市嵩山历史建筑群保护管理条例.lean#L11) · [3](郑州市嵩山历史建筑群保护管理条例.lean#L37) · [第 4 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 6 条 · 普遍禁止](条文补录701.lean#L66) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 8 条 · 普遍禁止](条文补录701.lean#L79) · [第 9 条 · 列举前两项归类核对](条文补录6101.lean#L130) · [第 10 条 · 分句条件义务](条文补录601.lean#L547) · [第 11 条 · 义务](行为规范001.lean#L642) · [第 12 条 · 义务](行为规范001.lean#L646) · [第 13 条 · 义务](行为规范001.lean#L650) · [第 14 条 · 及时办理](条文补录1201.lean#L338) · [第 15 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L165) · [第 16 条 · 指定事件之后的办理记录](条文补录13601.lean#L42) · [第 17 条 · 并列行为核对](条文补录2301.lean#L180) · [第 18 条 · 前件与履行记录](条文补录10701.lean#L228) · [第 19 条 · 并列两项任务](条文补录1101.lean#L299) · [第 20 条 · 禁止行为](条文补录001.lean#L1732) · [第 21 条 · 禁止行为](条文补录001.lean#L1754) · [第 22 条 · 分句条件义务](条文补录601.lean#L560) · [第 23 条 · 并列行为核对](条文补录2301.lean#L194) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 25 条 · 义务](行为规范001.lean#L654) · [第 26 条 · 义务](行为规范001.lean#L658) · [第 27 条 · 罚款区间](数值规则.lean#L295) · [第 28 条 · 罚款区间](条文补录001.lean#L1776) · [第 29 条 · 罚款区间](条文补录001.lean#L1792) · [第 30 条 · 处罚条件及认定核对](条文补录13701.lean#L83) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 32 条 · 何时开始施行](条文补录14201.lean#L311) |
| [郑州市市政工程设施管理条例](原文/郑州市市政工程设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5) | 62 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L156) · [第 2 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L207) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 7 条 · 义务](行为规范001.lean#L708) · [第 8 条 · 禁止行为与对象同案核对](条文补录7601.lean#L380) · [第 9 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L108) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 11 条 · 阶段义务](条文补录501.lean#L301) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L767) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L199) · [第 14 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 16 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L164) · [第 17 条 · 必经手续要求](条文补录3501.lean#L83) · [第 18 条 · 日数余量](条文补录001.lean#L1844) · [第 19 条 · 分项义务](条文补录301.lean#L810) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L599) · [第 21 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 22 条 · 适用语境与履行义务](条文补录13801.lean#L147) · [第 23 条 · 条件义务](条文补录401.lean#L743) · [24](郑州市市政工程设施管理条例.lean#L11) · [第 25 条 · 义务](行为规范001.lean#L712) · [第 26 条 · 禁止行为](条文补录001.lean#L1857) · [第 27 条 · 并列原则分项复核](条文补录5901.lean#L116) · [第 28 条 · 事前手续条件分支](条文补录3501.lean#L97) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 30 条 · 条件下的两项禁止](条文补录601.lean#L612) · [第 31 条 · 标准规范核对](条文补录1401.lean#L234) · [第 32 条 · 义务](行为规范001.lean#L716) · [第 33 条 · 立即办理](条文补录1201.lean#L351) · [第 34 条 · 阶段义务](条文补录501.lean#L314) · [第 35 条 · 明示办理依据核对](条文补录6301.lean#L58) · [第 36 条 · 义务](行为规范001.lean#L720) · [第 37 条 · 禁止性分句的行为核对](条文补录30201.lean#L9) · [第 38 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 39 条 · 同案两步履行核对](条文补录6001.lean#L70) · [第 40 条 · 擅自行为限制](条文补录1301.lean#L780) · [第 41 条 · 擅自行为限制](条文补录1301.lean#L793) · [第 42 条 · 协助职责核对](条文补录2801.lean#L143) · [第 43 条 · 义务](行为规范001.lean#L724) · [第 44 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L29) · [第 45 条 · 条件义务](条文补录401.lean#L756) · [第 46 条 · 条件义务](条文补录401.lean#L769) · [第 47 条 · 主语或事项与履行记录](条文补录10701.lean#L246) · [第 48 条 · 及时办理](条文补录1201.lean#L364) · [第 49 条 · 分项义务](条文补录301.lean#L834) · [第 50 条 · 清单职权适用](条文补录2001.lean#L111) · [第 51 条 · 义务](行为规范001.lean#L728) · [第 52 条 · 参照事件与行动次序核对](条文补录8201.lean#L26) · [第 53 条 · 及时办理](条文补录1201.lean#L377) · [第 54 条 · 完整引文语境下的履行义务](条文补录17801.lean#L47) · [第 55 条 · 法律法规转致](条文补录1001.lean#L546) · [第 56 条 · 罚款区间](数值规则.lean#L328) · [第 57 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 58 条 · 条件许可行为](条文补录901.lean#L324) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L559) · [第 60 条 · 条件许可行为](条文补录901.lean#L337) · [第 61 条 · 可选参照与事项核对](条文补录8501.lean#L221) · [第 62 条 · 何时开始施行](条文补录14201.lean#L339) |
| [郑州市教育督导条例](原文/郑州市教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f13917d6) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [3](郑州市教育督导条例.lean#L11) · [第 4 条 · 并列原则分项复核](条文补录5901.lean#L146) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L146) · [第 6 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L164) · [第 8 条 · 并列义务](条文补录401.lean#L964) · [第 9 条 · 全部条件](条文补录001.lean#L2279) · [第 10 条 · 指定办理主体与事项](条文补录19601.lean#L7) · [第 11 条 · 逐项职权核对](条文补录4301.lean#L28) · [第 12 条 · 办理管理主体](条文补录2201.lean#L363) · [第 13 条 · 义务和权利分句分别核对](条文补录10301.lean#L124) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L282) · [15](郑州市教育督导条例.lean#L34) · [第 16 条 · 按项核对办理规定](条文补录9301.lean#L131) · [第 17 条 · 主体许可行为](条文补录901.lean#L363) · [第 18 条 · 清单许可适用](条文补录2001.lean#L139) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L832) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 21 条 · 义务](行为规范001.lean#L839) · [第 22 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L66) · [第 23 条 · 期限余量](数值规则.lean#L404) · [第 24 条 · 义务](行为规范001.lean#L843) · [第 25 条 · 列举情形择一核对](条文补录4201.lean#L221) · [第 26 条 · 前件和对应事项之事实前提](条文补录19501.lean#L98) · [第 27 条 · 列举情形择一核对](条文补录4201.lean#L235) · [第 28 条 · 何时开始施行](条文补录14201.lean#L426) |
| [郑州市机动车维修市场管理条例](原文/郑州市机动车维修市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 3 条 · 排除适用与事项核对](条文补录8501.lean#L319) · [第 4 条 · 按分工核对职责与配合记录](条文补录12601.lean#L75) · [第 5 条 · 并列原则核对](条文补录1401.lean#L299) · [第 6 条 · 会同办理](条文补录1201.lean#L442) · [第 7 条 · 全部条件](条文补录001.lean#L2297) · [第 8 条 · 期限余量](数值规则.lean#L417) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L332) · [第 10 条 · 主体许可行为](条文补录901.lean#L389) · [第 11 条 · 明示必要前提与行为顺序](条文补录23301.lean#L8) · [第 12 条 · 条件义务](条文补录401.lean#L977) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L858) · [第 14 条 · 义务与禁止](条文补录601.lean#L781) · [第 15 条 · 通知告知要求](条文补录2401.lean#L102) · [第 16 条 · 禁止行为与对象同案核对](条文补录7601.lean#L476) · [第 17 条 · 禁止行为](条文补录001.lean#L2316) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L168) · [第 19 条 · 同句分段核对权利与禁止](条文补录14813.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L850) · [第 21 条 · 义务](行为规范001.lean#L854) · [第 22 条 · 分句条件义务](条文补录601.lean#L794) · [第 23 条 · 两项禁止](条文补录601.lean#L807) · [第 24 条 · 禁止](行为规范001.lean#L858) · [第 25 条 · 义务](行为规范001.lean#L862) · [第 26 条 · 义务](行为规范001.lean#L866) · [第 27 条 · 阶段义务](条文补录501.lean#L405) · [28](郑州市机动车维修市场管理条例.lean#L11) · [第 29 条 · 分项义务](条文补录301.lean#L1061) · [第 30 条 · 分句条件禁止](条文补录601.lean#L820) · [第 31 条 · 单类引用要求核对](条文补录5201.lean#L162) · [第 32 条 · 条件许可行为](条文补录901.lean#L402) · [第 33 条 · 加强工作](条文补录1701.lean#L194) · [第 34 条 · 日数余量](条文补录001.lean#L2334) · [第 35 条 · 义务](行为规范001.lean#L870) · [第 36 条 · 当时履责分支核对](条文补录3701.lean#L278) · [第 37 条 · 日数余量](条文补录001.lean#L2347) · [第 38 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L62) · [第 39 条 · 罚款区间](条文补录001.lean#L2360) · [第 40 条 · 责令改正主体](条文补录2201.lean#L376) · [第 41 条 · 罚款区间](条文补录001.lean#L2373) · [第 42 条 · 罚款区间](条文补录001.lean#L2386) · [第 43 条 · 列举行为行政处分核对](条文补录3401.lean#L152) · [第 44 条 · 参照执行与事项核对](条文补录8501.lean#L333) · [第 45 条 · 何时开始施行](条文补录14201.lean#L454) |
| [郑州市涉案物品价格鉴证条例](原文/郑州市涉案物品价格鉴证条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e073cd1f5e) | 25 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L192) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 3 条 · 法律法规转致](条文补录1001.lean#L624) · [第 4 条 · 直接适用与事项核对](条文补录8501.lean#L347) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L161) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L962) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L101) · [第 8 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L282) · [第 9 条 · 文书及材料核对](条文补录3001.lean#L103) · [第 10 条 · 工作日数余量](条文补录001.lean#L2426) · [第 11 条 · 义务](行为规范001.lean#L906) · [第 12 条 · 另有规定转致核对](条文补录3301.lean#L166) · [第 13 条 · 普遍禁止](条文补录701.lean#L131) · [14](郑州市涉案物品价格鉴证条例.lean#L11) · [第 15 条 · 期限余量](数值规则.lean#L464) · [16](郑州市涉案物品价格鉴证条例.lean#L21) · [第 17 条 · 工作日数余量](条文补录001.lean#L2439) · [第 18 条 · 行动与明示依据核对](条文补录2501.lean#L247) · [第 19 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L300) · [第 20 条 · 明列前提下的责令事项及前提核对](条文补录17101.lean#L29) · [第 21 条 · 两类引用要求核对](条文补录5201.lean#L192) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L637) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L650) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 25 条 · 何时开始施行](条文补录14201.lean#L482) |
| [郑州市物业管理条例](原文/郑州市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 2 条 · 地域和事项](条文补录301.lean#L1157) · [第 3 条 · 适用语境与履行义务](条文补录14819.lean#L130) · [4](郑州市物业管理条例.lean#L11) · [第 5 条 · 机构身份与应办事项记录](条文补录14812.lean#L46) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 7 条 · 义务](行为规范001.lean#L955) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 9 条 · 鼓励事项](条文补录1501.lean#L306) · [第 10 条 · 可选行为及其限定核对](条文补录7601.lean#L492) · [11](郑州市物业管理条例.lean#L31) · [第 12 条 · 指定主体共同办理的核对](条文补录14811.lean#L95) · [第 13 条 · 适用语境与禁止行为](条文补录14819.lean#L147) · [第 14 条 · 日数余量](条文补录001.lean#L2622) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L641) · [第 16 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L33) · [第 17 条 · 前件合读与选择办理](条文补录15301.lean#L659) · [第 18 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L54) · [第 19 条 · 数量下限](条文补录101.lean#L542) · [第 20 条 · 完整前件与应办分支](条文补录14803.lean#L45) · [第 21 条 · 指定主体实际经办的核对](条文补录14811.lean#L112) · [第 22 条 · 正向行为及其限定核对](条文补录14814.lean#L28) · [第 23 条 · 机构身份与应办事项记录](条文补录14812.lean#L64) · [第 24 条 · 指定主体实际经办的核对](条文补录14811.lean#L129) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L334) · [第 26 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L75) · [第 27 条 · 日数余量](条文补录001.lean#L2639) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 29 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L215) · [第 30 条 · 指定事件之前的办理记录](条文补录14807.lean#L90) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L1014) · [第 32 条 · 期限余量](数值规则.lean#L507) · [第 33 条 · 日数余量](条文补录001.lean#L2656) · [第 34 条 · 加强工作](条文补录1701.lean#L272) · [第 35 条 · 适用语境与选择办理](条文补录14819.lean#L164) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L299) · [第 37 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [第 38 条 · 条件义务](条文补录401.lean#L1055) · [第 39 条 · 同一义务下的连续要求记录](条文补录14801.lean#L11) · [第 40 条 · 适用语境与选择办理](条文补录14819.lean#L181) · [第 41 条 · 同一对象的两项工作措施分别核实](条文补录24101.lean#L12) · [第 42 条 · 数量上限](条文补录101.lean#L556) · [第 43 条 · 指定主体实际经办的核对](条文补录13901.lean#L180) · [第 44 条 · 分句条件禁止](条文补录601.lean#L898) · [第 45 条 · 条件授权分支核对](条文补录3701.lean#L348) · [第 46 条 · 前件合读与履行义务](条文补录15301.lean#L677) · [第 47 条 · 条件义务](条文补录401.lean#L1068) · [第 48 条 · 普遍禁止](条文补录701.lean#L157) · [第 49 条 · 阶段义务](条文补录501.lean#L444) · [第 50 条 · 前件合读与履行义务](条文补录15301.lean#L695) · [第 51 条 · 义务](行为规范001.lean#L959) · [第 52 条 · 适用语境与履行义务](条文补录14819.lean#L198) · [第 53 条 · 并列原则核对](条文补录1401.lean#L377) · [第 54 条 · 完整前件与应办分支](条文补录14803.lean#L62) · [第 55 条 · 义务](行为规范001.lean#L963) · [第 56 条 · 禁止行为与对象同案核对](条文补录7601.lean#L508) · [第 57 条 · 阶段义务](条文补录501.lean#L457) · [第 58 条 · 制度建设动作核对](条文补录7201.lean#L116) · [第 59 条 · 并列行为核对](条文补录2301.lean#L250) · [第 60 条 · 前件合读与履行义务](条文补录15301.lean#L713) · [第 61 条 · 条件义务](条文补录401.lean#L1081) · [第 62 条 · 数量上限](条文补录101.lean#L569) · [63](郑州市物业管理条例.lean#L62) · [第 64 条 · 阶段义务](条文补录501.lean#L470) · [第 65 条 · 法律法规转致](条文补录1001.lean#L689) · [第 66 条 · 罚款区间](条文补录001.lean#L2671) · [第 67 条 · 罚款区间](条文补录001.lean#L2684) · [第 68 条 · 罚款区间](条文补录001.lean#L2697) · [第 69 条 · 刑事责任分支](条文补录1001.lean#L702) · [第 70 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L96) · [第 71 条 · 直接适用与事项核对](条文补录15001.lean#L11) · [第 72 条 · 何时开始施行](条文补录14201.lean#L524) |
| [郑州市生态林管理条例](原文/郑州市生态林管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 3 条 · 地域和管理活动扩展核对](条文补录5001.lean#L102) · [第 4 条 · 协调关系核对](条文补录2701.lean#L194) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L506) · [第 6 条 · 直接负责事项](条文补录801.lean#L551) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 8 条 · 义务](行为规范001.lean#L970) · [第 9 条 · 行动与明示依据核对](条文补录2501.lean#L273) · [第 10 条 · 办理管理主体](条文补录2201.lean#L441) · [第 11 条 · 组织实施主体](条文补录2201.lean#L454) · [第 12 条 · 分句条件义务](条文补录601.lean#L911) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L207) · [第 14 条 · 另有约定例外核对](条文补录8001.lean#L56) · [第 15 条 · 并列行动分别核对](条文补录6001.lean#L145) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L372) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L520) · [第 18 条 · 义务](行为规范001.lean#L974) · [第 19 条 · 鼓励事项](条文补录1501.lean#L320) · [20](郑州市生态林管理条例.lean#L11) · [第 21 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L164) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L731) · [第 23 条 · 并列义务](条文补录401.lean#L1094) · [第 24 条 · 及时办理](条文补录1201.lean#L533) · [第 25 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L9) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L1027) · [第 27 条 · 禁止行为](条文补录002.lean#L14) · [第 28 条 · 条件义务](条文补录401.lean#L1107) · [第 29 条 · 分句条件义务](条文补录601.lean#L924) · [第 30 条 · 条件义务](条文补录401.lean#L1120) · [第 31 条 · 决定审批主体](条文补录2201.lean#L467) · [第 32 条 · 列举前两项归类核对](条文补录6101.lean#L198) · [第 33 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L12) · [第 34 条 · 普遍禁止](条文补录701.lean#L170) · [第 35 条 · 限期指令核对](条文补录2601.lean#L82) · [第 36 条 · 任一情形](条文补录002.lean#L37) · [第 37 条 · 罚款区间](数值规则.lean#L521) · [第 38 条 · 任一情形](条文补录002.lean#L52) · [第 39 条 · 责令事项及前提核对](条文补录13701.lean#L137) · [第 40 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 41 条 · 条件履责分支核对](条文补录3701.lean#L362) · [第 42 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 43 条 · 何时开始施行](条文补录14201.lean#L538) |
| [郑州市矿产资源管理条例](原文/郑州市矿产资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L152) · [第 3 条 · 直接禁止行为](条文补录14818.lean#L13) · [第 4 条 · 办理程度核对](条文补录2501.lean#L286) · [第 5 条 · 义务](行为规范001.lean#L981) · [第 6 条 · 协助职责核对](条文补录2801.lean#L182) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L524) · [第 8 条 · 明示办理依据核对](条文补录6301.lean#L74) · [第 9 条 · 主体权利行使](条文补录901.lean#L480) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L937) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L1040) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L1053) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L300) · [第 14 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L354) · [第 15 条 · 所列节点之后的承办核对](条文补录10601.lean#L63) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L950) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L376) · [第 18 条 · 义务](行为规范001.lean#L985) · [第 19 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 20 条 · 按明文援引核对办理](条文补录9401.lean#L164) · [第 21 条 · 明列事项的承办核对](条文补录10601.lean#L80) · [第 22 条 · 义务](行为规范001.lean#L989) · [第 23 条 · 义务](行为规范001.lean#L993) · [第 24 条 · 义务](行为规范001.lean#L997) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [第 26 条 · 制定文件](条文补录1601.lean#L519) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L1066) · [第 28 条 · 列明手段与对应事项核对](条文补录9001.lean#L56) · [第 29 条 · 期限余量](数值规则.lean#L534) · [第 30 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L963) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L546) · [第 33 条 · 义务](行为规范001.lean#L1001) · [第 34 条 · 单独分句中的禁止行为](条文补录16401.lean#L83) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L540) · [第 36 条 · 义务和义务分句分别核对](条文补录10301.lean#L140) · [37](郑州市矿产资源管理条例.lean#L11) · [第 38 条 · 义务](行为规范001.lean#L1005) · [第 39 条 · 处理依据转引核对](条文补录13701.lean#L155) · [第 40 条 · 任一情形](条文补录002.lean#L67) · [第 41 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 42 条 · 明列事项的承办核对](条文补录10601.lean#L97) · [第 43 条 · 何时开始施行](条文补录14201.lean#L552) |
| [郑州市确定土地权属条例](原文/郑州市确定土地权属条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791) | 58 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L210) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 办理管理主体](条文补录2201.lean#L480) · [第 4 条 · 办理管理主体](条文补录2201.lean#L493) · [第 5 条 · 完整前件与适用依据分支](条文补录13201.lean#L113) · [第 6 条 · 阶段义务](条文补录501.lean#L483) · [7](郑州市确定土地权属条例.lean#L11) · [8](郑州市确定土地权属条例.lean#L25) · [9](郑州市确定土地权属条例.lean#L39) · [10](郑州市确定土地权属条例.lean#L53) · [11](郑州市确定土地权属条例.lean#L67) · [12](郑州市确定土地权属条例.lean#L82) · [第 13 条 · 前件和对应事项之事实前提](条文补录19501.lean#L116) · [第 14 条 · 单类引用要求核对](条文补录5201.lean#L252) · [第 15 条 · 同一事项的主体范围与行使权利](条文补录23501.lean#L11) · [第 16 条 · 列举情形择一核对](条文补录4201.lean#L277) · [第 17 条 · 前件和对应事项之事前办理](条文补录19501.lean#L134) · [18](郑州市确定土地权属条例.lean#L96) · [19](郑州市确定土地权属条例.lean#L112) · [20](郑州市确定土地权属条例.lean#L127) · [第 21 条 · 前件和对应事项之事实前提](条文补录19501.lean#L152) · [第 22 条 · 分句前提与独立行权核查](条文补录19701.lean#L45) · [第 23 条 · 办理管理主体](条文补录2201.lean#L506) · [24](郑州市确定土地权属条例.lean#L141) · [25](郑州市确定土地权属条例.lean#L161) · [26](郑州市确定土地权属条例.lean#L182) · [第 27 条 · 完整前件与适用依据分支](条文补录13201.lean#L130) · [28](郑州市确定土地权属条例.lean#L200) · [29](郑州市确定土地权属条例.lean#L217) · [30](郑州市确定土地权属条例.lean#L231) · [31](郑州市确定土地权属条例.lean#L245) · [32](郑州市确定土地权属条例.lean#L261) · [第 33 条 · 指定事件之后的办理记录](条文补录13601.lean#L58) · [34](郑州市确定土地权属条例.lean#L275) · [35](郑州市确定土地权属条例.lean#L289) · [第 36 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 37 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L30) · [第 38 条 · 另有规定例外核对](条文补录8001.lean#L71) · [第 39 条 · 前件和对应事项之事实前提](条文补录19501.lean#L170) · [第 40 条 · 首项核对办理规定](条文补录17501.lean#L75) · [第 41 条 · 前件和对应事项之事实前提](条文补录19501.lean#L188) · [第 42 条 · 前件和对应事项之事实前提](条文补录19501.lean#L206) · [43](郑州市确定土地权属条例.lean#L306) · [第 44 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L232) · [第 45 条 · 完整前件与适用依据分支](条文补录13201.lean#L147) · [46](郑州市确定土地权属条例.lean#L320) · [第 47 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L48) · [第 48 条 · 按项核对办理规定](条文补录9301.lean#L216) · [第 49 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L66) · [第 50 条 · 前件和对应事项之事实前提](条文补录19501.lean#L224) · [51](郑州市确定土地权属条例.lean#L334) · [第 52 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L84) · [第 53 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L284) · [第 54 条 · 按项核对办理要求](条文补录9301.lean#L233) · [第 55 条 · 完整前件与指定办理分支](条文补录13201.lean#L164) · [第 56 条 · 完整前件与适用依据分支](条文补录13201.lean#L181) · [第 57 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 58 条 · 何时开始施行](条文补录14201.lean#L566) |
| [郑州市社会急救医疗条例](原文/郑州市社会急救医疗条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5) | 39 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L66) · [第 3 条 · 地域和事项](条文补录301.lean#L1174) · [4](郑州市社会急救医疗条例.lean#L42) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L532) · [第 6 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L31) · [第 7 条 · 鼓励事项](条文补录1501.lean#L334) · [第 8 条 · 首项核对列明范围](条文补录17501.lean#L96) · [第 9 条 · 分项义务](条文补录301.lean#L1190) · [第 10 条 · 分项义务](条文补录301.lean#L1213) · [第 11 条 · 标准规范核对](条文补录1401.lean#L390) · [第 12 条 · 义务](行为规范001.lean#L1012) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L545) · [第 14 条 · 直接负责事项](条文补录801.lean#L566) · [第 15 条 · 制定文件](条文补录1601.lean#L558) · [第 16 条 · 普遍禁止](条文补录701.lean#L183) · [17](郑州市社会急救医疗条例.lean#L56) · [第 18 条 · 行为限制对象与共同例外](条文补录27201.lean#L30) · [第 19 条 · 数量下限](条文补录101.lean#L582) · [第 20 条 · 条件义务](条文补录401.lean#L1133) · [第 21 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L66) · [第 22 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 23 条 · 提前量](条文补录101.lean#L594) · [第 24 条 · 公示公开要求](条文补录2401.lean#L115) · [第 25 条 · 禁止行为](条文补录002.lean#L82) · [第 26 条 · 义务](行为规范001.lean#L1016) · [第 27 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L571) · [第 29 条 · 标准规范核对](条文补录1401.lean#L403) · [第 30 条 · 分句条件义务](条文补录601.lean#L976) · [31](郑州市社会急救医疗条例.lean#L71) · [32](郑州市社会急救医疗条例.lean#L11) · [第 33 条 · 首项核对办理要求](条文补录17501.lean#L117) · [第 34 条 · 罚款区间](数值规则.lean#L547) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L266) · [第 36 条 · 罚款区间](条文补录002.lean#L103) · [第 37 条 · 任一情形](条文补录002.lean#L123) · [第 38 条 · 首项核对列明范围](条文补录17501.lean#L138) · [第 39 条 · 刑事责任分支](条文补录14405.lean#L13) |
| [郑州市科学技术投入条例](原文/郑州市科学技术投入条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf) | 40 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L228) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L101) · [第 3 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L318) · [第 5 条 · 直接负责事项](条文补录801.lean#L581) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L336) · [第 7 条 · 办理管理主体](条文补录2201.lean#L519) · [第 8 条 · 直接适用与事项核对](条文补录8501.lean#L375) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L354) · [第 10 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L183) · [11](郑州市科学技术投入条例.lean#L80) · [第 12 条 · 义务履行逐份记录核对](条文补录9101.lean#L372) · [13](郑州市科学技术投入条例.lean#L95) · [第 14 条 · 明列事项的承办核对](条文补录10601.lean#L114) · [第 15 条 · 义务履行逐份记录核对](条文补录9101.lean#L390) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L391) · [17](郑州市科学技术投入条例.lean#L11) · [第 18 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L9) · [19](郑州市科学技术投入条例.lean#L47) · [第 20 条 · 单类引用要求核对](条文补录5201.lean#L267) · [第 21 条 · 鼓励事项](条文补录1501.lean#L348) · [第 22 条 · 单类引用要求核对](条文补录5201.lean#L282) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L297) · [第 24 条 · 明列依据与办理记录核对](条文补录7401.lean#L161) · [第 25 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L372) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 27 条 · 两类引用要求核对](条文补录5201.lean#L312) · [第 28 条 · 义务限定核对·用途限定](条文补录10001.lean#L54) · [第 29 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 30 条 · 依指定依据办理](条文补录1201.lean#L559) · [第 31 条 · 加强工作力度核对](条文补录2801.lean#L195) · [第 32 条 · 义务履行逐份记录核对](条文补录9101.lean#L408) · [第 33 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L390) · [第 34 条 · 义务和禁令分句分别核对](条文补录10301.lean#L156) · [第 35 条 · 周期办理](条文补录1201.lean#L572) · [第 36 条 · 处分对象及认定核对](条文补录13701.lean#L173) · [第 37 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L249) · [第 38 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L113) · [第 39 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L102) · [第 40 条 · 何时开始施行](条文补录14201.lean#L583) |
| [郑州市科学技术普及条例](原文/郑州市科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L84) · [第 3 条 · 地域和事项](条文补录301.lean#L1235) · [第 4 条 · 办理管理主体](条文补录2201.lean#L532) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L196) · [第 6 条 · 并列三项任务](条文补录1101.lean#L481) · [第 7 条 · 机关承办候选逐项核对](条文补录6601.lean#L42) · [8](郑州市科学技术普及条例.lean#L11) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L301) · [第 10 条 · 列举事项的分项归属](条文补录12801.lean#L148) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L1079) · [第 12 条 · 清单许可适用](条文补录2001.lean#L153) · [第 13 条 · 行使条件与完整事项](条文补录2101.lean#L207) · [第 14 条 · 义务](行为规范001.lean#L99) · [15](郑州市科学技术普及条例.lean#L25) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L220) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L233) · [第 18 条 · 义务](行为规范001.lean#L103) · [第 19 条 · 加强工作](条文补录1701.lean#L285) · [第 20 条 · 并列两项任务](条文补录1101.lean#L494) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L246) · [22](郑州市科学技术普及条例.lean#L39) · [第 23 条 · 列举前两项归类核对](条文补录6101.lean#L215) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L584) · [第 25 条 · 办理程度核对](条文补录2501.lean#L299) · [第 26 条 · 义务限定核对·接收方](条文补录10001.lean#L75) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L1092) · [第 28 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L408) · [第 29 条 · 义务履行逐份记录核对](条文补录9101.lean#L426) · [第 30 条 · 逐项权利核对](条文补录4301.lean#L44) · [第 31 条 · 分项义务](条文补录301.lean#L1251) · [32](郑州市科学技术普及条例.lean#L61) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L749) · [第 34 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L102) · [第 35 条 · 并列义务](条文补录401.lean#L1146) · [第 36 条 · 可选组织及规划](条文补录3101.lean#L180) · [第 37 条 · 义务](行为规范001.lean#L107) · [第 38 条 · 义务](行为规范001.lean#L111) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L715) · [第 40 条 · 责令改正事项核对](条文补录8901.lean#L56) · [第 41 条 · 处分对象及认定核对](条文补录13701.lean#L191) · [第 42 条 · 机关承办候选逐项核对](条文补录6601.lean#L58) · [第 43 条 · 义务履行逐份记录核对](条文补录9101.lean#L444) · [第 44 条 · 何时开始施行](条文补录14201.lean#L597) |
| [郑州市轨道交通条例](原文/郑州市轨道交通条例.md) | [法源](https://www.zzrd.gov.cn/law/show.aspx?nid=101) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录48101.lean#L48) · [第 2 条 · 地域与主事项核对](条文补录48101.lean#L74) · [第 3 条 · 并列原则核对](条文补录48101.lean#L101) · [第 4 条 · 并列三项任务](条文补录48101.lean#L126) · [第 5 条 · 正向行为及其限定核对](条文补录48101.lean#L150) · [第 6 条 · 政策表述与事项](条文补录48101.lean#L194) · [第 7 条 · 分句条件义务](条文补录48101.lean#L221) · [第 8 条 · 适用语境与履行义务](条文补录48101.lean#L270) · [第 9 条 · 正向行为及其限定核对](条文补录48101.lean#L166) · [第 10 条 · 书面方式](条文补录48101.lean#L299) · [第 11 条 · 条件禁止](条文补录48101.lean#L326) · [第 12 条 · 分句条件义务](条文补录48101.lean#L234) · [第 13 条 · 两类引用要求核对](条文补录48101.lean#L350) · [第 14 条 · 履行方式限定核对](条文补录48101.lean#L374) · [第 15 条 · 明示承办与办理环节](条文补录48101.lean#L399) · [第 16 条 · 前件合读与履行义务](条文补录48101.lean#L441) · [第 17 条 · 条件义务](条文补录48101.lean#L473) · [第 18 条 · 许可条件与完整事项](条文补录48101.lean#L549) · [第 19 条 · 适用语境与选择办理](条文补录48101.lean#L572) · [第 20 条 · 同一记录办理事项核对](条文补录48101.lean#L599) · [第 21 条 · 明示办理依据核对](条文补录48101.lean#L624) · [第 22 条 · 并列义务](条文补录48101.lean#L654) · [第 23 条 · 分项义务](条文补录48101.lean#L680) · [第 24 条 · 应为事项正反记录核对](条文补录48101.lean#L718) · [第 25 条 · 配合职责核对](条文补录48101.lean#L750) · [第 26 条 · 义务与禁止](条文补录48101.lean#L776) · [第 27 条 · 分项核对（公共秩序）](条文补录48101.lean#L795) · [第 28 条 · 选项和义务分句分别核对](条文补录48101.lean#L827) · [第 29 条 · 分句条件义务](条文补录48101.lean#L247) · [第 30 条 · 分项核对（目录明示）](条文补录48101.lean#L849) · [第 31 条 · 按引导语核对前两项禁止事项](条文补录48101.lean#L880) · [第 32 条 · 直接禁止行为](条文补录48101.lean#L909) · [第 33 条 · 主语或事项与履行记录](条文补录48101.lean#L933) · [第 34 条 · 主体许可行为](条文补录48101.lean#L962) · [35](郑州市轨道交通条例.lean#L11) · [第 36 条 · 分句明示机构与承办事项](条文补录48101.lean#L984) · [第 37 条 · 阶段义务](条文补录48101.lean#L1016) · [第 38 条 · 单独分句中的履行义务](条文补录48101.lean#L1039) · [第 39 条 · 对字限定与同案行为核对](条文补录48101.lean#L1067) · [第 40 条 · 分项禁止](条文补录48101.lean#L1095) · [第 41 条 · 前一环节结束后的事项时序](条文补录48101.lean#L1136) · [第 42 条 · 明示主体的整句履行义务](条文补录48101.lean#L1164) · [第 43 条 · 单项禁止记录核对](条文补录48101.lean#L1226) · [第 44 条 · 条件义务](条文补录48101.lean#L486) · [第 45 条 · 义务履行逐份记录核对](条文补录48101.lean#L1257) · [第 46 条 · 条件义务](条文补录48101.lean#L499) · [第 47 条 · 明示主体的整句履行义务](条文补录48101.lean#L1181) · [第 48 条 · 周期办理](条文补录48101.lean#L1287) · [第 49 条 · 明示主体的整句履行义务](条文补录48101.lean#L1198) · [第 50 条 · 可选决策程序](条文补录48101.lean#L1311) · [第 51 条 · 条件义务](条文补录48101.lean#L512) · [第 52 条 · 普遍禁止](条文补录48101.lean#L1338) · [第 53 条 · 条件义务](条文补录48101.lean#L525) · [第 54 条 · 处罚转致核对](条文补录48101.lean#L1362) · [第 55 条 · 明示承办与办理环节](条文补录48101.lean#L415) · [第 56 条 · 分项核对（逾期后果）](条文补录48101.lean#L1382) · [第 57 条 · 刑事责任分支](条文补录48101.lean#L1413) · [第 58 条 · 任一情形](条文补录48101.lean#L1438) · [第 59 条 · 任一情形](条文补录48101.lean#L1454) · [第 60 条 · 罚款区间](条文补录48101.lean#L1481) · [第 61 条 · 列举行为处分核对](条文补录48101.lean#L1505) · [第 62 条 · 地方用语在完整释义下的个案归类](条文补录48101.lean#L1530) · [第 63 条 · 何时开始施行](条文补录48101.lean#L1560) |
| [郑州市郑韩故城遗址保护条例](原文/郑州市郑韩故城遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c4416dd603d4) | 39 | [1](郑州市郑韩故城遗址保护条例.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L431) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L191) · [第 4 条 · 直接负责事项](条文补录801.lean#L626) · [第 5 条 · 义务](行为规范001.lean#L1097) · [第 6 条 · 义务](行为规范001.lean#L1101) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L234) · [第 8 条 · 禁止](行为规范001.lean#L1105) · [第 9 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L42) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L623) · [第 11 条 · 普遍禁止](条文补录701.lean#L222) · [第 12 条 · 单独分句中的履行义务](条文补录16401.lean#L119) · [第 13 条 · 规定要求核对](条文补录1401.lean#L429) · [第 14 条 · 条件义务](条文补录401.lean#L1211) · [第 15 条 · 义务](行为规范001.lean#L1109) · [第 16 条 · 阶段义务](条文补录501.lean#L522) · [第 17 条 · 义务](行为规范001.lean#L1113) · [第 18 条 · 义务](行为规范001.lean#L1117) · [第 19 条 · 义务](行为规范001.lean#L1121) · [第 20 条 · 义务](行为规范001.lean#L1125) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L1028) · [第 22 条 · 禁止行为](条文补录002.lean#L238) · [第 23 条 · 义务](行为规范001.lean#L1129) · [第 24 条 · 列举前两项归类核对](条文补录6101.lean#L232) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L354) · [第 26 条 · 办理管理主体](条文补录2201.lean#L584) · [第 27 条 · 鼓励与支持事项](条文补录1501.lean#L376) · [第 28 条 · 义务](行为规范001.lean#L1133) · [第 29 条 · 义务](行为规范001.lean#L1137) · [第 30 条 · 组织实施主体](条文补录2201.lean#L597) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L839) · [第 32 条 · 符合要求核对](条文补录3801.lean#L166) · [第 33 条 · 义务](行为规范001.lean#L1141) · [第 34 条 · 义务](行为规范001.lean#L1145) · [第 35 条 · 法律法规转致](条文补录1001.lean#L754) · [第 36 条 · 罚款区间](数值规则.lean#L600) · [第 37 条 · 任一情形](条文补录002.lean#L263) · [第 38 条 · 列举行为处分核对](条文补录3401.lean#L194) · [第 39 条 · 何时开始施行](条文补录14201.lean#L653) |
| [郑州市集会游行示威规定](原文/郑州市集会游行示威规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d) | 37 | [第 1 条 · 并列立法目的分项核对](条文补录7101.lean#L566) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L445) · [第 3 条 · 义务](行为规范001.lean#L1152) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [第 5 条 · 同案履行及禁止核对](条文补录6001.lean#L160) · [6](郑州市集会游行示威规定.lean#L11) · [第 7 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 8 条 · 列举禁令的行为命中](条文补录12801.lean#L165) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L372) · [第 10 条 · 分项义务](条文补录301.lean#L1333) · [第 11 条 · 条件义务](条文补录401.lean#L1224) · [第 12 条 · 立即办理](条文补录1201.lean#L598) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L1041) · [第 14 条 · 任一情形](条文补录002.lean#L282) · [第 15 条 · 任一情形](条文补录002.lean#L301) · [第 16 条 · 期限余量](数值规则.lean#L617) · [第 17 条 · 及时办理](条文补录1201.lean#L611) · [第 18 条 · 单项禁止记录核对](条文补录10101.lean#L72) · [第 19 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L283) · [第 20 条 · 禁止](行为规范001.lean#L1156) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L857) · [第 22 条 · 可选决策程序](条文补录3101.lean#L194) · [第 23 条 · 任一情形](条文补录002.lean#L318) · [第 24 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L8) · [第 25 条 · 明确转引的办理依据及事项](条文补录21601.lean#L26) · [第 26 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L335) · [27](郑州市集会游行示威规定.lean#L39) · [第 28 条 · 禁止行为](条文补录002.lean#L335) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L1170) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L604) · [第 31 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L352) · [第 32 条 · 条件义务](条文补录401.lean#L1237) · [第 33 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L101) · [第 34 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L119) · [第 35 条 · 须事先取得批准](条文补录1301.lean#L1183) · [第 36 条 · 完整前件与适用依据分支](条文补录13201.lean#L198) · [第 37 条 · 何时开始施行](条文补录14201.lean#L667) |
| [郑州市预防职务犯罪条例](原文/郑州市预防职务犯罪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9dabf2944) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L101) · [3](郑州市预防职务犯罪条例.lean#L11) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L875) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L131) · [第 6 条 · 义务](行为规范001.lean#L1163) · [第 7 条 · 并列行动分别核对](条文补录6001.lean#L175) · [第 8 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 9 条 · 分项义务](条文补录301.lean#L1356) · [第 10 条 · 义务](行为规范001.lean#L1167) · [第 11 条 · 分项义务](条文补录301.lean#L1380) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L624) · [第 13 条 · 明示主体的整句履行义务](条文补录15003.lean#L11) · [第 14 条 · 并列两项任务](条文补录1101.lean#L533) · [第 15 条 · 阶段义务](条文补录501.lean#L535) · [第 16 条 · 义务](行为规范001.lean#L1171) · [第 17 条 · 纳入或列入事项](条文补录1601.lean#L636) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L369) · [第 19 条 · 期限余量](数值规则.lean#L630) · [第 20 条 · 办理程度核对](条文补录2501.lean#L377) · [第 21 条 · 两项禁止](条文补录601.lean#L1054) · [第 22 条 · 适用语境与履行义务](条文补录14601.lean#L28) · [第 23 条 · 义务](行为规范001.lean#L1175) · [第 24 条 · 机关承办候选逐项核对](条文补录6601.lean#L74) · [第 25 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 26 条 · 机关承办候选逐项核对](条文补录6601.lean#L90) · [第 27 条 · 履职行为行政处分核对](条文补录3401.lean#L208) · [第 28 条 · 何时开始施行](条文补录14201.lean#L684) |
| [郑州市高效能社会治理网格化服务管理条例](原文/郑州市高效能社会治理网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L596) · [第 2 条 · 地域和事项](条文补录301.lean#L1404) · [第 3 条 · 方针原则的适用记录](条文补录21101.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L649) · [第 5 条 · 按项核对办理要求](条文补录9301.lean#L267) · [第 6 条 · 直接负责事项](条文补录801.lean#L641) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L390) · [第 8 条 · 规定要求核对](条文补录1401.lean#L442) · [第 9 条 · 支持事项](条文补录1501.lean#L404) · [第 10 条 · 两类引用要求核对](条文补录5201.lean#L327) · [第 11 条 · 并列原则核对](条文补录1401.lean#L455) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 13 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 14 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 15 条 · 会同办理](条文补录1201.lean#L637) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L662) · [第 17 条 · 并列两项任务](条文补录1101.lean#L546) · [第 18 条 · 立即办理](条文补录1201.lean#L650) · [第 19 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 20 条 · 禁止行为](条文补录002.lean#L357) · [第 21 条 · 条件义务](条文补录401.lean#L1250) · [第 22 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L259) · [第 23 条 · 义务](行为规范001.lean#L1182) · [第 24 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L278) · [25](郑州市高效能社会治理网格化服务管理条例.lean#L11) · [第 26 条 · 义务](行为规范001.lean#L1186) · [第 27 条 · 加强工作](条文补录1701.lean#L350) · [第 28 条 · 义务](行为规范001.lean#L1190) · [第 29 条 · 阶段义务](条文补录501.lean#L548) · [第 30 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 31 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L386) · [第 32 条 · 引导职责核对](条文补录2801.lean#L247) · [第 33 条 · 指定主体实际经办的核对](条文补录13901.lean#L197) · [第 34 条 · 明列事项的承办核对](条文补录10601.lean#L131) · [第 35 条 · 依明示要求办理](条文补录1801.lean#L207) · [第 36 条 · 并列三项任务](条文补录1101.lean#L559) · [第 37 条 · 加强工作力度核对](条文补录2801.lean#L260) · [第 38 条 · 列明手段与对应事项核对](条文补录9001.lean#L71) · [第 39 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 40 条 · 法律法规转致](条文补录1001.lean#L767) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L780) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L793) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L806) · [第 44 条 · 何时开始施行](条文补录002.lean#L375) |
| [郑州商代都城遗址保护条例](原文/郑州商代都城遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd4105938bf) | 33 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L118) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L122) · [第 8 条 · 并列行为核对](条文补录2301.lean#L12) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 10 条 · 分句条件义务](条文补录601.lean#L14) · [第 11 条 · 及时办理](条文补录1201.lean#L13) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 13 条 · 禁止行为](条文补录001.lean#L14) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 15 条 · 批准或同意等前提](条文补录501.lean#L15) · [第 16 条 · 义务](行为规范001.lean#L126) · [第 17 条 · 义务](行为规范001.lean#L130) · [第 18 条 · 义务](行为规范001.lean#L134) · [第 19 条 · 义务](行为规范001.lean#L138) · [第 20 条 · 条件义务](条文补录401.lean#L15) · [第 21 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 22 条 · 义务](行为规范001.lean#L142) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 24 条 · 义务](行为规范001.lean#L146) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 27 条 · 义务和禁令分句分别核对](条文补录10301.lean#L12) · [第 28 条 · 义务](行为规范001.lean#L150) · [第 29 条 · 法律法规转致](条文补录1001.lean#L13) · [第 30 条 · 罚款区间](数值规则.lean#L11) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 32 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 33 条 · 何时开始施行](条文补录001.lean#L33) |
| [郑州市专利促进和保护条例](原文/郑州市专利促进和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81b0141c16b0) | 22 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L49) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 并列两项任务](条文补录1101.lean#L13) · [第 7 条 · 并列两项任务](条文补录1101.lean#L26) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 9 条 · 鼓励事项](条文补录1501.lean#L26) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 11 条 · 义务](行为规范001.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L16) · [第 13 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 14 条 · 可选事项正反记录核对](条文补录9701.lean#L32) · [第 15 条 · 义务](行为规范001.lean#L20) · [第 16 条 · 及时办理](条文补录1201.lean#L26) · [第 17 条 · 义务](行为规范001.lean#L24) · [第 18 条 · 期间授权分支核对](条文补录3701.lean#L12) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 20 条 · 义务](行为规范001.lean#L28) · [第 21 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 22 条 · 何时开始施行](条文补录14201.lean#L28) |
| [郑州市会展业促进条例](原文/郑州市会展业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858131e49b0a11) | 29 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L68) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L39) · [第 5 条 · 义务](行为规范001.lean#L289) · [第 6 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L293) · [第 8 条 · 义务](行为规范001.lean#L297) · [第 9 条 · 阶段义务](条文补录501.lean#L41) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 11 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 12 条 · 结合情形核对](条文补录2701.lean#L12) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 14 条 · 鼓励事项](条文补录1501.lean#L68) · [第 15 条 · 鼓励事项](条文补录1501.lean#L82) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 19 条 · 条件许可行为](条文补录901.lean#L38) · [第 20 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 21 条 · 义务](行为规范001.lean#L301) · [第 22 条 · 义务](行为规范001.lean#L305) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 24 条 · 健全或完善事项](条文补录1601.lean#L90) · [第 25 条 · 义务](行为规范001.lean#L309) · [第 26 条 · 分句条件禁止](条文补录601.lean#L66) · [第 27 条 · 分项禁止](条文补录301.lean#L101) · [第 28 条 · 法律法规转致](条文补录1001.lean#L117) · [第 29 条 · 何时开始施行](条文补录001.lean#L124) |
| [郑州市住房租赁管理条例](原文/郑州市住房租赁管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 规定要求核对](条文补录1401.lean#L52) · [第 4 条 · 义务](行为规范001.lean#L316) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 并列两项任务](条文补录1101.lean#L117) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 8 条 · 加强工作](条文补录1701.lean#L51) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 10 条 · 分项义务](条文补录301.lean#L122) · [第 11 条 · 签署事项核对](条文补录3001.lean#L12) · [第 12 条 · 日数余量](条文补录001.lean#L137) · [第 13 条 · 分项义务](条文补录301.lean#L144) · [第 14 条 · 分项义务](条文补录301.lean#L165) · [第 15 条 · 鼓励事项](条文补录1501.lean#L96) · [第 16 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 17 条 · 期限余量](数值规则.lean#L50) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 19 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 20 条 · 并列两项任务](条文补录1101.lean#L130) · [第 21 条 · 条件义务](条文补录401.lean#L119) · [第 22 条 · 数量下限](条文补录101.lean#L33) · [第 23 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L28) · [第 24 条 · 分句条件义务](条文补录601.lean#L79) · [第 25 条 · 禁止行为](条文补录001.lean#L154) · [第 26 条 · 禁止行为](条文补录001.lean#L174) · [第 27 条 · 义务](行为规范001.lean#L320) · [第 28 条 · 义务](行为规范001.lean#L324) · [第 29 条 · 并列三项任务](条文补录1101.lean#L143) · [第 30 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 31 条 · 鼓励事项](条文补录1501.lean#L110) · [第 32 条 · 义务](行为规范001.lean#L328) · [第 33 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L45) · [第 34 条 · 法律法规转致](条文补录1001.lean#L130) · [第 35 条 · 罚款区间](条文补录001.lean#L196) · [第 36 条 · 罚款区间](条文补录001.lean#L209) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 38 条 · 何时开始施行](条文补录14201.lean#L56) |
| [郑州市停车场建设管理条例](原文/郑州市停车场建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 义务](行为规范001.lean#L335) · [第 6 条 · 直接负责事项](条文补录801.lean#L101) · [第 7 条 · 并列两项任务](条文补录1101.lean#L156) · [第 8 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 11 条 · 阶段义务](条文补录501.lean#L54) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 13 条 · 标准规范核对](条文补录1401.lean#L65) · [第 14 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 15 条 · 条件义务](条文补录401.lean#L132) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 17 条 · 标准规范核对](条文补录1401.lean#L78) · [第 18 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 19 条 · 制定编制主体](条文补录2201.lean#L25) · [第 20 条 · 期限余量](数值规则.lean#L63) · [第 21 条 · 加强工作](条文补录1701.lean#L64) · [第 22 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 23 条 · 条件许可行为](条文补录901.lean#L51) · [第 24 条 · 义务](行为规范001.lean#L339) · [第 25 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 26 条 · 分项义务](条文补录301.lean#L185) · [第 27 条 · 分项义务](条文补录301.lean#L210) · [第 28 条 · 义务](行为规范001.lean#L343) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 30 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L62) · [第 31 条 · 及时办理](条文补录1201.lean#L104) · [第 32 条 · 禁止行为](条文补录001.lean#L222) · [第 33 条 · 分项义务](条文补录301.lean#L232) · [第 34 条 · 义务](行为规范001.lean#L347) · [第 35 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 36 条 · 会同办理](条文补录1201.lean#L117) · [第 37 条 · 义务](行为规范001.lean#L351) · [第 38 条 · 义务](行为规范001.lean#L355) · [第 39 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 40 条 · 并列两项任务](条文补录1101.lean#L169) · [第 41 条 · 义务](行为规范001.lean#L359) · [第 42 条 · 法律法规转致](条文补录1001.lean#L156) · [第 43 条 · 罚款区间](条文补录001.lean#L242) · [第 44 条 · 罚款区间](条文补录001.lean#L255) · [第 45 条 · 罚款区间](条文补录001.lean#L268) · [第 46 条 · 罚款区间](条文补录001.lean#L282) · [第 47 条 · 罚款区间](条文补录001.lean#L297) · [第 48 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 49 条 · 罚款区间](条文补录001.lean#L310) · [第 50 条 · 罚款区间](条文补录001.lean#L323) · [第 51 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 52 条 · 参照执行与事项核对](条文补录8501.lean#L67) · [第 53 条 · 何时开始施行](条文补录001.lean#L337) |
| [郑州市公共场所禁止吸烟条例](原文/郑州市公共场所禁止吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019309500ce003fa) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 3 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 5 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 7 条 · 分项义务](条文补录301.lean#L251) · [第 8 条 · 分句条件禁止](条文补录601.lean#L92) · [第 9 条 · 办理管理主体](条文补录2201.lean#L38) · [第 10 条 · 分句前提与独立行权核查](条文补录19701.lean#L11) · [第 11 条 · 罚款区间](数值规则.lean#L79) · [第 12 条 · 阶段义务](条文补录501.lean#L67) · [第 13 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 14 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 15 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L79) · [第 16 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 17 条 · 禁令和选项分句分别核对](条文补录10301.lean#L44) · [第 18 条 · 何时开始施行](条文补录14201.lean#L70) |
| [郑州市双槐树遗址保护条例](原文/郑州市双槐树遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150444501919b9aae062675) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 4 条 · 义务](行为规范001.lean#L398) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 6 条 · 清单职责适用](条文补录2001.lean#L27) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 9 条 · 征求职责核对](条文补录2801.lean#L13) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 11 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L402) · [第 13 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 14 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 15 条 · 禁止行为](条文补录001.lean#L518) · [第 16 条 · 禁止行为](条文补录001.lean#L543) · [第 17 条 · 条件义务](条文补录401.lean#L210) · [第 18 条 · 义务](行为规范001.lean#L406) · [第 19 条 · 义务](行为规范001.lean#L410) · [第 20 条 · 义务](行为规范001.lean#L414) · [第 21 条 · 批准或同意等前提](条文补录501.lean#L106) · [第 22 条 · 并列两项任务](条文补录1101.lean#L195) · [第 23 条 · 并列两项任务](条文补录1101.lean#L208) · [第 24 条 · 义务](行为规范001.lean#L418) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 26 条 · 法律法规转致](条文补录1001.lean#L234) · [第 27 条 · 何时开始施行](条文补录001.lean#L562) |
| [郑州市地方立法条例](原文/郑州市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 条件义务](条文补录401.lean#L249) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 8 条 · 义务](行为规范001.lean#L460) · [第 9 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 10 条 · 可选决策程序](条文补录3101.lean#L26) · [第 11 条 · 办理程度核对](条文补录2501.lean#L65) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L96) · [第 13 条 · 明确事项核对](条文补录3001.lean#L25) · [第 14 条 · 分句条件义务](条文补录601.lean#L170) · [第 15 条 · 办理管理主体](条文补录2201.lean#L103) · [第 16 条 · 履行方式限定核对](条文补录6201.lean#L26) · [第 17 条 · 明示途径核对](条文补录2701.lean#L38) · [第 18 条 · 并列行为核对](条文补录2301.lean#L40) · [第 19 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 22 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 23 条 · 派员职责核对](条文补录2801.lean#L26) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 26 条 · 可选行为记录](条文补录9901.lean#L50) · [第 27 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 28 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 29 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 30 条 · 过半数](条文补录101.lean#L171) · [第 31 条 · 条件义务](条文补录401.lean#L262) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 33 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 34 条 · 条件许可行为](条文补录901.lean#L116) · [第 35 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 36 条 · 派员职责核对](条文补录2801.lean#L39) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 38 条 · 条件义务](条文补录401.lean#L275) · [第 39 条 · 阶段义务](条文补录501.lean#L119) · [第 40 条 · 报告报送要求](条文补录2401.lean#L11) · [第 41 条 · 数量下限](条文补录101.lean#L184) · [第 42 条 · 及时办理](条文补录1201.lean#L156) · [第 43 条 · 事前授权分支核对](条文补录3701.lean#L68) · [第 44 条 · 表决前撤回程序核对](条文补录3901.lean#L42) · [第 45 条 · 可选决策程序](条文补录3101.lean#L82) · [第 46 条 · 过半数](条文补录101.lean#L195) · [第 47 条 · 过半数](条文补录101.lean#L210) · [第 48 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 49 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 50 条 · 决定审批主体](条文补录2201.lean#L116) · [第 51 条 · 过半数](条文补录101.lean#L224) · [第 52 条 · 列举事项的分项归属](条文补录12801.lean#L80) · [第 53 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 55 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 56 条 · 条件义务](条文补录401.lean#L288) · [第 57 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 58 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 59 条 · 义务](行为规范001.lean#L464) · [第 60 条 · 主体许可行为](条文补录901.lean#L129) · [第 61 条 · 条件义务](条文补录401.lean#L301) · [第 62 条 · 加强工作](条文补录1701.lean#L90) · [第 63 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 64 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 65 条 · 何时开始施行](条文补录001.lean#L731) |
| [郑州市城市公共汽车客运条例](原文/郑州市城市公共汽车客运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L460) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 原则适用核对](条文补录3801.lean#L40) · [第 5 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 6 条 · 直接负责事项](条文补录801.lean#L296) · [第 7 条 · 规划方案核对](条文补录1401.lean#L195) · [第 8 条 · 义务](行为规范001.lean#L501) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 10 条 · 阶段义务](条文补录501.lean#L171) · [第 11 条 · 同句分段核对可选行为与义务](条文补录13001.lean#L30) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 13 条 · 分句条件义务](条文补录601.lean#L300) · [第 14 条 · 条件义务](条文补录401.lean#L431) · [第 15 条 · 行动与明示依据核对](条文补录2501.lean#L104) · [第 16 条 · 组织活动](条文补录1701.lean#L103) · [第 17 条 · 履行时间限定核对](条文补录6201.lean#L58) · [第 18 条 · 禁止](行为规范001.lean#L505) · [第 19 条 · 同一记录可选事项核对](条文补录6701.lean#L107) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 21 条 · 办理程度核对](条文补录2501.lean#L117) · [第 22 条 · 义务](行为规范001.lean#L509) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L72) · [第 24 条 · 阶段义务](条文补录501.lean#L184) · [第 25 条 · 义务](行为规范001.lean#L513) · [第 26 条 · 提前量](条文补录101.lean#L381) · [第 27 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 28 条 · 清单义务适用](条文补录2001.lean#L41) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 30 条 · 事前履责分支核对](条文补录3701.lean#L96) · [第 31 条 · 统筹职责核对](条文补录2801.lean#L78) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 33 条 · 义务](行为规范001.lean#L517) · [第 34 条 · 义务](行为规范001.lean#L521) · [第 35 条 · 分项义务](条文补录301.lean#L476) · [第 36 条 · 及时办理](条文补录1201.lean#L234) · [第 37 条 · 分项义务](条文补录301.lean#L500) · [第 38 条 · 制定编制主体](条文补录2201.lean#L181) · [第 39 条 · 义务](行为规范001.lean#L525) · [第 40 条 · 义务](行为规范001.lean#L529) · [第 41 条 · 日数余量](条文补录001.lean#L1007) · [第 42 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 43 条 · 义务](行为规范001.lean#L533) · [第 44 条 · 义务](行为规范001.lean#L537) · [第 45 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L96) · [第 46 条 · 条件下的两项禁止](条文补录601.lean#L313) · [第 47 条 · 禁止行为](条文补录001.lean#L1020) · [第 48 条 · 义务](行为规范001.lean#L541) · [第 49 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 50 条 · 法律法规转致](条文补录1001.lean#L325) · [第 51 条 · 罚款区间](条文补录001.lean#L1043) · [第 52 条 · 罚款区间](数值规则.lean#L170) · [第 53 条 · 罚款区间](条文补录001.lean#L1059) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 55 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 56 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 57 条 · 何时开始施行](条文补录14201.lean#L154) |
| [郑州市城市更新条例](原文/郑州市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a) | 39 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L120) · [第 2 条 · 地域和事项](条文补录301.lean#L650) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L113) · [第 4 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 5 条 · 清单义务适用](条文补录2001.lean#L69) · [第 6 条 · 义务](行为规范001.lean#L593) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 8 条 · 办理程度核对](条文补录2501.lean#L156) · [第 9 条 · 义务](行为规范001.lean#L597) · [第 10 条 · 并列两项任务](条文补录1101.lean#L234) · [第 11 条 · 衔接关系核对](条文补录2701.lean#L90) · [第 12 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 13 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 14 条 · 清单权利适用](条文补录2001.lean#L83) · [第 15 条 · 分句条件义务](条文补录601.lean#L430) · [第 16 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 18 条 · 义务](行为规范001.lean#L601) · [第 19 条 · 条件义务](条文补录401.lean#L600) · [第 20 条 · 必经手续要求](条文补录3501.lean#L55) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L180) · [第 22 条 · 公示公开要求](条文补录2401.lean#L76) · [第 23 条 · 依规办理核对](条文补录3801.lean#L82) · [第 24 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 25 条 · 事后授权分支核对](条文补录3701.lean#L194) · [第 26 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 28 条 · 制定编制主体](条文补录2201.lean#L285) · [第 29 条 · 条件义务](条文补录401.lean#L613) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L208) · [第 31 条 · 可选办理方式](条文补录3101.lean#L124) · [第 32 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 33 条 · 制定文件](条文补录1601.lean#L246) · [第 34 条 · 办理程度核对](条文补录2501.lean#L169) · [第 35 条 · 相邻行为分别核对权利与义务](条文补录17701.lean#L30) · [第 36 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 37 条 · 法律法规转致](条文补录1001.lean#L481) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 39 条 · 何时开始施行](条文补录001.lean#L1493) |
| [郑州市大气污染防治条例](原文/郑州市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 5 条 · 公示公开要求](条文补录2401.lean#L89) · [第 6 条 · 义务](行为规范001.lean#L619) · [第 7 条 · 义务](行为规范001.lean#L623) · [第 8 条 · 并列五项任务](条文补录1101.lean#L247) · [第 9 条 · 层级履行核对](条文补录4701.lean#L13) · [第 10 条 · 制定文件](条文补录1601.lean#L285) · [第 11 条 · 义务](行为规范001.lean#L627) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 14 条 · 条件权利行使](条文补录901.lean#L259) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L469) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 17 条 · 并列行为核对](条文补录2301.lean#L138) · [第 18 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 19 条 · 并列两项任务](条文补录1101.lean#L260) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L208) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 22 条 · 批准或同意等前提](条文补录501.lean#L275) · [第 23 条 · 义务](行为规范001.lean#L631) · [第 24 条 · 条件义务](条文补录401.lean#L678) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 26 条 · 会同办理](条文补录1201.lean#L312) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 29 条 · 适用语境与禁止行为](条文补录13801.lean#L79) · [第 30 条 · 条件禁止](条文补录401.lean#L691) · [第 31 条 · 前件合读与禁止行为](条文补录15301.lean#L371) · [第 32 条 · 主体许可行为](条文补录901.lean#L272) · [第 33 条 · 职责分工事项](条文补录801.lean#L431) · [第 34 条 · 并列义务](条文补录401.lean#L704) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 37 条 · 条件履责分支核对](条文补录3701.lean#L222) · [第 38 条 · 义务](行为规范001.lean#L635) · [第 39 条 · 分项义务](条文补录301.lean#L666) · [第 40 条 · 并列行为核对](条文补录2301.lean#L152) · [第 41 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 42 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 43 条 · 分句条件义务](条文补录601.lean#L482) · [第 44 条 · 明示途径核对](条文补录2701.lean#L116) · [第 45 条 · 条件义务](条文补录401.lean#L717) · [第 46 条 · 条件履责分支核对](条文补录3701.lean#L236) · [第 47 条 · 明确要求的前件与履行记录](条文补录17201.lean#L30) · [第 48 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 50 条 · 并列主体禁令核对](条文补录5401.lean#L11) · [第 51 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 52 条 · 司法机关追究分支](条文补录1001.lean#L507) · [第 53 条 · 任一情形](条文补录001.lean#L1541) · [第 54 条 · 处罚条件及认定核对](条文补录13701.lean#L65) · [第 55 条 · 罚款区间](条文补录001.lean#L1559) · [第 56 条 · 罚款区间](数值规则.lean#L265) · [第 57 条 · 列举行为处分核对](条文补录3401.lean#L96) · [第 58 条 · 何时开始施行](条文补录14201.lean#L266) |
| [郑州市实施《中华人民共和国家庭教育促进法》办法](原文/郑州市实施《中华人民共和国家庭教育促进法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d903018382124f184fc3) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域和事项](条文补录301.lean#L688) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 制定文件](条文补录1601.lean#L311) · [第 5 条 · 并列三项任务](条文补录1101.lean#L273) · [第 6 条 · 清单义务适用](条文补录2001.lean#L97) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 9 条 · 可选手段及所属事项核对](条文补录9001.lean#L11) · [第 10 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 11 条 · 分项义务](条文补录301.lean#L704) · [第 12 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L28) · [第 13 条 · 主体许可行为](条文补录901.lean#L285) · [第 14 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 15 条 · 可选手段及所属事项核对](条文补录9001.lean#L41) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 18 条 · 周期办理](条文补录1201.lean#L325) · [第 19 条 · 许可条件与方式](条文补录2101.lean#L155) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L192) · [第 22 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 23 条 · 何时开始施行](条文补录001.lean#L1580) |
| [郑州市市区滨河公园建设管理条例](原文/郑州市市区滨河公园建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ae062e75a5) | 40 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L138) · [第 2 条 · 决定审批主体](条文补录2201.lean#L324) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L147) · [第 7 条 · 禁止](行为规范001.lean#L665) · [第 8 条 · 义务](行为规范001.lean#L669) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 10 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L689) · [第 12 条 · 经准许或通过后的事项时序](条文补录11201.lean#L66) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L573) · [第 14 条 · 义务](行为规范001.lean#L673) · [第 15 条 · 义务](行为规范001.lean#L677) · [第 16 条 · 义务](行为规范001.lean#L681) · [第 17 条 · 义务](行为规范001.lean#L685) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L702) · [第 19 条 · 必经手续要求](条文补录3501.lean#L69) · [第 20 条 · 义务](行为规范001.lean#L689) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L715) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 23 条 · 义务](行为规范001.lean#L693) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L728) · [第 25 条 · 义务](行为规范001.lean#L697) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 27 条 · 加强工作](条文补录1701.lean#L142) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L586) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L741) · [第 30 条 · 禁止行为](条文补录001.lean#L1807) · [第 31 条 · 两项政策用词核对](条文补录6401.lean#L48) · [第 32 条 · 直接负责事项](条文补录801.lean#L461) · [第 33 条 · 义务](行为规范001.lean#L701) · [第 34 条 · 禁止行为](条文补录001.lean#L1827) · [第 35 条 · 擅自行为限制](条文补录1301.lean#L754) · [第 36 条 · 责任转致核对](条文补录3301.lean#L110) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L533) · [第 38 条 · 罚款区间](数值规则.lean#L308) · [第 39 条 · 列举行为处分核对](条文补录3401.lean#L110) · [第 40 条 · 何时开始施行](条文补录14201.lean#L325) |
| [郑州市建筑市场管理条例](原文/郑州市建筑市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 地域和事项](条文补录301.lean#L854) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L806) · [第 4 条 · 直接负责事项](条文补录801.lean#L476) · [第 5 条 · 义务](行为规范001.lean#L735) · [第 6 条 · 签署事项核对](条文补录3001.lean#L77) · [第 7 条 · 分项义务](条文补录301.lean#L870) · [第 8 条 · 列举禁令的行为命中](条文补录12801.lean#L131) · [第 9 条 · 任一情形](条文补录001.lean#L1875) · [第 10 条 · 条件义务](条文补录401.lean#L782) · [第 11 条 · 禁止行为](条文补录001.lean#L1894) · [第 12 条 · 禁止行为](条文补录001.lean#L1910) · [第 13 条 · 条件义务](条文补录401.lean#L795) · [第 14 条 · 分句条件义务](条文补录601.lean#L625) · [第 15 条 · 条件义务](条文补录401.lean#L808) · [第 16 条 · 条件义务](条文补录401.lean#L821) · [第 17 条 · 义务](行为规范001.lean#L739) · [第 18 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [第 19 条 · 并列两项任务](条文补录1101.lean#L312) · [第 20 条 · 签署事项核对](条文补录3001.lean#L90) · [第 21 条 · 义务](行为规范001.lean#L743) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L312) · [第 23 条 · 阶段义务](条文补录501.lean#L327) · [第 24 条 · 阶段义务](条文补录501.lean#L340) · [第 25 条 · 义务](行为规范001.lean#L747) · [第 26 条 · 义务履行逐份记录核对](条文补录9101.lean#L246) · [第 27 条 · 并列义务](条文补录401.lean#L834) · [第 28 条 · 分句条件义务](条文补录601.lean#L638) · [第 29 条 · 义务与禁止](条文补录601.lean#L651) · [第 30 条 · 当场办理](条文补录1201.lean#L390) · [第 31 条 · 任一情形](条文补录001.lean#L1930) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L337) · [第 33 条 · 并列义务](条文补录401.lean#L847) · [第 34 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 35 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 36 条 · 义务](行为规范001.lean#L751) · [第 37 条 · 组织活动](条文补录1701.lean#L155) · [第 38 条 · 处罚转致核对](条文补录3301.lean#L124) · [第 39 条 · 罚款区间](数值规则.lean#L350) · [第 40 条 · 罚款区间](条文补录001.lean#L1947) · [第 41 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L28) · [第 42 条 · 罚款区间](条文补录001.lean#L1960) · [第 43 条 · 罚款区间](条文补录001.lean#L1973) · [第 44 条 · 责令事项核对](条文补录2601.lean#L40) · [第 45 条 · 列举行为处分核对](条文补录3401.lean#L124) · [第 46 条 · 任一情形](条文补录001.lean#L1990) · [第 47 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 48 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 49 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L45) · [第 50 条 · 直接适用与事项核对](条文补录8501.lean#L235) · [第 51 条 · 何时开始施行](条文补录14201.lean#L356) |
| [郑州市建设工程施工安全管理条例](原文/郑州市建设工程施工安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L138) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 4 条 · 并列三项任务](条文补录1101.lean#L325) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 6 条 · 并列义务](条文补录401.lean#L860) · [第 7 条 · 规定要求核对](条文补录1401.lean#L247) · [第 8 条 · 鼓励事项](条文补录1501.lean#L236) · [第 9 条 · 并列义务](条文补录401.lean#L873) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 11 条 · 参照事件与行动次序核对](条文补录8201.lean#L41) · [第 12 条 · 义务](行为规范001.lean#L758) · [第 13 条 · 义务](行为规范001.lean#L762) · [第 14 条 · 任一情形](条文补录001.lean#L2006) · [第 15 条 · 期限余量](数值规则.lean#L363) · [第 16 条 · 及时办理](条文补录1201.lean#L403) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L664) · [第 18 条 · 义务](行为规范001.lean#L766) · [第 19 条 · 必经手续要求](条文补录3501.lean#L111) · [第 20 条 · 义务](行为规范001.lean#L770) · [第 21 条 · 义务](行为规范001.lean#L774) · [第 22 条 · 义务](行为规范001.lean#L778) · [第 23 条 · 清单义务适用](条文补录2001.lean#L125) · [第 24 条 · 并列行为核对](条文补录2301.lean#L208) · [第 25 条 · 义务](行为规范001.lean#L782) · [第 26 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 28 条 · 分项义务](条文补录301.lean#L891) · [第 29 条 · 分项义务](条文补录301.lean#L911) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 32 条 · 单项禁止记录核对](条文补录14802.lean#L12) · [第 33 条 · 义务](行为规范001.lean#L786) · [第 34 条 · 及时办理](条文补录1201.lean#L416) · [第 35 条 · 义务](行为规范001.lean#L790) · [第 36 条 · 可选行为及其限定核对](条文补录7601.lean#L396) · [第 37 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 38 条 · 义务](行为规范001.lean#L794) · [第 39 条 · 义务](行为规范001.lean#L798) · [第 40 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 41 条 · 处罚转致核对](条文补录3301.lean#L152) · [第 42 条 · 罚款区间](条文补录001.lean#L2025) · [第 43 条 · 任一情形](条文补录001.lean#L2038) · [第 44 条 · 罚款区间](条文补录001.lean#L2053) · [第 45 条 · 罚款区间](条文补录001.lean#L2071) · [第 46 条 · 列举情形择一核对](条文补录4201.lean#L165) · [第 47 条 · 任一情形](条文补录001.lean#L2084) · [第 48 条 · 直接适用与事项核对](条文补录8501.lean#L249) · [第 49 条 · 何时开始施行](条文补录14201.lean#L370) |
| [郑州市户外广告和招牌设置管理条例](原文/郑州市户外广告和招牌设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L263) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L71) · [第 4 条 · 并列原则核对](条文补录1401.lean#L260) · [第 5 条 · 直接负责事项](条文补录801.lean#L491) · [第 6 条 · 加强工作](条文补录1701.lean#L168) · [第 7 条 · 规定要求核对](条文补录1401.lean#L273) · [第 8 条 · 分句条件义务](条文补录601.lean#L677) · [第 9 条 · 同案两步履行核对](条文补录6001.lean#L85) · [第 10 条 · 分项义务](条文补录301.lean#L938) · [第 11 条 · 逐项履行和适用性核对](条文补录7901.lean#L28) · [第 12 条 · 分项义务](条文补录301.lean#L958) · [第 13 条 · 列举情形择一核对](条文补录4201.lean#L179) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L819) · [第 15 条 · 条件义务](条文补录401.lean#L886) · [第 16 条 · 制定编制主体](条文补录2201.lean#L337) · [第 17 条 · 批准或同意等前提](条文补录501.lean#L353) · [第 18 条 · 向字限定与同案行为核对](条文补录8101.lean#L26) · [第 19 条 · 日数余量](条文补录001.lean#L2100) · [第 20 条 · 期限余量](数值规则.lean#L376) · [第 21 条 · 日数余量](条文补录001.lean#L2119) · [第 22 条 · 禁止](行为规范001.lean#L805) · [第 23 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 24 条 · 同案履行及禁止核对](条文补录6001.lean#L100) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L264) · [第 26 条 · 依规办理核对](条文补录3801.lean#L96) · [第 27 条 · 分句条件义务](条文补录601.lean#L690) · [第 28 条 · 列举情形择一核对](条文补录4201.lean#L193) · [第 29 条 · 义务](行为规范001.lean#L809) · [第 30 条 · 义务](行为规范001.lean#L813) · [第 31 条 · 义务](行为规范001.lean#L817) · [第 32 条 · 义务](行为规范001.lean#L821) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L572) · [第 34 条 · 罚款区间](条文补录001.lean#L2133) · [第 35 条 · 罚款区间](条文补录001.lean#L2146) · [第 36 条 · 罚款区间](条文补录001.lean#L2159) · [第 37 条 · 罚款区间](条文补录001.lean#L2172) · [第 38 条 · 罚款区间](条文补录001.lean#L2185) · [第 39 条 · 罚款区间](条文补录001.lean#L2198) · [第 40 条 · 列举情形择一核对](条文补录4201.lean#L207) · [第 41 条 · 直接适用与事项核对](条文补录8501.lean#L277) · [第 42 条 · 何时开始施行](条文补录14201.lean#L384) |
| [郑州市房屋使用安全管理条例](原文/郑州市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 制定编制主体](条文补录2201.lean#L350) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 4 条 · 原则适用核对](条文补录3801.lean#L110) · [第 5 条 · 并列三项任务](条文补录1101.lean#L338) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L350) · [第 7 条 · 并列三项任务](条文补录1101.lean#L351) · [第 8 条 · 鼓励事项](条文补录1501.lean#L250) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L264) · [第 12 条 · 分项禁止](条文补录301.lean#L978) · [第 13 条 · 阶段义务](条文补录501.lean#L366) · [第 14 条 · 分句条件义务](条文补录601.lean#L703) · [第 15 条 · 条件义务](条文补录401.lean#L899) · [第 16 条 · 条件义务](条文补录401.lean#L912) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L716) · [第 19 条 · 列举情形之一](条文补录301.lean#L1000) · [第 20 条 · 列举情形之一](条文补录301.lean#L1021) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 22 条 · 规定要求核对](条文补录1401.lean#L286) · [第 23 条 · 日数余量](条文补录001.lean#L2211) · [第 24 条 · 条件许可行为](条文补录901.lean#L350) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 26 条 · 期限余量](数值规则.lean#L391) · [第 27 条 · 条件义务](条文补录401.lean#L925) · [第 28 条 · 分句条件义务](条文补录601.lean#L729) · [第 29 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L181) · [第 30 条 · 可选办理方式](条文补录3101.lean#L138) · [第 31 条 · 前件合读与选择办理](条文补录15301.lean#L479) · [第 32 条 · 建立与健全事项](条文补录1601.lean#L363) · [第 33 条 · 条件义务](条文补录401.lean#L938) · [第 34 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 35 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 36 条 · 条件义务](条文补录401.lean#L951) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L412) · [第 38 条 · 按明文援引核对办理](条文补录9401.lean#L145) · [第 39 条 · 并列三项任务](条文补录1101.lean#L364) · [第 40 条 · 义务](行为规范001.lean#L828) · [第 41 条 · 义务](行为规范001.lean#L832) · [第 42 条 · 周期办理](条文补录1201.lean#L429) · [第 43 条 · 列举情形之一](条文补录301.lean#L1041) · [第 44 条 · 法律法规转致](条文补录1001.lean#L585) · [第 45 条 · 罚款区间](条文补录001.lean#L2224) · [第 46 条 · 罚款区间](条文补录001.lean#L2237) · [第 47 条 · 罚款区间](条文补录001.lean#L2252) · [第 48 条 · 罚款区间](条文补录001.lean#L2266) · [第 49 条 · 列举行为处分核对](条文补录3401.lean#L138) · [第 50 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [第 51 条 · 直接适用与事项核对](条文补录8501.lean#L291) · [第 52 条 · 何时开始施行](条文补录14201.lean#L398) |
| [郑州市政府投资项目管理条例](原文/郑州市政府投资项目管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc) | 41 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14806.lean#L11) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14808.lean#L12) · [第 3 条 · 机构身份与职责记录](条文补录14812.lean#L10) · [第 4 条 · 适用语境与履行义务](条文补录14819.lean#L28) · [第 5 条 · 适用语境与履行义务](条文补录14819.lean#L45) · [第 6 条 · 指定事件之后的办理记录](条文补录14807.lean#L10) · [第 7 条 · 指定事件之后的办理记录](条文补录14807.lean#L26) · [第 8 条 · 阶段义务](条文补录501.lean#L379) · [第 9 条 · 指定事件之后的办理记录](条文补录14807.lean#L42) · [第 10 条 · 适用语境与履行义务](条文补录14819.lean#L62) · [第 11 条 · 转引依据与办理记录](条文补录14809.lean#L10) · [第 12 条 · 适用语境与履行义务](条文补录14819.lean#L79) · [第 13 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 14 条 · 指定主体实际经办的核对](条文补录14811.lean#L10) · [第 15 条 · 主语或事项与履行记录](条文补录14805.lean#L30) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 17 条 · 完整前件与指定办理分支](条文补录14803.lean#L11) · [第 18 条 · 完整前件与指定办理分支](条文补录14803.lean#L28) · [第 19 条 · 制度运行与推行核对](条文补录14810.lean#L11) · [第 20 条 · 指定事件之后的办理记录](条文补录14807.lean#L58) · [第 21 条 · 义务](行为规范001.lean#L77) · [第 22 条 · 适用语境与履行义务](条文补录14819.lean#L96) · [第 23 条 · 义务](行为规范001.lean#L81) · [第 24 条 · 报请批准或通过与结果记录](条文补录14816.lean#L13) · [第 25 条 · 适用语境与履行义务](条文补录14819.lean#L113) · [第 26 条 · 指定事件之后的办理记录](条文补录14807.lean#L74) · [第 27 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L9) · [第 28 条 · 指定主体实际经办的核对](条文补录14811.lean#L27) · [第 29 条 · 指定主体实际经办的核对](条文补录14811.lean#L44) · [第 30 条 · 阶段义务](条文补录501.lean#L392) · [第 31 条 · 指定主体实际经办的核对](条文补录14811.lean#L61) · [第 32 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 33 条 · 责令事项及前提核对](条文补录14804.lean#L11) · [第 34 条 · 刑事责任分支](条文补录14817.lean#L13) · [第 35 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L45) · [第 36 条 · 依法办理主体核对](条文补录5501.lean#L40) · [第 37 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L62) · [第 38 条 · 本项后果与明列前提下的处分对象及认定核对](条文补录19301.lean#L28) · [第 39 条 · 机构身份与可选事项记录](条文补录14812.lean#L28) · [第 40 条 · 参照依据与可比性记录](条文补录14809.lean#L26) · [第 41 条 · 何时开始施行](条文补录14201.lean#L412) |
| [郑州市文明行为促进条例](原文/郑州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e) | 49 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L174) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 5 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L163) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L376) · [第 8 条 · 结合特定情况办理](条文补录1801.lean#L116) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L264) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L156) · [第 11 条 · 义务](行为规范001.lean#L88) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L428) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L250) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L742) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L845) · [第 17 条 · 按项核对办理要求](条文补录9301.lean#L165) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L300) · [第 19 条 · 义务](行为规范001.lean#L92) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L318) · [第 21 条 · 同一事项的多项并列要求](条文补录31901.lean#L8) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 26 条 · 主语或事项与履行记录](条文补录14805.lean#L48) · [第 27 条 · 建立与健全事项](条文补录1601.lean#L389) · [第 28 条 · 建立与健全事项](条文补录1601.lean#L402) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L181) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L444) · [第 31 条 · 完整引文语境下的履行义务](条文补录17801.lean#L65) · [第 32 条 · 组织开展活动](条文补录1701.lean#L181) · [第 33 条 · 按项核对办理要求](条文补录9301.lean#L182) · [第 34 条 · 按项核对办理要求](条文补录9301.lean#L199) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L460) · [第 36 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L267) · [第 37 条 · 并列五项任务](条文补录1101.lean#L377) · [第 38 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L26) · [第 39 条 · 许可条件与完整事项](条文补录2101.lean#L194) · [第 40 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 41 条 · 条件下的两项义务](条文补录601.lean#L755) · [第 42 条 · 条件许可行为](条文补录901.lean#L376) · [第 43 条 · 条件下的两项义务](条文补录601.lean#L768) · [第 44 条 · 处理依据转引核对](条文补录13701.lean#L101) · [第 45 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 46 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L79) · [第 47 条 · 列举行为择一核对](条文补录4201.lean#L249) · [第 48 条 · 直接适用与事项核对](条文补录8501.lean#L305) · [第 49 条 · 何时开始施行](条文补录14201.lean#L440) |
| [郑州市极端天气应对条例](原文/郑州市极端天气应对条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88c70231e19) | 32 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 5 条 · 直接负责事项](条文补录801.lean#L506) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L278) · [第 7 条 · 并列四项任务](条文补录1101.lean#L390) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L177) · [第 9 条 · 健全或完善事项](条文补录1601.lean#L415) · [第 10 条 · 义务](行为规范001.lean#L877) · [第 11 条 · 阶段义务](条文补录501.lean#L418) · [第 12 条 · 根据实际情况办理](条文补录1801.lean#L129) · [第 13 条 · 并列义务](条文补录401.lean#L990) · [第 14 条 · 并列两项任务](条文补录1101.lean#L403) · [第 15 条 · 建立与健全事项](条文补录1601.lean#L428) · [第 16 条 · 并列两项任务](条文补录1101.lean#L416) · [第 17 条 · 组织活动](条文补录1701.lean#L207) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L871) · [第 19 条 · 及时办理](条文补录1201.lean#L455) · [第 20 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [第 21 条 · 首项核对办理要求](条文补录17501.lean#L54) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L833) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [第 24 条 · 事后履责分支核对](条文补录3701.lean#L292) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [第 26 条 · 分句条件义务](条文补录601.lean#L846) · [第 27 条 · 适用语境与履行义务](条文补录13801.lean#L164) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [第 29 条 · 及时办理](条文补录1201.lean#L468) · [第 30 条 · 及时办理](条文补录1201.lean#L481) · [第 31 条 · 法律法规转致](条文补录1001.lean#L598) · [32](施行日期.lean#L1) |
| [郑州市殡葬管理条例](原文/郑州市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 原则适用核对](条文补录3801.lean#L124) · [第 3 条 · 义务](行为规范001.lean#L884) · [第 4 条 · 并列两项任务](条文补录1101.lean#L429) · [第 5 条 · 遵守执行核对](条文补录3801.lean#L138) · [第 6 条 · 义务](行为规范001.lean#L888) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L234) · [第 8 条 · 主体许可行为](条文补录901.lean#L415) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L884) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L352) · [第 11 条 · 及时办理](条文补录1201.lean#L494) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L551) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L181) · [第 14 条 · 数量上限](条文补录101.lean#L463) · [第 15 条 · 指定主体实际经办的核对](条文补录14811.lean#L78) · [第 16 条 · 条件许可行为](条文补录901.lean#L428) · [第 17 条 · 列举前两项归类核对](条文补录6101.lean#L181) · [第 18 条 · 主体权利行使](条文补录901.lean#L441) · [第 19 条 · 加强工作](条文补录1701.lean#L220) · [第 20 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L569) · [第 22 条 · 可选组织及规划](条文补录3101.lean#L152) · [第 23 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 24 条 · 办理管理主体](条文补录2201.lean#L389) · [第 25 条 · 义务](行为规范001.lean#L892) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L897) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L910) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L923) · [第 29 条 · 罚款区间](数值规则.lean#L432) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 31 条 · 倍数罚款](条文补录101.lean#L476) · [第 32 条 · 限期指令核对](条文补录2601.lean#L54) · [第 33 条 · 限期指令核对](条文补录2601.lean#L68) · [第 34 条 · 司法机关追究分支](条文补录1001.lean#L611) · [第 35 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 36 条 · 明列依据与办理记录核对](条文补录7401.lean#L146) · [第 37 条 · 何时开始施行](条文补录14201.lean#L468) |
| [郑州市消防条例](原文/郑州市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1a958a149a5) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 分工和明示地域核对](条文补录6801.lean#L70) · [第 4 条 · 主体许可行为](条文补录901.lean#L454) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L441) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 7 条 · 加强工作](条文补录1701.lean#L233) · [第 8 条 · 义务](行为规范001.lean#L899) · [第 9 条 · 并列两项任务](条文补录1101.lean#L442) · [第 10 条 · 前件合读与禁止行为](条文补录15301.lean#L587) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L181) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L454) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L859) · [第 14 条 · 日数余量](条文补录001.lean#L2399) · [第 15 条 · 条件许可行为](条文补录901.lean#L467) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L936) · [第 17 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L84) · [第 18 条 · 条件义务](条文补录401.lean#L1003) · [第 19 条 · 条件义务](条文补录401.lean#L1016) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L949) · [第 21 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 22 条 · 分项义务](条文补录301.lean#L1081) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L507) · [第 24 条 · 并列两项任务](条文补录1101.lean#L455) · [第 25 条 · 办理管理主体](条文补录2201.lean#L402) · [第 26 条 · 并列义务](条文补录401.lean#L1029) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L467) · [第 28 条 · 条件授权分支核对](条文补录3701.lean#L306) · [第 29 条 · 罚款区间](数值规则.lean#L448) · [第 30 条 · 何时开始施行](条文补录001.lean#L2413) |
| [郑州市湿地保护条例](原文/郑州市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L87) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L48) · [第 4 条 · 并列原则核对](条文补录1401.lean#L312) · [第 5 条 · 加强工作](条文补录1701.lean#L246) · [第 6 条 · 直接负责事项](条文补录801.lean#L521) · [第 7 条 · 并列两项任务](条文补录1101.lean#L468) · [第 8 条 · 层级履行核对](条文补录4701.lean#L28) · [第 9 条 · 鼓励事项](条文补录1501.lean#L292) · [第 10 条 · 两类引用要求核对](条文补录5201.lean#L207) · [第 11 条 · 义务](行为规范001.lean#L913) · [第 12 条 · 义务](行为规范001.lean#L917) · [第 13 条 · 明确事项核对](条文补录3001.lean#L116) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 15 条 · 比例下限](条文补录101.lean#L490) · [第 16 条 · 普遍禁止](条文补录701.lean#L144) · [第 17 条 · 单独分句中的选择办理](条文补录16401.lean#L65) · [第 18 条 · 条件义务](条文补录401.lean#L1042) · [第 19 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [第 20 条 · 列举条件择一核对](条文补录4201.lean#L263) · [第 21 条 · 并列公开核对](条文补录2301.lean#L222) · [第 22 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 23 条 · 义务履行逐份记录核对](条文补录9101.lean#L264) · [第 24 条 · 同案履行及禁止核对](条文补录6001.lean#L115) · [第 25 条 · 层级履行核对](条文补录4701.lean#L43) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 27 条 · 规划方案核对](条文补录1401.lean#L325) · [第 28 条 · 规划方案核对](条文补录1401.lean#L338) · [第 29 条 · 建立与健全事项](条文补录1601.lean#L480) · [第 30 条 · 禁止行为](条文补录001.lean#L2455) · [第 31 条 · 义务](行为规范001.lean#L921) · [第 32 条 · 组织活动](条文补录1701.lean#L259) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L493) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L872) · [第 35 条 · 会同职责核对](条文补录2801.lean#L169) · [第 36 条 · 阶段义务](条文补录501.lean#L431) · [第 37 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 38 条 · 数量上限](条文补录101.lean#L506) · [第 39 条 · 法律法规转致](条文补录1001.lean#L663) · [第 40 条 · 罚款区间](数值规则.lean#L481) · [第 41 条 · 罚款区间](条文补录001.lean#L2480) · [第 42 条 · 任一情形](条文补录001.lean#L2493) · [第 43 条 · 列举行为处分核对](条文补录3401.lean#L166) · [第 44 条 · 直接适用与事项核对](条文补录8501.lean#L361) · [第 45 条 · 两类引用要求核对](条文补录5201.lean#L222) · [第 46 条 · 何时开始施行](条文补录14201.lean#L496) |
| [郑州市燃气管理条例](原文/郑州市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 3 条 · 地域和事项](条文补录301.lean#L1100) · [第 4 条 · 直接负责事项](条文补录801.lean#L536) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L176) · [第 6 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 7 条 · 规划方案核对](条文补录1401.lean#L351) · [第 8 条 · 办理管理主体](条文补录2201.lean#L415) · [第 9 条 · 条件授权分支核对](条文补录3701.lean#L320) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L885) · [第 11 条 · 两类引用要求核对](条文补录5201.lean#L237) · [第 12 条 · 禁止](行为规范001.lean#L928) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L975) · [第 14 条 · 义务](行为规范001.lean#L932) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [第 16 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 17 条 · 提前量](条文补录101.lean#L518) · [第 18 条 · 义务](行为规范001.lean#L936) · [第 19 条 · 分项义务](条文补录301.lean#L1116) · [第 20 条 · 提前量](条文补录101.lean#L530) · [第 21 条 · 明示必要前提与行为顺序](条文补录23301.lean#L24) · [第 22 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 23 条 · 分项义务](条文补录301.lean#L1136) · [第 24 条 · 行动合法性核对](条文补录2501.lean#L260) · [第 25 条 · 并列行为核对](条文补录2301.lean#L236) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L988) · [第 27 条 · 擅自行为限制](条文补录1301.lean#L1001) · [第 28 条 · 同一记录可选事项核对](条文补录6701.lean#L283) · [第 29 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L318) · [第 30 条 · 工作日数余量](条文补录001.lean#L2510) · [第 31 条 · 期限余量](数值规则.lean#L494) · [第 32 条 · 义务](行为规范001.lean#L940) · [第 33 条 · 办理管理主体](条文补录2201.lean#L428) · [第 34 条 · 禁止行为](条文补录001.lean#L2524) · [第 35 条 · 日数余量](条文补录001.lean#L2546) · [第 36 条 · 同案两步履行核对](条文补录6001.lean#L130) · [第 37 条 · 禁止](行为规范001.lean#L944) · [第 38 条 · 主语或事项与履行记录](条文补录10701.lean#L336) · [第 39 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L336) · [第 40 条 · 义务](行为规范001.lean#L948) · [第 41 条 · 标准规范核对](条文补录1401.lean#L364) · [第 42 条 · 禁止行为](条文补录001.lean#L2561) · [第 43 条 · 前件合读与履行义务](条文补录15301.lean#L605) · [第 44 条 · 可选办理方式](条文补录3101.lean#L166) · [第 45 条 · 前件合读与履行义务](条文补录15301.lean#L623) · [第 46 条 · 任一情形](条文补录001.lean#L2582) · [第 47 条 · 罚款区间](条文补录001.lean#L2605) · [第 48 条 · 处罚条件及认定核对](条文补录13701.lean#L119) · [第 49 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L198) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L676) · [第 51 条 · 分项释义同一对象核对](条文补录9201.lean#L86) · [第 52 条 · 可选行为逐份记录核对](条文补录9101.lean#L282) · [第 53 条 · 何时开始施行](条文补录14201.lean#L510) |
| [郑州市节约用水条例](原文/郑州市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 地域和事项](条文补录301.lean#L1271) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L41) · [第 4 条 · 加强工作](条文补录1701.lean#L298) · [第 5 条 · 机构职责及分工核对](条文补录8401.lean#L26) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L767) · [第 7 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 8 条 · 组织实施主体](条文补录2201.lean#L545) · [第 9 条 · 义务](行为规范001.lean#L1023) · [第 10 条 · 义务](行为规范001.lean#L1027) · [第 11 条 · 备案报送路径与载明机关](条文补录7801.lean#L25) · [第 12 条 · 义务](行为规范001.lean#L1031) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 14 条 · 义务](行为规范001.lean#L1035) · [第 15 条 · 条件义务](条文补录401.lean#L1159) · [第 16 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L102) · [第 17 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L120) · [第 18 条 · 按项核对办理规定](条文补录9301.lean#L250) · [第 19 条 · 办理管理主体](条文补录2201.lean#L558) · [第 20 条 · 义务](行为规范001.lean#L1039) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 22 条 · 分句条件义务](条文补录601.lean#L989) · [第 23 条 · 普遍禁止](条文补录701.lean#L209) · [第 24 条 · 义务](行为规范001.lean#L1043) · [第 25 条 · 分句条件义务](条文补录601.lean#L1002) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L318) · [第 27 条 · 阶段义务](条文补录501.lean#L496) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L1105) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L1118) · [第 30 条 · 条件义务](条文补录401.lean#L1172) · [第 31 条 · 行动优先性核对](条文补录2501.lean#L312) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L1015) · [第 33 条 · 根据实际情况办理](条文补录1801.lean#L168) · [第 34 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L556) · [第 36 条 · 层级履行核对](条文补录4701.lean#L58) · [第 37 条 · 条件义务](条文补录401.lean#L1185) · [第 38 条 · 列举条件择一核对](条文补录4201.lean#L291) · [第 39 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L202) · [第 40 条 · 罚款区间](条文补录002.lean#L140) · [第 41 条 · 罚款区间](条文补录002.lean#L161) · [第 42 条 · 正向行为及其限定核对](条文补录7601.lean#L572) · [第 43 条 · 罚款区间](数值规则.lean#L560) · [第 44 条 · 罚款区间](条文补录002.lean#L176) · [第 45 条 · 单独分句中的选择办理](条文补录16401.lean#L101) · [第 46 条 · 列举行为行政处分核对](条文补录3401.lean#L180) · [第 47 条 · 何时开始施行](条文补录14201.lean#L611) |
| [郑州市规范城市客运行为若干规定](原文/郑州市规范城市客运行为若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e01858153327f0c1c) | 16 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L246) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L389) · [第 3 条 · 须事先办理手续](条文补录1301.lean#L1131) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L1144) · [第 5 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L62) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L597) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L785) · [第 8 条 · 前件合读与选择办理](条文补录15301.lean#L803) · [第 9 条 · 任一情形](条文补录002.lean#L190) · [第 10 条 · 罚款区间](数值规则.lean#L574) · [第 11 条 · 罚款区间](条文补录002.lean#L206) · [第 12 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L266) · [第 13 条 · 依法办理主体核对](条文补录5501.lean#L54) · [第 14 条 · 条件义务](条文补录401.lean#L1198) · [第 15 条 · 参照执行与事项核对](条文补录8501.lean#L403) · [第 16 条 · 何时开始施行](条文补录14201.lean#L625) |
| [郑州市贾鲁河保护条例](原文/郑州市贾鲁河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002) | 53 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L417) · [第 3 条 · 并列原则核对](条文补录1401.lean#L416) · [第 4 条 · 直接负责事项](条文补录801.lean#L596) · [第 5 条 · 直接负责事项](条文补录801.lean#L611) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L221) · [第 7 条 · 义务](行为规范001.lean#L1050) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L208) · [第 9 条 · 与字限定与同案行为核对](条文补录8101.lean#L56) · [第 10 条 · 办理程度核对](条文补录2501.lean#L325) · [第 11 条 · 义务](行为规范001.lean#L1054) · [第 12 条 · 义务](行为规范001.lean#L1058) · [第 13 条 · 义务](行为规范001.lean#L1062) · [第 14 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L240) · [第 15 条 · 义务](行为规范001.lean#L1066) · [第 16 条 · 阶段义务](条文补录501.lean#L509) · [第 17 条 · 义务](行为规范001.lean#L1070) · [第 18 条 · 适用语境与履行义务](条文补录14601.lean#L11) · [第 19 条 · 行动合法性核对](条文补录2501.lean#L338) · [第 20 条 · 分项义务](条文补录301.lean#L1287) · [第 21 条 · 加强工作力度核对](条文补录2801.lean#L221) · [第 22 条 · 办理程度核对](条文补录2501.lean#L351) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 24 条 · 擅自行为限制](条文补录14818.lean#L26) · [第 25 条 · 及时办理](条文补录1201.lean#L585) · [第 26 条 · 办理程度核对](条文补录2501.lean#L364) · [第 27 条 · 会同分工核对](条文补录4401.lean#L12) · [第 28 条 · 制定编制主体](条文补录2201.lean#L571) · [第 29 条 · 分项禁止](条文补录301.lean#L1308) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L1157) · [第 31 条 · 义务](行为规范001.lean#L1074) · [第 32 条 · 义务](行为规范001.lean#L1078) · [第 33 条 · 义务](行为规范001.lean#L1082) · [第 34 条 · 组织活动](条文补录1701.lean#L311) · [第 35 条 · 加强工作](条文补录1701.lean#L324) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L821) · [第 37 条 · 选项和禁令分句分别核对](条文补录10301.lean#L172) · [第 38 条 · 根据实际情况办理](条文补录1801.lean#L194) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L588) · [第 40 条 · 并列两项任务](条文补录1101.lean#L507) · [第 41 条 · 并列两项任务](条文补录1101.lean#L520) · [第 42 条 · 义务](行为规范001.lean#L1086) · [第 43 条 · 应为事项正反记录核对](条文补录9701.lean#L392) · [第 44 条 · 制定文件](条文补录1601.lean#L610) · [第 45 条 · 义务](行为规范001.lean#L1090) · [第 46 条 · 鼓励事项](条文补录1501.lean#L362) · [第 47 条 · 加强工作](条文补录1701.lean#L337) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 49 条 · 法律法规转致](条文补录1001.lean#L728) · [第 50 条 · 罚款区间](数值规则.lean#L587) · [第 51 条 · 罚款区间](条文补录002.lean#L222) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L741) · [第 53 条 · 何时开始施行](条文补录14201.lean#L639) |
