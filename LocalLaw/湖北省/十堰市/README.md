# 十堰市地方性法规

[返回湖北省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 13 件**　共归档 13 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 549 / 549 个可计条号，其中 536 条涉及具体规则，另有 13 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [十堰市中心城区山体保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e36087c7166)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第五条　山体保护实行政府行政首长负责制、生态环境损害问责制和执法过错责任追究制。

[第 5 条 · 山体保护的责任制度 · 查看 Lean 形式化](十堰市中心城区山体保护条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 山体保护的责任制度。山体保护同时实行政府行政首长负责、生态环境损害问责和执法过错责任追究三项制度 -/
def mountainAccountability (administrativeHead ecologicalDamage enforcementFault : Bool) : Bool :=
  administrativeHead && ecologicalDamage && enforcementFault

theorem mountainAccountabilityRequiresEnforcementFault (administrativeHead ecologicalDamage : Bool) :
    mountainAccountability administrativeHead ecologicalDamage false = false := by
  simp [mountainAccountability]

example : mountainAccountability true true true = true := by decide
example : mountainAccountability true false true = false := by decide
```

</details>

> 第二十条　一级保护山体为禁建区，其范围内除允许依法依规建设消防、能源、通信、气象、地震监测和生态游步道等公共基础设施以外，禁止其他建设行为。
> 二级保护山体为限建区，其范围内除允许依法依规建设前款规定的设施外，可以适度建设对社会开放的游园及配套服务设施，禁止其他建设行为。

[第 20 条 · 一级、二级保护山体建设限制 · 查看 Lean 形式化](十堰市中心城区山体保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一级、二级保护山体建设限制。依法依规建设公共基础设施属于两级例外，二级还可适度建设开放游园及配套设施 -/
def withinConstructionException
    (levelTwo lawfulPublicInfrastructure moderatePublicGarden : Bool) : Bool :=
  lawfulPublicInfrastructure || (levelTwo && moderatePublicGarden)

theorem public_garden_exception_level_two (levelTwo : Bool) :
    withinConstructionException levelTwo false true = levelTwo := by
  cases levelTwo <;> rfl

example : withinConstructionException true false true = true := rfl
example : withinConstructionException false false true = false := rfl
```

</details>

> 第二十四条　根据国土空间规划和山体保护规划，实施山体保护范围内的天然林、公益林、退耕还林、野生动植物保护、森林病虫害防治等生态保护工程，做好造林绿化、封山育林、防火护林、林相改造等工作，提高山体森林覆盖率，保护生物多样性。

[第 24 条 · 按规划实施生态保护工程和做好林业工作 · 查看 Lean 形式化](十堰市中心城区山体保护条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按规划实施生态保护工程和做好林业工作。山体保护范围内按国土空间规划和山体保护规划实施生态保护工程，并做好造林绿化等工作，以提高森林覆盖率、保护生物多样性 -/
def plannedMountainEcologicalProject
    (inProtectedArea followsSpatialPlan followsMountainPlan : Bool) : Bool :=
  inProtectedArea && followsSpatialPlan && followsMountainPlan

theorem mountainProjectNeedsBothPlans (inProtectedArea followsSpatialPlan : Bool) :
    plannedMountainEcologicalProject inProtectedArea followsSpatialPlan false = false := by
  simp [plannedMountainEcologicalProject]

example : plannedMountainEcologicalProject true true true = true := by decide
example : plannedMountainEcologicalProject true false true = false := by decide
```

</details>

> 第二十八条　山体修复治理应当与项目主体建设同步规划、同步设计、同步实施、同步验收，未验收或者验收不合格的，相关部门不得办理建设项目竣工验收备案手续。

[第 28 条 · 竣工验收备案 · 查看 Lean 形式化](十堰市中心城区山体保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 竣工验收备案。山体修复治理未验收或验收不合格时不得办理竣工验收备案 -/
def restorationBarsFiling (inspected passed : Bool) : Bool :=
  !inspected || !passed

theorem failed_inspection_bars_filing :
    restorationBarsFiling true false = true := rfl

example : restorationBarsFiling false false = true := rfl
example : restorationBarsFiling true true = false := rfl
```

</details>

### [十堰市住宅小区物业服务与管理条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3)

索引公布日 2025-12-08，施行日 2026-03-01。

> 第七条　建立健全社区（村）党组织领导下的居（村）民委员会、业主委员会、物业服务人等共同参与的物业管理协调联动机制，推动在业主委员会、物业服务人中设立党组织。

[第 7 条 · 协调联动机制主体 · 查看 Lean 形式化](十堰市住宅小区物业服务与管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 协调联动机制主体。社区（村）党组织领导居（村）民委员会、业主委员会和物业服务人等共同参与的机制。 -/
def coordinationComplete (partyLead residents owners provider : Bool) : Bool :=
  partyLead && residents && owners && provider

theorem coordinationRequiresProvider (provider : Bool) :
    coordinationComplete true true true provider = true ↔ provider = true := by
  cases provider <;> decide

example : coordinationComplete true true true true = true := by decide
example : coordinationComplete true true true false = false := by decide
```

</details>

> 第二十二条　前期物业服务人应当在业主大会成立之日起十日内，向业主委员会移交物业承接查验档案；三十日内，移交物业区域的基本资料、公共收益和业主委员会办公用房，报告共用部位、共用设施设备的使用、经营和收益情况。

[第 22 条 · 自业主大会成立日起的两项期限 · 查看 Lean 形式化](十堰市住宅小区物业服务与管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自业主大会成立日起的两项期限。前期物业服务人十日内移交承接查验档案，三十日内移交基本资料等并报告相关情况。 -/
def handoverTimely (archiveElapsed otherElapsed : Nat) : Bool :=
  decide (archiveElapsed ≤ 10) && decide (otherElapsed ≤ 30)

theorem tenthDayArchiveLeavesThirtyDayDeadline (elapsed : Nat) :
    handoverTimely 10 elapsed = true ↔ elapsed ≤ 30 := by
  simp [handoverTimely]

example : handoverTimely 10 30 = true := by decide
example : handoverTimely 11 30 = false := by decide
```

</details>

> 第三十二条　物业服务人应当按照物业服务合同的约定提供物业服务，并遵守下列规定：
> （一）在业主、物业使用人使用物业前，将物业的共用部位、共用设施设备使用方法、维护要求、注意事项等书面告知业主、物业使用人；
> （二）落实安防人员、设施及安保措施，安装高空抛物监控设备，确保安防监控设施正常运转；
> （三）维护物业区域环境卫生，引导业主进行垃圾分类处理；
> （四）定期对物业共用部位、共用设施设备进行养护，按照有关规范组织维修；
> （五）做好物业维修、养护、更新及其费用收支的各项记录，妥善保管物业档案资料和有关财务账册，建立物业服务信息平台，为业主提供免费查询服务；
> （六）实行二十四小时值班制，建立和完善物业服务应急预案，及时处理物业服务中的突发事件；
> （七）听取业主委员会、业主、物业使用人的意见，定期调查物业服务的满意度；
> （八）在物业区域内显著位置公布物业服务信息，及时答复业主对物业服务情况提出的询问；
> （九）为业主接收邮件、快递、配送，安装充电设施等提供便利；
> （十）法律法规的其他规定。

[第 32 条 · 投入使用前的书面告知 · 查看 Lean 形式化](十堰市住宅小区物业服务与管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投入使用前的书面告知。物业服务人应在业主或物业使用人使用前书面告知共用部位和设施设备的相关事项。 -/
def priorNoticeCompliance (propertyUseBegins writtenNoticeGivenBeforeUse : Bool) : Bool :=
  !propertyUseBegins || writtenNoticeGivenBeforeUse

theorem priorNoticeComplianceRequiresWrittennoticegivenbeforeuse (writtenNoticeGivenBeforeUse : Bool) :
    priorNoticeCompliance true writtenNoticeGivenBeforeUse = true ↔ writtenNoticeGivenBeforeUse = true := by
  cases writtenNoticeGivenBeforeUse <;> decide

example : priorNoticeCompliance true true = true := by decide
example : priorNoticeCompliance true false = false := by decide
```

</details>

> 第六十条　本条例自2026年3月1日起施行。

[第 60 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260301 day

theorem boundary : ¬ started 20260228 ∧ started 20260301 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [十堰市农业面源污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第十六条　对染疫畜禽以及染疫畜禽排泄物、染疫畜禽产品、病死或者死因不明的畜禽尸体等病害畜禽养殖废弃物，应当按照有关法律法规和农业农村部的规定，进行无害化处理，不得随意处置。

[第 16 条 · 病害畜禽养殖废弃物不得随意处置 · 查看 Lean 形式化](十堰市农业面源污染防治条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 病害畜禽养殖废弃物不得随意处置。对已判定属于条文所列病害畜禽养殖废弃物的对象，禁止随意处置 -/
def forbiddenWasteDisposal (coveredWaste arbitraryDisposal : Bool) : Bool :=
  coveredWaste && arbitraryDisposal

theorem coveredWasteArbitraryDisposalForbidden :
    forbiddenWasteDisposal true true = true := by decide

example : forbiddenWasteDisposal true true = true := by decide
example : forbiddenWasteDisposal true false = false := by decide
```

</details>

> 第十八条　水产养殖者应当严格按照国家和湖北省有关规定，科学合理投饵、使用药物，依法规范使用抗生素等药品，禁止在渔用饲料中添加激素类药品和国家规定的其他禁用药品。
> 鼓励和支持陆基设施渔业等标准化水产养殖技术和绿色健康养殖模式，强化农业生态环境保护。

[第 18 条 · 第二款 · 查看 Lean 形式化](十堰市农业面源污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。鼓励和支持标准化水产养殖技术和绿色健康养殖模式。 -/
def qualifiesForEncouragement (standardTechnology greenModel : Bool) : Bool :=
  standardTechnology || greenModel

theorem greenModelQualifies (standardTechnology : Bool) :
    qualifiesForEncouragement standardTechnology true = true := by
  simp [qualifiesForEncouragement]

example : qualifiesForEncouragement false true = true := by decide
example : qualifiesForEncouragement false false = false := by decide
```

</details>

> 第三十七条　本条例中下列用语的含义是：
> （一）农业面源污染，是指由于肥料、农药、农膜等农业投入品不合理使用，以及畜禽水产养殖废弃物、农作物秸秆等处理不及时或者不当，对水体、土壤和空气及农产品造成的污染。
> 农业面源污染的主要来源包括肥料、农药及包装废弃物、农膜、食用菌废弃物、畜禽养殖废弃物、水产养殖尾水、农村生活污水与生活垃圾等。
> （二）农业投入品，是指农药、兽药、化肥、饲料、饲料添加剂、农用薄膜和农业生产经营活动中使用的其他物质。
> （三）畜禽养殖场，是指养殖规模年存栏生猪五百头以上的，或者折算为同等养殖量的其他畜禽的集中饲养场所。
> 畜禽养殖专业户，是指养殖规模年存栏生猪五十头以上不足五百头的，或者折算为同等养殖量的其他畜禽的单位或者个人。
> 畜禽养殖散户，是指养殖规模年存栏生猪十头以上不足五十头的，或者折算为同等养殖量的其他畜禽的单位或者个人。
> 其他畜禽养殖量折算标准按照国家和湖北省有关规定执行。

[第 37 条 · 第三项养殖规模 · 查看 Lean 形式化](十堰市农业面源污染防治条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项养殖规模。年存栏生猪或等量折算存栏数量适用散户和专业户规模分界。 -/
def householdScale (heads : Nat) : Bool :=
  decide (10 ≤ heads ∧ heads < 50)

def professionalScale (heads : Nat) : Bool :=
  decide (50 ≤ heads ∧ heads < 500)

theorem fiftySeparatesScales :
    householdScale 50 = false ∧ professionalScale 50 = true := by decide

example : householdScale 49 = true := by decide
example : professionalScale 500 = false := by decide
```

</details>

### [十堰市恐龙地质遗迹保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e34a72a7131)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第一条　为了加强恐龙地质遗迹保护，促进科学研究、合理利用，根据《中华人民共和国生态环境法典》、《古生物化石保护条例》、《中华人民共和国自然保护区条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](十堰市恐龙地质遗迹保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。保护、科研、合理利用为并列的立法目的。 -/
def purposeComplete (protection research rationalUse : Bool) : Bool :=
  protection && research && rationalUse

theorem purposeIncludesRationalUse (use : Bool) :
    purposeComplete true true use = true ↔ use = true := by
  cases use <;> decide

example : purposeComplete true true true = true := by decide
example : purposeComplete true true false = false := by decide
```

</details>

> 第九条　市自然资源主管部门负责组织成立十堰市恐龙地质遗迹保护专家委员会，专家委员会主要承担以下工作：
> （一）提出制定恐龙地质遗迹保护的规划、利用、管理等方针政策的意见建议；
> （二）提供专业技术指导；
> （三）为恐龙化石自然保护区、涉及恐龙地质遗迹的地质公园和博物馆等建设和管理提供咨询服务；
> （四）参与推广恐龙地质遗迹保护、管理适用的先进技术，开展专业培训，普及科学知识；
> （五）对新发现的恐龙地质遗迹进行初步评估；
> （六）协助建立重点保护的恐龙化石档案和数据库；
> （七）其他需要承担的工作。
> 专家委员会应当接受国家、省级古生物化石专家委员会的专业指导。

[第 9 条 · 专家委员会组建 · 查看 Lean 形式化](十堰市恐龙地质遗迹保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专家委员会组建。市自然资源主管部门负责组织成立专家委员会。 -/
def formationCompliance (formation organizedByMunicipalNaturalResources : Bool) : Bool :=
  !formation || organizedByMunicipalNaturalResources

theorem formationComplianceRequiresOrganizedbymunicipalnaturalresources (organizedByMunicipalNaturalResources : Bool) :
    formationCompliance true organizedByMunicipalNaturalResources = true ↔ organizedByMunicipalNaturalResources = true := by
  cases organizedByMunicipalNaturalResources <;> decide

example : formationCompliance true true = true := by decide
example : formationCompliance true false = false := by decide
```

</details>

> 第十八条　在恐龙地质遗迹富集的自然保护区设立的管理机构，负责保护区内恐龙地质遗迹的具体管理和保护工作。

[第 18 条 · 保护区管理机构职责 · 查看 Lean 形式化](十堰市恐龙地质遗迹保护条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区管理机构职责。富集遗迹的自然保护区所设管理机构负责区内具体管理和保护。 -/
def reserveDutyCompliance (designatedReserveManager managesAndProtectsRelics : Bool) : Bool :=
  !designatedReserveManager || managesAndProtectsRelics

theorem reserveDutyComplianceRequiresManagesandprotectsrelics (managesAndProtectsRelics : Bool) :
    reserveDutyCompliance true managesAndProtectsRelics = true ↔ managesAndProtectsRelics = true := by
  cases managesAndProtectsRelics <;> decide

example : reserveDutyCompliance true true = true := by decide
example : reserveDutyCompliance true false = false := by decide
```

</details>

> 第二十二条　建立日常巡查制度，加强对保护区的管理和保护。

[第 22 条 · 日常巡查制度 · 查看 Lean 形式化](十堰市恐龙地质遗迹保护条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 日常巡查制度。保护区管理和保护应建立日常巡查制度。 -/
def patrolSystemCompliance (protectedArea patrolSystemEstablished : Bool) : Bool :=
  !protectedArea || patrolSystemEstablished

theorem patrolSystemComplianceRequiresPatrolsystemestablished (patrolSystemEstablished : Bool) :
    patrolSystemCompliance true patrolSystemEstablished = true ↔ patrolSystemEstablished = true := by
  cases patrolSystemEstablished <;> decide

example : patrolSystemCompliance true true = true := by decide
example : patrolSystemCompliance true false = false := by decide
```

</details>

### [十堰市户外广告和招牌设置管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第十九条　因国土空间规划调整、重大项目建设或者公共利益需要拆除设置期限未满的大型户外广告，给设置人造成直接经济损失的，依法给予补偿。

[第 19 条 · 补偿触发条件 · 查看 Lean 形式化](十堰市户外广告和招牌设置管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 补偿触发条件。因列明事由拆除未到期大型户外广告且造成设置人直接经济损失的，依法补偿。 -/
def compensationTriggered
    (listedReason removed large unexpired directLoss : Bool) : Bool :=
  listedReason && removed && large && unexpired && directLoss

theorem directLossRequired (listedReason removed large unexpired : Bool) :
    compensationTriggered listedReason removed large unexpired false = false := by
  simp [compensationTriggered]

example : compensationTriggered true true true true true = true := by decide
example : compensationTriggered true true true false true = false := by decide
```

</details>

> 第二十七条　禁止在人口集中地区和其他依法需要特殊保护的区域内，从事露天喷漆、喷砂、制作玻璃钢以及其他散发有毒有害烟尘、恶臭气体的户外广告和招牌的作业。

[第 27 条 · 区域与作业类型 · 查看 Lean 形式化](十堰市户外广告和招牌设置管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域与作业类型。在人口集中地区或其他依法需特殊保护区域，禁止从事条文明列或有相应排放的作业。 -/
def workProhibited (populated speciallyProtected listedWork : Bool) : Bool :=
  (populated || speciallyProtected) && listedWork

theorem populationAreaTriggersBan (speciallyProtected : Bool) :
    workProhibited true speciallyProtected true = true := by
  simp [workProhibited]

example : workProhibited false true true = true := by decide
example : workProhibited false false true = false := by decide
```

</details>

> 第三十七条　按照本条例第三十六条规定应当由设置人改正或者自行拆除而逾期未履行的，由作出行政决定的相关部门依法申请人民法院强制执行；其中，户外广告和招牌涉及违法建设或者不符合城市容貌标准、环境卫生标准的，可以由城市管理执法主管部门依法强制拆除。

[第 37 条 · 法院强制执行申请 · 查看 Lean 形式化](十堰市户外广告和招牌设置管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法院强制执行申请。依第三十六条负有改正或自行拆除义务且逾期未履行的，由作出行政决定的部门依法申请法院强制执行。 -/
def courtApplicationTriggered (duty overdue performed : Bool) : Bool :=
  duty && overdue && !performed

theorem performancePrecludesApplication (duty overdue : Bool) :
    courtApplicationTriggered duty overdue true = false := by
  simp [courtApplicationTriggered]

example : courtApplicationTriggered true true false = true := by decide
example : courtApplicationTriggered true false false = false := by decide
```

</details>

### [十堰市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第二十条　网络运营者应当依法办网，传播健康信息、维护网络安全，加强对网络用户发布、传播信息的管理，发现违反法律法规的，应当立即停止传输，保存相关记录并向网信部门或者有关主管部门报告。
> 网络使用者应当文明上网，不利用网络编造、散布虚假信息，不传播低俗淫秽暴力信息，不煽动种族、民族、性别、地域歧视，不侵犯他人名誉、隐私等合法权益，不从事违背公序良俗、扰乱公共秩序的活动。

[第 20 条 · 第一款发现违法信息后的处置及第二款网络使用行为禁止 · 查看 Lean 形式化](十堰市文明行为促进条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款发现违法信息后的处置及第二款网络使用行为禁止。网络运营者发现信息违反法律法规后，须立即停止传输、保存相关记录并向网信部门或有关主管部门报告。网络使用者不得实施第二款所列行为，以下类别均已按条文判断 -/
def unlawfulInformationResponse
    (foundUnlawful immediateStop preservedRecords reportedToCyberspace
      reportedToOtherCompetentAuthority : Bool) : Bool :=
  !foundUnlawful ||
    (immediateStop && preservedRecords && (reportedToCyberspace || reportedToOtherCompetentAuthority))

theorem eitherCompetentAuthoritySatisfiesReporting :
    unlawfulInformationResponse true true true true false = true ∧
    unlawfulInformationResponse true true true false true = true := by decide

example : unlawfulInformationResponse true true true false true = true := by decide
example : unlawfulInformationResponse true true true false false = false := by decide

def forbiddenOnlineUserConduct
    (fabricatesOrSpreadsFalseInformation spreadsVulgarObsceneOrViolentInformation
      incitesListedDiscrimination infringesLegitimateRights
      actsAgainstPublicOrderOrGoodMorals : Bool) : Bool :=
  fabricatesOrSpreadsFalseInformation || spreadsVulgarObsceneOrViolentInformation ||
    incitesListedDiscrimination || infringesLegitimateRights || actsAgainstPublicOrderOrGoodMorals

theorem rightsInfringementIsForbiddenOnline
    (falseInformation prohibitedContent discrimination publicOrderConduct : Bool) :
    forbiddenOnlineUserConduct falseInformation prohibitedContent discrimination true
      publicOrderConduct = true := by
  simp [forbiddenOnlineUserConduct]

example : forbiddenOnlineUserConduct false false true false false = true := by decide
example : forbiddenOnlineUserConduct false false false false false = false := by decide
```

</details>

> 第二十三条　单位、个人进行房屋室内装饰装修应当文明施工，遵守物业服务人或者居（村）民委员会限制作业时间的具体规定，并采取有效措施减轻、避免对周围居民造成环境噪声污染。

[第 23 条 · 室内装修 · 查看 Lean 形式化](十堰市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 室内装修。遵守限制作业时间并有效降噪 -/
def renovationMeetsRequirements (observesHours mitigatesNoise : Bool) : Bool :=
  observesHours && mitigatesNoise

theorem hours_alone_insufficient :
    renovationMeetsRequirements true false = false := rfl

example : renovationMeetsRequirements true true = true := rfl
example : renovationMeetsRequirements false true = false := rfl
```

</details>

> 第二十七条　鼓励无偿献血、捐献造血干细胞和人体器官（组织）、遗体，对表现突出的依法给予表彰和奖励。
> 献血者和捐献者及其配偶、父母、子女在临床用血、造血干细胞使用和人体器官（组织）移植等方面，同等情况下依法获得优先、优惠待遇。

[第 27 条 · 第一款捐献的鼓励和表彰奖励 · 查看 Lean 形式化](十堰市文明行为促进条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款捐献的鼓励和表彰奖励。鼓励无偿献血、捐献造血干细胞和人体器官（组织）、遗体，对表现突出的依法给予表彰和奖励 -/
inductive EncouragedDonation where
  | unpaidBlood
  | hematopoieticStemCells
  | organsOrTissues
  | body

def donationRecognition
    (_donation : EncouragedDonation) (outstanding lawfulRecognition : Bool) : Bool :=
  outstanding && lawfulRecognition

theorem outstandingCoveredDonationRecognized (donation : EncouragedDonation) :
    donationRecognition donation true true = true := by rfl

example : donationRecognition .unpaidBlood true true = true := by decide
example : donationRecognition .body false true = false := by decide
```

</details>

> 第四十三条　因违反本条例规定应当受到罚款处罚，违法行为人自愿参加相关社会服务的，作出处罚决定的行政执法部门根据违法行为人完成社会服务的情况，可以依法从轻、减轻或者免除罚款处罚。违法行为轻微并及时纠正，没有造成危害后果的，不予行政处罚。多次违反本条例规定实施不文明行为或者拒不改正的，有关行政执法部门可以从重处罚。

[第 43 条 · 轻微违法不予行政处罚 · 查看 Lean 形式化](十堰市文明行为促进条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 轻微违法不予行政处罚。轻微且及时纠正且没有危害后果时适用本款不予处罚规则 -/
def minorViolationExemption (minor promptlyCorrected causedHarm : Bool) : Bool :=
  minor && promptlyCorrected && !causedHarm

theorem late_correction_excludes_exemption (minor causedHarm : Bool) :
    minorViolationExemption minor false causedHarm = false := by
  cases minor <;> rfl

example : minorViolationExemption true true false = true := rfl
example : minorViolationExemption true true true = false := rfl
```

</details>

### [十堰市武当山古建筑群保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ccc156ff3)

索引公布日 2017-08-11，施行日 2017-09-15。

> 第三条　本条例所称的武当山古建筑群，包括太和宫、紫霄宫、五龙宫等六十六处全国重点文物保护单位的武当山古建筑及建筑遗址。

[第 3 条 · 列举的三处古建筑 · 查看 Lean 形式化](十堰市武当山古建筑群保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举的三处古建筑。太和宫、紫霄宫、五龙宫属于武当山古建筑群。 -/
inductive Site where
  | taihe | zixiao | wulong | other
  deriving DecidableEq

def ancientGroupMember (site : Site) (otherwiseDesignated : Bool) : Bool :=
  match site with
  | .taihe | .zixiao | .wulong => true
  | .other => otherwiseDesignated

theorem namedPalacesIncluded (flag : Bool) :
    ancientGroupMember .taihe flag = true ∧
    ancientGroupMember .zixiao flag = true ∧
    ancientGroupMember .wulong flag = true := by
  cases flag <;> decide

example : ancientGroupMember .wulong false = true := by decide
example : ancientGroupMember .other false = false := by decide
```

</details>

> 第五条　武当山古建筑群的保护区域，分为保护范围和建设控制地带。
> 各处武当山古建筑及建筑遗址保护范围和建设控制地带的四至边界，以湖北省人民政府批准公布的范围为准。

[第 5 条 · 法定区域的边界依据 · 查看 Lean 形式化](十堰市武当山古建筑群保护条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法定区域的边界依据。保护范围和建设控制地带的边界以省政府批准公布的范围为准。 -/
def boundaryCompliance (statutoryZoneBoundary provinciallyApprovedAndPublished : Bool) : Bool :=
  !statutoryZoneBoundary || provinciallyApprovedAndPublished

theorem boundaryComplianceRequiresProvinciallyapprovedandpublished (provinciallyApprovedAndPublished : Bool) :
    boundaryCompliance true provinciallyApprovedAndPublished = true ↔ provinciallyApprovedAndPublished = true := by
  cases provinciallyApprovedAndPublished <;> decide

example : boundaryCompliance true true = true := by decide
example : boundaryCompliance true false = false := by decide
```

</details>

> 第十四条　在武当山古建筑群保护范围内，不得进行工程建设或者爆破、钻探、挖掘等作业。
> 因特殊情况需要，在武当山古建筑群保护范围内建设与古建筑群有关的建筑物、构筑物或者进行爆破、钻探、挖掘等作业的，必须依法报请批准,
> 并保证古建筑的安全。

[第 14 条 · 特殊情形建设的报批 · 查看 Lean 形式化](十堰市武当山古建筑群保护条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特殊情形建设的报批。保护范围内特殊情形下建设与古建筑群有关的建筑物或构筑物，必须依法报批。 -/
def specialConstructionApproval (specialRelatedConstruction lawfullyApproved : Bool) : Bool :=
  !specialRelatedConstruction || lawfullyApproved

theorem specialConstructionApprovalRequiresLawfullyapproved (lawfullyApproved : Bool) :
    specialConstructionApproval true lawfullyApproved = true ↔ lawfullyApproved = true := by
  cases lawfullyApproved <;> decide

example : specialConstructionApproval true true = true := by decide
example : specialConstructionApproval true false = false := by decide
```

</details>

> 第十九条　武当山古建筑群管理使用单位应当对其所管理使用的古建筑及附属文物采取下列保护措施：
> （一）制定并实施保护管理工作制度；
> （二）按照国家有关规定配备防火、防盗、防自然损坏的设施；
> （三）其法定代表人离任时按照古建筑附属文物档案移交文物，不得将文物赠与、出租或者出售给其他单位、个人；
> （四）开展白蚁、蜂类等危及木质建筑安全的有害生物防治和石质建筑材料风化防治工作；
> （五）对参观游览场所的重要文物、重要构件及易磨损木质地面等设置保护性设施；
> （六）维护职责范围内的治安秩序、消防安全、环境卫生等；
> （七）管理教育工作人员和游客，增强文物保护意识；
> （八）其他应当采取的文物保护措施。

[第 19 条 · 法定代表人离任移交 · 查看 Lean 形式化](十堰市武当山古建筑群保护条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法定代表人离任移交。法定代表人离任时，管理使用单位应按古建筑附属文物档案移交文物。 -/
def artifactHandoverCompliance (representativeLeaves artifactsHandedOverPerFile : Bool) : Bool :=
  !representativeLeaves || artifactsHandedOverPerFile

theorem artifactHandoverComplianceRequiresArtifactshandedoverperfile (artifactsHandedOverPerFile : Bool) :
    artifactHandoverCompliance true artifactsHandedOverPerFile = true ↔ artifactsHandedOverPerFile = true := by
  cases artifactsHandedOverPerFile <;> decide

example : artifactHandoverCompliance true true = true := by decide
example : artifactHandoverCompliance true false = false := by decide
```

</details>

### [十堰市燃气安全管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70)

索引公布日 2024-12-17，施行日 2025-03-01。

> 第二条　本条例适用于本市行政区域内燃气的规划、建设、经营、使用、设施保护、事故预防与处置等方面的安全管理活动。
> 天然气、液化石油气的生产和进口，城市门站以前的长距离天然气管道输送，燃气作为工业生产原料的使用，沼气、秸秆气的生产和使用，不适用本条例。
> 本条例所称燃气，是指作为燃料使用并符合一定要求的气体燃料，包括天然气和液化石油气等。

[第 2 条 · 地域与工业原料例外 · 查看 Lean 形式化](十堰市燃气安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域与工业原料例外。市域内燃气管理原则上适用；工业生产原料使用排除。 -/
def scopeForActivity (inCity coveredActivity industrialFeedstock : Bool) : Bool :=
  inCity && coveredActivity && !industrialFeedstock

theorem industrialFeedstockExcluded (coveredActivity : Bool) :
    scopeForActivity true coveredActivity true = false := by
  cases coveredActivity <;> decide

example : scopeForActivity true true false = true := by decide
example : scopeForActivity true true true = false := by decide
```

</details>

> 第五条　市城市管理执法主管部门是本市的燃气主管部门，负责全市燃气安全管理工作。县（市、区）人民政府确定的燃气主管部门负责本行政区域内的燃气安全管理工作。
> 发展和改革、教育、公安、民政、自然资源和城乡建设、住房和城市更新、交通运输、商务、文化和旅游、应急管理、市场监督管理、消防救援等相关部门，按照有关法律、法规规定以及各级安全生产委员会依照法定程序确定的职责做好燃气安全管理相关工作。

[第 5 条 · 市级主管机关 · 查看 Lean 形式化](十堰市燃气安全管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级主管机关。市城市管理执法主管部门为市燃气主管部门。 -/
def municipalAssignment (municipalMatter assignedToUrbanManagement : Bool) : Bool :=
  !municipalMatter || assignedToUrbanManagement

theorem municipalAssignmentRequiresAssignedtourbanmanagement (assignedToUrbanManagement : Bool) :
    municipalAssignment true assignedToUrbanManagement = true ↔ assignedToUrbanManagement = true := by
  cases assignedToUrbanManagement <;> decide

example : municipalAssignment true true = true := by decide
example : municipalAssignment true false = false := by decide
```

</details>

> 第十五条　在燃气设施保护范围内，禁止从事下列危及燃气设施安全的活动：
> （一）建设占压地下燃气管线的建筑物、构筑物或者其他设施；
> （二）进行爆破、取土等作业或者动用明火；
> （三）倾倒、排放腐蚀性物质；
> （四）放置易燃易爆危险物品或者种植深根植物；
> （五）其他危及燃气设施安全的活动。

[第 15 条 · 保护范围内的建设用地约束 · 查看 Lean 形式化](十堰市燃气安全管理条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内的建设用地约束。燃气设施保护范围内禁止建设占压地下燃气管线的建筑物、构筑物或其他设施。 -/
def constructionProhibited (withinProtectedArea constructionEncroaches : Bool) : Bool :=
  withinProtectedArea && constructionEncroaches

theorem encroachmentInProtectedAreaIsProhibited (withinProtectedArea : Bool) :
    constructionProhibited withinProtectedArea true = true ↔ withinProtectedArea = true := by
  cases withinProtectedArea <;> decide

example : constructionProhibited true true = true := by decide
example : constructionProhibited true false = false := by decide
```

</details>

> 第二十二条　管道燃气经营者对其供气范围内的市政燃气设施、建筑区划内业主专有部分以外的燃气设施，承担运行、维护和更新改造的责任。
> 非居民用户的燃气设施，由管道燃气经营者按照供用气合同的约定承担相应的管理责任；居民用户的户内燃气设施，由管道燃气经营者和用户按照湖北省和市人民政府燃气主管部门的规定承担运行、维护和更新改造等责任。

[第 22 条 · 非居民用户燃气设施的合同责任 · 查看 Lean 形式化](十堰市燃气安全管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非居民用户燃气设施的合同责任。经营者按供用气合同约定承担非居民用户设施管理责任。 -/
def nonresidentialDutyCompliance (nonresidentialFacility operatorFulfillsContractDuty : Bool) : Bool :=
  !nonresidentialFacility || operatorFulfillsContractDuty

theorem nonresidentialDutyComplianceRequiresOperatorfulfillscontractduty (operatorFulfillsContractDuty : Bool) :
    nonresidentialDutyCompliance true operatorFulfillsContractDuty = true ↔ operatorFulfillsContractDuty = true := by
  cases operatorFulfillsContractDuty <;> decide

example : nonresidentialDutyCompliance true true = true := by decide
example : nonresidentialDutyCompliance true false = false := by decide
```

</details>

> 第二十六条　瓶装燃气实行统一配送。用户向瓶装燃气经营者预约订气，瓶装燃气经营者指派送气服务人员在约定时限内直接配送入户，用户不得自提气瓶。送气服务人员每次配送气瓶，应当对瓶体、阀门、软管等开展安全检查，并当场检验燃气系统连接的气密性，将配送、安检的相关情况上传信息化管理系统。
> 配送燃气气瓶的车辆应当符合危险货物安全运输要求、设置统一的燃气经营者标识、配备充足的安全设施，装载气瓶的数量不得超过安全要求。配送的车辆标准、配送范围、经营方式等按照国家法律、法规以及本市相关规定执行。
> 瓶装燃气经营者应当加强对气瓶配送车辆的安全管理和送气服务人员的培训，承担相应的安全责任。

[第 26 条 · 预约配送及交付方式 · 查看 Lean 形式化](十堰市燃气安全管理条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预约配送及交付方式。经营者在约定时限内直接配送入户，用户不得自提。 -/
def deliveryCompliant (onTime homeDelivery selfPickup : Bool) : Bool :=
  onTime && homeDelivery && !selfPickup

theorem onTimeDeliveryRequiresHomeService (homeDelivery selfPickup : Bool) :
    deliveryCompliant true homeDelivery selfPickup = true ↔
      homeDelivery = true ∧ selfPickup = false := by
  cases homeDelivery <;> cases selfPickup <;> decide

example : deliveryCompliant true true false = true := by decide
example : deliveryCompliant true false true = false := by decide
```

</details>

> 第三十三条　使用燃气的企业、单位应当将燃气安全纳入本企业、单位的安全生产管理工作目标，制定安全用气操作规程，加强对操作维护人员燃气安全知识和操作技能的培训。

[第 33 条 · 安全生产管理目标 · 查看 Lean 形式化](十堰市燃气安全管理条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 安全生产管理目标。使用燃气的企业、单位须将燃气安全纳入安全生产管理工作目标。 -/
def managementGoalCompliance (enterpriseUsesGas gasIncludedInGoals : Bool) : Bool :=
  !enterpriseUsesGas || gasIncludedInGoals

theorem managementGoalComplianceRequiresGasincludedingoals (gasIncludedInGoals : Bool) :
    managementGoalCompliance true gasIncludedInGoals = true ↔ gasIncludedInGoals = true := by
  cases gasIncludedInGoals <;> decide

example : managementGoalCompliance true true = true := by decide
example : managementGoalCompliance true false = false := by decide
```

</details>

> 第四十条　市、县（市、区）人民政府应当组织燃气主管部门以及其他有关部门，每年至少进行一次燃气安全专项检查。
> 市、县（市、区）燃气主管部门和相关部门应当建立燃气安全隐患排查制度，加强对燃气安全工作的监督检查，发现问题及时督促整改。对公众聚集场所使用燃气的应当实施重点安全检查，建立定期检查和日常检查制度，及时查处未按要求开展随瓶安检、违规充装、未依法开展气瓶检测等违法违规行为。
> 燃气经营者应当定期对供气范围内的燃气设施进行安全评估。

[第 40 条 · 政府年度专项检查 · 查看 Lean 形式化](十堰市燃气安全管理条例.lean#L113)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府年度专项检查。市、县级政府每年至少组织一次燃气安全专项检查。 -/
def annualInspectionMet (count : Nat) : Bool :=
  decide (1 ≤ count)

theorem noChecksFailsAnnualMinimum : annualInspectionMet 0 = false := by decide

example : annualInspectionMet 1 = true := by decide
example : annualInspectionMet 0 = false := by decide
```

</details>

### [十堰市生态文明建设条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第四十三条　建立生态环境损害责任终身追究制。对依法属于审计监督对象，负有自然资源资产管理和生态环境保护责任的主要负责人，应当进行自然资源资产离任审计。

[第 43 条 · 自然资源资产离任审计 · 查看 Lean 形式化](十堰市生态文明建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自然资源资产离任审计。主要负责人同时属于法定审计监督对象且负有自然资源资产管理和生态环境保护责任时，应进行离任审计 -/
def departureAuditRequired
    (subjectToAudit principal assetResponsibility environmentalResponsibility : Bool) : Bool :=
  subjectToAudit && principal && assetResponsibility && environmentalResponsibility

theorem environmental_responsibility_required
    (subjectToAudit principal assetResponsibility : Bool) :
    departureAuditRequired subjectToAudit principal assetResponsibility false = false := by
  cases subjectToAudit <;> cases principal <;> cases assetResponsibility <;> rfl

example : departureAuditRequired true true true true = true := rfl
example : departureAuditRequired false true true true = false := rfl
```

</details>

> 第四十五条　本市行政区域内涉及生态环境保护领域的行政处罚以及与行政处罚相关的行政强制措施、监督检查等职权，可以根据省人民政府的决定，由市、县（市、区）人民政府综合行政执法部门行使。

[第 45 条 · 生态环境保护综合行政执法 · 查看 Lean 形式化](十堰市生态文明建设条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态环境保护综合行政执法。本市辖区生态环境保护领域的行政处罚及其相关措施和检查可依省政府决定交由市、县级综合行政执法部门行使 -/
def mayExerciseUnderArticle
    (withinCity environmentalMatter coveredPower eligibleDepartment provincialDecision : Bool) : Bool :=
  provincialDecision && withinCity && environmentalMatter && coveredPower && eligibleDepartment

theorem provincial_decision_required
    (withinCity environmentalMatter coveredPower eligibleDepartment : Bool) :
    mayExerciseUnderArticle withinCity environmentalMatter coveredPower eligibleDepartment false = false :=
  rfl

example : mayExerciseUnderArticle true true true true true = true := rfl
example : mayExerciseUnderArticle true true false true true = false := rfl
```

</details>

### [十堰市社会保障卡一卡通服务管理条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a6a03602784)

索引公布日 2022-12-08，施行日 2023-03-01。

> 第七条　国家和省、市人民政府确定依托社会保障卡整合的政务服务、公共服务、社会治理等领域，有关部门不再发放功能重复的卡证。国家和省、市另有发卡证要求的，融合使用。已经发放其他卡证的，逐步实现过渡融合。
> 前款规定以外的领域适合使用社会保障卡的，经市人力资源和社会保障部门与有关部门协商一致，可以使用社会保障卡替代有关部门发放的卡证。

[第 7 条 · 第二款 · 查看 Lean 形式化](十堰市社会保障卡一卡通服务管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。整合范围外适用社保卡且部门协商一致，可以替代原卡证。 -/
def maySubstitute (outside suitable agreed : Bool) : Bool :=
  outside && suitable && agreed

theorem agreementRequired (outside suitable : Bool) :
    maySubstitute outside suitable false = false := by
  simp [maySubstitute]

example : maySubstitute true true true = true := by decide
example : maySubstitute true true false = false := by decide
```

</details>

### [十堰市绿松石资源保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e34e2cb4e74)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第十二条　禁止任何单位和个人实施以下行为：
> （一）未经批准、擅自开采绿松石资源，持其他矿种勘查许可证、以采代探绿松石资源，持其他矿种采矿许可证、实际开采绿松石资源，利用工程建设、爆破、采石、取土等活动开采绿松石资源；
> （二）为非法开采绿松石资源提供加工、运输、仓储等协助行为，为非法开采绿松石资源及其协助行为提供土地、经营场所、设施、工具、水电等条件；
> （三）进入依法设立的矿区范围内私挖、盗采、擅自捡拾绿松石原矿；
> （四）盗窃、哄抢绿松石矿区企业的矿产品，破坏采矿设施，扰乱作业区生产秩序和矿山工作秩序；
> （五）法律法规禁止的其他相关行为。

[第 12 条 · 第一项 · 查看 Lean 形式化](十堰市绿松石资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项。未经批准擅自开采绿松石属于禁止行为。 -/
def prohibitedUnapprovedExtraction (extracted approved : Bool) : Bool :=
  extracted && !approved

theorem unapprovedExtractionProhibited :
    prohibitedUnapprovedExtraction true false = true := by decide

example : prohibitedUnapprovedExtraction true false = true := by decide
example : prohibitedUnapprovedExtraction false false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [十堰市中心城区山体保护条例](原文/十堰市中心城区山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e36087c7166) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [5](十堰市中心城区山体保护条例.lean#L52) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 条件义务](条文补录401.lean#L15) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L16) · [第 10 条 · 依规办理核对](条文补录3801.lean#L12) · [第 11 条 · 开展活动](条文补录1701.lean#L12) · [第 12 条 · 主体权利行使](条文补录901.lean#L12) · [第 13 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 15 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 16 条 · 普遍禁止](条文补录701.lean#L14) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L20) · [第 19 条 · 禁止行为](条文补录001.lean#L14) · [20](十堰市中心城区山体保护条例.lean#L11) · [第 21 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 22 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [24](十堰市中心城区山体保护条例.lean#L67) · [第 25 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 26 条 · 制度实行的事项与前提](条文补录25201.lean#L12) · [第 27 条 · 可选行为记录](条文补录9901.lean#L12) · [28](十堰市中心城区山体保护条例.lean#L28) · [第 29 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 31 条 · 责令事项核对](条文补录2601.lean#L12) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 33 条 · 倍数罚款](条文补录101.lean#L13) · [第 34 条 · 罚款区间](数值规则.lean#L11) · [第 35 条 · 处罚条件及认定核对](条文补录14401.lean#L11) · [第 36 条 · 处理依据转引核对](条文补录14401.lean#L29) · [第 37 条 · 何时开始施行](条文补录14402.lean#L14) |
| [十堰市住宅小区物业服务与管理条例](原文/十堰市住宅小区物业服务与管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 并列两项任务](条文补录1101.lean#L13) · [7](十堰市住宅小区物业服务与管理条例.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L38) · [第 9 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L42) · [第 11 条 · 阶段义务](条文补录501.lean#L28) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 13 条 · 日数余量](条文补录001.lean#L76) · [第 14 条 · 日数余量](条文补录001.lean#L91) · [第 15 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 16 条 · 列举条件择一核对](条文补录4201.lean#L11) · [第 17 条 · 工作日数余量](条文补录001.lean#L108) · [第 18 条 · 日数余量](条文补录001.lean#L122) · [第 19 条 · 村居委员会职责](条文补录701.lean#L40) · [第 20 条 · 鼓励事项](条文补录1501.lean#L12) · [第 21 条 · 日数余量](条文补录001.lean#L137) · [22](十堰市住宅小区物业服务与管理条例.lean#L26) · [第 23 条 · 日数余量](条文补录001.lean#L152) · [第 24 条 · 过半数](条文补录101.lean#L93) · [第 25 条 · 分项禁止](条文补录301.lean#L31) · [第 26 条 · 日数余量](条文补录001.lean#L166) · [第 27 条 · 日数余量](条文补录001.lean#L182) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 29 条 · 逐年办理](条文补录1201.lean#L13) · [第 30 条 · 数量上限](条文补录101.lean#L107) · [第 31 条 · 日数余量](条文补录001.lean#L197) · [32](十堰市住宅小区物业服务与管理条例.lean#L41) · [第 33 条 · 禁止行为](条文补录001.lean#L211) · [第 34 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 35 条 · 义务](行为规范001.lean#L46) · [第 36 条 · 条件许可行为](条文补录901.lean#L64) · [第 37 条 · 义务](行为规范001.lean#L50) · [第 38 条 · 提前量](条文补录101.lean#L121) · [第 39 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 40 条 · 列举情形之一](条文补录301.lean#L56) · [第 41 条 · 条件义务](条文补录401.lean#L80) · [第 42 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 43 条 · 分项禁止](条文补录301.lean#L77) · [第 44 条 · 规定要求核对](条文补录1401.lean#L26) · [第 45 条 · 及时办理](条文补录1201.lean#L26) · [第 46 条 · 分句条件义务](条文补录601.lean#L40) · [第 47 条 · 周期办理](条文补录1201.lean#L39) · [第 48 条 · 数量上限](条文补录101.lean#L133) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 50 条 · 并列两项任务](条文补录1101.lean#L26) · [第 51 条 · 阶段义务](条文补录501.lean#L41) · [第 52 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 53 条 · 罚款区间](条文补录001.lean#L235) · [第 54 条 · 罚款区间](条文补录001.lean#L251) · [第 55 条 · 罚款区间](条文补录001.lean#L266) · [第 56 条 · 罚款区间](条文补录001.lean#L284) · [第 57 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 58 条 · 及时办理](条文补录1201.lean#L52) · [第 59 条 · 列举行为处分核对](条文补录3401.lean#L12) · [60](施行日期.lean#L1) |
| [十堰市农业面源污染防治条例](原文/十堰市农业面源污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L108) · [第 3 条 · 统筹职责核对](条文补录2801.lean#L52) · [第 4 条 · 层级职责核对](条文补录4701.lean#L13) · [第 5 条 · 并列两项任务](条文补录1101.lean#L39) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 义务](行为规范001.lean#L57) · [第 8 条 · 并列义务](条文补录401.lean#L93) · [第 9 条 · 并列四项任务](条文补录1101.lean#L52) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L61) · [第 12 条 · 转引依据与办理记录](条文补录14403.lean#L10) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 14 条 · 分句条件义务](条文补录601.lean#L53) · [第 15 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [16](十堰市农业面源污染防治条例.lean#L61) · [第 17 条 · 可选办理方式](条文补录3101.lean#L68) · [18](十堰市农业面源污染防治条例.lean#L11) · [第 19 条 · 及时办理](条文补录1201.lean#L65) · [第 20 条 · 义务](行为规范001.lean#L65) · [第 21 条 · 义务](行为规范001.lean#L69) · [第 22 条 · 指定主体实际经办的核对](条文补录14404.lean#L10) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 25 条 · 并列三项任务](条文补录1101.lean#L65) · [第 26 条 · 分项义务](条文补录301.lean#L124) · [第 27 条 · 分项义务](条文补录301.lean#L146) · [第 28 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 29 条 · 主体权利行使](条文补录901.lean#L77) · [第 30 条 · 公示公开要求](条文补录2401.lean#L63) · [第 31 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 32 条 · 罚款区间](条文补录001.lean#L302) · [第 33 条 · 罚款区间](条文补录001.lean#L317) · [第 34 条 · 罚款区间](条文补录001.lean#L330) · [第 35 条 · 罚款区间](数值规则.lean#L37) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L26) · [37](十堰市农业面源污染防治条例.lean#L27) · [第 38 条 · 何时开始施行](条文补录14402.lean#L28) |
| [十堰市恐龙地质遗迹保护条例](原文/十堰市恐龙地质遗迹保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e34a72a7131) | 30 | [1](十堰市恐龙地质遗迹保护条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L168) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 加强工作](条文补录1701.lean#L25) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 鼓励事项](条文补录1501.lean#L40) · [第 8 条 · 义务](行为规范001.lean#L76) · [9](十堰市恐龙地质遗迹保护条例.lean#L26) · [第 10 条 · 工作日数余量](条文补录001.lean#L343) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 12 条 · 普遍禁止](条文补录701.lean#L66) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 14 条 · 制定文件](条文补录1601.lean#L38) · [第 15 条 · 日数余量](条文补录001.lean#L358) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 17 条 · 鼓励事项](条文补录1501.lean#L54) · [18](十堰市恐龙地质遗迹保护条例.lean#L49) · [第 19 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 20 条 · 并列公开核对](条文补录2301.lean#L40) · [第 21 条 · 可选办理依据核对](条文补录6301.lean#L26) · [22](十堰市恐龙地质遗迹保护条例.lean#L64) · [第 23 条 · 办理管理主体](条文补录2201.lean#L25) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 25 条 · 已有规定转致核对](条文补录3301.lean#L54) · [第 26 条 · 罚款区间](数值规则.lean#L50) · [第 27 条 · 罚款上限](条文补录101.lean#L147) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 29 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 30 条 · 何时开始施行](条文补录14201.lean#L31) |
| [十堰市户外广告和招牌设置管理条例](原文/十堰市户外广告和招牌设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65) | 44 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L184) · [第 3 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 义务](行为规范001.lean#L83) · [第 7 条 · 分句条件义务](条文补录601.lean#L79) · [第 8 条 · 清单义务适用](条文补录2001.lean#L13) · [第 9 条 · 分项义务](条文补录301.lean#L200) · [第 10 条 · 任一情形](条文补录001.lean#L372) · [第 11 条 · 任一情形](条文补录001.lean#L393) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 14 条 · 办理管理主体](条文补录2201.lean#L38) · [第 15 条 · 分项义务](条文补录301.lean#L220) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 17 条 · 日数余量](条文补录001.lean#L410) · [第 18 条 · 禁止](行为规范001.lean#L87) · [19](十堰市户外广告和招牌设置管理条例.lean#L11) · [第 20 条 · 日数余量](条文补录001.lean#L425) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 22 条 · 条件义务](条文补录401.lean#L106) · [第 23 条 · 日数余量](条文补录001.lean#L438) · [第 24 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 25 条 · 义务](行为规范001.lean#L91) · [第 26 条 · 分句条件义务](条文补录601.lean#L92) · [27](十堰市户外广告和招牌设置管理条例.lean#L27) · [第 28 条 · 条件义务](条文补录401.lean#L119) · [第 29 条 · 将字限定与同案行为核对](条文补录8101.lean#L11) · [第 30 条 · 依规办理核对](条文补录3801.lean#L40) · [第 31 条 · 义务](行为规范001.lean#L95) · [第 32 条 · 义务](行为规范001.lean#L99) · [第 33 条 · 义务](行为规范001.lean#L103) · [第 34 条 · 协助办理义务核对](条文补录4401.lean#L12) · [第 35 条 · 已有规定转致核对](条文补录3301.lean#L68) · [第 36 条 · 任一情形](条文补录001.lean#L451) · [37](十堰市户外广告和招牌设置管理条例.lean#L42) · [第 38 条 · 罚款区间](条文补录001.lean#L467) · [第 39 条 · 罚款区间](数值规则.lean#L66) · [第 40 条 · 罚款区间](条文补录001.lean#L480) · [第 41 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 42 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 43 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 44 条 · 何时开始施行](条文补录14201.lean#L45) |
| [十堰市文明行为促进条例](原文/十堰市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7) | 55 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L370) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 分项义务](条文补录301.lean#L387) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 7 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 8 条 · 办理程度核对](条文补录2501.lean#L26) · [第 9 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 10 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 11 条 · 按引导语核对前两项义务](条文补录16301.lean#L62) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 15 条 · 单独分句中的禁止行为](条文补录16401.lean#L47) · [第 16 条 · 适用语境与履行义务](条文补录14802.lean#L11) · [第 17 条 · 办理程度核对](条文补录2501.lean#L39) · [第 18 条 · 办理程度核对](条文补录2501.lean#L52) · [第 19 条 · 义务](行为规范001.lean#L129) · [20](十堰市文明行为促进条例.lean#L50) · [第 21 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [23](十堰市文明行为促进条例.lean#L11) · [第 24 条 · 义务](行为规范001.lean#L133) · [第 25 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L55) · [27](十堰市文明行为促进条例.lean#L85) · [第 28 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 31 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 33 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L12) · [第 34 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 35 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 37 条 · 条件许可行为](条文补录901.lean#L90) · [第 38 条 · 主体权利行使](条文补录901.lean#L103) · [第 39 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 40 条 · 可选行为记录](条文补录9901.lean#L31) · [第 41 条 · 明示途径核对](条文补录2701.lean#L25) · [第 42 条 · 已有规定转致核对](条文补录3301.lean#L96) · [43](十堰市文明行为促进条例.lean#L25) · [第 44 条 · 罚款区间](条文补录001.lean#L541) · [第 45 条 · 罚款区间](条文补录001.lean#L555) · [第 46 条 · 罚款区间](数值规则.lean#L92) · [第 47 条 · 罚款区间](条文补录001.lean#L568) · [第 48 条 · 罚款区间](条文补录001.lean#L581) · [第 49 条 · 罚款区间](条文补录001.lean#L603) · [第 50 条 · 罚款区间](条文补录001.lean#L616) · [第 51 条 · 罚款区间](条文补录001.lean#L629) · [第 52 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 53 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 54 条 · 授权范围和办理记录](条文补录10901.lean#L29) · [第 55 条 · 何时开始施行](条文补录14402.lean#L42) |
| [十堰市武当山古建筑群保护条例](原文/十堰市武当山古建筑群保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ccc156ff3) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [3](十堰市武当山古建筑群保护条例.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L71) · [5](十堰市武当山古建筑群保护条例.lean#L34) · [第 6 条 · 加强工作](条文补录1701.lean#L38) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 8 条 · 禁止事项正反记录核对](条文补录9701.lean#L132) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 12 条 · 分句条件义务](条文补录601.lean#L118) · [第 13 条 · 条件义务](条文补录401.lean#L158) · [14](十堰市武当山古建筑群保护条例.lean#L50) · [第 15 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 16 条 · 禁止行为](条文补录001.lean#L642) · [第 17 条 · 条件许可行为](条文补录901.lean#L116) · [第 18 条 · 并列行为核对](条文补录2301.lean#L68) · [19](十堰市武当山古建筑群保护条例.lean#L67) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 21 条 · 条件义务](条文补录401.lean#L171) · [第 22 条 · 未办手续禁止分支](条文补录3501.lean#L27) · [第 23 条 · 罚款区间](条文补录001.lean#L661) · [第 24 条 · 罚款区间](数值规则.lean#L105) · [第 25 条 · 罚款区间](条文补录001.lean#L674) · [第 26 条 · 罚款区间](条文补录001.lean#L689) · [第 27 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 28 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 29 条 · 追责前提及认定核对](条文补录13701.lean#L29) · [第 30 条 · 何时开始施行](条文补录001.lean#L703) |
| [十堰市燃气安全管理条例](原文/十堰市燃气安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [2](十堰市燃气安全管理条例.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L54) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L92) · [5](十堰市燃气安全管理条例.lean#L28) · [第 6 条 · 并列三项任务](条文补录1101.lean#L78) · [第 7 条 · 鼓励事项](条文补录1501.lean#L96) · [第 8 条 · 加强工作](条文补录1701.lean#L51) · [第 9 条 · 并列工作原则逐项记录](条文补录11101.lean#L12) · [第 10 条 · 并列行为核对](条文补录2301.lean#L82) · [第 11 条 · 条件禁止](条文补录401.lean#L184) · [第 12 条 · 并列两项任务](条文补录1101.lean#L91) · [第 13 条 · 会同办理义务核对](条文补录4401.lean#L28) · [第 14 条 · 义务](行为规范001.lean#L140) · [15](十堰市燃气安全管理条例.lean#L44) · [第 16 条 · 两项禁止](条文补录601.lean#L131) · [第 17 条 · 立即办理](条文补录1201.lean#L104) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 19 条 · 义务](行为规范001.lean#L144) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 21 条 · 日数余量](条文补录001.lean#L716) · [22](十堰市燃气安全管理条例.lean#L64) · [第 23 条 · 数量上限](条文补录101.lean#L172) · [第 24 条 · 义务](行为规范001.lean#L148) · [第 25 条 · 分项义务](条文补录301.lean#L408) · [26](十堰市燃气安全管理条例.lean#L80) · [第 27 条 · 义务](行为规范001.lean#L152) · [第 28 条 · 分项义务](条文补录301.lean#L429) · [第 29 条 · 事前手续条件分支](条文补录3501.lean#L41) · [第 30 条 · 义务](行为规范001.lean#L156) · [第 31 条 · 义务](行为规范001.lean#L160) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L26) · [33](十堰市燃气安全管理条例.lean#L98) · [第 34 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 35 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 36 条 · 义务接收对象核对](条文补录2901.lean#L26) · [第 37 条 · 禁止行为](条文补录001.lean#L731) · [第 38 条 · 禁止行为](条文补录001.lean#L749) · [第 39 条 · 数量下限](条文补录101.lean#L184) · [40](十堰市燃气安全管理条例.lean#L113) · [第 41 条 · 条件义务](条文补录401.lean#L197) · [第 42 条 · 义务](行为规范001.lean#L164) · [第 43 条 · 并列三项任务](条文补录1101.lean#L104) · [第 44 条 · 会同办理](条文补录1201.lean#L130) · [第 45 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 46 条 · 法律法规转致](条文补录1001.lean#L52) · [第 47 条 · 罚款区间](数值规则.lean#L118) · [第 48 条 · 罚款区间](条文补录001.lean#L768) · [第 49 条 · 罚款区间](条文补录001.lean#L787) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 51 条 · 何时开始施行](条文补录001.lean#L800) |
| [十堰市生态文明建设条例](原文/十堰市生态文明建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 分项义务](条文补录301.lean#L452) · [第 5 条 · 层级履行核对](条文补录4701.lean#L58) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 7 条 · 逐年活动日期核对](条文补录11301.lean#L26) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 9 条 · 办理程度核对](条文补录2501.lean#L78) · [第 10 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 11 条 · 并列两项任务](条文补录1101.lean#L117) · [第 12 条 · 并列两项任务](条文补录1101.lean#L130) · [第 13 条 · 适用语境与履行义务](条文补录14405.lean#L11) · [第 14 条 · 并列四项任务](条文补录1101.lean#L143) · [第 15 条 · 义务](行为规范001.lean#L171) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 17 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 18 条 · 并列两项任务](条文补录1101.lean#L156) · [第 19 条 · 义务](行为规范001.lean#L175) · [第 20 条 · 义务](行为规范001.lean#L179) · [第 21 条 · 批准或同意等前提](条文补录501.lean#L67) · [第 22 条 · 义务](行为规范001.lean#L183) · [第 23 条 · 并列两项任务](条文补录1101.lean#L169) · [第 24 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 25 条 · 层级履行核对](条文补录4701.lean#L73) · [第 26 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 27 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 28 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 29 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 30 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 34 条 · 并列四项任务](条文补录1101.lean#L182) · [第 35 条 · 鼓励事项](条文补录1501.lean#L110) · [第 36 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 37 条 · 鼓励事项](条文补录1501.lean#L124) · [第 38 条 · 条件义务](条文补录401.lean#L210) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 41 条 · 义务](行为规范001.lean#L187) · [第 42 条 · 开展活动](条文补录1701.lean#L64) · [43](十堰市生态文明建设条例.lean#L11) · [第 44 条 · 并列两项任务](条文补录1101.lean#L195) · [45](十堰市生态文明建设条例.lean#L28) · [第 46 条 · 义务](行为规范001.lean#L191) · [第 47 条 · 加强工作](条文补录1701.lean#L77) · [第 48 条 · 制定编制主体](条文补录2201.lean#L51) · [第 49 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 50 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 51 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 52 条 · 分句条件义务](条文补录601.lean#L170) · [第 53 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 54 条 · 鼓励事项](条文补录1501.lean#L152) · [第 55 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 56 条 · 已有规定转致核对](条文补录3301.lean#L110) · [第 57 条 · 罚款区间](条文补录001.lean#L813) · [第 58 条 · 罚款区间](条文补录001.lean#L826) · [第 59 条 · 罚款区间](数值规则.lean#L131) · [第 60 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 61 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 62 条 · 何时开始施行](条文补录14402.lean#L56) |
| [十堰市社会保障卡一卡通服务管理条例](原文/十堰市社会保障卡一卡通服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a6a03602784) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L39) · [第 5 条 · 加强工作](条文补录1701.lean#L90) · [第 6 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [7](十堰市社会保障卡一卡通服务管理条例.lean#L11) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 9 条 · 社会公开](条文补录1201.lean#L156) · [第 10 条 · 规定要求核对](条文补录1401.lean#L52) · [第 11 条 · 同句分段核对禁止与禁止](条文补录14801.lean#L12) · [第 12 条 · 办理程度核对](条文补录2501.lean#L104) · [第 13 条 · 义务](行为规范001.lean#L198) · [第 14 条 · 义务](行为规范001.lean#L202) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 16 条 · 任一情形](条文补录001.lean#L842) · [第 17 条 · 倍数罚款](条文补录101.lean#L197) · [第 18 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 19 条 · 何时开始施行](条文补录001.lean#L860) |
| [十堰市绿松石资源保护条例](原文/十堰市绿松石资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e34e2cb4e74) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L475) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [第 6 条 · 分项义务](条文补录301.lean#L492) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 8 条 · 列举前两项禁止核对](条文补录6101.lean#L79) · [第 9 条 · 普遍禁止](条文补录701.lean#L105) · [第 10 条 · 公告发布主体](条文补录2201.lean#L64) · [第 11 条 · 鼓励与支持事项](条文补录1501.lean#L166) · [12](十堰市绿松石资源保护条例.lean#L11) · [第 13 条 · 及时办理](条文补录1201.lean#L169) · [第 14 条 · 支持事项](条文补录1501.lean#L180) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 18 条 · 已有规定转致核对](条文补录3301.lean#L124) · [第 19 条 · 罚款区间](条文补录001.lean#L873) · [第 20 条 · 罚款区间](条文补录001.lean#L887) · [第 21 条 · 罚款区间](条文补录001.lean#L900) · [第 22 条 · 罚款区间](数值规则.lean#L144) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 24 条 · 何时开始施行](条文补录14201.lean#L73) |
| [十堰市人民代表大会及其常务委员会立法条例](原文/十堰市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 4 条 · 报告报送要求](条文补录2401.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L27) · [第 6 条 · 义务](行为规范001.lean#L31) · [第 7 条 · 主体许可行为](条文补录901.lean#L25) · [第 8 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 9 条 · 并列行为核对](条文补录2301.lean#L12) · [第 10 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 11 条 · 报告报送要求](条文补录2401.lean#L24) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 13 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 14 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 15 条 · 派员职责核对](条文补录2801.lean#L13) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 17 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 18 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 19 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 21 条 · 过半数](条文补录101.lean#L27) · [第 22 条 · 日数余量](条文补录001.lean#L37) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 25 条 · 提前量](条文补录101.lean#L40) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 27 条 · 派员职责核对](条文补录2801.lean#L26) · [第 28 条 · 主体许可行为](条文补录901.lean#L38) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 30 条 · 条件义务](条文补录401.lean#L28) · [第 31 条 · 阶段义务](条文补录501.lean#L15) · [第 32 条 · 报告报送要求](条文补录2401.lean#L37) · [第 33 条 · 数量下限](条文补录101.lean#L52) · [第 34 条 · 邀请职责核对](条文补录2801.lean#L39) · [第 35 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 36 条 · 单独分句中的选择办理](条文补录16401.lean#L29) · [第 37 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 38 条 · 可选组织及规划](条文补录3101.lean#L40) · [第 39 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 40 条 · 过半数](条文补录101.lean#L65) · [第 41 条 · 可选决策程序](条文补录3101.lean#L54) · [第 42 条 · 日数余量](条文补录001.lean#L50) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 44 条 · 主体许可行为](条文补录901.lean#L51) · [第 45 条 · 决定审批主体](条文补录2201.lean#L12) · [第 46 条 · 日数余量](条文补录001.lean#L63) · [第 47 条 · 并列行为核对](条文补录2301.lean#L26) · [第 48 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 49 条 · 可选办理依据核对](条文补录6301.lean#L10) · [第 50 条 · 数量下限](条文补录101.lean#L79) · [第 51 条 · 条件义务](条文补录401.lean#L41) · [第 52 条 · 条件义务](条文补录401.lean#L54) · [第 53 条 · 报告报送要求](条文补录2401.lean#L50) · [第 54 条 · 条件义务](条文补录401.lean#L67) · [第 55 条 · 期限余量](数值规则.lean#L24) · [第 56 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 57 条 · 何时开始施行](条文补录14201.lean#L14) |
| [十堰市扬尘污染防治条例](原文/十堰市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L240) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 层级职责核对](条文补录4701.lean#L28) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 8 条 · 直接负责事项](条文补录801.lean#L71) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 10 条 · 义务](行为规范001.lean#L110) · [第 11 条 · 分项义务](条文补录301.lean#L256) · [第 12 条 · 分项义务](条文补录301.lean#L275) · [第 13 条 · 义务](行为规范001.lean#L114) · [第 14 条 · 列举前两项分别核对](条文补录6101.lean#L62) · [第 15 条 · 分项义务](条文补录301.lean#L295) · [第 16 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 17 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 18 条 · 数量上限](条文补录101.lean#L158) · [第 19 条 · 清单义务适用](条文补录2001.lean#L27) · [第 20 条 · 分项义务](条文补录301.lean#L314) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 23 条 · 分项义务](条文补录301.lean#L331) · [第 24 条 · 分项义务](条文补录301.lean#L350) · [第 25 条 · 分句条件义务](条文补录601.lean#L105) · [第 26 条 · 并列公开核对](条文补录2301.lean#L54) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 28 条 · 层级履行核对](条文补录4701.lean#L43) · [第 29 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 30 条 · 义务](行为规范001.lean#L118) · [第 31 条 · 阶段义务](条文补录501.lean#L54) · [第 32 条 · 义务](行为规范001.lean#L122) · [第 33 条 · 条件义务](条文补录401.lean#L132) · [第 34 条 · 并列义务](条文补录401.lean#L145) · [第 35 条 · 已有规定转致核对](条文补录3301.lean#L82) · [第 36 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 37 条 · 罚款区间](条文补录001.lean#L493) · [第 38 条 · 罚款区间](数值规则.lean#L79) · [第 39 条 · 罚款区间](条文补录001.lean#L508) · [第 40 条 · 责令限期改正事项核对](条文补录8901.lean#L26) · [第 41 条 · 任一情形](条文补录001.lean#L521) · [第 42 条 · 何时开始施行](条文补录14201.lean#L59) |
