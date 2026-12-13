# 新余市地方性法规

[返回江西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **11 件**。其中 11 件合计 **374 条**，0 件条数待核。已开始 11 件，含 318 条规则和 11 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [新余市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299670091070)

索引公布日 2025-10-11，施行日 2026-01-01。

> 第十七条　有下列情形之一的，养犬人应当自相关事项发生之日起十五日内，向公安机关申请办理变更登记：
> （一）地址发生变动的；
> （二）联系方式等信息发生变化的；
> （三）法律、法规规定的其他情况。
> 有下列情形之一的，养犬人应当自相关事项发生之日起十五日内，向公安机关申请办理注销登记：
> （一）将所饲养的犬只转让的；
> （二）将放弃饲养的犬只送交犬只收容留检场所的；
> （三）饲养的犬只死亡或者失踪的；
> （四）法律、法规规定的其他情况。

[第 17 条 · 第一款第（一）项 · 查看 Lean 形式化](新余市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第（一）项。地址变动后，养犬人须在十五日内向公安机关申请变更登记 -/
def addressChangeCompliant (addressChanged appliedToPoliceForChange : Bool) (elapsedDays : Nat) : Prop :=
  addressChanged = true → appliedToPoliceForChange = true ∧ elapsedDays ≤ 15

theorem lateAddressChangeFails (applied : Bool) (days : Nat) (late : 15 < days) :
    ¬ addressChangeCompliant true applied days := by
  intro complies
  exact Nat.not_lt_of_ge (complies rfl).2 late

example : addressChangeCompliant true true 15 := fun _ => ⟨rfl, by decide⟩
example : ¬ addressChangeCompliant true true 16 := lateAddressChangeFails true 16 (by decide)
```

</details>

> 第二十条　禁止携带犬只进入下列公共场所：
> （一）国家机关、群团组织、事业单位等办公场所；
> （二）医院、养老院，学校、幼儿园及其他少年儿童活动场所；
> （三）体育场馆、博物馆、图书馆、影剧院、文物保护单位等公共文化娱乐场所；
> （四）出租汽车、网约车以外的公共交通工具及室内候车场所；
> （五）法律、法规规定的其他场所。
> 前款以外的其他场所的经营者或者管理者，可以划定禁止携带犬只进入的区域，设置禁入标志。

[第 20 条 · 第一款第（四）项 · 查看 Lean 形式化](新余市养犬管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第（四）项。携带犬只不得进入室内候车场所或出租汽车、网约车以外的公共交通工具 -/
def publicTransportDogEntryProhibited
    (withDog indoorWaiting publicVehicle taxi rideHailing : Bool) : Bool :=
  withDog && (indoorWaiting || (publicVehicle && !taxi && !rideHailing))

theorem ordinaryPublicTransportDogEntryProhibited (indoorWaiting : Bool) :
    publicTransportDogEntryProhibited true indoorWaiting true false false = true := by
  cases indoorWaiting <;> rfl

example : publicTransportDogEntryProhibited true true false false false = true := rfl
example : publicTransportDogEntryProhibited true false true true false = false := rfl
example : publicTransportDogEntryProhibited true false true false true = false := rfl
```

</details>

> 第三十四条　本条例自2026年1月1日起施行。

[第 34 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260101 day

theorem boundary : ¬ started 20251231 ∧ started 20260101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [新余市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd29ace12f72)

索引公布日 2022-10-17，施行日 2022-11-01。

> 第八条　公民应当维护公共秩序，遵守下列规范：
> （一）衣着整洁、言行得体；
> （二）依次排队，先出后进，先下后上，靠右行走；
> （三）使用手机等电子设备时保持静音或者控制外放音量；
> （四）观看电影、展览、演出、比赛，参加游园、集会、节庆等公共活动时，服从现场管理；
> （五）爱护和合理使用公共设施；
> （六）携带犬只出户的，应当按照规定佩戴犬牌并采取系犬绳等措施，防止犬只伤人、疾病传播；
> （七）遇到突发事件时，服从现场指挥，配合应急处置，不聚集、不围观；
> （八）其他维护公共秩序的规范。

[第 8 条 · 第（四）项 · 查看 Lean 形式化](新余市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（四）项。参加条文所列公共活动时，应服从现场管理 -/
def violatesEventManagementRule
    (watchingFilm otherCoveredPublicEvent followsOnSiteManagement : Bool) : Bool :=
  (watchingFilm || otherCoveredPublicEvent) && !followsOnSiteManagement

theorem cinemaNoncomplianceViolatesPublicOrder (otherEvent : Bool) :
    violatesEventManagementRule true otherEvent false = true := rfl

example : violatesEventManagementRule false true false = true := rfl
example : violatesEventManagementRule true false true = false := rfl
```

</details>

> 第二十六条　违反本条例第十条第六项规定，驾驶、乘坐电动自行车不佩戴安全头盔的，由公安机关交通管理部门处警告或者二十元罚款。

[第 26 条 · 电动自行车头盔处罚 · 查看 Lean 形式化](新余市文明行为促进条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电动自行车头盔处罚。驾驶或乘坐电动自行车未佩戴安全头盔并违反第十条第六项的，由公安机关交通管理部门处警告或二十元罚款 -/
inductive HelmetSanction where
  | warning
  | fine (yuan : Nat)

def helmetSanctionAllowed
    (electricBicycle driving riding helmet violatesArticle10Item6 : Bool)
    (sanction : HelmetSanction) : Prop :=
  electricBicycle = true ∧ (driving = true ∨ riding = true) ∧ helmet = false ∧
    violatesArticle10Item6 = true ∧
    match sanction with
    | .warning => True
    | .fine amount => amount = 20

theorem electricBicycleHelmetFineIsTwenty
    (electricBicycle driving riding helmet violation : Bool) (yuan : Nat)
    (allowed : helmetSanctionAllowed electricBicycle driving riding helmet violation (.fine yuan)) :
    yuan = 20 :=
  allowed.2.2.2.2

example : helmetSanctionAllowed true false true false true (.fine 20) :=
  ⟨rfl, Or.inr rfl, rfl, rfl, rfl⟩
example : ¬ helmetSanctionAllowed true true false false true (.fine 21) := by
  intro allowed
  exact (by decide : 21 ≠ 20) (electricBicycleHelmetFineIsTwenty true true false false true 21 allowed)
```

</details>

### [新余市立法条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3)

索引公布日 2017-03-28，施行日 2017-03-28。

> 第十六条　提请市人民代表大会或者常务委员会审议的地方性法规案，应当同时提出地方性法规草案文本和说明，并提供必要的参阅资料。修改地方性法规的，还应当提交修改前后的对照文本。
> 地方性法规草案的说明，应当阐明制定或者修改地方性法规的必要性、可行性和主要内容，以及起草过程中对重大分歧意见协调处理等方面的情况。
> 2.  　市人民代表大会立法程序

[第 16 条 · 第一款 · 查看 Lean 形式化](新余市立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。提请市人民代表大会或其常务委员会审议的法规案须提交草案、说明和必要参阅资料；修改案还须提交修改前后对照文本 -/
def legislativeMaterialsComplete
    (amendment draft explanation references comparison : Bool) : Bool :=
  draft && explanation && references && (!amendment || comparison)

theorem missingComparisonFailsForAmendment (draft explanation references : Bool) :
    legislativeMaterialsComplete true draft explanation references false = false := by
  simp [legislativeMaterialsComplete]

example : legislativeMaterialsComplete true true true true true = true := rfl
example : legislativeMaterialsComplete true true true true false = false := rfl
example : legislativeMaterialsComplete false true true true false = true := rfl
```

</details>

> 第四十九条　地方性法规公布后，应当及时在新余市人民代表大会常务委员会公报、新余人大网以及《新余日报》上刊载。
> 在新余市人民代表大会常务委员会公报上刊登的地方性法规文本为标准文本。
> 3.  法规解释

[第 49 条 · 第一款 · 查看 Lean 形式化](新余市立法条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。法规公布后应及时在常委会公报、新余人大网和《新余日报》刊载 -/
def publicationChannelsCompliant
    (promulgated timelyGazette timelyWebsite timelyNewspaper : Bool) : Bool :=
  !promulgated || (timelyGazette && timelyWebsite && timelyNewspaper)

theorem missingTimelyNewspaperPublicationFails (gazette website : Bool) :
    publicationChannelsCompliant true gazette website false = false := by
  simp [publicationChannelsCompliant]

example : publicationChannelsCompliant true true true true = true := rfl
example : publicationChannelsCompliant true true true false = false := rfl
```

</details>

### [新余市颐养之家条例](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f52be348c3fa7)

2021年5月7日通过，2021年6月2日江西省人大常委会批准，2021年6月15日公布，2021年7月1日施行。

> 第十二条（节录）
> 没有配置电梯的，所在楼层不能高于二层。

[第 12 条 · 第二句（节录） · 查看 Lean 形式化](新余市颐养之家条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 输入是设施所在的楼层编号。这里只核对未配置电梯时的楼层上限，
条文第一句的出入、活动、通风、采光和消防安全条件仍需另行审查。 -/
def MeetsFloorRequirement (hasElevator : Bool) (floor : Int) : Prop :=
  hasElevator = false → floor ≤ 2

theorem without_elevator_meets_floor_requirement (floor : Int) :
    MeetsFloorRequirement false floor ↔ floor ≤ 2 := by
  simp [MeetsFloorRequirement]

example : MeetsFloorRequirement false 2 := by
  rw [without_elevator_meets_floor_requirement]
  decide
example : ¬ MeetsFloorRequirement false 3 := by
  rw [without_elevator_meets_floor_requirement]
  decide
example : MeetsFloorRequirement true 3 := by simp [MeetsFloorRequirement]
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [新余市养犬管理条例](原文/新余市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299670091070) | 34 | [第 3 条 · 决定审批主体](条文补录2201.lean#L12) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L43) · [第 8 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 11 条 · 制定编制主体](条文补录2201.lean#L25) · [第 13 条 · 义务](行为规范001.lean#L47) · [第 15 条 · 工作日数余量](条文补录001.lean#L154) · [第 16 条 · 条件义务](条文补录401.lean#L15) · [17](新余市养犬管理条例.lean#L11) · [第 18 条 · 日数余量](条文补录001.lean#L178) · [第 19 条 · 分项义务](条文补录301.lean#L14) · [20](新余市养犬管理条例.lean#L35) · [第 21 条 · 主体许可行为](条文补录901.lean#L12) · [第 22 条 · 同一记录可选事项核对](条文补录6701.lean#L11) · [第 23 条 · 分项义务](条文补录301.lean#L35) · [第 24 条 · 鼓励事项](条文补录1501.lean#L26) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 27 条 · 日数余量](条文补录001.lean#L191) · [第 28 条 · 文书及材料核对](条文补录3001.lean#L12) · [第 30 条 · 罚款区间](条文补录001.lean#L205) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 32 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 33 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [34](施行日期.lean#L1) |
| [新余市文明行为促进条例](原文/新余市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd29ace12f72) | 29 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L81) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 7 条 · 义务](行为规范001.lean#L123) · [8](新余市文明行为促进条例.lean#L11) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 16 条 · 按项核对政策支持](条文补录9301.lean#L47) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 19 条 · 加强工作](条文补录1701.lean#L25) · [第 21 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 22 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 24 条 · 并列行为核对](条文补录2301.lean#L40) · [第 25 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [26](新余市文明行为促进条例.lean#L34) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 28 条 · 另有规定援引核对](条文补录8001.lean#L71) · [第 29 条 · 施行日](条文补录001.lean#L423) |
| [新余市立法条例](原文/新余市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 机关边界与适用事项比对](条文补录14202.lean#L26) · [第 3 条 · 另有规定援引核对](条文补录8001.lean#L101) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 5 条 · 工作措施与目标分列核对](条文补录14802.lean#L12) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 7 条 · 衔接关系核对](条文补录2701.lean#L51) · [第 8 条 · 阶段义务](条文补录501.lean#L54) · [第 9 条 · 阶段义务](条文补录501.lean#L67) · [第 10 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 11 条 · 征求职责核对](条文补录2801.lean#L65) · [第 12 条 · 可选行为记录](条文补录9901.lean#L31) · [第 13 条 · 义务](行为规范001.lean#L141) · [第 14 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [16](新余市立法条例.lean#L11) · [第 17 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 20 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 21 条 · 派员职责核对](条文补录2801.lean#L78) · [第 22 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 24 条 · 可选议事与提交程序](条文补录3101.lean#L82) · [第 25 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L96) · [第 27 条 · 全体过半数核对](条文补录14801.lean#L12) · [第 28 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 29 条 · 条件义务](条文补录401.lean#L54) · [第 30 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 31 条 · 条件许可行为](条文补录901.lean#L51) · [第 32 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 34 条 · 可选议事与提交程序](条文补录3101.lean#L110) · [第 35 条 · 邀请职责核对](条文补录2801.lean#L91) · [第 36 条 · 条件义务](条文补录401.lean#L67) · [第 37 条 · 阶段义务](条文补录501.lean#L80) · [第 38 条 · 报告报送要求](条文补录2401.lean#L24) · [第 39 条 · 数量下限](条文补录101.lean#L35) · [第 40 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 41 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 42 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 43 条 · 过半数](条文补录101.lean#L46) · [第 45 条 · 可选办理方式](条文补录3101.lean#L124) · [第 46 条 · 所列节点之后的承办核对](条文补录10601.lean#L12) · [第 47 条 · 并列行为核对](条文补录2301.lean#L54) · [第 48 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [49](新余市立法条例.lean#L30) · [第 50 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 51 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 52 条 · 义务](行为规范001.lean#L145) · [第 53 条 · 过半数](条文补录101.lean#L61) · [第 54 条 · 报请批准或通过与结果记录](条文补录14803.lean#L13) · [第 57 条 · 义务](行为规范001.lean#L149) · [第 58 条 · 及时办理](条文补录1201.lean#L78) · [第 59 条 · 期限余量](数值规则.lean#L77) · [第 60 条 · 主体许可行为](条文补录901.lean#L64) · [第 61 条 · 可选行为逐份记录核对](条文补录9101.lean#L48) · [第 62 条 · 施行日](条文补录14201.lean#L14) |
| [新余市颐养之家条例](原文/新余市颐养之家条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f52be348c3fa7) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L135) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 8 条 · 鼓励事项](条文补录1501.lean#L96) · [第 9 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 10 条 · 主体许可行为](条文补录901.lean#L77) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [12](新余市颐养之家条例.lean#L13) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 15 条 · 义务](行为规范001.lean#L156) · [第 16 条 · 义务](行为规范001.lean#L160) · [第 17 条 · 义务](行为规范001.lean#L164) · [第 18 条 · 义务](行为规范001.lean#L168) · [第 19 条 · 并列两项任务](条文补录1101.lean#L78) · [第 20 条 · 义务](行为规范001.lean#L172) · [第 21 条 · 义务与禁止](条文补录601.lean#L105) · [第 22 条 · 规定要求核对](条文补录1401.lean#L65) · [第 23 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 24 条 · 义务](行为规范001.lean#L176) · [第 25 条 · 并列义务](条文补录401.lean#L80) · [第 26 条 · 限期指令核对](条文补录2601.lean#L12) · [第 27 条 · 法律法规转致](条文补录1001.lean#L65) · [第 28 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 29 条 · 义务](行为规范001.lean#L180) · [第 30 条 · 施行日](条文补录001.lean#L529) |
| [新余市仙女湖水体保护条例](原文/新余市仙女湖水体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 按项核对列明范围](条文补录9301.lean#L12) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 直接负责事项](条文补录801.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L16) · [第 9 条 · 义务](行为规范001.lean#L20) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 12 条 · 禁止行为](条文补录001.lean#L14) · [第 13 条 · 禁止行为](条文补录001.lean#L32) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 16 条 · 鼓励事项](条文补录1501.lean#L12) · [第 17 条 · 义务](行为规范001.lean#L24) · [第 18 条 · 办理程度核对](条文补录2501.lean#L13) · [第 19 条 · 并列行为核对](条文补录2301.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L28) · [第 21 条 · 普遍禁止](条文补录701.lean#L14) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 24 条 · 义务](行为规范001.lean#L32) · [第 25 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 26 条 · 义务](行为规范001.lean#L36) · [第 27 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 29 条 · 任一情形](条文补录001.lean#L47) · [第 30 条 · 罚款区间](数值规则.lean#L11) · [第 31 条 · 罚款区间](条文补录001.lean#L64) · [第 32 条 · 罚款区间](条文补录001.lean#L85) · [第 33 条 · 罚款区间](条文补录001.lean#L101) · [第 34 条 · 罚款区间](条文补录001.lean#L115) · [第 35 条 · 同版引款前件](条文补录10201.lean#L12) · [第 36 条 · 罚款上限](条文补录101.lean#L13) · [第 37 条 · 罚款区间](条文补录001.lean#L128) · [第 38 条 · 法律法规转致](条文补录1001.lean#L13) · [第 39 条 · 施行日](条文补录001.lean#L141) |
| [新余市农村房屋建设管理条例](原文/新余市农村房屋建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 规划方案核对](条文补录1401.lean#L26) · [第 6 条 · 阶段义务](条文补录501.lean#L15) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 8 条 · 条件义务](条文补录401.lean#L28) · [第 10 条 · 可选申请及提议](条文补录3101.lean#L26) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 12 条 · 任一情形](条文补录001.lean#L221) · [第 13 条 · 可选行为及其限定核对](条文补录7601.lean#L12) · [第 14 条 · 分句条件义务](条文补录601.lean#L27) · [第 15 条 · 数量上限](条文补录101.lean#L24) · [第 16 条 · 义务](行为规范001.lean#L54) · [第 17 条 · 阶段义务](条文补录501.lean#L28) · [第 18 条 · 期限余量](数值规则.lean#L24) · [第 19 条 · 义务](行为规范001.lean#L58) · [第 20 条 · 阶段义务](条文补录501.lean#L41) · [第 21 条 · 完整前件与应办分支](条文补录13201.lean#L11) · [第 22 条 · 条件许可行为](条文补录901.lean#L25) · [第 23 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 24 条 · 义务](行为规范001.lean#L62) · [第 25 条 · 义务](行为规范001.lean#L66) · [第 26 条 · 鼓励事项](条文补录1501.lean#L40) · [第 27 条 · 鼓励事项](条文补录1501.lean#L54) · [第 28 条 · 适用语境与禁止行为](条文补录13801.lean#L11) · [第 29 条 · 公示公开要求](条文补录2401.lean#L11) · [第 30 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 31 条 · 罚款区间](条文补录001.lean#L245) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 33 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 34 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 36 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 37 条 · 施行日](条文补录14401.lean#L14) |
| [新余市城乡供水一体化管理条例](原文/新余市城乡供水一体化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13b7b85a0b77) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 3 条 · 行动优先性核对](条文补录2501.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 会同办理](条文补录1201.lean#L13) · [第 7 条 · 分句条件禁止](条文补录601.lean#L40) · [第 8 条 · 规划方案核对](条文补录1401.lean#L39) · [第 9 条 · 及时办理](条文补录1201.lean#L26) · [第 10 条 · 义务](行为规范001.lean#L73) · [第 11 条 · 条件义务](条文补录401.lean#L41) · [第 12 条 · 会同办理](条文补录1201.lean#L39) · [第 14 条 · 分句条件义务](条文补录601.lean#L53) · [第 15 条 · 分句条件义务](条文补录601.lean#L66) · [第 16 条 · 分项义务](条文补录301.lean#L57) · [第 17 条 · 义务](行为规范001.lean#L77) · [第 18 条 · 主体许可行为](条文补录901.lean#L38) · [第 19 条 · 禁止行为](条文补录001.lean#L258) · [第 21 条 · 任一情形](条文补录001.lean#L277) · [第 23 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 24 条 · 施行日](条文补录001.lean#L292) |
| [新余市孔目江水体保护条例](原文/新余市孔目江水体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L84) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 义务](行为规范001.lean#L88) · [第 8 条 · 并列三项任务](条文补录1101.lean#L13) · [第 9 条 · 并列三项任务](条文补录1101.lean#L26) · [第 10 条 · 并列四项任务](条文补录1101.lean#L39) · [第 11 条 · 并列行为核对](条文补录2301.lean#L26) · [第 12 条 · 会同职责核对](条文补录2801.lean#L26) · [第 13 条 · 义务](行为规范001.lean#L92) · [第 14 条 · 义务](行为规范001.lean#L96) · [第 15 条 · 禁止行为](条文补录001.lean#L305) · [第 16 条 · 禁止行为](条文补录001.lean#L327) · [第 17 条 · 可选行为记录](条文补录9901.lean#L12) · [第 19 条 · 普遍禁止](条文补录701.lean#L40) · [第 20 条 · 义务](行为规范001.lean#L100) · [第 21 条 · 禁止行为](条文补录001.lean#L343) · [第 22 条 · 禁止行为](条文补录001.lean#L360) · [第 23 条 · 义务](行为规范001.lean#L104) · [第 24 条 · 禁止行为](条文补录001.lean#L380) · [第 25 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 26 条 · 明示途径核对](条文补录2701.lean#L12) · [第 27 条 · 村居委员会职责](条文补录701.lean#L53) · [第 28 条 · 义务](行为规范001.lean#L108) · [第 29 条 · 义务](行为规范001.lean#L112) · [第 30 条 · 义务](行为规范001.lean#L116) · [第 31 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 32 条 · 分句条件义务](条文补录601.lean#L79) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 34 条 · 罚款区间](数值规则.lean#L37) · [第 35 条 · 罚款区间](条文补录001.lean#L396) · [第 36 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 37 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 38 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 39 条 · 施行日](条文补录001.lean#L410) |
| [新余市爱国卫生工作条例](原文/新余市爱国卫生工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c78be712c4) | 34 | [第 2 条 · 地域边界与适用事项比对](条文补录14202.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 逐年活动月份核对](条文补录11301.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L130) · [第 7 条 · 义务](行为规范001.lean#L134) · [第 8 条 · 分项义务](条文补录301.lean#L98) · [第 9 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 10 条 · 并列三项任务](条文补录1101.lean#L52) · [第 11 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 12 条 · 组织开展活动](条文补录1701.lean#L51) · [第 13 条 · 加强工作](条文补录1701.lean#L64) · [第 14 条 · 明示途径核对](条文补录2701.lean#L25) · [第 17 条 · 分句条件义务](条文补录601.lean#L92) · [第 18 条 · 鼓励事项](条文补录1501.lean#L68) · [第 24 条 · 并列两项任务](条文补录1101.lean#L65) · [第 25 条 · 督促职责核对](条文补录2801.lean#L39) · [第 26 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 28 条 · 及时办理](条文补录1201.lean#L52) · [第 29 条 · 罚款区间](条文补录001.lean#L436) · [第 30 条 · 罚款区间](数值规则.lean#L51) · [第 31 条 · 另有规定援引核对](条文补录8001.lean#L86) · [第 33 条 · 参照执行与事项核对](条文补录8501.lean#L67) · [第 34 条 · 施行日](条文补录001.lean#L449) |
| [新余市畜禽养殖污染防治条例](原文/新余市畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657accd0e90c89) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L119) · [第 4 条 · 规定要求核对](条文补录1401.lean#L52) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 6 条 · 分工和明示地域核对](条文补录6801.lean#L10) · [第 7 条 · 鼓励事项](条文补录1501.lean#L82) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 11 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 13 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 14 条 · 及时办理](条文补录1201.lean#L65) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 17 条 · 明示途径核对](条文补录2701.lean#L38) · [第 18 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 19 条 · 罚款区间](条文补录001.lean#L462) · [第 20 条 · 罚款区间](条文补录001.lean#L475) · [第 21 条 · 罚款区间](条文补录001.lean#L488) · [第 22 条 · 罚款区间](条文补录001.lean#L501) · [第 23 条 · 罚款区间](数值规则.lean#L64) · [第 24 条 · 法律法规转致](条文补录1001.lean#L52) · [第 26 条 · 施行日](条文补录001.lean#L516) |
| [江西仰天岗国家森林公园保护条例](原文/江西仰天岗国家森林公园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0900b9d11ed7) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 3 条 · 并列义务](条文补录401.lean#L93) · [第 4 条 · 并列原则核对](条文补录1401.lean#L78) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 同一记录可选事项核对](条文补录6701.lean#L43) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 9 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 10 条 · 禁止行为](条文补录001.lean#L542) · [第 11 条 · 罚款区间](条文补录001.lean#L567) · [第 12 条 · 责令事项核对](条文补录2601.lean#L26) · [第 13 条 · 责令事项核对](条文补录2601.lean#L40) · [第 14 条 · 罚款区间](条文补录001.lean#L580) · [第 15 条 · 罚款区间](条文补录001.lean#L593) · [第 16 条 · 罚款区间](条文补录001.lean#L611) · [第 17 条 · 罚款区间](数值规则.lean#L91) · [第 18 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 19 条 · 法律法规转致](条文补录1001.lean#L78) · [第 20 条 · 施行日](条文补录14201.lean#L31) |
