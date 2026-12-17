# 石嘴山市地方性法规

[返回宁夏回族自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 14 件**　共归档 14 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 467 / 467 个可计条号，其中 454 条涉及具体规则，另有 13 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [石嘴山市人民代表大会及其常务委员会立法程序规定](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf)

按索引 2025-06-03 公布版本，2025-06-03 施行。

> 第三十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议后向社会公布法规草案及其起草、修改的说明等，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 34 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](石嘴山市人民代表大会及其常务委员会立法程序规定.lean#L13)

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

### [石嘴山市停车管理条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d47cc763fd)

索引公布日 2025-11-24，施行日 2026-01-01。

> 第二条　本市行政区域内停车设施的规划、建设、使用以及停车管理与服务活动适用本条例。
> 法律、法规对公共交通、道路客货运输、危险化学品运输等专用车辆的停车管理另有规定的，从其规定。

[第 2 条 · 属地适用及专用车辆例外 · 查看 Lean 形式化](石嘴山市停车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 属地适用及专用车辆例外。本市停车设施和管理服务活动适用条例，另有专用车辆规定时从其规定。 -/
def parkingScopeRule (inCity activity specialRules : Bool) : Bool := inCity && activity && !specialRules
theorem parkingScope (l a : Bool) : parkingScopeRule l a true = false := by simp [parkingScopeRule]
example : parkingScopeRule true true false = true := by decide
example : parkingScopeRule true true true = false := by decide
```

</details>

> 第十七条　住宅小区现有停车泊位不能满足业主停车需求的，在不影响道路通行、消防安全、应急救援且不侵占绿地的前提下，按照物业管理相关法律法规的规定，经业主共同决定，可以统筹利用共有的道路、场地设置停车泊位。

[第 17 条 · 共有场地停车泊位决定程序 · 查看 Lean 形式化](石嘴山市停车管理条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共有场地停车泊位决定程序。泊位不足、满足法定前提且经业主共同决定时，可以使用共有道路场地增设。 -/
def sharedParkingRule (shortage statutoryConditions ownersDecision : Bool) : Bool := shortage && statutoryConditions && ownersDecision
theorem sharedParking (s c : Bool) : sharedParkingRule s c false = false := by simp [sharedParkingRule]
example : sharedParkingRule true true true = true := by decide
example : sharedParkingRule true true false = false := by decide
```

</details>

> 第三十二条　国家机关、社会团体以及其他公益、公用企业事业单位面向社会公众开放的停车设施不得收费，确需收费的，报经所在地人民政府批准同意后，实行政府定价管理。

[第 32 条 · 公益单位公众停车收费审批 · 查看 Lean 形式化](石嘴山市停车管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公益单位公众停车收费审批。确需收费且获所在地人民政府批准时实行政府定价。 -/
def publicParkingPriceRule (necessary governmentApproved : Bool) : Bool := necessary && governmentApproved
theorem publicParkingPrice (n : Bool) : publicParkingPriceRule n false = false := by simp [publicParkingPriceRule]
example : publicParkingPriceRule true true = true := by decide
example : publicParkingPriceRule true false = false := by decide
```

</details>

> 第三十七条　违反本条例规定，机动车驾驶人停车或者临时停车，妨碍其他车辆、行人通行的，由公安机关交通管理部门责令其立即驶离；拒不驶离或者机动车驾驶人不在现场的，可以将其车辆拖离停放地，并及时告知当事人停放地点，处一百元罚款。

[第 37 条 · 妨碍通行停车的驶离命令 · 查看 Lean 形式化](石嘴山市停车管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 妨碍通行停车的驶离命令。停车或者临时停车妨碍其他车辆或行人通行时，责令立即驶离。 -/
def leaveImmediatelyRule (parked temporaryParked obstructs : Bool) : Bool := (parked || temporaryParked) && obstructs
theorem leaveImmediately (p t : Bool) : leaveImmediatelyRule p t false = false := by simp [leaveImmediatelyRule]
example : leaveImmediatelyRule false true true = true := by decide
example : leaveImmediatelyRule true false false = false := by decide
```

</details>

### [石嘴山市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a28a1b573be)

索引公布日 2020-08-03，施行日 2020-10-01。

> 第二条　本市行政区域内养犬、犬只经营以及相关管理活动，适用本条例。
> 军用、警用、救援、导盲等特种犬只和特定用途犬只的管理不适用本条例。

[第 2 条 · 地域及活动范围 · 查看 Lean 形式化](石嘴山市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域及活动范围。本市养犬、犬只经营及相关管理适用条例，特种和特定用途犬只管理除外。 -/
def dogScopeRule (inCity coveredActivity exemptUse : Bool) : Bool := inCity && coveredActivity && !exemptUse
theorem dogScope (l a : Bool) : dogScopeRule l a true = false := by simp [dogScopeRule]
example : dogScopeRule true true false = true := by decide
example : dogScopeRule true true true = false := by decide
```

</details>

> 第三条　养犬管理遵循政府监管、养犬人自律、基层组织参与、社会公众监督相结合的原则。

[第 3 条 · 管理原则 · 查看 Lean 形式化](石嘴山市养犬管理条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则。检验政府监管、养犬人自律、基层参与及公众监督四要素。 -/
def dogGovernanceRule (government owner community publicOversight : Bool) : Bool := government && owner && community && publicOversight
theorem dogGovernance (g o c : Bool) : dogGovernanceRule g o c false = false := by simp [dogGovernanceRule]
example : dogGovernanceRule true true true true = true := by decide
example : dogGovernanceRule true true true false = false := by decide
```

</details>

> 第四条　市、县（区）人民政府应当建立由公安、城市管理、农业农村、市场监管、卫生健康、司法行政、综合执法监督等部门组成的养犬管理工作协调机制，组织协调本辖区内的养犬管理工作。
> 公安机关是养犬管理工作的主管部门，负责养犬登记，处置狂犬，查处因犬只伤人、犬吠扰民等违法行为。
> 城市管理部门负责流动售犬，违规携犬外出、进入公共场所等影响市容环境卫生行为，处置流浪犬。
> 农业农村部门负责犬类免疫管理、疫病防治及犬类易传染性疾病预防知识的宣传。
> 市场监督管理部门负责犬类经营活动的监督管理。
> 卫生健康部门负责规范医疗机构狂犬病门诊建设，人用狂犬病疫苗接种及犬伤患者诊治，人患狂犬病疫情的监测，狂犬病应急处置防治知识宣传。
> 其他相关部门依照各自职责做好养犬管理工作。
> 乡镇人民政府、街道办事处应当按照职责配合做好养犬管理工作，开展依法养犬、文明养犬、狂犬病防治知识的宣传教育。

[第 4 条 · 经营活动的监督管理分工 · 查看 Lean 形式化](石嘴山市养犬管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营活动的监督管理分工。犬只经营监督交由市场监督管理部门。 -/
def marketDivisionRule (commercialActivity registrationOnly : Bool) : Bool := commercialActivity && !registrationOnly
theorem marketDivision (c : Bool) : marketDivisionRule c true = false := by simp [marketDivisionRule]
example : marketDivisionRule true false = true := by decide
example : marketDivisionRule true true = false := by decide
```

</details>

> 第六条　任何单位和个人有权对违法养犬行为进行劝阻,对举报、投诉，相关管理部门应当及时处理，并为举报（投诉）人保密。

[第 6 条 · 投诉及举报处理 · 查看 Lean 形式化](石嘴山市养犬管理条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉及举报处理。有关部门对投诉和举报均负及时处理及保密义务。 -/
def confidentialHandlingRule (complaint report : Bool) : Bool := complaint || report
theorem confidentialHandling : confidentialHandlingRule true false = true := by simp [confidentialHandlingRule]
example : confidentialHandlingRule false true = true := by decide
example : confidentialHandlingRule false false = false := by decide
```

</details>

> 第七条　实行犬只狂犬病强制免疫制度。养犬人应当在犬只犬龄满三个月或者免疫间隔期届满前，在农业农村部门指定的免疫点为犬只接种狂犬病疫苗，取得免疫证明。
> 禁止转让、伪造或者变造犬只狂犬病免疫证明。\

[第 7 条 · 免疫证明的文件管理 · 查看 Lean 形式化](石嘴山市养犬管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 免疫证明的文件管理。免疫证明不得转让、伪造或变造。 -/
def certificateMisuseRule (transferred forged altered : Bool) : Bool := transferred || forged || altered
theorem certificateMisuse (f a : Bool) : certificateMisuseRule true f a = true := by simp [certificateMisuseRule]
example : certificateMisuseRule false false true = true := by decide
example : certificateMisuseRule false false false = false := by decide
```

</details>

> 第十条　单位和个人不得饲养烈性犬或者其他禁养犬，治安重点保护单位除外。
> 烈性犬和其他禁养犬的名录，由公安机关会同农业农村部门确定，向社会公布。

[第 10 条 · 禁养犬名录制定程序 · 查看 Lean 形式化](石嘴山市养犬管理条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁养犬名录制定程序。名录由公安机关会同农业农村部门确定并向社会公布。 -/
def restrictedListRule (police agriculture published : Bool) : Bool := police && agriculture && published
theorem restrictedList (p a : Bool) : restrictedListRule p a false = false := by simp [restrictedListRule]
example : restrictedListRule true true true = true := by decide
example : restrictedListRule true true false = false := by decide
```

</details>

> 第十六条　养犬人应当承担犬只狂犬病免疫接种、电子标识植入、无害化处理等相关服务费用。
> 3.  养犬行为规范

[第 16 条 · 养犬服务费用承担 · 查看 Lean 形式化](石嘴山市养犬管理条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬服务费用承担。相关服务费用由养犬人承担。 -/
def ownerServiceFeeRule (isOwner coveredFee : Bool) : Bool := isOwner && coveredFee
theorem ownerServiceFee (f : Bool) : ownerServiceFeeRule false f = false := by simp [ownerServiceFeeRule]
example : ownerServiceFeeRule true true = true := by decide
example : ownerServiceFeeRule false true = false := by decide
```

</details>

> 第二十一条　犬只死亡的，养犬人应当按照动物防疫相关规定无害化处置犬只尸体。
> 4.  犬只收容与领养

[第 21 条 · 犬只死亡后的主体责任 · 查看 Lean 形式化](石嘴山市养犬管理条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只死亡后的主体责任。犬只死亡时由养犬人依相关规定承担处置义务。 -/
def deadDogDutyRule (isOwner dogDied : Bool) : Bool := isOwner && dogDied
theorem deadDogDuty (o : Bool) : deadDogDutyRule o false = false := by simp [deadDogDutyRule]
example : deadDogDutyRule true true = true := by decide
example : deadDogDutyRule false true = false := by decide
```

</details>

> 第二十四条　从事犬只养殖、交易、服务等相关经营活动的，应当符合法律法规规定的动物防疫条件，依法取得经营许可；如实记录犬只的品种、数量和流向，采取措施防止犬只扰民、保护环境卫生，接受有关部门的监督检查。

[第 24 条 · 经营记录 · 查看 Lean 形式化](石嘴山市养犬管理条例.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营记录。经营活动应如实记录品种、数量及流向。 -/
def dogTradeRecordsRule (breed count destination : Bool) : Bool := breed && count && destination
theorem dogTradeRecords (b c : Bool) : dogTradeRecordsRule b c false = false := by simp [dogTradeRecordsRule]
example : dogTradeRecordsRule true true true = true := by decide
example : dogTradeRecordsRule true true false = false := by decide
```

</details>

> 第二十八条　违反本条例规定，有下列行为之一的，由城市管理部门给予警告，并可处五十元罚款。
> （一）在住宅小区公共区域养犬、设置犬舍的；
> （二）携带犬只出户未拴束牵领，或者牵引带超过一点五米的；
> （三）携带犬只出入住宅楼道或者乘坐电梯，不主动避让他人、不采取安全措施防止犬只伤人的；
> （四）未及时清理犬只粪便的；
> （五）携带犬只进入禁止的公共场所的；
> （六）携带犬只乘坐公共交通工具的。

[第 28 条 · 城市管理机关给予警告的两项情形 · 查看 Lean 形式化](石嘴山市养犬管理条例.lean#L113)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市管理机关给予警告的两项情形。未及时清理犬只粪便或携犬乘坐公共交通工具时给予警告。 -/
def dogWarningRule (wasteUncollected publicTransport : Bool) : Bool := wasteUncollected || publicTransport
theorem dogWarning : dogWarningRule false true = true := by simp [dogWarningRule]
example : dogWarningRule true false = true := by decide
example : dogWarningRule false false = false := by decide
```

</details>

> 第三十二条　违反本条例规定，一年内累计受到两次以上行政处罚的，由公安机关没收犬只，注销养犬登记，五年内不予办理养犬登记。

[第 32 条 · 重复处罚后的登记处理 · 查看 Lean 形式化](石嘴山市养犬管理条例.lean#L129)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重复处罚后的登记处理。以一年内违反本条例受行政处罚的次数和经核实的限制期已过整年数为输入。两次以上触发注销登记及五年内不予登记，未判断没收行为。 -/
def repeatDogSanctionsRule (annualCount : Nat) : Bool := decide (2 ≤ annualCount)

def dogReRegistrationBlocked (annualCount yearsElapsed : Nat) : Bool :=
  repeatDogSanctionsRule annualCount && decide (yearsElapsed < 5)

theorem repeatDogSanctions : repeatDogSanctionsRule 2 = true := rfl
example : dogReRegistrationBlocked 2 4 = true := rfl
example : dogReRegistrationBlocked 2 5 = false := rfl
example : dogReRegistrationBlocked 1 0 = false := rfl
```

</details>

### [石嘴山市城市餐厨垃圾管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016652e4379402de)

索引公布日 2018-09-18，施行日 2019-01-01。

> 第五条　市、县（区）城市管理主管部门应当接受受理单位和个人对违反本条例规定行为的投诉和举报，并为投诉人或举报人保密。

[第 5 条 · 投诉举报受理 · 查看 Lean 形式化](石嘴山市城市餐厨垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报受理。市、县（区）城市管理主管部门应受理违反条例行为的投诉举报并为投诉举报人保密。 -/
def art5Requirements (accepted : Bool) (identityProtected : Bool) : Bool :=
  accepted && identityProtected
theorem complaintHandlingIncludesConfidentiality (accepted : Bool) (identityProtected : Bool) (h : art5Requirements accepted identityProtected = true) :
    identityProtected = true := by
  cases identityProtected <;> simp_all [art5Requirements]
example : art5Requirements true true = true := by decide
example : art5Requirements true false = false := by decide
```

</details>

> 第十一条　餐厨垃圾处置单位应当遵守下列规定：
> （一）按照国家相关规定和技术标准处置餐厨垃圾，对不能进行资源化利用的餐厨垃圾应当进行无害化处理；
> （二）依照国家和自治区环境保护的有关规定，采取有效措施防止污染环境，并达到排放标准；
> （三）适用微生物菌剂处理餐厨垃圾的，应当符合国家有关规定并采取相应的安全控制措施；
> （四）实现资源化再利用生产的产品应当符合相关质量标准要求；
> （五）按照要求进行环境影响检测，定期对餐厨垃圾处置设施的性能和环保指标进行检测、评价，并向县（区）城市管理主管部门及环境保护主管部门报告检测、评价结果；
> （六）建立餐厨垃圾处置台账制度，定期向县（区）城市管理主管部门报送餐厨垃圾处置的来源、数量、去向资料；
> （七）制定餐厨垃圾处置突发事件应急预案，并向所在县（区）城市管理主管部门报送备案；
> （八）设施设备停产、检修需要中断作业的，应当提前十五日书面向所在县（区）城市管理主管部门报告；
> （九）不得拒绝收运单位交付的餐厨垃圾；
> （十）不得将收运的餐厨垃圾未经处理，直接填埋、或者提供养殖企业和个人；
> （十一）按照规定设立安全机构，配备安全管理人员，执行安全管理制度；
> （十二）法律、法规规定的其他行为。

[第 11 条 · 处置作业中断报告（第八项） · 查看 Lean 形式化](石嘴山市城市餐厨垃圾管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处置作业中断报告（第八项）。因设施设备停产或检修需要中断作业，应提前至少十五日书面报告所在县（区）城市管理主管部门。 -/
def art11InterruptionReport (daysAhead : Nat) (written localDepartment : Bool) : Bool :=
  decide (15 ≤ daysAhead) && written && localDepartment
theorem fourteenDaysInsufficientForInterruption :
    art11InterruptionReport 14 true true = false := by decide
example : art11InterruptionReport 15 true true = true := by decide
example : art11InterruptionReport 15 false true = false := by decide
```

</details>

> 第二十五条　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定;构成犯罪的，依法追究刑事责任。

[第 25 条 · 处罚规定衔接和刑事责任 · 查看 Lean 形式化](石嘴山市城市餐厨垃圾管理条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚规定衔接和刑事责任。对违反条例行为已有法定处罚规定的从其规定，构成犯罪则依法追究刑事责任。 -/
def art25Consequences (otherPenalty crime : Bool) : Bool × Bool :=
  (otherPenalty, crime)
theorem crimeTriggersCriminalLiability (otherPenalty : Bool) :
    (art25Consequences otherPenalty true).2 = true := rfl
example : art25Consequences true false = (true, false) := by decide
example : (art25Consequences false false).2 = false := by decide
```

</details>

### [石嘴山市工业企业大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8425e2687)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第三条　工业企业大气污染防治坚持统筹规划、源头防控、分类管理、社会共治，强化多污染物控制协同、区域治理协同，加强全过程监督管理，实现减污降碳协同增效，改善生态环境质量，保障公众健康。

[第 3 条 · 工业企业大气污染防治原则 · 查看 Lean 形式化](石嘴山市工业企业大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工业企业大气污染防治原则。统筹规划、源头防控、分类管理、社会共治。 -/
def art3Requirements (planning : Bool) (sourceControl : Bool) (classifiedManagement : Bool) (publicGovernance : Bool) : Bool :=
  planning && sourceControl && classifiedManagement && publicGovernance
theorem planningPrinciplesIncludePublicGovernance (planning : Bool) (sourceControl : Bool) (classifiedManagement : Bool) (publicGovernance : Bool) (h : art3Requirements planning sourceControl classifiedManagement publicGovernance = true) :
    publicGovernance = true := by
  cases publicGovernance <;> simp_all [art3Requirements]
example : art3Requirements true true true true = true := by decide
example : art3Requirements true true true false = false := by decide
```

</details>

> 第九条　排放工业废气或者纳入固定污染源排污许可分类管理名录所列有毒有害大气污染物的工业企业，实行大气污染物排污许可管理制度，依法申请并取得排污许可证；依照规定设置大气污染物排放口和标志，严格按照大气污染物排放标准和主要污染物排放总量控制指标排放大气污染物。

[第 9 条 · 排污许可适用范围 · 查看 Lean 形式化](石嘴山市工业企业大气污染防治条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 排污许可适用范围。工业企业排放工业废气或名录所列有毒有害大气污染物时纳入许可管理。 -/
def art9PermitRequired (industrialExhaust listedPollutants : Bool) : Bool :=
  industrialExhaust || listedPollutants
theorem industrialExhaustTriggersPermit (listedPollutants : Bool) :
    art9PermitRequired true listedPollutants = true := rfl
example : art9PermitRequired false true = true := by decide
example : art9PermitRequired false false = false := by decide
```

</details>

### [石嘴山市工业固体废物污染环境防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f9f88326a1)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第二条　本条例适用于本市行政区域内工业固体废物污染环境的防治及其监督管理。
> 放射性工业固体废物、工业危险废物污染环境的防治不适用本条例。
> 法律、法规对工业固体废物污染环境的防治另有规定的，从其规定。

[第 2 条 · 适用及例外 · 查看 Lean 形式化](石嘴山市工业固体废物污染环境防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用及例外。本市工业固体废物污染防治及监督管理适用条例，排除所列两类废物及另有法律法规规定的情形。 -/
def industrialWasteScopeRule (inCity covered excluded superseded : Bool) : Bool := inCity && covered && !excluded && !superseded
theorem industrialWasteScope (l c e : Bool) : industrialWasteScopeRule l c e true = false := by simp [industrialWasteScopeRule]
example : industrialWasteScopeRule true true false false = true := by decide
example : industrialWasteScopeRule true true true false = false := by decide
```

</details>

> 第五条　产生、收集、贮存、运输、利用、处置工业固体废物的单位和个人，应当采取措施防止或者减少工业固体废物对环境的污染，对所造成的环境污染和生态损害依法承担责任。

[第 5 条 · 污染和生态损害责任 · 查看 Lean 形式化](石嘴山市工业固体废物污染环境防治条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 污染和生态损害责任。有关单位和个人对造成的环境污染或生态损害依法承担责任。 -/
def wasteLiabilityRule (coveredActor pollution ecologicalDamage : Bool) : Bool := coveredActor && (pollution || ecologicalDamage)
theorem wasteLiability : wasteLiabilityRule true false true = true := by simp [wasteLiabilityRule]
example : wasteLiabilityRule true true false = true := by decide
example : wasteLiabilityRule true false false = false := by decide
```

</details>

> 第十八条　产生、收集、贮存、运输、利用、处置工业固体废物的单位应当将工业固体废物突发环境事件的防范措施纳入应急预案，开展应急演练，提升应急处置能力。

[第 18 条 · 应急预案及演练义务 · 查看 Lean 形式化](石嘴山市工业固体废物污染环境防治条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急预案及演练义务。所列单位应将突发环境事件防范措施纳入预案并开展演练。 -/
def wasteEmergencyPlanRule (preventionInPlan drillsHeld : Bool) : Bool := preventionInPlan && drillsHeld
theorem wasteEmergencyPlan (p : Bool) : wasteEmergencyPlanRule p false = false := by simp [wasteEmergencyPlanRule]
example : wasteEmergencyPlanRule true true = true := by decide
example : wasteEmergencyPlanRule true false = false := by decide
```

</details>

> 第三十二条　在工业固体废物污染防治监督管理中，滥用职权、玩忽职守、徇私舞弊的，依法给予处分，构成犯罪的，依法追究刑事责任。

[第 32 条 · 监督管理人员处分 · 查看 Lean 形式化](石嘴山市工业固体废物污染环境防治条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督管理人员处分。在监督管理中滥用职权、玩忽职守或徇私舞弊，依法给予处分。 -/
def wasteOfficialDisciplineRule (abuse negligence favoritism : Bool) : Bool := abuse || negligence || favoritism
theorem wasteOfficialDiscipline : wasteOfficialDisciplineRule false true false = true := by simp [wasteOfficialDisciplineRule]
example : wasteOfficialDisciplineRule true false false = true := by decide
example : wasteOfficialDisciplineRule false false false = false := by decide
```

</details>

### [石嘴山市工业遗产保护与利用条例](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ef79cc7e13)

索引公布日 2023-09-27，施行日 2024-01-01。

> 第十三条　工业遗产核心物项损毁且无法修复，已不具备工业遗产条件的，从工业遗产名录中移除；原工业遗产所有权人及有关方面不得继续使用工业遗产相关字样及标识。

[第 13 条 · 工业遗产除名和标识停用 · 查看 Lean 形式化](石嘴山市工业遗产保护与利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工业遗产除名和标识停用。核心物项损毁、无法修复且已不具备工业遗产条件时除名，原所有权人及有关方面不得继续使用相关字样或标识。 -/
def art13Delisting (damaged irreparable disqualified : Bool) : Bool :=
  damaged && irreparable && disqualified
def art13LabelDiscontinuation (damaged irreparable disqualified : Bool) : Bool :=
  art13Delisting damaged irreparable disqualified
theorem delistingTriggersLabelDiscontinuation (damaged irreparable disqualified : Bool)
    (h : art13Delisting damaged irreparable disqualified = true) :
    art13LabelDiscontinuation damaged irreparable disqualified = true := h
example : art13LabelDiscontinuation true true true = true := by decide
example : art13LabelDiscontinuation true false true = false := by decide
```

</details>

### [石嘴山市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第三十四条　户外广告设置人应当履行下列义务：
> （一）保持户外广告内容健康，外形完好整洁。对破损、脱色、字体残缺、灯光或屏幕显示不完整的，及时维护；
> （二）保持户外广告和门头店牌安全牢固，定期进行安全检查，承担安全责任；
> （三）遇恶劣天气预警时，及时采取安全防范措施；
> （四）出现安全隐患的，立即予以修复或者拆除，并采取措施防止安全事故发生。

[第 34 条 · 第一项所列户外广告外观及显示缺损 · 查看 Lean 形式化](石嘴山市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项所列户外广告外观及显示缺损。户外广告出现破损、脱色、字体残缺、灯光显示不完整或屏幕显示不完整时，设置人应及时维护。 -/
def timelyMaintenanceRequired (damaged faded incompleteText incompleteLighting
    incompleteScreen : Bool) : Bool :=
  damaged || faded || incompleteText || incompleteLighting || incompleteScreen

theorem screenDefectRequiresMaintenance :
    timelyMaintenanceRequired false false false false true = true := by
  rfl

example : timelyMaintenanceRequired false true false false false = true := by rfl
example : timelyMaintenanceRequired false false false false false = false := by rfl
```

</details>

> 第四十九条　违反本条例规定，个人有第四十四条第（一）、第（二）项规定行为之一的，由市容和环境卫生管理部门给予警告，可以并处五元至五十元的罚款；有第（四）、第（六）项规定行为之一的，责令限期改正，给予警告，可以并处五十元至五百元罚款。

[第 49 条 · 个人实施第四十四条指定行为时的警告、限期改正和可选罚款 · 查看 Lean 形式化](石嘴山市市容和环境卫生管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 个人实施第四十四条指定行为时的警告、限期改正和可选罚款。按第四十四条第（一）、（二）项或第（四）、（六）项的归属，核对警告、限期改正以及选择并处罚款时的含端点金额区间。 -/
def optionalFineWithin (lower upper : Nat) (fine : Option Nat) : Bool :=
  match fine with
  | none => true
  | some amount => decide (lower ≤ amount ∧ amount ≤ upper)

def individualEnforcementMeetsRequirements (item : Nat) (warning correction : Bool)
    (fine : Option Nat) : Bool :=
  match item with
  | 1 | 2 => warning && optionalFineWithin 5 50 fine
  | 4 | 6 => warning && correction && optionalFineWithin 50 500 fine
  | _ => false

theorem higherTierRequiresCorrection (item : Nat) (fine : Option Nat) :
    (item = 4 ∨ item = 6) →
      individualEnforcementMeetsRequirements item true false fine = false := by
  rintro (rfl | rfl) <;> rfl

example : individualEnforcementMeetsRequirements 2 true false (some 5) = true := by
  decide
example : individualEnforcementMeetsRequirements 4 true true (some 500) = true := by
  decide
example : individualEnforcementMeetsRequirements 6 true true none = true := by
  decide
example : individualEnforcementMeetsRequirements 1 true false (some 51) = false := by
  decide
example : individualEnforcementMeetsRequirements 4 true true (some 49) = false := by
  decide
```

</details>

### [石嘴山市湿地保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101940725430e25f3)

索引公布日 2024-11-29，施行日 2025-01-01。

> 第一条　为了加强湿地保护，维护湿地生态功能及生物多样性，促进湿地资源可持续利用，根据《中华人民共和国湿地保护法》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](石嘴山市湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。以条例列举的三个目的检验完整性。 -/
def wetlandPurposesRule (protection ecology sustainable : Bool) : Bool := protection && ecology && sustainable
theorem wetlandPurposes (p e : Bool) : wetlandPurposesRule p e false = false := by simp [wetlandPurposesRule]
example : wetlandPurposesRule true true true = true := by decide
example : wetlandPurposesRule true true false = false := by decide
```

</details>

> 第十四条　市、县（区）人民政府对破碎化严重或者功能退化的自然湿地进行综合整治和修复，经科学论证，对具备恢复条件的湿地，因地制宜采取措施恢复湿地生态功能。

[第 14 条 · 自然湿地修复程序 · 查看 Lean 形式化](石嘴山市湿地保护条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自然湿地修复程序。科学论证确认具备恢复条件后，对严重破碎化或功能退化的自然湿地采取恢复措施。 -/
def wetlandRestorationRule (fragmented degraded assessed recoverable : Bool) : Bool := (fragmented || degraded) && assessed && recoverable
theorem wetlandRestoration : wetlandRestorationRule false false true true = false := by simp [wetlandRestorationRule]
example : wetlandRestorationRule true false true true = true := by decide
example : wetlandRestorationRule true false false true = false := by decide
```

</details>

> 第十五条　湿地修复应当按照批准的湿地保护规划、湿地修复方案实施，符合国家和自治区有关湿地保护的标准和技术规范，维持湿地区域生物多样性及湿地生态系统结构与功能的完整性，不得破坏或者影响野生动物栖息环境、破坏自然景观和地质遗址等。

[第 15 条 · 修复方案审批 · 查看 Lean 形式化](石嘴山市湿地保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 修复方案审批。湿地修复须按批准的规划和修复方案实施。 -/
def approvedRestorationRule (plan proposal : Bool) : Bool := plan && proposal
theorem approvedRestoration (p : Bool) : approvedRestorationRule p false = false := by simp [approvedRestorationRule]
example : approvedRestorationRule true true = true := by decide
example : approvedRestorationRule true false = false := by decide
```

</details>

### [石嘴山市物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827)

索引公布日 2021-09-26，施行日 2021-11-01。

> 第九条　建立健全人民调解、行业调解、行政调解、司法调解构成的多元纠纷解决机制，化解物业管理纠纷。

[第 9 条 · 物业管理纠纷化解机制 · 查看 Lean 形式化](石嘴山市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业管理纠纷化解机制。多元机制由人民调解、行业调解、行政调解、司法调解构成。 -/
def art9Requirements (peopleMediation : Bool) (industryMediation : Bool) (administrativeMediation : Bool) (judicialMediation : Bool) : Bool :=
  peopleMediation && industryMediation && administrativeMediation && judicialMediation
theorem mediationMechanismIncludesJudicialMediation (peopleMediation : Bool) (industryMediation : Bool) (administrativeMediation : Bool) (judicialMediation : Bool) (h : art9Requirements peopleMediation industryMediation administrativeMediation judicialMediation = true) :
    judicialMediation = true := by
  cases judicialMediation <;> simp_all [art9Requirements]
example : art9Requirements true true true true = true := by decide
example : art9Requirements true true true false = false := by decide
```

</details>

> 第十六条　在办理物业承接查验手续时，建设单位应当向前期物业服务人移交下列资料：
> （一）物业管理区域划分资料；
> （二）竣工总平面图，单体建筑、结构、设备的竣工图，配套设施、地下管网工程竣工图等竣工验收资料；
> （三）设施设备的安装、使用和维护保养等技术资料；
> （四）物业质量保修文件和物业使用说明文件；
> （五）业主名册**；
> （六）物业管理必需的其他资料。

[第 16 条 · 承接查验时建设单位移交的资料 · 查看 Lean 形式化](石嘴山市物业管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 承接查验时建设单位移交的资料。向前期物业服务人移交区域划分、竣工验收、设施设备技术资料、保修和使用文件、业主名册及其他必需资料。 -/
def art16Requirements (area : Bool) (completion : Bool) (facility : Bool) (warranty : Bool) (otherNecessary : Bool) (ownerRegister : Bool) : Bool :=
  area && completion && facility && warranty && otherNecessary && ownerRegister
theorem handoverIncludesOwnerRegister (area : Bool) (completion : Bool) (facility : Bool) (warranty : Bool) (otherNecessary : Bool) (ownerRegister : Bool) (h : art16Requirements area completion facility warranty otherNecessary ownerRegister = true) :
    ownerRegister = true := by
  cases ownerRegister <;> simp_all [art16Requirements]
example : art16Requirements true true true true true true = true := by decide
example : art16Requirements true true true true true false = false := by decide
```

</details>

> 第十八条　房屋的所有权人为业主。
> 因买卖、赠与、拆迁补偿、继承、生效的法律文书、合法建造等情形已经合法占有房屋，但尚未依法办理所有权变更登记的，在物业服务管理中享有业主权利，承担业主相应义务。

[第 18 条 · 物业服务管理中的业主权利和义务 · 查看 Lean 形式化](石嘴山市物业管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业服务管理中的业主权利和义务。所有权人为业主。因条文所述情形已合法占有但尚未依法办理所有权变更登记者享有相应权利并承担相应义务。 -/
def art18OwnerTreatment (owns qualifyingBasis lawfulPossession registered : Bool) : Bool :=
  owns || (qualifyingBasis && lawfulPossession && !registered)
theorem qualifyingPossessorHasOwnerTreatment :
    art18OwnerTreatment false true true false = true := by decide
example : art18OwnerTreatment true false false true = true := by decide
example : art18OwnerTreatment false true false false = false := by decide
```

</details>

> 第二十七条　业主大会议事规则，应当约定业主大会的议事方式、表决程序，业主委员会的组成、任期、罢免和递补等内容，不得违反法律法规的强制性规定。

[第 27 条 · 业主大会议事规则 · 查看 Lean 形式化](石嘴山市物业管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主大会议事规则。应约定业主大会的议事方式、表决程序，以及业主委员会组成、任期、罢免和递补等内容，并遵守法律法规的强制性规定。 -/
def art27Requirements (deliberation : Bool) (voting : Bool) (composition : Bool) (term : Bool) (removal : Bool) (replacement : Bool) (mandatoryCompliance : Bool) : Bool :=
  deliberation && voting && composition && term && removal && replacement && mandatoryCompliance
theorem assemblyRulesRequireMandatoryCompliance (deliberation : Bool) (voting : Bool) (composition : Bool) (term : Bool) (removal : Bool) (replacement : Bool) (mandatoryCompliance : Bool) (h : art27Requirements deliberation voting composition term removal replacement mandatoryCompliance = true) :
    mandatoryCompliance = true := by
  cases mandatoryCompliance <;> simp_all [art27Requirements]
example : art27Requirements true true true true true true true = true := by decide
example : art27Requirements true true true true true true false = false := by decide
```

</details>

> 第三十八条　物业服务人应当具有独立法人资格，按照物业服务合同约定履行义务，遵守下列规定：
> （一）提供物业服务符合国家、自治区和本市规定的标准、规范；
> （二）及时向业主、物业使用人告知安全、合理使用物业的注意事项；
> （三）定期听取业主的意见和建议，接受业主监督，改进和完善服务；
> （四）对管理区域内的共用消防设施进行维护管理，提供消防安全防范服务；
> （五）对违法建设、违规出租房屋、私拉电线、占用消防通道等行为进行劝阻、制止，劝阻、制止无效的，及时报告有关行政执法部门；
> （六）发现有安全风险隐患的，及时设置警示标志，采取措施排除隐患或者向有关专业机构报告；
> （七）对业主、物业使用人违反临时管理规约、管理规约的行为进行劝阻、制止，并及时报告业主委员会；
> （八）采取必要的安全保障措施，防止从建筑物中抛掷物品或者从建筑物上坠落的物品造成他人损害等；
> （九）不得泄露业主信息；
> （十）指导业主和物业使用人进行垃圾分类；
> （十一）配合街道办事处、乡（镇）人民政府、行政执法机关和居（村）民委员会做好物业管理相关工作；
> （十二）法律法规规定的其他事项。

[第 38 条 · 物业服务人独立法人资格和合同履行 · 查看 Lean 形式化](石嘴山市物业管理条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业服务人独立法人资格和合同履行。物业服务人应具有独立法人资格，按物业服务合同约定履行义务。 -/
def art38Requirements (independentLegalPerson : Bool) (performedContract : Bool) : Bool :=
  independentLegalPerson && performedContract
theorem providerRequirementsIncludeContractPerformance (independentLegalPerson : Bool) (performedContract : Bool) (h : art38Requirements independentLegalPerson performedContract = true) :
    performedContract = true := by
  cases performedContract <;> simp_all [art38Requirements]
example : art38Requirements true true = true := by decide
example : art38Requirements true false = false := by decide
```

</details>

> 第四十八条　物业管理区域内，不得有下列行为:
> （一）违法修建建筑物、构筑物，或者违规在建筑物、构筑物上悬挂、张贴、涂写、刻画；
> （二）损坏或者擅自变动房屋承重结构、主体结构和房屋外观；
> （三）损坏或者擅自占用、改建物业共用部位、共用设施设备、共有部分，移动、改装共用设施设备；
> （四）擅自利用共用部位、共用设施设备、共有部分进行经营；
> （五）擅自改变房屋设计用途，影响相邻关系人的生活；
> （六）擅自改变房屋用途，将住宅改为经营性用房；
> （七）违规私拉电线、电缆为电动车辆充电；
> （八）存放、铺设超负荷物品；
> （九）制造超标噪音；
> （十）存放不符合安全标准的易燃、易爆、剧毒、放射性等危险物品；
> （十一）从建筑物中抛掷物品；
> （十二）随意倾倒或者丢弃垃圾、杂物；
> （十三）侵占绿地、损毁树木和人造景观、文体设施；
> （十四）违规饲养动物影响他人正常生活；
> （十五）法律法规和管理规约禁止的其他行为。
> 有前款行为的，物业服务人应当及时劝阻、制止，劝阻、制止无效的，应当及时报告有关行政主管部门并协助处理。有关行政主管部门接到报告后，依法处理。

[第 48 条 · 禁止行为发生后的物业服务程序 · 查看 Lean 形式化](石嘴山市物业管理条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止行为发生后的物业服务程序。物业服务人应及时劝阻、制止，劝阻、制止无效时应及时报告主管部门并协助处理。 -/
def art48ReportAndAssist (prohibitedConduct interventionFailed : Bool) : Bool :=
  prohibitedConduct && interventionFailed
theorem ineffectiveInterventionTriggersReport :
    art48ReportAndAssist true true = true := rfl
example : art48ReportAndAssist true true = true := by decide
example : art48ReportAndAssist true false = false := by decide
```

</details>

> 第五十九条　违反本条例规定，业主、物业使用人有下列行为之一的，由县（区）物业主管部门责令限期改正，恢复原状，并可以按照以下规定给予处罚；给他人造成损失的，责任人应当依法承担赔偿责任：
> ```{=html}
> <!-- --
> ```
> 1.  擅自拆改房屋承重结构的，处以五万元以上十万元以下罚款；
> 2.  擅自占用、挖掘物业管理区域内道路、场地，损害业主共同利益的，对个人处以一千元以上一万元以下罚款；对单位处以五万元以上二十万元以下罚款；
> 3.  擅自利用共有部分进行经营活动的，对个人处以一千元以上一万元以下罚款；对单位处以五万元以上二十万元以下罚款。

[第 59 条 · 三类行为对应的可处罚款区间 · 查看 Lean 形式化](石嘴山市物业管理条例.lean#L122)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三类行为对应的可处罚款区间。擅自拆改承重结构五万至十万。擅自占用、挖掘道路或场地并损害共同利益，或擅自利用共有部分经营，个人一千至一万，单位五万至二十万。 -/
inductive Art59Conduct where
  | structureChange
  | roadsAndGrounds
  | commonAreaBusiness
def art59FineRange (conduct : Art59Conduct) (organization : Bool) : Nat × Nat :=
  match conduct with
  | .structureChange => (50000, 100000)
  | .roadsAndGrounds | .commonAreaBusiness =>
      if organization then (50000, 200000) else (1000, 10000)
theorem organizationBusinessUseFineMaximum :
    (art59FineRange .commonAreaBusiness true).2 = 200000 := rfl
example : art59FineRange .roadsAndGrounds false = (1000, 10000) := by decide
example : art59FineRange .structureChange true ≠ (50000, 200000) := by decide
```

</details>

> 第六十一条　本条例中，下列专业用语的含义是:
> （一）共用部位包括建筑物的基础、内外承重墙体、柱、梁、楼板、屋顶、户外的墙面、门厅、楼梯间、走廊、通道、扶手、护栏、电梯井道、架空层以及设备间等；
> （二）共用设施设备，包括供排水管道、水箱、水泵、电梯、天线、发电机、变配电设备、照明设施、供电线路、煤气（天然气）管道、消防设备、避雷设施、污水处理设施、安防监控设施、人造景观、信报箱、沟、渠、池、垃圾容器、垃圾转运设施等；
> （三）共有部分，包括物业管理区域内的绿地、道路、非经营性车场（车库）、公益性文体设施、共用设施设备用房、物业服务用房（含办公用房、清洁用房、储藏用房、业主活动用房）等。

[第 61 条 · 本条例术语的部分列举项 · 查看 Lean 形式化](石嘴山市物业管理条例.lean#L147)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本条例术语的部分列举项。基础和楼梯间属共用部位，供排水管道和垃圾容器属共用设施设备，绿地和道路属共有部分。 -/
inductive Art61Item where
  | foundation | stairs | waterPipes | wasteContainer | greenSpace | road
def art61Category (item : Art61Item) : Nat :=
  match item with
  | .foundation | .stairs => 1
  | .waterPipes | .wasteContainer => 2
  | .greenSpace | .road => 3
theorem greenSpaceIsCommonProperty : art61Category .greenSpace = 3 := rfl
example : art61Category .waterPipes = 2 := by decide
example : art61Category .stairs ≠ 3 := by decide
```

</details>

### [石嘴山市文明祭祀条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036de4f85256b)

索引公布日 2026-08-04。

> 第十一条　本条例自2026年11月1日起施行。

[第 11 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261101 day

theorem boundary : ¬ started 20261031 ∧ started 20261101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [石嘴山市人民代表大会及其常务委员会立法程序规定](原文/石嘴山市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 6 条 · 主体许可行为](条文补录901.lean#L12) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 8 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 9 条 · 一致关系核对](条文补录2701.lean#L12) · [第 10 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L12) · [第 12 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 13 条 · 条件义务](条文补录401.lean#L15) · [第 14 条 · 并列行为核对](条文补录2301.lean#L12) · [第 15 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 16 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 17 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 19 条 · 条件义务](条文补录401.lean#L28) · [第 20 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 21 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 22 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 24 条 · 派员职责核对](条文补录2801.lean#L26) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 27 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 28 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 29 条 · 过半数](条文补录101.lean#L13) · [第 30 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 31 条 · 可选议事与提交程序](条文补录3101.lean#L82) · [第 32 条 · 派员职责核对](条文补录2801.lean#L39) · [第 33 条 · 公示公开要求](条文补录2401.lean#L11) · [34](石嘴山市人民代表大会及其常务委员会立法程序规定.lean#L13) · [第 35 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 37 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 38 条 · 可选决策程序](条文补录3101.lean#L96) · [第 39 条 · 可选决策程序](条文补录3101.lean#L110) · [第 40 条 · 过半数](条文补录101.lean#L26) · [第 41 条 · 日数余量](条文补录001.lean#L14) · [第 42 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 43 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 44 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 45 条 · 日数余量](条文补录001.lean#L27) · [第 46 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 47 条 · 义务](行为规范001.lean#L16) · [第 48 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 49 条 · 日数余量](条文补录001.lean#L42) · [第 50 条 · 主体许可行为](条文补录901.lean#L25) · [第 51 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 52 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 53 条 · 义务](行为规范001.lean#L20) · [第 54 条 · 条件义务](条文补录401.lean#L41) · [第 55 条 · 加强工作](条文补录1701.lean#L12) · [第 56 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 57 条 · 及时办理](条文补录1201.lean#L13) · [第 58 条 · 何时开始施行](条文补录14201.lean#L14) |
| [石嘴山市停车管理条例](原文/石嘴山市停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d47cc763fd) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [2](石嘴山市停车管理条例.lean#L11) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 并列三项任务](条文补录1101.lean#L13) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L27) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L31) · [第 11 条 · 义务](行为规范001.lean#L35) · [第 12 条 · 条件义务](条文补录401.lean#L54) · [第 13 条 · 条件义务](条文补录401.lean#L67) · [第 14 条 · 鼓励事项](条文补录1501.lean#L26) · [第 15 条 · 数量上限](条文补录101.lean#L39) · [第 16 条 · 条件下的义务与禁止](条文补录601.lean#L14) · [17](石嘴山市停车管理条例.lean#L22) · [第 18 条 · 明示主体的整句选择办理](条文补录14901.lean#L11) · [第 19 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 20 条 · 义务](行为规范001.lean#L39) · [第 21 条 · 义务](行为规范001.lean#L43) · [第 22 条 · 标准规范核对](条文补录1401.lean#L13) · [第 23 条 · 提前量](条文补录101.lean#L53) · [第 24 条 · 分项义务](条文补录301.lean#L14) · [第 25 条 · 分项义务](条文补录301.lean#L37) · [第 26 条 · 分项义务](条文补录301.lean#L59) · [第 27 条 · 禁止](行为规范001.lean#L47) · [第 28 条 · 条件禁止](条文补录401.lean#L80) · [第 29 条 · 分项禁止](条文补录301.lean#L79) · [第 30 条 · 办理程度核对](条文补录2501.lean#L13) · [第 31 条 · 列举情形之一](条文补录301.lean#L100) · [32](石嘴山市停车管理条例.lean#L32) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 34 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 35 条 · 责令改正事项核对](条文补录14803.lean#L11) · [第 36 条 · 罚款区间](数值规则.lean#L11) · [37](石嘴山市停车管理条例.lean#L42) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 39 条 · 何时开始施行](条文补录001.lean#L56) |
| [石嘴山市养犬管理条例](原文/石嘴山市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a28a1b573be) | 34 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [2](石嘴山市养犬管理条例.lean#L11) · [3](石嘴山市养犬管理条例.lean#L22) · [4](石嘴山市养犬管理条例.lean#L32) · [第 5 条 · 配合职责核对](条文补录2801.lean#L52) · [6](石嘴山市养犬管理条例.lean#L49) · [7](石嘴山市养犬管理条例.lean#L59) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 9 条 · 适用语境与禁止行为](条文补录13801.lean#L28) · [10](石嘴山市养犬管理条例.lean#L70) · [第 11 条 · 全部条件](条文补录001.lean#L69) · [第 12 条 · 全部条件](条文补录001.lean#L86) · [第 13 条 · 任一情形](条文补录001.lean#L104) · [第 14 条 · 条件义务](条文补录401.lean#L93) · [第 15 条 · 义务](行为规范001.lean#L54) · [16](石嘴山市养犬管理条例.lean#L81) · [第 17 条 · 禁止行为](条文补录001.lean#L121) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 19 条 · 分句条件义务](条文补录601.lean#L40) · [第 20 条 · 立即办理](条文补录1201.lean#L26) · [21](石嘴山市养犬管理条例.lean#L92) · [第 22 条 · 义务](行为规范001.lean#L58) · [第 23 条 · 鼓励事项](条文补录1501.lean#L40) · [24](石嘴山市养犬管理条例.lean#L103) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 27 条 · 罚款区间](条文补录001.lean#L138) · [28](石嘴山市养犬管理条例.lean#L113) · [第 29 条 · 罚款区间](条文补录001.lean#L158) · [第 30 条 · 罚款区间](数值规则.lean#L24) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L26) · [32](石嘴山市养犬管理条例.lean#L129) · [第 33 条 · 完整前件与适用依据分支](条文补录14801.lean#L11) · [第 34 条 · 何时开始施行](条文补录001.lean#L171) |
| [石嘴山市城市餐厨垃圾管理条例](原文/石嘴山市城市餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016652e4379402de) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L144) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14804.lean#L12) · [第 4 条 · 并列两项任务](条文补录1101.lean#L26) · [5](石嘴山市城市餐厨垃圾管理条例.lean#L11) · [第 6 条 · 批准或同意等前提](条文补录501.lean#L15) · [第 7 条 · 分项义务](条文补录301.lean#L160) · [第 8 条 · 清单义务适用](条文补录2001.lean#L27) · [第 9 条 · 分项义务](条文补录301.lean#L183) · [第 10 条 · 清单义务适用](条文补录2001.lean#L41) · [11](石嘴山市城市餐厨垃圾管理条例.lean#L24) · [第 12 条 · 制定编制主体](条文补录2201.lean#L12) · [第 13 条 · 禁止行为](条文补录001.lean#L211) · [第 14 条 · 直接负责事项](条文补录801.lean#L11) · [第 15 条 · 提前量](条文补录101.lean#L66) · [第 16 条 · 条件义务](条文补录401.lean#L119) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 19 条 · 会同办理](条文补录1201.lean#L65) · [第 20 条 · 义务](行为规范001.lean#L76) · [第 21 条 · 责令改正主体](条文补录2201.lean#L25) · [第 22 条 · 罚款区间](数值规则.lean#L52) · [第 23 条 · 罚款区间](条文补录001.lean#L229) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L39) · [25](石嘴山市城市餐厨垃圾管理条例.lean#L48) · [第 26 条 · 何时开始施行](条文补录14201.lean#L31) |
| [石嘴山市工业企业大气污染防治条例](原文/石嘴山市工业企业大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8425e2687) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L207) · [3](石嘴山市工业企业大气污染防治条例.lean#L11) · [第 4 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 5 条 · 分句条件义务](条文补录601.lean#L53) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 7 条 · 直接负责事项](条文补录801.lean#L26) · [第 8 条 · 事前手续条件分支](条文补录3501.lean#L13) · [9](石嘴山市工业企业大气污染防治条例.lean#L24) · [第 10 条 · 义务](行为规范001.lean#L83) · [第 11 条 · 如实提供](条文补录1201.lean#L78) · [第 12 条 · 加强工作](条文补录1701.lean#L25) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 14 条 · 规定要求核对](条文补录1401.lean#L65) · [第 15 条 · 并列三项任务](条文补录1101.lean#L39) · [第 16 条 · 并列两项任务](条文补录1101.lean#L52) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 18 条 · 明示途径核对](条文补录2701.lean#L51) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 20 条 · 分句条件义务](条文补录601.lean#L66) · [第 21 条 · 分句条件义务](条文补录601.lean#L79) · [第 22 条 · 编制文件](条文补录1601.lean#L51) · [第 23 条 · 罚款区间](条文补录001.lean#L248) · [第 24 条 · 罚款区间](条文补录001.lean#L262) · [第 25 条 · 罚款区间](条文补录001.lean#L275) · [第 26 条 · 罚款区间](条文补录001.lean#L291) · [第 27 条 · 罚款区间](数值规则.lean#L70) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 29 条 · 法律法规转致](条文补录1001.lean#L65) · [第 30 条 · 何时开始施行](条文补录14201.lean#L45) |
| [石嘴山市工业固体废物污染环境防治条例](原文/石嘴山市工业固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f9f88326a1) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [2](石嘴山市工业固体废物污染环境防治条例.lean#L11) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [5](石嘴山市工业固体废物污染环境防治条例.lean#L23) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 8 条 · 并列四项任务](条文补录1101.lean#L65) · [第 9 条 · 分句条件义务](条文补录601.lean#L92) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 11 条 · 并列三项任务](条文补录1101.lean#L78) · [第 12 条 · 如实提供](条文补录1201.lean#L91) · [第 13 条 · 义务](行为规范001.lean#L90) · [第 14 条 · 义务](行为规范001.lean#L94) · [第 15 条 · 义务](行为规范001.lean#L98) · [第 16 条 · 并列行为核对](条文补录2301.lean#L26) · [第 17 条 · 义务](行为规范001.lean#L102) · [18](石嘴山市工业固体废物污染环境防治条例.lean#L33) · [第 19 条 · 加强工作](条文补录1701.lean#L38) · [第 20 条 · 鼓励事项](条文补录1501.lean#L82) · [第 21 条 · 义务](行为规范001.lean#L106) · [第 22 条 · 鼓励事项](条文补录1501.lean#L96) · [第 23 条 · 擅自行为限制](条文补录1301.lean#L78) · [第 24 条 · 义务](行为规范001.lean#L110) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 26 条 · 及时办理](条文补录1201.lean#L104) · [第 27 条 · 条件许可行为](条文补录901.lean#L51) · [第 28 条 · 义务](行为规范001.lean#L114) · [第 29 条 · 法律法规转致](条文补录1001.lean#L78) · [第 30 条 · 罚款区间](数值规则.lean#L84) · [第 31 条 · 罚款区间](条文补录001.lean#L307) · [32](石嘴山市工业固体废物污染环境防治条例.lean#L43) · [第 33 条 · 何时开始施行](条文补录14201.lean#L59) |
| [石嘴山市工业遗产保护与利用条例](原文/石嘴山市工业遗产保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ef79cc7e13) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 加强工作](条文补录1701.lean#L51) · [第 7 条 · 主体权利行使](条文补录901.lean#L64) · [第 8 条 · 触发事实下的可选路径记录](条文补录12301.lean#L13) · [第 9 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L121) · [第 11 条 · 列举条件择一核对](条文补录4201.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L125) · [13](石嘴山市工业遗产保护与利用条例.lean#L11) · [第 14 条 · 可选办理事项与权限核对](条文补录9801.lean#L12) · [第 15 条 · 日数余量](条文补录001.lean#L320) · [第 16 条 · 义务](行为规范001.lean#L129) · [第 17 条 · 公告发布主体](条文补录2201.lean#L38) · [第 18 条 · 日数余量](条文补录001.lean#L336) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 21 条 · 禁止行为](条文补录001.lean#L352) · [第 22 条 · 阶段义务](条文补录501.lean#L28) · [第 23 条 · 结合关系核对](条文补录2701.lean#L64) · [第 24 条 · 政策表述与方式](条文补录1901.lean#L27) · [第 25 条 · 鼓励事项](条文补录1501.lean#L110) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 28 条 · 义务](行为规范001.lean#L133) · [第 29 条 · 已有规定转致核对](条文补录3301.lean#L54) · [第 30 条 · 罚款区间](条文补录001.lean#L370) · [第 31 条 · 罚款区间](条文补录001.lean#L383) · [第 32 条 · 罚款区间](数值规则.lean#L97) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 34 条 · 何时开始施行](条文补录001.lean#L396) |
| [石嘴山市市容和环境卫生管理条例](原文/石嘴山市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 8 条 · 并列义务](条文补录401.lean#L132) · [第 9 条 · 鼓励事项](条文补录1501.lean#L124) · [第 10 条 · 社会公开](条文补录1201.lean#L117) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 12 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 13 条 · 分项义务](条文补录301.lean#L224) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 16 条 · 义务](行为规范001.lean#L140) · [第 17 条 · 义务](行为规范001.lean#L144) · [第 18 条 · 禁止行为](条文补录001.lean#L409) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 20 条 · 普遍禁止](条文补录701.lean#L14) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 22 条 · 协调关系核对](条文补录2701.lean#L77) · [第 23 条 · 数量上限](条文补录101.lean#L78) · [第 24 条 · 及时办理](条文补录1201.lean#L130) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 28 条 · 禁止行为](条文补录001.lean#L425) · [第 29 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 31 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 32 条 · 任一情形](条文补录001.lean#L441) · [第 33 条 · 条件义务](条文补录401.lean#L145) · [34](石嘴山市市容和环境卫生管理条例.lean#L11) · [第 35 条 · 办理管理主体](条文补录2201.lean#L51) · [第 36 条 · 义务](行为规范001.lean#L148) · [第 37 条 · 义务](行为规范001.lean#L152) · [第 38 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 39 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 40 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 42 条 · 工作日数余量](条文补录001.lean#L460) · [第 43 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 44 条 · 禁止行为](条文补录001.lean#L474) · [第 45 条 · 法律法规转致](条文补录1001.lean#L104) · [第 46 条 · 限期指令核对](条文补录2601.lean#L12) · [第 47 条 · 责令事项核对](条文补录2601.lean#L26) · [第 48 条 · 罚款区间](数值规则.lean#L110) · [49](石嘴山市市容和环境卫生管理条例.lean#L31) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 52 条 · 可选参照与事项核对](条文补录8501.lean#L25) · [第 53 条 · 何时开始施行](条文补录14201.lean#L73) |
| [石嘴山市湿地保护条例](原文/石嘴山市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101940725430e25f3) | 20 | [1](石嘴山市湿地保护条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L263) · [第 3 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 鼓励事项](条文补录1501.lean#L138) · [第 6 条 · 条件义务](条文补录401.lean#L158) · [第 7 条 · 分项义务](条文补录301.lean#L279) · [第 8 条 · 普遍禁止](条文补录701.lean#L40) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 10 条 · 数量上限](条文补录101.lean#L90) · [第 11 条 · 并列两项任务](条文补录1101.lean#L104) · [第 12 条 · 禁止行为](条文补录001.lean#L495) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [14](石嘴山市湿地保护条例.lean#L21) · [15](石嘴山市湿地保护条例.lean#L31) · [第 16 条 · 处罚转致核对](条文补录3301.lean#L68) · [第 17 条 · 罚款区间](数值规则.lean#L123) · [第 18 条 · 赔偿和致损归属核对](条文补录13701.lean#L11) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 20 条 · 何时开始施行](条文补录001.lean#L514) |
| [石嘴山市物业管理条例](原文/石嘴山市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L301) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 鼓励事项](条文补录1501.lean#L152) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 7 条 · 义务](行为规范001.lean#L159) · [第 8 条 · 及时办理](条文补录1201.lean#L143) · [9](石嘴山市物业管理条例.lean#L11) · [第 10 条 · 并列行动分别核对](条文补录6001.lean#L40) · [第 11 条 · 规定要求核对](条文补录1401.lean#L91) · [第 12 条 · 阶段义务](条文补录501.lean#L41) · [第 13 条 · 登记备案要求](条文补录2401.lean#L24) · [第 14 条 · 数量上限](条文补录101.lean#L103) · [第 15 条 · 日数余量](条文补录001.lean#L527) · [16](石嘴山市物业管理条例.lean#L24) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L130) · [18](石嘴山市物业管理条例.lean#L43) · [第 19 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 20 条 · 分项义务](条文补录301.lean#L319) · [第 21 条 · 业主参与及过半同意](条文补录201.lean#L13) · [第 22 条 · 业主参与及分类表决](条文补录201.lean#L31) · [第 23 条 · 日数余量](条文补录001.lean#L541) · [第 24 条 · 阶段义务](条文补录501.lean#L54) · [第 25 条 · 期限余量](数值规则.lean#L138) · [第 26 条 · 清单职责适用](条文补录2001.lean#L55) · [27](石嘴山市物业管理条例.lean#L56) · [第 28 条 · 主体许可行为](条文补录901.lean#L77) · [第 29 条 · 分项义务](条文补录301.lean#L344) · [第 30 条 · 日数余量](条文补录001.lean#L555) · [第 31 条 · 逐项履行和适用性核对](条文补录7901.lean#L28) · [第 32 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 33 条 · 日数余量](条文补录001.lean#L570) · [第 34 条 · 周期办理](条文补录1201.lean#L156) · [第 35 条 · 分项禁止](条文补录301.lean#L368) · [第 36 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 37 条 · 分句条件义务](条文补录601.lean#L131) · [38](石嘴山市物业管理条例.lean#L69) · [第 39 条 · 条件义务](条文补录401.lean#L171) · [第 40 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 41 条 · 公示公开要求](条文补录2401.lean#L37) · [第 42 条 · 义务](行为规范001.lean#L163) · [第 43 条 · 可选行为记录](条文补录9901.lean#L12) · [第 44 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 45 条 · 日数余量](条文补录001.lean#L589) · [第 46 条 · 阶段义务](条文补录501.lean#L67) · [第 47 条 · 决定审批主体](条文补录2201.lean#L64) · [48](石嘴山市物业管理条例.lean#L94) · [第 49 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 50 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 51 条 · 条件许可行为](条文补录901.lean#L90) · [第 52 条 · 条件义务](条文补录401.lean#L184) · [第 53 条 · 可选办理方式](条文补录3101.lean#L124) · [第 54 条 · 义务](行为规范001.lean#L167) · [第 55 条 · 周期办理](条文补录1201.lean#L169) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 57 条 · 罚款区间](条文补录001.lean#L606) · [第 58 条 · 罚款区间](条文补录001.lean#L622) · [59](石嘴山市物业管理条例.lean#L122) · [第 60 条 · 履职行为处分核对](条文补录3401.lean#L12) · [61](石嘴山市物业管理条例.lean#L147) · [第 62 条 · 何时开始施行](条文补录001.lean#L638) |
| [石嘴山市城市公园管理条例](原文/石嘴山市城市公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f70184a92ae7753e08) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 机构身份与职责记录](条文补录14805.lean#L10) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 6 条 · 鼓励事项](条文补录1501.lean#L54) · [第 7 条 · 主体权利行使](条文补录901.lean#L38) · [第 8 条 · 会同办理](条文补录1201.lean#L39) · [第 9 条 · 规划方案核对](条文补录1401.lean#L26) · [第 10 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 11 条 · 编制文件](条文补录1601.lean#L12) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 13 条 · 规定要求核对](条文补录1401.lean#L39) · [第 14 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 15 条 · 禁止](行为规范001.lean#L65) · [第 16 条 · 义务](行为规范001.lean#L69) · [第 17 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [第 18 条 · 清单义务适用](条文补录2001.lean#L13) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 20 条 · 擅自行为限制](条文补录1301.lean#L65) · [第 21 条 · 及时办理](条文补录1201.lean#L52) · [第 22 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 23 条 · 并列义务](条文补录401.lean#L106) · [第 24 条 · 规定要求核对](条文补录1401.lean#L52) · [第 25 条 · 分项禁止](条文补录301.lean#L120) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 27 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 28 条 · 罚款区间](数值规则.lean#L39) · [第 29 条 · 罚款区间](条文补录001.lean#L184) · [第 30 条 · 处分对象及认定核对](条文补录14802.lean#L11) · [第 31 条 · 何时开始施行](条文补录001.lean#L198) |
| [石嘴山市文明祭祀条例](原文/石嘴山市文明祭祀条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036de4f85256b) | 11 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 4 条 · 并列三项任务](条文补录1101.lean#L91) · [第 5 条 · 村居委员会职责](条文补录701.lean#L27) · [第 6 条 · 加强工作](条文补录1701.lean#L64) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 8 条 · 分项禁止](条文补录301.lean#L243) · [第 9 条 · 规定要求核对](条文补录1401.lean#L78) · [第 10 条 · 法律法规转致](条文补录1001.lean#L143) · [11](施行日期.lean#L1) |
| [石嘴山市饮用水水源保护条例](原文/石嘴山市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L393) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 4 条 · 并列三项任务](条文补录1101.lean#L117) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 6 条 · 适用语境与行使权利](条文补录13801.lean#L62) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 8 条 · 制定编制主体](条文补录2201.lean#L77) · [第 9 条 · 义务](行为规范001.lean#L174) · [第 10 条 · 义务与禁止](条文补录601.lean#L144) · [第 11 条 · 必经手续要求](条文补录3501.lean#L27) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 13 条 · 禁止行为](条文补录001.lean#L651) · [第 14 条 · 禁止行为](条文补录001.lean#L671) · [第 15 条 · 禁止行为](条文补录001.lean#L694) · [第 16 条 · 义务和禁令分句分别核对](条文补录10301.lean#L28) · [第 17 条 · 条件义务](条文补录401.lean#L197) · [第 18 条 · 层级履行核对](条文补录4701.lean#L13) · [第 19 条 · 条件义务](条文补录401.lean#L210) · [第 20 条 · 并列四项任务](条文补录1101.lean#L130) · [第 21 条 · 分项义务](条文补录301.lean#L409) · [第 22 条 · 分项义务](条文补录301.lean#L429) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 24 条 · 加强工作](条文补录1701.lean#L77) · [第 25 条 · 组织活动](条文补录1701.lean#L90) · [第 26 条 · 并列三项任务](条文补录1101.lean#L143) · [第 27 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 28 条 · 分项义务](条文补录301.lean#L449) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 30 条 · 处罚转致核对](条文补录3301.lean#L82) · [第 31 条 · 罚款区间](数值规则.lean#L152) · [第 32 条 · 罚款区间](条文补录001.lean#L712) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 34 条 · 罚款区间](条文补录001.lean#L725) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 36 条 · 何时开始施行](条文补录14201.lean#L87) |
| [石嘴山市文明行为促进条例](原文/石嘴山市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d221556462) | 待核 | [原文第 40 行](原文/石嘴山市文明行为促进条例.md?plain=1#L40) · [节选 · 适用范围](条文节选.lean#L8) |
