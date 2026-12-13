# 崇左市地方性法规

[返回广西壮族自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 12 件**　共归档 12 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 365 / 365 个可计条号，其中 353 条涉及具体规则，另有 12 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [崇左市农村留守儿童关爱保护条例](https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0821184e2ab4)

索引公布日 2023-08-10，施行日 2023-09-01。

> 第十五条　农村留守儿童的父母应当对农村留守儿童进行预防犯罪教育，发现农村留守儿童心理或者行为异常的，应当及时了解情况并引导和劝诫，不得拒绝或者怠于履行监护职责。

[第 15 条 · 父母教育与监护义务 · 查看 Lean 形式化](崇左市农村留守儿童关爱保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 父母教育与监护义务。开展预防犯罪教育，发现心理或行为异常时及时了解并引导劝诫，履行监护职责。 -/
def parentalDuties (education psychological behavioral inquiry guidance admonition guardianship : Bool) : Bool := education && (!(psychological || behavioral) || (inquiry && guidance && admonition)) && guardianship
theorem parentalDutiesRule (e i g a k : Bool) : parentalDuties e false false i g a k = (e && k) := by simp [parentalDuties]
example : parentalDuties true true false true true true true = true := by decide
example : parentalDuties true false true true false true true = false := by decide
```

</details>

> 第二十七条　倡导邻里互助，鼓励有意愿、负责任的家庭采取相互照料、临时照护的方式，关心照护农村留守儿童。

[第 27 条 · 邻里互助 · 查看 Lean 形式化](崇左市农村留守儿童关爱保护条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 邻里互助。鼓励有意愿且负责任的家庭相互照料或临时照护农村留守儿童。 -/
def encouragedCare (willing responsible mutualCare temporary : Bool) : Bool := willing && responsible && (mutualCare || temporary)
theorem encouragedCareRule (r m t : Bool) : encouragedCare false r m t = false := by simp [encouragedCare]
example : encouragedCare true true false true = true := by decide
example : encouragedCare true false true true = false := by decide
```

</details>

> 第二十九条　公安机关、人民检察院、人民法院、司法行政部门以及社会团体，对需要法律援助或者司法救助的农村留守儿童，依法为其提供法律援助或者司法救助。

[第 29 条 · 法律援助或司法救助 · 查看 Lean 形式化](崇左市农村留守儿童关爱保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法律援助或司法救助。列明机关或社会团体依法向有相应需要的农村留守儿童提供法律援助或司法救助。 -/
def childAssistance (coveredBody leftBehind legalNeed judicialNeed : Bool) : Bool := coveredBody && leftBehind && (legalNeed || judicialNeed)
theorem childAssistanceRule (b : Bool) : childAssistance b true false false = false := by simp [childAssistance]
example : childAssistance true true false true = true := by decide
example : childAssistance true false true false = false := by decide
```

</details>

### [崇左市农贸市场管理条例](https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b6843bd4b2a73)

索引公布日 2025-12-01，施行日 2026-02-01。

> 第四条　市、县级人民政府市场监督管理部门牵头负责农贸市场监督管理工作，具体负责农贸市场内的食品安全、经营秩序等监督管理工作。
> 市、县级人民政府商务主管部门负责编制农贸市场专项规划，监督指导农贸市场建设和升级改造工作。
> 市、县级人民政府农业农村主管部门负责农贸市场动物防疫条件、动物疫病防控的监督管理工作。
> 市、县级人民政府卫生健康主管部门负责农贸市场病媒生物预防控制、传染病疫情应对等监督指导工作。
> 市、县级人民政府城市管理部门负责农贸市场及其周边环境卫生的日常监督管理和市容环境整治工作。
> 市、县级人民政府公安、自然资源、生态环境、住房城乡建设、应急管理、林业等部门和消防救援机构在各自职责范围内负责农贸市场监督管理相关工作。

[第 4 条 · 市场监管、商务和城管职责 · 查看 Lean 形式化](崇左市农贸市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场监管、商务和城管职责。市场监管牵头并主管经营秩序，商务主管专项规划，城管主管环境卫生。 -/
def departmentRemit (market commerce urban lead order planning sanitation : Bool) : Bool := (market && (lead || order)) || (commerce && planning) || (urban && sanitation)
theorem departmentRemitRule (l o p s : Bool) : departmentRemit false false false l o p s = false := by simp [departmentRemit]
example : departmentRemit false true false false false true false = true := by decide
example : departmentRemit false true false false true false true = false := by decide
```

</details>

> 第十条　农贸市场开办者应当履行下列食品安全管理责任：
> （一）建立场内经营者档案，如实记录场内经营者名称或者姓名、住所、统一社会信用代码或者身份证号码、联系方式、食用农产品主要品种、进货渠道、产地等信息，档案信息保存期限不少于场内经营者停止经营后六个月；
> （二）配备食品安全员等食品安全管理人员，开展日常检查工作，并定期组织食品安全知识培训；
> （三）依法配备检验设备和检验人员，或者委托具有资质的食品检验机构，进行食用农产品抽样检验或者快速检测；
> （四）查验并留存入场销售食用农产品的产地证明、购货凭证或者合格证明文件，对无法提供相关凭证的食用农产品进行抽样检验或者快速检测合格后方可入场销售，但是自产食用农产品销售者销售其自产的少量食用农产品除外；
> （五）发现食品安全违法行为或者存在食品安全事故潜在风险的，及时制止销售者销售，并向所在地县级人民政府食品安全监督管理部门报告；
> （六）法律、法规规定的其他食品安全管理责任。

[第 10 条 · 档案保存与无凭证销售 · 查看 Lean 形式化](崇左市农贸市场管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案保存与无凭证销售。停业后档案应至少保存六个月，无凭证时须检测合格或属于自产少量例外。 -/
def recordAndAdmission (months : Nat) (proof tested ownProduce smallQuantity : Bool) : Bool := decide (6 ≤ months) && (proof || tested || (ownProduce && smallQuantity))
theorem recordAndAdmissionRule (p t o s : Bool) : recordAndAdmission 5 p t o s = false := by simp [recordAndAdmission]
example : recordAndAdmission 6 false false true true = true := by decide
example : recordAndAdmission 6 false false true false = false := by decide
```

</details>

> 第十二条　农贸市场开办者应当履行下列疫病防控责任：
> （一）活禽经营区域应当按照动物防疫条件的相关要求相对独立设置，活禽宰杀间相对封闭，活禽存放、宰杀、销售区域实施物理隔离，实行休市消毒或者市场区域轮休消毒制度，配备通风、无害化处理等设施设备；
> （二）指定人员负责病媒生物预防控制工作，完善和落实防范、消除病媒生物的制度和措施；
> （三）发生重大新发突发传染病、动植物疫情时，依照有关法律、法规和应急预案的规定采取控制措施，并配合有关部门开展流行病学调查、环境卫生消杀等工作；
> （四）法律、法规规定的其他疫病预防控制责任。

[第 12 条 · 第二项中指定负责人和完善、落实制度措施的责任 · 查看 Lean 形式化](崇左市农贸市场管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项中指定负责人和完善、落实制度措施的责任。农贸市场开办者应指定人员负责病媒生物预防控制工作，并完善和落实相关制度与措施。 -/
def article12Complies (marketOperator designatedPerson measuresImproved measuresImplemented : Bool) : Bool :=
  !marketOperator || (designatedPerson && measuresImproved && measuresImplemented)

theorem article12RequiresImplementation (designatedPerson measuresImproved : Bool) :
    article12Complies true designatedPerson measuresImproved false = false := by
  cases designatedPerson <;> cases measuresImproved <;> rfl

example : article12Complies true true true true = true := rfl
example : article12Complies true false true true = false := rfl
example : article12Complies true true false true = false := rfl
example : article12Complies true true true false = false := rfl
example : article12Complies false false false false = true := rfl
```

</details>

> 第十三条　农贸市场开办者应当履行下列安全生产管理责任：
> （一）按照有关规定在农贸市场出入口以及经营区域安装公共安全视频设施并确保其正常运行，视频监控数据至少保存三十日；
> （二）落实消防安全责任制，按照标准配置消防设施、器材，设置消防安全标志，并定期组织检验、维修，制定消防安全预案，组织防火检查和消防演练等消防安全管理工作；
> （三）定期对建（构）筑物、设施设备等进行生产安全事故隐患排查，及时采取措施消除安全事故隐患；
> （四）法律、法规规定的其他安全生产管理责任。

[第 13 条 · 事故隐患排查 · 查看 Lean 形式化](崇左市农贸市场管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 事故隐患排查。市场开办者应定期排查并及时消除事故隐患。 -/
def hazardManagement (inspection found removed : Bool) : Bool := inspection && (!found || removed)
theorem hazardManagementRule (i : Bool) : hazardManagement i true false = false := by simp [hazardManagement]
example : hazardManagement true false false = true := by decide
example : hazardManagement true true false = false := by decide
```

</details>

> 第二十四条　本条例自2026年2月1日起施行。

[第 24 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260201 day

theorem boundary : ¬ started 20260131 ∧ started 20260201 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [崇左市壮族天琴艺术传承发展条例](https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a4fb31d3bb6)

索引公布日 2022-12-12，施行日 2023-01-01。

> 第三条　本条例所称壮族天琴艺术，是崇左地区壮族先民在长期生产生活中形成并流传至今的，与天琴相关的具有历史、文学、艺术价值的音乐、舞蹈等传统艺术表现形式。

[第 3 条 · 壮族天琴艺术的定义 · 查看 Lean 形式化](崇左市壮族天琴艺术传承发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 壮族天琴艺术的定义。按形成地域与背景、延续性、天琴关联和价值识别传统艺术表现形式。 -/
def isTianqinArt (formedInLocalZhuangLife passedDown related hasValue traditional : Bool) : Bool :=
  formedInLocalZhuangLife && passedDown && related && hasValue && traditional

theorem unrelatedFormDoesNotQualify (origin inherited value traditional : Bool) :
    isTianqinArt origin inherited false value traditional = false := by
  simp [isTianqinArt]

example : isTianqinArt true true true true true = true := by decide
example : isTianqinArt true false true true true = false := by decide
```

</details>

> 第二十二条　市人民政府应当将壮族天琴艺术纳入全市统一的文化艺术资源数字化平台，运用数字信息技术展示和传播壮族天琴艺术，除依法应当保密的信息外，应当向社会开放。

[第 22 条 · 统一数字化平台及信息公开 · 查看 Lean 形式化](崇左市壮族天琴艺术传承发展条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统一数字化平台及信息公开。市政府须纳入全市统一平台、利用数字技术展示传播并向社会开放非依法保密信息。 -/
def meetsPlatformDuties (included digitallyShared legallyConfidential opened : Bool) : Bool :=
  included && digitallyShared && (legallyConfidential || opened)

theorem withholdingPublicMaterialFails (included digitallyShared : Bool) :
    meetsPlatformDuties included digitallyShared false false = false := by
  simp [meetsPlatformDuties]

example : meetsPlatformDuties true true false true = true := by decide
example : meetsPlatformDuties false true true false = false := by decide
```

</details>

### [崇左市左江花山岩画文化景观保护条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016653485ad1036c)

索引公布日 2018-04-16，施行日 2018-07-15。

> 第二条　左江花山岩画文化景观的保护、管理和利用等活动，适用本条例。
> 左江花山岩画文化景观保护区域包括分布在宁明县、龙州县、江州区、扶绥县的左江及其支流明江的38个岩画点以及与其共同构成文化景观的山体、河流、台地等环境要素。其区域范围分为遗产区和缓冲区，具体范围见附件一、附件二。

[第 2 条 · 区域及活动 · 查看 Lean 形式化](崇左市左江花山岩画文化景观保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域及活动。遗产区和缓冲区的保护、管理或利用活动适用本条例。 -/
def landscapeScope (heritage buffer protection management use : Bool) : Bool := (heritage || buffer) && (protection || management || use)
theorem landscapeScopeRule (p m u : Bool) : landscapeScope false false p m u = false := by simp [landscapeScope]
example : landscapeScope false true false true false = true := by decide
example : landscapeScope true false false false false = false := by decide
```

</details>

> 第十一条　市、县级人民政府应当加强对左江花山岩画文化景观保护区域内森林资源的保护，采取封山育林、退耕还林、植树种草以及预防火灾、防治病虫害等措施恢复和培育森林植被，并建立相应的生态补偿机制，具体补偿办法由市人民政府另行规定。

[第 11 条 · 森林资源行政职责 · 查看 Lean 形式化](崇左市左江花山岩画文化景观保护条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 森林资源行政职责。市县级政府保护森林资源、恢复培育植被并建立生态补偿机制。 -/
def forestDuties (forestProtected restoration compensation : Bool) : Bool := forestProtected && restoration && compensation
theorem forestDutiesRule (p r : Bool) : forestDuties p r false = false := by simp [forestDuties]
example : forestDuties true true true = true := by decide
example : forestDuties true true false = false := by decide
```

</details>

> 第十七条　在遗产区内，不得进行其他建设工程或者爆破、钻探、挖掘等作业。但是，因文物保护、小型展示等特殊情况需要进行其他建设工程或者爆破、钻探、挖掘等作业的，应当依法履行审批手续。
> 缓冲区内的建设项目，其设计方案应当征求保护管理机构意见，并依法履行审批手续。

[第 17 条 · 建设审批 · 查看 Lean 形式化](崇左市左江花山岩画文化景观保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设审批。遗产区其他建设须有特殊需要并依法审批，缓冲区建设方案须征求意见并依法审批。 -/
def constructionApproval (heritage specialNeed consulted approved : Bool) : Bool := approved && ((heritage && specialNeed) || (!heritage && consulted))
theorem constructionApprovalRule (s c : Bool) : constructionApproval false s c true = c := by simp [constructionApproval]
example : constructionApproval true true false true = true := by decide
example : constructionApproval false true false true = false := by decide
```

</details>

> 第二十六条　市、县级人民政府对影响左江花山岩画文化景观环境安全的项目和设施，应当依法整治，消除安全隐患。

[第 26 条 · 项目设施整治 · 查看 Lean 形式化](崇左市左江花山岩画文化景观保护条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 项目设施整治。项目设施影响景观环境安全时依法整治并消除隐患。 -/
def rectification (impact remediated hazardRemoved : Bool) : Bool := !impact || (remediated && hazardRemoved)
theorem rectificationRule (r : Bool) : rectification true r false = false := by simp [rectification]
example : rectification true true true = true := by decide
example : rectification true true false = false := by decide
```

</details>

> 第三十一条　违反本条例第十五条第三项规定，违法排放污染物或者在坡岸倾倒、堆放垃圾、丢弃废弃物等污染环境的，依照《中华人民共和国水污染防治法》的规定予以处罚。

[第 31 条 · 污染处罚转致 · 查看 Lean 形式化](崇左市左江花山岩画文化景观保护条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 污染处罚转致。触及第十五条第三项且有违法排放或污染环境的岸坡弃废行为时转致水污染防治法。 -/
def waterReferral (itemViolation illegalDischarge pollutingWaste : Bool) : Bool := itemViolation && (illegalDischarge || pollutingWaste)
theorem waterReferralRule (d w : Bool) : waterReferral false d w = false := by simp [waterReferral]
example : waterReferral true false true = true := by decide
example : waterReferral true false false = false := by decide
```

</details>

> 第三十五条　违反本条例第十六条第四项规定，规模化养殖畜禽的，依照《畜禽规模养殖污染防治条例》的规定予以处罚。

[第 35 条 · 养殖处罚转致 · 查看 Lean 形式化](崇左市左江花山岩画文化景观保护条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养殖处罚转致。违反第十六条第四项而规模化养殖畜禽的，适用相应污染防治条例处罚。 -/
def livestockReferral (itemViolation largeScaleLivestock : Bool) : Bool := itemViolation && largeScaleLivestock
theorem livestockReferralRule (v : Bool) : livestockReferral v false = false := by simp [livestockReferral]
example : livestockReferral true true = true := by decide
example : livestockReferral false true = false := by decide
```

</details>

### [崇左市旅游民宿促进条例](https://flk.npc.gov.cn/detail?id=ff808181968021090196b2c1db852209)

索引公布日 2024-12-09，施行日 2025-01-01。

> 第二十三条　旅游民宿经营者应当依法保护消费者隐私，除依法向相关管理部门提供住宿数据外，对登记入住人员的个人信息应当严格保密，不得泄露、出售或者非法向他人提供；不得非法采集个人隐私信息。

[第 23 条 · 登记入住个人信息保密与住宿数据提供例外 · 查看 Lean 形式化](崇左市旅游民宿促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记入住个人信息保密与住宿数据提供例外。对外提供登记入住人员个人信息，仅模型化依法向相关管理部门提供住宿数据的例外。 -/
def fallsUnderLodgingDataException (lodgingData competentRecipient providedLawfully : Bool) : Bool :=
  lodgingData && competentRecipient && providedLawfully

theorem exceptionRequiresCompetentRecipient (lodgingData providedLawfully : Bool) :
    fallsUnderLodgingDataException lodgingData false providedLawfully = false := by
  simp [fallsUnderLodgingDataException]

example : fallsUnderLodgingDataException true true true = true := by decide
example : fallsUnderLodgingDataException true true false = false := by decide
```

</details>

### [崇左市烟花爆竹燃放管理条例](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca27af710e6f)

索引公布日 2021-04-18，施行日 2021-05-01。

> 第三条　烟花爆竹燃放管理应当坚持教育引导、严格管控、综合治理的原则。

[第 3 条 · 治理原则 · 查看 Lean 形式化](崇左市烟花爆竹燃放管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 治理原则。并行体现教育、管控与综合治理。 -/
def principles (education control integrated : Bool) : Bool := education && control && integrated
theorem principlesRule (e i : Bool) : principles e false i = false := by simp [principles]
example : principles true true true = true := by decide
example : principles true false true = false := by decide
```

</details>

> 第五条　公安机关负责烟花爆竹燃放的公共安全管理工作，组织查处非法燃放烟花爆竹行为。
> 应急管理、教育、民政、生态环境、住房城乡建设、交通运输、市场监督管理、城乡综合执法管理、气象等部门，应当按照各自职责做好烟花爆竹燃放的监督管理工作。

[第 5 条 · 公安职责 · 查看 Lean 形式化](崇左市烟花爆竹燃放管理条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安职责。公安承担公共安全管理及组织查处职责。 -/
def policeRemit (police safety enforcement : Bool) : Bool := police && (safety || enforcement)
theorem policeRemitRule (s e : Bool) : policeRemit false s e = false := by simp [policeRemit]
example : policeRemit true false true = true := by decide
example : policeRemit false true true = false := by decide
```

</details>

> 第六条　村（居）民委员会、物业服务人应当协助乡镇人民政府、街道办事处做好本管理服务区域范围内的烟花爆竹燃放管理工作。
> 鼓励村（居）民委员会和业主委员会将燃放烟花爆竹的相关内容纳入村规民约、居民公约、业主规约。

[第 6 条 · 属地协助 · 查看 Lean 形式化](崇左市烟花爆竹燃放管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 属地协助。村居委会或物业服务人在本管理服务区域内协助乡镇或街道。 -/
def localAssistance (committee property inArea : Bool) : Bool := (committee || property) && inArea
theorem localAssistanceRule (c p : Bool) : localAssistance c p false = false := by simp [localAssistance]
example : localAssistance false true true = true := by decide
example : localAssistance true false false = false := by decide
```

</details>

> 第七条　市、县级人民政府及其有关部门，乡（镇）人民政府、街道办事处，应当组织开展烟花爆竹燃放管理的宣传教育。
> 广播、电视、报刊、互联网等媒体应当做好依法燃放烟花爆竹的宣传工作。
> 中小学校应当加强对学生烟花爆竹燃放安全知识的教育。

[第 7 条 · 宣传教育 · 查看 Lean 形式化](崇左市烟花爆竹燃放管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣传教育。政府及部门组织宣传教育，媒体宣传，中小学校教育学生。 -/
def educationDuties (gov media school organized publicized taught : Bool) : Bool := (!gov || organized) && (!media || publicized) && (!school || taught)
theorem educationDutiesRule (o p : Bool) : educationDuties false false true o p false = false := by simp [educationDuties]
example : educationDuties true true true true true true = true := by decide
example : educationDuties true true true true true false = false := by decide
```

</details>

> 第八条　市、县级人民政府应当根据实际情况划定禁止燃放烟花爆竹的区域，并向社会公布。
> 在禁止燃放烟花爆竹的区域内，任何单位和个人不得销售、燃放烟花爆竹。

[第 8 条 · 划区及公布 · 查看 Lean 形式化](崇左市烟花爆竹燃放管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 划区及公布。市县级政府划定并公布禁放区域。 -/
def publishedZone (cityCounty designated published : Bool) : Bool := cityCounty && designated && published
theorem publishedZoneRule (g d : Bool) : publishedZone g d false = false := by simp [publishedZone]
example : publishedZone true true true = true := by decide
example : publishedZone true true false = false := by decide
```

</details>

> 第九条　在禁止燃放烟花爆竹的区域外，市、县级人民政府可以根据实际情况规定禁止燃放烟花爆竹的时段、区域，并向社会公布。

[第 9 条 · 额外限制公告 · 查看 Lean 形式化](崇左市烟花爆竹燃放管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 额外限制公告。在已划定禁放区域之外，市县级政府可规定额外禁放时段或区域并公布。 -/
def additionalRestriction (cityCounty outside timeOrArea published : Bool) : Bool := cityCounty && outside && timeOrArea && published
theorem additionalRestrictionRule (g t p : Bool) : additionalRestriction g false t p = false := by simp [additionalRestriction]
example : additionalRestriction true true true true = true := by decide
example : additionalRestriction true false true true = false := by decide
```

</details>

> 第十条　在禁止燃放烟花爆竹区域外的下列场所，禁止燃放烟花爆竹:
> （一）文物保护单位、博物馆、档案馆、图书馆、纪念馆等公共文化场所；
> （二）车站、码头、机场等交通枢纽，以及轨道交通设施、铁路线路安全保护区内；
> （三）易燃易爆物生产、储备单位和石油、天然气输送管道的安全保护区内；
> （四)粮食储备仓库、物流仓储等单位；
> （五）国家机关和事业单位办公区、产业园区办公区、医疗机构、幼儿园、学校、养老（儿童）福利机构；
> （六）山林、草场等重点防火区；
> （七）法律、法规、规章及市、县级人民政府规定的禁止燃放烟花爆竹的其他场所。
> 前款规定禁止燃放烟花爆竹的场所，县级人民政府应当组织设置明显的禁止燃放烟花爆竹警示标识。

[第 10 条 · 警示标识 · 查看 Lean 形式化](崇左市烟花爆竹燃放管理条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 警示标识。县级政府对条文所列禁放场所组织设置明显警示标识。 -/
def signCompliance (outside listed organized visible : Bool) : Bool := !(outside && listed) || (organized && visible)
theorem signComplianceRule (o : Bool) : signCompliance true true o false = false := by simp [signCompliance]
example : signCompliance true true true true = true := by decide
example : signCompliance true true true false = false := by decide
```

</details>

> 第十一条　污染天气预警期间，市、县级人民政府应当依据污染天气的预警等级，及时启动应急预案，根据应急需要采取禁止燃放烟花爆竹措施。

[第 11 条 · 预警预案 · 查看 Lean 形式化](崇左市烟花爆竹燃放管理条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预警预案。预警期间按等级及时启动预案，有应急需要时采取禁放措施。 -/
def alertResponse (alert basedOnLevel timely emergencyNeed restriction : Bool) : Bool := !alert || (basedOnLevel && timely && (!emergencyNeed || restriction))
theorem alertResponseRule (r : Bool) : alertResponse true true true true r = r := by simp [alertResponse]
example : alertResponse true true true false false = true := by decide
example : alertResponse true true true true false = false := by decide
```

</details>

> 第十二条　重大公共活动期间，需要在禁止燃放烟花爆竹区域或者时段内燃放烟花爆竹的，由市、县级人民政府决定并向社会公布；需要举办焰火晚会以及其他大型焰火燃放活动的，主办单位应当按照分级管理的规定，依法向公安机关提出申请，经许可方可燃放。

[第 12 条 · 行政决定和许可 · 查看 Lean 形式化](崇左市烟花爆竹燃放管理条例.lean#L104)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政决定和许可。重大活动涉及禁放区域或时段时须经市县级政府决定并公布，大型活动须经公安机关许可。 -/
def eventApproval (major restricted large decision published permit : Bool) : Bool := (!(major && restricted) || (decision && published)) && (!large || permit)
theorem eventApprovalRule (d p : Bool) : eventApproval true true true d p false = false := by simp [eventApproval]
example : eventApproval true true true true true true = true := by decide
example : eventApproval true true false true false true = false := by decide
```

</details>

> 第十五条　在禁止燃放烟花爆竹的区域、场所或者时段，提供庆典、殡仪、宴席等服务的经营者，应当在提供服务前告知服务对象禁止燃放烟花爆竹的相关规定，不得为其提供烟花爆竹燃放服务；对在其服务场所内违法燃放烟花爆竹的行为予以劝阻，不听劝阻的，应当及时向公安机关报告。

[第 15 条 · 经营者义务 · 查看 Lean 形式化](崇左市烟花爆竹燃放管理条例.lean#L114)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营者义务。禁放范围内须事先告知并不得提供燃放服务，服务场所内违法燃放须劝阻，劝阻无效须及时报告。 -/
def operatorCompliance (restricted notice provides violation dissuaded ignored reported : Bool) : Bool := (!restricted || (notice && !provides)) && (!violation || (dissuaded && (!ignored || reported)))
theorem operatorComplianceRule (r : Bool) : operatorCompliance true true false true true true r = r := by simp [operatorCompliance]
example : operatorCompliance true true false true true false false = true := by decide
example : operatorCompliance true true false true true true false = false := by decide
```

</details>

### [崇左市白头叶猴栖息地保护条例](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08ed90221d46)

索引公布日 2021-08-10，施行日 2021-10-01。

> 第十九条　禁止在白头叶猴栖息地范围内的坡积裙开荒垦植，已开荒垦植的，应当逐步退出，恢复原有植被。

[第 19 条 · 栖息地坡积裙既有开荒垦植处置 · 查看 Lean 形式化](崇左市白头叶猴栖息地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 栖息地坡积裙既有开荒垦植处置。处于栖息地范围内的坡积裙已经开荒垦植时，应逐步退出并恢复原有植被。 -/
def meetsRestorationDuty (inHabitat onColluvialApron alreadyCultivated phasedExit vegetationRestored : Bool) : Bool :=
  !(inHabitat && onColluvialApron && alreadyCultivated) ||
    (phasedExit && vegetationRestored)

theorem withdrawalAloneIsInsufficient :
    meetsRestorationDuty true true true true false = false := by decide

example : meetsRestorationDuty true true true true true = true := by decide
example : meetsRestorationDuty true true true false true = false := by decide
```

</details>

> 第三十条　本条例下列用语的含义：
> （一）坡积裙，是指在白头叶猴栖息的喀斯特石山斜坡下部和坡麓因面流作用堆积并围绕坡地边缘分布形成的裙边状地貌，是白头叶猴重要的活动区域。
> （二）生态廊道，是指连通白头叶猴栖息地并为了白头叶猴迁移、扩散、基因交流等需要而划定或者建造的通道。
> （三）夜宿地，是指白头叶猴夜间休息的场所。

[第 30 条 · 坡积裙的地貌条件 · 查看 Lean 形式化](崇左市白头叶猴栖息地保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 坡积裙的地貌条件。按喀斯特石山坡下部或坡麓位置、面流堆积及沿坡地边缘形成裙边状地貌识别。 -/
def isColluvialApron (atHabitatKarstSlopeBase fromSheetFlow skirtAlongEdge : Bool) : Bool :=
  atHabitatKarstSlopeBase && fromSheetFlow && skirtAlongEdge

theorem sheetFlowDepositionIsRequired (atSlopeBase skirtAlongEdge : Bool) :
    isColluvialApron atSlopeBase false skirtAlongEdge = false := by
  simp [isColluvialApron]

example : isColluvialApron true true true = true := by decide
example : isColluvialApron true true false = false := by decide
```

</details>

### [崇左市立法条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00)

按索引 2025-08-08 公布版本，2025-08-08 施行。

> 第四十条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。各部门、组织和公民提出的意见送常务委员会法制工作机构研究处理。

[第 40 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](崇左市立法条例.lean#L13)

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

> 第五十八条　在市人民代表大会常务委员会公报上刊登的地方性法规文本为标准文本。

[第 58 条 · 标准文本的认定 · 查看 Lean 形式化](崇左市立法条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 标准文本的认定。在市人大常委会公报上刊登的地方性法规文本为标准文本。 -/
def article58IsStandard (localRegulationText publishedInStandingCommitteeGazette : Bool) : Bool :=
  localRegulationText && publishedInStandingCommitteeGazette

theorem article58GazetteTextIsStandard :
    article58IsStandard true true = true := rfl

example : article58IsStandard true true = true := article58GazetteTextIsStandard
example : article58IsStandard true false = false := rfl
example : article58IsStandard false true = false := rfl
```

</details>

### [崇左市龙峡山保护条例](https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9e688340681)

索引公布日 2020-12-10，施行日 2021-01-01。

> 第十六条　龙峡山保护范围内禁止擅自引进、投放外来物种或者放生野生动物。因生态环境改造、生物防火隔离带建设等确需引入外来物种的，依法报经林业主管部门批准，办理检验检疫等相关手续。

[第 16 条 · 保护范围内确需引入外来物种的手续 · 查看 Lean 形式化](崇左市龙峡山保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内确需引入外来物种的手续。将保护范围内确需引入的情形与林业主管部门批准及检验检疫等相关手续相联系。 -/
def satisfiesIntroductionCondition (genuineNeed forestryApproval proceduresCompleted : Bool) : Bool :=
  genuineNeed && forestryApproval && proceduresCompleted

theorem forestryApprovalIsRequired (need completed : Bool) :
    satisfiesIntroductionCondition need false completed = false := by
  simp [satisfiesIntroductionCondition]

example : satisfiesIntroductionCondition true true true = true := by decide
example : satisfiesIntroductionCondition true true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [崇左市农村留守儿童关爱保护条例](原文/崇左市农村留守儿童关爱保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0821184e2ab4) | 33 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 未满周岁](条文补录101.lean#L13) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 并列两项任务](条文补录1101.lean#L26) · [第 6 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 9 条 · 鼓励事项](条文补录1501.lean#L26) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 11 条 · 分期最低次数核对](条文补录5701.lean#L11) · [第 12 条 · 及时办理](条文补录1201.lean#L13) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [15](崇左市农村留守儿童关爱保护条例.lean#L11) · [第 16 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 17 条 · 并列三项任务](条文补录1101.lean#L39) · [第 18 条 · 义务](行为规范001.lean#L12) · [第 19 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 26 条 · 义务](行为规范001.lean#L16) · [27](崇左市农村留守儿童关爱保护条例.lean#L21) · [第 28 条 · 立即办理](条文补录1201.lean#L26) · [29](崇左市农村留守儿童关爱保护条例.lean#L31) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 31 条 · 分句条件义务](条文补录601.lean#L40) · [第 32 条 · 法律法规转致](条文补录1001.lean#L26) · [第 33 条 · 何时开始施行](条文补录001.lean#L27) |
| [崇左市农贸市场管理条例](原文/崇左市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b6843bd4b2a73) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 义务](行为规范001.lean#L23) · [4](崇左市农贸市场管理条例.lean#L11) · [第 5 条 · 规划方案核对](条文补录1401.lean#L26) · [第 6 条 · 标准规范核对](条文补录1401.lean#L39) · [第 7 条 · 层级履行核对](条文补录4701.lean#L28) · [第 8 条 · 并列行为核对](条文补录2301.lean#L12) · [第 9 条 · 清单义务适用](条文补录2001.lean#L13) · [10](崇左市农贸市场管理条例.lean#L26) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L12) · [12](崇左市农贸市场管理条例.lean#L66) · [13](崇左市农贸市场管理条例.lean#L42) · [第 14 条 · 数量下限](条文补录101.lean#L24) · [第 15 条 · 鼓励事项](条文补录1501.lean#L40) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 17 条 · 条件义务](条文补录401.lean#L28) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 19 条 · 提前量](条文补录101.lean#L45) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 21 条 · 法律法规转致](条文补录1001.lean#L39) · [第 22 条 · 罚款区间](条文补录001.lean#L40) · [第 23 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [24](施行日期.lean#L1) |
| [崇左市壮族天琴艺术传承发展条例](原文/崇左市壮族天琴艺术传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a4fb31d3bb6) | 28 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L69) · [3](崇左市壮族天琴艺术传承发展条例.lean#L11) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 5 条 · 加强工作](条文补录1701.lean#L25) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 义务](行为规范001.lean#L53) · [第 8 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 10 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 11 条 · 加强工作](条文补录1701.lean#L38) · [第 12 条 · 并列三项任务](条文补录1101.lean#L52) · [第 13 条 · 层级履行核对](条文补录4701.lean#L43) · [第 14 条 · 义务](行为规范001.lean#L57) · [第 15 条 · 层级履行核对](条文补录4701.lean#L58) · [第 16 条 · 实施事项](条文补录1701.lean#L51) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 18 条 · 层级履行核对](条文补录4701.lean#L73) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 20 条 · 并列两项任务](条文补录1101.lean#L65) · [第 21 条 · 指导职责核对](条文补录2801.lean#L39) · [22](崇左市壮族天琴艺术传承发展条例.lean#L26) · [第 23 条 · 制定文件](条文补录1601.lean#L103) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 25 条 · 并列两项任务](条文补录1101.lean#L78) · [第 26 条 · 普遍禁止](条文补录701.lean#L27) · [第 27 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 28 条 · 何时开始施行](条文补录001.lean#L196) |
| [崇左市左江花山岩画文化景观保护条例](原文/崇左市左江花山岩画文化景观保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016653485ad1036c) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [2](崇左市左江花山岩画文化景观保护条例.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 义务](行为规范001.lean#L64) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 7 条 · 主体权利行使](条文补录901.lean#L12) · [第 8 条 · 衔接关系核对](条文补录2701.lean#L25) · [第 9 条 · 条件义务](条文补录401.lean#L54) · [第 10 条 · 制定文件](条文补录1601.lean#L116) · [11](崇左市左江花山岩画文化景观保护条例.lean#L22) · [第 12 条 · 义务](行为规范001.lean#L68) · [第 13 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 14 条 · 逐项禁令核对](条文补录4301.lean#L44) · [第 15 条 · 禁止行为](条文补录001.lean#L209) · [第 16 条 · 禁止行为](条文补录001.lean#L227) · [17](崇左市左江花山岩画文化景观保护条例.lean#L32) · [第 18 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 19 条 · 及时办理](条文补录1201.lean#L52) · [第 20 条 · 普遍禁止](条文补录701.lean#L40) · [第 21 条 · 义务](行为规范001.lean#L72) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 23 条 · 明示途径核对](条文补录2701.lean#L38) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 25 条 · 制定文件](条文补录1601.lean#L129) · [26](崇左市左江花山岩画文化景观保护条例.lean#L43) · [第 27 条 · 法律法规转致](条文补录1001.lean#L65) · [第 28 条 · 罚款区间](条文补录001.lean#L248) · [第 29 条 · 罚款区间](条文补录001.lean#L267) · [第 30 条 · 罚款上限](条文补录101.lean#L70) · [31](崇左市左江花山岩画文化景观保护条例.lean#L53) · [第 32 条 · 罚款区间](数值规则.lean#L29) · [第 33 条 · 倍数罚款](条文补录101.lean#L81) · [第 34 条 · 罚款区间](条文补录001.lean#L283) · [35](崇左市左江花山岩画文化景观保护条例.lean#L63) · [第 36 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 38 条 · 何时开始施行](条文补录15001.lean#L14) |
| [崇左市旅游民宿促进条例](原文/崇左市旅游民宿促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196b2c1db852209) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L85) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 5 条 · 按分工核对职责与协同记录](条文补录12601.lean#L43) · [第 6 条 · 义务](行为规范001.lean#L79) · [第 7 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 9 条 · 统筹职责核对](条文补录2801.lean#L52) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 13 条 · 会同办理](条文补录1201.lean#L65) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 16 条 · 建立与健全事项](条文补录1601.lean#L155) · [第 17 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 18 条 · 规定要求核对](条文补录1401.lean#L78) · [第 19 条 · 并列两项任务](条文补录1101.lean#L91) · [第 20 条 · 义务](行为规范001.lean#L83) · [第 21 条 · 义务](行为规范001.lean#L87) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [23](崇左市旅游民宿促进条例.lean#L11) · [第 24 条 · 禁止行为](条文补录001.lean#L296) · [第 25 条 · 法律法规转致](条文补录1001.lean#L91) · [第 26 条 · 任一情形](条文补录001.lean#L312) · [第 27 条 · 何时开始施行](条文补录001.lean#L329) |
| [崇左市烟花爆竹燃放管理条例](原文/崇左市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca27af710e6f) | 21 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L102) · [3](崇左市烟花爆竹燃放管理条例.lean#L11) · [第 4 条 · 并列三项任务](条文补录1101.lean#L104) · [5](崇左市烟花爆竹燃放管理条例.lean#L21) · [6](崇左市烟花爆竹燃放管理条例.lean#L32) · [7](崇左市烟花爆竹燃放管理条例.lean#L43) · [8](崇左市烟花爆竹燃放管理条例.lean#L55) · [9](崇左市烟花爆竹燃放管理条例.lean#L66) · [10](崇左市烟花爆竹燃放管理条例.lean#L76) · [11](崇左市烟花爆竹燃放管理条例.lean#L94) · [12](崇左市烟花爆竹燃放管理条例.lean#L104) · [第 13 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L11) · [第 14 条 · 条件义务](条文补录401.lean#L67) · [15](崇左市烟花爆竹燃放管理条例.lean#L114) · [第 16 条 · 及时办理](条文补录1201.lean#L78) · [第 17 条 · 责任转致核对](条文补录3301.lean#L12) · [第 18 条 · 罚款区间](数值规则.lean#L42) · [第 19 条 · 罚款区间](条文补录001.lean#L342) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 21 条 · 何时开始施行](条文补录001.lean#L355) |
| [崇左市白头叶猴栖息地保护条例](原文/崇左市白头叶猴栖息地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08ed90221d46) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域及另有规定](条文补录301.lean#L118) · [第 3 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 加强工作](条文补录1701.lean#L64) · [第 6 条 · 义务](行为规范001.lean#L94) · [第 7 条 · 义务](行为规范001.lean#L98) · [第 8 条 · 义务](行为规范001.lean#L102) · [第 9 条 · 加强工作](条文补录1701.lean#L77) · [第 10 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 11 条 · 义务](行为规范001.lean#L106) · [第 12 条 · 履行方式限定核对](条文补录6201.lean#L42) · [第 13 条 · 及时办理](条文补录1201.lean#L91) · [第 14 条 · 条件义务](条文补录401.lean#L80) · [第 15 条 · 并列依据核对](条文补录2301.lean#L26) · [第 16 条 · 义务](行为规范001.lean#L110) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 18 条 · 两项禁止](条文补录601.lean#L53) · [19](崇左市白头叶猴栖息地保护条例.lean#L11) · [第 20 条 · 清单禁止适用](条文补录2001.lean#L27) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 22 条 · 分句条件义务](条文补录601.lean#L66) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 24 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 25 条 · 法律法规转致](条文补录1001.lean#L117) · [第 26 条 · 罚款区间](数值规则.lean#L55) · [第 27 条 · 罚款区间](条文补录001.lean#L368) · [第 28 条 · 罚款区间](条文补录001.lean#L387) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L130) · [30](崇左市白头叶猴栖息地保护条例.lean#L26) · [第 31 条 · 何时开始施行](条文补录14201.lean#L14) |
| [崇左市立法条例](原文/崇左市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 4 条 · 义务](行为规范001.lean#L117) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 6 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 8 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 9 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 11 条 · 义务](行为规范001.lean#L121) · [第 12 条 · 义务](行为规范001.lean#L125) · [第 13 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 15 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 16 条 · 事前履责分支核对](条文补录3701.lean#L26) · [第 17 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 18 条 · 组织职责核对](条文补录2801.lean#L65) · [第 19 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 21 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 22 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 23 条 · 派员职责核对](条文补录2801.lean#L78) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 26 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 27 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 28 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 29 条 · 过半数](条文补录101.lean#L95) · [第 30 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 31 条 · 条件义务](条文补录401.lean#L93) · [第 32 条 · 条件义务](条文补录401.lean#L106) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 34 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 35 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 36 条 · 派员职责核对](条文补录2801.lean#L91) · [第 37 条 · 条件义务](条文补录401.lean#L119) · [第 38 条 · 阶段义务](条文补录501.lean#L28) · [第 39 条 · 报告报送要求](条文补录2401.lean#L11) · [40](崇左市立法条例.lean#L13) · [第 41 条 · 事前授权分支核对](条文补录3701.lean#L54) · [第 42 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 43 条 · 过半数](条文补录101.lean#L108) · [第 44 条 · 可选决策程序](条文补录3101.lean#L68) · [第 45 条 · 可选办理方式](条文补录3101.lean#L82) · [第 46 条 · 决定审批主体](条文补录2201.lean#L12) · [第 47 条 · 可选决策程序](条文补录3101.lean#L96) · [第 48 条 · 日数余量](条文补录001.lean#L400) · [第 49 条 · 条件义务](条文补录401.lean#L132) · [第 50 条 · 办理管理主体](条文补录2201.lean#L25) · [第 51 条 · 任一情形](条文补录001.lean#L414) · [第 52 条 · 限定方式与选择办理](条文补录13801.lean#L11) · [第 53 条 · 送交审议或审核与办理记录](条文补录11601.lean#L13) · [第 54 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 55 条 · 日数余量](条文补录001.lean#L429) · [第 56 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 57 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [58](崇左市立法条例.lean#L43) · [第 59 条 · 直接负责事项](条文补录801.lean#L41) · [第 60 条 · 条件义务](条文补录401.lean#L145) · [第 61 条 · 日数余量](条文补录001.lean#L443) · [第 62 条 · 条件与行为同案核对](条文补录8201.lean#L26) · [第 63 条 · 主体许可行为](条文补录901.lean#L25) · [第 64 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 65 条 · 条件义务](条文补录401.lean#L158) · [第 66 条 · 义务](行为规范001.lean#L129) · [第 67 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 68 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 69 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 70 条 · 加强工作](条文补录1701.lean#L90) · [第 71 条 · 可选委托、授权及邀请](条文补录3101.lean#L110) · [第 72 条 · 何时开始施行](条文补录14201.lean#L28) |
| [崇左市龙峡山保护条例](原文/崇左市龙峡山保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9e688340681) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 职责分工事项](条文补录801.lean#L71) · [第 6 条 · 主体权利行使](条文补录901.lean#L51) · [第 7 条 · 义务](行为规范001.lean#L151) · [第 8 条 · 义务](行为规范001.lean#L155) · [第 9 条 · 义务](行为规范001.lean#L159) · [第 10 条 · 义务](行为规范001.lean#L163) · [第 11 条 · 义务](行为规范001.lean#L167) · [第 12 条 · 办理程度核对](条文补录2501.lean#L39) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 14 条 · 阶段义务](条文补录501.lean#L41) · [第 15 条 · 及时办理](条文补录1201.lean#L104) · [16](崇左市龙峡山保护条例.lean#L11) · [第 17 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 18 条 · 禁止行为](条文补录001.lean#L470) · [第 19 条 · 条件义务](条文补录401.lean#L171) · [第 20 条 · 罚款区间](条文补录001.lean#L493) · [第 21 条 · 罚款区间](条文补录001.lean#L512) · [第 22 条 · 罚款区间](条文补录001.lean#L525) · [第 23 条 · 罚款区间](数值规则.lean#L85) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 25 条 · 法律法规转致](条文补录1001.lean#L169) · [第 26 条 · 何时开始施行](条文补录001.lean#L538) |
| [崇左市优化营商环境规定](原文/崇左市优化营商环境规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb40190529262330ba4) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 阶段禁止](条文补录501.lean#L15) · [第 3 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 5 条 · 鼓励事项](条文补录1501.lean#L12) · [第 6 条 · 加强工作](条文补录1701.lean#L12) · [第 7 条 · 健全或完善事项](条文补录1601.lean#L12) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 10 条 · 制定文件](条文补录1601.lean#L38) · [第 11 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 13 条 · 层级履行核对](条文补录4701.lean#L13) · [第 14 条 · 并列两项任务](条文补录1101.lean#L13) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 16 条 · 并列义务](条文补录401.lean#L15) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 18 条 · 推动职责核对](条文补录2801.lean#L13) · [第 19 条 · 何时开始施行](条文补录001.lean#L14) |
| [崇左市城市建筑垃圾管理条例](原文/崇左市城市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f37eb8e00c0) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域边界与适用事项比对](条文补录14801.lean#L11) · [第 3 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 4 条 · 职责分工事项](条文补录801.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L30) · [第 6 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 8 条 · 行动优先性核对](条文补录2501.lean#L13) · [第 9 条 · 工作日数余量](条文补录001.lean#L55) · [第 10 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L34) · [第 12 条 · 日数余量](条文补录001.lean#L74) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 14 条 · 期限余量](数值规则.lean#L11) · [第 15 条 · 禁止](行为规范001.lean#L38) · [第 16 条 · 社会公开](条文补录1201.lean#L39) · [第 17 条 · 工作日数余量](条文补录001.lean#L89) · [第 18 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L12) · [第 19 条 · 分项义务](条文补录301.lean#L50) · [第 20 条 · 提前量](条文补录101.lean#L58) · [第 21 条 · 条件义务](条文补录401.lean#L41) · [第 22 条 · 义务](行为规范001.lean#L42) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 24 条 · 义务](行为规范001.lean#L46) · [第 25 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 26 条 · 法律法规转致](条文补录1001.lean#L52) · [第 27 条 · 任一情形](条文补录001.lean#L108) · [第 28 条 · 罚款区间](条文补录001.lean#L124) · [第 29 条 · 任一情形](条文补录001.lean#L137) · [第 30 条 · 罚款区间](条文补录001.lean#L155) · [第 31 条 · 任一情形](条文补录001.lean#L168) · [第 32 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 33 条 · 何时开始施行](条文补录001.lean#L183) |
| [崇左市经营性露天烧烤管理规定](原文/崇左市经营性露天烧烤管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d821ec018210797e991cf3) | 13 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L136) · [第 3 条 · 职责分工事项](条文补录801.lean#L56) · [第 4 条 · 义务](行为规范001.lean#L136) · [第 5 条 · 义务](行为规范001.lean#L140) · [第 6 条 · 分项义务](条文补录301.lean#L152) · [第 7 条 · 分句条件义务](条文补录601.lean#L79) · [第 8 条 · 义务](行为规范001.lean#L144) · [第 9 条 · 主体权利行使](条文补录901.lean#L38) · [第 10 条 · 罚款区间](数值规则.lean#L68) · [第 11 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 12 条 · 法律法规转致](条文补录1001.lean#L143) · [第 13 条 · 何时开始施行](条文补录001.lean#L457) |
