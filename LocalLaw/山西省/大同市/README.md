# 大同市地方性法规

[返回山西省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 69 件**　共归档 69 件，其中 3 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 2,394 / 2,394 个可计条号，其中 2,329 条涉及具体规则，另有 65 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [云冈石窟保护条例](https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d)

索引公布日 2019-08-09，施行日 2019-10-01。

> 第八条　云冈石窟保护范围为以云冈石窟为中心，由内向外划分为保护区、建设控制地带和环境协调区。

[第 8 条 · 全文 · 查看 Lean 形式化](云冈石窟保护条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。由内至外为保护区、建设控制地带和环境协调区。 -/
inductive HeritageZone8 where
  | protectedArea | constructionControl | environmentalCoordination
def zoneOrder8 : HeritageZone8 → Nat
  | .protectedArea => 0
  | .constructionControl => 1
  | .environmentalCoordination => 2
theorem controlZoneOutsideCore8 : zoneOrder8 .protectedArea < zoneOrder8 .constructionControl := by decide
example : zoneOrder8 .constructionControl < zoneOrder8 .environmentalCoordination := by decide
example : ¬ zoneOrder8 .environmentalCoordination < zoneOrder8 .constructionControl := by decide
```

</details>

> 第十条　云冈石窟建设控制地带：东至西梁中脊，南、西南至晋华宫矿铁路，北至鲁班窑石窟北侧—云冈变电站连线。

[第 10 条 · 全文 · 查看 Lean 形式化](云冈石窟保护条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。建设控制地带以西梁中脊、晋华宫矿铁路及北侧法定连线为界。 -/
def insideConstructionControl10 (withinEastXiliangRidge withinRailwaySouthSouthwest withinNorthLink : Bool) : Bool := withinEastXiliangRidge && withinRailwaySouthSouthwest && withinNorthLink
theorem insideConstructionControl10Positive : insideConstructionControl10 true true true = true := rfl
example : insideConstructionControl10 true true true = true := rfl
example : insideConstructionControl10 true false true = false := rfl
```

</details>

> 第十一条　云冈石窟环境协调区：东至小站建成区西界，西至焦山石窟以西约一点五公里的十里河支流，南、北以十里河两岸丘陵冈顶的第一层山脊连线为界。

[第 11 条 · 全文 · 查看 Lean 形式化](云冈石窟保护条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。环境协调区位于东侧建成区西界、西侧十里河支流及南北两岸首层山脊之间。 -/
def insideCoordinationZone11 (withinEastBuiltUpEdge withinWestTributary withinSouthRidge withinNorthRidge : Bool) : Bool := withinEastBuiltUpEdge && withinWestTributary && withinSouthRidge && withinNorthRidge
theorem insideCoordinationZone11Positive : insideCoordinationZone11 true true true true = true := rfl
example : insideCoordinationZone11 true true true true = true := rfl
example : insideCoordinationZone11 true true false true = false := rfl
```

</details>

> 第十三条　云冈石窟环境协调区内，不得新建、改建、扩建有环境污染的企业，不得建设光伏发电站、风力发电站等与云冈石窟不相协调的建筑物。
> 在云冈石窟环境协调区砍伐林木，应当经林业主管部门批准后实施。

[第 13 条 · 第一款 · 查看 Lean 形式化](云冈石窟保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。在云冈石窟环境协调区内，新建、改建、扩建有环境污染的企业，或者建设与云冈石窟不相协调的建筑物，均属于该款禁止的建设。 -/
def prohibitedConstruction
    (inCoordinationZone enterpriseConstruction pollutingEnterprise
      incompatibleBuildingConstruction : Bool) : Bool :=
  inCoordinationZone &&
    ((enterpriseConstruction && pollutingEnterprise) || incompatibleBuildingConstruction)

theorem pollutingEnterpriseReconstructionIsProhibited (incompatibleBuildingConstruction : Bool) :
    prohibitedConstruction true true true incompatibleBuildingConstruction = true := by
  rfl

example : prohibitedConstruction true false false true = true := by decide
example : prohibitedConstruction false true true true = false := by decide
example : prohibitedConstruction true true false false = false := by decide
```

</details>

> 第三十二条　云冈石窟旅游门票收入应当全部上缴财政，主要用于云冈石窟文物保护。任何部门、单位或者个人不得侵占、挪用，使用情况接受财政、审计及市文物主管部门的监督。

[第 32 条 · 第一句上缴财政部分 · 查看 Lean 形式化](云冈石窟保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一句上缴财政部分。云冈石窟旅游门票收入须全部上缴财政，以同一货币单位比较应缴门票收入与其中已上缴财政的金额。 -/
def tourismTicketRevenueFullyRemitted (revenue remittedFromRevenue : Nat) : Prop :=
  remittedFromRevenue = revenue

theorem positiveUnremittedRevenueFailsFullRemittance (remitted outstanding : Nat)
    (h : 0 < outstanding) :
    ¬ tourismTicketRevenueFullyRemitted (remitted + outstanding) remitted := by
  unfold tourismTicketRevenueFullyRemitted
  exact Nat.ne_of_lt (Nat.lt_add_of_pos_right h)

example : tourismTicketRevenueFullyRemitted 100 100 := by rfl
example : ¬ tourismTicketRevenueFullyRemitted 100 99 := by
  unfold tourismTicketRevenueFullyRemitted
  decide
```

</details>

### [大同土林保护条例](https://flk.npc.gov.cn/detail?id=ff8080817703add201773c9d776e468e)

索引公布日 2020-08-03，施行日 2020-10-01。

> 第十条　大同土林保护范围内禁止下列活动：
> （一）爆破、挖掘、采砂、开荒、修坟立碑；
> （二）修建储存易燃易爆物品、危险化学品、放射性物品等危险物品的设施；
> （三）在景物或者设施上刻划、涂污；
> （四）随地吐痰、便溺，乱扔垃圾；
> （五）移动或者破坏保护区碑石、界标；
> （六）攀折花草树木、践踏草坪；
> （七）捕猎野生保护动物；
> （八）其他破坏土林资源和环境的行为。

[第 10 条 · 第十条第三至四项 · 查看 Lean 形式化](大同土林保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十条第三至四项。在大同土林保护范围内禁止在景物或设施上刻划、涂污，以及随地吐痰、便溺或乱扔垃圾。 -/
def art10Prohibited (inArea marks defaces spits relievesSelf litters : Bool) : Bool :=
  inArea && (marks || defaces || spits || relievesSelf || litters)

theorem litteringInProtectedArea (marks defaces spits relievesSelf : Bool) :
    art10Prohibited true marks defaces spits relievesSelf true = true := by
  simp [art10Prohibited]

example : art10Prohibited true false true false false false = true := by decide
example : art10Prohibited false false true false false true = false := by decide
```

</details>

> 第十一条　在重点保护区除遵守本条例第十条规定外，还禁止下列活动：
> （一）建设宾馆、培训中心、疗养院等与保护风景名胜资源无关的建筑物、构筑物；
> （二）擅自修建憩息站点、人行步道、旅游栈道，铺设电缆等设施；
> （三）除批准的科学考察外，擅自离开人行步道进入保护区，攀爬土林；
> （四）野炊、燃放烟花爆竹等野外用火。

[第 11 条 · 第十一条第一至二项 · 查看 Lean 形式化](大同土林保护条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十一条第一至二项。重点保护区内禁止建设与风景名胜资源保护无关的建筑物、构筑物，也禁止擅自修建或铺设条文第二项所列设施。 -/
def art11ConstructionProhibited
    (inKeyZone buildsUnrelatedStructure buildsListedFacility authorized : Bool) : Bool :=
  inKeyZone && (buildsUnrelatedStructure || (buildsListedFacility && !authorized))

theorem unrelatedConstructionIsProhibited (buildsListedFacility authorized : Bool) :
    art11ConstructionProhibited true true buildsListedFacility authorized = true := by
  simp [art11ConstructionProhibited]

example : art11ConstructionProhibited true false true false = true := by decide
example : art11ConstructionProhibited true false true true = false := by decide
```

</details>

> 第十二条　在大同土林保护范围内进行下列活动，应当经土林管理机构审核同意后，依照有关法律、法规的规定报有关部门批准：
> （一）设置、张贴商业广告；
> （二）举办大型游乐等活动；
> （三）进行科学考察、影视剧拍摄；
> （四）改变水资源、水环境自然状态；
> （五）砍伐、移植树木；
> （六）其他影响生态和景观的活动。

[第 12 条 · 第十二条审核与批准程序 · 查看 Lean 形式化](大同土林保护条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十二条审核与批准程序。在保护范围内进行第十二条所列活动，须在土林管理机构审核同意后报有关部门批准。以自然数表示程序事件的先后顺序，缺少该事件时以 none 表示。 -/
def art12ProcedureMet (inArea listedActivity : Bool)
    (reviewConsent submission approval : Option Nat) : Bool :=
  if inArea && listedActivity then
    match reviewConsent, submission, approval with
    | some r, some s, some a => decide (r < s ∧ s < a)
    | _, _, _ => false
  else true

theorem submissionBeforeReviewFails (r s a : Nat) (h : s < r) :
    art12ProcedureMet true true (some r) (some s) (some a) = false := by
  simp [art12ProcedureMet, Nat.not_lt_of_ge (Nat.le_of_lt h)]

example : art12ProcedureMet true true (some 1) (some 2) (some 3) = true := by decide
example : art12ProcedureMet true true (some 1) (some 2) none = false := by decide
```

</details>

> 第二十一条　大同土林景区的门票收入以及筹集的资金，优先用于大同土林的保护、管理以及基础设施建设。

[第 21 条 · 土林景区资金优先用途 · 查看 Lean 形式化](大同土林保护条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 土林景区资金优先用途。门票收入和筹集资金优先用于土林保护、管理和基础设施建设 -/
def datongEarthForestRevenuePriority (earthForestTicketRevenue raisedFunds conservation management infrastructure : Bool) : Bool :=
  (earthForestTicketRevenue || raisedFunds) && (conservation || management || infrastructure)

theorem datongEarthForestRevenuePriorityBoundary :
    datongEarthForestRevenuePriority true true true true true = true ∧ datongEarthForestRevenuePriority false false true true true = false := by decide

example : datongEarthForestRevenuePriority true true true true true = true := by decide
example : datongEarthForestRevenuePriority false false true true true = false := by decide
```

</details>

### [大同市乡镇人民代表大会工作条例](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d)

索引公布日 2019-08-09，施行日 2019-10-01。

> 第六条　乡、镇人民代表大会会议每年一般应当举行两次。
> 经过五分之一以上代表提议，可以临时召开人民代表大会会议。

[第 6 条 · 乡镇人民代表大会临时会议的代表联名门槛 · 查看 Lean 形式化](大同市乡镇人民代表大会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡镇人民代表大会临时会议的代表联名门槛。五分之一以上代表提议时，可以临时召开会议。 -/
def temporarySessionProposalThreshold (proposing total : Nat) : Prop :=
  0 < total ∧ total ≤ 5 * proposing

theorem exactFifthQualifiesForTemporarySession (proposing : Nat)
    (positive : 0 < 5 * proposing) :
    temporarySessionProposalThreshold proposing (5 * proposing) :=
  ⟨positive, Nat.le_refl _⟩

example : temporarySessionProposalThreshold 6 30 := by
  unfold temporarySessionProposalThreshold
  decide
example : ¬ temporarySessionProposalThreshold 5 30 := by
  unfold temporarySessionProposalThreshold
  decide
```

</details>

> 第八条　乡、镇人民代表大会会议的会期，由主席团根据会议的议程决定，每年的第一次会议时间一般不应当少于二天，第二次会议时间一般不应当少于一天。

[第 8 条 · 乡镇人民代表大会每年第一次及第二次会议的一般会期 · 查看 Lean 形式化](大同市乡镇人民代表大会工作条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡镇人民代表大会每年第一次及第二次会议的一般会期。每年第一次会议的一般会期下限是二天，第二次是一天。 -/
inductive AnnualSession where
  | first
  | second

def meetsOrdinarySessionMinimum (session : AnnualSession) (days : Nat) : Prop :=
  match session with
  | .first => 2 ≤ days
  | .second => 1 ≤ days

theorem firstSessionMinimumImpliesSecondSessionMinimum (days : Nat)
    (first : meetsOrdinarySessionMinimum .first days) :
    meetsOrdinarySessionMinimum .second days :=
  Nat.le_trans (by decide : 1 ≤ 2) first

example : meetsOrdinarySessionMinimum .first 2 := by
  unfold meetsOrdinarySessionMinimum
  decide
example : ¬ meetsOrdinarySessionMinimum .first 1 := by
  unfold meetsOrdinarySessionMinimum
  decide
example : meetsOrdinarySessionMinimum .second 1 := by
  unfold meetsOrdinarySessionMinimum
  decide
```

</details>

### [大同市人民代表大会常务委员会人事任免办法](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3)

索引公布日 2025-04-02，施行日 2025-04-02。

> 第五条　在市人民代表大会闭会期间，在市长、市监委主任、市中级人民法院院长、市人民检察院检察长因故不能担任职务的时候，在副职领导人员中决定一名代理的人选，决定代理检察长应当报省人民检察院和省人民代表大会常务委员会备案。

[第 5 条 · 代理检察长报备 · 查看 Lean 形式化](大同市人民代表大会常务委员会人事任免办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代理检察长报备。决定代理检察长须同时报省人民检察院及省人大常委会备案 -/
def actingChiefProcuratorFiled (provincialProcuratorate provincialStandingCommittee : Bool) : Bool :=
  provincialProcuratorate && provincialStandingCommittee

theorem procuratorateFilingAloneInsufficient :
    actingChiefProcuratorFiled true false = false := rfl

example : actingChiefProcuratorFiled true true = true := rfl
example : actingChiefProcuratorFiled false true = false := rfl
```

</details>

> 第二十一条　提请市人大常委会决定任命、任命、批准任命的地方国家机关工作人员未获通过时，可根据工作需要和本人条件，经进一步协商后，由提请机关在以后的市人大常委会会议时继续提名。如果两次提名未获通过，在一年以内不得再提名为同一职务的人选。

[第 21 条 · 再次提名限制 · 查看 Lean 形式化](大同市人民代表大会常务委员会人事任免办法.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 再次提名限制。同一职务两次提名未获通过后，一年以内不得再提名；一年以内由已按适用口径核定的布尔值表示 -/
def nominationBar (failedNominations : Nat) (samePost withinOneYear : Bool) : Bool :=
  decide (2 ≤ failedNominations) && samePost && withinOneYear

theorem twoFailedNominationsBarSamePost :
    nominationBar 2 true true = true := rfl

example : nominationBar 1 true true = false := rfl
example : nominationBar 2 false true = false := rfl
example : nominationBar 2 true false = false := rfl
```

</details>

### [大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fa1fa5131f39)

索引公布日 2019-08-09，施行日 2019-10-01。

> 第一条　根据《[中华人民共和国宪法](http://law.npc.gov.cn:87/page/secondbrw.cbs?rid=55&order=1&result=c%3A%5Ctemp%5Ctbs%5CC085052%2Etmp&page=Compindextitle&f=&field=&transword=+%B4%F3%CD%AC%CA%D0%C8%CB%C3%F1%B4%FA%B1%ED%B4%F3%BB%E1%B3%A3%CE%F1%CE%AF%D4%B1%BB%E1%BC%D3%C7%BF%CD%AC%B4%FA%B1%ED%C1%AA%CF%B5%B3%E4%B7%D6%B7%A2%BB%D3%B4%FA%B1%ED%D7%F7%D3%C3%B5%C4%B0%EC%B7%A8&dkall=0&code2=&OpenCondition=FULLTEXT%3D%27%23%CA%B1%D0%A7%D0%D4%3D%2A+AND+%28%23%B0%E4%B2%BC%CA%B1%BC%E4%3E%3D19981130+AND+%23%B0%E4%B2%BC%CA%B1%BC%E4%3C%3D20100308%29+AND+%28%B4%F3%CD%AC%CA%D0%C8%CB%C3%F1%B4%FA%B1%ED%B4%F3%BB%E1%B3%A3%CE%F1%CE%AF%D4%B1%BB%E1%BC%D3%C7%BF%CD%AC%B4%FA%B1%ED%C1%AA%CF%B5%B3%E4%B7%D6%B7%A2%BB%D3%B4%FA%B1%ED%D7%F7%D3%C3%B5%C4%B0%EC%B7%A8%2Ffld%3D%B1%EA%CC%E2%29%27##)》《[中华人民共和国全国人民代表大会和地方各级人民代表大会代表法](http://law.npc.gov.cn:87/page/secondbrw.cbs?rid=55&order=1&result=c%3A%5Ctemp%5Ctbs%5CC085052%2Etmp&page=Compindextitle&f=&field=&transword=+%B4%F3%CD%AC%CA%D0%C8%CB%C3%F1%B4%FA%B1%ED%B4%F3%BB%E1%B3%A3%CE%F1%CE%AF%D4%B1%BB%E1%BC%D3%C7%BF%CD%AC%B4%FA%B1%ED%C1%AA%CF%B5%B3%E4%B7%D6%B7%A2%BB%D3%B4%FA%B1%ED%D7%F7%D3%C3%B5%C4%B0%EC%B7%A8&dkall=0&code2=&OpenCondition=FULLTEXT%3D%27%23%CA%B1%D0%A7%D0%D4%3D%2A+AND+%28%23%B0%E4%B2%BC%CA%B1%BC%E4%3E%3D19981130+AND+%23%B0%E4%B2%BC%CA%B1%BC%E4%3C%3D20100308%29+AND+%28%B4%F3%CD%AC%CA%D0%C8%CB%C3%F1%B4%FA%B1%ED%B4%F3%BB%E1%B3%A3%CE%F1%CE%AF%D4%B1%BB%E1%BC%D3%C7%BF%CD%AC%B4%FA%B1%ED%C1%AA%CF%B5%B3%E4%B7%D6%B7%A2%BB%D3%B4%FA%B1%ED%D7%F7%D3%C3%B5%C4%B0%EC%B7%A8%2Ffld%3D%B1%EA%CC%E2%29%27##)》《山西省实施〈中华人民共和国全国人民代表大会和地方各级人民代表大会代表法〉办法》的有关规定，结合我市实际，制定本办法。

[第 1 条 · 制定依据和地方实际 · 查看 Lean 形式化](大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定依据和地方实际。列举宪法、代表法及山西省实施办法，并结合本市实际。 -/
def hasEnactmentBasis (constitution representativeLaw provincialMeasures localCircumstances : Bool) : Bool := constitution && representativeLaw && provincialMeasures && localCircumstances
theorem hasEnactmentBasisRequiresConstitution (constitution representativeLaw provincialMeasures localCircumstances : Bool) (h : hasEnactmentBasis constitution representativeLaw provincialMeasures localCircumstances = true) :
    constitution = true := by
  cases constitution <;> simp_all [hasEnactmentBasis]
example : hasEnactmentBasis true true true true = true := by decide
example : hasEnactmentBasis false true true true = false := by decide
```

</details>

> 第三条　为便于组织、便于活动，市人民代表大会代表按每个选举单位编一个大组，市直单位下派代表另编一个大组。各大组根据代表工作单位或者居住情况划编若干小组。

[第 3 条 · 代表编组 · 查看 Lean 形式化](大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表编组。每选举单位一个大组，市直下派代表另组，大组按工作单位或居住情况分小组。 -/
def compliesGrouping (onePerElectoralUnit separateAssignedGroup workplaceOrResidence : Bool) : Bool := onePerElectoralUnit && separateAssignedGroup && workplaceOrResidence
theorem compliesGroupingRequiresOnePerElectoralUnit (onePerElectoralUnit separateAssignedGroup workplaceOrResidence : Bool) (h : compliesGrouping onePerElectoralUnit separateAssignedGroup workplaceOrResidence = true) :
    onePerElectoralUnit = true := by
  cases onePerElectoralUnit <;> simp_all [compliesGrouping]
example : compliesGrouping true true true = true := by decide
example : compliesGrouping false true true = false := by decide
```

</details>

> 第四条　代表大组的任务和活动内容主要是：安排、组织代表小组的活动；组织代表小组长学习[宪法](http://law.npc.gov.cn:87/page/secondbrw.cbs?rid=55&order=1&result=c%3A%5Ctemp%5Ctbs%5CC085052%2Etmp&page=Compindextitle&f=&field=&transword=+%B4%F3%CD%AC%CA%D0%C8%CB%C3%F1%B4%FA%B1%ED%B4%F3%BB%E1%B3%A3%CE%F1%CE%AF%D4%B1%BB%E1%BC%D3%C7%BF%CD%AC%B4%FA%B1%ED%C1%AA%CF%B5%B3%E4%B7%D6%B7%A2%BB%D3%B4%FA%B1%ED%D7%F7%D3%C3%B5%C4%B0%EC%B7%A8&dkall=0&code2=&OpenCondition=FULLTEXT%3D%27%23%CA%B1%D0%A7%D0%D4%3D%2A+AND+%28%23%B0%E4%B2%BC%CA%B1%BC%E4%3E%3D19981130+AND+%23%B0%E4%B2%BC%CA%B1%BC%E4%3C%3D20100308%29+AND+%28%B4%F3%CD%AC%CA%D0%C8%CB%C3%F1%B4%FA%B1%ED%B4%F3%BB%E1%B3%A3%CE%F1%CE%AF%D4%B1%BB%E1%BC%D3%C7%BF%CD%AC%B4%FA%B1%ED%C1%AA%CF%B5%B3%E4%B7%D6%B7%A2%BB%D3%B4%FA%B1%ED%D7%F7%D3%C3%B5%C4%B0%EC%B7%A8%2Ffld%3D%B1%EA%CC%E2%29%27##)、法律、法规和党的政策，宣传市人民代表大会及其常务委员会的决议、决定；了解、掌握代表小组活动情况；总结交流代表活动经验；反映代表建议、批评和意见。

[第 4 条 · 代表大组主要职责 · 查看 Lean 形式化](大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表大组主要职责。代表大组主要职责 -/
def coversLargeGroupDuties (organizesSmallGroups trainsLeaders publicizesDecisions tracksActivities sharesExperience conveysFeedback : Bool) : Bool := organizesSmallGroups && trainsLeaders && publicizesDecisions && tracksActivities && sharesExperience && conveysFeedback
theorem coversLargeGroupDutiesRequiresOrganizesSmallGroups (organizesSmallGroups trainsLeaders publicizesDecisions tracksActivities sharesExperience conveysFeedback : Bool) (h : coversLargeGroupDuties organizesSmallGroups trainsLeaders publicizesDecisions tracksActivities sharesExperience conveysFeedback = true) :
    organizesSmallGroups = true := by
  cases organizesSmallGroups <;> simp_all [coversLargeGroupDuties]
example : coversLargeGroupDuties true true true true true true = true := by decide
example : coversLargeGroupDuties false true true true true true = false := by decide
```

</details>

> 第五条　代表小组的任务和活动内容主要是：组织代表学习[宪法](http://law.npc.gov.cn:87/page/secondbrw.cbs?rid=55&order=1&result=c%3A%5Ctemp%5Ctbs%5CC085052%2Etmp&page=Compindextitle&f=&field=&transword=+%B4%F3%CD%AC%CA%D0%C8%CB%C3%F1%B4%FA%B1%ED%B4%F3%BB%E1%B3%A3%CE%F1%CE%AF%D4%B1%BB%E1%BC%D3%C7%BF%CD%AC%B4%FA%B1%ED%C1%AA%CF%B5%B3%E4%B7%D6%B7%A2%BB%D3%B4%FA%B1%ED%D7%F7%D3%C3%B5%C4%B0%EC%B7%A8&dkall=0&code2=&OpenCondition=FULLTEXT%3D%27%23%CA%B1%D0%A7%D0%D4%3D%2A+AND+%28%23%B0%E4%B2%BC%CA%B1%BC%E4%3E%3D19981130+AND+%23%B0%E4%B2%BC%CA%B1%BC%E4%3C%3D20100308%29+AND+%28%B4%F3%CD%AC%CA%D0%C8%CB%C3%F1%B4%FA%B1%ED%B4%F3%BB%E1%B3%A3%CE%F1%CE%AF%D4%B1%BB%E1%BC%D3%C7%BF%CD%AC%B4%FA%B1%ED%C1%AA%CF%B5%B3%E4%B7%D6%B7%A2%BB%D3%B4%FA%B1%ED%D7%F7%D3%C3%B5%C4%B0%EC%B7%A8%2Ffld%3D%B1%EA%CC%E2%29%27##)、法律、法规和党的政策；宣传市人民代表大会及其常务委员会的决议、决定；组织代表就地、就近开展视察工作，了解法律、法规和市人民代表大会及其常务委员会决议、决定的贯彻实施情况；交流代表活动经验；了解群众的意见和要求，向代表大组或市人民代表大会常务委员会反映。

[第 5 条 · 代表小组主要职责 · 查看 Lean 形式化](大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法.lean#L105)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表小组主要职责。群众意见和要求向大组或市人大常委会反映。 -/
def coversSmallGroupDuties (organizesStudy publicizesDecisions inspectsLocally sharesExperience collectsAndConveysFeedback : Bool) : Bool := organizesStudy && publicizesDecisions && inspectsLocally && sharesExperience && collectsAndConveysFeedback
theorem coversSmallGroupDutiesRequiresOrganizesStudy (organizesStudy publicizesDecisions inspectsLocally sharesExperience collectsAndConveysFeedback : Bool) (h : coversSmallGroupDuties organizesStudy publicizesDecisions inspectsLocally sharesExperience collectsAndConveysFeedback = true) :
    organizesStudy = true := by
  cases organizesStudy <;> simp_all [coversSmallGroupDuties]
example : coversSmallGroupDuties true true true true true = true := by decide
example : coversSmallGroupDuties false true true true true = false := by decide
```

</details>

> 第六条　代表大组和小组的活动，按照市、县、区人民代表大会常务委员会主任会议的安排或本组较多数代表的意见进行。代表大组每半年，代表小组每季度至少活动一次。

[第 6 条 · 代表大组和小组活动安排及频次 · 查看 Lean 形式化](大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表大组和小组活动安排及频次。活动可依据适用的主任会议安排或本组较多数代表的意见进行，同时大组每半年和小组每季度均至少活动一次 -/
def groupActivityRequirement (fromDirectorsMeeting fromGroupOpinion : Bool)
    (activitiesInApplicablePeriod : Nat) : Prop :=
  (fromDirectorsMeeting = true ∨ fromGroupOpinion = true) ∧ 1 ≤ activitiesInApplicablePeriod

theorem groupActivitiesRequireFrequency (count : Nat) :
    (groupActivityRequirement true false count ↔ 1 ≤ count) ∧
    (groupActivityRequirement false true count ↔ 1 ≤ count) := by
  simp [groupActivityRequirement]

example : groupActivityRequirement true false 1 := by
  unfold groupActivityRequirement
  decide
example : groupActivityRequirement false true 1 := by
  unfold groupActivityRequirement
  decide
example : ¬ groupActivityRequirement true false 0 := by
  unfold groupActivityRequirement
  decide
example : ¬ groupActivityRequirement false false 1 := by
  unfold groupActivityRequirement
  decide
```

</details>

> 第八条　市人民代表大会常务委员会编印的《人大工作信息》《大同人大工作》寄发市人民代表大会代表。

[第 8 条 · 向市人大代表寄发两种刊物 · 查看 Lean 形式化](大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法.lean#L117)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向市人大代表寄发两种刊物。向市人大代表寄发两种刊物 -/
def completesMailing (workInformation datongWork : Bool) : Bool := workInformation && datongWork
theorem completesMailingRequiresWorkInformation (workInformation datongWork : Bool) (h : completesMailing workInformation datongWork = true) :
    workInformation = true := by
  cases workInformation <;> simp_all [completesMailing]
example : completesMailing true true = true := by decide
example : completesMailing false true = false := by decide
```

</details>

> 第十四条　市人民代表大会代表参加由本级人民代表大会或者其常务委员会安排的代表活动，代表所在单位按正常出勤对待，享受所在单位的工资和其他待遇；无固定收入的代表，根据实际情况由本级财政给予适当补贴。代表的活动经费，应当列入本级财政预算。

[第 14 条 · 参加本级人大或其常委会安排活动的代表待遇 · 查看 Lean 形式化](大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参加本级人大或其常委会安排活动的代表待遇。以参加活动和安排主体判断正常出勤待遇，对无固定收入者另外适用本级财政按实际情况给予适当补贴的规定 -/
def qualifyingRepresentativeActivity (participated legislature standingCommittee : Bool) : Bool :=
  participated && (legislature || standingCommittee)

def representativeSubsidyApplies
    (participated legislature standingCommittee hasFixedIncome : Bool) : Bool :=
  qualifyingRepresentativeActivity participated legislature standingCommittee && !hasFixedIncome

theorem eligibleRepresentativeSubsidy (legislature standingCommittee : Bool) :
    representativeSubsidyApplies true legislature standingCommittee false =
      (legislature || standingCommittee) := by
  simp [representativeSubsidyApplies, qualifyingRepresentativeActivity]

example : representativeSubsidyApplies true false true false = true := by decide
example : representativeSubsidyApplies true true false true = false := by decide
example : representativeSubsidyApplies false true true false = false := by decide
```

</details>

> 第十五条　市人民代表大会常务委员会人事代表工作委员会承办联系代表工作的具体事务。

[第 15 条 · 代表联系事务承办机关 · 查看 Lean 形式化](大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法.lean#L129)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表联系事务承办机关。由市人大常委会人事代表工作委员会承办。 -/
inductive ContactOffice where
  | personnelAndDeputies | generalOffice

def handlesDeputyContact : ContactOffice → Bool
  | .personnelAndDeputies => true
  | .generalOffice => false
theorem generalOfficeNotAssigned : handlesDeputyContact .generalOffice = false := rfl
example : handlesDeputyContact .personnelAndDeputies = true := rfl
example : handlesDeputyContact .generalOffice = false := rfl
```

</details>

### [大同市人民代表大会常务委员会监督工作条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa)

索引公布日 2014-11-28，施行日 2014-11-28。

> 第六十二条　提质询案的市人民代表大会常务委员会组成人员半数以上对答复不满意的，可以提出要求，经主任会议决定，由受质询机关再作答复。
> 质询案在受质询机关答复以前，提案人要求撤回的，该质询案即行终止。

[第 62 条 · 质询案再次答复及撤回 · 查看 Lean 形式化](大同市人民代表大会常务委员会监督工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 质询案再次答复及撤回。提案委员中至少半数不满意时可以提出要求，经主任会议决定由受质询机关再答复。答复前提案人要求撤回的，质询案终止。 -/
def requiresRepeatReply (proposers dissatisfied : Nat) (request decision : Bool) : Prop :=
  0 < proposers ∧ dissatisfied ≤ proposers ∧ proposers ≤ 2 * dissatisfied ∧
    request = true ∧ decision = true

def endsInquiry (answered withdrawalRequested : Bool) : Prop :=
  answered = false ∧ withdrawalRequested = true

theorem repeatReply_requires_threshold (proposers dissatisfied : Nat) (request decision : Bool)
    (h : requiresRepeatReply proposers dissatisfied request decision) :
    proposers ≤ 2 * dissatisfied ∧ decision = true :=
  ⟨h.2.2.1, h.2.2.2.2⟩

example : requiresRepeatReply 4 2 true true := by
  unfold requiresRepeatReply
  decide

example : ¬ requiresRepeatReply 5 2 true true := by
  unfold requiresRepeatReply
  decide

example : ¬ requiresRepeatReply 4 2 true false := by
  unfold requiresRepeatReply
  decide

example : endsInquiry false true := by
  unfold endsInquiry
  decide

example : ¬ endsInquiry true true := by
  unfold endsInquiry
  decide
```

</details>

> 第六十四条　市人民代表大会常务委员会主任会议，可以向市人民代表大会常务委员会提议组织关于特定问题的调查委员会，提请常务委员会审议。
> 五分之一以上的常务委员会组成人员书面联名可以向市人民代表大会常务委员会提议组织关于特定问题的调查委员会，由主任会议提请常务委员会审议，或者先交有关的专门委员会审议、提出报告，再决定提请常务委员会审议。

[第 64 条 · 组织特定问题调查委员会的提议主体 · 查看 Lean 形式化](大同市人民代表大会常务委员会监督工作条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织特定问题调查委员会的提议主体。主任会议可以提议。常务委员会组成人员达到五分之一时可以书面联名提议。 -/
def mayProposeInvestigation (members signatories : Nat) (directors written : Bool) : Prop :=
  directors = true ∨
    (written = true ∧ 0 < members ∧ signatories ≤ members ∧ members ≤ 5 * signatories)

theorem memberProposal_conditions (members signatories : Nat) (written : Bool) :
    mayProposeInvestigation members signatories false written ↔
      written = true ∧ 0 < members ∧ signatories ≤ members ∧
        members ≤ 5 * signatories := by
  simp [mayProposeInvestigation]

example : mayProposeInvestigation 10 2 false true := by
  unfold mayProposeInvestigation
  decide

example : ¬ mayProposeInvestigation 11 2 false true := by
  unfold mayProposeInvestigation
  decide

example : ¬ mayProposeInvestigation 10 2 false false := by
  unfold mayProposeInvestigation
  decide

example : mayProposeInvestigation 10 0 true false := by
  unfold mayProposeInvestigation
  decide
```

</details>

### [大同市人民代表大会常务委员会讨论决定重大事项的规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a62003711)

国家库快照版本 4028abcc612777930161287a62003711。

> 第五条　本行政区域内下列重大事项须向市人大常委会报告，由市人大常委会审议：
> （一）市本年度国民经济和社会发展计划内的重大建设项目实施情况；
> （二）市人民政府投资的，未列入国民经济和社会发展计划的重大建设项目；
> （三）本级财政预算执行情况和预算外资金收支计划执行的审计情况；
> （四）基本养老保险基金、失业保险基金、住房公积金、教育基金、基本医疗保险基金等专项基金使用情况；
> （五）城市总体规划、土地利用总体规划、古城保护规划的制定、变更和执行情况；
> （六）本市科教兴市、计划生育、环境和资源保护的情况和重大措施；
> （七）本市行政区划的调整或变更；
> （八）本级行政机关的增加、合并和撤销；
> （九）市人大常委会交办的公民对本级国家机关和工作人员的控告、检举、揭发和申诉的办理情况；
> （十）市人民政府、市中级人民法院、市人民检察院廉政建设情况和对市人大常委会任命的工作人员严重违法、违纪的处理情况；
> （十一）市人民政府、市人大专门委员会、市中级人民法院和市人民检察院提请审议的专题报告。

[第 5 条 · 第五条第一、二项的建设项目报告 · 查看 Lean 形式化](大同市人民代表大会常务委员会讨论决定重大事项的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五条第一、二项的建设项目报告。年度计划内重大建设项目报告其实施情况，市人民政府投资的计划外重大建设项目须报告项目 -/
def constructionProjectReport (major inAnnualPlan cityGovernmentInvestment : Bool) : Option String :=
  if major then
    if inAnnualPlan then some "实施情况"
    else if cityGovernmentInvestment then some "建设项目" else none
  else none

theorem unplannedProjectWithoutCityInvestment (major : Bool) :
    constructionProjectReport major false false = none := by
  cases major <;> rfl

example : constructionProjectReport true true false = some "实施情况" := by decide
example : constructionProjectReport true false true = some "建设项目" := by decide
example : constructionProjectReport false true true = none := by decide
```

</details>

> 第八条　提交市人大常委会讨论决定重大事项的议案按照下列程序提出：
> （一）市人大常委会主任会议直接向市人大常委会提出议案，由市人大常委会会议审议；
> （二）市人民政府、市人民代表大会各专门委员会、市中级人民法院、市人民检察院提出的议案，由主任会议决定提请常委会会议审议，或者先交有关的专门委员会审议并提出报告，再提请常委会会议审议；
> （三）市人大常委会组成人员五人以上联名提出的议案，由主任会议决定是否提请常委会会议审议，或者先交有关的专门委员会审议并提出报告，再决定是否请常委会会议审议。

[第 8 条 · 第八条第三项的联名议案 · 查看 Lean 形式化](大同市人民代表大会常务委员会讨论决定重大事项的规定.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第八条第三项的联名议案。常委会组成人员达到五人联名时，主任会议可直接决定是否提请审议，也可先交专门委员会审议并提出报告再作决定 -/
inductive JointProposalRoute where
  | directDecision
  | committeeReviewAndReport
  deriving DecidableEq

def jointProposalRoutes (jointMembers : Nat) : List JointProposalRoute :=
  if 5 ≤ jointMembers then [.directDecision, .committeeReviewAndReport] else []

theorem fewerThanFiveCannotUseCommitteeReviewRoute (members : Nat) (h : members < 5) :
    JointProposalRoute.committeeReviewAndReport ∉ jointProposalRoutes members := by
  simp [jointProposalRoutes, Nat.not_le.mpr h]

example : JointProposalRoute.directDecision ∈ jointProposalRoutes 5 := by decide
example : JointProposalRoute.committeeReviewAndReport ∉ jointProposalRoutes 4 := by decide
```

</details>

### [大同市人民代表大会常务委员会议事规则](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917)

索引公布日 2024-11-27，施行日 2024-11-27。

> 第十八条　提请常务委员会会议审议的议案，应当在会议召开十日前将议案文本和说明提交常务委员会。本市地方性法规对相关议案提交时间另有规定的，从其规定。
> 临时召集的常务委员会会议不适用前款规定。

[第 18 条 · 议案的文本、说明与提交期限 · 查看 Lean 形式化](大同市人民代表大会常务委员会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 议案的文本、说明与提交期限。一般会议须提交议案文本和说明；有专门规定时代入该期限，通常提前十日；临时召集时本条第一款不适用 -/
def satisfiesSubmissionRule (temporary hasText hasExplanation : Bool)
    (specialNoticeDays : Option Nat) (daysBeforeMeeting : Nat) : Bool :=
  temporary || (hasText && hasExplanation &&
    decide (specialNoticeDays.getD 10 ≤ daysBeforeMeeting))

theorem ordinarySubmissionAtTenDays :
    satisfiesSubmissionRule false true true none 10 = true := by decide

example : satisfiesSubmissionRule false true true none 9 = false := by decide
example : satisfiesSubmissionRule false true true (some 5) 5 = true := by decide
example : satisfiesSubmissionRule true false false none 0 = true := by decide
example : satisfiesSubmissionRule false true false none 11 = false := by decide
```

</details>

> 第三十五条　常务委员会组成人员审议议案和报告，在全体会议上的发言时间，不超过二十分钟；在联组会议上的发言时间不超过三十分钟；对同一问题的再次发言时间，不超过十分钟。经会议主持人同意的，发言时间可以适当延长。
> 列席人员在联组会议的发言时间，参照前款的规定执行。

[第 35 条 · 组成人员审议议案和报告时的发言时长 · 查看 Lean 形式化](大同市人民代表大会常务委员会议事规则.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组成人员审议议案和报告时的发言时长。全体会议首次发言二十分钟，联组会议首次发言三十分钟，同一问题再次发言十分钟；以主持人实际同意的适当延长分钟数作为输入 -/
def speechTimeLimit (jointMeeting repeatIssue : Bool) (approvedExtraMinutes : Nat) : Nat :=
  (if repeatIssue then 10 else if jointMeeting then 30 else 20) + approvedExtraMinutes

theorem repeatSpeechWithoutExtension (jointMeeting : Bool) (minutes : Nat) :
    minutes ≤ speechTimeLimit jointMeeting true 0 ↔ minutes ≤ 10 := by
  rfl

example : 30 ≤ speechTimeLimit true false 0 := by decide
example : ¬ (21 ≤ speechTimeLimit false false 0) := by decide
example : 12 ≤ speechTimeLimit true true 2 := by decide
example : ¬ (11 ≤ speechTimeLimit true true 0) := by decide
```

</details>

### [大同市人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663)

索引公布日 2026-04-21，施行日 2026-04-21。

> 第十条　在代表大会会议举行的三十日前，常务委员会应当公布开会的日期和建议议程，并通知代表。
> 拟提请代表大会会议审议的法规草案、工作报告草稿应当在会议举行前发放代表征求意见。
> 临时召开的代表大会会议，不适用前两款规定。

[第 10 条 · 代表大会会前通知与征求意见 · 查看 Lean 形式化](大同市人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表大会会前通知与征求意见。普通会议须至少提前三十日公布日期和建议议程并通知代表，拟审议草案和报告草稿须在会前发放征求意见。临时会议免于这两款要求。 -/
def meetingPreparationMet (temporary : Bool) (noticeDays : Nat)
    (dateAndAgendaPublished representativesNotified draftsDistributedBeforeMeeting : Bool) :
    Bool :=
  temporary || (decide (30 ≤ noticeDays) && dateAndAgendaPublished &&
    representativesNotified && draftsDistributedBeforeMeeting)

theorem regularMeetingNeedsThirtyDays (noticeDays : Nat) (published notified distributed : Bool)
    (shortNotice : noticeDays < 30) :
    meetingPreparationMet false noticeDays published notified distributed = false := by
  simp [meetingPreparationMet, Nat.not_le.mpr shortNotice]

example : meetingPreparationMet false 30 true true true = true := rfl
example : meetingPreparationMet false 29 true true true = false := rfl
example : meetingPreparationMet true 0 false false false = true := rfl
```

</details>

> 第二十八条　代表十人以上联名，可以对列入会议议程的议案或者准备交付代表大会表决的决议草案提出书面修正案。修正案应当在代表大会表决前举行的主席团会议召开四个小时前提出，由主席团决定是否提交代表团审议和提请代表大会全体会议表决。

[第 28 条 · 书面修正案的提出条件 · 查看 Lean 形式化](大同市人民代表大会议事规则.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 书面修正案的提出条件。十名以上代表可联名对列入议程的议案或备交表决的决议草案提出书面修正案，须在表决前举行的主席团会议召开四小时前提出。 -/
def meetsAmendmentSubmissionConditions (signers hoursBeforePresidium : Nat)
    (agendaMotion draftResolutionReadyForVote written : Bool) : Bool :=
  decide (10 ≤ signers) && decide (4 ≤ hoursBeforePresidium) &&
    (agendaMotion || draftResolutionReadyForVote) && written

theorem nineSignersInsufficient :
    meetsAmendmentSubmissionConditions 9 4 true false true = false := by
  decide

example : meetsAmendmentSubmissionConditions 10 4 false true true = true := rfl
example : meetsAmendmentSubmissionConditions 10 3 true false true = false := rfl
example : meetsAmendmentSubmissionConditions 10 4 false false true = false := rfl
```

</details>

### [大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b)

国家库快照版本 4028abcc612777930161287071682e8b。

> 第二条　代表依法向本级人民代表大会提出代表议案，质询案，建议、批评和意见，是执行代表职务，代表人民参与行使国家权力的一项重要工作，是法律赋予代表的权利。

[第 2 条 · 代表向本级大会提出事项的履职性质 · 查看 Lean 形式化](大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表向本级大会提出事项的履职性质。事项包括议案、质询案、建议、批评和意见。 -/
def exercisesDeputySubmissionRight (isDeputy submittedLawfully ownLevelCongress coveredSubmission : Bool) : Bool := isDeputy && submittedLawfully && ownLevelCongress && coveredSubmission
theorem exercisesDeputySubmissionRightRequiresIsDeputy (isDeputy submittedLawfully ownLevelCongress coveredSubmission : Bool) (h : exercisesDeputySubmissionRight isDeputy submittedLawfully ownLevelCongress coveredSubmission = true) :
    isDeputy = true := by
  cases isDeputy <;> simp_all [exercisesDeputySubmissionRight]
example : exercisesDeputySubmissionRight true true true true = true := by decide
example : exercisesDeputySubmissionRight false true true true = false := by decide
```

</details>

> 第七条　本办法所称代表议案，是指市人民代表大会十名以上的代表联名，向市人民代表大会提出属于市人民代表大会及其常务委员会职权范围内的要求列入市人民代表大会及其常务委员会会议议程的议事原案。

[第 7 条 · 代表议案的界定 · 查看 Lean 形式化](大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表议案的界定。代表议案须由十名以上市人大代表联名，向市人大提出，属于市人大及其常委会职权范围并请求列入会议议程 -/
def representativeMotion
    (signatories : Nat) (submittedToCongress withinAuthority seeksAgendaEntry : Bool) :
    Bool :=
  decide (10 ≤ signatories) && submittedToCongress && withinAuthority && seeksAgendaEntry

theorem representativeMotionHasTenSignatories (signatories : Nat)
    (submittedToCongress withinAuthority seeksAgendaEntry : Bool)
    (valid : representativeMotion signatories submittedToCongress withinAuthority seeksAgendaEntry = true) :
    10 ≤ signatories := by
  simp [representativeMotion] at valid
  exact valid.1.1.1

example : representativeMotion 10 true true true = true := by decide
example : representativeMotion 9 true true true = false := by decide
example : representativeMotion 11 true false true = false := by decide
```

</details>

> 第十条　代表议案一般在市人民代表大会召开之日起，至大会主席团决定的代表提出议案截止时间之前提交。符合议案基本条件、准备成熟的代表议案，也可以在大会闭会期间提出。

[第 10 条 · 闭会期间提交 · 查看 Lean 形式化](大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闭会期间提交。符合议案基本条件且准备成熟的代表议案可以在闭会期间提出 -/
def outOfSessionFiling (basicConditions ready : Bool) : Bool :=
  basicConditions && ready

theorem outOfSessionRequiresConditionsAndReadiness (basicConditions ready : Bool) :
    outOfSessionFiling basicConditions ready = true ↔
      basicConditions = true ∧ ready = true := by
  simp [outOfSessionFiling]

example : outOfSessionFiling true true = true := by decide
example : outOfSessionFiling true false = false := by decide
example : outOfSessionFiling false true = false := by decide
```

</details>

### [大同市人民防空工程建设和管理条例](https://flk.npc.gov.cn/detail?id=ff808081736ba74201744dda79bb0a00)

索引公布日 2019-08-09，施行日 2019-10-01。

> 第一条　为了加强人民防空工程建设，规范人民防空工程建设和管理，增强城市整体防护能力，保护人民生命和财产安全，根据《中华人民共和国国防法》《中华人民共和国人民防空法》《山西省实施〈中华人民共和国人民防空法〉办法》《山西省人民防空工程建设条例》等法律法规，结合本市实际，制定本条例。

[第 1 条 · 制定依据和地方实际 · 查看 Lean 形式化](大同市人民防空工程建设和管理条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定依据和地方实际。制定依据和地方实际 -/
def hasCivilDefenseLegalBasis (nationalDefenseLaw civilDefenseLaw provincialMeasures provincialRegulation localCircumstances : Bool) : Bool := nationalDefenseLaw && civilDefenseLaw && provincialMeasures && provincialRegulation && localCircumstances
theorem hasCivilDefenseLegalBasisRequiresNationalDefenseLaw (nationalDefenseLaw civilDefenseLaw provincialMeasures provincialRegulation localCircumstances : Bool) (h : hasCivilDefenseLegalBasis nationalDefenseLaw civilDefenseLaw provincialMeasures provincialRegulation localCircumstances = true) :
    nationalDefenseLaw = true := by
  cases nationalDefenseLaw <;> simp_all [hasCivilDefenseLegalBasis]
example : hasCivilDefenseLegalBasis true true true true true = true := by decide
example : hasCivilDefenseLegalBasis false true true true true = false := by decide
```

</details>

> 第三条　本条例所称人民防空工程属于国防工程，包括为战时人员与物资掩蔽、人民防空指挥、医疗救护等需要单独修建的地下防护建筑，以及结合地面建筑修建的战时可用于防空的地下室（以下简称防空地下室）和结合地下空间开发兼顾人民防空功能的地下工程以及与其配套的地下通道、出入口、口部伪装房等附属设施。

[第 3 条 · 工程及附属设施的行政范围节选 · 查看 Lean 形式化](大同市人民防空工程建设和管理条例.lean#L335)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工程及附属设施的行政范围节选。独立人防工程、随地面建筑配建工程及结合地下空间开发并兼顾人防功能的工程，连同依法归属的配套附属设施，纳入本条例的人防工程分类。 -/
inductive CivilDefenseProjectClass where
  | standaloneCivilDefenseProject | pairedWithSurfaceDevelopment
  | undergroundDevelopmentWithCivilDefenseFunction | unrelated
  deriving DecidableEq

def classifiedCivilDefenseProject (project : CivilDefenseProjectClass) : Bool :=
  project != .unrelated

def coveredProjectAttachment (project : CivilDefenseProjectClass) (supportsProject : Bool) : Bool :=
  classifiedCivilDefenseProject project && supportsProject

theorem civilDefenseAttachmentScopeIff (project : CivilDefenseProjectClass) (supportsProject : Bool) :
    coveredProjectAttachment project supportsProject = true ↔
      project ≠ .unrelated ∧ supportsProject = true := by
  cases project <;> cases supportsProject <;> decide

example : coveredProjectAttachment .pairedWithSurfaceDevelopment true = true := by decide
example : coveredProjectAttachment .undergroundDevelopmentWithCivilDefenseFunction false = false := by decide
example : coveredProjectAttachment .unrelated true = false := by decide
```

</details>

> 第六条　人民防空工程平时由投资者使用管理，收益归投资者所有，战时由人民政府根据需要统一安排使用。

[第 6 条 · 平时投资者权益 · 查看 Lean 形式化](大同市人民防空工程建设和管理条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 平时投资者权益。平时投资者使用管理并享有收益。 -/
def hasPeacetimeInvestorEntitlements (investorManagement investorUse investorRevenue : Bool) : Bool := investorManagement && investorUse && investorRevenue
theorem hasPeacetimeInvestorEntitlementsRequiresInvestorManagement (investorManagement investorUse investorRevenue : Bool) (h : hasPeacetimeInvestorEntitlements investorManagement investorUse investorRevenue = true) :
    investorManagement = true := by
  cases investorManagement <;> simp_all [hasPeacetimeInvestorEntitlements]
example : hasPeacetimeInvestorEntitlements true true true = true := by decide
example : hasPeacetimeInvestorEntitlements false true true = false := by decide
```

</details>

> 第七条　人民防空指挥通信等涉密工程、公用人员掩蔽工程和疏散干道工程的建设，由人民防空主管部门负责组织建设，建设经费列入同级政府财政预算，建设用地应当依法予以保障。
> 用于防空专业队、医疗救护、物资储备等专用工程，由防空专业队的组建部门和有关单位投资建设。

[第 7 条 · 组织建设项目的预算和用地保障 · 查看 Lean 形式化](大同市人民防空工程建设和管理条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织建设项目的预算和用地保障。仅表示本条所列主管部门组织建设项目的预算及依法用地保障。 -/
def hasPublicProjectSupport (sameLevelBudget lawfulLandProvision : Bool) : Bool := sameLevelBudget && lawfulLandProvision
theorem hasPublicProjectSupportRequiresSameLevelBudget (sameLevelBudget lawfulLandProvision : Bool) (h : hasPublicProjectSupport sameLevelBudget lawfulLandProvision = true) :
    sameLevelBudget = true := by
  cases sameLevelBudget <;> simp_all [hasPublicProjectSupport]
example : hasPublicProjectSupport true true = true := by decide
example : hasPublicProjectSupport false true = false := by decide
```

</details>

> 第八条　工矿企业、科研基地、交通枢纽、通信枢纽、桥梁、水库、仓库、电站（厂）等重要经济目标规划建设，应当服从人民防空需求。并征求有关军事机关和人民防空主管部门的意见。

[第 8 条 · 相关规划的征求意见程序 · 查看 Lean 形式化](大同市人民防空工程建设和管理条例.lean#L112)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关规划的征求意见程序。仅表示规划阶段征求两类机关意见。 -/
def requestedPlanningOpinions (militaryAuthority civilDefenseAuthority : Bool) : Bool := militaryAuthority && civilDefenseAuthority
theorem requestedPlanningOpinionsRequiresMilitaryAuthority (militaryAuthority civilDefenseAuthority : Bool) (h : requestedPlanningOpinions militaryAuthority civilDefenseAuthority = true) :
    militaryAuthority = true := by
  cases militaryAuthority <;> simp_all [requestedPlanningOpinions]
example : requestedPlanningOpinions true true = true := by decide
example : requestedPlanningOpinions false true = false := by decide
```

</details>

> 第十条　依法修建民用建筑防空地下室的，确因地质、地形、施工等条件限制，不能结合地面建筑修建防空地下室的，经市、县人民防空主管部门批准，建设单位应在办理建设工程规划许可证前，依法依规向人民防空主管部门一次性足额缴纳易地建设费。

[第 10 条 · 易地建设费前置手续 · 查看 Lean 形式化](大同市人民防空工程建设和管理条例.lean#L124)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 易地建设费前置手续。将不能结合地面建筑修建作为外部事实，费用在规划许可证办理前一次缴足。 -/
def compliesAlternativeFeeProcedure (technicalConstraint approved beforePlanningPermit paidOnceInFull : Bool) : Bool := technicalConstraint && approved && beforePlanningPermit && paidOnceInFull
theorem compliesAlternativeFeeProcedureRequiresTechnicalConstraint (technicalConstraint approved beforePlanningPermit paidOnceInFull : Bool) (h : compliesAlternativeFeeProcedure technicalConstraint approved beforePlanningPermit paidOnceInFull = true) :
    technicalConstraint = true := by
  cases technicalConstraint <;> simp_all [compliesAlternativeFeeProcedure]
example : compliesAlternativeFeeProcedure true true true true = true := by decide
example : compliesAlternativeFeeProcedure false true true true = false := by decide
```

</details>

> 第十一条　对依法应建防空地下室的工程项目，建设单位未提供人民防空主管部门出具的人民防空工程建设审查批准书的；对经批准不修建防空地下室的工程项目，建设单位未提供人民防空主管部门发给的批准文件和足额缴纳易地建设费凭证的，规划和自然资源主管部门不得发给建设工程规划许可证，住房城乡建设主管部门不得发给施工许可证，应急管理部门不得办理相关手续，建设单位不得擅自开工。

[第 11 条 · 审查批准书路径的手续前提 · 查看 Lean 形式化](大同市人民防空工程建设和管理条例.lean#L136)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审查批准书路径的手续前提。对应依法应建项目，建设单位须提供主管部门出具的审查批准书。 -/
def canProceedWithRequiredConstruction (reviewApproval availableForReview : Bool) : Bool := reviewApproval && availableForReview
theorem canProceedWithRequiredConstructionRequiresReviewApproval (reviewApproval availableForReview : Bool) (h : canProceedWithRequiredConstruction reviewApproval availableForReview = true) :
    reviewApproval = true := by
  cases reviewApproval <;> simp_all [canProceedWithRequiredConstruction]
example : canProceedWithRequiredConstruction true true = true := by decide
example : canProceedWithRequiredConstruction false true = false := by decide

def art11ExemptionDocumentsComplete (approval feeReceipt : Bool) : Bool :=
  approval && feeReceipt
theorem art11MissingFeeReceiptBlocksExemptionPath (approval : Bool) :
    art11ExemptionDocumentsComplete approval false = false := by
  simp [art11ExemptionDocumentsComplete]
example : art11ExemptionDocumentsComplete true true = true := rfl
example : art11ExemptionDocumentsComplete true false = false := rfl
```

</details>

> 第十二条　除人民防空指挥、通信等涉密工程外，其他人民防空工程设计、施工、监理和防护设备的采购，建设单位应当依法依规实行招标。

[第 12 条 · 招标义务适用场景 · 查看 Lean 形式化](大同市人民防空工程建设和管理条例.lean#L157)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 招标义务适用场景。涵盖设计、施工、监理和防护设备采购，涉密工程除外。 -/
def requiresProcurementTender (coveredProcurement nonclassified : Bool) : Bool := coveredProcurement && nonclassified
theorem requiresProcurementTenderRequiresCoveredProcurement (coveredProcurement nonclassified : Bool) (h : requiresProcurementTender coveredProcurement nonclassified = true) :
    coveredProcurement = true := by
  cases coveredProcurement <;> simp_all [requiresProcurementTender]
example : requiresProcurementTender true true = true := by decide
example : requiresProcurementTender false true = false := by decide
```

</details>

> 第十三条　人民防空工程采购和使用的专用设备，应当符合国家规定的标准。

[第 13 条 · 专用设备标准符合性 · 查看 Lean 形式化](大同市人民防空工程建设和管理条例.lean#L169)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专用设备标准符合性。仅表示采购与使用的专用设备符合国家标准。 -/
def compliesEquipmentStandards (purchasedEquipmentMeetsStandards usedEquipmentMeetsStandards : Bool) : Bool := purchasedEquipmentMeetsStandards && usedEquipmentMeetsStandards
theorem compliesEquipmentStandardsRequiresPurchasedEquipmentMeetsStandards (purchasedEquipmentMeetsStandards usedEquipmentMeetsStandards : Bool) (h : compliesEquipmentStandards purchasedEquipmentMeetsStandards usedEquipmentMeetsStandards = true) :
    purchasedEquipmentMeetsStandards = true := by
  cases purchasedEquipmentMeetsStandards <;> simp_all [compliesEquipmentStandards]
example : compliesEquipmentStandards true true = true := by decide
example : compliesEquipmentStandards false true = false := by decide
```

</details>

> 第十七条　人民防空工程（包括配套设施及附属工程）建设项目依法享受国防工程和社会公益性建设项目的有关优惠政策。经人民防空主管部门批准建设的人民防空工程免收城市基础设施配套费、散装水泥专项基金、新型墙体材料专项基金等规费。

[第 17 条 · 批准建设项目的规费免收 · 查看 Lean 形式化](大同市人民防空工程建设和管理条例.lean#L181)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 批准建设项目的规费免收。覆盖城市基础设施配套费、两项基金等原文相应规费。 -/
def hasFeeExemption (authorityApproved coveredFee : Bool) : Bool := authorityApproved && coveredFee
theorem hasFeeExemptionRequiresAuthorityApproved (authorityApproved coveredFee : Bool) (h : hasFeeExemption authorityApproved coveredFee = true) :
    authorityApproved = true := by
  cases authorityApproved <;> simp_all [hasFeeExemption]
example : hasFeeExemption true true = true := by decide
example : hasFeeExemption false true = false := by decide
```

</details>

> 第十八条　鼓励平时利用人民防空工程为经济建设和人民生活服务。平时利用人民防空工程，不得影响其防空效能。
> 使用人民防空工程应当报经人民防空主管部门批准并签订相关责任书。使用人民防空工程的单位或个人应当办理《人民防空工程平时使用证》。
> 人民防空工程使用权发生变更时，应经工程所在地人民防空主管部门备案。

[第 18 条 · 平时使用的登记手续 · 查看 Lean 形式化](大同市人民防空工程建设和管理条例.lean#L193)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 平时使用的登记手续。使用报批、签责任书并办证，使用权变更另报所在地主管部门备案。 -/
def compliesPeacetimeUsePaperwork (approved responsibilityAgreement useCertificate : Bool) : Bool := approved && responsibilityAgreement && useCertificate
theorem compliesPeacetimeUsePaperworkRequiresApproved (approved responsibilityAgreement useCertificate : Bool) (h : compliesPeacetimeUsePaperwork approved responsibilityAgreement useCertificate = true) :
    approved = true := by
  cases approved <;> simp_all [compliesPeacetimeUsePaperwork]
example : compliesPeacetimeUsePaperwork true true true = true := by decide
example : compliesPeacetimeUsePaperwork false true true = false := by decide

def art18ChangeOfUseRightFiled (changed filedWithLocalAuthority : Bool) : Bool :=
  !changed || filedWithLocalAuthority
theorem art18ChangedRightRequiresLocalFiling :
    art18ChangeOfUseRightFiled true false = false := rfl
example : art18ChangeOfUseRightFiled true true = true := rfl
example : art18ChangeOfUseRightFiled true false = false := rfl
```

</details>

> 第十九条　申请办理《人民防空工程平时使用证》，使用单位或个人应当向人民防空主管部门提出申请，并提交下列资料：
> （一）使用申请书；
> （二）使用单位法定代表人的合法证件；
> （三）《人民防空工程基本情况登记表》；
> （四）与工程隶属单位签订的《人民防空工程租赁合同》；
> （五）与工程隶属单位签订的《人民防空工程消防安全责任书》。

[第 19 条 · 平时使用证申请资料 · 查看 Lean 形式化](大同市人民防空工程建设和管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 平时使用证申请资料。逐项检查向主管部门申请时应提交的五项资料 -/
structure ApplicationDocuments where
  useApplication : Prop
  representativeCredential : Prop
  registrationForm : Prop
  signedLease : Prop
  signedFireResponsibilityStatement : Prop

def documentsComplete (d : ApplicationDocuments) : Prop :=
  d.useApplication ∧ d.representativeCredential ∧ d.registrationForm ∧
    d.signedLease ∧ d.signedFireResponsibilityStatement

theorem completeIncludesSignedDocuments (d : ApplicationDocuments)
    (h : documentsComplete d) : d.signedLease ∧ d.signedFireResponsibilityStatement :=
  h.2.2.2

example : documentsComplete ⟨True, True, True, True, True⟩ := by
  change True ∧ True ∧ True ∧ True ∧ True
  decide
example : ¬ documentsComplete ⟨True, True, True, False, True⟩ := by
  change ¬ (True ∧ True ∧ True ∧ False ∧ True)
  decide
```

</details>

> 第二十条　平时使用人民防空工程开办工业、商业等经营活动的，应当按照下列规定缴纳人民防空工程使用费：
> （一）使用国家投资建设的，按照规定缴纳人民防空工程使用费；
> （二）使用经依法批准结合民用建筑修建的防空地下室的，按照国家和省规定的配套建设面积缴纳人民防空工程使用费；
> （三）使用以行政划拨方式取得地下空间开发使用权建设的，按照投资比例缴纳人民防空工程使用费。
> 人民防空工程使用费纳入政府非税收入管理，实行收支两条线。

[第 20 条 · 平时经营使用费的财政管理 · 查看 Lean 形式化](大同市人民防空工程建设和管理条例.lean#L215)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 平时经营使用费的财政管理。使用费按国家投资、结合民用建筑或行政划拨等原文情形计缴，纳入非税收入并实行收支两条线。 -/
def compliesFeeAccounting (managedAsNonTaxRevenue receiptsAndExpendituresSeparate : Bool) : Bool := managedAsNonTaxRevenue && receiptsAndExpendituresSeparate
theorem compliesFeeAccountingRequiresManagedAsNonTaxRevenue (managedAsNonTaxRevenue receiptsAndExpendituresSeparate : Bool) (h : compliesFeeAccounting managedAsNonTaxRevenue receiptsAndExpendituresSeparate = true) :
    managedAsNonTaxRevenue = true := by
  cases managedAsNonTaxRevenue <;> simp_all [compliesFeeAccounting]
example : compliesFeeAccounting true true = true := by decide
example : compliesFeeAccounting false true = false := by decide

inductive Art20ProjectFunding where
  | stateFunding | approvedCivilBuilding | administrativeAllocation

def art20UseFeeBasis : Art20ProjectFunding → String
  | .stateFunding => "规定标准"
  | .approvedCivilBuilding => "国家和省规定的配套建设面积"
  | .administrativeAllocation => "投资比例"
theorem art20AdministrativeAllocationUsesInvestmentShare :
    art20UseFeeBasis .administrativeAllocation = "投资比例" := rfl
example : art20UseFeeBasis .approvedCivilBuilding = "国家和省规定的配套建设面积" := rfl
example : art20UseFeeBasis .administrativeAllocation ≠ "规定标准" := by decide
```

</details>

> 第二十一条　使用人民防空工程的单位和个人不得擅自拆除和改造人民防空工程，确需拆除改造的，必须经原批准建设的人民防空主管部门批准。

[第 21 条 · 拆改审批手续 · 查看 Lean 形式化](大同市人民防空工程建设和管理条例.lean#L244)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拆改审批手续。确需拆除改造时由原批准建设机关批准。 -/
def hasRequiredAlterationApproval (proposedAlteration originalApprovingAuthorityConsent : Bool) : Bool := proposedAlteration && originalApprovingAuthorityConsent
theorem hasRequiredAlterationApprovalRequiresProposedAlteration (proposedAlteration originalApprovingAuthorityConsent : Bool) (h : hasRequiredAlterationApproval proposedAlteration originalApprovingAuthorityConsent = true) :
    proposedAlteration = true := by
  cases proposedAlteration <;> simp_all [hasRequiredAlterationApproval]
example : hasRequiredAlterationApproval true true = true := by decide
example : hasRequiredAlterationApproval false true = false := by decide
```

</details>

> 第二十二条　《人民防空工程平时使用证》实行审验制度。使用人应当在审验有效期届满前，接受人民防空主管部门组织的审验。

[第 22 条 · 平时使用证的审验 · 查看 Lean 形式化](大同市人民防空工程建设和管理条例.lean#L256)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 平时使用证的审验。在审验有效期届满前接受主管部门组织的审验。 -/
def compliesCertificateReview (reviewByCompetentAuthority beforeReviewExpiry : Bool) : Bool := reviewByCompetentAuthority && beforeReviewExpiry
theorem compliesCertificateReviewRequiresReviewByCompetentAuthority (reviewByCompetentAuthority beforeReviewExpiry : Bool) (h : compliesCertificateReview reviewByCompetentAuthority beforeReviewExpiry = true) :
    reviewByCompetentAuthority = true := by
  cases reviewByCompetentAuthority <;> simp_all [compliesCertificateReview]
example : compliesCertificateReview true true = true := by decide
example : compliesCertificateReview false true = false := by decide
```

</details>

> 第二十三条　人民防空工程维护责任划分：
> （一）人民防空主管部门组织建设的人民防空工程（包括配套设施及其附属工程）由隶属的人民防空主管部门负责；
> （二）单位和个人投资建设的人民防空工程（包括配套设施及其附属工程），由隶属单位和个人负责；
> （三）结合民用建筑修建的防空地下室，由工程所有者负责；
> （四）平时已开发利用的人民防空工程由使用者负责。
> 人民防空工程维护管理应当按照责任划分，建立岗位责任、消防安全管理、维护保养和档案管理制度。

[第 23 条 · 维护管理制度 · 查看 Lean 形式化](大同市人民防空工程建设和管理条例.lean#L268)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 维护管理制度。由归属主管部门、归属单位或个人、工程所有者或平时使用者按原文相应情形负责，建立四项制度。 -/
def hasMaintenanceGovernance (jobResponsibilities fireManagement maintenanceManagement archivesManagement : Bool) : Bool := jobResponsibilities && fireManagement && maintenanceManagement && archivesManagement
theorem hasMaintenanceGovernanceRequiresJobResponsibilities (jobResponsibilities fireManagement maintenanceManagement archivesManagement : Bool) (h : hasMaintenanceGovernance jobResponsibilities fireManagement maintenanceManagement archivesManagement = true) :
    jobResponsibilities = true := by
  cases jobResponsibilities <;> simp_all [hasMaintenanceGovernance]
example : hasMaintenanceGovernance true true true true = true := by decide
example : hasMaintenanceGovernance false true true true = false := by decide
```

</details>

> 第二十四条　禁止以下危害人民防空工程安全和使用效能的行为：
> （一）擅自占用、拆除、改造损毁人民防空工程；
> （二）以任何形式阻塞通往人民防空工程口部的道路；
> （三）在人民防空工程内生产或存放易燃、易爆、放射性和腐蚀性物品；
> （四）在人民防空工程安全范围内取土、采石、爆破、打桩、挖洞等作业。

[第 24 条 · 禁止擅自占用 · 查看 Lean 形式化](大同市人民防空工程建设和管理条例.lean#L285)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止擅自占用。仅表示禁止擅自占用这一项。 -/
def prohibitedOccupation (occupiesFacility withoutAuthorization : Bool) : Bool := occupiesFacility && withoutAuthorization
theorem prohibitedOccupationRequiresOccupiesFacility (occupiesFacility withoutAuthorization : Bool) (h : prohibitedOccupation occupiesFacility withoutAuthorization = true) :
    occupiesFacility = true := by
  cases occupiesFacility <;> simp_all [prohibitedOccupation]
example : prohibitedOccupation true true = true := by decide
example : prohibitedOccupation false true = false := by decide
```

</details>

> 第二十七条　违反本条例，未足额缴纳易地建设费的，由县级以上人民政府人民防空主管部门责令建设单位限期缴纳；逾期不缴纳的，由县级以上人民政府人民防空主管部门申请法院强制执行。

[第 27 条 · 易地建设费强制执行申请前提 · 查看 Lean 形式化](大同市人民防空工程建设和管理条例.lean#L301)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 易地建设费强制执行申请前提。县级以上主管部门责令限期缴纳，逾期不缴则申请法院强制执行。 -/
def canRequestJudicialEnforcement (underpaid paymentOrdered timeLimitExpired remainsUnpaid : Bool) : Bool := underpaid && paymentOrdered && timeLimitExpired && remainsUnpaid
theorem canRequestJudicialEnforcementRequiresUnderpaid (underpaid paymentOrdered timeLimitExpired remainsUnpaid : Bool) (h : canRequestJudicialEnforcement underpaid paymentOrdered timeLimitExpired remainsUnpaid = true) :
    underpaid = true := by
  cases underpaid <;> simp_all [canRequestJudicialEnforcement]
example : canRequestJudicialEnforcement true true true true = true := by decide
example : canRequestJudicialEnforcement false true true true = false := by decide
```

</details>

> 第二十八条　违反本条例，人民防空工程施工图设计文件未经审查或审查不合格的，建设单位擅自施工或者擅自变更施工图设计文件进行施工的，由县级以上人民政府人民防空主管部门责令限期改正；逾期不改正的，责令停止施工。

[第 28 条 · 擅自施工整改与停止施工 · 查看 Lean 形式化](大同市人民防空工程建设和管理条例.lean#L313)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 擅自施工整改与停止施工。将未经审查或审查不合格擅自施工或擅自变更后施工归为外部事实。 -/
def triggersStopWorkOrder (coveredUnauthorizedConstruction correctionOrdered timeLimitExpired remainsUncorrected : Bool) : Bool := coveredUnauthorizedConstruction && correctionOrdered && timeLimitExpired && remainsUncorrected
theorem triggersStopWorkOrderRequiresCoveredUnauthorizedConstruction (coveredUnauthorizedConstruction correctionOrdered timeLimitExpired remainsUncorrected : Bool) (h : triggersStopWorkOrder coveredUnauthorizedConstruction correctionOrdered timeLimitExpired remainsUncorrected = true) :
    coveredUnauthorizedConstruction = true := by
  cases coveredUnauthorizedConstruction <;> simp_all [triggersStopWorkOrder]
example : triggersStopWorkOrder true true true true = true := by decide
example : triggersStopWorkOrder false true true true = false := by decide
```

</details>

> 第三十条　违反本条例，《人民防空工程平时使用证》审验不合格的，由县级以上人民政府人民防空主管部门责令限期整改，整改后仍不合格的，不得继续使用。

[第 30 条 · 平时使用证审验整改 · 查看 Lean 形式化](大同市人民防空工程建设和管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 平时使用证审验整改。区分审验合格、初次不合格和整改后仍不合格的结果 -/
inductive ReviewOutcome where
  | passed | failedInitialReview | failedAfterRectification

inductive ReviewConsequence where
  | noMeasureUnderThisArticle | orderCorrectionByDeadline | continuedUseProhibited

def reviewConsequence : ReviewOutcome → ReviewConsequence
  | .passed => .noMeasureUnderThisArticle
  | .failedInitialReview => .orderCorrectionByDeadline
  | .failedAfterRectification => .continuedUseProhibited

theorem failedRectificationBarsContinuedUse :
    reviewConsequence .failedAfterRectification = .continuedUseProhibited := rfl

example : reviewConsequence .failedInitialReview = .orderCorrectionByDeadline := rfl
example : reviewConsequence .passed = .noMeasureUnderThisArticle := rfl
```

</details>

### [大同市企业集体合同条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174344ce1a97df9)

索引公布日 2019-08-09，施行日 2019-10-01。

> 第八条　签订集体合同必须经过集体协商。
> 集体协商代表每方为三至十人，候补协商代表一至二人，职工与企业双方的协商人数对等，并各自确定一名首席代表。企业有女职工的，协商代表中应有女代表。
> 协商代表的任期与集体合同期限相同。

[第 8 条 · 双方正式代表人数 · 查看 Lean 形式化](大同市企业集体合同条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 双方正式代表人数。职工与企业的正式协商代表每方三至十人且人数对等 -/
def representativeCountsValid (workers employer : Nat) : Prop :=
  3 ≤ workers ∧ workers ≤ 10 ∧ 3 ≤ employer ∧ employer ≤ 10 ∧ workers = employer

theorem employerMinimum (workers employer : Nat)
    (h : representativeCountsValid workers employer) : 3 ≤ employer :=
  h.2.2.1

example : representativeCountsValid 3 3 := by
  unfold representativeCountsValid
  decide

example : ¬ representativeCountsValid 3 4 := by
  unfold representativeCountsValid
  decide
```

</details>

> 第十三条　集体协商未达成一致或出现未预料的情况时，经双方协商代表同意可以中止协商，但同时应确定恢复协商的时间、地点和内容。

[第 13 条 · 中止协商及恢复安排 · 查看 Lean 形式化](大同市企业集体合同条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中止协商及恢复安排。未达成一致或出现未预料情况时，双方代表同意可以中止，同时确定恢复时间、地点和内容 -/
def compliantSuspension (noAgreement unexpected bothConsent time place agenda : Bool) : Bool :=
  (noAgreement || unexpected) && bothConsent && time && place && agenda

theorem missingResumptionPlace (noAgreement unexpected bothConsent time agenda : Bool) :
    compliantSuspension noAgreement unexpected bothConsent time false agenda = false := by
  simp [compliantSuspension]

example : compliantSuspension false true true true true true = true := rfl
example : compliantSuspension true false false true true true = false := rfl
```

</details>

### [大同市企务公开条例](https://flk.npc.gov.cn/detail?id=ff808081736ba7420174346d47237b55)

索引公布日 2019-08-09，施行日 2019-10-01。

> 第八条　企务公开的主要形式是职工代表大会。企业每年至少向职工大会或者职工代表大会公开企务一次。企业工会或者三分之一以上职工代表有权提出属于公开事项的提案，由职工大会或者职工代表大会讨论决定。
> 遇有重大事项需要公开，经企业法定代表人、企业工会或者三分之一以上职工代表提议，应当召开临时职工大会或者职工代表大会予以公开。
> 法律、法规规定需要经职工大会或者职工代表大会审议、通过、决定的事项，应当事前予以公开，依法由职工大会或者职工代表大会审议、通过、决定。

[第 8 条 · 前两款 · 查看 Lean 形式化](大同市企务公开条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 前两款。企业每年至少向职工大会或职工代表大会公开一次，重大事项须公开且经任一列明主体提议的，应召开临时会议 -/
def annualMeetingDisclosureMet (staffMeetingCount delegateMeetingCount : Nat) : Bool :=
  decide (1 ≤ staffMeetingCount + delegateMeetingCount)

def specialMeetingRequired (majorDisclosureNeeded legalRepresentativeProposes
    unionProposes : Bool) (supportingDelegates totalDelegates : Nat) : Bool :=
  majorDisclosureNeeded &&
    (legalRepresentativeProposes || unionProposes ||
      decide (0 < totalDelegates ∧ 3 * supportingDelegates ≥ totalDelegates))

theorem oneThirdTriggersSpecialMeeting (n : Nat) (positive : 0 < n) :
    specialMeetingRequired true false false n (3 * n) = true := by
  simp [specialMeetingRequired, positive]

example : specialMeetingRequired true false false 2 7 = false := by decide
example : specialMeetingRequired true false true 0 9 = true := by decide
example : specialMeetingRequired false true true 3 9 = false := by decide
example : annualMeetingDisclosureMet 0 1 = true := by decide
example : annualMeetingDisclosureMet 0 0 = false := by decide
```

</details>

> 第十二条　任何组织和个人对违反本条例的行为有权举报和控告，市、县（区）人民政府及其有关行政部门接到举报、控告，应当依法及时进行调查、核实、处理。

[第 12 条 · 主管机关接收举报或控告 · 查看 Lean 形式化](大同市企务公开条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管机关接收举报或控告。市、县（区）政府及其有关行政部门接到违反本条例行为的举报或控告时，应依法及时调查、核实并处理 -/
def timelyInvestigationVerificationAndHandlingRequired
    (competentRecipient receivedReport receivedAccusation : Bool) : Bool :=
  competentRecipient && (receivedReport || receivedAccusation)

theorem eitherSubmissionTriggersResponse :
    timelyInvestigationVerificationAndHandlingRequired true true false = true ∧
    timelyInvestigationVerificationAndHandlingRequired true false true = true := by
  decide

example : timelyInvestigationVerificationAndHandlingRequired true true true = true := by decide
example : timelyInvestigationVerificationAndHandlingRequired true false false = false := by decide
example : timelyInvestigationVerificationAndHandlingRequired false true true = false := by decide
```

</details>

### [大同市促进博物馆发展条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5b563d63379e)

索引公布日 2024-04-01，施行日 2024-04-01。

> 第十七条　博物馆享有本馆藏品数字化创作作品的知识产权，任何单位或者个人不得侵犯。
> 鼓励非国有博物馆开展数字化保护与展示利用，支持非国有博物馆联合办展、巡回展览、流动展览、网上展示，提高藏品展示利用水平。

[第 17 条 · 馆藏数字化作品与非国有博物馆扶持 · 查看 Lean 形式化](大同市促进博物馆发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 馆藏数字化作品与非国有博物馆扶持。本馆藏品的数字化创作作品属于本条知识产权条款的对象。非国有博物馆开展列举的展览或展示方式可获支持。 -/
def collectionWorkCovered (ownCollection digitalCreativeWork : Bool) : Bool :=
  ownCollection && digitalCreativeWork

inductive ExhibitionMode where
  | joint | touring | mobile | online | other

def listedExhibitionSupport (nonStateMuseum : Bool) (mode : ExhibitionMode) : Bool :=
  nonStateMuseum && (match mode with
    | .joint | .touring | .mobile | .online => true
    | .other => false)

theorem jointAndOnlineDisplaySupported :
    listedExhibitionSupport true .joint = true ∧
    listedExhibitionSupport true .online = true := by decide

example : collectionWorkCovered true true = true := by decide
example : collectionWorkCovered false true = false := by decide
example : listedExhibitionSupport false .touring = false := by decide
```

</details>

> 第十八条　博物馆应当以本馆藏品为基础，开展有关文物保护利用与传承、文物科技保护和应用技术等的研究，推动研究成果转化应用。

[第 18 条 · 馆藏研究与成果转化应用 · 查看 Lean 形式化](大同市促进博物馆发展条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 馆藏研究与成果转化应用。在列举的文物研究领域中，以本馆藏品为基础开展研究并推动成果转化应用。 -/
inductive CollectionResearchField where
  | heritageProtectionUseAndTransmission | scientificConservation | appliedTechnology

def researchStepsRecorded (_ : CollectionResearchField)
    (basedOnOwnCollection researchConducted applicationPromoted : Bool) : Bool :=
  basedOnOwnCollection && researchConducted && applicationPromoted

theorem conservationResearchRequiresApplicationEffort :
    researchStepsRecorded .scientificConservation true true false = false := by decide

example : researchStepsRecorded .appliedTechnology true true true = true := by decide
example : researchStepsRecorded .heritageProtectionUseAndTransmission false true true = false := by decide
```

</details>

### [大同市再生资源回收利用管理条例](https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a)

索引公布日 2019-08-09，施行日 2019-10-01。

> 第十一条　再生资源回收站（点）应当符合下列要求:
> （一）与环境卫生设施统一规划布局，不影响社区容貌;
> （二）占地面积与回收业务相适应，地面硬化，便于运输；
> （三）有围墙、顶棚等必要的防扩散、防渗漏设施，不影响社区环境；
> （四）加强火源、电源安全管理，符合消防规定。
> 再生资源社区回收站（点）内只能对再生资源进行简单分类，应当做到日收日清，不得超时堆放，不得从事再生资源拆解、清洗等可能产生环境污染的加工业务。

[第 11 条 · 再生资源社区回收站点内作业 · 查看 Lean 形式化](大同市再生资源回收利用管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 再生资源社区回收站点内作业。社区站点内仅可简单分类，须日收日清，禁止超时堆放及可能产生环境污染的加工。 -/
def communityOperations (onlySimpleSorting clearedDaily overtimeStorage pollutingProcessing : Bool) : Prop :=
  onlySimpleSorting = true ∧ clearedDaily = true ∧ overtimeStorage = false ∧ pollutingProcessing = false

theorem sameDayClearingRequired {onlySimpleSorting clearedDaily overtimeStorage pollutingProcessing : Bool}
    (h : communityOperations onlySimpleSorting clearedDaily overtimeStorage pollutingProcessing) :
    clearedDaily = true ∧ overtimeStorage = false := ⟨h.2.1, h.2.2.1⟩

example : communityOperations true true false false := by unfold communityOperations; decide
example : ¬ communityOperations true true false true := by unfold communityOperations; decide
```

</details>

> 第十四条　生产列入国家强制回收名录的产品或者包装物的企业，应当对废弃的产品或者包装物负责回收。
> 对前款规定的废弃产品或者包装物，生产者委托销售者或者其他组织进行回收或者委托废物利用企业进行利用的，受托方应当依照有关法律、法规的规定和合同的约定负责回收。
> 企业对失去原效用的原材料应当自行回收，并进行分类、整理，合理堆放，杜绝二次污染。

[第 14 条 · 企业处理失去原有效用的原材料 · 查看 Lean 形式化](大同市再生资源回收利用管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业处理失去原有效用的原材料。企业须自行回收、分类、整理、合理堆放，并杜绝二次污染。 -/
def spentMaterialsHandling (recoveredInternally sorted organized storedProperly secondaryPollution : Bool) : Prop :=
  recoveredInternally = true ∧ sorted = true ∧ organized = true ∧
    storedProperly = true ∧ secondaryPollution = false

theorem ownRecoveryWithoutSecondaryPollution
    {recoveredInternally sorted organized storedProperly secondaryPollution : Bool}
    (h : spentMaterialsHandling recoveredInternally sorted organized storedProperly secondaryPollution) :
    recoveredInternally = true ∧ secondaryPollution = false := ⟨h.1, h.2.2.2.2⟩

example : spentMaterialsHandling true true true true false := by unfold spentMaterialsHandling; decide
example : ¬ spentMaterialsHandling true true true false false := by unfold spentMaterialsHandling; decide
```

</details>

### [大同市农村公路养护管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06)

国家库快照版本 4028abcc6127779301612870f0e02f06。

> 第十四条　农村公路养护资金提倡采用社会捐助、沿线受益单位捐助等多渠道、多形式的方式筹集。

[第 14 条 · 农村公路养护社会资金倡导 · 查看 Lean 形式化](大同市农村公路养护管理条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村公路养护社会资金倡导。养护资金提倡社会捐助或沿线受益单位捐助等多渠道筹集 -/
def ruralRoadMaintenanceDonations (ruralRoadMaintenanceFunding publicDonation roadsideBeneficiaryDonation : Bool) : Bool :=
  ruralRoadMaintenanceFunding && (publicDonation || roadsideBeneficiaryDonation)

theorem ruralRoadMaintenanceDonationsBoundary :
    ruralRoadMaintenanceDonations true true true = true ∧ ruralRoadMaintenanceDonations false true true = false := by decide

example : ruralRoadMaintenanceDonations true true true = true := by decide
example : ruralRoadMaintenanceDonations false true true = false := by decide
```

</details>

> 第十七条　村道养护资金的主要来源包括：
> （一）省人民政府交通运输主管部门从成品油消费税中统筹安排的农村公路养护资金；
> （二）县（区）人民政府从财政预算中安排不低于上年一般预算收入百分之一的农村公路养护资金；
> （三）村民委员会采用“一事一议”方法出资出劳或者自修、自建和自养。

[第 17 条 · 村道养护资金的县区财政预算部分 · 查看 Lean 形式化](大同市农村公路养护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村道养护资金的县区财政预算部分。县区财政预算安排的农村公路养护资金不低于上年一般预算收入的百分之一 -/
def villageRoadBudgetMeetsMinimum (previousRevenue allocation : Nat) : Prop :=
  previousRevenue ≤ 100 * allocation

theorem villageRoadBudgetAtOnePercent (previousRevenue allocation : Nat)
    (h : previousRevenue = 100 * allocation) :
    villageRoadBudgetMeetsMinimum previousRevenue allocation := by
  unfold villageRoadBudgetMeetsMinimum
  rw [h]
  exact Nat.le_refl _

example : villageRoadBudgetMeetsMinimum 10000 100 := by
  unfold villageRoadBudgetMeetsMinimum
  decide
example : ¬ villageRoadBudgetMeetsMinimum 10001 100 := by
  unfold villageRoadBudgetMeetsMinimum
  decide
```

</details>

> 第二十七条　农村公路养护质量应当达到：路面平整坚实、横坡适度、路肩整洁、边坡稳定和排水畅通，构造物、桥涵及隧道完好，沿线设施完善，绿化协调美观。

[第 27 条 · 农村公路养护质量 · 查看 Lean 形式化](大同市农村公路养护管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村公路养护质量。养护质量须满足路面、横坡、路肩、边坡、排水、构造物桥涵隧道、沿线设施及绿化各项标准 -/
def roadMaintenanceQuality
    (firmEvenSurface properCrossfall tidyShoulder stableSlope clearDrainage
      soundStructures completeFacilities coordinatedGreenery : Bool) : Bool :=
  firmEvenSurface && properCrossfall && tidyShoulder && stableSlope && clearDrainage &&
    soundStructures && completeFacilities && coordinatedGreenery

theorem roadMaintenanceRequiresAllCriteria
    (firmEvenSurface properCrossfall tidyShoulder stableSlope clearDrainage
      soundStructures completeFacilities coordinatedGreenery : Bool) :
    roadMaintenanceQuality firmEvenSurface properCrossfall tidyShoulder stableSlope clearDrainage
      soundStructures completeFacilities coordinatedGreenery = true ↔
      firmEvenSurface = true ∧ properCrossfall = true ∧ tidyShoulder = true ∧ stableSlope = true ∧
        clearDrainage = true ∧ soundStructures = true ∧ completeFacilities = true ∧
          coordinatedGreenery = true := by
  simp [roadMaintenanceQuality, Bool.and_eq_true, and_assoc]

example : roadMaintenanceQuality true true true true true true true true = true := by decide
example : roadMaintenanceQuality true true true true false true true true = false := by decide
```

</details>

### [大同市农村自建房屋质量管理条例](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f673fc4761b25)

索引公布日 2022-01-17，施行日 2022-05-01。

> 第十条　乡（镇）人民政府、街道办事处应当加强规划实施监督和施工过程质量安全管理，建立村民住宅建设档案。
> 自建房人建设房屋应当选择经过建筑技能培训、满足技能要求的建筑施工人员或者有资质的建筑施工企业。
> 受村民委托的建筑施工人员或者施工单位应当按照设计图、施工技术标准和操作规程施工，形成施工记录，对施工作业安全与质量安全负责。

[第 10 条 · 第二款承建主体的选择 · 查看 Lean 形式化](大同市农村自建房屋质量管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款承建主体的选择。施工人员须同时经过技能培训并满足技能要求，具有资质的施工企业为另一选择 -/
inductive ContractorChoice where
  | worker (trained meetsSkillRequirements : Bool)
  | enterprise (qualified : Bool)

def contractorMeetsChoiceRule : ContractorChoice → Prop
  | .worker trained meetsSkillRequirements => trained = true ∧ meetsSkillRequirements = true
  | .enterprise qualified => qualified = true

theorem trainingAloneDoesNotQualifyWorker :
    ¬ contractorMeetsChoiceRule (.worker true false) := by
  unfold contractorMeetsChoiceRule
  decide

example : contractorMeetsChoiceRule (.worker true true) := by
  unfold contractorMeetsChoiceRule
  decide

example : contractorMeetsChoiceRule (.enterprise true) := by
  unfold contractorMeetsChoiceRule
  decide

example : ¬ contractorMeetsChoiceRule (.enterprise false) := by
  unfold contractorMeetsChoiceRule
  decide
```

</details>

> 第十五条　市场监管部门负责对生产、流通环节的建筑材料产品质量进行监督管理，加强建筑材料产品质量抽查，并将相关信息及时向社会公示。
> 技术服务

[第 15 条 · 市场监管部门产品质量监督职责 · 查看 Lean 形式化](大同市农村自建房屋质量管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场监管部门产品质量监督职责。分别记录对生产及流通环节的质量监督，并列纳入加强抽查和及时公示 -/
def materialsOversightMet (production distribution strongerSampling timelyDisclosure : Prop) :
    Prop :=
  production ∧ distribution ∧ strongerSampling ∧ timelyDisclosure

theorem materialsOversightAfterBothStages
    {production distribution strongerSampling timelyDisclosure : Prop}
    (overseesProduction : production) (overseesDistribution : distribution) :
    materialsOversightMet production distribution strongerSampling timelyDisclosure ↔
      strongerSampling ∧ timelyDisclosure := by
  constructor
  · intro meets
    exact meets.2.2
  · intro remaining
    exact ⟨overseesProduction, overseesDistribution, remaining⟩

example : materialsOversightMet True True True True := ⟨trivial, trivial, trivial, trivial⟩

example : ¬ materialsOversightMet True True True False := fun meets => meets.2.2.2
```

</details>

### [大同市地下空间规划管理条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5c62e7313e93)

索引公布日 2024-04-01，施行日 2024-04-01。

> 第三条　本条例所称地下空间，是指地表以下的空间，包括结建式地下空间和单建式地下空间。
> 结建式地下空间是指结合地表建筑一并开发建设的地下空间。
> 单建式地下空间是指独立开发建设的地下空间。城市道路、交通场站、公共绿地与公共广场等公共用地下方的地下空间，视为单建式地下空间。

[第 3 条 · 单建式地下空间认定 · 查看 Lean 形式化](大同市地下空间规划管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单建式地下空间认定。地表以下独立开发建设的地下空间属于单建式，公共用地下方的地下空间视为单建式 -/
def standaloneUnderground (belowSurface independentlyDeveloped beneathPublicLand : Bool) :
    Bool :=
  belowSurface && (independentlyDeveloped || beneathPublicLand)

theorem publicLandUndergroundDeemedStandalone (independentlyDeveloped : Bool) :
    standaloneUnderground true independentlyDeveloped true = true := by
  cases independentlyDeveloped <;> decide

example : standaloneUnderground true true false = true := by decide
example : standaloneUnderground true false false = false := by decide
example : standaloneUnderground false true true = false := by decide
```

</details>

> 第九条　市人民政府规划和自然资源主管部门会同住房和城乡建设、人民防空、交通运输、城市管理、文物等部门，编制城市地下空间专项规划，报本级人民政府批准后实施。
> 城市地下空间专项规划的修改按照制定程序执行。

[第 9 条 · 专项规划制定与修改的行政程序 · 查看 Lean 形式化](大同市地下空间规划管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项规划制定与修改的行政程序。市规划和自然资源主管部门会同有关部门编制，专项规划报本级人民政府批准后实施，修改按照制定程序执行 -/
def adoptionProcedureSatisfied (jointPreparation sameLevelApproval : Bool) : Bool :=
  jointPreparation && sameLevelApproval

def amendmentProcedureSatisfied (jointPreparation sameLevelApproval : Bool) : Bool :=
  jointPreparation && sameLevelApproval

theorem amendmentFollowsAdoptionProcedure (jointPreparation sameLevelApproval : Bool) :
    amendmentProcedureSatisfied jointPreparation sameLevelApproval = true ↔
      jointPreparation = true ∧ sameLevelApproval = true := by
  cases jointPreparation <;> cases sameLevelApproval <;> decide

example : adoptionProcedureSatisfied true true = true := by decide
example : amendmentProcedureSatisfied true true = true := by decide
example : amendmentProcedureSatisfied false true = false := by decide
```

</details>

> 第二十条　兼顾人民防空要求的单建式地下空间应当修建不低于地下总建筑面积百分之三十的人民防空工程。

[第 20 条 · 单建式地下空间的配建比例 · 查看 Lean 形式化](大同市地下空间规划管理条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单建式地下空间的配建比例。兼顾人民防空要求的单建式地下空间依法安排不低于地下总建筑面积百分之三十的配建面积 -/
def legalAllocationRatioMet (coveredStandAloneProject : Bool) (totalArea allocatedArea : Nat) : Bool :=
  coveredStandAloneProject && decide (0 < totalArea ∧ 30 * totalArea ≤ 100 * allocatedArea)

theorem legalAllocationRatioBoundary :
    legalAllocationRatioMet true 100 30 = true ∧ legalAllocationRatioMet true 100 29 = false := by decide

example : legalAllocationRatioMet true 100 31 = true := by decide
example : legalAllocationRatioMet false 100 30 = false := by decide
```

</details>

### [大同市地方立法条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709)

国家库快照版本 4028abcc612777930161287a54f53709。

> 第七条　在市人民代表大会闭会期间，市人民代表大会常务委员会可以对市人民代表大会制定的地方性法规进行补充和修改，但不得同该法规的基本原则相抵触。

[第 7 条 · 常委会补充或修改市人民代表大会制定的地方性法规 · 查看 Lean 形式化](大同市地方立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会补充或修改市人民代表大会制定的地方性法规。把闭会、法规制定主体及与基本原则相容纳入本条权限判断。 -/
def StandingCommitteeAmendment (inRecess enactedByCongress conflictsWithPrinciples : Bool) :
    Prop :=
  inRecess = true ∧ enactedByCongress = true ∧ conflictsWithPrinciples = false

theorem conflictingAmendmentDisallowed (recess enactedByCongress : Bool) :
    ¬ StandingCommitteeAmendment recess enactedByCongress true := by
  intro h
  exact Bool.noConfusion h.2.2

example : StandingCommitteeAmendment true true false := by unfold StandingCommitteeAmendment; decide
example : ¬ StandingCommitteeAmendment true true true := by unfold StandingCommitteeAmendment; decide
example : ¬ StandingCommitteeAmendment false true false := by unfold StandingCommitteeAmendment; decide
```

</details>

> 第五十二条　交付市人民代表大会或其常务委员会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出，由主席团或主任会议决定是否列入会议议程。
> 未获得市人民代表大会通过又重新提出的地方性法规案，应当继续提请市人民代表大会审议决定。

[第 52 条 · 表决未通过的法规案重新提出 · 查看 Lean 形式化](大同市地方立法条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表决未通过的法规案重新提出。重新提出的条件包括全体会议表决未通过、提案人认为须制定且遵循规定程序。将大会表决未通过时的继续审议机关单独建模。 -/
def MayResubmit (failedPlenaryVote proposerDeemsNecessary followsProcedure : Bool) :
    Prop :=
  failedPlenaryVote = true ∧ proposerDeemsNecessary = true ∧ followsProcedure = true

def RequiresCongressReview (rejectedByCongress failedPlenaryVote proposerDeemsNecessary
    followsProcedure resubmitted : Bool) : Prop :=
  rejectedByCongress = true ∧
    MayResubmit failedPlenaryVote proposerDeemsNecessary followsProcedure ∧
    resubmitted = true

theorem congressRejectionRequiresCongressReview
    (failed necessary procedure : Bool) (h : MayResubmit failed necessary procedure) :
    RequiresCongressReview true failed necessary procedure true :=
  ⟨rfl, h, rfl⟩

example : RequiresCongressReview true true true true true := by unfold RequiresCongressReview MayResubmit; decide
example : ¬ RequiresCongressReview false true true true true := by unfold RequiresCongressReview MayResubmit; decide
example : ¬ MayResubmit true true false := by unfold MayResubmit; decide
```

</details>

### [大同市城乡规划条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c)

索引公布日 2014-11-28，施行日 2014-11-28。

> 第二十三条　批准的城乡规划，由组织编制机关依法向社会公布，法律、行政法规规定不得公开的除外。

[第 23 条 · 批准后的城乡规划公布 · 查看 Lean 形式化](大同市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 批准后的城乡规划公布。组织编制机关应依法向社会公布已批准的城乡规划，法律或行政法规规定不得公开的除外。 -/
def planningPublicationRequired
    (approved statuteProhibits regulationProhibits : Bool) : Bool :=
  approved && !(statuteProhibits || regulationProhibits)

theorem eitherStatutoryProhibitionPrecludesDuty (statuteProhibits regulationProhibits : Bool)
    (prohibited : (statuteProhibits || regulationProhibits) = true) :
    planningPublicationRequired true statuteProhibits regulationProhibits = false := by
  simp [planningPublicationRequired, prohibited]

example : planningPublicationRequired true false false = true := by decide
example : planningPublicationRequired true false true = false := by decide
example : planningPublicationRequired false false false = false := by decide
```

</details>

> 第二十六条　城镇旧区改造应当整体规划，合理确定建设规模，成片开发；保护历史文化遗产、历史环境，传承传统风貌；完善绿地、商业网点、停车场等基础设施和公共服务设施，优化城市交通，增强城市综合功能。

[第 26 条 · 城镇旧区改造的规划与开发要求 · 查看 Lean 形式化](大同市城乡规划条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇旧区改造的规划与开发要求。刻画整体规划、合理确定建设规模及成片开发三项要求。 -/
def oldDistrictPlanningRequirementsMet
    (overallPlan reasonableScale contiguousDevelopment : Bool) : Bool :=
  overallPlan && reasonableScale && contiguousDevelopment

theorem piecemealRedevelopmentFailsPlanningRequirements (overallPlan reasonableScale : Bool) :
    oldDistrictPlanningRequirementsMet overallPlan reasonableScale false = false := by
  simp [oldDistrictPlanningRequirementsMet]

example : oldDistrictPlanningRequirementsMet true true true = true := by decide
example : oldDistrictPlanningRequirementsMet true true false = false := by decide
```

</details>

> 第三十四条　居住区域内的中小学、幼儿园，社区管理用房、医疗卫生用房，文化体育等设施由建设单位按照城乡规划技术规范和规划管理技术规定配建。

[第 34 条 · 开发单位配建职责 · 查看 Lean 形式化](大同市城乡规划条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发单位配建职责。居住区域内列举教育、社区、医疗、文体设施由建设单位依规划要求配建 -/
def residentialAuxiliaryFacilities (residentialArea education communityService healthFacility cultureOrSport developer followsPlanningStandards : Bool) : Bool :=
  residentialArea && (education || communityService || healthFacility || cultureOrSport) && developer && followsPlanningStandards

theorem residentialAuxiliaryFacilitiesBoundary :
    residentialAuxiliaryFacilities true true true true true true true = true ∧ residentialAuxiliaryFacilities true true true true true true false = false := by decide

example : residentialAuxiliaryFacilities true true true true true true true = true := by decide
example : residentialAuxiliaryFacilities true true true true true true false = false := by decide
```

</details>

### [大同市城市供水条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2)

国家库快照版本 4028abcc6127779301612813346053c2。

> 第十条　新建、改建、扩建的住宅物业项目，应当按照“水表出户、一户一表、抄表到户”的规定配套建设给水系统。水表出户所需费用纳入主体工程建设项目总概算。

[第 10 条 · 新建、改建、扩建住宅物业项目的配套给水和总概算 · 查看 Lean 形式化](大同市城市供水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建、改建、扩建住宅物业项目的配套给水和总概算。配套条件包括水表出户、一户一表、抄表到户及出户费用纳入主体工程建设项目总概算 -/
def residentialSupplyRequirements
    (meterOutside oneMeterPerHousehold householdReading costInMainEstimate : Bool) : Prop :=
  meterOutside = true ∧ oneMeterPerHousehold = true ∧
    householdReading = true ∧ costInMainEstimate = true

theorem residential_supply_requires_all_four_conditions
    (outside separate reading estimate : Bool)
    (h : residentialSupplyRequirements outside separate reading estimate) :
    (outside && separate && reading && estimate) = true := by
  obtain ⟨rfl, rfl, rfl, rfl⟩ := h
  rfl

example : residentialSupplyRequirements true true true true := by
  unfold residentialSupplyRequirements
  decide

example : ¬ residentialSupplyRequirements true true true false := by
  unfold residentialSupplyRequirements
  decide
```

</details>

> 第二十三条　使用城市供水应当根据不同用水性质类别分装水表计量，分别计收水费。分装水表计量确有困难的，城市供水企业根据其不同用水性质类别的用水量，确定用水比例，按比例计收水费；不分装水表计量，又不按城市供水企业确定的用水比例交费的，按其中最高类别水价计收水费。
> 计量水表应当经法定计量检测机构检测合格，方可安装使用。计量水表应当每两年进行一次周期检定。

[第 23 条 · 城市供水未分装水表时的最高类别计价 · 查看 Lean 形式化](大同市城市供水条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市供水未分装水表时的最高类别计价。分装计量和按供水企业确定比例交费两者均欠缺时适用最高类别水价 -/
def highestCategoryRateApplies (separateMeters paysBySetRatio : Bool) : Bool :=
  !separateMeters && !paysBySetRatio

theorem highest_rate_requires_both_omissions (meters ratio : Bool) :
    highestCategoryRateApplies meters ratio = true ↔
      meters = false ∧ ratio = false := by
  cases meters <;> cases ratio <;> decide

example : highestCategoryRateApplies false false = true := by decide
example : highestCategoryRateApplies false true = false := by decide
example : highestCategoryRateApplies true false = false := by decide
```

</details>

### [大同市城市供热条例](https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808)

索引公布日 2019-08-09，施行日 2019-10-01。

> 第十七条　供热期内，除因不可抗力原因或者用户责任影响正常供热外，应当保证未实行分户计量的住宅物业室内温度保持在18±2℃，保证实行分户计量的住宅物业室内温度可以调控到18±2℃；非住宅物业的室内温度由供用热双方合同约定。

[第 17 条 · 供热期住宅室内温度要求 · 查看 Lean 形式化](大同市城市供热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供热期住宅室内温度要求。不可抗力或用户责任影响正常供热时适用例外。其余情况下，未分户计量住宅应保持相应室内温度，分户计量住宅应能调到相应室内温度。示例以整数摄氏度检查区间端点。 -/
def inResidentialTemperatureBand (temperature : Int) : Prop :=
  16 ≤ temperature ∧ temperature ≤ 20

def meetsResidentialHeatingRule
    (duringHeating metered forceMajeureAffectsHeating userFaultAffectsHeating : Bool)
    (maintainedTemperature : Int) (canAdjustToBand : Prop) : Prop :=
  duringHeating = true →
    forceMajeureAffectsHeating = false →
    userFaultAffectsHeating = false →
    if metered then canAdjustToBand else inResidentialTemperatureBand maintainedTemperature

theorem unmeteredBelowMinimumFails (temperature : Int) (h : temperature < 16) :
    ¬ meetsResidentialHeatingRule true false false false temperature True := by
  intro meets
  have band := meets rfl rfl rfl
  exact (Int.not_le.mpr h) band.1

example : meetsResidentialHeatingRule true false false false 20 False := by
  unfold meetsResidentialHeatingRule inResidentialTemperatureBand
  decide
example : ¬ meetsResidentialHeatingRule true true false false 18 False := by
  simp [meetsResidentialHeatingRule]
example : meetsResidentialHeatingRule true false false true 15 False := by
  simp [meetsResidentialHeatingRule]
```

</details>

> 第三十六条　用户应当于供热前向供热单位足额交纳热费。逾期未交费的，供热单位可以采取暂缓供热、限热或者停止供热等措施，并自逾期之日起按照所欠热费总额的千分之三按日加收违约金，加收的违约金不得超过本金。

[第 36 条 · 逾期热费违约金的日费率与本金上限 · 查看 Lean 形式化](大同市城市供热条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逾期热费违约金的日费率与本金上限。自逾期之日起按欠费本金的千分之三按日累计，最高为本金。以本金计量单位的千分之一表示结果，保留精确金额。 -/
def lateFeeInThousandths (principal daysOverdue : Nat) : Nat :=
  min (principal * 3 * daysOverdue) (principal * 1000)

theorem lateFeeEqualsPrincipalAtCap (principal daysOverdue : Nat)
    (h : principal * 1000 ≤ principal * 3 * daysOverdue) :
    lateFeeInThousandths principal daysOverdue = principal * 1000 := by
  unfold lateFeeInThousandths
  exact Nat.min_eq_right h

example : lateFeeInThousandths 100 10 = 3000 := by decide
example : lateFeeInThousandths 100 334 = 100000 := by decide
example : lateFeeInThousandths 100 0 = 0 := by decide
```

</details>

### [大同市城市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9)

索引公布日 2025-06-13，施行日 2025-10-01。

> 第十一条　机关办公区、幼儿园、学校、医院等区域为禁止养犬区。

[第 11 条 · 禁止养犬区 · 查看 Lean 形式化](大同市城市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止养犬区。将条文明列的四类区域及其他已归入禁养区的区域分别表示。 -/
inductive KeepingArea where
  | agencyOffice | kindergarten | school | hospital | other

def areaProhibitsKeeping (area : KeepingArea) (otherwiseProhibited : Bool) : Bool :=
  match area with
  | .agencyOffice | .kindergarten | .school | .hospital => true
  | .other => otherwiseProhibited
theorem educational_sites_prohibit_keeping (other : Bool) :
    areaProhibitsKeeping .kindergarten other = true ∧
    areaProhibitsKeeping .school other = true := ⟨rfl, rfl⟩
example : areaProhibitsKeeping .hospital false = true := rfl
example : areaProhibitsKeeping .other false = false := rfl
```

</details>

> 第十二条　禁止饲养烈性犬、大型犬。单位确因工作需要饲养的除外。
> 禁止饲养烈性犬、大型犬的具体名录由市城市管理部门会同公安、农业农村等有关部门认定、调整并向社会公布。

[第 12 条 · 烈性犬、大型犬禁养及单位例外 · 查看 Lean 形式化](大同市城市养犬管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 烈性犬、大型犬禁养及单位例外。按已认定的烈性犬、大型犬类别判断，单位确因工作需要饲养的情形适用例外。 -/
def dogCategoryProhibitsKeeping (aggressive large isOrganization workNeeded : Bool) : Bool :=
  (aggressive || large) && !(isOrganization && workNeeded)
theorem work_needs_exception (aggressive large : Bool) :
    dogCategoryProhibitsKeeping aggressive large true true = false := by
  cases aggressive <;> cases large <;> rfl
example : dogCategoryProhibitsKeeping false true true false = true := rfl
example : dogCategoryProhibitsKeeping true false false true = true := rfl
example : dogCategoryProhibitsKeeping true true true true = false := rfl
```

</details>

### [大同市城市市容和环境卫生管理办法](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350)

索引公布日 2021-01-18，施行日 2021-05-01。

> 第二十四条　禁止下列影响公共场所环境卫生的行为：
> （一）随地吐痰、便溺；
> （二）乱扔果皮、纸屑、烟蒂、饮料瓶、口香糖、包装袋等废弃物；
> （三）将责任区内的垃圾等废弃物清扫或者堆放至公共场所；
> （四）乱丢电池、荧光管、显示屏等有毒有害物品；
> （五）其他影响环境卫生的行为。
> 对宠物在户外排泄的粪便，饲养者应当立即清除。

[第 24 条 · 宠物饲养者的户外清除义务 · 查看 Lean 形式化](大同市城市市容和环境卫生管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宠物饲养者的户外清除义务。宠物在户外排泄粪便时，由饲养者立即清除 -/
def owesImmediatePetCleanup (isKeeper outdoors petDefecated : Bool) : Bool :=
  isKeeper && outdoors && petDefecated

theorem keeperMustClearOutdoorPetFeces (isKeeper outdoors petDefecated : Bool) :
    owesImmediatePetCleanup isKeeper outdoors petDefecated = true ↔
      isKeeper = true ∧ outdoors = true ∧ petDefecated = true := by
  cases isKeeper <;> cases outdoors <;> cases petDefecated <;> decide

example : owesImmediatePetCleanup true true true = true := by decide
example : owesImmediatePetCleanup true false true = false := by decide
```

</details>

> 第三十二条　城市公共厕所的设置，应当由县（区）人民政府城市市容和环境卫生主管部门根据城市居住人口密度和流动人口数量以及公共场所等特定区域的需要提出建议，并按照国家规定的标准由规划和自然资源、住房和城乡建设部门规划、设计，由城市建设单位建设，移交环境卫生单位管理。
> 对年久失修或者不符合规定标准的公共厕所，县（区）人民政府城市市容和环境卫生主管部门应当责令产权单位限期改造、修缮。

[第 32 条 · 县区市容环境卫生主管部门的限期整改责令 · 查看 Lean 形式化](大同市城市市容和环境卫生管理办法.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县区市容环境卫生主管部门的限期整改责令。对年久失修或不符合规定标准的公共厕所，应责令产权单位限期改造、修缮 -/
def mustOrderToiletRemediation (publicToilet longUnrepaired meetsStandard : Bool) : Bool :=
  publicToilet && (longUnrepaired || !meetsStandard)

theorem eitherDefectRequiresRemediationOrder
    (publicToilet longUnrepaired meetsStandard : Bool) :
    mustOrderToiletRemediation publicToilet longUnrepaired meetsStandard = true ↔
      publicToilet = true ∧ (longUnrepaired = true ∨ meetsStandard = false) := by
  cases publicToilet <;> cases longUnrepaired <;> cases meetsStandard <;> decide

example : mustOrderToiletRemediation true false false = true := by decide
example : mustOrderToiletRemediation true true true = true := by decide
example : mustOrderToiletRemediation true false true = false := by decide
```

</details>

### [大同市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778)

索引公布日 2022-01-17，施行日 2022-05-01。

> 第十三条　城市新建、改建、扩建项目的配套绿化工程，应当与主体工程同时规划、同时设计、同时施工、同时验收。确因特殊情况不能同时竣工的，经市人民政府城市绿化主管部门同意，可以推迟，但完成绿化的时间不得迟于主体工程竣工后的第一个绿化季节。

[第 13 条 · 城市建设项目配套绿化工程的竣工期限 · 查看 Lean 形式化](大同市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市建设项目配套绿化工程的竣工期限。配套绿化不能同时竣工的，延期须有特殊情况并经主管部门同意，且不得晚于第一个绿化季节。 -/
def greeningCompletionMet (simultaneous specialCase approved : Bool) (season : Nat) : Bool :=
  simultaneous || (specialCase && approved && decide (season ≤ 1))

theorem laterSeasonMissesDeadline (season : Nat) :
    greeningCompletionMet false true true (season + 2) = false := by
  unfold greeningCompletionMet
  have tooLate : ¬ (season + 2 ≤ 1) := by omega
  simp [tooLate]

example : greeningCompletionMet false true true 1 = true := rfl
example : greeningCompletionMet false true false 1 = false := rfl
example : greeningCompletionMet true false false 0 = true := rfl
```

</details>

> 第二十六条　经批准砍伐城市树木的，每砍伐一株树，应当在市城市绿化主管部门指定地补植胸径八厘米以上的同种或者等值树木不少于十株，保证成活。砍伐和补植工作应当在园林专业人员的技术指导下进行。

[第 26 条 · 经批准砍伐城市树木后的补植标准 · 查看 Lean 形式化](大同市城市绿化条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经批准砍伐城市树木后的补植标准。在指定地补植的树木须胸径至少八厘米且为同种或等值，并按每株被砍树至少十株计算。另将成活及专业技术指导作为独立条件。 -/
def qualifiesAsReplacement (diameterCm : Nat) (sameSpecies equalValue designatedSite : Bool) :
    Bool :=
  decide (8 ≤ diameterCm) && (sameSpecies || equalValue) && designatedSite

def replacementMet (felled qualifyingCount : Nat) (survival professionalGuidance : Bool) :
    Prop :=
  10 * felled ≤ qualifyingCount ∧ survival = true ∧ professionalGuidance = true

theorem exactReplacementQuotaSuffices (felled : Nat) :
    replacementMet felled (10 * felled) true true :=
  ⟨Nat.le_refl _, rfl, rfl⟩

example : qualifiesAsReplacement 8 false true true = true := rfl
example : qualifiesAsReplacement 7 true true true = false := rfl
example : replacementMet 2 20 true true := by unfold replacementMet; decide
example : ¬ replacementMet 2 19 true true := by unfold replacementMet; decide
```

</details>

### [大同市城市节约用水管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444)

国家库快照版本 4028abcc612777930161287659fe3444。

> 第十七条　用水单位和个人未经市城市节约用水行政主管部门审核批准不得擅自增加、转让用水计划指标和改变用水计划规定的用水性质。

[第 17 条 · 用水计划限制 · 查看 Lean 形式化](大同市城市节约用水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用水计划限制。未经审核批准，不得擅自增加或转让指标或改变用水性质 -/
def prohibitedPlanChange (approved increase transfer changeUse : Bool) : Bool :=
  !approved && (increase || transfer || changeUse)

theorem unapprovedTransferProhibited (increase changeUse : Bool) :
    prohibitedPlanChange false increase true changeUse = true := by
  simp [prohibitedPlanChange]

example : prohibitedPlanChange false false false true = true := by decide
example : prohibitedPlanChange true true true true = false := by decide
```

</details>

> 第二十五条　积极开展污水资源化的研究和开发，加强对不同层次净化污水处理设施的建设，提高净化污水利用率。
> 符合以下条件的单位，应当建设中水设施，积极利用中水：
> （一）宾（旅）馆、饭店、商店、公寓、综合服务楼及高层住宅等建筑面积在二万平方米以上的；
> （二）机关、科研单位、大专院校和大型综合型文化、体育设施的建筑面积在三万平方米以上的；
> （三）住宅小区规划人口在三万人以上（或者中水回用量每日在七百五十立方米以上）的；
> （四）其他具备使用中水条件的。

[第 25 条 · 第三项住宅小区中水设施 · 查看 Lean 形式化](大同市城市节约用水管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项住宅小区中水设施。住宅小区规划人口达到三万人或每日中水回用量达到七百五十立方米即触发设施建设和利用要求 -/
def residentialReuseRequired (population dailyReuse : Nat) : Bool :=
  decide (30000 ≤ population) || decide (750 ≤ dailyReuse)

theorem dailyReuseSuffices (population dailyReuse : Nat) (threshold : 750 ≤ dailyReuse) :
    residentialReuseRequired population dailyReuse = true := by
  simp [residentialReuseRequired, threshold]

example : residentialReuseRequired 30000 749 = true := by decide
example : residentialReuseRequired 29999 749 = false := by decide
```

</details>

### [大同市城镇排水与污水处理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0931019407389e4b272b)

索引公布日 2024-11-27，施行日 2025-01-01。

> 第十一条　从事工业、建筑、餐饮、医疗等活动的企业事业单位、个体工商户（以下称排水户）向排水设施排放污水的，应当取得污水排入排水管网许可证。
> 居民排放生活污水不需要申请领取污水排入排水管网许可证。
> 集中管理的建筑或者单位内有多个排水户的，可以由产权单位或者其委托的物业服务人统一申请领取污水排入排水管网许可证，并由领证单位对排水户的排水行为负责。
> 因施工作业需要向排水设施排入污水的，由建设单位申请领取污水排入排水管网许可证。

[第 11 条 · 多个排水户统一申领 · 查看 Lean 形式化](大同市城镇排水与污水处理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 多个排水户统一申领。集中管理且有多个排水户时，产权单位或受其委托的物业服务人可以统一申领 -/
def mayApplyJointly (centralized : Bool) (dischargers : Nat)
    (owner delegatedPropertyService : Bool) : Bool :=
  centralized && decide (1 < dischargers) && (owner || delegatedPropertyService)

theorem delegatedPropertyMayApply : mayApplyJointly true 2 false true = true := by decide

example : mayApplyJointly true 1 true false = false := by decide
example : mayApplyJointly true 2 false false = false := by decide
```

</details>

> 第二十七条　排水设施维护单位按照下列规定确定：
> （一）公共排水设施由市、县（区）人民政府依法确定的维护单位负责；
> （二）自用排水设施由产权单位（人）或者受委托单位、使用人负责；
> （三）难以确定维护单位的排水设施，由所在县（区）人民政府确定的维护单位负责。

[第 27 条 · 维护单位难以确定的排水设施 · 查看 Lean 形式化](大同市城镇排水与污水处理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 维护单位难以确定的排水设施。难以确定维护单位时，由设施所在县（区）人民政府确定维护单位 -/
def mayDesignateUnderFallback (maintainerUnclear sameCountyOrDistrict : Bool) : Bool :=
  maintainerUnclear && sameCountyOrDistrict

theorem locationCountyMayDesignate : mayDesignateUnderFallback true true = true := by decide

example : mayDesignateUnderFallback true false = false := by decide
example : mayDesignateUnderFallback false true = false := by decide
```

</details>

### [大同市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9413daf5037)

索引公布日 2026-10-08，施行日 2026-10-08。

> 第十七条　任何单位和个人都有权举报、投诉污染大气环境的行为。接到举报、投诉的部门，应当为举报人保密。

[第 17 条 · 污染大气环境举报投诉的保密 · 查看 Lean 形式化](大同市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 污染大气环境举报投诉的保密。收到污染大气环境举报或投诉的部门应为举报人保密。 -/
def ConfidentialityDuty (reportReceived complaintReceived keptConfidential : Bool) : Prop :=
  (reportReceived = true ∨ complaintReceived = true) → keptConfidential = true

theorem complaint_triggers_confidentiality {keptConfidential : Bool}
    (h : ConfidentialityDuty false true keptConfidential) : keptConfidential = true :=
  h (Or.inr rfl)

example : ConfidentialityDuty true false true := by
  unfold ConfidentialityDuty
  decide

example : ¬ ConfidentialityDuty false true false := by
  unfold ConfidentialityDuty
  decide
```

</details>

> 第十八条　禁止新建、改建、扩建列入淘汰类名录的大气污染工业项目，淘汰相关落后产能。
> 推广天然气、太阳能、风能、氢能等清洁能源的利用。

[第 18 条 · 列入淘汰类名录的大气污染工业项目 · 查看 Lean 形式化](大同市大气污染防治条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列入淘汰类名录的大气污染工业项目。对列入淘汰类名录的大气污染工业项目，禁止新建、改建和扩建。 -/
def ProjectProhibited (listed pollutingIndustrial newBuild rebuild expansion : Bool) : Prop :=
  listed = true ∧ pollutingIndustrial = true ∧
    (newBuild = true ∨ rebuild = true ∨ expansion = true)

theorem listed_expansion_prohibited (newBuild rebuild : Bool) :
    ProjectProhibited true true newBuild rebuild true :=
  ⟨rfl, rfl, Or.inr (Or.inr rfl)⟩

example : ProjectProhibited true true false true false := by
  unfold ProjectProhibited
  decide

example : ¬ ProjectProhibited false true true false false := by
  unfold ProjectProhibited
  decide
```

</details>

### [大同市大清河流域生态修复与保护条例](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018963242aa841c1)

索引公布日 2023-04-04，施行日 2023-05-01。

> 第十八条　市、[流域内县人民政府水行政主管部门应当统筹生态用水，优先满足城乡居民生活用水，按照上一级人民政府或者水行政主管部门确定的水量分配方案，实施用水统一调度。]{.mark}
> [市、流域内县人民政府应当根据地下水取水量控制指标、地下水水位控制指标和国家相关技术标准，合理确定本行政区域内地下水取水工程布局。]{.mark}

[第 18 条 · 地下水取水工程布局 · 查看 Lean 形式化](大同市大清河流域生态修复与保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地下水取水工程布局。市、流域内县人民政府确定本行政区域内工程布局时须考虑两项控制指标及国家相关技术标准 -/
def groundwaterLayoutBasis
    (withdrawalTarget waterLevelTarget nationalStandards : Bool) : Prop :=
  withdrawalTarget = true ∧ waterLevelTarget = true ∧ nationalStandards = true

theorem layoutBasisIncludesBothControlTargets (withdrawal level standards : Bool)
    (record : groundwaterLayoutBasis withdrawal level standards) :
    withdrawal = true ∧ level = true :=
  ⟨record.1, record.2.1⟩

example : groundwaterLayoutBasis true true true := by
  unfold groundwaterLayoutBasis
  decide
example : ¬ groundwaterLayoutBasis true false true := by
  unfold groundwaterLayoutBasis
  decide
```

</details>

> 第十九条　市、流域内县人民政府水行政主管部门应当将矿井水、再生水、集蓄雨水、空中水等非常规水源纳入水资源统一配置。
> 鼓励工业生产用水、河道生态、景观用水、城市绿化、建筑施工等优先使用非常规水源。
> [鼓励将符合标准要求的矿井水、再生水、集蓄雨水、空中水等非常规水源用于河流生态补水。]{.mark}

[第 19 条 · 使用非常规水源开展河流生态补水 · 查看 Lean 形式化](大同市大清河流域生态修复与保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 使用非常规水源开展河流生态补水。鼓励将符合标准要求的非常规水源用于河流生态补水 -/
def eligibleForRiverReplenishmentEncouragement
    (unconventional meetsStandards isRiverReplenishment : Bool) : Bool :=
  unconventional && meetsStandards && isRiverReplenishment

theorem noncompliantSourceOutsideReplenishmentEncouragement
    (unconventional isRiverReplenishment : Bool) :
    eligibleForRiverReplenishmentEncouragement unconventional false isRiverReplenishment =
      false := by
  cases unconventional <;> rfl

example : eligibleForRiverReplenishmentEncouragement true true true = true := rfl
example : eligibleForRiverReplenishmentEncouragement true true false = false := rfl
```

</details>

### [大同市学校校园和周边环境保护条例](https://flk.npc.gov.cn/detail?id=ff808081736ba742017433f8d50f78c0)

索引公布日 2019-08-09，施行日 2019-10-01。

> 第十七条　学校的教学活动由市、县（区）教育行政部门统一管理。
> 除国家统一规定外，未经市、县（区）教育行政部门批准，任何组织和个人不得责令学校停课、放假或抽调教师、学生进行商业活动和其他非教学活动。

[第 17 条 · 第二款的禁止性条件 · 查看 Lean 形式化](大同市学校校园和周边环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的禁止性条件。责令停课、放假或抽调教师学生参加非教学活动时，国家统一规定或教育行政部门批准均排除本款的禁止 -/
def barredSchoolInstruction (coveredAction nationalRule educationApproval : Bool) : Bool :=
  coveredAction && !nationalRule && !educationApproval

theorem approvedInstructionNotBarred (coveredAction nationalRule : Bool) :
    barredSchoolInstruction coveredAction nationalRule true = false := by
  cases coveredAction <;> cases nationalRule <;> decide

example : barredSchoolInstruction true false false = true := by decide
example : barredSchoolInstruction true true false = false := by decide
```

</details>

> 第二十四条　除教学需要外，任何人不得携带易燃、易爆、有毒、管制刀具以及其他违禁品、危险品进入学校。

[第 24 条 · 学校危险违禁品入校禁令及例外 · 查看 Lean 形式化](大同市学校校园和周边环境保护条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校危险违禁品入校禁令及例外。携带条列危险品违禁品进入学校受禁止，教学需要除外 -/
def dangerousItemsSchoolEntryRestriction (bringsListedDangerousItem entersSchool neededForTeaching : Bool) : Bool :=
  bringsListedDangerousItem && entersSchool && !neededForTeaching

theorem dangerousItemsSchoolEntryRestrictionBoundary :
    dangerousItemsSchoolEntryRestriction true true false = true ∧ dangerousItemsSchoolEntryRestriction true true true = false := by decide

example : dangerousItemsSchoolEntryRestriction true true false = true := by decide
example : dangerousItemsSchoolEntryRestriction true true true = false := by decide
```

</details>

> 第三十三条　违反本条例规定，在学校门前和两侧五十米设置各种小商品、维修、食品摊点等，县级以上城市管理部门应当予以取缔。

[第 33 条 · 学校门前及两侧的摊点 · 查看 Lean 形式化](大同市学校校园和周边环境保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校门前及两侧的摊点。小商品、维修、食品等摊点设在学校门前或两侧五十米范围内的，触发取缔义务 -/
def stallRemovalRequired (coveredStall atEntrance : Bool) (sideDistance : Option Nat) : Bool :=
  coveredStall && (atEntrance || sideDistance.any (fun meters => decide (meters ≤ 50)))

theorem sideStallBeyondFiftyNotCovered (coveredStall : Bool) (meters : Nat)
    (outside : 50 < meters) :
    stallRemovalRequired coveredStall false (some meters) = false := by
  have notWithin : ¬ meters ≤ 50 := Nat.not_le_of_gt outside
  simp [stallRemovalRequired, Option.any, notWithin]

example : stallRemovalRequired true false (some 50) = true := by decide
example : stallRemovalRequired true false (some 51) = false := by decide
```

</details>

### [大同市市政设施管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913)

索引公布日 2025-04-02，施行日 2025-05-01。

> 第五条　任何单位和个人有权对盗窃、损坏、侵占及其他影响市政设施正常使用的行为予以劝阻、举报，有关部门接到举报后应当依照权限及时处理。

[第 5 条 · 受理举报后的处理义务 · 查看 Lean 形式化](大同市市政设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受理举报后的处理义务。接到市政设施相关举报的有关部门应当依照权限及时处理 -/
def mustHandleMunicipalReport
    (affectsNormalUse received withinAuthority : Bool) : Bool :=
  affectsNormalUse && received && withinAuthority

theorem competentRecipientMustHandlePromptly (received : Bool) :
    mustHandleMunicipalReport true received true = received := by
  cases received <;> rfl

example : mustHandleMunicipalReport true true true = true := by decide
example : mustHandleMunicipalReport true false true = false := by decide
example : mustHandleMunicipalReport true true false = false := by decide
```

</details>

> 第七条　市政设施建设资金以政府投入为主，通过多种渠道筹集。

[第 7 条 · 全文 · 查看 Lean 形式化](大同市市政设施管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。市政设施资金以政府投入为主，多渠道筹集。 -/
def municipalFundingStructure7 (municipalInfrastructure governmentPrimary multipleChannels : Bool) : Bool := municipalInfrastructure && governmentPrimary && multipleChannels
theorem municipalFundingStructure7Positive : municipalFundingStructure7 true true true = true := rfl
example : municipalFundingStructure7 true true true = true := rfl
example : municipalFundingStructure7 true false true = false := rfl
```

</details>

> 第十九条　城市道路是指城市供车辆、行人通行的，具备一定技术条件的道路、桥梁及其附属设施。

[第 19 条 · 全文 · 查看 Lean 形式化](大同市市政设施管理条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。城市道路包括满足技术和通行条件的道路、桥梁及其附属设施。 -/
def urbanRoadDefinition19 (urban availableForTraffic technicalConditions road bridge accessory : Bool) : Bool := urban && availableForTraffic && technicalConditions && (road || bridge || accessory)
theorem urbanRoadDefinition19Positive : urbanRoadDefinition19 true true true false true false = true := rfl
example : urbanRoadDefinition19 true true true false true false = true := rfl
example : urbanRoadDefinition19 true false true true false false = false := rfl
```

</details>

> 第二十七条　根据城市建设或者其他特殊需要，市政设施主管部门可以对临时占用城市道路的单位或者个人决定缩小占用面积、缩短占用时间或者停止占用，并根据具体情况退还部分城市道路占用费。

[第 27 条 · 因建设或特殊需要调整道路临时占用 · 查看 Lean 形式化](大同市市政设施管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 因建设或特殊需要调整道路临时占用。市政设施主管部门可缩小面积、缩短时间或者停止占用，部分费用退还按具体情况处理 -/
def mayAdjustTemporaryRoadOccupation
    (temporaryOccupation urbanConstructionNeed otherSpecialNeed : Bool) : Bool :=
  temporaryOccupation && (urbanConstructionNeed || otherSpecialNeed)

theorem specialNeedAllowsOccupationAdjustment (urbanConstructionNeed : Bool) :
    mayAdjustTemporaryRoadOccupation true urbanConstructionNeed true = true := by
  cases urbanConstructionNeed <;> rfl

example : mayAdjustTemporaryRoadOccupation true true false = true := by decide
example : mayAdjustTemporaryRoadOccupation true false false = false := by decide
example : mayAdjustTemporaryRoadOccupation false true true = false := by decide
```

</details>

> 第四十一条　城市照明设施是指用于城市照明的照明器具以及配电、监控、节能等系统的设备和附属设施等。

[第 41 条 · 全文 · 查看 Lean 形式化](大同市市政设施管理条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。城市照明包括照明器具、配电、监控、节能系统设备及附属设施。 -/
def lightingFacility41 (urbanLighting purposeLighting purposeDistribution purposeMonitoring purposeSaving otherAccessory : Bool) : Bool := urbanLighting && (purposeLighting || purposeDistribution || purposeMonitoring || purposeSaving || otherAccessory)
theorem lightingFacility41Positive : lightingFacility41 true false true false false false = true := rfl
example : lightingFacility41 true false true false false false = true := rfl
example : lightingFacility41 false true false false false false = false := rfl
```

</details>

### [大同市建筑安全生产监督管理条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174340b76847cea)

索引公布日 2019-08-09，施行日 2019-10-01。

> 第五条　鼓励采用先进的科学技术，支持施工安全科学技术研究，推广施工安全先进经验及安全防护技术，促进施工安全管理科学化、标准化和规范化。

[第 5 条 · 施工安全科学技术政策覆盖 · 查看 Lean 形式化](大同市建筑安全生产监督管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工安全科学技术政策覆盖。仅表示鼓励、支持和推广的政策事项。 -/
def promotesConstructionSafetyResearch (encouragesAdvancedScience supportsResearch promotesExperience promotesProtectionTechnology : Bool) : Bool := encouragesAdvancedScience && supportsResearch && promotesExperience && promotesProtectionTechnology
theorem promotesConstructionSafetyResearchRequiresEncouragesAdvancedScience (encouragesAdvancedScience supportsResearch promotesExperience promotesProtectionTechnology : Bool) (h : promotesConstructionSafetyResearch encouragesAdvancedScience supportsResearch promotesExperience promotesProtectionTechnology = true) :
    encouragesAdvancedScience = true := by
  cases encouragesAdvancedScience <;> simp_all [promotesConstructionSafetyResearch]
example : promotesConstructionSafetyResearch true true true true = true := by decide
example : promotesConstructionSafetyResearch false true true true = false := by decide
```

</details>

> 第十五条　建筑施工企业应按标准建立定期和专项安全检查制度，对施工现场的安全生产、文明施工、消防、治安、卫生等工作及各种安全设施、劳动防护用品进行检查，及时消除隐患，保证安全有效。

[第 15 条 · 施工企业检查制度 · 查看 Lean 形式化](大同市建筑安全生产监督管理条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工企业检查制度。仅表示定期和专项检查、符合标准及及时消除隐患。 -/
def compliesInspectionGovernance (regularInspections specializedInspections meetsInspectionStandard hazardsAddressedPromptly : Bool) : Bool := regularInspections && specializedInspections && meetsInspectionStandard && hazardsAddressedPromptly
theorem compliesInspectionGovernanceRequiresRegularInspections (regularInspections specializedInspections meetsInspectionStandard hazardsAddressedPromptly : Bool) (h : compliesInspectionGovernance regularInspections specializedInspections meetsInspectionStandard hazardsAddressedPromptly = true) :
    regularInspections = true := by
  cases regularInspections <;> simp_all [compliesInspectionGovernance]
example : compliesInspectionGovernance true true true true = true := by decide
example : compliesInspectionGovernance false true true true = false := by decide
```

</details>

> 第十六条　建筑施工企业应按规定设立安全管理机构或者配备专职安全生产管理人员。
> 工程项目专职安全管理人员应持证上岗，对本工程项目的安全生产进行监督管理。
> 建筑施工企业主要负责人和安全生产管理人员必须具备与本单位所从事的建筑施工活动相应的安全生产知识和管理能力。

[第 16 条 · 建筑施工企业安全生产管理的组织配置 · 查看 Lean 形式化](大同市建筑安全生产监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑施工企业安全生产管理的组织配置。企业应按规定设立安全管理机构或配备专职安全生产管理人员。本模型仅检查组织配置。 -/
def meetsOrganizationRequirement (managementBody dedicatedStaff : Bool) : Bool :=
  managementBody || dedicatedStaff

theorem dedicatedStaffMeetsOrganizationRequirement (managementBody : Bool) :
    meetsOrganizationRequirement managementBody true = true := by
  simp [meetsOrganizationRequirement]

example : meetsOrganizationRequirement true false = true := by decide
example : meetsOrganizationRequirement false false = false := by decide
```

</details>

> 第二十二条　从开工之日起，建筑施工现场应设置符合建筑施工安全检查标准的安全防护设施，经常性维护、保养，并定期检测，保证正常运转。
> 施工现场各类安全防护用具及施工机械设备，其技术指标和安全生产性能应符合国家标准和行业标准，并接受市住房城乡建设主管部门依法进行的监督管理。

[第 22 条 · 施工现场安全设施管理 · 查看 Lean 形式化](大同市建筑安全生产监督管理条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工现场安全设施管理。仅表示从开工起设置达标防护设施并经常维护、定期检测。 -/
def compliesSafetyFacilityManagement (installedFromCommencement conformsInspectionStandard maintained regularlyInspected : Bool) : Bool := installedFromCommencement && conformsInspectionStandard && maintained && regularlyInspected
theorem compliesSafetyFacilityManagementRequiresInstalledFromCommencement (installedFromCommencement conformsInspectionStandard maintained regularlyInspected : Bool) (h : compliesSafetyFacilityManagement installedFromCommencement conformsInspectionStandard maintained regularlyInspected = true) :
    installedFromCommencement = true := by
  cases installedFromCommencement <;> simp_all [compliesSafetyFacilityManagement]
example : compliesSafetyFacilityManagement true true true true = true := by decide
example : compliesSafetyFacilityManagement false true true true = false := by decide
```

</details>

> 第二十四条　建筑施工现场应建立各管理部门和管理人员的安全生产责任制，制定各工种安全技术操作规程和安全达标指标，实行目标管理。

[第 24 条 · 施工现场安全生产责任制与目标管理 · 查看 Lean 形式化](大同市建筑安全生产监督管理条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工现场安全生产责任制与目标管理。仅表示制度、规程、达标指标和管理责任，不表述技术操作。 -/
def compliesSiteAccountability (departmentsAssigned managersAssigned proceduresEstablished targetIndicators goalManagement : Bool) : Bool := departmentsAssigned && managersAssigned && proceduresEstablished && targetIndicators && goalManagement
theorem compliesSiteAccountabilityRequiresDepartmentsAssigned (departmentsAssigned managersAssigned proceduresEstablished targetIndicators goalManagement : Bool) (h : compliesSiteAccountability departmentsAssigned managersAssigned proceduresEstablished targetIndicators goalManagement = true) :
    departmentsAssigned = true := by
  cases departmentsAssigned <;> simp_all [compliesSiteAccountability]
example : compliesSiteAccountability true true true true true = true := by decide
example : compliesSiteAccountability false true true true true = false := by decide
```

</details>

> 第三十七条　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼，逾期不申请复议，又不起诉也不履行处罚决定的，由作出处罚决定的机关申请人民法院强制执行。

[第 37 条 · 作出处罚决定的机关申请人民法院强制执行的条件 · 查看 Lean 形式化](大同市建筑安全生产监督管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 作出处罚决定的机关申请人民法院强制执行的条件。当事人逾期，且未申请复议、未起诉、未履行处罚决定时，由作出决定的机关申请人民法院强制执行。 -/
def requiresEnforcementApplication
    (overdue reconsideration lawsuit complied : Bool) : Bool :=
  overdue && !reconsideration && !lawsuit && !complied

theorem compliancePrecludesEnforcementApplication
    (overdue reconsideration lawsuit : Bool) :
    requiresEnforcementApplication overdue reconsideration lawsuit true = false := by
  simp [requiresEnforcementApplication]

example : requiresEnforcementApplication true false false false = true := by decide
example : requiresEnforcementApplication true true false false = false := by decide
```

</details>

### [大同市建筑节能条例](https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446)

索引公布日 2019-08-09，施行日 2019-10-01。

> 第十三条　新建建筑工程项目，立项报告或者可行性研究报告中无建筑节能专题论证内容的，发展改革部门不予立项。
> 规划和自然资源主管部门在下达建设工程规划设计条件时应当有建筑节能方面的明确要求。

[第 13 条 · 新建建筑工程项目立项 · 查看 Lean 形式化](大同市建筑节能条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建建筑工程项目立项。对新建建筑工程项目，适用的立项报告或者可行性研究报告缺少建筑节能专题论证时，发展改革部门不予立项。 -/
def blocksProjectInitiation (newBuildingProject hasEnergyAnalysis : Bool) : Bool :=
  newBuildingProject && !hasEnergyAnalysis

theorem missing_energy_analysis_blocks_new_project (newBuildingProject hasEnergyAnalysis : Bool) :
    blocksProjectInitiation newBuildingProject hasEnergyAnalysis = true ↔
      newBuildingProject = true ∧ hasEnergyAnalysis = false := by
  cases newBuildingProject <;> cases hasEnergyAnalysis <;> decide

example : blocksProjectInitiation true false = true := by decide
example : blocksProjectInitiation true true = false := by decide
example : blocksProjectInitiation false false = false := by decide
```

</details>

> 第二十八条　既有建筑节能改造应当将国家机关办公建筑、政府投资和以政府投资为主的大型公共建筑作为重点。
> 前款规定以外的其他公共建筑和居住建筑的建筑节能改造应当尊重所有权人的意愿，逐步实施。
> 既有建筑节能改造费用按照国家有关规定予以保障。
> 鼓励社会资金投资既有建筑节能改造。

[第 28 条 · 既有建筑节能改造的重点范围 · 查看 Lean 形式化](大同市建筑节能条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有建筑节能改造的重点范围。重点对象为国家机关办公建筑，以及政府投资或以政府投资为主的大型公共建筑。投资标志表示属于条文所述两类政府投资之一。 -/
def isRetrofitPriority (stateOffice largePublicBuilding qualifyingGovernmentFunding : Bool) : Bool :=
  stateOffice || (largePublicBuilding && qualifyingGovernmentFunding)

theorem priority_requires_office_or_funded_large_public_building
    (stateOffice largePublicBuilding qualifyingGovernmentFunding : Bool) :
    isRetrofitPriority stateOffice largePublicBuilding qualifyingGovernmentFunding = true ↔
      stateOffice = true ∨ (largePublicBuilding = true ∧ qualifyingGovernmentFunding = true) := by
  cases stateOffice <;> cases largePublicBuilding <;> cases qualifyingGovernmentFunding <;> decide

example : isRetrofitPriority true false false = true := by decide
example : isRetrofitPriority false true true = true := by decide
example : isRetrofitPriority false true false = false := by decide
example : isRetrofitPriority false false true = false := by decide
```

</details>

### [大同市御河流域生态保护条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9437077281f)

索引公布日 2026-10-08，施行日 2026-10-08。

> 第十一条　实施御河干流及主要支流河道治理，恢复御河流域水域和湿地面积，在干流河道内建闸蓄水，两侧低洼地带恢复具有调蓄功能的湖泊、湿地、缓洪洼淀等蓄水水域，增加地下水补给和水生动植物养植面积，保护生物多样性，控制洪水，改善水质，调节小气候。

[第 11 条 · 干流和主要支流生态治理 · 查看 Lean 形式化](大同市御河流域生态保护条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 干流和主要支流生态治理。治理御河干流主要支流，恢复流域水域湿地并保护生物多样性 -/
def yuRiverEcologicalRestorationMandate (mainYuRiver majorTributary channelGovernance restoresWatersAndWetlands protectsBiodiversity : Bool) : Bool :=
  (mainYuRiver || majorTributary) && channelGovernance && restoresWatersAndWetlands && protectsBiodiversity

theorem yuRiverEcologicalRestorationMandateBoundary :
    yuRiverEcologicalRestorationMandate true true true true true = true ∧ yuRiverEcologicalRestorationMandate true true true true false = false := by decide

example : yuRiverEcologicalRestorationMandate true true true true true = true := by decide
example : yuRiverEcologicalRestorationMandate true true true true false = false := by decide
```

</details>

> 第二十条　御河流域内实施河湖库岸线管理，对保护范围内水域和土地的利用应当符合河道行洪、输水和滩涂开发的规定。
> 在河道管理和保护范围建设拦河、跨河、临河建筑物、构筑物，铺设跨河管道、电缆，应当符合国家规定的防洪标准和其他有关的技术要求，工程建设方案应当依法报水行政主管部门审查同意。
> 禁止在引调水工程沿线保护范围从事采石、采砂、取土、爆破等活动。

[第 20 条 · 第二款河道管理和保护范围内的所列工程 · 查看 Lean 形式化](大同市御河流域生态保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款河道管理和保护范围内的所列工程。建设所列工程须满足防洪标准及其他技术要求，工程方案须依法报水行政主管部门审查同意 -/
def meetsRiverProjectRequirements (floodStandard technicalRequirements reviewApproved : Bool) : Bool :=
  floodStandard && technicalRequirements && reviewApproved

theorem standardsAloneDoNotSuffice :
    meetsRiverProjectRequirements true true false = false := rfl

example : meetsRiverProjectRequirements true true true = true := rfl
example : meetsRiverProjectRequirements false true true = false := rfl
```

</details>

> 第二十一条　县（区）人民政府对水土流失严重地区采取人工修复与自然恢复相结合的措施，提高植被覆盖率，减少水土流失。

[第 21 条 · 县区政府对水土流失严重地区的修复措施 · 查看 Lean 形式化](大同市御河流域生态保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县区政府对水土流失严重地区的修复措施。水土流失严重地区须采取人工修复与自然恢复相结合的措施 -/
def meetsRestorationRequirement (severe artificial natural : Bool) : Bool :=
  !severe || (artificial && natural)

theorem singleRestorationMeasureInsufficient (artificial natural : Bool)
    (oneMissing : artificial = false ∨ natural = false) :
    meetsRestorationRequirement true artificial natural = false := by
  rcases oneMissing with h | h
  · simp [meetsRestorationRequirement, h]
  · simp [meetsRestorationRequirement, h]

example : meetsRestorationRequirement true true false = false := rfl
example : meetsRestorationRequirement true true true = true := rfl
```

</details>

### [大同市户外广告管理规定](https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433f01a2f7c66)

索引公布日 2019-08-09，施行日 2019-10-01。

> 第二十条　在交通工具上设置车身广告，除按规定办理户外广告登记外，应当征得公安机关交通管理部门同意。

[第 20 条 · 车身广告手续 · 查看 Lean 形式化](大同市户外广告管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 车身广告手续。交通工具上的车身广告应按规定办理户外广告登记并取得公安机关交通管理部门同意 -/
def vehicleAdProceduresMet (vehicleBodyAd registered consent : Bool) : Bool :=
  !vehicleBodyAd || (registered && consent)

theorem vehicleAdRequiresRegistrationAndConsent (r c : Bool)
    (h : vehicleAdProceduresMet true r c = true) : r = true ∧ c = true := by
  simpa [vehicleAdProceduresMet] using h

example : vehicleAdProceduresMet true true true = true := by decide
example : vehicleAdProceduresMet true true false = false := by decide
```

</details>

> 第二十七条　从事户外广告活动违反本规定的，城乡规划主管部门应当责令其改正，并可按下列规定予以处罚：
> （一）未取得建设工程规划许可证或未按建设工程规划许可证规定设置户外广告设施，严重影响城市规划的，限期拆除或者没收违法户外广告设施；
> （二）未按建设工程规划许可证规定设置户外广告设施，影响城市规划，尚可采取改正措施的，限期改正，并按照国家有关规定予以处罚。

[第 27 条 · 严重影响城市规划时的处理选项 · 查看 Lean 形式化](大同市户外广告管理规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 严重影响城市规划时的处理选项。在严重影响城市规划时，无规划许可证或未按证设置均触发限期拆除或者没收的可选处罚情形 -/
def removalOrConfiscationAvailable (hasPermit followsPermit seriousImpact : Bool) : Bool :=
  (!hasPermit || !followsPermit) && seriousImpact

theorem deviationCanTriggerRemovalOrConfiscation (hasPermit : Bool) :
    removalOrConfiscationAvailable hasPermit false true = true := by
  simp [removalOrConfiscationAvailable]

example : removalOrConfiscationAvailable true false true = true := by decide
example : removalOrConfiscationAvailable false false false = false := by decide
```

</details>

### [大同市散装水泥和预拌混凝土管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288da0da4408)

索引公布日 2017-12-12，施行日 2018-01-01。

> 第二十四条　违反本条例规定，建设工程使用无合法资质的企业生产的预拌混凝土的，由建设行政主管部门依照有关法律、法规的规定给予处罚，并责令进行混凝土结构实体检测，未检测或者检测不合格的，不予竣工验收备案。

[第 24 条 · 无合法资质企业所产混凝土的竣工验收备案 · 查看 Lean 形式化](大同市散装水泥和预拌混凝土管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无合法资质企业所产混凝土的竣工验收备案。建设工程使用无合法资质企业所产预拌混凝土后，未检测或者检测不合格的，不予竣工验收备案 -/
inductive StructureTest where
  | missing
  | passed
  | failed

def filingBlocked (usesConcreteFromUnqualifiedEnterprise : Bool) (test : StructureTest) : Bool :=
  usesConcreteFromUnqualifiedEnterprise &&
    (match test with
     | .missing | .failed => true
     | .passed => false)

theorem missing_or_failed_test_blocks_filing :
    filingBlocked true .missing = true ∧ filingBlocked true .failed = true := by decide

example : filingBlocked true .passed = false := by decide
example : filingBlocked false .failed = false := by decide
```

</details>

> 第二十五条　违反本条例规定，散装水泥和预拌混凝土生产企业、使用单位、运输车辆未采取保洁措施造成污损路面、污染环境的，由市容环境卫生行政主管部门依法予以处罚。

[第 25 条 · 未采取保洁措施造成路面和环境污染的处罚条款 · 查看 Lean 形式化](大同市散装水泥和预拌混凝土管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未采取保洁措施造成路面和环境污染的处罚条款。列明的企业、使用单位或运输车辆未采取保洁措施并造成条文所列污染后果时，由市容环境卫生行政主管部门依法处罚 -/
def sanitationPenaltyTrigger
    (coveredParty omittedCleaningMeasures causedSpecifiedPollution : Bool) : Bool :=
  coveredParty && omittedCleaningMeasures && causedSpecifiedPollution

theorem omission_required_under_article (omittedCleaningMeasures : Bool) :
    sanitationPenaltyTrigger true omittedCleaningMeasures true = omittedCleaningMeasures := by
  simp [sanitationPenaltyTrigger]

example : sanitationPenaltyTrigger true true true = true := by decide
example : sanitationPenaltyTrigger true false true = false := by decide
example : sanitationPenaltyTrigger true true false = false := by decide
```

</details>

### [大同市文明行为条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768e7c24b31daf)

索引公布日 2020-08-03，施行日 2020-10-01。

> 第六条　报刊、广播、电视、网络等媒体应当营造全社会促进文明行为的氛围，加强舆论引导和监督，刊播公益广告，宣传先进典型，依法曝光不文明现象。

[第 6 条 · 媒体营造文明氛围的列举职责 · 查看 Lean 形式化](大同市文明行为条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 媒体营造文明氛围的列举职责。媒体应加强舆论引导和监督、刊播公益广告、宣传先进典型，并依法曝光不文明现象。 -/
def listedMediaDutiesMet (guides supervises airsAds promotesModels exposesLawfully : Bool) : Bool :=
  guides && supervises && airsAds && promotesModels && exposesLawfully

theorem missingLawfulExposureFails :
    listedMediaDutiesMet true true true true false = false := by decide

example : listedMediaDutiesMet true true true true true = true := by decide
example : listedMediaDutiesMet true false true true true = false := by decide
```

</details>

> 第二十七条　单位和个人可以通过电话、信函、电子邮件等方式依法举报、投诉不文明行为和不履行文明行为促进工作职责的单位及其工作人员，对文明行为促进工作提出意见和建议。

[第 27 条 · 采用条文列举渠道依法举报或投诉 · 查看 Lean 形式化](大同市文明行为条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 采用条文列举渠道依法举报或投诉。电话、信函和电子邮件均为列举渠道。举报、投诉可针对不文明行为或有关单位及工作人员不履行文明行为促进工作职责。 -/
def listedCivicComplaint (phone letter email lawful uncivil dereliction : Bool) : Bool :=
  (phone || letter || email) && lawful && (uncivil || dereliction)

theorem emailComplaintForEitherGround (uncivil dereliction : Bool)
    (ground : (uncivil || dereliction) = true) :
    listedCivicComplaint false false true true uncivil dereliction = true := by
  simpa [listedCivicComplaint] using ground

example : listedCivicComplaint true false false true false true = true := by decide
example : listedCivicComplaint false true false true false false = false := by decide
```

</details>

### [大同市文瀛湖保护条例](https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016947cb37221cb8)

索引公布日 2018-12-03，施行日 2019-03-01。

> 第七条　文瀛湖水质按照国家《地表水环境质量标准》（GB3838－2002）规定的Ⅳ类水标准保护。
> 文瀛湖最高蓄水位为1049.9米（黄海高程，下同），最低蓄水位1048. 3米。

[第 7 条 · 第二款蓄水位 · 查看 Lean 形式化](大同市文瀛湖保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款蓄水位。以分米表示黄海高程，最低10483分米，最高10499分米 -/
def minimumStorageLevelDm : Nat := 10483
def maximumStorageLevelDm : Nat := 10499

def withinStorageLevels (levelDm : Nat) : Bool :=
  decide (minimumStorageLevelDm ≤ levelDm ∧ levelDm ≤ maximumStorageLevelDm)

theorem storageRangeSpan : maximumStorageLevelDm - minimumStorageLevelDm = 16 := by decide

example : withinStorageLevels 10483 = true := by decide
example : withinStorageLevels 10500 = false := by decide
```

</details>

> 第十四条　文瀛湖外围滨湖建筑高度控制圈层以文瀛湖景区边界为起点，按下列规定确定：
> （一）第一圈层宽度二百米，控制高度二十米；
> （二）第二圈层宽度三百米，控制高度六十米；
> （三）第三圈层宽度五百米，控制高度一百米。

[第 14 条 · 三个滨湖建筑高度控制圈层 · 查看 Lean 形式化](大同市文瀛湖保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三个滨湖建筑高度控制圈层。从景区边界起依次设宽200米、300米、500米的圈层，各自控制高度为20米、60米、100米 -/
inductive LakesideRing where
  | first | second | third

def ringOuterDistance : LakesideRing → Nat
  | .first => 200
  | .second => 200 + 300
  | .third => 200 + 300 + 500

def ringHeightLimit : LakesideRing → Nat
  | .first => 20
  | .second => 60
  | .third => 100

def meetsRingHeight (ring : LakesideRing) (height : Nat) : Bool :=
  decide (height ≤ ringHeightLimit ring)

theorem secondRingDimensions :
    ringOuterDistance .second = 500 ∧ ringHeightLimit .second = 60 := by decide

example : meetsRingHeight .second 60 = true := by decide
example : meetsRingHeight .second 61 = false := by decide
```

</details>

### [大同市旅游条例](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc)

索引公布日 2020-01-22，施行日 2020-03-01。

> 第二十条　旅行社应当投保旅行社责任保险；组织旅游活动时应当向旅游者介绍相关的旅游者个人保险，但不得捆绑强售。

[第 20 条 · 旅行社责任保险及组织旅游活动时的个人保险 · 查看 Lean 形式化](大同市旅游条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅行社责任保险及组织旅游活动时的个人保险。旅行社须投保责任保险，组织旅游活动时须介绍相关个人保险并不得捆绑强售 -/
def meetsTravelInsuranceDuties
    (holdsLiabilityInsurance organizesTour introducesPersonalInsurance forcedBundle : Bool) : Bool :=
  holdsLiabilityInsurance &&
    (!organizesTour || (introducesPersonalInsurance && !forcedBundle))

theorem bundlingFailsDuringOrganizedTour :
    meetsTravelInsuranceDuties true true true true = false := by decide

example : meetsTravelInsuranceDuties true true true false = true := by decide
example : meetsTravelInsuranceDuties true true false false = false := by decide
example : meetsTravelInsuranceDuties false false false false = false := by decide
```

</details>

> 第二十一条　旅行社不得以不合理的低价组织旅游活动诱骗旅游者，并通过安排购物或者另行付费旅游项目获取回扣等不正当利益。

[第 21 条 · 以不合理低价诱骗并借购物或另行付费项目获取不正当利益 · 查看 Lean 形式化](大同市旅游条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 以不合理低价诱骗并借购物或另行付费项目获取不正当利益。识别不合理低价组织旅游并诱骗旅游者，且借购物安排或另行付费旅游项目获取不正当利益的组合 -/
def prohibitedLowPriceScheme
    (unreasonableLowPrice deceivesTourists improperShoppingGain improperPaidProjectGain : Bool) : Bool :=
  unreasonableLowPrice && deceivesTourists && (improperShoppingGain || improperPaidProjectGain)

theorem paidProjectSufficesWithLowPriceDeception :
    prohibitedLowPriceScheme true true false true = true := by decide

example : prohibitedLowPriceScheme true true true false = true := by decide
example : prohibitedLowPriceScheme true false true true = false := by decide
example : prohibitedLowPriceScheme true true false false = false := by decide
```

</details>

### [大同市智慧城市促进条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3)

索引公布日 2019-08-09，施行日 2019-10-01。

> 第十七条　市、县（区）人民政府应当以政府大数据平台建设为基础，完善政务部门数据共享开放机制，推进“互联网+政务服务”,促进部门间信息共享，形成全市统一的政府网站集约化门户，统一政务服务热线和在线办事平台，建立以城乡居民需求为中心的办事流程，实现政务服务一窗受理、一网通办。

[第 17 条 · 市、县（区）人民政府推进互联网政务服务的服务渠道 · 查看 Lean 形式化](大同市智慧城市促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（区）人民政府推进互联网政务服务的服务渠道。本条要求形成全市统一政府网站集约化门户，并统一政务服务热线和在线办事平台。 -/
def unifiedServiceChannels (portal hotline onlinePlatform : Bool) : Bool :=
  portal && hotline && onlinePlatform

theorem onlinePlatformStillRequired (onlinePlatform : Bool) :
    unifiedServiceChannels true true onlinePlatform = onlinePlatform := by
  rfl

example : unifiedServiceChannels true true true = true := by decide
example : unifiedServiceChannels true false true = false := by decide
```

</details>

> 第三十六条　市、县（区）人民政府应当鼓励大型互联网企业和基础电信企业向小微企业和创业团队开放平台入口、数据信息、计算能力等资源，支持创新工场、创客空间、社会实验室、智慧小企业创业基地等众创空间发展，推动大众创业、万众创新。

[第 36 条 · 市、县（区）人民政府鼓励企业开放创业资源 · 查看 Lean 形式化](大同市智慧城市促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（区）人民政府鼓励企业开放创业资源。开放倡导所涉企业包括大型互联网企业和基础电信企业，受益主体包括小微企业和创业团队。 -/
def fallsWithinResourceOpeningEncouragement
    (largeInternet basicTelecom smallMicro startupTeam : Bool) : Bool :=
  (largeInternet || basicTelecom) && (smallMicro || startupTeam)

theorem beneficiaryAloneDoesNotQualifyProvider (smallMicro startupTeam : Bool) :
    fallsWithinResourceOpeningEncouragement false false smallMicro startupTeam = false := by
  rfl

example : fallsWithinResourceOpeningEncouragement false true false true = true := by decide
example : fallsWithinResourceOpeningEncouragement true false false false = false := by decide
```

</details>

### [大同市机动车排气污染防治条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744dadbff10c2d)

索引公布日 2019-08-09，施行日 2019-10-01。

> 第十条　实行机动车排气污染定期环保检验制度，机动车生产企业和机动车所有人应当依法进行机动车排放检验。
> 机动车排放检验机构应当严格按照机动车排放检验标准检验车辆，并将排放检验数据和电子检验报告上传市、县（区）生态环境主管部门，出具由生态环境主管部门统一编码的排放检验报告。机动车安全技术检验机构应当将排放检验合格报告拍照后，上传公安机关交通管理部门。

[第 10 条 · 机动车排放检验机构的检验和报告 · 查看 Lean 形式化](大同市机动车排气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机动车排放检验机构的检验和报告。按标准检验车辆，向市、县（区）生态环境主管部门上传数据和电子报告，并出具统一编码的报告。此处刻画排放检验机构职责。 -/
def inspectionAgencyCompliance
    (followedStandards dataUploaded electronicReportUploaded codedReportIssued : Bool) : Bool :=
  followedStandards && dataUploaded && electronicReportUploaded && codedReportIssued

theorem electronicReportUploadRequired :
    inspectionAgencyCompliance true true false true = false := by decide

example : inspectionAgencyCompliance true true true true = true := by decide
example : inspectionAgencyCompliance true false true true = false := by decide
```

</details>

> 第十七条　违反本条例规定，生产、销售、进口超过国家规定的污染物排放标准的机动车的，或者生产、销售不符合规定标准的车用燃料的，由依法行使监督管理权的部门依照有关法律、法规的规定处罚。

[第 17 条 · 超标机动车或不合格车用燃料的产销等行为 · 查看 Lean 形式化](大同市机动车排气污染防治条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 超标机动车或不合格车用燃料的产销等行为。机动车超国家规定污染物排放标准时，生产、销售或进口触发本条。车用燃料不符合规定标准时，生产或销售触发本条。 -/
def article17Applies
    (vehicleExceedsLimit vehicleProduced vehicleSold vehicleImported
      fuelNoncompliant fuelProduced fuelSold : Bool) : Bool :=
  (vehicleExceedsLimit && (vehicleProduced || vehicleSold || vehicleImported)) ||
  (fuelNoncompliant && (fuelProduced || fuelSold))

theorem vehicleImportAloneTriggersArticle (fuelNoncompliant : Bool) :
    article17Applies true false false true fuelNoncompliant false false = true := by
  rfl

example : article17Applies false false false false true false true = true := by decide
example : article17Applies false true true true true false false = false := by decide
```

</details>

### [大同市村务公开条例](https://flk.npc.gov.cn/detail?id=ff808081736ba74201744799ab360453)

索引公布日 2019-08-09，施行日 2019-10-01。

> 第九条　下列村务事项至少每季度公布一次：
> （一）村集体经济项目的发包、出租、转让方案和承租、转让费的收取情况；
> （二）村固定资产购进和维修计划和落实情况；
> （三）村集体现金、银行存款、固定资产等财产，银行贷款、应收应付、单位往来等债权债务情况；
> （四）村务办公经费的开支；
> （五）水电等村集体统一服务项目的收费标准和收缴情况；
> （六）五保户供养标准和供养费发放情况。

[第 9 条 · 第九条所列村务事项的季度公布频率 · 查看 Lean 形式化](大同市村务公开条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第九条所列村务事项的季度公布频率。以每个季度是否至少公布一次核对四个季度的公布情况。 -/
def quarterlyDisclosure (first second third fourth : Nat) : Bool :=
  decide (0 < first) && decide (0 < second) && decide (0 < third) && decide (0 < fourth)

theorem quarterlyDisclosureRejectsMissingFourthQuarter (first second third : Nat) :
    quarterlyDisclosure first second third 0 = false := by
  simp [quarterlyDisclosure]

example : quarterlyDisclosure 1 2 1 1 = true := by decide
example : quarterlyDisclosure 4 1 1 0 = false := by decide
```

</details>

> 第十四条　村务公开的内容应当通过村民委员会会议、村民代表议事会议和民主理财小组进行审议，审议通过后予以公开。

[第 14 条 · 村务公开前的审议 · 查看 Lean 形式化](大同市村务公开条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村务公开前的审议。村民委员会会议、村民代表议事会议和民主理财小组均审议通过后，模型判定满足公开前的审议条件。 -/
def disclosureReviewComplete (committee representatives financeGroup : Bool) : Bool :=
  committee && representatives && financeGroup

theorem disclosureRequiresAllReviews (committee representatives financeGroup : Bool) :
    disclosureReviewComplete committee representatives financeGroup = true ↔
      committee = true ∧ representatives = true ∧ financeGroup = true := by
  cases committee <;> cases representatives <;> cases financeGroup <;> decide

example : disclosureReviewComplete true true true = true := by decide
example : disclosureReviewComplete true false true = false := by decide
```

</details>

### [大同市村民讨论决定重大事项条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280674f34827)

国家库快照版本 4028abcc612777930161280674f34827。

> 第七条　召开村民代表会议，村民委员会应当在会议3日前将议题通知村民代表，广泛征求村民意见。

[第 7 条 · 村民代表会议议题预告和征求意见 · 查看 Lean 形式化](大同市村民讨论决定重大事项条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村民代表会议议题预告和征求意见。召开村民代表会议时，村民委员会应至少提前三天通知村民代表议题，并广泛征求村民意见。 -/
def representativeMeetingPreparation (noticeDays : Nat) (broadConsultation : Bool) : Prop :=
  3 ≤ noticeDays ∧ broadConsultation = true

theorem adequateNoticeStillRequiresConsultation (days : Nat) (consulted : Bool)
    (h : representativeMeetingPreparation days consulted) : consulted = true := h.2

example : representativeMeetingPreparation 3 true := by
  unfold representativeMeetingPreparation
  decide
example : ¬ representativeMeetingPreparation 2 true := by
  unfold representativeMeetingPreparation
  decide
example : ¬ representativeMeetingPreparation 3 false := by
  unfold representativeMeetingPreparation
  decide
```

</details>

> 第十二条　村民会议或者村民代表会议依法形成的决定、决议不得随意更改，因情况发生变化确需更改的，应当通过村民会议或者村民代表会议讨论决定。

[第 12 条 · 依法形成的决定、决议的更改 · 查看 Lean 形式化](大同市村民讨论决定重大事项条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法形成的决定、决议的更改。因情况变化确需更改依法形成的决定、决议的，由村民会议或村民代表会议讨论决定。 -/
def lawfulResolutionChange (changedFacts necessaryChange villageMeeting representativeMeeting : Bool) :
    Bool :=
  changedFacts && necessaryChange && (villageMeeting || representativeMeeting)

theorem eitherMeetingCanDecideNecessaryChange (village representative : Bool)
    (h : village || representative = true) :
    lawfulResolutionChange true true village representative = true := by
  cases village <;> cases representative <;> simp_all [lawfulResolutionChange]

example : lawfulResolutionChange true true false true = true := rfl
example : lawfulResolutionChange true true false false = false := rfl
example : lawfulResolutionChange true false true false = false := rfl
```

</details>

### [大同市档案条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b680a006bf8)

索引公布日 2025-04-02，施行日 2025-05-01。

> 第九条　机关、团体、企业事业单位和其他组织应当按照国家有关规定，编制本单位档案分类方案、文件材料归档范围和档案保管期限表，报送同级档案主管部门；内设机构或者工作职能发生重大变化的，应当及时修订档案分类方案、文件材料归档范围和档案保管期限表，重新报送同级档案主管部门。

[第 9 条 · 档案方案修订和报送 · 查看 Lean 形式化](大同市档案条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案方案修订和报送。内设机构或者工作职能发生重大变化时，应及时修订三项文件并重新报送同级档案主管部门。 -/
def reviseAndResubmit (majorInternalChange majorFunctionChange : Bool) : Bool :=
  majorInternalChange || majorFunctionChange

theorem majorFunctionChangeTriggersResubmission (majorInternalChange : Bool) :
    reviseAndResubmit majorInternalChange true = true := by
  simp [reviseAndResubmit]

example : reviseAndResubmit true false = true := by decide
example : reviseAndResubmit false false = false := by decide
```

</details>

> 第十条　机关、团体、企业事业单位和其他组织应当按照归档范围和档案保管期限，收集整理应当归档的文字、图表、声像、实物等材料，并按照国家有关规定定期向档案馆移交，不得拒绝归档或者据为己有，档案馆不得拒绝接收。
> 由于单位保管条件不符合要求或者存在其他原因可能导致不安全或者严重损毁的档案，经协商可以提前交档案馆保管。

[第 10 条 · 档案提前交馆保管 · 查看 Lean 形式化](大同市档案条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案提前交馆保管。单位保管条件不符合要求，或者其他原因可能导致档案不安全或严重损毁，经协商可以提前交馆保管。 -/
def earlyTransferAllowed (inadequateStorage otherSafetyRisk otherSevereDamageRisk
    consultationCompleted : Bool) : Bool :=
  (inadequateStorage || otherSafetyRisk || otherSevereDamageRisk) && consultationCompleted

theorem earlyTransferNeedsConsultation (inadequateStorage otherSafetyRisk
    otherSevereDamageRisk : Bool) :
    earlyTransferAllowed inadequateStorage otherSafetyRisk otherSevereDamageRisk false =
      false := by simp [earlyTransferAllowed]

example : earlyTransferAllowed false false true true = true := by decide
example : earlyTransferAllowed true false false false = false := by decide
```

</details>

> 第十九条　档案馆应当根据职责权限和馆藏档案实际，会同档案形成单位或者移交单位依法确定延期向社会开放的档案目录，并报同级档案主管部门审核。

[第 19 条 · 延期开放目录程序 · 查看 Lean 形式化](大同市档案条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 延期开放目录程序。档案馆应依职责权限及馆藏实际，会同形成单位或移交单位依法确定目录，并报同级档案主管部门审核。 -/
def deferredCatalogProcedure (withinAuthority basedOnHoldings lawful
    withOriginator withTransferor submittedForPeerReview : Bool) : Bool :=
  withinAuthority && basedOnHoldings && lawful &&
    (withOriginator || withTransferor) && submittedForPeerReview

theorem deferredCatalogNeedsSubmission (withinAuthority basedOnHoldings lawful
    withOriginator withTransferor : Bool) :
    deferredCatalogProcedure withinAuthority basedOnHoldings lawful withOriginator
      withTransferor false = false := by simp [deferredCatalogProcedure]

example : deferredCatalogProcedure true true true false true true = true := by decide
example : deferredCatalogProcedure true true true true false false = false := by decide
```

</details>

> 第二十八条　鼓励、支持档案馆和机关、团体、企业事业单位以及其他组织开展传统载体档案数字化工作，保证档案数字化成果的质量。
> 实现传统载体档案数字化的，向档案馆移交传统载体档案时，应当同步移交档案数字化成果。

[第 28 条 · 数字化成果同步移交 · 查看 Lean 形式化](大同市档案条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 数字化成果同步移交。已实现传统载体档案数字化且正在向档案馆移交原传统载体档案时，应同步移交数字化成果。 -/
def simultaneousDigitalTransferRequired (digitized transferringOriginalToArchive : Bool) :
    Bool := digitized && transferringOriginalToArchive

theorem digitizationWithoutTransferDoesNotTrigger :
    simultaneousDigitalTransferRequired true false = false := by decide

example : simultaneousDigitalTransferRequired true true = true := by decide
example : simultaneousDigitalTransferRequired false true = false := by decide
```

</details>

### [大同市殡葬管理办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ea7321ddd)

国家库快照版本 4028abcc612777930161285ea7321ddd。

> 第七条　在实行火葬的区域内，卫生行政管理部门和医疗卫生机构，应加强对死亡人员的管理，如实填写《死亡医学证明书》，禁止尸体外运土葬。尸体运出医院时应持市殡葬管理机构统一印制的《运尸火化通知书》。

[第 7 条 · 火葬区域内医院运出所需文书 · 查看 Lean 形式化](大同市殡葬管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 火葬区域内医院运出所需文书。在实行火葬的区域内，运出医院时应持市殡葬管理机构统一印制的《运尸火化通知书》。 -/
def requiresTransportNotice (cremationArea leavesHospital : Bool) : Bool :=
  cremationArea && leavesHospital

theorem noticeRequiresHospitalDeparture (cremationArea : Bool) :
    requiresTransportNotice cremationArea false = false := by
  cases cremationArea <;> rfl

example : requiresTransportNotice true true = true := rfl
example : requiresTransportNotice false true = false := rfl
```

</details>

> 第九条　禁止在下列地区建造坟墓：
> （一）耕地、林地；
> （二）城市公园、风景名胜区和文物保护区；
> （三）水库及河流堤坝附近和水源保护区；
> （四）铁路、公路主干线两侧200米以内。
> 前款规定区域内现有的坟墓，除受国家保护的具有历史、艺术、科学价值的墓地予以保留外，应当限期迁移或者深埋，不留坟头。

[第 9 条 · 禁建区域现有坟墓的处理例外 · 查看 Lean 形式化](大同市殡葬管理办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁建区域现有坟墓的处理例外。条文所列禁建区域内的现有坟墓须限期迁移或深埋；受国家保护且具有历史、艺术或科学价值的墓地予以保留。 -/
def mustMoveOrDeepBury (inRestrictedArea existing protectedByState
    historic artistic scientific : Bool) : Bool :=
  inRestrictedArea && existing &&
    !(protectedByState && (historic || artistic || scientific))

theorem historicValueRequiresProtection (protectedByState : Bool) :
    mustMoveOrDeepBury true true protectedByState true false false =
      !protectedByState := by
  cases protectedByState <;> rfl

example : mustMoveOrDeepBury true true true false false true = false := rfl
example : mustMoveOrDeepBury true true false false true false = true := rfl
example : mustMoveOrDeepBury false true false false false false = false := rfl
```

</details>

### [大同市气象设施和探测环境保护条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744db9de220c69)

索引公布日 2019-08-09，施行日 2019-10-01。

> 第十二条　禁止实施下列危害气象设施的行为：
> （一）侵占、损毁、擅自移动气象设施或者侵占气象设施用地；
> （二）在气象设施周边进行危及气象设施安全的爆破、钻探、采石、挖砂、取土等活动；
> （三）挤占、干扰依法设立的气象无线电台（站）、频率；
> （四）设置影响大型气象专用技术装备使用功能的干扰源；
> （五）法律、行政法规和国务院气象主管机构规定的其他危害气象设施的行为。

[第 12 条 · 第一项的气象设施及用地保护 · 查看 Lean 形式化](大同市气象设施和探测环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项的气象设施及用地保护。将侵占设施、损毁设施、未经授权移动设施或侵占设施用地列为本项所禁行为 -/
def prohibitedUnderItemOne (occupiesFacility damagesFacility
    movesWithoutAuthorization occupiesFacilityLand : Bool) : Bool :=
  occupiesFacility || damagesFacility || movesWithoutAuthorization || occupiesFacilityLand

theorem landOccupationTriggersProhibition (occupation damage unauthorizedMove : Bool) :
    prohibitedUnderItemOne occupation damage unauthorizedMove true = true := by
  simp [prohibitedUnderItemOne]

example : prohibitedUnderItemOne false false true false = true := by decide
example : prohibitedUnderItemOne false false false false = false := by decide
```

</details>

### [大同市水土保持条例](https://flk.npc.gov.cn/detail?id=ff808081713927d10171634a53d33499)

索引公布日 2019-12-06，施行日 2020-01-01。

> 第三条　水土保持工作实行预防为主、保护优先、全面规划、综合治理、因地制宜、突出重点、科学管理、注重效益的方针。

[第 3 条 · 水土保持工作方针 · 查看 Lean 形式化](大同市水土保持条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水土保持工作方针。以第三条列明的八项作为方针清单的核对标准 -/
structure ConservationGuidelines where
  preventionFirst : Bool
  protectionPriority : Bool
  comprehensivePlanning : Bool
  integratedTreatment : Bool
  locallyAdapted : Bool
  priorityFocus : Bool
  scientificManagement : Bool
  attentionToBenefits : Bool

def coversGuidelines (g : ConservationGuidelines) : Bool :=
  g.preventionFirst &&
    (g.protectionPriority && g.comprehensivePlanning && g.integratedTreatment &&
      g.locallyAdapted && g.priorityFocus && g.scientificManagement &&
      g.attentionToBenefits)

theorem planningCannotReplacePrevention (g : ConservationGuidelines)
    (h : g.preventionFirst = false) : coversGuidelines g = false := by
  simp [coversGuidelines, h]

example : coversGuidelines ⟨true, true, true, true, true, true, true, true⟩ = true := rfl
example : coversGuidelines ⟨false, true, true, true, true, true, true, true⟩ = false := rfl
```

</details>

> 第六条　市、县（区）人民政府鼓励和支持水土保持科学技术研究，安排专项资金，用于水土保持科学研究和试验，培养水土保持科技人才。

[第 6 条 · 专项资金用途 · 查看 Lean 形式化](大同市水土保持条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项资金用途。市、县（区）人民政府安排专项资金用于水土保持科学研究和试验 -/
def listedFundingUse (concernsConservation forResearch forTrial : Bool) : Bool :=
  concernsConservation && (forResearch || forTrial)

theorem researchOrTrialsMustConcernConservation (conservation research trial : Bool) :
    listedFundingUse conservation research trial = true ↔
      conservation = true ∧ (research = true ∨ trial = true) := by
  cases conservation <;> cases research <;> cases trial <;> decide

example : listedFundingUse true false true = true := rfl
example : listedFundingUse false true true = false := rfl
```

</details>

### [大同市水污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8)

索引公布日 2026-10-08，施行日 2026-10-08。

> 第九条　依法取得排污许可证的排污单位应当按照排污许可证规定排放水污染物的种类、浓度、总量和排放去向等要求排放水污染物。

[第 9 条 · 持证排污单位的四项列举要求 · 查看 Lean 形式化](大同市水污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 持证排污单位的四项列举要求。分别核对水污染物种类、浓度、总量和排放去向是否符合许可证 -/
def satisfiesListedPermitRequirements (kind concentration total destination : Bool) : Bool :=
  kind && concentration && total && destination

theorem excessTotalFailsPermitCheck (kind concentration destination : Bool) :
    satisfiesListedPermitRequirements kind concentration false destination = false := by
  simp [satisfiesListedPermitRequirements]

example : satisfiesListedPermitRequirements true true true true = true := by decide
example : satisfiesListedPermitRequirements true true true false = false := by decide
```

</details>

> 第三十一条　水产养殖实行水域滩涂规划制度。
> 在禁止养殖区严禁水产养殖。在限制养殖区和允许养殖区，鼓励水产养殖尾水生态治理，科学合理布设网箱或者围网，使用无污染的渔用饲料和渔药，减少化学药品的使用，防止污染水环境。

[第 31 条 · 水产养殖分区管理中的禁止规则 · 查看 Lean 形式化](大同市水污染防治条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水产养殖分区管理中的禁止规则。判断在规划分区内开展水产养殖是否触发本条禁养规则 -/
inductive AquacultureZone where
  | prohibited
  | restricted
  | permitted

def prohibitedAquaculture (zone : AquacultureZone) (farming : Bool) : Bool :=
  match zone with
  | .prohibited => farming
  | .restricted | .permitted => false

theorem permittedZoneDoesNotTriggerBan (farming : Bool) :
    prohibitedAquaculture .permitted farming = false := by rfl

example : prohibitedAquaculture .prohibited true = true := by decide
example : prohibitedAquaculture .prohibited false = false := by decide
```

</details>

### [大同市水资源管理条例](https://flk.npc.gov.cn/detail?id=ff8081818beaa195018beac93682017e)

索引公布日 2023-09-27，施行日 2023-12-01。

> 第十七条　市、县（区）人民政府水行政主管部门根据本地区用水状况、水中长期供求规划，制定年度取用水计划，实行用水总量控制。

[第 17 条 · 年度取用水计划和总量控制 · 查看 Lean 形式化](大同市水资源管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度取用水计划和总量控制。水行政主管部门根据本地区用水状况和水中长期供求规划制定年度取用水计划，并实行总量控制 -/
def fulfillsAnnualWaterPlanning (usesLocalWaterConditions usesSupplyDemandPlan
    makesAnnualPlan controlsTotalUse : Bool) : Bool :=
  usesLocalWaterConditions && usesSupplyDemandPlan && makesAnnualPlan && controlsTotalUse

theorem missingSupplyDemandBasis (usesLocalWaterConditions makesAnnualPlan controlsTotalUse : Bool) :
    fulfillsAnnualWaterPlanning usesLocalWaterConditions false makesAnnualPlan controlsTotalUse =
      false := by
  cases usesLocalWaterConditions <;> rfl

example : fulfillsAnnualWaterPlanning true true true true = true := rfl
example : fulfillsAnnualWaterPlanning true false true true = false := rfl
example : fulfillsAnnualWaterPlanning true true true false = false := rfl
```

</details>

### [大同市河道管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9421a53504d)

索引公布日 2026-10-08，施行日 2026-10-08。

> 第十四条　在河道管理范围内，禁止从事下列活动：
> （一）修建厂房、仓库、工业与民用建筑；
> （二）修建阻水围堤、阻水道路、阻水渠道；
> （三）种植高秆农作物、芦苇和树木（堤防防护林除外）；
> （四）存放物料和弃置矿渣、煤灰、泥土、垃圾等阻碍行洪的物体；
> （五）烧制土焦、加工预制构件和开展集市贸易活动；
> （六）打井、挖窖和葬坟；
> （七）其他从事影响河势稳定、危害河岸堤防安全和妨碍河道行洪的活动。

[第 14 条 · 第三项种植 · 查看 Lean 形式化](大同市河道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项种植。在河道管理范围内禁止种植高秆农作物、芦苇和树木，树木一项排除堤防防护林 -/
def plantingProhibited (inManagedArea tallCrops reeds trees leveeShelterbelt : Bool) : Bool :=
  inManagedArea && (tallCrops || reeds || (trees && !leveeShelterbelt))

theorem listed_crop_or_reed_prohibited_in_managed_area
    (crops reeds trees shelterbelt : Bool) (listed : (crops || reeds) = true) :
    plantingProhibited true crops reeds trees shelterbelt = true := by
  simp [plantingProhibited, listed]

example : plantingProhibited true false false true false = true := by decide
example : plantingProhibited true false false true true = false := by decide
example : plantingProhibited false true false false false = false := by decide
```

</details>

> 第二十二条　水行政主管部门收取的河道工程维护管理费和采砂、采矿管理费等费用，用于河道堤防工程的建设、管理、维修和设施的更新改造。结余资金可以连年结转使用，任何部门不得截取或者挪用。

[第 22 条 · 费用用途和结余资金 · 查看 Lean 形式化](大同市河道管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 费用用途和结余资金。所收费用用于河道堤防工程建设、管理、维修和设施更新改造，结余资金可以连年结转，任何部门不得截取或者挪用 -/
def balanceCarryoverAllowed (hasBalance intercepted diverted : Bool) : Bool :=
  hasBalance && !intercepted && !diverted

theorem balance_carryover_does_not_permit_diversion (hasBalance intercepted : Bool) :
    balanceCarryoverAllowed hasBalance intercepted true = false := by
  simp [balanceCarryoverAllowed]

example : balanceCarryoverAllowed true false false = true := by decide
example : balanceCarryoverAllowed true true false = false := by decide
example : balanceCarryoverAllowed false false false = false := by decide
```

</details>

### [大同市泉域水资源保护条例](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f6744fcb73e88)

索引公布日 2022-01-17，施行日 2022-05-01。

> 第七条　重点保护区以外的泉域范围，应当遵守下列规定：
> 控制岩溶地下水开采；
> （二）合理开发孔隙裂隙地下水；
> （三）严格控制兴建耗水量大或者对水资源有污染的建设项目；
> （四）不得利用河道、渗坑、渗井、溶洞、废弃钻孔、裂隙等排放工业废水、生活污水等废水，倾倒废渣、生活垃圾和其他废弃物；
> （五）在超采区和公共供水管网覆盖区域禁止擅自打井取水；
> （六）其他可能危害泉域水资源的行为。

[第 7 条 · 第三项建设项目 · 查看 Lean 形式化](大同市泉域水资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项建设项目。重点保护区以外的泉域内，兴建耗水量大或者污染水资源的建设项目应严格控制 -/
def projectSubjectToStrictControl (inSpringDomain inKeyZone highWaterUse
    pollutesWater : Bool) : Bool :=
  inSpringDomain && !inKeyZone && (highWaterUse || pollutesWater)

theorem projectStrictControlInOuterSpringDomain (highUse pollutes : Bool) :
    projectSubjectToStrictControl true false highUse pollutes = true ↔
      highUse = true ∨ pollutes = true := by
  simp [projectSubjectToStrictControl]

example : projectSubjectToStrictControl true false false true = true := by decide
example : projectSubjectToStrictControl true false false false = false := by decide
```

</details>

> 第八条　重点保护区内，除遵守第七条规定外，还不得有下列行为:
> （一）擅自打井、挖泉、截流、引水；
> （二）将已污染含水层与未污染含水层的地下水混合开采；
> （三）在泉水出露带进行采煤、开矿、开山采石和兴建地下工程；
> （四）新建、改建、扩建与供水设施和保护水源无关的建设项目；
> （五）倾倒、排放工业废渣和生活垃圾、污水及其他废弃物；
> （六）在泉水集中出露带从事畜禽水产养殖、餐饮等经营活动。
> 前款第（四）项规定的建设项目，属国家、省大型建设项目和重点工程因地形原因无法避让，确实需要经过泉域重点保护区的，应当报请省水行政主管部门组织专家论证，项目建设在采取严格保护措施后不会对岩溶泉域造成影响的除外。

[第 8 条 · 第一款第二项地下水混合开采 · 查看 Lean 形式化](大同市泉域水资源保护条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第二项地下水混合开采。重点保护区内禁止混合开采已污染含水层与未污染含水层的地下水 -/
def mixedExtractionProhibited (inKeyZone extractingTogether
    firstPolluted secondPolluted : Bool) : Bool :=
  inKeyZone && extractingTogether && (firstPolluted != secondPolluted)

theorem mixedExtractionRuleSymmetric (inZone together first second : Bool) :
    mixedExtractionProhibited inZone together first second =
      mixedExtractionProhibited inZone together second first := by
  cases first <;> cases second <;> rfl

example : mixedExtractionProhibited true true true false = true := by decide
example : mixedExtractionProhibited true true true true = false := by decide
```

</details>

### [大同市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bec30beed6404)

索引公布日 2023-09-27，施行日 2023-12-01。

> 第八条　编制或者修改国土空间规划以及城市道路、绿地、水系统、排水防涝等方面的专项规划，应当将雨水年径流总量控制率作为预期性控制指标落实到排水分区。

[第 8 条 · 规划编制或修改 · 查看 Lean 形式化](大同市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划编制或修改。列举规划须把雨水年径流总量控制率作为预期性控制指标落实到排水分区 -/
inductive PlanKind where
  | territorialSpatial | urbanRoad | greenSpace | waterSystem | drainageFloodControl
  | outsideCoveredScope

inductive PlanStage where
  | drafting | revision | neither

def requiresDrainageZoneRunoffTarget : PlanKind → PlanStage → Bool
  | .outsideCoveredScope, _ => false
  | _, .neither => false
  | _, .drafting | _, .revision => true

theorem urbanRoadRevisionRequiresRunoffTarget :
    requiresDrainageZoneRunoffTarget .urbanRoad .revision = true := rfl

example : requiresDrainageZoneRunoffTarget .territorialSpatial .drafting = true := rfl
example : requiresDrainageZoneRunoffTarget .urbanRoad .neither = false := rfl
```

</details>

> 第十六条　建设项目应当按照下列要求建设海绵城市设施：
> （一）建筑与小区按照低影响开发要求规划建设雨水系统，提高对雨水的积存和滞蓄能力；
> （二）道路与广场改变雨水快排、直排方式，增强对雨水的消纳功能；
> （三）公园和绿地采取低影响开发措施，消纳自身雨水，并为滞蓄周边区域雨水提供空间；
> （四）城市排水防涝实施雨污分流，科学布局雨水调蓄利用设施，提高内涝防治水平；
> （五）河湖、湿地等水体合理有序开展水系连通，增强水体流动性，提高雨洪径流的调蓄调配能力；
> （六）公共服务设施减少硬质铺装面积，根据需要配套建设雨水收集利用设施；
> （七）工矿企业和工业厂区因地制宜建设雨水收集、净化、蓄存和利用设施；
> （八）其他建设项目应当符合相应海绵城市设施建设要求。
> 老旧城区雨污分流以及易积易涝点治理、管线入地、建筑节能、绿化硬化综合整治、停车场建设等工程应当同步进行海绵城市建设。

[第 16 条 · 第一款第六项的公共服务设施 · 查看 Lean 形式化](大同市海绵城市建设管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第六项的公共服务设施。公共服务设施应减少硬质铺装面积，并在需要时配建雨水收集利用设施 -/
def meetsPublicServiceSpongeRequirements
    (reducesHardPaving rainwaterFacilityNeeded buildsRainwaterFacility : Bool) : Bool :=
  reducesHardPaving && (!rainwaterFacilityNeeded || buildsRainwaterFacility)

theorem publicServiceWithNeedRequiresBothMeasures (reduces builds : Bool) :
    meetsPublicServiceSpongeRequirements reduces true builds = true ↔
      reduces = true ∧ builds = true := by
  cases reduces <;> cases builds <;> decide

example : meetsPublicServiceSpongeRequirements true false false = true := rfl
example : meetsPublicServiceSpongeRequirements true true false = false := rfl
example : meetsPublicServiceSpongeRequirements false true true = false := rfl
```

</details>

### [大同市消防条例](https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412)

索引公布日 2026-04-21，施行日 2026-05-01。

> 第十五条　公众聚集场所在投入使用、营业前，经建设工程消防设计审查验收主管部门消防验收合格或者备案通过后，建设单位或者使用单位应当向市、县（区）人民政府消防救援机构申请消防安全检查。
> 经消防安全检查合格投入使用、营业的公众聚集场所，场所名称、地址、消防安全责任人、使用性质等事项发生变化的，应当重新申请消防安全检查。

[第 15 条 · 第一款首次申请义务 · 查看 Lean 形式化](大同市消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款首次申请义务。公众聚集场所在投入使用、营业前，消防验收合格或备案通过，建设单位或者使用单位应当申请消防安全检查。 -/
def initialInspectionApplicationRequired
    (publicGatheringSite beforeUseOrBusiness acceptancePassed filingPassed : Bool) : Bool :=
  publicGatheringSite && beforeUseOrBusiness && (acceptancePassed || filingPassed)

theorem approvedFilingTriggersPreopeningApplication :
    initialInspectionApplicationRequired true true false true = true := by rfl

example : initialInspectionApplicationRequired true true true false = true := by decide
example : initialInspectionApplicationRequired true true false false = false := by decide
example : initialInspectionApplicationRequired false true true true = false := by decide
```

</details>

> 第十八条　同一建筑物由两个以上单位管理或者使用的，应当明确各方的消防安全责任，并确定责任人对共用的疏散通道、安全出口、建筑消防设施和消防车通道进行统一管理，不得设置影响疏散的分隔设施。

[第 18 条 · 共同管理使用的责任划分 · 查看 Lean 形式化](大同市消防条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共同管理使用的责任划分。同一建筑物由至少两个单位管理使用时明确各方责任并确定共用部位统一管理人 -/
def jointBuildingFireManagement (multipleUnits sharedBuilding delineatesResponsibilities appointedCommonAreaManager : Bool) : Bool :=
  multipleUnits && sharedBuilding && delineatesResponsibilities && appointedCommonAreaManager

theorem jointBuildingFireManagementBoundary :
    jointBuildingFireManagement true true true true = true ∧ jointBuildingFireManagement true true true false = false := by decide

example : jointBuildingFireManagement true true true true = true := by decide
example : jointBuildingFireManagement true true true false = false := by decide
```

</details>

> 第三十条　任何单位和个人发现消防安全违法行为或者火灾隐患，可以向消防救援机构和其他有关部门投诉或者举报，接到投诉或者举报的单位应当及时调查处理，并对投诉、举报人的信息依法予以保密。

[第 30 条 · 投诉举报受理后义务 · 查看 Lean 形式化](大同市消防条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报受理后义务。接到消防安全投诉或者举报的单位应当及时调查处理，并依法对投诉、举报人的信息保密。 -/
def responseDuties (complaintReceived reportReceived : Bool) : Prop :=
  complaintReceived = true ∨ reportReceived = true

theorem receivedReportTriggersHandlingAndConfidentiality
    (complaintReceived reportReceived : Bool)
    (timelyInvestigationAndHandling lawfulConfidentiality : Prop)
    (report : reportReceived = true)
    (handling : responseDuties complaintReceived reportReceived → timelyInvestigationAndHandling)
    (confidentiality : responseDuties complaintReceived reportReceived → lawfulConfidentiality) :
    timelyInvestigationAndHandling ∧ lawfulConfidentiality :=
  ⟨handling (Or.inr report), confidentiality (Or.inr report)⟩

example : responseDuties true false := Or.inl rfl
example : ¬ responseDuties false false := by
  unfold responseDuties
  decide
```

</details>

> 第三十六条　本条例自2026年5月1日起施行。

[第 36 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260501 day

theorem boundary : ¬ started 20260430 ∧ started 20260501 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [大同市湿地保护条例](https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bec2b37490b8f)

索引公布日 2023-09-27，施行日 2023-12-01。

> 第十条　市、县（区）人民政府应当按照湿地监测、评估或者预警信息等采取措施，预防和控制人为活动对湿地及其生物多样性的不利影响，加强湿地污染防治，减缓人为因素和自然因素导致的湿地退化，维护湿地生态功能稳定。

[第 10 条 · 湿地退化预防与控制 · 查看 Lean 形式化](大同市湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地退化预防与控制。市、县（区）人民政府根据监测、评估或者预警信息采取保护措施。 -/
def wetlandMeasureBasis (monitoring assessment warning : Bool) : Bool :=
  monitoring || assessment || warning

theorem warningSupportsWetlandMeasures :
    wetlandMeasureBasis false false true = true := by decide

example : wetlandMeasureBasis false true false = true := by decide
example : wetlandMeasureBasis false false false = false := by decide
```

</details>

> 第十四条　在湿地保护范围内从事畜禽、水产养殖、生态旅游、科研教育等活动，应当符合湿地保护规划，保持湿地资源的原貌、地貌。
> 畜禽、水产养殖应当合理控制养殖的时限、种类、方式、规模，科学投饵和设置网箱、围网养殖，按照有关规定收集、存贮、利用或者处置养殖过程中产生的畜禽养殖排泄物，推广使用标准化水产养殖技术，预防、控制和减少水产养殖造成的水环境污染。

[第 14 条 · 湿地保护范围内的活动 · 查看 Lean 形式化](大同市湿地保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地保护范围内的活动。对条文列举的活动核验规划符合性以及湿地资源原貌、地貌的保持情况。 -/
def wetlandActivityConditions (plan originalAppearance landform : Bool) : Bool :=
  plan && originalAppearance && landform

theorem landformRequiredForWetlandActivities :
    wetlandActivityConditions true true false = false := by decide

example : wetlandActivityConditions true true true = true := by decide
example : wetlandActivityConditions false true true = false := by decide
```

</details>

### [大同市煤炭资源保护办法](https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735)

索引公布日 2019-08-09，施行日 2019-10-01。

> 第十四条　对与煤炭资源共生 、伴生的高岭岩 、煤矸石、煤泥、煤层气和矿井水等矿产资源， 煤炭矿山企业应当综合回收利用或者采取保护措施。

[第 14 条 · 煤炭矿山企业对共生、伴生矿产资源的处置 · 查看 Lean 形式化](大同市煤炭资源保护办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 煤炭矿山企业对共生、伴生矿产资源的处置。对共生、伴生矿产资源，可以通过综合回收利用或者采取保护措施满足条文要求。 -/
def associatedResourceHandling (associatedOrCoexisting recovered protectiveMeasures : Bool) : Bool :=
  !associatedOrCoexisting || recovered || protectiveMeasures

theorem associatedResourceNeedsProtectionWithoutRecovery (protectiveMeasures : Bool) :
    associatedResourceHandling true false protectiveMeasures = protectiveMeasures := by
  cases protectiveMeasures <;> decide

example : associatedResourceHandling true true false = true := by decide
example : associatedResourceHandling true false true = true := by decide
example : associatedResourceHandling true false false = false := by decide
```

</details>

> 第二十五条　在煤矿区进行铁路、高等级公路、工厂、水库、输油管道、输电线路和各种大型建筑物或者建筑群等可能压覆煤炭资源的工程建设的，建设单位应当在建设项目可行性研究阶段向县（区）规划和自然资源主管部门提出申请，县（区）、市规划和自然资源主管部门签署意见后，按有关规定报批。

[第 25 条 · 煤矿区可能压覆煤炭资源的建设项目 · 查看 Lean 形式化](大同市煤炭资源保护办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 煤矿区可能压覆煤炭资源的建设项目。建设单位在可行性研究阶段向县（区）主管部门申请，由县（区）和市主管部门签署意见后按规定报批。 -/
def coalCoveringProjectRoute
    (inCoalArea mayCoverCoal appliedAtFeasibilityToCounty
      countyOpinion cityOpinion submittedAfterOpinionsUnderRules : Bool) : Bool :=
  !(inCoalArea && mayCoverCoal) ||
    (appliedAtFeasibilityToCounty && countyOpinion && cityOpinion &&
      submittedAfterOpinionsUnderRules)

theorem coalCoveringProjectNeedsCityOpinion (submitted : Bool) :
    coalCoveringProjectRoute true true true true false submitted = false := by
  cases submitted <;> decide

example : coalCoveringProjectRoute true true true true true true = true := by decide
example : coalCoveringProjectRoute true true false true true true = false := by decide
example : coalCoveringProjectRoute true true true true true false = false := by decide
```

</details>

### [大同市燃煤污染防治条例](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e1b10a0658e)

索引公布日 2019-03-27，施行日 2019-06-01。

> 第十九条　市人民政府应当依据重污染天气预警预报，及时发布预警信息，根据应急需要，可以采取责令有关燃煤企业停止生产或者限制生产等应急措施。

[第 19 条 · 重污染天气预警与燃煤企业应急措施 · 查看 Lean 形式化](大同市燃煤污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重污染天气预警与燃煤企业应急措施。市政府根据预警预报负有及时发布预警信息的义务，停止或限制有关燃煤企业生产的措施则依应急需要选择 -/
inductive CoalResponse where
  | warning
  | haltProduction
  | limitProduction

/-- 各措施在本条中的适用条件。预警发布为义务，生产管控为可选措施。 -/
def coalResponseApplies (forecast emergencyNeed : Bool) : CoalResponse → Bool
  | .warning => forecast
  | .haltProduction | .limitProduction => emergencyNeed

theorem forecast_without_need_requires_warning :
    coalResponseApplies true false .warning = true ∧
    coalResponseApplies true false .haltProduction = false ∧
    coalResponseApplies true false .limitProduction = false := by decide

example : coalResponseApplies true true .haltProduction = true := by decide
example : coalResponseApplies true false .limitProduction = false := by decide
```

</details>

### [大同市物业管理条例](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1)

索引公布日 2017-10-09，施行日 2017-12-01。

> 第十九条　业主委员会应当自选举产生三十日内，持下列资料向所在地县、区物业管理主管部门和街道办事处、乡镇人民政府备案：
> （一）业主大会成立的情况；
> （二）业主大会议事规则；
> （三）管理规约；
> （四）业主委员会成员的基本情况。

[第 19 条 · 业主委员会备案期限、接收机关及材料 · 查看 Lean 形式化](大同市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主委员会备案期限、接收机关及材料。自选举产生起三十日内完成备案，向县区物业主管部门及街道办事处或乡镇政府提交列明的四项材料 -/
def filingComplete (elapsedDays : Nat) (countyOffice localOffice formation rules covenant members : Bool) : Prop :=
  elapsedDays ≤ 30 ∧ countyOffice = true ∧ localOffice = true ∧
    formation = true ∧ rules = true ∧ covenant = true ∧ members = true

theorem lateFilingFails (elapsedDays : Nat) (countyOffice localOffice formation rules covenant members : Bool)
    (late : 30 < elapsedDays) :
    ¬ filingComplete elapsedDays countyOffice localOffice formation rules covenant members :=
  fun filing => Nat.not_le_of_lt late filing.1

example : filingComplete 30 true true true true true true := by unfold filingComplete; decide
example : ¬ filingComplete 29 true false true true true true := by unfold filingComplete; decide
```

</details>

> 第二十条　业主委员会召开会议应当有超过半数成员出席，作出的决定应当经全体成员过半数以上同意。

[第 20 条 · 业主委员会会议的出席和表决门槛 · 查看 Lean 形式化](大同市物业管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主委员会会议的出席和表决门槛。分别以全体成员人数计算出席及同意的过半数门槛 -/
def committeeDecision (members present assent : Nat) : Prop :=
  members < 2 * present ∧ members < 2 * assent

theorem halfVotesFail (members present assent : Nat) (half : members = 2 * assent) :
    ¬ committeeDecision members present assent := by
  intro decision
  exact (Nat.ne_of_lt decision.2) half

example : committeeDecision 6 5 4 := by unfold committeeDecision; decide
example : ¬ committeeDecision 6 5 3 := by unfold committeeDecision; decide
```

</details>

### [大同市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812)

2025年10月30日通过，2025年11月26日批准，2026年8月26日修正，2026年9月24日批准，国家库索引公布日2026年10月8日。

> 第二十七条　生活垃圾转运设施的运营单位应当遵守下列规定：
> （一）按照规定和技术标准分类接收、存放、转运生活垃圾，生活垃圾存放时间不得超过二十四小时；
> （二）按照规定配备相应的环保设施设备，规范处理生活垃圾转运过程中产生的废气、废渣、噪音、粉尘、污水、渗滤液等，各类污染物排放达到国家、省和本市有关标准；
> （三）法律、法规的其他规定。

[第 27 条 · 全文 · 查看 Lean 形式化](大同市生活垃圾分类管理条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsStorageLimit (seconds : Nat) : Prop :=
  seconds ≤ 86400

theorem storage_over_limit (seconds : Nat) (h : 86400 < seconds) :
    ¬ meetsStorageLimit seconds := by
  intro meets
  exact Nat.not_lt_of_ge meets h

example : meetsStorageLimit 86400 := by unfold meetsStorageLimit; decide
example : ¬ meetsStorageLimit 86401 := by unfold meetsStorageLimit; decide
```

</details>

### [大同市电动车管理条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59)

索引公布日 2023-04-04，施行日 2023-05-01。

> 第八条　电动车销售者、维修者应当提供电动车废旧电池更换、回收服务，建立台账，并将收集的废旧电池交由生产者回收利用或者交由具有危险废物经营资质的单位统一处理。

[第 8 条 · 销售者和维修者的废旧电池回收 · 查看 Lean 形式化](大同市电动车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 销售者和维修者的废旧电池回收。更换服务、回收服务及台账均为必备，收集的电池可交由生产者回收利用或资质单位统一处理 -/
def batteryCompliance (replacement collection ledger toProducer toQualified : Bool) : Bool :=
  replacement && collection && ledger && (toProducer || toQualified)

theorem batteryDuties (toProducer toQualified : Bool) :
    batteryCompliance true true true toProducer toQualified = (toProducer || toQualified) :=
  rfl

example : batteryCompliance true true true false true = true := by decide
example : batteryCompliance true true false true false = false := by decide
example : batteryCompliance true true true false false = false := by decide
```

</details>

> 第九条　电动车经公安机关交通管理部门登记后，方可上道路行驶。
> 电动车所有人应当持下列材料到公安机关交通管理部门申请办理登记：
> （一）所有人的身份证明；
> （二）购车发票等车辆来历证明；
> （三）整车出厂合格证明；
> （四）法律法规规定应当提交的其他证明、凭证。

[第 9 条 · 登记申请材料 · 查看 Lean 形式化](大同市电动车管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记申请材料。身份证明、车辆来历证明及整车出厂合格证明均须具备，另外需提交适用规定要求的全部证明凭证 -/
def registrationMaterials (identity origin factory otherRequired otherComplete : Bool) : Bool :=
  identity && origin && factory && (!otherRequired || otherComplete)

theorem missingRequiredEvidence (identity origin factory : Bool) :
    registrationMaterials identity origin factory true false = false := by
  cases identity <;> cases origin <;> cases factory <;> decide

example : registrationMaterials true true true false false = true := by decide
example : registrationMaterials true true true true true = true := by decide
example : registrationMaterials true false true false false = false := by decide
```

</details>

> 第二十四条　电动三轮低速载货车、小型低速电动汽车的报废期限为从登记之日起满八年或者行驶满二十万公里。

[第 24 条 · 低速电动车报废期限 · 查看 Lean 形式化](大同市电动车管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 低速电动车报废期限。两类条列低速车辆自登记满八年或行驶满二十万公里时报废 -/
def lowSpeedVehicleRetirementDue (coveredVehicle : Bool) (years kilometers : Nat) : Bool :=
  coveredVehicle && decide (8 ≤ years ∨ 200000 ≤ kilometers)

theorem lowSpeedVehicleRetirementBoundaries :
    lowSpeedVehicleRetirementDue true 8 199999 = true ∧
    lowSpeedVehicleRetirementDue true 7 200000 = true ∧
    lowSpeedVehicleRetirementDue true 7 199999 = false := by decide

example : lowSpeedVehicleRetirementDue true 9 0 = true := by decide
example : lowSpeedVehicleRetirementDue false 9 200000 = false := by decide
```

</details>

### [大同市电梯安全条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01)

索引公布日 2019-08-09，施行日 2019-10-01。

> 第十三条　住宅小区电梯需要更新、改造、修理的，所需资金按照以下方式筹集：
> （一）已建立住宅专项维修资金的，应当按照有关规定使用住宅专项维修资金；
> （二）未建立住宅专项维修资金或者住宅专项维修资金余额不足的，所在地街道办事处、乡镇人民政府应当组织相关业主按照其专有部分占建筑物单元总面积的比例承担费用。

[第 13 条 · 住宅小区电梯更新、改造、修理的业主分摊组织条件 · 查看 Lean 形式化](大同市电梯安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅小区电梯更新、改造、修理的业主分摊组织条件。需要相关工程且专项维修资金未建立或余额不足，触发所在地街道办事处或乡镇人民政府组织业主按面积比例承担费用 -/
def elevatorCostSharingRequired (workNeeded fundEstablished sufficientBalance : Bool) : Bool :=
  workNeeded && (!fundEstablished || !sufficientBalance)

theorem costSharingDespiteEstablishedFund (workNeeded fundEstablished sufficientBalance : Bool)
    (hw : workNeeded = true) (he : fundEstablished = true)
    (hb : sufficientBalance = false) :
    elevatorCostSharingRequired workNeeded fundEstablished sufficientBalance = true := by
  simp [elevatorCostSharingRequired, hw, he, hb]

example : elevatorCostSharingRequired true false false = true := by decide
example : elevatorCostSharingRequired true true true = false := by decide
example : elevatorCostSharingRequired false false false = false := by decide
```

</details>

> 第二十四条　物业服务企业为住宅小区电梯使用单位的，物业服务企业应当将电梯运行维护费用单独设账，使用专用票据，专款专用，滚存使用，每半年向全体业主公布收支使用情况，并向住房城乡建设主管部门报备。

[第 24 条 · 物业服务企业为住宅小区电梯使用单位时的半年公示及报备 · 查看 Lean 形式化](大同市电梯安全条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业服务企业为住宅小区电梯使用单位时的半年公示及报备。每半年向全体业主公布收支使用情况，并向住房城乡建设主管部门报备 -/
def elevatorFeeDisclosureAndReportingMet
    (disclosedToAllOwnersEachHalfYear reportedToHousingAuthority : Bool) : Bool :=
  disclosedToAllOwnersEachHalfYear && reportedToHousingAuthority

theorem disclosureAloneLeavesReportingUnsatisfied (disclosed : Bool)
    (h : disclosed = true) : elevatorFeeDisclosureAndReportingMet disclosed false = false := by
  simp [elevatorFeeDisclosureAndReportingMet, h]

example : elevatorFeeDisclosureAndReportingMet true true = true := by decide
example : elevatorFeeDisclosureAndReportingMet false true = false := by decide
```

</details>

### [大同市行政执法责任制条例](https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f)

索引公布日 2019-08-09，施行日 2019-10-01。

> 第六条　依法行使行政职权的行政执法机关，具有行政执法主体资格。

[第 6 条 · 全文 · 查看 Lean 形式化](大同市行政执法责任制条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。依法行使行政职权的行政执法机关具有执法主体资格。 -/
def administrativeStanding6 (enforcementAuthority exercisesAdministrativePower lawfully : Bool) : Bool := enforcementAuthority && exercisesAdministrativePower && lawfully
theorem administrativeStanding6Positive : administrativeStanding6 true true true = true := rfl
example : administrativeStanding6 true true true = true := rfl
example : administrativeStanding6 true true false = false := rfl
```

</details>

> 第二十九条　对违反本条例规定的责任人追究责任的方式分为：
> （一）责令作出书面检查；
> （二）取消当年评优评先资格；
> （三）通报批评；
> （四）暂扣或吊扣行政执法证件；
> （五）调离执法岗位；
> （六）给予行政处分；
> （七）法律、法规规定的其他方式。
> 前款所列追究责任方式除法律、法规另有规定外，可以单独适用或者合并适用。

[第 29 条 · 第二款 · 查看 Lean 形式化](大同市行政执法责任制条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。没有法律、法规另行规定时，所列追责方式可以合并适用 -/
def canCombineUnderGeneralRule (otherRule : Bool) (listedMeasures : Nat) : Bool :=
  !otherRule && decide (2 ≤ listedMeasures)

theorem otherRuleBlocksGeneralCombination (n : Nat) :
    canCombineUnderGeneralRule true n = false := rfl

example : canCombineUnderGeneralRule false 2 = true := by decide
example : canCombineUnderGeneralRule false 1 = false := by decide
example : canCombineUnderGeneralRule true 2 = false := by decide
```

</details>

> 第三十二条　有下列情形之一，致使执法出现过错的，可以不予追究执法人员的责任：
> （一）因适用的法律、法规、规章规定不明确而出现认识理解偏差的；
> （二）定案后出现新的证据，使原认定事实和案件性质发生变化的，但故意隐瞒或者因过失遗漏证据的除外；
> （三）因相对人、当事人过错或者不可抗力致使执法过程中事实认定出现偏差的；
> （四）其他法律、法规、规章规定可以不予追究执法人员责任的行为。

[第 32 条 · 第二项 · 查看 Lean 形式化](大同市行政执法责任制条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项。定案后新证据改变事实和案件性质时可不追责，故意隐瞒或过失遗漏证据除外 -/
def newEvidenceGround (afterDecision factsChanged natureChanged concealed omitted : Bool) : Bool :=
  !omitted && (!concealed && (afterDecision && (factsChanged && natureChanged)))

theorem negligentOmissionBarsNewEvidenceGround (afterDecision factsChanged natureChanged concealed : Bool) :
    newEvidenceGround afterDecision factsChanged natureChanged concealed true = false := rfl

example : newEvidenceGround true true true false false = true := by decide
example : newEvidenceGround true true false false false = false := by decide
example : newEvidenceGround true true true true false = false := by decide
```

</details>

### [大同市预防和制止家庭暴力条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281872db5928)

国家库快照版本 4028abcc612777930161281872db5928。

> 第五条　预防和制止家庭暴力，应当贯彻预防为主、标本兼治、综合治理的方针，坚持教育和处罚相结合的原则。

[第 5 条 · 全文 · 查看 Lean 形式化](大同市预防和制止家庭暴力条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。家庭暴力预防及制止实行预防为主、标本兼治、综合治理、教育与处罚结合。 -/
def combinedViolencePrevention5 (preventionFirst rootAndSymptoms integrated education punishment : Bool) : Bool := preventionFirst && rootAndSymptoms && integrated && education && punishment
theorem combinedViolencePrevention5Positive : combinedViolencePrevention5 true true true true true = true := rfl
example : combinedViolencePrevention5 true true true true true = true := rfl
example : combinedViolencePrevention5 true true true false true = false := rfl
```

</details>

> 第六条　预防和制止家庭暴力是全社会的共同责任。
> 任何单位和个人对于家庭暴力行为，应当予以劝阻、制止或者向有关部门报案、控告和举报。

[第 6 条 · 全文 · 查看 Lean 形式化](大同市预防和制止家庭暴力条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。单位或个人面对家庭暴力应劝阻、制止或向有关部门报告。 -/
def requiresViolenceResponse6 (unit individual domesticViolence : Bool) : Bool := (unit || individual) && domesticViolence
theorem requiresViolenceResponse6Positive : requiresViolenceResponse6 false true true = true := rfl
example : requiresViolenceResponse6 false true true = true := rfl
example : requiresViolenceResponse6 true false false = false := rfl
```

</details>

> 第十一条　家庭暴力受害人可以直接或者委托他人向居民委员会、村民委员会、家庭暴力当事人所在单位、乡镇人民政府、街道办事处以及各级妇联、工会、共青团、老龄委、残联等组织投诉或者求助，也可以向公安机关报警。

[第 11 条 · 全文 · 查看 Lean 形式化](大同市预防和制止家庭暴力条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。受害者可直接或委托求助、投诉或报警。 -/
def victimAccess11 (victim direct delegated listedHelpBody police : Bool) : Bool := victim && (direct || delegated) && (listedHelpBody || police)
theorem victimAccess11Positive : victimAccess11 true false true true false = true := rfl
example : victimAccess11 true false true true false = true := rfl
example : victimAccess11 true false false false true = false := rfl
```

</details>

> 第十四条　有关部门和组织对已经调解、处理的家庭暴力案件应当开展回访工作，预防家庭暴力事件再次发生。

[第 14 条 · 全文 · 查看 Lean 形式化](大同市预防和制止家庭暴力条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。有关部门组织应回访已调解或处理的案件。 -/
def followUpRequired14 (relevantBody domesticViolenceCase alreadyMediated alreadyHandled : Bool) : Bool := relevantBody && domesticViolenceCase && (alreadyMediated || alreadyHandled)
theorem followUpRequired14Positive : followUpRequired14 true true true false = true := rfl
example : followUpRequired14 true true true false = true := rfl
example : followUpRequired14 true true false false = false := rfl
```

</details>

> 第二十三条　监护人对被监护人实施家庭暴力，侵犯被监护人合法权益的，其他有监护资格的人或者单位可以向人民法院起诉要求变更监护关系，并可要求监护人承担相应的法律责任。

[第 23 条 · 申请变更监护关系 · 查看 Lean 形式化](大同市预防和制止家庭暴力条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申请变更监护关系。以现任监护人侵害被监护人合法权益的家庭暴力事实和申请人的监护资格为条件 -/
def maySeekGuardianshipChange
    (violenceByGuardian rightsInfringed otherQualifiedApplicant : Bool) : Bool :=
  violenceByGuardian && rightsInfringed && otherQualifiedApplicant

theorem qualifiedApplicantMaySeekChange :
    maySeekGuardianshipChange true true true = true := by decide

example : maySeekGuardianshipChange true true true = true := by decide
example : maySeekGuardianshipChange true true false = false := by decide
```

</details>

> 第二十五条　有关部门和组织及其工作人员在处理家庭暴力案件及其相关事务时，对当事人个人隐私，应当予以保密。
> 通过大众传播媒介或者其他方式侵犯家庭暴力当事人个人隐私的，当事人可以要求有关行政主管部门依法处理，也可以向人民法院提起诉讼，依法追究相关责任人的法律责任。

[第 25 条 · 隐私侵害救济 · 查看 Lean 形式化](大同市预防和制止家庭暴力条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 隐私侵害救济。隐私受侵害的当事人可选择行政处理或者向法院起诉 -/
inductive PrivacyRemedy where
  | administrative
  | judicial

def maySeekPrivacyRemedy (affectedParty privacyViolated : Bool)
    (_remedy : PrivacyRemedy) : Bool :=
  affectedParty && privacyViolated

theorem privacyRemediesAvailable (remedy : PrivacyRemedy) :
    maySeekPrivacyRemedy true true remedy = true := by
  cases remedy <;> decide

example : maySeekPrivacyRemedy true true .judicial = true := by decide
example : maySeekPrivacyRemedy true false .administrative = false := by decide
```

</details>

### [大同市餐厨废弃物管理条例](https://flk.npc.gov.cn/detail?id=ff8080817321d5560173460037981837)

索引公布日 2019-08-09，施行日 2019-10-01。

> 第九条　餐厨废弃物收集、处置设施建设工程竣工后，建设单位应当依法组织竣工验收，验收合格后在规定时限内向住房城乡建设主管部门报送建设工程项目档案，同时报送市城市管理部门备案。

[第 9 条 · 收集、处置设施建设工程 · 查看 Lean 形式化](大同市餐厨废弃物管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收集、处置设施建设工程。工程竣工后应组织竣工验收；竣工且验收合格后，应在规定时限内报送档案并备案。 -/
def inspectionRequired (completed : Bool) : Bool := completed

def archiveAndFilingRequired (completed accepted : Bool) : Bool :=
  completed && accepted

theorem failedAcceptanceTriggersOnlyInspection :
    inspectionRequired true = true ∧ archiveAndFilingRequired true false = false := by
  decide

example : archiveAndFilingRequired true true = true := by decide
example : archiveAndFilingRequired false false = false := by decide
```

</details>

> 第十四条　餐厨废弃物的收集、运输实行特许经营。
> 未取得特许经营权的单位和个人，不得从事餐厨废弃物的收集、运输活动。

[第 14 条 · 餐厨废弃物收集和运输 · 查看 Lean 形式化](大同市餐厨废弃物管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 餐厨废弃物收集和运输。未取得特许经营权的单位和个人不得从事收集或运输活动。 -/
def collectionOrTransportProhibited (hasConcession collects transports : Bool) : Bool :=
  !hasConcession && (collects || transports)

theorem singleActivityWithoutConcessionProhibited :
    collectionOrTransportProhibited false true false = true ∧
    collectionOrTransportProhibited false false true = true := by
  decide

example : collectionOrTransportProhibited true true true = false := by decide
example : collectionOrTransportProhibited false false false = false := by decide
```

</details>

### [大同市饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744ca81c4f0a77)

索引公布日 2019-08-09，施行日 2019-10-01。

> 第二十条　在生活饮用水水源受到严重污染，威胁供水安全等紧急情况下，生态环境主管部门应当报经同级人民政府批准，采取强制性的应急措施，包括责令有关企业事业单位减少或者停止排放污染物。

[第 20 条 · 生活饮用水水源严重污染并威胁供水安全的紧急情形 · 查看 Lean 形式化](大同市饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活饮用水水源严重污染并威胁供水安全的紧急情形。生态环境主管部门报经同级人民政府批准后采取强制性应急措施 -/
def emergencyProcedure (severe supplyThreat approved acted : Bool) : Bool :=
  !(severe && supplyThreat) || (approved && acted)

theorem unapprovedEmergencyMeasureFails :
    emergencyProcedure true true false true = false := by decide

example : emergencyProcedure true true true true = true := by decide
example : emergencyProcedure true true true false = false := by decide
```

</details>

> 第二十四条　饮用水水源保护区及其他饮用水水源所在地的乡（镇）人民政府、街道办事处及村民（居民）委员会应当教育和督促居民遵守饮用水水源保护法律、法规，做好所在区域内的生活污水和垃圾处理设施的建设和管理工作，支持、配合生态环境主管部门和其他有关部门查处污染、破坏饮用水水源的违法行为。

[第 24 条 · 保护区及其他饮用水水源所在地的所列基层组织 · 查看 Lean 形式化](大同市饮用水水源保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区及其他饮用水水源所在地的所列基层组织。设施职责同时涉及生活污水和垃圾处理设施的建设和管理 -/
def localWaterDuties (covered educated supervised built managed supported cooperated : Bool) : Bool :=
  !covered || (educated && supervised && built && managed && supported && cooperated)

theorem constructionWithoutManagementFails (educated supervised supported cooperated : Bool) :
    localWaterDuties true educated supervised true false supported cooperated = false := by
  simp [localWaterDuties]

example : localWaterDuties true true true true true true true = true := by decide
example : localWaterDuties true true true true true false true = false := by decide
```

</details>

### [大同火山群保护条例](https://flk.npc.gov.cn/detail?id=ff808181791b839c017968b38732595c)

索引公布日 2021-04-02，施行日 2021-06-01。

> 第九条　大同火山群地质遗迹按照资源特点、综合价值和分布特征，分别实施一级、二级、三级保护。
> （一）火山群园区，一级保护范围：金山、黑山、狼窝山和小山、牌楼山、老虎山、阁老山、昊天山、东坪山、双山火山口及附近的火山渣锥、熔岩锥的范围；二级保护范围：金山周边熔岩构造，磨儿山、昊天山周边火山喷发堆积物，不高山、甘庄火山、山自造山、阁老山周边火山喷发堆积物，东坪山周边火山构造的范围；三级保护范围：分布于狼窝山、金山、昊天山、牛头山、老虎山、牌楼山、东坪山附近的熔岩构造和烘烤土范围。
> （二）桑干河园区，一级保护范围：以河道砂与枕状玄武岩互层剖面和峡谷中的玄武岩离锥山为主的范围；二级保护范围：乌龙峡至小龙门玄武岩河道内熔岩构造、鹅毛疙瘩熔岩锥的范围；三级保护范围：册田水库北岸玄武岩地貌、桑干河河道及两岸熔岩构造。
> （三）秋林峪园区，一级保护范围：秋林山麓半锥混合火山、东窑熔岩锥、龙堡熔岩锥的范围；二级保护范围：大峪口山麓半锥混合火山的范围；三级保护范围：分布于秋林火山东窑熔岩锥、龙堡熔岩锥的范围、大峪口火山、东团堡熔岩锥附近的小型火山喷发产物及秋林峪园区内的其他地质遗迹范围。

[第 9 条 · 火山群园区一级和桑干河园区一级的部分地域 · 查看 Lean 形式化](大同火山群保护条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 火山群园区一级和桑干河园区一级的部分地域。两园区列明地质遗迹实行分级保护，金山黑山等火山口及指定砂与玄武岩互层剖面等属一级 -/
def datongVolcanoParkProtectionClass (volcanoPark listedClassOneCraterFeatures sangganRiverPark listedClassOneGeologicalProfile : Bool) : Bool :=
  (volcanoPark && listedClassOneCraterFeatures) || (sangganRiverPark && listedClassOneGeologicalProfile)

theorem datongVolcanoParkProtectionClassBoundary :
    datongVolcanoParkProtectionClass true true true true = true ∧ datongVolcanoParkProtectionClass true false true false = false := by decide

example : datongVolcanoParkProtectionClass true true true true = true := by decide
example : datongVolcanoParkProtectionClass true false true false = false := by decide
```

</details>

> 第十一条　大同火山群内，禁止进行爆破、采石、采砂、开矿、取土、放牧、狩猎、采药、开垦、砍伐、烧荒以及其他对保护对象有损害的活动。法律、法规另有规定的除外。

[第 11 条 · 区内放牧、开垦与其他损害活动 · 查看 Lean 形式化](大同火山群保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区内放牧、开垦与其他损害活动。限定大同火山群内的放牧、开垦及其他损害保护对象的活动，并保留法律、法规另有规定的例外。 -/
def activityProhibited (inside grazing reclamation otherDamage statutoryException : Bool) : Bool :=
  inside && (grazing || reclamation || otherDamage) && !statutoryException

theorem listedActivityProhibited (inside grazing reclamation otherDamage statutoryException : Bool)
    (hInside : inside = true) (hListed : (grazing || reclamation) = true)
    (hException : statutoryException = false) :
    activityProhibited inside grazing reclamation otherDamage statutoryException = true := by
  cases grazing <;> cases reclamation <;>
    simp_all [activityProhibited]

example : activityProhibited true false true false false = true := by decide
example : activityProhibited true false true false true = false := by decide
```

</details>

> 第十二条　禁止任何单位和个人收购、加工、销售大同火山群内的浮石、火山渣等地质遗迹物品、产品，或者将上述物品、产品运出保护区。

[第 12 条 · 区内地质遗迹物品和产品 · 查看 Lean 形式化](大同火山群保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区内地质遗迹物品和产品。对来自大同火山群内的地质遗迹物品或产品，分别表示收购、加工、销售及运出保护区四类禁止行为。 -/
def relicHandlingProhibited (fromVolcanoGroup geologicalRelicItemOrProduct
    purchasing processing selling removingFromReserve : Bool) : Bool :=
  fromVolcanoGroup && geologicalRelicItemOrProduct &&
    (purchasing || processing || selling || removingFromReserve)

theorem removalProhibited (purchasing processing selling : Bool) :
    relicHandlingProhibited true true purchasing processing selling true = true := by
  simp [relicHandlingProhibited]

example : relicHandlingProhibited true true false false true false = true := by decide
example : relicHandlingProhibited false true false false false true = false := by decide
```

</details>

### [恒山风景名胜区保护条例](https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee)

索引公布日 2019-12-06，施行日 2020-01-01。

> 第十一条　在恒山风景名胜区建设施工，应当严格按照文明施工的有关规定进行，采取有效措施保护景物、植被、水体、野生动物资源和地形地貌，不得造成污染与破坏。工程结束后及时清理场地，恢复环境原貌。

[第 11 条 · 景区施工结束后的场地恢复 · 查看 Lean 形式化](恒山风景名胜区保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区施工结束后的场地恢复。区内施工结束后应及时清场并恢复环境原貌 -/
def postConstructionCompliance (inScenicArea workEnded promptCleanup restored : Bool) : Bool :=
  !(inScenicArea && workEnded) || (promptCleanup && restored)

theorem completedWorkRequiresCleanupAndRestoration (promptCleanup restored : Bool) :
    postConstructionCompliance true true promptCleanup restored =
      (promptCleanup && restored) := rfl

example : postConstructionCompliance true true true true = true := rfl
example : postConstructionCompliance true true true false = false := rfl
```

</details>

> 第二十条　恒山风景名胜区保护区内进行下列活动，应当经恒山风景名胜区管理机构审核后，依照有关法律、法规的规定报有关部门批准：
> （一）设置、张贴商业广告；
> （二）举办大型集会、游乐、文化、体育活动；
> （三）改变水资源、水环境自然状态的活动；
> （四）采集野生药材；
> （五）捶拓碑碣石刻；
> （六）其他影响生态和景观的活动。

[第 20 条 · 保护区内的商业广告与大型活动 · 查看 Lean 形式化](恒山风景名胜区保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区内的商业广告与大型活动。所列两类活动应先经管理机构审核，再依有关规定取得部门批准 -/
def activityProcedureCompliance
    (inProtectedArea commercialAdvertising largeEvent priorReview approval : Bool) : Bool :=
  !(inProtectedArea && (commercialAdvertising || largeEvent)) || (priorReview && approval)

theorem coveredActivityRequiresPriorReviewAndApproval
    (commercialAdvertising largeEvent priorReview approval : Bool)
    (covered : (commercialAdvertising || largeEvent) = true) :
    activityProcedureCompliance true commercialAdvertising largeEvent priorReview approval =
      (priorReview && approval) := by
  simp [activityProcedureCompliance, covered]

example : activityProcedureCompliance true true false true true = true := rfl
example : activityProcedureCompliance true false true false true = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [云冈石窟保护条例](原文/云冈石窟保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L146) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 鼓励事项](条文补录1501.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L150) · [8](云冈石窟保护条例.lean#L60) · [第 9 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [10](云冈石窟保护条例.lean#L75) · [11](云冈石窟保护条例.lean#L85) · [第 12 条 · 义务](行为规范001.lean#L154) · [13](云冈石窟保护条例.lean#L11) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 17 条 · 义务](行为规范001.lean#L158) · [第 18 条 · 制定文件](条文补录1601.lean#L12) · [第 19 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 20 条 · 义务](行为规范001.lean#L162) · [第 21 条 · 义务](行为规范001.lean#L166) · [第 22 条 · 办理管理主体](条文补录2201.lean#L12) · [第 23 条 · 办理管理主体](条文补录2201.lean#L25) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 25 条 · 义务](行为规范001.lean#L170) · [第 26 条 · 义务](行为规范001.lean#L174) · [第 27 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 29 条 · 义务](行为规范001.lean#L178) · [第 30 条 · 义务](行为规范001.lean#L182) · [第 31 条 · 义务](行为规范001.lean#L186) · [32](云冈石窟保护条例.lean#L31) · [第 33 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 35 条 · 义务](行为规范001.lean#L190) · [第 36 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 37 条 · 罚款区间](条文补录001.lean#L14) · [第 38 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L10) · [第 39 条 · 罚款区间](数值规则.lean#L11) · [第 40 条 · 罚款区间](条文补录001.lean#L27) · [第 41 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 42 条 · 责令事项核对](条文补录2601.lean#L12) · [第 43 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 46 条 · 何时开始施行](条文补录14202.lean#L14) |
| [大同土林保护条例](原文/大同土林保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add201773c9d776e468e) | 28 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录14201.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 义务](行为规范001.lean#L197) · [第 6 条 · 义务](行为规范001.lean#L201) · [第 7 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 8 条 · 义务](行为规范001.lean#L205) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [10](大同土林保护条例.lean#L11) · [11](大同土林保护条例.lean#L34) · [12](大同土林保护条例.lean#L54) · [第 13 条 · 规划方案核对](条文补录1401.lean#L26) · [第 14 条 · 及时办理](条文补录1201.lean#L13) · [第 15 条 · 加强工作](条文补录1701.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L209) · [第 17 条 · 义务](行为规范001.lean#L213) · [第 18 条 · 义务](行为规范001.lean#L217) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 20 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [21](大同土林保护条例.lean#L90) · [第 22 条 · 义务](行为规范001.lean#L221) · [第 23 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 24 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 25 条 · 责任转致核对](条文补录3301.lean#L12) · [第 26 条 · 罚款区间](数值规则.lean#L24) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 28 条 · 何时开始施行](条文补录001.lean#L40) |
| [大同市乡镇人民代表大会工作条例](原文/大同市乡镇人民代表大会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 3 条 · 清单职权适用](条文补录2001.lean#L13) · [第 4 条 · 行使条件与完整事项](条文补录2101.lean#L12) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L25) · [6](大同市乡镇人民代表大会工作条例.lean#L11) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [8](大同市乡镇人民代表大会工作条例.lean#L32) · [第 9 条 · 比例下限](条文补录101.lean#L13) · [第 10 条 · 办理管理主体](条文补录2201.lean#L38) · [第 11 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 13 条 · 明示途径核对](条文补录2701.lean#L12) · [第 14 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 15 条 · 可选申请及提议](条文补录3101.lean#L26) · [第 16 条 · 义务](行为规范001.lean#L12) · [第 17 条 · 过半数](条文补录101.lean#L28) · [第 18 条 · 前件和对应事项之事前办理](条文补录19501.lean#L8) · [第 19 条 · 条件禁止](条文补录401.lean#L15) · [第 20 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 21 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 22 条 · 条件义务](条文补录401.lean#L28) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 25 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 26 条 · 按项核对列明工作](条文补录9301.lean#L12) · [第 27 条 · 过半数](条文补录101.lean#L41) · [第 28 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 29 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 31 条 · 委员会的设立记录](条文补录12001.lean#L12) · [第 32 条 · 直接负责事项](条文补录801.lean#L26) · [第 33 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 34 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 35 条 · 明示任期相同时段核对](条文补录21801.lean#L8) · [第 36 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 37 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 38 条 · 条件义务](条文补录401.lean#L41) · [第 39 条 · 条件许可行为](条文补录901.lean#L12) · [第 40 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 41 条 · 办理程度核对](条文补录2501.lean#L39) · [第 42 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 43 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 44 条 · 周期办理](条文补录1201.lean#L26) · [第 45 条 · 过半数](条文补录101.lean#L54) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 47 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 48 条 · 列举情形之一](条文补录301.lean#L14) · [第 49 条 · 列举情形之一](条文补录301.lean#L32) · [第 50 条 · 并列行为核对](条文补录2301.lean#L12) · [第 51 条 · 加强工作](条文补录1701.lean#L25) · [第 52 条 · 何时开始施行](条文补录14202.lean#L28) |
| [大同市人民代表大会常务委员会人事任免办法](原文/大同市人民代表大会常务委员会人事任免办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 义务](行为规范001.lean#L19) · [第 3 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 4 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [5](大同市人民代表大会常务委员会人事任免办法.lean#L11) · [第 6 条 · 活动期间的办理记录](条文补录13601.lean#L10) · [第 7 条 · 提请或提名与具体人事事项](条文补录23101.lean#L8) · [第 8 条 · 活动期间的办理记录](条文补录13601.lean#L26) · [第 9 条 · 提请或提名与具体人事事项](条文补录23101.lean#L27) · [第 10 条 · 提请或提名与具体人事事项](条文补录23101.lean#L46) · [第 11 条 · 提请或提名与具体人事事项](条文补录23101.lean#L65) · [第 12 条 · 提请或提名与具体人事事项](条文补录23101.lean#L84) · [第 13 条 · 附件内容核对](条文补录3001.lean#L25) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 15 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 16 条 · 阶段义务](条文补录501.lean#L15) · [第 17 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 18 条 · 过半数](条文补录101.lean#L72) · [第 19 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 20 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [21](大同市人民代表大会常务委员会人事任免办法.lean#L25) · [第 22 条 · 决定审批主体](条文补录2201.lean#L51) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 25 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 26 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 27 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 28 条 · 阶段义务](条文补录501.lean#L28) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 30 条 · 备案报送路径与载明机关](条文补录7801.lean#L25) · [第 31 条 · 可选申请及提议](条文补录3101.lean#L40) · [第 32 条 · 备案报送路径与载明机关](条文补录7801.lean#L40) · [第 33 条 · 提请或提名与具体人事事项](条文补录23101.lean#L103) · [第 34 条 · 报告报送要求](条文补录2401.lean#L11) · [第 35 条 · 提请或提名与具体人事事项](条文补录23101.lean#L122) · [第 36 条 · 附件内容核对](条文补录3001.lean#L38) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 38 条 · 何时开始施行](条文补录14202.lean#L42) |
| [大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法](原文/大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fa1fa5131f39) | 16 | [1](大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法.lean#L69) · [第 2 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [3](大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法.lean#L81) · [4](大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法.lean#L93) · [5](大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法.lean#L105) · [6](大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法.lean#L11) · [第 7 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [8](大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法.lean#L117) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 11 条 · 单字义务词与办理场合与履行记录](条文补录18301.lean#L12) · [第 12 条 · 主体许可行为](条文补录901.lean#L25) · [第 13 条 · 并列行动分别核对](条文补录6001.lean#L70) · [14](大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法.lean#L38) · [15](大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法.lean#L129) · [第 16 条 · 经准许或通过后的事项时序](条文补录14203.lean#L12) |
| [大同市人民代表大会常务委员会监督工作条例](原文/大同市人民代表大会常务委员会监督工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa) | 82 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 3 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 5 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 6 条 · 并列行为核对](条文补录2301.lean#L26) · [第 7 条 · 并列行为核对](条文补录2301.lean#L40) · [第 8 条 · 依法履行事项核对](条文补录5501.lean#L26) · [第 9 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 10 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 11 条 · 期间履责分支核对](条文补录3701.lean#L12) · [第 12 条 · 主体许可行为](条文补录901.lean#L38) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 14 条 · 分句条件义务](条文补录601.lean#L40) · [第 15 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 16 条 · 可选委托记录](条文补录9901.lean#L12) · [第 17 条 · 日数余量](条文补录001.lean#L53) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 19 条 · 日数余量](条文补录001.lean#L66) · [第 20 条 · 义务](行为规范001.lean#L228) · [第 21 条 · 义务](行为规范001.lean#L232) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 23 条 · 义务](行为规范001.lean#L236) · [第 24 条 · 义务](行为规范001.lean#L240) · [第 25 条 · 义务](行为规范001.lean#L244) · [第 26 条 · 直接负责事项](条文补录801.lean#L41) · [第 27 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 28 条 · 加强工作](条文补录1701.lean#L38) · [第 29 条 · 听取审议职责核对](条文补录2801.lean#L13) · [第 30 条 · 报告报送要求](条文补录2401.lean#L24) · [第 31 条 · 条件义务](条文补录401.lean#L54) · [第 32 条 · 义务限定核对·所涉对象](条文补录10001.lean#L12) · [第 33 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 34 条 · 并列原则分项复核](条文补录5901.lean#L11) · [第 35 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 36 条 · 可选行为记录](条文补录9901.lean#L31) · [第 37 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 38 条 · 及时办理](条文补录1201.lean#L39) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 40 条 · 期限余量](数值规则.lean#L37) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 42 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 43 条 · 日数余量](条文补录001.lean#L79) · [第 44 条 · 日数余量](条文补录001.lean#L92) · [第 45 条 · 向特定机关报告或申请](条文补录29201.lean#L8) · [第 46 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 47 条 · 可选事项正反记录核对](条文补录9701.lean#L32) · [第 48 条 · 条件许可行为](条文补录901.lean#L51) · [第 49 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 50 条 · 主体许可行为](条文补录901.lean#L64) · [第 51 条 · 明确事项核对](条文补录3001.lean#L51) · [第 52 条 · 并列行为核对](条文补录2301.lean#L54) · [第 53 条 · 决定审批主体](条文补录2201.lean#L64) · [第 54 条 · 可选行为记录](条文补录9901.lean#L50) · [第 55 条 · 条件许可行为](条文补录901.lean#L77) · [第 56 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 57 条 · 事后履责分支核对](条文补录3701.lean#L40) · [第 58 条 · 当时履责分支核对](条文补录3701.lean#L54) · [第 59 条 · 明示记载内容核对](条文补录3001.lean#L64) · [第 60 条 · 列举事项的分项归属](条文补录12801.lean#L63) · [第 61 条 · 条件义务](条文补录401.lean#L67) · [62](大同市人民代表大会常务委员会监督工作条例.lean#L11) · [第 63 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L11) · [64](大同市人民代表大会常务委员会监督工作条例.lean#L49) · [第 65 条 · 主体许可行为](条文补录901.lean#L90) · [第 66 条 · 条件义务](条文补录401.lean#L80) · [第 67 条 · 主体许可行为](条文补录901.lean#L103) · [第 68 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 69 条 · 在字限定与同案行为核对](条文补录8101.lean#L11) · [第 70 条 · 条件许可行为](条文补录901.lean#L116) · [第 71 条 · 向字限定与同案行为核对](条文补录8101.lean#L26) · [第 72 条 · 过半数](条文补录101.lean#L85) · [第 73 条 · 公示公开要求](条文补录2401.lean#L37) · [第 74 条 · 并列公开核对](条文补录2301.lean#L68) · [第 75 条 · 并列公开核对](条文补录2301.lean#L82) · [第 76 条 · 公示公开要求](条文补录2401.lean#L50) · [第 77 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 78 条 · 并列行为核对](条文补录2301.lean#L96) · [第 79 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 80 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 81 条 · 义务](行为规范001.lean#L248) · [第 82 条 · 何时开始施行](条文补录27401.lean#L14) |
| [大同市人民代表大会常务委员会讨论决定重大事项的规定](原文/大同市人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a62003711) | 18 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 4 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [5](大同市人民代表大会常务委员会讨论决定重大事项的规定.lean#L11) · [第 6 条 · 明示办理机关与程序步骤](条文补录29201.lean#L26) · [第 7 条 · 可选程序对象核对](条文补录2901.lean#L54) · [8](大同市人民代表大会常务委员会讨论决定重大事项的规定.lean#L41) · [第 9 条 · 同案两步履行核对](条文补录6001.lean#L85) · [第 10 条 · 同案两步履行核对](条文补录6001.lean#L100) · [第 11 条 · 可选组织及规划](条文补录3101.lean#L54) · [第 12 条 · 过半数](条文补录101.lean#L100) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 14 条 · 并列行为核对](条文补录2301.lean#L110) · [第 15 条 · 期限余量](数值规则.lean#L50) · [第 16 条 · 任一情形](条文补录001.lean#L105) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 18 条 · 何时开始施行](条文补录14202.lean#L59) |
| [大同市人民代表大会常务委员会议事规则](原文/大同市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917) | 39 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 5 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 6 条 · 可选行为记录](条文补录9901.lean#L69) · [第 7 条 · 过半数](条文补录101.lean#L113) · [第 8 条 · 制定编制主体](条文补录2201.lean#L77) · [第 9 条 · 条件义务](条文补录401.lean#L93) · [第 10 条 · 义务中的两项关联记录](条文补录11901.lean#L12) · [第 11 条 · 分句条件义务](条文补录601.lean#L53) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 13 条 · 主体许可行为](条文补录901.lean#L129) · [第 14 条 · 及时办理](条文补录1201.lean#L52) · [第 15 条 · 日数余量](条文补录001.lean#L121) · [第 16 条 · 会议公开和议程暂缓条件](条文补录11401.lean#L11) · [第 17 条 · 条件义务](条文补录401.lean#L106) · [18](大同市人民代表大会常务委员会议事规则.lean#L11) · [第 19 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 21 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 22 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 23 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 24 条 · 当时履责分支核对](条文补录3701.lean#L68) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L82) · [第 26 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 27 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 28 条 · 前件和对应事项之期间办理](条文补录19501.lean#L44) · [第 29 条 · 按项核对审议与决定事项](条文补录9301.lean#L29) · [第 30 条 · 及时办理](条文补录1201.lean#L65) · [第 31 条 · 可选决策程序](条文补录3101.lean#L96) · [第 32 条 · 可选委托、授权及邀请](条文补录3101.lean#L110) · [第 33 条 · 前件和对应事项之同时办理](条文补录19501.lean#L62) · [第 34 条 · 可选事项正反记录核对](条文补录9701.lean#L52) · [35](大同市人民代表大会常务委员会议事规则.lean#L30) · [第 36 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 37 条 · 义务](行为规范001.lean#L255) · [第 38 条 · 期限余量](数值规则.lean#L63) · [第 39 条 · 何时开始施行](条文补录14202.lean#L76) |
| [大同市人民代表大会议事规则](原文/大同市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 5 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 6 条 · 可选决策程序](条文补录3101.lean#L124) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 8 条 · 比例下限](条文补录101.lean#L127) · [第 9 条 · 清单义务适用](条文补录2001.lean#L27) · [10](大同市人民代表大会议事规则.lean#L11) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 13 条 · 本地机关的归属和特定职务](条文补录31401.lean#L9) · [第 14 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 15 条 · 比例下限](条文补录101.lean#L142) · [第 16 条 · 列举事项的分项归属](条文补录12801.lean#L80) · [第 17 条 · 可选组织及规划](条文补录3101.lean#L138) · [第 18 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 19 条 · 可选议事与提交程序](条文补录3101.lean#L152) · [第 20 条 · 决定审批主体](条文补录2201.lean#L90) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 22 条 · 办理程度核对](条文补录2501.lean#L65) · [第 23 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 24 条 · 义务接收对象核对](条文补录2901.lean#L68) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 26 条 · 条件许可行为](条文补录901.lean#L142) · [第 27 条 · 撤回后终止审议或质询](条文补录18601.lean#L9) · [28](大同市人民代表大会议事规则.lean#L33) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 30 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 32 条 · 阶段义务](条文补录501.lean#L41) · [第 33 条 · 阶段义务](条文补录501.lean#L54) · [第 34 条 · 阶段义务](条文补录501.lean#L67) · [第 35 条 · 局部规范选项与范围](条文补录21701.lean#L9) · [第 36 条 · 报告报送要求](条文补录2401.lean#L63) · [第 37 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L11) · [第 38 条 · 按参照援引核对办理](条文补录9401.lean#L31) · [第 39 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 40 条 · 两类引用要求核对](条文补录5201.lean#L72) · [第 41 条 · 并列行为核对](条文补录2301.lean#L124) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [第 43 条 · 数量下限](条文补录101.lean#L160) · [第 44 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 45 条 · 同句分段核对可选行为与可选行为](条文补录13001.lean#L12) · [第 46 条 · 组织职责核对](条文补录2801.lean#L26) · [第 47 条 · 明示承办与办理环节](条文补录6501.lean#L266) · [第 48 条 · 事后履责分支核对](条文补录3701.lean#L82) · [第 49 条 · 明示记载内容核对](条文补录3001.lean#L77) · [第 50 条 · 条件义务](条文补录401.lean#L119) · [第 51 条 · 机关承办候选逐项核对](条文补录6601.lean#L42) · [第 52 条 · 登记备案要求](条文补录2401.lean#L76) · [第 53 条 · 条件许可行为](条文补录901.lean#L155) · [第 54 条 · 明示记载内容核对](条文补录3001.lean#L90) · [第 55 条 · 条件义务](条文补录401.lean#L132) · [第 56 条 · 条件义务](条文补录401.lean#L145) · [第 57 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 58 条 · 前件和对应事项之事实前提](条文补录19501.lean#L80) · [第 59 条 · 可选事项正反记录核对](条文补录9701.lean#L72) · [第 60 条 · 主体许可行为](条文补录901.lean#L168) · [第 61 条 · 条件义务](条文补录401.lean#L158) · [第 62 条 · 义务](行为规范001.lean#L26) · [第 63 条 · 分句条件义务](条文补录601.lean#L66) · [第 64 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 65 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 66 条 · 前件和对应事项之同时办理](条文补录19501.lean#L98) · [第 67 条 · 明示承办与办理环节](条文补录6501.lean#L282) · [第 68 条 · 投票表决方式与适用事项](条文补录23101.lean#L141) · [第 69 条 · 全体过半数核对](条文补录3601.lean#L12) · [第 70 条 · 分句条件义务](条文补录601.lean#L79) · [第 71 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 72 条 · 何时开始施行](条文补录14202.lean#L93) |
| [大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法](原文/大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b) | 47 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [2](大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法.lean#L59) · [第 3 条 · 义务](行为规范001.lean#L262) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 6 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [7](大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法.lean#L11) · [第 8 条 · 列举事项的分项归属](条文补录12801.lean#L97) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [10](大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法.lean#L32) · [第 11 条 · 并列行为核对](条文补录2301.lean#L138) · [第 12 条 · 参照事件与行动次序核对](条文补录8201.lean#L11) · [第 13 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 14 条 · 办理管理主体](条文补录2201.lean#L103) · [第 15 条 · 两类引用要求核对](条文补录5201.lean#L87) · [第 16 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 17 条 · 文件送达要求](条文补录2401.lean#L89) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L298) · [第 19 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 20 条 · 数量上限](条文补录101.lean#L171) · [第 21 条 · 邀请职责核对](条文补录2801.lean#L39) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L314) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 24 条 · 可选申请及提议](条文补录3101.lean#L166) · [第 25 条 · 列举事项的分项归属](条文补录12801.lean#L114) · [第 26 条 · 明示记载内容核对](条文补录3001.lean#L103) · [第 27 条 · 决定审批主体](条文补录2201.lean#L116) · [第 28 条 · 条件许可行为](条文补录901.lean#L181) · [第 29 条 · 条件许可行为](条文补录901.lean#L194) · [第 30 条 · 前件和对应事项之事实前提](条文补录19501.lean#L116) · [第 31 条 · 义务](行为规范001.lean#L266) · [第 32 条 · 义务](行为规范001.lean#L270) · [第 33 条 · 义务中的两项关联记录](条文补录11901.lean#L29) · [第 34 条 · 条件义务](条文补录401.lean#L171) · [第 35 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 36 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 37 条 · 期限余量](数值规则.lean#L76) · [第 38 条 · 期间履责分支核对](条文补录3701.lean#L96) · [第 39 条 · 机关承办候选逐项核对](条文补录6601.lean#L58) · [第 40 条 · 条件义务](条文补录401.lean#L184) · [第 41 条 · 阶段义务](条文补录501.lean#L80) · [第 42 条 · 并列行为核对](条文补录2301.lean#L152) · [第 43 条 · 义务](行为规范001.lean#L274) · [第 44 条 · 文件送达要求](条文补录2401.lean#L102) · [第 45 条 · 义务和选项分句分别核对](条文补录10301.lean#L28) · [第 46 条 · 可选申请及提议](条文补录3101.lean#L180) · [第 47 条 · 何时开始施行](条文补录14202.lean#L110) |
| [大同市人民防空工程建设和管理条例](原文/大同市人民防空工程建设和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201744dda79bb0a00) | 32 | [1](大同市人民防空工程建设和管理条例.lean#L75) · [第 2 条 · 地域和事项](条文补录301.lean#L54) · [3](大同市人民防空工程建设和管理条例.lean#L335) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [6](大同市人民防空工程建设和管理条例.lean#L87) · [7](大同市人民防空工程建设和管理条例.lean#L99) · [8](大同市人民防空工程建设和管理条例.lean#L112) · [第 9 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L8) · [10](大同市人民防空工程建设和管理条例.lean#L124) · [11](大同市人民防空工程建设和管理条例.lean#L136) · [12](大同市人民防空工程建设和管理条例.lean#L157) · [13](大同市人民防空工程建设和管理条例.lean#L169) · [第 14 条 · 阶段义务](条文补录501.lean#L93) · [第 15 条 · 阶段义务](条文补录501.lean#L106) · [第 16 条 · 期限余量](数值规则.lean#L90) · [17](大同市人民防空工程建设和管理条例.lean#L181) · [18](大同市人民防空工程建设和管理条例.lean#L193) · [19](大同市人民防空工程建设和管理条例.lean#L11) · [20](大同市人民防空工程建设和管理条例.lean#L215) · [21](大同市人民防空工程建设和管理条例.lean#L244) · [22](大同市人民防空工程建设和管理条例.lean#L256) · [23](大同市人民防空工程建设和管理条例.lean#L268) · [24](大同市人民防空工程建设和管理条例.lean#L285) · [第 25 条 · 罚款上限](条文补录101.lean#L183) · [第 26 条 · 分句条件义务](条文补录601.lean#L92) · [27](大同市人民防空工程建设和管理条例.lean#L301) · [28](大同市人民防空工程建设和管理条例.lean#L313) · [第 29 条 · 罚款上限](条文补录101.lean#L194) · [30](大同市人民防空工程建设和管理条例.lean#L43) · [第 31 条 · 列举行为行政处分核对](条文补录3401.lean#L12) · [第 32 条 · 何时开始施行](条文补录14202.lean#L127) |
| [大同市企业集体合同条例](原文/大同市企业集体合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174344ce1a97df9) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 3 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L30) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 6 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L11) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [8](大同市企业集体合同条例.lean#L11) · [第 9 条 · 比例下限](条文补录101.lean#L205) · [第 10 条 · 义务](行为规范001.lean#L281) · [第 11 条 · 义务](行为规范001.lean#L285) · [第 12 条 · 特定人义务与承担记录](条文补录21401.lean#L26) · [13](大同市企业集体合同条例.lean#L33) · [第 14 条 · 比例下限](条文补录101.lean#L221) · [第 15 条 · 日数余量](条文补录001.lean#L134) · [第 16 条 · 期限余量](数值规则.lean#L104) · [第 17 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 18 条 · 提前量](条文补录101.lean#L235) · [第 19 条 · 日数余量](条文补录001.lean#L150) · [第 20 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 21 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L9) · [第 22 条 · 分期最低次数核对](条文补录5701.lean#L11) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 24 条 · 任一情形](条文补录001.lean#L163) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 26 条 · 何时开始施行](条文补录14202.lean#L141) |
| [大同市企务公开条例](原文/大同市企务公开条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420174346d47237b55) | 16 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 4 条 · 规定要求核对](条文补录1401.lean#L39) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 6 条 · 职责主体与前置条件](条文补录19601.lean#L7) · [第 7 条 · 清单义务适用](条文补录2001.lean#L41) · [8](大同市企务公开条例.lean#L11) · [第 9 条 · 明示途径核对](条文补录2701.lean#L25) · [第 10 条 · 期限余量](数值规则.lean#L117) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L78) · [12](大同市企务公开条例.lean#L37) · [第 13 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 14 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 15 条 · 可选行为记录](条文补录9901.lean#L88) · [第 16 条 · 何时开始施行](条文补录27401.lean#L28) |
| [大同市促进博物馆发展条例](原文/大同市促进博物馆发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5b563d63379e) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L70) · [第 3 条 · 直接负责事项](条文补录801.lean#L71) · [第 4 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L12) · [第 5 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 7 条 · 分项义务](条文补录301.lean#L87) · [第 8 条 · 禁止行为与对象同案核对](条文补录7601.lean#L44) · [第 9 条 · 鼓励事项](条文补录1501.lean#L40) · [第 10 条 · 阶段义务](条文补录501.lean#L119) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 12 条 · 主体许可行为](条文补录901.lean#L207) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 14 条 · 期限余量](数值规则.lean#L131) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 16 条 · 可选办理方式](条文补录3101.lean#L194) · [17](大同市促进博物馆发展条例.lean#L11) · [18](大同市促进博物馆发展条例.lean#L36) · [第 19 条 · 条件义务](条文补录401.lean#L197) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 21 条 · 禁止行为](条文补录001.lean#L182) · [第 22 条 · 周期办理](条文补录1201.lean#L78) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 24 条 · 鼓励事项](条文补录1501.lean#L54) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 28 条 · 义务](行为规范001.lean#L292) · [第 29 条 · 何时开始施行](条文补录001.lean#L200) |
| [大同市再生资源回收利用管理条例](原文/大同市再生资源回收利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a) | 35 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14802.lean#L12) · [第 3 条 · 地域和事项](条文补录301.lean#L109) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 7 条 · 会同办理](条文补录1201.lean#L91) · [第 8 条 · 日数余量](条文补录001.lean#L213) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L46) · [11](大同市再生资源回收利用管理条例.lean#L11) · [第 12 条 · 主语或事项与履行记录](条文补录14801.lean#L12) · [第 13 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L96) · [14](大同市再生资源回收利用管理条例.lean#L31) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 16 条 · 并列工作原则逐项记录](条文补录11101.lean#L12) · [第 17 条 · 首项核对明列禁止](条文补录17501.lean#L12) · [第 18 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 19 条 · 数量下限](条文补录101.lean#L247) · [第 20 条 · 义务](行为规范001.lean#L299) · [第 21 条 · 阶段义务](条文补录501.lean#L132) · [第 22 条 · 条件义务](条文补录401.lean#L210) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 24 条 · 完整引文语境下的履行义务](条文补录17801.lean#L29) · [第 25 条 · 数量下限](条文补录101.lean#L259) · [第 26 条 · 主语或事项与履行记录](条文补录15001.lean#L12) · [第 27 条 · 条件许可行为](条文补录901.lean#L220) · [第 28 条 · 并列三项任务](条文补录1101.lean#L13) · [第 29 条 · 分句条件义务](条文补录601.lean#L105) · [第 30 条 · 鼓励事项](条文补录1501.lean#L68) · [第 31 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 32 条 · 罚款区间](数值规则.lean#L145) · [第 33 条 · 任一情形](条文补录001.lean#L227) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 35 条 · 何时开始施行](条文补录14202.lean#L158) |
| [大同市农村公路养护管理条例](原文/大同市农村公路养护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L125) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 职责分工事项](条文补录801.lean#L101) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 6 条 · 层级履行核对](条文补录4701.lean#L13) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L96) · [第 9 条 · 列举前两项归类核对](条文补录6101.lean#L113) · [第 10 条 · 列举事项的分项归属](条文补录12801.lean#L131) · [第 11 条 · 义务](行为规范001.lean#L306) · [第 12 条 · 及时办理](条文补录1201.lean#L117) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L64) · [14](大同市农村公路养护管理条例.lean#L70) · [第 15 条 · 列举前两项归类核对](条文补录6101.lean#L130) · [第 16 条 · 列举前两项归类核对](条文补录6101.lean#L147) · [17](大同市农村公路养护管理条例.lean#L11) · [第 18 条 · 组织实施主体](条文补录2201.lean#L129) · [第 19 条 · 制定编制主体](条文补录2201.lean#L142) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 21 条 · 办理管理主体](条文补录2201.lean#L155) · [第 22 条 · 义务](行为规范001.lean#L310) · [第 23 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 25 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L31) · [第 26 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [27](大同市农村公路养护管理条例.lean#L36) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 29 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 30 条 · 依指定依据办理](条文补录1201.lean#L130) · [第 31 条 · 组织活动](条文补录1701.lean#L51) · [第 32 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 33 条 · 义务和义务分句分别核对](条文补录10301.lean#L44) · [第 34 条 · 分句条件义务](条文补录601.lean#L118) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 36 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 37 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 38 条 · 任一情形](条文补录001.lean#L244) · [第 39 条 · 任一情形](条文补录001.lean#L261) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 41 条 · 参照依据与可比性记录](条文补录13501.lean#L10) · [第 42 条 · 何时开始施行](条文补录14202.lean#L172) |
| [大同市农村自建房屋质量管理条例](原文/大同市农村自建房屋质量管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f673fc4761b25) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L141) · [第 3 条 · 加强工作](条文补录1701.lean#L64) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 8 条 · 分句条件义务](条文补录601.lean#L144) · [第 9 条 · 在字限定与同案行为核对](条文补录8101.lean#L41) · [10](大同市农村自建房屋质量管理条例.lean#L11) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 12 条 · 条件禁止](条文补录401.lean#L223) · [第 13 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L157) · [15](大同市农村自建房屋质量管理条例.lean#L43) · [第 16 条 · 义务](行为规范001.lean#L317) · [第 17 条 · 组织活动](条文补录1701.lean#L77) · [第 18 条 · 义务](行为规范001.lean#L321) · [第 19 条 · 责任转致核对](条文补录3301.lean#L26) · [第 20 条 · 责令事项核对](条文补录2601.lean#L26) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 22 条 · 何时开始施行](条文补录001.lean#L279) |
| [大同市地下空间规划管理条例](原文/大同市地下空间规划管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5c62e7313e93) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 直接适用与事项核对](条文补录14201.lean#L25) · [3](大同市地下空间规划管理条例.lean#L11) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L328) · [第 6 条 · 直接负责事项](条文补录801.lean#L116) · [第 7 条 · 主语或事项与履行记录](条文补录15001.lean#L30) · [第 8 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [9](大同市地下空间规划管理条例.lean#L30) · [第 10 条 · 衔接关系核对](条文补录2701.lean#L77) · [第 11 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 13 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 14 条 · 条件义务](条文补录401.lean#L236) · [第 15 条 · 条件义务](条文补录401.lean#L249) · [第 16 条 · 明示记载内容核对](条文补录3001.lean#L116) · [第 17 条 · 义务与禁止](条文补录601.lean#L170) · [第 18 条 · 条件禁止](条文补录401.lean#L262) · [第 19 条 · 标准规范核对](条文补录1401.lean#L52) · [20](大同市地下空间规划管理条例.lean#L61) · [第 21 条 · 条件义务](条文补录401.lean#L275) · [第 22 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 23 条 · 一致关系核对](条文补录2701.lean#L90) · [第 24 条 · 条件义务](条文补录401.lean#L288) · [第 25 条 · 责任转致核对](条文补录3301.lean#L40) · [第 26 条 · 责令事项核对](条文补录2601.lean#L40) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 28 条 · 何时开始施行](条文补录001.lean#L292) |
| [大同市地方立法条例](原文/大同市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 5 条 · 并列行为核对](条文补录2301.lean#L166) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [7](大同市地方立法条例.lean#L11) · [第 8 条 · 可选程序对象核对](条文补录2901.lean#L82) · [第 9 条 · 可选委托、授权及邀请](条文补录3101.lean#L208) · [第 10 条 · 前一环节结束后的事项时序](条文补录11201.lean#L48) · [第 11 条 · 月数提前量核对](条文补录3201.lean#L26) · [第 12 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 13 条 · 派员职责核对](条文补录2801.lean#L52) · [第 14 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 15 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 16 条 · 可选议事与提交程序](条文补录3101.lean#L222) · [第 17 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L236) · [第 19 条 · 过半数](条文补录101.lean#L271) · [第 20 条 · 可选程序对象核对](条文补录2901.lean#L96) · [第 21 条 · 条件义务](条文补录401.lean#L301) · [第 22 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 23 条 · 阶段义务](条文补录501.lean#L145) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L250) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 26 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 27 条 · 可选议事与提交程序](条文补录3101.lean#L264) · [第 28 条 · 派员职责核对](条文补录2801.lean#L65) · [第 29 条 · 可选委托、授权及邀请](条文补录3101.lean#L278) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 31 条 · 听取职责核对](条文补录2801.lean#L78) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L330) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L82) · [第 34 条 · 表决前撤回程序核对](条文补录3901.lean#L42) · [第 35 条 · 明示前提的承办核对](条文补录10601.lean#L29) · [第 36 条 · 过半数](条文补录101.lean#L284) · [第 37 条 · 期限余量](数值规则.lean#L160) · [第 38 条 · 文书及材料核对](条文补录3001.lean#L129) · [第 39 条 · 办理管理主体](条文补录2201.lean#L168) · [第 40 条 · 日数余量](条文补录001.lean#L305) · [第 41 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 42 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 43 条 · 明示办理机关与程序步骤](条文补录29201.lean#L44) · [第 44 条 · 前一环节结束后的事项时序](条文补录11201.lean#L66) · [第 45 条 · 过半数](条文补录101.lean#L297) · [第 46 条 · 指定主体实际经办的核对](条文补录13901.lean#L146) · [第 47 条 · 条件许可行为](条文补录901.lean#L233) · [第 48 条 · 义务](行为规范001.lean#L335) · [第 49 条 · 行动时效性核对](条文补录2501.lean#L78) · [第 50 条 · 并列行为核对](条文补录2301.lean#L180) · [第 51 条 · 议程前撤回权核对](条文补录3901.lean#L57) · [52](大同市地方立法条例.lean#L29) · [第 53 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 54 条 · 直接适用与事项核对](条文补录14201.lean#L39) · [第 55 条 · 明示记载内容核对](条文补录3001.lean#L142) · [第 56 条 · 报告报送要求](条文补录2401.lean#L115) · [第 57 条 · 条件义务](条文补录401.lean#L314) · [第 58 条 · 日数余量](条文补录001.lean#L319) · [第 59 条 · 办理事项与权限核对](条文补录9801.lean#L84) · [第 60 条 · 明列经办方与办理记录](条文补录12401.lean#L42) · [第 61 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L48) · [第 62 条 · 条件许可行为](条文补录901.lean#L246) · [第 63 条 · 何时开始施行](条文补录14202.lean#L186) |
| [大同市城乡规划条例](原文/大同市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c) | 91 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 4 条 · 并列义务](条文补录401.lean#L327) · [第 5 条 · 主体权利行使](条文补录901.lean#L259) · [第 6 条 · 直接负责事项](条文补录801.lean#L131) · [第 7 条 · 列明范围的单向归入](条文补录19401.lean#L34) · [第 8 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 9 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 10 条 · 组织实施主体](条文补录2201.lean#L181) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 12 条 · 前一环节结束后的事项时序](条文补录11201.lean#L84) · [第 13 条 · 组织实施主体](条文补录2201.lean#L194) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 15 条 · 许可条件与依据](条文补录2101.lean#L103) · [第 16 条 · 组织实施主体](条文补录2201.lean#L207) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 18 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 19 条 · 另有规定转致核对](条文补录3301.lean#L54) · [第 20 条 · 阶段义务](条文补录501.lean#L158) · [第 21 条 · 数量下限](条文补录101.lean#L311) · [第 22 条 · 并列义务](条文补录401.lean#L340) · [23](大同市城乡规划条例.lean#L11) · [第 24 条 · 义务](行为规范001.lean#L342) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L103) · [26](大同市城乡规划条例.lean#L29) · [第 27 条 · 并列原则核对](条文补录1401.lean#L65) · [第 28 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 29 条 · 办理程度核对](条文补录2501.lean#L104) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 31 条 · 制定文件](条文补录1601.lean#L129) · [第 32 条 · 普遍禁止](条文补录701.lean#L40) · [第 33 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [34](大同市城乡规划条例.lean#L55) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 36 条 · 阶段义务](条文补录501.lean#L171) · [第 37 条 · 两项明确义务](条文补录601.lean#L183) · [第 38 条 · 阶段义务](条文补录501.lean#L184) · [第 39 条 · 分句条件义务](条文补录601.lean#L196) · [第 40 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 41 条 · 义务](行为规范001.lean#L346) · [第 42 条 · 文书及材料核对](条文补录3001.lean#L155) · [第 43 条 · 数量上限](条文补录101.lean#L322) · [第 44 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 45 条 · 禁止行为逐份记录核对](条文补录9101.lean#L102) · [第 46 条 · 分句条件义务](条文补录601.lean#L209) · [第 47 条 · 数量上限](条文补录101.lean#L334) · [第 48 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 49 条 · 条件义务](条文补录401.lean#L353) · [第 50 条 · 条件义务](条文补录401.lean#L366) · [第 51 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 52 条 · 数量上限](条文补录101.lean#L345) · [第 53 条 · 阶段义务](条文补录501.lean#L197) · [第 54 条 · 条件义务](条文补录401.lean#L379) · [第 55 条 · 条件禁止](条文补录401.lean#L392) · [第 56 条 · 依法履行事项核对](条文补录5501.lean#L40) · [第 57 条 · 条件义务](条文补录401.lean#L405) · [第 58 条 · 列举前两项分别核对](条文补录6101.lean#L164) · [第 59 条 · 条件义务](条文补录401.lean#L418) · [第 60 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 61 条 · 条件义务](条文补录401.lean#L431) · [第 62 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 63 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 64 条 · 条件义务](条文补录401.lean#L444) · [第 65 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 66 条 · 条件义务](条文补录401.lean#L457) · [第 67 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 68 条 · 条件义务](条文补录401.lean#L470) · [第 69 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 70 条 · 义务](行为规范001.lean#L350) · [第 71 条 · 条件义务](条文补录401.lean#L483) · [第 72 条 · 义务与禁止](条文补录601.lean#L222) · [第 73 条 · 任一情形](条文补录001.lean#L333) · [第 74 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 75 条 · 倍数罚款](条文补录101.lean#L356) · [第 76 条 · 倍数罚款](条文补录101.lean#L375) · [第 77 条 · 任一情形](条文补录001.lean#L352) · [第 78 条 · 分项义务](条文补录301.lean#L157) · [第 79 条 · 责令事项核对](条文补录2601.lean#L54) · [第 80 条 · 限期指令核对](条文补录2601.lean#L68) · [第 81 条 · 分句条件禁止](条文补录601.lean#L235) · [第 82 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 83 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L30) · [第 84 条 · 任一情形](条文补录001.lean#L373) · [第 85 条 · 罚款区间](条文补录001.lean#L390) · [第 86 条 · 罚款区间](数值规则.lean#L173) · [第 87 条 · 罚款区间](条文补录001.lean#L403) · [第 88 条 · 阶段义务](条文补录501.lean#L210) · [第 89 条 · 办理事项与权限核对](条文补录9801.lean#L102) · [第 90 条 · 条件许可行为](条文补录901.lean#L272) · [第 91 条 · 何时开始施行](条文补录14202.lean#L203) |
| [大同市城市供水条例](原文/大同市城市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L54) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 4 条 · 直接负责事项](条文补录801.lean#L146) · [第 5 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L130) · [10](大同市城市供水条例.lean#L11) · [第 11 条 · 制定编制主体](条文补录2201.lean#L220) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 13 条 · 条件义务](条文补录401.lean#L496) · [第 14 条 · 条件禁止](条文补录401.lean#L509) · [第 15 条 · 任一情形](条文补录001.lean#L416) · [第 16 条 · 履行时间限定核对](条文补录6201.lean#L42) · [第 17 条 · 条件义务](条文补录401.lean#L522) · [第 18 条 · 标准规范核对](条文补录1401.lean#L78) · [第 19 条 · 义务](行为规范001.lean#L357) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 21 条 · 提前量](条文补录101.lean#L389) · [第 22 条 · 普遍禁止](条文补录701.lean#L53) · [23](大同市城市供水条例.lean#L36) · [第 24 条 · 权利行使正反记录核对](条文补录9701.lean#L132) · [第 25 条 · 期限余量](数值规则.lean#L186) · [第 26 条 · 义务](行为规范001.lean#L361) · [第 27 条 · 义务](行为规范001.lean#L365) · [第 28 条 · 义务](行为规范001.lean#L369) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 30 条 · 当时履责分支核对](条文补录3701.lean#L152) · [第 31 条 · 同案两步履行核对](条文补录6001.lean#L115) · [第 32 条 · 日数余量](条文补录001.lean#L434) · [第 33 条 · 立即办理](条文补录1201.lean#L156) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 35 条 · 义务](行为规范001.lean#L373) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 37 条 · 分项禁止](条文补录301.lean#L179) · [第 38 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L12) · [第 39 条 · 前件合读与禁止行为](条文补录15301.lean#L83) · [第 40 条 · 阶段义务](条文补录501.lean#L223) · [第 41 条 · 日数余量](条文补录001.lean#L448) · [第 42 条 · 罚款区间](条文补录001.lean#L463) · [第 43 条 · 任一情形](条文补录001.lean#L480) · [第 44 条 · 罚款区间](条文补录001.lean#L497) · [第 45 条 · 责令事项及前提核对](条文补录13701.lean#L47) · [第 46 条 · 罚款区间](条文补录001.lean#L513) · [第 47 条 · 罚款区间](条文补录001.lean#L530) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 49 条 · 何时开始施行](条文补录14202.lean#L217) |
| [大同市城市供热条例](原文/大同市城市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L163) · [第 4 条 · 办理程度核对](条文补录2501.lean#L117) · [第 5 条 · 鼓励事项](条文补录1501.lean#L82) · [第 6 条 · 会同分工核对](条文补录4401.lean#L12) · [第 7 条 · 并列行为核对](条文补录2301.lean#L194) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 9 条 · 并列行为核对](条文补录2301.lean#L208) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 11 条 · 阶段义务](条文补录501.lean#L236) · [第 12 条 · 书面方式](条文补录1201.lean#L169) · [第 13 条 · 条件禁止](条文补录401.lean#L535) · [第 14 条 · 任一情形](条文补录001.lean#L550) · [第 15 条 · 阶段义务](条文补录501.lean#L249) · [第 16 条 · 指定事件之后的办理记录](条文补录13601.lean#L42) · [17](大同市城市供热条例.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L380) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 20 条 · 及时办理](条文补录1201.lean#L182) · [第 21 条 · 提前量](条文补录101.lean#L403) · [第 22 条 · 提前量](条文补录101.lean#L414) · [第 23 条 · 义务](行为规范001.lean#L384) · [第 24 条 · 禁止行为](条文补录001.lean#L567) · [第 25 条 · 任一情形](条文补录001.lean#L588) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 27 条 · 会同办理](条文补录1201.lean#L195) · [第 28 条 · 期限余量](数值规则.lean#L200) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 30 条 · 任一情形](条文补录001.lean#L610) · [第 31 条 · 义务](行为规范001.lean#L388) · [第 32 条 · 分句条件义务](条文补录601.lean#L261) · [第 33 条 · 完整引文语境下的选择办理](条文补录17801.lean#L47) · [第 34 条 · 并列义务](条文补录401.lean#L548) · [第 35 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [36](大同市城市供热条例.lean#L41) · [第 37 条 · 义务](行为规范001.lean#L392) · [第 38 条 · 办理事项与权限核对](条文补录9801.lean#L120) · [第 39 条 · 条件下的两项义务](条文补录601.lean#L274) · [第 40 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 41 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 42 条 · 办理管理主体](条文补录2201.lean#L233) · [第 43 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 44 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 45 条 · 阶段义务](条文补录501.lean#L262) · [第 46 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 47 条 · 禁止](行为规范001.lean#L396) · [第 48 条 · 阶段义务](条文补录501.lean#L275) · [第 49 条 · 禁止行为](条文补录001.lean#L626) · [第 50 条 · 任一情形](条文补录001.lean#L643) · [第 51 条 · 罚款区间](条文补录001.lean#L659) · [第 52 条 · 罚款区间](条文补录001.lean#L678) · [第 53 条 · 罚款区间](条文补录001.lean#L699) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 55 条 · 参照依据与可比性记录](条文补录13501.lean#L26) · [第 56 条 · 何时开始施行](条文补录14202.lean#L231) |
| [大同市城市养犬管理条例](原文/大同市城市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9) | 45 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 列明范围的单向归入](条文补录19401.lean#L56) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 4 条 · 职责分工事项](条文补录801.lean#L161) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 6 条 · 并列两项任务](条文补录1101.lean#L26) · [第 7 条 · 社会公开](条文补录1201.lean#L208) · [第 8 条 · 义务](行为规范001.lean#L403) · [第 9 条 · 日数余量](条文补录001.lean#L717) · [第 10 条 · 日数余量](条文补录001.lean#L730) · [11](大同市城市养犬管理条例.lean#L11) · [12](大同市城市养犬管理条例.lean#L29) · [第 13 条 · 全部条件](条文补录001.lean#L743) · [第 14 条 · 义务](行为规范001.lean#L407) · [第 15 条 · 条件义务](条文补录401.lean#L561) · [第 16 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 17 条 · 期限余量](数值规则.lean#L213) · [第 18 条 · 任一情形](条文补录001.lean#L761) · [第 19 条 · 日数余量](条文补录001.lean#L777) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 21 条 · 单独分句中的禁止行为](条文补录16401.lean#L65) · [第 22 条 · 立即办理](条文补录1201.lean#L221) · [第 23 条 · 首项核对列明范围](条文补录17501.lean#L54) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 26 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L63) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L287) · [第 28 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L50) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 30 条 · 立即办理](条文补录1201.lean#L234) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 32 条 · 义务](行为规范001.lean#L411) · [第 33 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 36 条 · 分项义务](条文补录301.lean#L200) · [第 37 条 · 条件义务](条文补录401.lean#L574) · [第 38 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 39 条 · 义务](行为规范001.lean#L415) · [第 40 条 · 责任转致核对](条文补录3301.lean#L68) · [第 41 条 · 罚款区间](条文补录001.lean#L791) · [第 42 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 43 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 45 条 · 何时开始施行](条文补录14202.lean#L245) |
| [大同市城市市容和环境卫生管理办法](原文/大同市城市市容和环境卫生管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 直接适用与事项核对](条文补录14201.lean#L53) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 4 条 · 直接负责事项](条文补录801.lean#L176) · [第 5 条 · 明列经办方与办理记录](条文补录12401.lean#L57) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 7 条 · 同案履行及禁止核对](条文补录6001.lean#L130) · [第 8 条 · 分句条件禁止](条文补录601.lean#L300) · [第 9 条 · 条件义务](条文补录401.lean#L587) · [第 10 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 11 条 · 义务](行为规范001.lean#L422) · [第 12 条 · 擅自行为限制](条文补录1301.lean#L221) · [第 13 条 · 两项禁止](条文补录601.lean#L313) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 15 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L28) · [第 16 条 · 分句条件义务](条文补录601.lean#L326) · [第 17 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 18 条 · 加强工作](条文补录1701.lean#L90) · [第 19 条 · 条件义务](条文补录401.lean#L600) · [第 20 条 · 条件下的义务与禁止](条文补录601.lean#L339) · [第 21 条 · 分项义务](条文补录301.lean#L221) · [第 22 条 · 办理管理主体](条文补录2201.lean#L246) · [第 23 条 · 义务](行为规范001.lean#L426) · [24](大同市城市市容和环境卫生管理办法.lean#L11) · [第 25 条 · 并列义务](条文补录401.lean#L613) · [第 26 条 · 禁止](行为规范001.lean#L430) · [第 27 条 · 义务](行为规范001.lean#L434) · [第 28 条 · 依指定依据办理](条文补录1201.lean#L247) · [第 29 条 · 同案履行及禁止核对](条文补录6001.lean#L145) · [第 30 条 · 条件义务](条文补录401.lean#L626) · [第 31 条 · 前件和对应事项之事后办理](条文补录19501.lean#L134) · [32](大同市城市市容和环境卫生管理办法.lean#L33) · [第 33 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L65) · [第 34 条 · 批准或同意等前提](条文补录501.lean#L288) · [第 35 条 · 责任转致核对](条文补录3301.lean#L82) · [第 36 条 · 罚款区间](条文补录001.lean#L809) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L346) · [第 38 条 · 罚款区间](条文补录001.lean#L822) · [第 39 条 · 罚款区间](数值规则.lean#L226) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 41 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 42 条 · 何时开始施行](条文补录001.lean#L836) |
| [大同市城市绿化条例](原文/大同市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L26) · [第 3 条 · 原则适用核对](条文补录3801.lean#L68) · [第 4 条 · 义务](行为规范001.lean#L441) · [第 5 条 · 直接负责事项](条文补录801.lean#L191) · [第 6 条 · 并列主体义务核对](条文补录5401.lean#L25) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 9 条 · 义务](行为规范001.lean#L445) · [第 10 条 · 数量下限](条文补录101.lean#L426) · [第 11 条 · 必经手续要求](条文补录3501.lean#L13) · [第 12 条 · 明确事项核对](条文补录3001.lean#L168) · [13](大同市城市绿化条例.lean#L11) · [第 14 条 · 义务与禁止](条文补录601.lean#L352) · [第 15 条 · 鼓励事项](条文补录1501.lean#L96) · [第 16 条 · 数量下限](条文补录101.lean#L444) · [第 17 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 18 条 · 禁止](行为规范001.lean#L449) · [第 19 条 · 义务](行为规范001.lean#L453) · [第 20 条 · 办理管理主体](条文补录2201.lean#L259) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 23 条 · 义务](行为规范001.lean#L457) · [第 24 条 · 禁止](行为规范001.lean#L461) · [第 25 条 · 首项核对列明范围](条文补录17501.lean#L75) · [26](大同市城市绿化条例.lean#L29) · [第 27 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 28 条 · 首项核对列明范围](条文补录17501.lean#L96) · [第 29 条 · 日数余量](条文补录001.lean#L849) · [第 30 条 · 数量上限](条文补录101.lean#L459) · [第 31 条 · 制定文件](条文补录1601.lean#L155) · [第 32 条 · 征求职责核对](条文补录2801.lean#L104) · [第 33 条 · 禁止行为](条文补录001.lean#L862) · [第 34 条 · 罚款区间](条文补录001.lean#L886) · [第 35 条 · 倍数罚款](条文补录101.lean#L472) · [第 36 条 · 罚款区间](条文补录001.lean#L899) · [第 37 条 · 罚款区间](数值规则.lean#L239) · [第 38 条 · 明列经办方与办理记录](条文补录12401.lean#L72) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 40 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 41 条 · 参照依据与可比性记录](条文补录13501.lean#L42) · [第 42 条 · 何时开始施行](条文补录14202.lean#L259) |
| [大同市城市节约用水管理条例](原文/大同市城市节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L82) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 4 条 · 义务](行为规范001.lean#L468) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 7 条 · 职责分工事项](条文补录801.lean#L206) · [第 8 条 · 并列主体的可选行为](条文补录13101.lean#L11) · [第 9 条 · 办理事项与权限核对](条文补录9801.lean#L138) · [第 10 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 11 条 · 义务](行为规范001.lean#L472) · [第 12 条 · 指定主体实际经办的核对](条文补录13901.lean#L180) · [第 13 条 · 义务](行为规范001.lean#L476) · [第 14 条 · 办理程度核对](条文补录2501.lean#L130) · [第 15 条 · 事前手续条件分支](条文补录3501.lean#L27) · [第 16 条 · 提前量](条文补录101.lean#L489) · [17](大同市城市节约用水管理条例.lean#L11) · [第 18 条 · 并列时效核对](条文补录2301.lean#L222) · [第 19 条 · 义务](行为规范001.lean#L480) · [第 20 条 · 义务](行为规范001.lean#L484) · [第 21 条 · 义务](行为规范001.lean#L488) · [第 22 条 · 义务](行为规范001.lean#L492) · [第 23 条 · 阶段义务](条文补录501.lean#L301) · [第 24 条 · 分句条件义务](条文补录601.lean#L365) · [25](大同市城市节约用水管理条例.lean#L26) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 28 条 · 前件和对应事项之事实前提](条文补录19501.lean#L152) · [第 29 条 · 义务](行为规范001.lean#L496) · [第 30 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 31 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 32 条 · 同案履行及禁止核对](条文补录6001.lean#L160) · [第 33 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L9) · [第 34 条 · 任一情形](条文补录001.lean#L912) · [第 35 条 · 罚款区间](数值规则.lean#L252) · [第 36 条 · 罚款区间](条文补录001.lean#L927) · [第 37 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 39 条 · 参照依据与可比性记录](条文补录13501.lean#L58) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L362) · [第 41 条 · 何时开始施行](条文补录18101.lean#L14) |
| [大同市城镇排水与污水处理条例](原文/大同市城镇排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019407389e4b272b) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 原则适用核对](条文补录3801.lean#L96) · [第 4 条 · 加强工作](条文补录1701.lean#L103) · [第 5 条 · 职责分工事项](条文补录801.lean#L221) · [第 6 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 7 条 · 层级履行核对](条文补录4701.lean#L28) · [第 8 条 · 符合要求核对](条文补录3801.lean#L110) · [第 9 条 · 阶段义务](条文补录501.lean#L314) · [第 10 条 · 标准规范核对](条文补录1401.lean#L91) · [11](大同市城镇排水与污水处理条例.lean#L11) · [第 12 条 · 同案两步履行核对](条文补录6001.lean#L175) · [第 13 条 · 立即办理](条文补录1201.lean#L260) · [第 14 条 · 义务](行为规范001.lean#L33) · [第 15 条 · 并列两项任务](条文补录1101.lean#L39) · [第 16 条 · 并列两项任务](条文补录1101.lean#L52) · [第 17 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 18 条 · 义务中的两项关联记录](条文补录11901.lean#L46) · [第 19 条 · 义务与禁止](条文补录601.lean#L378) · [第 20 条 · 义务](行为规范001.lean#L37) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 22 条 · 禁止](行为规范001.lean#L41) · [第 23 条 · 义务](行为规范001.lean#L45) · [第 24 条 · 义务](行为规范001.lean#L49) · [第 25 条 · 鼓励事项](条文补录1501.lean#L110) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L125) · [27](大同市城镇排水与污水处理条例.lean#L28) · [第 28 条 · 特定区域内外与界线核定](条文补录31601.lean#L8) · [第 29 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L147) · [第 30 条 · 义务](行为规范001.lean#L53) · [第 31 条 · 责任转致核对](条文补录3301.lean#L96) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 33 条 · 何时开始施行](条文补录14202.lean#L273) |
| [大同市大气污染防治条例](原文/大同市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9413daf5037) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和事项](条文补录301.lean#L239) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 4 条 · 层级履行核对](条文补录4701.lean#L43) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L197) · [第 7 条 · 义务](行为规范001.lean#L60) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 9 条 · 义务](行为规范001.lean#L64) · [第 10 条 · 报告报送要求](条文补录2401.lean#L128) · [第 11 条 · 办理程度核对](条文补录2501.lean#L143) · [第 12 条 · 并列行为核对](条文补录2301.lean#L236) · [第 13 条 · 层级履行核对](条文补录4701.lean#L58) · [第 14 条 · 数量下限](条文补录101.lean#L501) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [17](大同市大气污染防治条例.lean#L11) · [18](大同市大气污染防治条例.lean#L31) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 21 条 · 数量下限](条文补录101.lean#L514) · [第 22 条 · 义务](行为规范001.lean#L68) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L273) · [第 24 条 · 分句条件义务](条文补录601.lean#L391) · [第 25 条 · 义务](行为规范001.lean#L72) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 27 条 · 首项核对明列禁止](条文补录17501.lean#L117) · [第 28 条 · 并列行为核对](条文补录2301.lean#L250) · [第 29 条 · 义务](行为规范001.lean#L76) · [第 30 条 · 机构身份与应办事项记录](条文补录14803.lean#L10) · [第 31 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 33 条 · 何时开始施行](条文补录14202.lean#L287) |
| [大同市大清河流域生态修复与保护条例](原文/大同市大清河流域生态修复与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018963242aa841c1) | 26 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域边界与适用事项比对](条文补录14805.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 5 条 · 直接负责事项](条文补录801.lean#L236) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 7 条 · 加强工作](条文补录1701.lean#L116) · [第 8 条 · 协调关系核对](条文补录2701.lean#L168) · [第 9 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L26) · [第 10 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L43) · [第 11 条 · 统筹职责核对](条文补录2801.lean#L130) · [第 12 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 13 条 · 明示途径核对](条文补录2701.lean#L181) · [第 14 条 · 加强工作](条文补录1701.lean#L129) · [第 15 条 · 条件义务](条文补录401.lean#L639) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 17 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L25) · [18](大同市大清河流域生态修复与保护条例.lean#L11) · [19](大同市大清河流域生态修复与保护条例.lean#L33) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 21 条 · 禁止性分句的行为核对](条文补录30201.lean#L9) · [第 22 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L41) · [第 23 条 · 报告报送要求](条文补录2401.lean#L141) · [第 24 条 · 责任转致核对](条文补录3301.lean#L110) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 26 条 · 何时开始施行](条文补录001.lean#L940) |
| [大同市学校校园和周边环境保护条例](原文/大同市学校校园和周边环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba742017433f8d50f78c0) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 义务](行为规范001.lean#L503) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L42) · [第 8 条 · 阶段义务](条文补录501.lean#L327) · [第 9 条 · 规定要求核对](条文补录1401.lean#L117) · [第 10 条 · 义务](行为规范001.lean#L507) · [第 11 条 · 加强工作](条文补录1701.lean#L142) · [第 12 条 · 义务](行为规范001.lean#L511) · [第 13 条 · 禁止](行为规范001.lean#L515) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 15 条 · 擅自行为限制](条文补录1301.lean#L273) · [第 16 条 · 普遍义务](条文补录701.lean#L79) · [17](大同市学校校园和周边环境保护条例.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L519) · [第 19 条 · 并列行为核对](条文补录2301.lean#L264) · [第 20 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L30) · [第 21 条 · 禁止行为](条文补录001.lean#L953) · [第 22 条 · 普遍禁止](条文补录701.lean#L92) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L286) · [24](大同市学校校园和周边环境保护条例.lean#L54) · [第 25 条 · 义务](行为规范001.lean#L523) · [第 26 条 · 义务](行为规范001.lean#L527) · [第 27 条 · 并列义务](条文补录401.lean#L652) · [第 28 条 · 禁止](行为规范001.lean#L531) · [第 29 条 · 禁止行为](条文补录001.lean#L970) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 32 条 · 责令事项核对](条文补录2601.lean#L82) · [33](大同市学校校园和周边环境保护条例.lean#L27) · [第 34 条 · 同版引条前件](条文补录10201.lean#L12) · [第 35 条 · 处分对象及认定核对](条文补录13701.lean#L65) · [第 36 条 · 履职行为行政处分核对](条文补录3401.lean#L26) · [第 37 条 · 条件许可行为](条文补录901.lean#L285) · [第 38 条 · 何时开始施行](条文补录27401.lean#L42) |
| [大同市市政设施管理条例](原文/大同市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 3 条 · 直接适用与事项核对](条文补录14201.lean#L67) · [第 4 条 · 职责分工事项](条文补录801.lean#L251) · [5](大同市市政设施管理条例.lean#L11) · [第 6 条 · 组织活动](条文补录1701.lean#L155) · [7](大同市市政设施管理条例.lean#L55) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 9 条 · 可选办理方式](条文补录3101.lean#L292) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 12 条 · 条件禁止](条文补录401.lean#L665) · [第 13 条 · 条件义务](条文补录401.lean#L678) · [第 14 条 · 办理管理主体](条文补录2201.lean#L272) · [第 15 条 · 办理程度核对](条文补录2501.lean#L156) · [第 16 条 · 并列行为核对](条文补录2301.lean#L278) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L194) · [19](大同市市政设施管理条例.lean#L65) · [第 20 条 · 禁止行为](条文补录001.lean#L986) · [第 21 条 · 禁止行为](条文补录001.lean#L1008) · [第 22 条 · 事前手续条件分支](条文补录3501.lean#L41) · [第 23 条 · 分句条件禁止](条文补录601.lean#L404) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 25 条 · 分项义务](条文补录301.lean#L255) · [第 26 条 · 办理程度核对](条文补录2501.lean#L169) · [27](大同市市政设施管理条例.lean#L28) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L417) · [第 29 条 · 条件义务](条文补录401.lean#L691) · [第 30 条 · 及时办理](条文补录1201.lean#L286) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L430) · [第 32 条 · 标准规范核对](条文补录1401.lean#L130) · [第 33 条 · 普遍禁止](条文补录701.lean#L105) · [第 34 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 35 条 · 鼓励事项](条文补录1501.lean#L124) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 37 条 · 义务](行为规范001.lean#L538) · [第 38 条 · 期限余量](数值规则.lean#L265) · [第 39 条 · 分项义务](条文补录301.lean#L275) · [第 40 条 · 分项义务](条文补录301.lean#L297) · [41](大同市市政设施管理条例.lean#L75) · [第 42 条 · 禁止行为](条文补录001.lean#L1026) · [第 43 条 · 义务](行为规范001.lean#L542) · [第 44 条 · 禁止](行为规范001.lean#L546) · [第 45 条 · 并列依据核对](条文补录2301.lean#L292) · [第 46 条 · 责任转致核对](条文补录3301.lean#L124) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 48 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 49 条 · 何时开始施行](条文补录14202.lean#L301) |
| [大同市建筑安全生产监督管理条例](原文/大同市建筑安全生产监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174340b76847cea) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 地域和事项](条文补录301.lean#L317) · [第 3 条 · 方针原则的适用记录](条文补录21101.lean#L50) · [第 4 条 · 直接负责事项](条文补录801.lean#L266) · [5](大同市建筑安全生产监督管理条例.lean#L55) · [第 6 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L57) · [第 7 条 · 指定事件之前的办理记录](条文补录13601.lean#L58) · [第 8 条 · 分句条件禁止](条文补录601.lean#L443) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L102) · [第 10 条 · 期限余量](数值规则.lean#L278) · [第 11 条 · 并列行为核对](条文补录2301.lean#L306) · [第 12 条 · 义务](行为规范001.lean#L553) · [第 13 条 · 义务](行为规范001.lean#L557) · [第 14 条 · 义务](行为规范001.lean#L561) · [15](大同市建筑安全生产监督管理条例.lean#L67) · [16](大同市建筑安全生产监督管理条例.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L565) · [第 18 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L66) · [第 19 条 · 义务与禁止](条文补录601.lean#L456) · [第 20 条 · 登记备案要求](条文补录2401.lean#L154) · [第 21 条 · 禁止](行为规范001.lean#L569) · [22](大同市建筑安全生产监督管理条例.lean#L79) · [第 23 条 · 明示依据与义务适用事项](条文补录25501.lean#L25) · [24](大同市建筑安全生产监督管理条例.lean#L92) · [第 25 条 · 办理管理主体](条文补录2201.lean#L285) · [第 26 条 · 条件下的义务与禁止](条文补录601.lean#L469) · [第 27 条 · 禁止行为与对象同案核对](条文补录7601.lean#L188) · [第 28 条 · 义务与禁止](条文补录601.lean#L482) · [第 29 条 · 分句条件禁止](条文补录601.lean#L495) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 31 条 · 义务](行为规范001.lean#L573) · [第 32 条 · 分句条件义务](条文补录601.lean#L508) · [第 33 条 · 条件下的义务与禁止](条文补录601.lean#L521) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L286) · [37](大同市建筑安全生产监督管理条例.lean#L28) · [第 38 条 · 何时开始施行](条文补录14202.lean#L315) |
| [大同市建筑节能条例](原文/大同市建筑节能条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446) | 40 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域和事项](条文补录301.lean#L334) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 5 条 · 直接负责事项](条文补录801.lean#L281) · [第 6 条 · 义务](行为规范001.lean#L580) · [第 7 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 9 条 · 阶段义务](条文补录501.lean#L340) · [第 10 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 12 条 · 标准规范核对](条文补录1401.lean#L143) · [13](大同市建筑节能条例.lean#L11) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 15 条 · 单独分句中的禁止行为](条文补录16401.lean#L83) · [第 16 条 · 分句条件义务](条文补录601.lean#L534) · [第 17 条 · 义务](行为规范001.lean#L584) · [第 18 条 · 登记备案要求](条文补录2401.lean#L167) · [第 19 条 · 义务](行为规范001.lean#L588) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 21 条 · 阶段义务](条文补录501.lean#L353) · [第 22 条 · 义务](行为规范001.lean#L592) · [第 23 条 · 数量下限](条文补录101.lean#L526) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L547) · [第 25 条 · 分项义务](条文补录301.lean#L350) · [第 26 条 · 会同办理](条文补录1201.lean#L299) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [28](大同市建筑节能条例.lean#L29) · [第 29 条 · 单类引用要求核对](条文补录5201.lean#L117) · [第 30 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L33) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 32 条 · 引导职责核对](条文补录2801.lean#L143) · [第 33 条 · 单类引用要求核对](条文补录5201.lean#L132) · [第 34 条 · 任一情形](条文补录001.lean#L1046) · [第 35 条 · 依法办理主体核对](条文补录5501.lean#L54) · [第 36 条 · 罚款区间](数值规则.lean#L292) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 38 条 · 鼓励事项](条文补录1501.lean#L138) · [第 39 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 40 条 · 何时开始施行](条文补录14202.lean#L332) |
| [大同市御河流域生态保护条例](原文/大同市御河流域生态保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9437077281f) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 本地术语明示范围的正向核对](条文补录27301.lean#L12) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L124) · [第 4 条 · 并列原则核对](条文补录1401.lean#L156) · [第 5 条 · 并列五项任务](条文补录1101.lean#L65) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 7 条 · 义务](行为规范001.lean#L599) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 10 条 · 多项原则分项复核](条文补录5901.lean#L56) · [11](大同市御河流域生态保护条例.lean#L55) · [第 12 条 · 层级履行核对](条文补录4701.lean#L73) · [第 13 条 · 并列四项任务](条文补录1101.lean#L78) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 15 条 · 禁止行为](条文补录001.lean#L1069) · [第 16 条 · 并列行为核对](条文补录2301.lean#L320) · [第 17 条 · 办理程度核对](条文补录2501.lean#L182) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L207) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L312) · [20](大同市御河流域生态保护条例.lean#L11) · [21](大同市御河流域生态保护条例.lean#L27) · [第 22 条 · 条件义务](条文补录401.lean#L704) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 24 条 · 组织开展活动](条文补录1701.lean#L168) · [第 25 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 26 条 · 明示途径核对](条文补录2701.lean#L220) · [第 27 条 · 协调关系核对](条文补录2701.lean#L233) · [第 28 条 · 义务](行为规范001.lean#L603) · [第 29 条 · 罚款区间](数值规则.lean#L305) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 31 条 · 何时开始施行](条文补录14202.lean#L346) |
| [大同市户外广告管理规定](原文/大同市户外广告管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433f01a2f7c66) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L41) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L181) · [第 4 条 · 单独分句中的履行义务](条文补录16401.lean#L101) · [第 5 条 · 直接负责事项](条文补录801.lean#L296) · [第 6 条 · 制定文件](条文补录1601.lean#L233) · [第 7 条 · 任一情形](条文补录001.lean#L1086) · [第 8 条 · 组织实施主体](条文补录2201.lean#L298) · [第 9 条 · 义务接收对象核对](条文补录2901.lean#L110) · [第 10 条 · 期限余量](数值规则.lean#L320) · [第 11 条 · 条件义务](条文补录401.lean#L717) · [第 12 条 · 条件义务](条文补录401.lean#L730) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 14 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 15 条 · 明示记载内容核对](条文补录3001.lean#L181) · [第 16 条 · 擅自行为限制](条文补录1301.lean#L338) · [第 17 条 · 日数余量](条文补录001.lean#L1106) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L378) · [第 19 条 · 禁止](行为规范001.lean#L610) · [20](大同市户外广告管理规定.lean#L11) · [第 21 条 · 日数余量](条文补录001.lean#L1119) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 24 条 · 机构身份与权利行使记录](条文补录13401.lean#L28) · [第 25 条 · 义务](行为规范001.lean#L614) · [第 26 条 · 罚款区间](条文补录001.lean#L1132) · [27](大同市户外广告管理规定.lean#L26) · [第 28 条 · 任一情形](条文补录001.lean#L1149) · [第 29 条 · 何时开始施行](条文补录14202.lean#L360) |
| [大同市散装水泥和预拌混凝土管理条例](原文/大同市散装水泥和预拌混凝土管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288da0da4408) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L56) · [第 3 条 · 义务](行为规范001.lean#L621) · [第 4 条 · 直接负责事项](条文补录801.lean#L311) · [第 5 条 · 直接负责事项](条文补录801.lean#L326) · [第 6 条 · 层级履行核对](条文补录4701.lean#L88) · [第 7 条 · 义务](行为规范001.lean#L625) · [第 8 条 · 行动与明示依据核对](条文补录2501.lean#L195) · [第 9 条 · 并列行为核对](条文补录2301.lean#L334) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L246) · [第 11 条 · 鼓励事项](条文补录1501.lean#L152) · [第 12 条 · 义务](行为规范001.lean#L629) · [第 13 条 · 两类引用要求核对](条文补录5201.lean#L147) · [第 14 条 · 标准规范核对](条文补录1401.lean#L169) · [第 15 条 · 义务](行为规范001.lean#L633) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 17 条 · 阶段义务](条文补录501.lean#L366) · [第 18 条 · 并列行为核对](条文补录2301.lean#L348) · [第 19 条 · 明示办理依据核对](条文补录6301.lean#L58) · [第 20 条 · 按明文援引核对办理](条文补录9401.lean#L107) · [第 21 条 · 条件义务](条文补录401.lean#L743) · [第 22 条 · 罚款区间](数值规则.lean#L333) · [第 23 条 · 罚款上限](条文补录101.lean#L537) · [24](大同市散装水泥和预拌混凝土管理条例.lean#L11) · [25](大同市散装水泥和预拌混凝土管理条例.lean#L33) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 27 条 · 何时开始施行](条文补录14202.lean#L377) |
| [大同市文明行为条例](原文/大同市文明行为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768e7c24b31daf) | 31 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L120) · [第 2 条 · 地域和事项](条文补录301.lean#L369) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L118) · [6](大同市文明行为条例.lean#L11) · [第 7 条 · 按引导语核对前两项义务](条文补录16301.lean#L181) · [第 8 条 · 首项核对办理要求](条文补录17501.lean#L138) · [第 9 条 · 逐项履行和适用性核对](条文补录7901.lean#L28) · [第 10 条 · 逐项履行和适用性核对](条文补录7901.lean#L47) · [第 11 条 · 逐项履行和适用性核对](条文补录7901.lean#L66) · [第 12 条 · 按项核对政策支持](条文补录9301.lean#L114) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 14 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 15 条 · 并列两项任务](条文补录1101.lean#L91) · [第 16 条 · 鼓励事项](条文补录1501.lean#L166) · [第 17 条 · 指定主体实际经办的核对](条文补录13901.lean#L214) · [第 18 条 · 并列义务](条文补录401.lean#L756) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L285) · [第 20 条 · 义务](行为规范001.lean#L83) · [第 21 条 · 依法履行事项核对](条文补录5501.lean#L68) · [第 22 条 · 义务](行为规范001.lean#L87) · [第 23 条 · 将字限定与同案行为核对](条文补录8101.lean#L71) · [第 24 条 · 义务](行为规范001.lean#L91) · [第 25 条 · 义务](行为规范001.lean#L95) · [第 26 条 · 办理程度核对](条文补录2501.lean#L208) · [27](大同市文明行为条例.lean#L25) · [第 28 条 · 责任转致核对](条文补录3301.lean#L138) · [第 29 条 · 法律法规转致](条文补录1001.lean#L338) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 31 条 · 何时开始施行](条文补录14202.lean#L391) |
| [大同市文瀛湖保护条例](原文/大同市文瀛湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016947cb37221cb8) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 3 条 · 两类引用要求核对](条文补录5201.lean#L162) · [第 4 条 · 义务](行为规范001.lean#L640) · [第 5 条 · 直接负责事项](条文补录801.lean#L341) · [第 6 条 · 义务](行为规范001.lean#L644) · [7](大同市文瀛湖保护条例.lean#L11) · [第 8 条 · 及时办理](条文补录1201.lean#L325) · [第 9 条 · 周期办理](条文补录1201.lean#L338) · [第 10 条 · 并列禁止记录核对](条文补录10101.lean#L32) · [第 11 条 · 未办手续禁止分支](条文补录3501.lean#L55) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L390) · [14](大同市文瀛湖保护条例.lean#L28) · [第 15 条 · 并列四项任务](条文补录1101.lean#L104) · [第 16 条 · 禁止行为](条文补录001.lean#L1165) · [第 17 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 18 条 · 义务](行为规范001.lean#L648) · [第 19 条 · 并列行为核对](条文补录2301.lean#L362) · [第 20 条 · 罚款区间](数值规则.lean#L346) · [第 21 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 23 条 · 何时开始施行](条文补录001.lean#L1187) |
| [大同市旅游条例](原文/大同市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 地域和事项](条文补录301.lean#L385) · [第 3 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 4 条 · 加强工作](条文补录1701.lean#L181) · [第 5 条 · 直接负责事项](条文补录801.lean#L356) · [第 6 条 · 义务](行为规范001.lean#L655) · [第 7 条 · 义务](行为规范001.lean#L659) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 9 条 · 并列两项任务](条文补录1101.lean#L117) · [第 10 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 12 条 · 鼓励事项](条文补录1501.lean#L180) · [第 13 条 · 并列两项任务](条文补录1101.lean#L130) · [第 14 条 · 逐项权利行使核对](条文补录7901.lean#L85) · [第 15 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 16 条 · 分项义务](条文补录301.lean#L401) · [第 17 条 · 条件义务](条文补录401.lean#L769) · [第 18 条 · 义务](行为规范001.lean#L663) · [第 19 条 · 同案两步履行核对](条文补录6001.lean#L190) · [20](大同市旅游条例.lean#L11) · [21](大同市旅游条例.lean#L28) · [第 22 条 · 并列行为核对](条文补录2301.lean#L376) · [第 23 条 · 同案履行及禁止核对](条文补录6001.lean#L205) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 28 条 · 公示公开要求](条文补录2401.lean#L180) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L560) · [第 31 条 · 并列时效核对](条文补录2301.lean#L390) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 33 条 · 规定要求核对](条文补录1401.lean#L182) · [第 34 条 · 并列原则核对](条文补录1401.lean#L195) · [第 35 条 · 层级履行核对](条文补录4701.lean#L103) · [第 36 条 · 加强工作力度核对](条文补录2801.lean#L156) · [第 37 条 · 建立与健全事项](条文补录1601.lean#L298) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 39 条 · 行动与明示依据核对](条文补录2501.lean#L221) · [第 40 条 · 两项政策用词核对](条文补录6401.lean#L48) · [第 41 条 · 行动与明示依据核对](条文补录2501.lean#L234) · [第 42 条 · 并列五项任务](条文补录1101.lean#L143) · [第 43 条 · 工作日数余量](条文补录001.lean#L1200) · [第 44 条 · 义务](行为规范001.lean#L667) · [第 45 条 · 条件许可行为](条文补录901.lean#L298) · [第 46 条 · 立即办理](条文补录1201.lean#L351) · [第 47 条 · 及时办理](条文补录1201.lean#L364) · [第 48 条 · 法律行政法规转致](条文补录1001.lean#L377) · [第 49 条 · 罚款区间](数值规则.lean#L363) · [第 50 条 · 追责前提及认定核对](条文补录13701.lean#L83) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 52 条 · 何时开始施行](条文补录14202.lean#L405) |
| [大同市智慧城市促进条例](原文/大同市智慧城市促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 地域和事项](条文补录301.lean#L423) · [第 3 条 · 并列原则核对](条文补录1401.lean#L208) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L311) · [第 5 条 · 并列行为核对](条文补录2301.lean#L404) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L247) · [第 7 条 · 组织活动](条文补录1701.lean#L194) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 9 条 · 周期办理](条文补录1201.lean#L377) · [第 10 条 · 层级履行核对](条文补录4701.lean#L118) · [第 11 条 · 层级履行核对](条文补录4701.lean#L133) · [第 12 条 · 层级履行核对](条文补录4701.lean#L148) · [第 13 条 · 层级履行核对](条文补录4701.lean#L163) · [第 14 条 · 明示途径核对](条文补录2701.lean#L246) · [第 15 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 16 条 · 分句条件义务](条文补录601.lean#L573) · [17](大同市智慧城市促进条例.lean#L11) · [第 18 条 · 并列四项任务](条文补录1101.lean#L156) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 20 条 · 推进职责核对](条文补录2801.lean#L169) · [第 21 条 · 层级履行核对](条文补录4701.lean#L178) · [第 22 条 · 层级履行核对](条文补录4701.lean#L193) · [第 23 条 · 层级履行核对](条文补录4701.lean#L208) · [第 24 条 · 结合情形核对](条文补录2701.lean#L259) · [第 25 条 · 并列五项任务](条文补录1101.lean#L169) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 27 条 · 并列三项任务](条文补录1101.lean#L182) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L337) · [第 29 条 · 并列六项任务](条文补录1101.lean#L195) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 31 条 · 层级履行核对](条文补录4701.lean#L223) · [第 32 条 · 并列三项任务](条文补录1101.lean#L208) · [第 33 条 · 支持职责核对](条文补录2801.lean#L182) · [第 34 条 · 义务](行为规范001.lean#L102) · [第 35 条 · 并列四项任务](条文补录1101.lean#L221) · [36](大同市智慧城市促进条例.lean#L26) · [第 37 条 · 鼓励职责核对](条文补录2801.lean#L195) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L350) · [第 39 条 · 明示途径核对](条文补录2701.lean#L272) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 41 条 · 纳入或列入事项](条文补录1601.lean#L363) · [第 42 条 · 层级履行核对](条文补录4701.lean#L238) · [第 43 条 · 责任转致核对](条文补录3301.lean#L152) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L403) · [第 45 条 · 何时开始施行](条文补录14202.lean#L419) |
| [大同市机动车排气污染防治条例](原文/大同市机动车排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744dadbff10c2d) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L138) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 4 条 · 直接负责事项](条文补录801.lean#L371) · [第 5 条 · 义务](行为规范001.lean#L674) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 7 条 · 普遍禁止](条文补录701.lean#L131) · [第 8 条 · 并列行为核对](条文补录2301.lean#L418) · [第 9 条 · 擅自行为限制](条文补录1301.lean#L494) · [10](大同市机动车排气污染防治条例.lean#L11) · [第 11 条 · 日数余量](条文补录001.lean#L1214) · [第 12 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 13 条 · 标准规范核对](条文补录1401.lean#L221) · [第 14 条 · 同句分段核对禁止与禁止](条文补录14804.lean#L12) · [第 15 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L114) · [第 16 条 · 逐项履行和适用性核对](条文补录7901.lean#L105) · [17](大同市机动车排气污染防治条例.lean#L27) · [第 18 条 · 罚款区间](数值规则.lean#L377) · [第 19 条 · 罚款区间](条文补录001.lean#L1227) · [第 20 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 21 条 · 罚款区间](条文补录001.lean#L1240) · [第 22 条 · 罚款区间](条文补录001.lean#L1253) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 24 条 · 何时开始施行](条文补录14202.lean#L433) |
| [大同市村务公开条例](原文/大同市村务公开条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201744799ab360453) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 4 条 · 并列原则分项复核](条文补录5901.lean#L86) · [第 5 条 · 加强工作](条文补录1701.lean#L207) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L376) · [第 7 条 · 数量下限](条文补录101.lean#L548) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [9](大同市村务公开条例.lean#L11) · [第 10 条 · 列举前两项分别核对](条文补录6101.lean#L198) · [第 11 条 · 分句条件义务](条文补录601.lean#L586) · [第 12 条 · 义务](行为规范001.lean#L681) · [第 13 条 · 日数余量](条文补录001.lean#L1266) · [14](大同市村务公开条例.lean#L32) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 16 条 · 行使条件与完整事项](条文补录2101.lean#L142) · [第 17 条 · 可选组织及规划](条文补录3101.lean#L306) · [第 18 条 · 期限余量](数值规则.lean#L390) · [第 19 条 · 责令事项及前提核对](条文补录13701.lean#L101) · [第 20 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 21 条 · 何时开始施行](条文补录18101.lean#L31) |
| [大同市村民讨论决定重大事项条例](原文/大同市村民讨论决定重大事项条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280674f34827) | 16 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 同案履行及禁止核对](条文补录6001.lean#L220) · [第 3 条 · 可选行为记录](条文补录9901.lean#L107) · [第 4 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 5 条 · 分期最低次数核对](条文补录5701.lean#L25) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L394) · [7](大同市村民讨论决定重大事项条例.lean#L11) · [第 8 条 · 可选行为记录](条文补录9901.lean#L126) · [第 9 条 · 比例下限](条文补录101.lean#L568) · [第 10 条 · 过半数](条文补录101.lean#L581) · [第 11 条 · 义务](行为规范001.lean#L109) · [12](大同市村民讨论决定重大事项条例.lean#L32) · [第 13 条 · 权利行使逐份记录核对](条文补录9101.lean#L138) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 15 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L54) · [第 16 条 · 何时开始施行](条文补录14202.lean#L447) |
| [大同市档案条例](原文/大同市档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b680a006bf8) | 32 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L138) · [第 2 条 · 地域和事项](条文补录301.lean#L439) · [第 3 条 · 加强工作](条文补录1701.lean#L220) · [第 4 条 · 机构身份与职责记录](条文补录13401.lean#L46) · [第 5 条 · 村居委员会职责](条文补录701.lean#L144) · [第 6 条 · 并列三项任务](条文补录1101.lean#L234) · [第 7 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 8 条 · 单类引用要求核对](条文补录5201.lean#L177) · [9](大同市档案条例.lean#L11) · [10](大同市档案条例.lean#L26) · [第 11 条 · 可选办理方式](条文补录3101.lean#L320) · [第 12 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 13 条 · 与字限定与同案行为核对](条文补录8101.lean#L86) · [第 14 条 · 并列三项任务](条文补录1101.lean#L247) · [第 15 条 · 条件义务](条文补录401.lean#L782) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 17 条 · 普遍禁止](条文补录701.lean#L157) · [第 18 条 · 单类引用要求核对](条文补录5201.lean#L192) · [19](大同市档案条例.lean#L44) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 21 条 · 办理程度核对](条文补录2501.lean#L260) · [第 22 条 · 地方治理明确措施的记录](条文补录21101.lean#L69) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 24 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 26 条 · 并列义务](条文补录401.lean#L795) · [第 27 条 · 鼓励与支持事项](条文补录1501.lean#L194) · [28](大同市档案条例.lean#L62) · [第 29 条 · 依指定依据办理](条文补录1201.lean#L390) · [第 30 条 · 责任转致核对](条文补录3301.lean#L166) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 32 条 · 何时开始施行](条文补录14202.lean#L461) |
| [大同市殡葬管理办法](原文/大同市殡葬管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ea7321ddd) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 直接负责事项](条文补录801.lean#L386) · [第 3 条 · 单独分句中的禁止行为](条文补录16401.lean#L119) · [第 4 条 · 并列义务](条文补录401.lean#L808) · [第 5 条 · 按明文援引核对办理](条文补录9401.lean#L126) · [第 6 条 · 前件合读与禁止行为](条文补录15301.lean#L263) · [7](大同市殡葬管理办法.lean#L11) · [第 8 条 · 批准或同意等前提](条文补录501.lean#L379) · [9](大同市殡葬管理办法.lean#L26) · [第 10 条 · 普遍禁止](条文补录701.lean#L170) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 12 条 · 条件禁止](条文补录401.lean#L821) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 14 条 · 罚款上限](条文补录101.lean#L594) · [第 15 条 · 罚款区间](数值规则.lean#L404) · [第 16 条 · 依法办理主体核对](条文补录5501.lean#L82) · [第 17 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 18 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 19 条 · 条件许可行为](条文补录901.lean#L311) · [第 20 条 · 办理管理主体](条文补录2201.lean#L311) · [第 21 条 · 何时开始施行](条文补录14202.lean#L475) |
| [大同市气象设施和探测环境保护条例](原文/大同市气象设施和探测环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744db9de220c69) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 2 条 · 地域和事项](条文补录301.lean#L455) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L101) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L389) · [第 5 条 · 直接负责事项](条文补录801.lean#L401) · [第 6 条 · 组织及个人监督权核对](条文补录4001.lean#L41) · [第 7 条 · 义务](行为规范001.lean#L688) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 9 条 · 办理程度核对](条文补录2501.lean#L273) · [第 10 条 · 条件禁止](条文补录401.lean#L834) · [第 11 条 · 并列义务](条文补录401.lean#L847) · [12](大同市气象设施和探测环境保护条例.lean#L11) · [第 13 条 · 分项禁止](条文补录301.lean#L471) · [第 14 条 · 分项禁止](条文补录301.lean#L491) · [第 15 条 · 标准规范核对](条文补录1401.lean#L234) · [第 16 条 · 办理程度核对](条文补录2501.lean#L286) · [第 17 条 · 纳入或列入事项](条文补录1601.lean#L402) · [第 18 条 · 义务](行为规范001.lean#L692) · [第 19 条 · 根据实际情况办理](条文补录1801.lean#L103) · [第 20 条 · 立即办理](条文补录1201.lean#L403) · [第 21 条 · 批准或同意等前提](条文补录501.lean#L392) · [第 22 条 · 数量下限](条文补录101.lean#L615) · [第 23 条 · 组织活动](条文补录1701.lean#L233) · [第 24 条 · 列举行为择一核对](条文补录4201.lean#L67) · [第 25 条 · 罚款区间](条文补录001.lean#L1280) · [第 26 条 · 罚款区间](数值规则.lean#L422) · [第 27 条 · 何时开始施行](条文补录14202.lean#L492) |
| [大同市水土保持条例](原文/大同市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171634a53d33499) | 26 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 地域和事项](条文补录301.lean#L511) · [3](大同市水土保持条例.lean#L11) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L415) · [第 5 条 · 直接负责事项](条文补录801.lean#L416) · [6](大同市水土保持条例.lean#L39) · [第 7 条 · 根据实际情况办理](条文补录1801.lean#L116) · [第 8 条 · 协调关系核对](条文补录2701.lean#L285) · [第 9 条 · 报告报送要求](条文补录2401.lean#L193) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 12 条 · 条件义务](条文补录401.lean#L860) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 14 条 · 依指定依据办理](条文补录1201.lean#L416) · [第 15 条 · 办理程度核对](条文补录2501.lean#L299) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 17 条 · 同案两步履行核对](条文补录6001.lean#L235) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L180) · [第 20 条 · 加强工作](条文补录1701.lean#L246) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L599) · [第 22 条 · 倍数罚款](条文补录101.lean#L628) · [第 23 条 · 罚款区间](数值规则.lean#L436) · [第 24 条 · 罚款区间](条文补录001.lean#L1294) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 26 条 · 何时开始施行](条文补录14202.lean#L506) |
| [大同市水污染防治条例](原文/大同市水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 地域和事项](条文补录301.lean#L527) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L183) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L208) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L612) · [第 8 条 · 加强工作](条文补录1701.lean#L259) · [9](大同市水污染防治条例.lean#L11) · [第 10 条 · 书面方式](条文补录1201.lean#L429) · [第 11 条 · 义务](行为规范001.lean#L116) · [第 12 条 · 根据实际情况办理](条文补录1801.lean#L142) · [第 13 条 · 制定编制主体](条文补录2201.lean#L324) · [第 14 条 · 条件义务](条文补录401.lean#L873) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [第 16 条 · 制定文件](条文补录1601.lean#L428) · [第 17 条 · 立即办理](条文补录1201.lean#L442) · [第 18 条 · 同案两步履行核对](条文补录6001.lean#L250) · [第 19 条 · 分句条件义务](条文补录601.lean#L625) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L441) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 22 条 · 特定区域内外与界线核定](条文补录31601.lean#L26) · [第 23 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 24 条 · 并列两项任务](条文补录1101.lean#L260) · [第 25 条 · 分句条件禁止](条文补录601.lean#L638) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 27 条 · 根据实际情况办理](条文补录1801.lean#L155) · [第 28 条 · 并列两项任务](条文补录1101.lean#L273) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 30 条 · 义务](行为规范001.lean#L120) · [31](大同市水污染防治条例.lean#L26) · [第 32 条 · 并列行为核对](条文补录2301.lean#L432) · [第 33 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L32) · [第 34 条 · 两项禁止](条文补录601.lean#L651) · [第 35 条 · 鼓励事项](条文补录1501.lean#L222) · [第 36 条 · 责任转致核对](条文补录3301.lean#L180) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 38 条 · 何时开始施行](条文补录14202.lean#L520) |
| [大同市水资源管理条例](原文/大同市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818beaa195018beac93682017e) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 地域和事项](条文补录301.lean#L543) · [第 3 条 · 并列原则核对](条文补录1401.lean#L247) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L454) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L196) · [第 6 条 · 加强工作](条文补录1701.lean#L272) · [第 7 条 · 并列主体义务核对](条文补录5401.lean#L39) · [第 8 条 · 统筹职责核对](条文补录2801.lean#L208) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L298) · [第 10 条 · 会同职责核对](条文补录2801.lean#L221) · [第 11 条 · 并列三项任务](条文补录1101.lean#L286) · [第 12 条 · 制定文件](条文补录1601.lean#L467) · [第 13 条 · 适应关系核对](条文补录2701.lean#L311) · [第 14 条 · 制定文件](条文补录1601.lean#L480) · [第 15 条 · 符合要求核对](条文补录3801.lean#L152) · [第 16 条 · 会同办理义务核对](条文补录4401.lean#L28) · [17](大同市水资源管理条例.lean#L11) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L664) · [第 19 条 · 任一情形](条文补录001.lean#L1310) · [第 20 条 · 义务与禁止](条文补录601.lean#L677) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 22 条 · 任一情形](条文补录001.lean#L1329) · [第 23 条 · 两项禁止](条文补录601.lean#L690) · [第 24 条 · 责任转致核对](条文补录3301.lean#L194) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 26 条 · 何时开始施行](条文补录14202.lean#L534) |
| [大同市河道管理条例](原文/大同市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9421a53504d) | 29 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L559) · [第 3 条 · 明列依据与办理记录核对](条文补录7401.lean#L116) · [第 4 条 · 直接负责事项](条文补录801.lean#L431) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L215) · [第 7 条 · 并列主体义务核对](条文补录5401.lean#L53) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 9 条 · 阶段义务](条文补录501.lean#L405) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 12 条 · 未办手续禁止分支](条文补录3501.lean#L69) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L455) · [14](大同市河道管理条例.lean#L11) · [第 15 条 · 首项核对列明范围](条文补录17501.lean#L159) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 17 条 · 制定编制主体](条文补录2201.lean#L337) · [第 18 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L45) · [第 19 条 · 明示办理依据和办理记录](条文补录10901.lean#L80) · [第 20 条 · 行动与明示依据核对](条文补录2501.lean#L312) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L324) · [22](大同市河道管理条例.lean#L35) · [第 23 条 · 责令事项及前提核对](条文补录13701.lean#L119) · [第 24 条 · 罚款区间](条文补录001.lean#L1345) · [第 25 条 · 罚款区间](数值规则.lean#L449) · [第 26 条 · 罚款区间](条文补录001.lean#L1358) · [第 27 条 · 罚款区间](条文补录001.lean#L1378) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 29 条 · 何时开始施行](条文补录14202.lean#L548) |
| [大同市泉域水资源保护条例](原文/大同市泉域水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f6744fcb73e88) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 地域和事项](条文补录301.lean#L575) · [第 3 条 · 并列原则核对](条文补录1401.lean#L260) · [第 4 条 · 加强工作](条文补录1701.lean#L285) · [第 5 条 · 直接负责事项](条文补录801.lean#L446) · [第 6 条 · 义务](行为规范001.lean#L699) · [7](大同市泉域水资源保护条例.lean#L11) · [8](大同市泉域水资源保护条例.lean#L34) · [第 9 条 · 统筹职责核对](条文补录2801.lean#L234) · [第 10 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 11 条 · 擅自行为限制](条文补录1301.lean#L598) · [第 12 条 · 及时办理](条文补录1201.lean#L468) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 14 条 · 制定文件](条文补录1601.lean#L493) · [第 15 条 · 并列两项任务](条文补录1101.lean#L299) · [第 16 条 · 并列两项任务](条文补录1101.lean#L312) · [第 17 条 · 义务](行为规范001.lean#L703) · [第 18 条 · 普遍禁止](条文补录701.lean#L209) · [第 19 条 · 同案履行及禁止核对](条文补录6001.lean#L265) · [第 20 条 · 责任转致核对](条文补录3301.lean#L208) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 22 条 · 何时开始施行](条文补录001.lean#L1395) |
| [大同市海绵城市建设管理条例](原文/大同市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bec30beed6404) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 地域和事项](条文补录301.lean#L591) · [第 3 条 · 原则适用核对](条文补录3801.lean#L166) · [第 4 条 · 直接负责事项](条文补录801.lean#L461) · [第 5 条 · 层级履行核对](条文补录4701.lean#L253) · [第 6 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L72) · [第 7 条 · 会同办理](条文补录1201.lean#L481) · [8](大同市海绵城市建设管理条例.lean#L11) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L506) · [第 10 条 · 条件义务](条文补录401.lean#L886) · [第 11 条 · 义务](行为规范001.lean#L710) · [第 12 条 · 义务和禁令分句分别核对](条文补录10301.lean#L60) · [第 13 条 · 义务](行为规范001.lean#L714) · [第 14 条 · 义务](行为规范001.lean#L718) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [16](大同市海绵城市建设管理条例.lean#L34) · [第 17 条 · 并列行为核对](条文补录2301.lean#L446) · [第 18 条 · 分句条件义务](条文补录601.lean#L703) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L334) · [第 20 条 · 义务](行为规范001.lean#L722) · [第 21 条 · 义务](行为规范001.lean#L726) · [第 22 条 · 首项核对明列禁止](条文补录17501.lean#L180) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L519) · [第 24 条 · 并列两项任务](条文补录1101.lean#L325) · [第 25 条 · 义务](行为规范001.lean#L730) · [第 26 条 · 义务](行为规范001.lean#L734) · [第 27 条 · 并列两项任务](条文补录1101.lean#L338) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L532) · [第 29 条 · 责任转致核对](条文补录3301.lean#L222) · [第 30 条 · 限期指令核对](条文补录2601.lean#L96) · [第 31 条 · 罚款区间](数值规则.lean#L462) · [第 32 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 34 条 · 何时开始施行](条文补录001.lean#L1408) |
| [大同市消防条例](原文/大同市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 并列义务](条文补录401.lean#L899) · [第 4 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 5 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 6 条 · 村居委员会职责](条文补录701.lean#L222) · [第 7 条 · 村居委员会职责](条文补录701.lean#L235) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 9 条 · 开展活动](条文补录1701.lean#L298) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 11 条 · 条件义务](条文补录401.lean#L912) · [第 12 条 · 条件义务](条文补录401.lean#L925) · [第 13 条 · 规定要求核对](条文补录1401.lean#L273) · [第 14 条 · 条件义务](条文补录401.lean#L938) · [15](大同市消防条例.lean#L11) · [第 16 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [第 17 条 · 单独分句中的履行义务](条文补录16401.lean#L137) · [18](大同市消防条例.lean#L60) · [第 19 条 · 普遍禁止](条文补录701.lean#L248) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L611) · [第 21 条 · 首项核对列明范围](条文补录17501.lean#L201) · [第 22 条 · 并列义务](条文补录401.lean#L951) · [第 23 条 · 立即办理](条文补录1201.lean#L494) · [第 24 条 · 条件下的两项禁止](条文补录601.lean#L716) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 26 条 · 分句条件义务](条文补录601.lean#L729) · [第 27 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 28 条 · 义务](行为规范001.lean#L741) · [第 29 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [30](大同市消防条例.lean#L28) · [第 31 条 · 责任转致核对](条文补录3301.lean#L236) · [第 32 条 · 罚款区间](条文补录001.lean#L1421) · [第 33 条 · 罚款区间](条文补录001.lean#L1434) · [第 34 条 · 罚款区间](条文补录001.lean#L1447) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L520) · [36](施行日期.lean#L1) |
| [大同市湿地保护条例](原文/大同市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bec2b37490b8f) | 20 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L608) · [第 3 条 · 并列原则核对](条文补录1401.lean#L286) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L545) · [第 5 条 · 直接负责事项](条文补录801.lean#L476) · [第 6 条 · 鼓励事项](条文补录1501.lean#L236) · [第 7 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 8 条 · 条件义务](条文补录401.lean#L964) · [第 9 条 · 开展活动](条文补录1701.lean#L311) · [10](大同市湿地保护条例.lean#L11) · [第 11 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 12 条 · 禁止行为](条文补录001.lean#L1463) · [第 13 条 · 单独分句中的禁止行为](条文补录16401.lean#L155) · [14](大同市湿地保护条例.lean#L25) · [第 15 条 · 当时履责分支核对](条文补录3701.lean#L194) · [第 16 条 · 数量上限](条文补录101.lean#L644) · [第 17 条 · 层级履行核对](条文补录4701.lean#L268) · [第 18 条 · 责任转致核对](条文补录3301.lean#L250) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L533) · [第 20 条 · 何时开始施行](条文补录001.lean#L1482) |
| [大同市煤炭资源保护办法](原文/大同市煤炭资源保护办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L180) · [第 3 条 · 加强工作力度核对](条文补录2801.lean#L247) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 5 条 · 直接负责事项](条文补录801.lean#L491) · [第 6 条 · 完整引文语境下的选择办理](条文补录17801.lean#L83) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 9 条 · 层级履行核对](条文补录4701.lean#L283) · [第 10 条 · 许可条件与依据](条文补录2101.lean#L155) · [第 11 条 · 行动与明示依据核对](条文补录2501.lean#L325) · [第 12 条 · 条件下的义务与禁止](条文补录601.lean#L742) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [14](大同市煤炭资源保护办法.lean#L11) · [第 15 条 · 前一环节结束后的事项时序](条文补录11201.lean#L102) · [第 16 条 · 义务](行为规范001.lean#L748) · [第 17 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 19 条 · 阶段禁止](条文补录501.lean#L418) · [第 20 条 · 条件义务](条文补录401.lean#L977) · [第 21 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 22 条 · 适用语境与禁止行为](条文补录13801.lean#L62) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L337) · [第 24 条 · 义务](行为规范001.lean#L752) · [25](大同市煤炭资源保护办法.lean#L27) · [第 26 条 · 事前履责分支核对](条文补录3701.lean#L208) · [第 27 条 · 机构定位的正向归入](条文补录21201.lean#L12) · [第 28 条 · 全部条件](条文补录001.lean#L1495) · [第 29 条 · 分项义务](条文补录301.lean#L624) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L396) · [第 31 条 · 条件义务](条文补录401.lean#L990) · [第 32 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 33 条 · 及时办理](条文补录1201.lean#L507) · [第 34 条 · 列举前两项分别核对](条文补录6101.lean#L232) · [第 35 条 · 条件下的两项义务](条文补录601.lean#L755) · [第 36 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L299) · [第 38 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 39 条 · 任一情形](条文补录001.lean#L1512) · [第 40 条 · 组织实施主体](条文补录2201.lean#L350) · [第 41 条 · 组织实施主体](条文补录2201.lean#L363) · [第 42 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [第 43 条 · 适用语境与禁止行为](条文补录13801.lean#L79) · [第 44 条 · 依法办理主体核对](条文补录5501.lean#L96) · [第 45 条 · 罚款区间](数值规则.lean#L477) · [第 46 条 · 处罚条件及认定核对](条文补录13701.lean#L137) · [第 47 条 · 明列经办方与办理记录](条文补录12401.lean#L87) · [第 48 条 · 履职行为行政处分核对](条文补录3401.lean#L40) · [第 49 条 · 何时开始施行](条文补录48102.lean#L14) |
| [大同市燃煤污染防治条例](原文/大同市燃煤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e1b10a0658e) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L596) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L194) · [第 4 条 · 加强工作](条文补录1701.lean#L324) · [第 5 条 · 直接负责事项](条文补录801.lean#L506) · [第 6 条 · 加强工作](条文补录1701.lean#L337) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L338) · [第 8 条 · 层级履行核对](条文补录4701.lean#L298) · [第 9 条 · 义务](行为规范001.lean#L759) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 11 条 · 并列行为核对](条文补录2301.lean#L460) · [第 12 条 · 并列行为核对](条文补录2301.lean#L474) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L637) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 15 条 · 并列两项任务](条文补录1101.lean#L351) · [第 16 条 · 办理程度核对](条文补录2501.lean#L351) · [第 17 条 · 明示途径核对](条文补录2701.lean#L350) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [19](大同市燃煤污染防治条例.lean#L11) · [第 20 条 · 罚款区间](数值规则.lean#L493) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L546) · [第 22 条 · 何时开始施行](条文补录14202.lean#L562) |
| [大同市物业管理条例](原文/大同市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L611) · [第 2 条 · 地域和事项](条文补录301.lean#L643) · [第 3 条 · 鼓励事项](条文补录1501.lean#L250) · [第 4 条 · 直接负责事项](条文补录801.lean#L521) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L663) · [第 6 条 · 明示前提的承办核对](条文补录10601.lean#L46) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 8 条 · 条件义务](条文补录401.lean#L1003) · [第 9 条 · 日数余量](条文补录001.lean#L1527) · [第 10 条 · 清单职责适用](条文补录2001.lean#L55) · [第 11 条 · 期限余量](数值规则.lean#L506) · [第 12 条 · 列举事项的分项归属](条文补录12801.lean#L148) · [第 13 条 · 列举情形之一](条文补录301.lean#L659) · [第 14 条 · 公示公开要求](条文补录2401.lean#L206) · [第 15 条 · 主体许可行为](条文补录901.lean#L324) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 17 条 · 分项义务](条文补录301.lean#L678) · [第 18 条 · 公示公开要求](条文补录2401.lean#L219) · [19](大同市物业管理条例.lean#L11) · [20](大同市物业管理条例.lean#L32) · [第 21 条 · 任一情形](条文补录001.lean#L1542) · [第 22 条 · 责令事项及前提核对](条文补录13701.lean#L155) · [第 23 条 · 周期办理](条文补录1201.lean#L520) · [第 24 条 · 分句条件义务](条文补录601.lean#L768) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 26 条 · 日数余量](条文补录001.lean#L1563) · [第 27 条 · 日数余量](条文补录001.lean#L1577) · [第 28 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L410) · [第 30 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 31 条 · 日数余量](条文补录001.lean#L1591) · [第 32 条 · 逐项权利核对](条文补录4301.lean#L60) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 34 条 · 并列公开核对](条文补录2301.lean#L488) · [第 35 条 · 义务](行为规范001.lean#L766) · [第 36 条 · 按项核对办理要求](条文补录9301.lean#L165) · [第 37 条 · 日数余量](条文补录001.lean#L1616) · [第 38 条 · 日数余量](条文补录001.lean#L1632) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L558) · [第 40 条 · 禁止行为](条文补录001.lean#L1652) · [第 41 条 · 条件义务](条文补录401.lean#L1016) · [第 42 条 · 擅自行为限制](条文补录1301.lean#L676) · [第 43 条 · 禁止](行为规范001.lean#L770) · [第 44 条 · 条件下的两项禁止](条文补录601.lean#L781) · [第 45 条 · 按明文援引核对办理](条文补录9401.lean#L145) · [第 46 条 · 日数余量](条文补录001.lean#L1673) · [第 47 条 · 条件义务](条文补录401.lean#L1029) · [第 48 条 · 按项核对办理规定](条文补录9301.lean#L182) · [第 49 条 · 阶段义务](条文补录501.lean#L431) · [第 50 条 · 条件义务](条文补录401.lean#L1042) · [第 51 条 · 日数余量](条文补录001.lean#L1686) · [第 52 条 · 制定编制主体](条文补录2201.lean#L376) · [第 53 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 54 条 · 阶段义务](条文补录501.lean#L444) · [第 55 条 · 罚款区间](条文补录001.lean#L1701) · [第 56 条 · 罚款区间](条文补录001.lean#L1719) · [第 57 条 · 条件与规范方向核对](条文补录7001.lean#L101) · [第 58 条 · 责令事项核对](条文补录2601.lean#L110) · [第 59 条 · 罚款区间](条文补录001.lean#L1736) · [第 60 条 · 司法机关追究分支](条文补录1001.lean#L559) · [第 61 条 · 何时开始施行](条文补录14202.lean#L576) |
| [大同市生活垃圾分类管理条例](原文/大同市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L626) · [第 2 条 · 决定审批主体](条文补录2201.lean#L389) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L208) · [第 5 条 · 加强工作](条文补录1701.lean#L350) · [第 6 条 · 机构身份与职责记录](条文补录14803.lean#L28) · [第 7 条 · 义务](行为规范001.lean#L777) · [第 8 条 · 并列两项任务](条文补录1101.lean#L364) · [第 9 条 · 周期办理](条文补录1201.lean#L533) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L571) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 12 条 · 及时办理](条文补录1201.lean#L546) · [第 13 条 · 层级履行核对](条文补录4701.lean#L313) · [第 14 条 · 鼓励事项](条文补录1501.lean#L264) · [第 15 条 · 义务](行为规范001.lean#L781) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 17 条 · 禁止](行为规范001.lean#L785) · [第 18 条 · 层级职责核对](条文补录4701.lean#L328) · [第 19 条 · 分项义务](条文补录301.lean#L699) · [第 20 条 · 办理管理主体](条文补录2201.lean#L402) · [第 21 条 · 列举前两项分别核对](条文补录6101.lean#L249) · [第 22 条 · 行动与明示依据核对](条文补录2501.lean#L364) · [第 23 条 · 组织职责核对](条文补录2801.lean#L260) · [第 24 条 · 条件义务](条文补录401.lean#L1055) · [第 25 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 26 条 · 分句条件义务](条文补录601.lean#L794) · [27](大同市生活垃圾分类管理条例.lean#L15) · [第 28 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 29 条 · 分项义务](条文补录301.lean#L722) · [第 30 条 · 会同办理](条文补录1201.lean#L559) · [第 31 条 · 义务](行为规范001.lean#L789) · [第 32 条 · 责任转致核对](条文补录3301.lean#L264) · [第 33 条 · 罚款区间](条文补录001.lean#L1753) · [第 34 条 · 任一情形](条文补录001.lean#L1767) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L572) · [第 36 条 · 按引导语核对前两项的归属](条文补录16301.lean#L266) · [第 37 条 · 何时开始施行](条文补录14202.lean#L590) |
| [大同市电动车管理条例](原文/大同市电动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L641) · [第 2 条 · 列明范围的单向归入](条文补录19401.lean#L78) · [第 3 条 · 地域和事项](条文补录301.lean#L744) · [第 4 条 · 直接负责事项](条文补录801.lean#L536) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L273) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L584) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L597) · [8](大同市电动车管理条例.lean#L11) · [9](大同市电动车管理条例.lean#L27) · [第 10 条 · 登记备案要求](条文补录2401.lean#L232) · [第 11 条 · 明示不符合或违反情形的依据核验](条文补录31301.lean#L9) · [第 12 条 · 禁止行为](条文补录001.lean#L1782) · [第 13 条 · 期限余量](数值规则.lean#L521) · [第 14 条 · 义务](行为规范001.lean#L796) · [第 15 条 · 主语或事项与履行记录](条文补录14801.lean#L30) · [第 16 条 · 两类引用要求核对](条文补录5201.lean#L207) · [第 17 条 · 全部条件](条文补录001.lean#L1800) · [第 18 条 · 主语或事项与履行记录](条文补录14801.lean#L48) · [第 19 条 · 分项义务](条文补录301.lean#L760) · [第 20 条 · 分项禁止](条文补录301.lean#L781) · [第 21 条 · 年满周岁](条文补录101.lean#L656) · [第 22 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L45) · [第 23 条 · 分句条件禁止](条文补录601.lean#L807) · [24](大同市电动车管理条例.lean#L58) · [第 25 条 · 鼓励事项](条文补录1501.lean#L278) · [第 26 条 · 责任转致核对](条文补录3301.lean#L278) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L585) · [第 28 条 · 条件许可行为](条文补录901.lean#L337) · [第 29 条 · 任一情形](条文补录001.lean#L1816) · [第 30 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L101) · [第 31 条 · 任一情形](条文补录001.lean#L1834) · [第 32 条 · 前件合读与选择办理](条文补录15301.lean#L317) · [第 33 条 · 两类引用要求核对](条文补录5201.lean#L222) · [第 34 条 · 何时开始施行](条文补录001.lean#L1851) |
| [大同市电梯安全条例](原文/大同市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L656) · [第 2 条 · 地域和事项](条文补录301.lean#L808) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L261) · [第 4 条 · 直接负责事项](条文补录801.lean#L551) · [第 5 条 · 鼓励事项](条文补录1501.lean#L292) · [第 6 条 · 开展活动](条文补录1701.lean#L363) · [第 7 条 · 义务](行为规范001.lean#L803) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 9 条 · 日数余量](条文补录001.lean#L1864) · [第 10 条 · 条件义务](条文补录401.lean#L1068) · [第 11 条 · 条件许可行为](条文补录901.lean#L350) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [13](大同市电梯安全条例.lean#L11) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L199) · [第 15 条 · 机构定位的正向归入](条文补录21201.lean#L34) · [第 16 条 · 前件和对应事项之事后办理](条文补录19501.lean#L170) · [第 17 条 · 义务](行为规范001.lean#L807) · [第 18 条 · 条件义务](条文补录401.lean#L1081) · [第 19 条 · 分项禁止](条文补录301.lean#L825) · [第 20 条 · 条件禁止](条文补录401.lean#L1094) · [第 21 条 · 数量下限](条文补录101.lean#L672) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L689) · [第 23 条 · 期限余量](数值规则.lean#L534) · [24](大同市电梯安全条例.lean#L31) · [第 25 条 · 工作日数余量](条文补录001.lean#L1878) · [第 26 条 · 义务](行为规范001.lean#L811) · [第 27 条 · 日数余量](条文补录001.lean#L1891) · [第 28 条 · 义务](行为规范001.lean#L815) · [第 29 条 · 列举情形择一核对](条文补录4201.lean#L81) · [第 30 条 · 会同办理](条文补录1201.lean#L572) · [第 31 条 · 阶段义务](条文补录501.lean#L457) · [第 32 条 · 条件义务](条文补录401.lean#L1107) · [第 33 条 · 条件义务](条文补录401.lean#L1120) · [第 34 条 · 义务](行为规范001.lean#L819) · [第 35 条 · 依指定依据办理](条文补录1201.lean#L585) · [第 36 条 · 义务](行为规范001.lean#L823) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L610) · [第 38 条 · 义务](行为规范001.lean#L827) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 40 条 · 罚款区间](条文补录001.lean#L1904) · [第 41 条 · 罚款区间](条文补录001.lean#L1922) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L598) · [第 43 条 · 何时开始施行](条文补录14202.lean#L604) |
| [大同市行政执法责任制条例](原文/大同市行政执法责任制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f) | 41 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L156) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 3 条 · 地域和事项](条文补录301.lean#L849) · [第 4 条 · 直接负责事项](条文补录801.lean#L566) · [第 5 条 · 两类引用要求核对](条文补录5201.lean#L237) · [6](大同市行政执法责任制条例.lean#L63) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L231) · [第 8 条 · 公告发布主体](条文补录2201.lean#L415) · [第 9 条 · 义务](行为规范001.lean#L834) · [第 10 条 · 义务](行为规范001.lean#L838) · [第 11 条 · 义务](行为规范001.lean#L842) · [第 12 条 · 法律法规转致](条文补录1001.lean#L611) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L623) · [第 14 条 · 义务](行为规范001.lean#L846) · [第 15 条 · 层级履行核对](条文补录4701.lean#L343) · [第 16 条 · 义务](行为规范001.lean#L850) · [第 17 条 · 法律法规转致](条文补录1001.lean#L624) · [第 18 条 · 义务](行为规范001.lean#L854) · [第 19 条 · 义务](行为规范001.lean#L858) · [第 20 条 · 义务](行为规范001.lean#L862) · [第 21 条 · 普遍禁止](条文补录701.lean#L274) · [第 22 条 · 禁止行为](条文补录001.lean#L1938) · [第 23 条 · 禁止行为](条文补录001.lean#L1953) · [第 24 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L216) · [第 25 条 · 两项禁止](条文补录601.lean#L820) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [第 27 条 · 任一情形](条文补录001.lean#L1976) · [第 28 条 · 日数余量](条文补录001.lean#L1994) · [29](大同市行政执法责任制条例.lean#L11) · [第 30 条 · 事项发生阶段核对](条文补录7001.lean#L116) · [第 31 条 · 阶段义务](条文补录501.lean#L470) · [32](大同市行政执法责任制条例.lean#L34) · [第 33 条 · 条件义务](条文补录401.lean#L1133) · [第 34 条 · 相邻行为分别核对权利与义务](条文补录17701.lean#L48) · [第 35 条 · 指定主体实际经办的核对](条文补录13901.lean#L248) · [第 36 条 · 按项核对办理规定](条文补录9301.lean#L199) · [第 37 条 · 按引导语核对前两项的归属](条文补录16301.lean#L283) · [第 38 条 · 期限余量](数值规则.lean#L547) · [第 39 条 · 可选办理方式](条文补录3101.lean#L348) · [第 40 条 · 义务](行为规范001.lean#L866) · [第 41 条 · 何时开始施行](条文补录14202.lean#L618) |
| [大同市预防和制止家庭暴力条例](原文/大同市预防和制止家庭暴力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281872db5928) | 29 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L47) · [第 2 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 3 条 · 地域和事项](条文补录301.lean#L865) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L702) · [5](大同市预防和制止家庭暴力条例.lean#L57) · [6](大同市预防和制止家庭暴力条例.lean#L67) · [第 7 条 · 义务](行为规范001.lean#L127) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L636) · [第 9 条 · 整句前提与履行义务](条文补录27101.lean#L11) · [第 10 条 · 首项明确行为的履行义务](条文补录18401.lean#L113) · [11](大同市预防和制止家庭暴力条例.lean#L78) · [第 12 条 · 同案履行及禁止核对](条文补录6001.lean#L280) · [第 13 条 · 分句条件义务](条文补录601.lean#L833) · [14](大同市预防和制止家庭暴力条例.lean#L88) · [第 15 条 · 刑事责任分支](条文补录1001.lean#L637) · [第 16 条 · 并列分句核对义务与义务](条文补录16501.lean#L12) · [第 17 条 · 行动合法性核对](条文补录2501.lean#L377) · [第 18 条 · 义务](行为规范001.lean#L131) · [第 19 条 · 义务](行为规范001.lean#L135) · [第 20 条 · 办理程度核对](条文补录2501.lean#L390) · [第 21 条 · 条件义务](条文补录401.lean#L1146) · [第 22 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [23](大同市预防和制止家庭暴力条例.lean#L11) · [第 24 条 · 条件义务](条文补录401.lean#L1159) · [25](大同市预防和制止家庭暴力条例.lean#L26) · [第 26 条 · 义务](行为规范001.lean#L139) · [第 27 条 · 条件或办理时点对应的完整前件与应办分支](条文补录17401.lean#L62) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L650) · [第 29 条 · 何时开始施行](条文补录14401.lean#L14) |
| [大同市餐厨废弃物管理条例](原文/大同市餐厨废弃物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817321d5560173460037981837) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L671) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 3 条 · 地域和事项](条文补录301.lean#L881) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 5 条 · 直接负责事项](条文补录801.lean#L581) · [第 6 条 · 义务](行为规范001.lean#L873) · [第 7 条 · 义务](行为规范001.lean#L877) · [第 8 条 · 规定要求核对](条文补录1401.lean#L299) · [9](大同市餐厨废弃物管理条例.lean#L11) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 11 条 · 期限余量](数值规则.lean#L560) · [第 12 条 · 分项义务](条文补录301.lean#L897) · [第 13 条 · 禁止行为](条文补录001.lean#L2009) · [14](大同市餐厨废弃物管理条例.lean#L28) · [第 15 条 · 并列义务](条文补录401.lean#L1172) · [第 16 条 · 分项义务](条文补录301.lean#L917) · [第 17 条 · 义务和禁令分句分别核对](条文补录10301.lean#L76) · [第 18 条 · 义务](行为规范001.lean#L881) · [第 19 条 · 按引导语核对前两项义务](条文补录16301.lean#L300) · [第 20 条 · 提前量](条文补录101.lean#L693) · [第 21 条 · 义务](行为规范001.lean#L885) · [第 22 条 · 义务](行为规范001.lean#L889) · [第 23 条 · 并列义务](条文补录401.lean#L1185) · [第 24 条 · 任一情形](条文补录001.lean#L2026) · [第 25 条 · 罚款区间](条文补录001.lean#L2042) · [第 26 条 · 罚款区间](条文补录001.lean#L2059) · [第 27 条 · 罚款区间](条文补录001.lean#L2072) · [第 28 条 · 处罚条件及认定核对](条文补录13701.lean#L173) · [第 29 条 · 何时开始施行](条文补录14202.lean#L632) |
| [大同市饮用水水源保护条例](原文/大同市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744ca81c4f0a77) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L686) · [第 2 条 · 地域和事项](条文补录301.lean#L938) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L649) · [第 4 条 · 职责分工事项](条文补录801.lean#L596) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 6 条 · 层级履行核对](条文补录4701.lean#L358) · [第 7 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 8 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 9 条 · 分项义务](条文补录301.lean#L954) · [第 10 条 · 分项义务](条文补录301.lean#L972) · [第 11 条 · 层级履行核对](条文补录4701.lean#L373) · [第 12 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [第 13 条 · 分项义务](条文补录301.lean#L990) · [第 14 条 · 分项义务](条文补录301.lean#L1011) · [第 15 条 · 分项义务](条文补录301.lean#L1035) · [第 16 条 · 任一情形](条文补录001.lean#L2090) · [第 17 条 · 对字限定与同案行为核对](条文补录8101.lean#L101) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L412) · [第 19 条 · 明示办理依据核对](条文补录6301.lean#L74) · [20](大同市饮用水水源保护条例.lean#L11) · [第 21 条 · 义务](行为规范001.lean#L896) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L846) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L859) · [24](大同市饮用水水源保护条例.lean#L25) · [第 25 条 · 列举行为择一核对](条文补录4201.lean#L95) · [第 26 条 · 罚款区间](数值规则.lean#L573) · [第 27 条 · 罚款区间](条文补录001.lean#L2108) · [第 28 条 · 罚款区间](条文补录001.lean#L2121) · [第 29 条 · 罚款区间](条文补录001.lean#L2143) · [第 30 条 · 何时开始施行](条文补录14202.lean#L646) |
| [大同火山群保护条例](原文/大同火山群保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181791b839c017968b38732595c) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L701) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 4 条 · 健全或完善事项](条文补录1601.lean#L662) · [第 5 条 · 直接负责事项](条文补录801.lean#L611) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L266) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L715) · [第 8 条 · 并列主体义务核对](条文补录5401.lean#L67) · [9](大同火山群保护条例.lean#L56) · [第 10 条 · 普遍禁止](条文补录701.lean#L287) · [11](大同火山群保护条例.lean#L11) · [12](大同火山群保护条例.lean#L29) · [第 13 条 · 规划方案核对](条文补录1401.lean#L312) · [第 14 条 · 及时办理](条文补录1201.lean#L598) · [第 15 条 · 事前手续条件分支](条文补录3501.lean#L83) · [第 16 条 · 责任转致核对](条文补录3301.lean#L292) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L663) · [第 18 条 · 何时开始施行](条文补录001.lean#L2160) |
| [恒山风景名胜区保护条例](原文/恒山风景名胜区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L716) · [第 2 条 · 范围含有明示项目](条文补录21201.lean#L56) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L146) · [第 5 条 · 直接负责事项](条文补录801.lean#L626) · [第 6 条 · 分项义务](条文补录301.lean#L1055) · [第 7 条 · 规划方案核对](条文补录1401.lean#L325) · [第 8 条 · 规划方案核对](条文补录1401.lean#L338) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L428) · [第 10 条 · 条件义务](条文补录401.lean#L1198) · [11](恒山风景名胜区保护条例.lean#L11) · [第 12 条 · 条件与规范方向核对](条文补录7001.lean#L131) · [第 13 条 · 明示办理依据和办理记录](条文补录10901.lean#L97) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 15 条 · 建立与健全事项](条文补录1601.lean#L675) · [第 16 条 · 义务和禁令分句分别核对](条文补录10301.lean#L92) · [第 17 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 18 条 · 原列首项的适用要件与按项核对明列禁止](条文补录21901.lean#L12) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L728) · [20](恒山风景名胜区保护条例.lean#L26) · [第 21 条 · 条件义务](条文补录401.lean#L1211) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L286) · [第 23 条 · 按明文援引核对办理](条文补录9401.lean#L164) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L688) · [第 25 条 · 义务](行为规范001.lean#L903) · [第 26 条 · 义务](行为规范001.lean#L907) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 28 条 · 义务](行为规范001.lean#L911) · [第 29 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L347) · [第 31 条 · 分句条件义务](条文补录601.lean#L872) · [第 32 条 · 明示同意或批准门槛核对](条文补录6901.lean#L10) · [第 33 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 34 条 · 罚款区间](数值规则.lean#L586) · [第 35 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L45) · [第 36 条 · 处理依据转引核对](条文补录13701.lean#L191) · [第 37 条 · 何时开始施行](条文补录14202.lean#L660) |
| [大同古城保护条例](原文/大同古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401768e51dc020f35) | 待核 | [原文第 93 行](原文/大同古城保护条例.md?plain=1#L93) · [节选 · 行为要求](条文节选.lean#L8) |
| [大同市桑干河流域生态修复与保护条例](原文/大同市桑干河流域生态修复与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b500188289a460d1ef4) | 待核 | [原文第 26 行](原文/大同市桑干河流域生态修复与保护条例.md?plain=1#L26) · [节选 · 适用范围](条文节选.lean#L33) |
| [大同市长城保护条例](原文/大同市长城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701852d3aea997199) | 待核 | [原文第 36 行](原文/大同市长城保护条例.md?plain=1#L36) · [节选 · 适用范围](条文节选.lean#L53) |
