# 吴忠市地方性法规

[返回宁夏回族自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **9 件**。其中 9 件合计 **374 条**，0 件条数待核。已开始 9 件，含 352 条规则和 9 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [吴忠市人民代表大会及其常务委员会立法程序规定](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33)

按索引 2025-08-05 公布版本，2025-08-05 施行。

> 第二十七条　列入常务委员会会议议程的法规案，应当在常务委员会会议初审后将法规草案等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 27 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](吴忠市人民代表大会及其常务委员会立法程序规定.lean#L13)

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

### [吴忠市停车场条例](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b)

索引公布日 2023-09-27，施行日 2023-11-01。

> 第二条　本市行政区域内城市规划区以及市、县（市、区）人民政府确定实行城市化管理区域内停车场的规划、建设、使用和管理等活动，适用本条例。
> 公共交通、大型客货运输、危险品运输、工程运输等车辆停放站场的规划、建设和管理，不适用本条例。

[第 2 条 · 条例适用区域和排除范围 · 查看 Lean 形式化](吴忠市停车场条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例适用区域和排除范围。规划区或确定的城市化管理区域内，且不属于列举的专门站场规划、建设、管理事项。 -/
def parkingScope (planning urban excludedStation : Bool) : Bool :=
  (planning || urban) && !excludedStation

theorem special_station_excluded : parkingScope true true true = false := by decide

example : parkingScope false true false = true := by decide
example : parkingScope true true true = false := by decide
```

</details>

> 第十七条　居民住宅区、商业街区、餐饮集聚区等停车供需矛盾突出区域的周边道路，具备节假日、夜间等时段停车条件的，公安交管部门可以会同城市管理主管部门设置限定时段道路内停车泊位，并在现场公示停放路段、停放时段等内容。

[第 17 条 · 限定时段道路泊位 · 查看 Lean 形式化](吴忠市停车场条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限定时段道路泊位。停车矛盾突出区域的周边道路具备相应时段条件时，可以由两部门协同设置并现场公示。 -/
def timedBayProcedure (localDemand timeSuitable jointSetting onsiteNotice : Bool) : Bool :=
  localDemand && timeSuitable && jointSetting && onsiteNotice

theorem timed_bays_require_onsite_notice : timedBayProcedure true true true false = false := by decide

example : timedBayProcedure true true true true = true := by decide
example : timedBayProcedure true false true true = false := by decide
```

</details>

> 第十八条　居民住宅区门口、公共交通换乘站点、学校、幼儿园、医院、公共厕所以及其他临街公共服务单位等停车需求集中的地段，公安交管部门应当根据道路交通状况设置机动车临停快走泊位。
> 新建交通客运换乘场站、学校、医院及其他客流集中的公共场所，应当在项目用地内设置落客区，便于机动车临时停靠上下乘客。

[第 18 条 · 新建设施落客区 · 查看 Lean 形式化](吴忠市停车场条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建设施落客区。所列新建公共场所应在项目用地内设置落客区。 -/
def dropoffCompliant (coveredNewSite onProjectLand : Bool) : Bool :=
  !coveredNewSite || onProjectLand

theorem covered_site_requires_onsite_dropoff : dropoffCompliant true false = false := by decide

example : dropoffCompliant true true = true := by decide
example : dropoffCompliant true false = false := by decide
```

</details>

> 第三十三条　停放车辆应当遵守以下规定：
> （一）在允许的时间和区域，按照停车标示方向在标线内有序停放；
> （二）爱护停车场设施设备，保持停车场所环境卫生；
> （三）按规定缴纳停车费用；
> （四）不得占用、堵塞、封闭疏散通道、安全出口；
> （五）不得占用、堵塞、封闭消防通道，妨碍消防车通行；
> （六）不得装载易燃、易爆、有毒、有害等危险物品进入停车场或者停车泊位；
> （七）非残疾人驾驶或者乘坐的车辆不得占用无障碍停车泊位；
> （八）非新能源车辆不得占用新能源车辆充电车位，新能源车辆充电结束后应当及时腾挪车位；
> （九）法律、法规的其他规定。

[第 33 条 · 停放及缴费要求 · 查看 Lean 形式化](吴忠市停车场条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停放及缴费要求。停放应处于允许时段和区域，依标示方向在标线内停放，并按规定缴费。 -/
def parkingCompliant (allowedTime allowedArea rightDirection withinLines feesPaid : Bool) : Bool :=
  allowedTime && allowedArea && rightDirection && withinLines && feesPaid

theorem compliant_position_does_not_cure_unpaid_fee : parkingCompliant true true true true false = false := by decide

example : parkingCompliant true true true true true = true := by decide
example : parkingCompliant true true false true true = false := by decide
```

</details>

> 第四十六条　各工（农）业园区参照执行本条例。

[第 46 条 · 园区参照执行 · 查看 Lean 形式化](吴忠市停车场条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 园区参照执行。工业园区或农业园区落入本条规定的参照执行范围。 -/
def parksApplyByReference (industrial agricultural : Bool) : Bool :=
  industrial || agricultural

theorem agricultural_park_applies_by_reference : parksApplyByReference false true = true := by decide

example : parksApplyByReference true false = true := by decide
example : parksApplyByReference false false = false := by decide
```

</details>

### [吴忠市城乡容貌和环境卫生治理条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812)

索引公布日 2026-10-09，施行日 2026-10-09。

> 第三条　城乡容貌和环境卫生治理，遵循政府主导、分级负责、部门协作、公众参与、社会监督的原则。

[第 3 条 · 城乡容貌和环境卫生治理原则 · 查看 Lean 形式化](吴忠市城乡容貌和环境卫生治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡容貌和环境卫生治理原则。将政府主导、分级负责、部门协作、公众参与、社会监督并列建模。 -/
def governancePrinciples (leadership tiers collaboration participation oversight : Bool) : Bool :=
  leadership && tiers && collaboration && participation && oversight

theorem principles_include_social_oversight : governancePrinciples true true true true false = false := by decide

example : governancePrinciples true true true true true = true := by decide
example : governancePrinciples true false true true true = false := by decide
```

</details>

> 第二十七条　城市建成区内限制饲养犬只，饲养犬只实行登记制度和强制免疫制度。
> 携带犬只出户外应当拴束、牵领，及时清除犬只粪便。除导盲、助残、安检、刑侦及抢险救援等特殊用途外，不得携带犬只进入办公、生产、经营等公共场所或者携带犬只乘坐公共交通工具。
> 各级人民政府应当加强对犬只的管理，具体办法由市、县级人民政府制定。防疫管理执行国家和自治区有关规定。

[第 27 条 · 犬只管理办法制定主体 · 查看 Lean 形式化](吴忠市城乡容貌和环境卫生治理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只管理办法制定主体。具体管理办法由市或县级人民政府制定。 -/
def dogRulesAuthority (municipal county : Bool) : Bool :=
  municipal || county

theorem county_can_make_dog_management_rules : dogRulesAuthority false true = true := by decide

example : dogRulesAuthority true false = true := by decide
example : dogRulesAuthority false false = false := by decide
```

</details>

> 第二十八条　在公共场所举办会展、推介、演出、体育赛事及公益宣传等活动的，由主办方负责维护活动场所环境卫生，清理现场遗撒物及临时悬挂、张贴条幅等宣传品。

[第 28 条 · 公共场所活动卫生责任 · 查看 Lean 形式化](吴忠市城乡容貌和环境卫生治理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所活动卫生责任。公共场所活动由主办方维护卫生、清理遗撒物及临时宣传品。 -/
def eventCleanupCompliant (publicEvent maintained spillCleared materialCleared : Bool) : Bool :=
  !publicEvent || (maintained && spillCleared && materialCleared)

theorem temporary_publicity_material_must_be_removed : eventCleanupCompliant true true true false = false := by decide

example : eventCleanupCompliant true true true true = true := by decide
example : eventCleanupCompliant true false true true = false := by decide
```

</details>

> 第四十七条　下列区域城乡容貌和环境卫生治理责任，按以下原则确定：
> （一）市、县级人民政府已确定治理区域和治理责任的，由确定的单位、组织或者个人负责；未确定治理区域和治理责任的，由所在地乡镇人民政府、街道办事处负责；
> （二）居住区、街巷实行物业管理的，由物业管理单位负责；未实行物业管理的，由所在地乡镇人民政府、街道办事处负责；
> （三）城乡结合部或者其他区域对治理责任有争议的，由争议区域所在地的县级人民政府确定。

[第 47 条 · 居住区及街巷治理责任 · 查看 Lean 形式化](吴忠市城乡容貌和环境卫生治理条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居住区及街巷治理责任。居住区或街巷实行物业管理时，由物业管理单位负责。 -/
def propertyManagerResponsible (residentialOrLane propertyManaged : Bool) : Bool :=
  residentialOrLane && propertyManaged

theorem unmanaged_area_not_assigned_to_property_manager : propertyManagerResponsible true false = false := by decide

example : propertyManagerResponsible true true = true := by decide
example : propertyManagerResponsible false true = false := by decide
```

</details>

### [吴忠市清水河流域协同保护条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a26b2801187)

索引公布日 2025-10-09，施行日 2025-11-01。

> 第七条　清水河流域保护坚持山水林田湖草沙一体化保护和修复，统筹上下游、干支流、左右岸生态保护，协同推进水土保持和污染防治综合治理，实施生态环境修复工程和退耕还林（草）、水源涵养、林木抚育等生态治理措施，维护清水河流域生态功能稳定，改善生态环境质量。

[第 7 条 · 流域生态保护统筹维度 · 查看 Lean 形式化](吴忠市清水河流域协同保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 流域生态保护统筹维度。统筹上下游、干支流与左右岸生态保护。 -/
def basinCoordination (upstreamDownstream mainTributaries bothBanks : Bool) : Bool :=
  upstreamDownstream && mainTributaries && bothBanks

theorem coordination_includes_both_banks : basinCoordination true true false = false := by decide

example : basinCoordination true true true = true := by decide
example : basinCoordination true false true = false := by decide
```

</details>

### [吴忠市红色文化遗址保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1)

索引公布日 2017-12-01，施行日 2018-01-01。

> 第三条　本条例所称的红色文化遗址是指在中国共产党领导下反映新民主主义革命以来的重要历史活动场所及其纪念设施。主要包括：
> （一）具有纪念意义、教育意义或者史料价值的红色文化史迹、实物和代表性建筑等；
> （二）重大战役、战斗发生地；
> （三）陕甘宁边区红色政权建设旧址及其设施；
> （四）红色文化纪念碑、纪念馆、纪念园等。

[第 3 条 · 红色文化遗址中具价值的史迹、实物和代表性建筑 · 查看 Lean 形式化](吴忠市红色文化遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 红色文化遗址中具价值的史迹、实物和代表性建筑。符合上位历史背景时，列举的史迹、实物和代表性建筑具备纪念、教育或史料价值之一即可进入第一项。 -/
def historicObjectsCovered (historicContext listedObject commemorative educational archival : Bool) : Bool :=
  historicContext && listedObject && (commemorative || educational || archival)

theorem education_value_can_qualify_listed_object : historicObjectsCovered true true false true false = true := by decide

example : historicObjectsCovered true true false false true = true := by decide
example : historicObjectsCovered true true false false false = false := by decide
```

</details>

> 第二十七条　在红色文化遗址及其保护范围内不得从事下列行为：
> （一）在红色文化遗址及其附属设施上刻画、涂抹或者张贴广告；
> （二）污损、损坏或者擅自移动、拆除保护标志；
> （三）排放污染物，倾倒、焚烧垃圾或者其它废弃物；
> （四）擅自改变红色文化遗址用途；
> （五）为烈士以外的其他人修建纪念设施或者坟墓；
> （六）采石、采矿、爆破、毁林、开荒、挖掘、取土、射击、狩猎、圈养及其他危害、破坏红色文化遗址安全和环境的行为。

[第 27 条 · 遗址标识及用途保护 · 查看 Lean 形式化](吴忠市红色文化遗址保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 遗址标识及用途保护。在遗址及其保护范围内，不得擅自改变遗址用途，也不得污损、损坏或擅自移动、拆除保护标志。 -/
def siteUseOrSignViolation (withinProtectedArea unauthorizedUse prohibitedSignInterference : Bool) : Bool :=
  withinProtectedArea && (unauthorizedUse || prohibitedSignInterference)

theorem unauthorized_change_of_use_is_prohibited : siteUseOrSignViolation true true false = true := by decide

example : siteUseOrSignViolation true false true = true := by decide
example : siteUseOrSignViolation true false false = false := by decide
```

</details>

> 第四十一条　红色文化手稿、图片和其他实物资料的保护管理，参照本条例。

[第 41 条 · 红色文化实物资料 · 查看 Lean 形式化](吴忠市红色文化遗址保护条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 红色文化实物资料。红色文化手稿、图片和其他实物资料的保护管理参照本条例。 -/
def heritageMaterialsReference (redCulture protectionManagement manuscript picture otherMaterial : Bool) : Bool :=
  redCulture && protectionManagement && (manuscript || picture || otherMaterial)

theorem red_culture_pictures_reference_regulation : heritageMaterialsReference true true false true false = true := by decide

example : heritageMaterialsReference true true true false false = true := by decide
example : heritageMaterialsReference true false false true false = false := by decide
```

</details>

### [吴忠市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eda09d4ce2c85)

索引公布日 2026-05-25。

> 第二十八条　本条例自2026年7月1日起施行。

[第 28 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [吴忠市人民代表大会及其常务委员会立法程序规定](原文/吴忠市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 8 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 10 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 11 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 12 条 · 派员职责核对](条文补录2801.lean#L13) · [第 13 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 14 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 15 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 17 条 · 过半数](条文补录101.lean#L13) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 19 条 · 条件义务](条文补录401.lean#L15) · [第 20 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 22 条 · 邀请职责核对](条文补录2801.lean#L26) · [第 23 条 · 阶段义务](条文补录501.lean#L15) · [第 24 条 · 过半数](条文补录101.lean#L26) · [第 25 条 · 派员职责核对](条文补录2801.lean#L39) · [第 26 条 · 并列行为核对](条文补录2301.lean#L12) · [27](吴忠市人民代表大会及其常务委员会立法程序规定.lean#L13) · [第 28 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 29 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 30 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 31 条 · 可选办理方式](条文补录3101.lean#L54) · [第 32 条 · 及时办理](条文补录1201.lean#L13) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 34 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 35 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 36 条 · 决定审批主体](条文补录2201.lean#L12) · [第 37 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 38 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 39 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 40 条 · 督促职责核对](条文补录2801.lean#L52) · [第 41 条 · 标准规范核对](条文补录1401.lean#L13) · [第 42 条 · 主体许可行为](条文补录901.lean#L12) · [第 43 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 44 条 · 条件义务](条文补录401.lean#L28) · [第 45 条 · 义务](行为规范001.lean#L12) · [第 46 条 · 主体许可行为](条文补录901.lean#L25) · [第 47 条 · 施行日](条文补录14201.lean#L14) |
| [吴忠市停车场条例](原文/吴忠市停车场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [2](吴忠市停车场条例.lean#L11) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L19) · [第 6 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 13 条 · 规定要求核对](条文补录1401.lean#L39) · [第 14 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 15 条 · 组织活动](条文补录1701.lean#L12) · [第 16 条 · 分项义务](条文补录301.lean#L14) · [17](吴忠市停车场条例.lean#L25) · [18](吴忠市停车场条例.lean#L38) · [第 19 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L23) · [第 21 条 · 禁止行为](条文补录001.lean#L14) · [第 22 条 · 日数余量](条文补录001.lean#L32) · [第 23 条 · 义务](行为规范001.lean#L27) · [第 24 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 25 条 · 加强工作](条文补录1701.lean#L25) · [第 26 条 · 适用语境与选择办理](条文补录13801.lean#L28) · [第 27 条 · 鼓励事项](条文补录1501.lean#L12) · [第 28 条 · 免费办理](条文补录1201.lean#L26) · [第 29 条 · 条件义务](条文补录401.lean#L41) · [第 30 条 · 条件义务](条文补录401.lean#L54) · [第 31 条 · 义务](行为规范001.lean#L31) · [第 32 条 · 分项义务](条文补录301.lean#L34) · [33](吴忠市停车场条例.lean#L52) · [第 34 条 · 分项禁止](条文补录301.lean#L57) · [第 35 条 · 义务](行为规范001.lean#L35) · [第 36 条 · 义务](行为规范001.lean#L39) · [第 37 条 · 义务](行为规范001.lean#L43) · [第 38 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 39 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 40 条 · 倍数罚款](条文补录101.lean#L40) · [第 41 条 · 罚款区间](条文补录001.lean#L45) · [第 42 条 · 罚款区间](数值规则.lean#L11) · [第 43 条 · 罚款上限](条文补录101.lean#L54) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 45 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [46](吴忠市停车场条例.lean#L74) · [第 47 条 · 施行日](条文补录001.lean#L58) |
| [吴忠市城乡容貌和环境卫生治理条例](原文/吴忠市城乡容貌和环境卫生治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L76) · [3](吴忠市城乡容貌和环境卫生治理条例.lean#L11) · [第 4 条 · 并列四项任务](条文补录1101.lean#L13) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 7 条 · 加强工作](条文补录1701.lean#L38) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 10 条 · 鼓励事项](条文补录1501.lean#L40) · [第 11 条 · 义务](行为规范001.lean#L50) · [第 12 条 · 义务](行为规范001.lean#L54) · [第 13 条 · 组织开展职责核对](条文补录2801.lean#L65) · [第 14 条 · 普遍禁止](条文补录701.lean#L27) · [第 15 条 · 普遍禁止](条文补录701.lean#L40) · [第 16 条 · 并列三项任务](条文补录1101.lean#L26) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 19 条 · 条件义务](条文补录401.lean#L67) · [第 20 条 · 加强工作](条文补录1701.lean#L51) · [第 21 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 22 条 · 擅自行为限制](条文补录1301.lean#L39) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 24 条 · 条件禁止](条文补录401.lean#L80) · [第 25 条 · 条件义务](条文补录401.lean#L93) · [第 26 条 · 禁止行为](条文补录001.lean#L71) · [27](吴忠市城乡容貌和环境卫生治理条例.lean#L24) · [28](吴忠市城乡容貌和环境卫生治理条例.lean#L39) · [第 29 条 · 列举前两项禁止核对](条文补录6101.lean#L11) · [第 30 条 · 办理程度核对](条文补录2501.lean#L13) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 32 条 · 并列两项任务](条文补录1101.lean#L39) · [第 33 条 · 并列两项任务](条文补录1101.lean#L52) · [第 34 条 · 并列行为核对](条文补录2301.lean#L26) · [第 35 条 · 层级履行核对](条文补录4701.lean#L13) · [第 36 条 · 并列原则核对](条文补录1401.lean#L52) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 38 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 39 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 40 条 · 制定编制主体](条文补录2201.lean#L25) · [第 41 条 · 普遍禁止](条文补录701.lean#L66) · [第 42 条 · 两项禁止](条文补录601.lean#L14) · [第 43 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 44 条 · 并列两项任务](条文补录1101.lean#L65) · [第 45 条 · 并列两项任务](条文补录1101.lean#L78) · [第 46 条 · 另有规定转致核对](条文补录3301.lean#L40) · [47](吴忠市城乡容貌和环境卫生治理条例.lean#L52) · [第 48 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 49 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 50 条 · 处罚转致核对](条文补录3301.lean#L54) · [第 51 条 · 罚款区间](条文补录001.lean#L90) · [第 52 条 · 同版引款前件](条文补录10201.lean#L12) · [第 53 条 · 罚款区间](数值规则.lean#L24) · [第 54 条 · 罚款区间](条文补录001.lean#L103) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 56 条 · 施行日](条文补录14201.lean#L31) |
| [吴忠市清水河流域协同保护条例](原文/吴忠市清水河流域协同保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a26b2801187) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 5 条 · 加强工作](条文补录1701.lean#L116) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [7](吴忠市清水河流域协同保护条例.lean#L11) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 10 条 · 条件义务](条文补录401.lean#L171) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 12 条 · 并列两项任务](条文补录1101.lean#L143) · [第 13 条 · 并列四项任务](条文补录1101.lean#L156) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 15 条 · 加强工作](条文补录1701.lean#L129) · [第 16 条 · 并列三项任务](条文补录1101.lean#L169) · [第 17 条 · 加强工作](条文补录1701.lean#L142) · [第 18 条 · 阶段义务](条文补录501.lean#L41) · [第 19 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 20 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 21 条 · 与字限定与同案行为核对](条文补录8101.lean#L56) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 23 条 · 与字限定与同案行为核对](条文补录8101.lean#L71) · [第 24 条 · 法律法规转致](条文补录1001.lean#L78) · [第 25 条 · 施行日](条文补录001.lean#L258) |
| [吴忠市红色文化遗址保护条例](原文/吴忠市红色文化遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [3](吴忠市红色文化遗址保护条例.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 层级履行核对](条文补录4701.lean#L88) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 7 条 · 直接负责事项](条文补录801.lean#L56) · [第 8 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 9 条 · 鼓励事项](条文补录1501.lean#L82) · [第 10 条 · 并列两项任务](条文补录1101.lean#L182) · [第 11 条 · 会同办理](条文补录1201.lean#L52) · [第 12 条 · 义务](行为规范001.lean#L166) · [第 13 条 · 义务](行为规范001.lean#L170) · [第 14 条 · 义务](行为规范001.lean#L174) · [第 15 条 · 禁止行为与对象同案核对](条文补录7601.lean#L76) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 17 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 18 条 · 条件义务](条文补录401.lean#L184) · [第 19 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 20 条 · 清单义务适用](条文补录2001.lean#L83) · [第 21 条 · 义务](行为规范001.lean#L178) · [第 22 条 · 义务](行为规范001.lean#L182) · [第 23 条 · 及时办理](条文补录1201.lean#L65) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 25 条 · 配合职责核对](条文补录2801.lean#L104) · [第 26 条 · 可选办理方式](条文补录3101.lean#L82) · [27](吴忠市红色文化遗址保护条例.lean#L28) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 29 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 30 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 31 条 · 并列三项任务](条文补录1101.lean#L195) · [第 32 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 33 条 · 加强工作](条文补录1701.lean#L155) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 35 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 36 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 37 条 · 罚款区间](数值规则.lean#L66) · [第 38 条 · 罚款区间](条文补录001.lean#L271) · [第 39 条 · 罚款区间](条文补录001.lean#L287) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L91) · [41](吴忠市红色文化遗址保护条例.lean#L47) · [第 42 条 · 施行日](条文补录001.lean#L304) |
| [吴忠市文明行为促进条例](原文/吴忠市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e) | 49 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L92) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L61) · [第 9 条 · 开展活动](条文补录1701.lean#L64) · [第 10 条 · 义务](行为规范001.lean#L65) · [第 11 条 · 义务](行为规范001.lean#L69) · [第 12 条 · 清单义务适用](条文补录2001.lean#L13) · [第 14 条 · 清单义务适用](条文补录2001.lean#L27) · [第 15 条 · 清单义务适用](条文补录2001.lean#L41) · [第 16 条 · 清单义务适用](条文补录2001.lean#L55) · [第 17 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 22 条 · 并列行为核对](条文补录2301.lean#L40) · [第 23 条 · 加强工作](条文补录1701.lean#L77) · [第 24 条 · 并列五项任务](条文补录1101.lean#L91) · [第 25 条 · 并列四项任务](条文补录1101.lean#L104) · [第 26 条 · 义务](行为规范001.lean#L73) · [第 27 条 · 义务](行为规范001.lean#L77) · [第 28 条 · 义务](行为规范001.lean#L81) · [第 29 条 · 义务](行为规范001.lean#L85) · [第 30 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 31 条 · 义务](行为规范001.lean#L89) · [第 32 条 · 义务](行为规范001.lean#L93) · [第 33 条 · 义务](行为规范001.lean#L97) · [第 34 条 · 制定文件](条文补录1601.lean#L38) · [第 35 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 36 条 · 鼓励事项](条文补录1501.lean#L54) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 38 条 · 义务](行为规范001.lean#L101) · [第 39 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L11) · [第 40 条 · 罚款上限](条文补录101.lean#L65) · [第 42 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 43 条 · 罚款区间](条文补录001.lean#L116) · [第 44 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 45 条 · 罚款区间](数值规则.lean#L37) · [第 46 条 · 条件许可行为](条文补录901.lean#L38) · [第 47 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 48 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 49 条 · 施行日](条文补录001.lean#L129) |
| [吴忠市村庄规划条例](原文/吴忠市村庄规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 法律法规转致](条文补录1001.lean#L39) · [第 3 条 · 释义及其明列示例核对](条文补录9201.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 层级履行核对](条文补录4701.lean#L28) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 7 条 · 直接负责事项](条文补录801.lean#L26) · [第 8 条 · 层级职责核对](条文补录4701.lean#L43) · [第 9 条 · 规划方案核对](条文补录1401.lean#L65) · [第 10 条 · 义务](行为规范001.lean#L108) · [第 11 条 · 统筹职责核对](条文补录2801.lean#L78) · [第 12 条 · 可选行为记录](条文补录9901.lean#L12) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 18 条 · 可选行为记录](条文补录9901.lean#L31) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 20 条 · 数量下限](条文补录101.lean#L76) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 25 条 · 并列行为核对](条文补录2301.lean#L54) · [第 26 条 · 任一情形](条文补录001.lean#L142) · [第 27 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 29 条 · 义务](行为规范001.lean#L112) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 32 条 · 规定要求核对](条文补录1401.lean#L78) · [第 33 条 · 条件义务](条文补录401.lean#L106) · [第 34 条 · 分句条件义务](条文补录601.lean#L27) · [第 35 条 · 义务](行为规范001.lean#L116) · [第 36 条 · 义务](行为规范001.lean#L120) · [第 37 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 38 条 · 日数余量](条文补录001.lean#L161) · [第 39 条 · 日数余量](条文补录001.lean#L178) · [第 40 条 · 期限余量](数值规则.lean#L50) · [第 41 条 · 义务](行为规范001.lean#L124) · [第 42 条 · 规定要求核对](条文补录1401.lean#L91) · [第 43 条 · 会议承办候选逐项核对](条文补录6601.lean#L10) · [第 44 条 · 分句条件义务](条文补录601.lean#L40) · [第 45 条 · 义务](行为规范001.lean#L128) · [第 47 条 · 数量下限](条文补录101.lean#L88) · [第 48 条 · 擅自行为限制](条文补录1301.lean#L104) · [第 49 条 · 条件禁止](条文补录401.lean#L119) · [第 50 条 · 分句条件禁止](条文补录601.lean#L53) · [第 51 条 · 在字限定与同案行为核对](条文补录8101.lean#L26) · [第 52 条 · 义务](行为规范001.lean#L132) · [第 53 条 · 义务](行为规范001.lean#L136) · [第 54 条 · 义务](行为规范001.lean#L140) · [第 55 条 · 加强工作](条文补录1701.lean#L90) · [第 56 条 · 义务](行为规范001.lean#L144) · [第 57 条 · 义务](行为规范001.lean#L148) · [第 58 条 · 并列主体的权利行使](条文补录13101.lean#L11) · [第 59 条 · 处罚转致核对](条文补录3301.lean#L68) · [第 60 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 61 条 · 罚款区间](条文补录001.lean#L193) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 63 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 64 条 · 施行日](条文补录001.lean#L206) |
| [吴忠市极端天气应对条例](原文/吴忠市极端天气应对条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3ba89b61175) | 16 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L108) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 5 条 · 层级职责核对](条文补录4701.lean#L58) · [第 6 条 · 并列三项任务](条文补录1101.lean#L117) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 8 条 · 并列三项任务](条文补录1101.lean#L130) · [第 9 条 · 会同办理](条文补录1201.lean#L39) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 13 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 14 条 · 可选行为逐份记录核对](条文补录9101.lean#L30) · [第 16 条 · 施行日](条文补录001.lean#L219) |
| [吴忠市海绵城市建设管理条例](原文/吴忠市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eda09d4ce2c85) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 同版术语与属类核对](条文补录10801.lean#L29) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 5 条 · 机构职责及分工核对](条文补录8401.lean#L11) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 7 条 · 加强工作](条文补录1701.lean#L103) · [第 8 条 · 条件义务](条文补录401.lean#L132) · [第 9 条 · 征求职责核对](条文补录2801.lean#L91) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 11 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 12 条 · 分项义务](条文补录301.lean#L125) · [第 13 条 · 阶段义务](条文补录501.lean#L28) · [第 14 条 · 义务](行为规范001.lean#L155) · [第 15 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 17 条 · 分项义务](条文补录301.lean#L144) · [第 18 条 · 禁止](行为规范001.lean#L159) · [第 19 条 · 并列义务](条文补录401.lean#L145) · [第 20 条 · 清单许可适用](条文补录2001.lean#L69) · [第 21 条 · 层级履行核对](条文补录4701.lean#L73) · [第 22 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 23 条 · 并列义务](条文补录401.lean#L158) · [第 24 条 · 罚款区间](条文补录001.lean#L232) · [第 25 条 · 罚款区间](条文补录001.lean#L245) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 27 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [28](施行日期.lean#L1) |
