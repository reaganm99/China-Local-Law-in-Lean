# 通辽市地方性法规

[返回内蒙古自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **20 件**。其中 20 件合计 **522 条**，0 件条数待核。已开始 20 件，含 304 条规则和 8 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [通辽市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612)

按索引 2024-06-06 公布版本，2024-06-06 施行。

> 第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 39 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](通辽市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [通辽市农用地膜污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570269897ae9)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第七条　禁止生产、销售、使用厚度小于0.01毫米且耐候期小于180天，或者其他指标、参数不符合国家标准的农用地膜。

[第 7 条 · 厚度、耐候期与其他国家标准指标 · 查看 Lean 形式化](通辽市农用地膜污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 厚度、耐候期与其他国家标准指标。厚度按微米计，0.01毫米等于10微米；厚度和耐候期均低于界限，或其他指标不合国家标准时，禁止生产、销售和使用。其他指标的合规情况由外部给定。 -/
def filmBanned (thicknessMicrons weatherDays : Nat) (otherStandardsMet : Bool) : Bool :=
  (decide (thicknessMicrons < 10) && decide (weatherDays < 180)) || !otherStandardsMet

theorem bothThresholdsTriggerBan (t d : Nat) (ht : t < 10) (hd : d < 180) :
    filmBanned t d true = true := by
  simp [filmBanned, ht, hd]

example : filmBanned 9 179 true = true := by decide
example : filmBanned 10 179 true = false := by decide
example : filmBanned 10 180 false = true := by decide
```

</details>

> 第八条　农用地膜生产者、销售者应当依法回收废旧农用地膜。
> 农用地膜使用者应当保护和保养耕地，在当年秋季或者第二年春播前回收废旧农用地膜，并及时交售至回收网点或者回收企业，不得随意弃置、掩埋、焚烧或者利用机械设备翻埋于土壤中。
> 回收企业应当将回收的废旧农用地膜全部资源化利用。

[第 8 条 · 使用者回收时点与交售要求 · 查看 Lean 形式化](通辽市农用地膜污染防治条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 使用者回收时点与交售要求。使用者在当年秋季或者次年春播前回收，并及时交售至回收网点或回收企业。按个案给定时点和交售事实。 -/
def userCollectionCompliant (thatAutumn beforeNextSowing timely toOutlet toRecycler : Bool) : Bool :=
  (thatAutumn || beforeNextSowing) && timely && (toOutlet || toRecycler)

theorem lateCollectionFails (toRecycler : Bool) :
    userCollectionCompliant false false true true toRecycler = false := by
  rfl

example : userCollectionCompliant false true true false true = true := by decide
example : userCollectionCompliant true false true false false = false := by decide
```

</details>

> 第九条　农用地膜生产者、销售者，农业生产企业、农民专业合作社等使用者，回收网点和回收企业应当建立相应台账，台账至少保存三年。
> 回收网点和回收企业不得伪造台账、虚报数量或者套取财政补贴资金。

[第 9 条 · 台账建立和保存期限 · 查看 Lean 形式化](通辽市农用地膜污染防治条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 台账建立和保存期限。生产者、销售者、条文列举的使用者、回收网点和回收企业应建立相应台账并保存至少三年。以已保存满的年数输入期限。 -/
def ledgerBreach (coveredActor createdLedger : Bool) (fullYearsRetained : Nat) : Bool :=
  coveredActor && !(createdLedger && decide (3 ≤ fullYearsRetained))

theorem threeYearsSatisfiesRecordDuty :
    ledgerBreach true true 3 = false := by decide

example : ledgerBreach true true 2 = true := by decide
example : ledgerBreach true false 3 = true := by decide
example : ledgerBreach true true 3 = false := by decide
```

</details>

> 第十三条　违反本条例第七条规定，在农业生产过程中使用不符合标准农用地膜的，由市、旗县级人民政府农牧主管部门责令限期改正；逾期未改正的，不得享受农用地膜相关优惠政策。

[第 13 条 · 不符合标准的地膜与相关优惠政策 · 查看 Lean 形式化](通辽市农用地膜污染防治条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不符合标准的地膜与相关优惠政策。农业生产过程使用违反第七条的地膜并经责令限期改正，逾期未改正的，不得享受相关优惠政策。以个案事实给定限期及改正状态。 -/
def excludedFromFilmPreferences (usedInAgriculture violatesArt7 ordered overdueUncorrected : Bool) : Bool :=
  usedInAgriculture && violatesArt7 && ordered && overdueUncorrected

theorem timelyCorrectionAvoidsPolicyExclusion (used violates : Bool) :
    excludedFromFilmPreferences used violates true false = false := by
  simp [excludedFromFilmPreferences]

example : excludedFromFilmPreferences true true true true = true := by decide
example : excludedFromFilmPreferences false true true true = false := by decide
```

</details>

### [通辽市蒙药保护发展条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019661914c6b1e34)

索引公布日 2025-04-10，施行日 2025-04-10。

> 第四条　蒙医药是中医药的重要组成部分。
> 蒙药保护发展应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持标准化、市场化，传承精华、守正创新，发挥蒙药的特色优势，为全民健康服务。

[第 4 条 · 蒙药保护发展方针 · 查看 Lean 形式化](通辽市蒙药保护发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 蒙药保护发展方针。仅建模坚持标准化、市场化这两项并列方针。 -/
def policyPairSatisfied (standardization marketization : Bool) : Bool :=
  standardization && marketization

theorem standardization_without_marketization_insufficient :
    policyPairSatisfied true false = false := rfl

example : policyPairSatisfied true true = true := rfl
example : policyPairSatisfied false true = false := rfl
```

</details>

> 第五条　市、旗县级人民政府应当将蒙药事业纳入国民经济和社会发展规划，制定和落实扶持政策，改革蒙药体制机制，设立蒙药专项经费并列入财政预算，建立部门联席会议制度，打造市域蒙药全产业链，推进蒙药标准化、体系化和信息化建设。

[第 5 条 · 市、旗县级人民政府的蒙药专项经费 · 查看 Lean 形式化](通辽市蒙药保护发展条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、旗县级人民政府的蒙药专项经费。专项经费须设立并列入财政预算；仅核查经费事项。 -/
def specialFundingSatisfied (established budgeted : Bool) : Bool :=
  established && budgeted

theorem earmark_without_budget_insufficient :
    specialFundingSatisfied true false = false := rfl

example : specialFundingSatisfied true true = true := rfl
example : specialFundingSatisfied false true = false := rfl
```

</details>

> 第十二条　蒙药的包装和说明应当以国家通用语言文字为基本的用语用字。

[第 12 条 · 蒙药的包装和说明 · 查看 Lean 形式化](通辽市蒙药保护发展条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 蒙药的包装和说明。包装与说明均以国家通用语言文字为基本用语用字；基本用语由事实输入。 -/
def basicLanguageSatisfied (packageUsesNational instructionsUseNational : Bool) : Bool :=
  packageUsesNational && instructionsUseNational

theorem package_alone_insufficient :
    basicLanguageSatisfied true false = false := rfl

example : basicLanguageSatisfied true true = true := rfl
example : basicLanguageSatisfied false true = false := rfl
```

</details>

### [通辽市肉牛种源管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118ede9977f3b)

索引公布日 2026-09-20。

> 第二十条　本条例自2026年11月1日起施行。

[第 20 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [通辽市人民代表大会及其常务委员会立法条例](原文/通辽市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612) | 70 | [第 4 条 · 清单义务适用](条文补录2001.lean#L13) · [第 5 条 · 义务](行为规范001.lean#L19) · [第 6 条 · 义务](行为规范001.lean#L23) · [第 7 条 · 制定编制主体](条文补录2201.lean#L12) · [第 8 条 · 办理程度核对](条文补录2501.lean#L13) · [第 10 条 · 阶段义务](条文补录501.lean#L15) · [第 13 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 15 条 · 分句条件义务](条文补录601.lean#L14) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 19 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 20 条 · 派员职责核对](条文补录2801.lean#L13) · [第 22 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 23 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 25 条 · 过半数](条文补录101.lean#L13) · [第 26 条 · 分句条件义务](条文补录601.lean#L27) · [第 29 条 · 阶段义务](条文补录501.lean#L28) · [第 33 条 · 派员职责核对](条文补录2801.lean#L26) · [第 34 条 · 条件义务](条文补录401.lean#L15) · [第 38 条 · 报告报送要求](条文补录2401.lean#L11) · [39](通辽市人民代表大会及其常务委员会立法条例.lean#L13) · [第 41 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 43 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 44 条 · 过半数](条文补录101.lean#L26) · [第 45 条 · 可选决策程序](条文补录3101.lean#L68) · [第 46 条 · 可选办理方式](条文补录3101.lean#L82) · [第 48 条 · 日数余量](条文补录001.lean#L14) · [第 50 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 52 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 55 条 · 过半数](条文补录101.lean#L42) · [第 57 条 · 并列行为核对](条文补录2301.lean#L12) · [第 58 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 60 条 · 义务](行为规范001.lean#L27) · [第 63 条 · 条件义务](条文补录401.lean#L28) · [第 64 条 · 报告报送要求](条文补录2401.lean#L24) |
| [通辽市农用地膜污染防治条例](原文/通辽市农用地膜污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570269897ae9) | 16 | [第 4 条 · 遵照依据核对](条文补录2701.lean#L12) · [7](通辽市农用地膜污染防治条例.lean#L11) · [8](通辽市农用地膜污染防治条例.lean#L27) · [9](通辽市农用地膜污染防治条例.lean#L44) · [第 10 条 · 鼓励事项](条文补录1501.lean#L12) · [第 11 条 · 阶段义务](条文补录501.lean#L41) · [13](通辽市农用地膜污染防治条例.lean#L60) · [第 14 条 · 限期指令核对](条文补录2601.lean#L12) · [第 15 条 · 刑事责任分支](条文补录1001.lean#L26) |
| [通辽市蒙药保护发展条例](原文/通辽市蒙药保护发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019661914c6b1e34) | 17 | [4](通辽市蒙药保护发展条例.lean#L11) · [5](通辽市蒙药保护发展条例.lean#L26) · [12](通辽市蒙药保护发展条例.lean#L40) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L208) |
| [通辽市住宅小区公共休闲场地用电安全管理条例](原文/通辽市住宅小区公共休闲场地用电安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056f7c19a7a52) | 17 | [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 7 条 · 并列义务](条文补录401.lean#L41) · [第 8 条 · 义务](行为规范001.lean#L34) · [第 9 条 · 期限余量](数值规则.lean#L11) · [第 10 条 · 分句条件义务](条文补录601.lean#L40) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 14 条 · 禁止行为](条文补录001.lean#L28) · [第 15 条 · 分句条件义务](条文补录601.lean#L66) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 17 条 · 施行日](条文补录001.lean#L49) |
| [通辽市城市供水条例](原文/通辽市城市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3a10142526) | 28 | [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 普遍义务](条文补录701.lean#L14) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 明确事项核对](条文补录3001.lean#L25) · [第 7 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 8 条 · 日数余量](条文补录001.lean#L62) · [第 9 条 · 期限余量](数值规则.lean#L27) · [第 12 条 · 办理管理主体](条文补录2201.lean#L25) · [第 13 条 · 并列义务](条文补录401.lean#L54) · [第 14 条 · 义务](行为规范001.lean#L41) · [第 15 条 · 立即办理](条文补录1201.lean#L13) · [第 16 条 · 提前量](条文补录101.lean#L55) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 18 条 · 工作日数余量](条文补录001.lean#L76) · [第 19 条 · 办理管理主体](条文补录2201.lean#L38) · [第 20 条 · 行动优先性核对](条文补录2501.lean#L26) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 24 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 25 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 28 条 · 施行日](条文补录001.lean#L90) |
| [通辽市城市市容和环境卫生管理条例](原文/通辽市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3) | 52 | [第 4 条 · 职责分工事项](条文补录801.lean#L41) · [第 5 条 · 义务](行为规范001.lean#L48) · [第 7 条 · 义务](行为规范001.lean#L52) · [第 9 条 · 阶段义务](条文补录501.lean#L54) · [第 10 条 · 分项义务](条文补录301.lean#L30) · [第 11 条 · 义务](行为规范001.lean#L56) · [第 12 条 · 擅自行为限制](条文补录1301.lean#L13) · [第 14 条 · 条件义务](条文补录401.lean#L67) · [第 15 条 · 批准或同意等前提](条文补录501.lean#L67) · [第 16 条 · 禁止](行为规范001.lean#L60) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 18 条 · 条件义务](条文补录401.lean#L80) · [第 19 条 · 分句条件义务](条文补录601.lean#L92) · [第 20 条 · 条件下的义务与禁止](条文补录601.lean#L105) · [第 23 条 · 条件义务](条文补录401.lean#L93) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 25 条 · 批准或同意等前提](条文补录501.lean#L80) · [第 27 条 · 分句条件义务](条文补录601.lean#L118) · [第 28 条 · 条件义务](条文补录401.lean#L106) · [第 29 条 · 免费办理](条文补录1201.lean#L26) · [第 30 条 · 义务](行为规范001.lean#L64) · [第 31 条 · 普遍义务](条文补录701.lean#L27) · [第 33 条 · 分句条件义务](条文补录601.lean#L131) · [第 34 条 · 禁止](行为规范001.lean#L68) · [第 36 条 · 禁止行为](条文补录001.lean#L103) · [第 38 条 · 办理管理主体](条文补录2201.lean#L51) · [第 40 条 · 条件义务](条文补录401.lean#L119) · [第 42 条 · 普遍禁止](条文补录701.lean#L40) · [第 47 条 · 罚款区间](条文补录001.lean#L124) · [第 48 条 · 罚款区间](数值规则.lean#L40) · [第 49 条 · 罚款区间](条文补录001.lean#L139) · [第 50 条 · 罚款区间](条文补录001.lean#L156) · [第 51 条 · 列举行为择一核对](条文补录4201.lean#L11) |
| [通辽市城市排水条例](原文/通辽市城市排水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830) | 42 | [第 2 条 · 地域和事项](条文补录301.lean#L49) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 8 条 · 规划方案核对](条文补录1401.lean#L26) · [第 9 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 12 条 · 标准规范核对](条文补录1401.lean#L39) · [第 13 条 · 并列三项任务](条文补录1101.lean#L13) · [第 14 条 · 并列义务](条文补录401.lean#L132) · [第 15 条 · 普遍禁止](条文补录701.lean#L53) · [第 16 条 · 期限余量](数值规则.lean#L59) · [第 18 条 · 分项义务](条文补录301.lean#L65) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 22 条 · 制定编制主体](条文补录2201.lean#L64) · [第 23 条 · 义务](行为规范001.lean#L75) · [第 25 条 · 义务](行为规范001.lean#L79) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 27 条 · 办理管理主体](条文补录2201.lean#L77) · [第 28 条 · 分项义务](条文补录301.lean#L85) · [第 29 条 · 鼓励事项](条文补录1501.lean#L26) · [第 30 条 · 义务](行为规范001.lean#L83) · [第 31 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 33 条 · 义务](行为规范001.lean#L87) · [第 34 条 · 阶段义务](条文补录501.lean#L93) · [第 35 条 · 条件下的义务与禁止](条文补录601.lean#L157) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 39 条 · 罚款区间](条文补录001.lean#L174) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L52) |
| [通辽市城市行道树管理条例](原文/通辽市城市行道树管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019dadad18bc01f7) | 22 | [第 2 条 · 地域和事项](条文补录301.lean#L105) · [第 4 条 · 并列两项任务](条文补录1101.lean#L26) · [第 5 条 · 职责分工事项](条文补录801.lean#L71) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 8 条 · 会同办理](条文补录1201.lean#L39) · [第 9 条 · 义务](行为规范001.lean#L94) · [第 11 条 · 禁止](行为规范001.lean#L98) · [第 12 条 · 禁止](行为规范001.lean#L102) · [第 13 条 · 禁止](行为规范001.lean#L106) · [第 14 条 · 期限余量](数值规则.lean#L73) · [第 15 条 · 工作日数余量](条文补录001.lean#L187) · [第 16 条 · 禁止行为](条文补录001.lean#L201) · [第 17 条 · 并列义务](条文补录401.lean#L145) · [第 19 条 · 倍数罚款](条文补录101.lean#L66) · [第 20 条 · 罚款区间](条文补录001.lean#L222) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 22 条 · 施行日](条文补录001.lean#L235) |
| [通辽市大气污染防治条例](原文/通辽市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570166b03815) | 27 | [第 2 条 · 地域和事项](条文补录301.lean#L123) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 6 条 · 分项义务](条文补录301.lean#L139) · [第 7 条 · 分项义务](条文补录301.lean#L166) · [第 8 条 · 分项义务](条文补录301.lean#L189) · [第 9 条 · 及时办理](条文补录1201.lean#L52) · [第 13 条 · 数量下限](条文补录101.lean#L80) · [第 14 条 · 分项义务](条文补录301.lean#L216) · [第 15 条 · 义务](行为规范001.lean#L113) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 19 条 · 分句条件义务](条文补录601.lean#L170) · [第 20 条 · 义务](行为规范001.lean#L117) · [第 24 条 · 罚款区间](条文补录001.lean#L248) · [第 25 条 · 罚款区间](数值规则.lean#L91) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L78) |
| [通辽市政务服务便民热线条例](原文/通辽市政务服务便民热线条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d1f8b818c3) | 26 | [第 2 条 · 地域和事项](条文补录301.lean#L235) · [第 5 条 · 并列两项任务](条文补录1101.lean#L39) · [第 6 条 · 直接负责事项](条文补录801.lean#L86) · [第 12 条 · 义务](行为规范001.lean#L124) · [第 13 条 · 义务](行为规范001.lean#L128) · [第 14 条 · 义务](行为规范001.lean#L132) · [第 15 条 · 分句条件义务](条文补录601.lean#L183) · [第 18 条 · 分项义务](条文补录301.lean#L251) · [第 19 条 · 任一情形](条文补录001.lean#L267) · [第 20 条 · 义务](行为规范001.lean#L136) · [第 21 条 · 义务](行为规范001.lean#L140) · [第 22 条 · 义务](行为规范001.lean#L144) · [第 23 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 24 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 25 条 · 任一情形](条文补录001.lean#L285) · [第 26 条 · 施行日](条文补录001.lean#L303) |
| [通辽市早夜市管理条例](原文/通辽市早夜市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b494cc3bd17b5) | 12 | [第 4 条 · 并列四项任务](条文补录1101.lean#L52) · [第 5 条 · 统筹职责核对](条文补录2801.lean#L39) · [第 7 条 · 分项义务](条文补录301.lean#L272) · [第 8 条 · 分项义务](条文补录301.lean#L293) · [第 9 条 · 禁止行为](条文补录001.lean#L316) · [第 11 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 12 条 · 施行日](条文补录001.lean#L340) |
| [通辽市极端天气应对条例](原文/通辽市极端天气应对条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f284bfa2ea0) | 24 | [第 2 条 · 地域和事项](条文补录301.lean#L315) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 7 条 · 并列两项任务](条文补录1101.lean#L65) · [第 8 条 · 并列两项任务](条文补录1101.lean#L78) · [第 9 条 · 制定文件](条文补录1601.lean#L90) · [第 11 条 · 义务](行为规范001.lean#L151) · [第 12 条 · 并列四项任务](条文补录1101.lean#L91) · [第 15 条 · 立即办理](条文补录1201.lean#L65) · [第 17 条 · 清单许可适用](条文补录2001.lean#L27) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 20 条 · 任一情形](条文补录001.lean#L353) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L117) |
| [通辽市校外托管机构管理条例](原文/通辽市校外托管机构管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29a343731138) | 26 | [第 6 条 · 义务](行为规范001.lean#L158) · [第 7 条 · 义务](行为规范001.lean#L162) · [第 8 条 · 分项义务](条文补录301.lean#L332) · [第 10 条 · 义务](行为规范001.lean#L166) · [第 12 条 · 义务](行为规范001.lean#L170) · [第 13 条 · 义务](行为规范001.lean#L174) · [第 14 条 · 根据实际情况办理](条文补录1801.lean#L77) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 16 条 · 分项禁止](条文补录301.lean#L352) · [第 18 条 · 主体权利行使](条文补录901.lean#L12) · [第 22 条 · 罚款区间](数值规则.lean#L104) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 26 条 · 施行日](条文补录001.lean#L369) |
| [通辽市沙化土地治理条例](原文/通辽市沙化土地治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05702cc15382d) | 22 | [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 7 条 · 实施事项](条文补录1701.lean#L25) · [第 8 条 · 组织职责核对](条文补录2801.lean#L52) · [第 10 条 · 分句条件义务](条文补录601.lean#L196) · [第 12 条 · 义务](行为规范001.lean#L181) · [第 15 条 · 许可条件与依据](条文补录2101.lean#L25) · [第 16 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 18 条 · 禁止行为](条文补录001.lean#L382) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L156) |
| [通辽市移风易俗条例](原文/通辽市移风易俗条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a641243e42e3d) | 27 | [第 2 条 · 地域和事项](条文补录301.lean#L373) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 7 条 · 并列两项任务](条文补录1101.lean#L104) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 13 条 · 义务](行为规范001.lean#L188) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 21 条 · 并列两项任务](条文补录1101.lean#L117) · [第 22 条 · 义务](行为规范001.lean#L192) · [第 23 条 · 鼓励事项](条文补录1501.lean#L68) · [第 24 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 26 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 27 条 · 施行日](条文补录001.lean#L407) |
| [通辽市罕山国家级自然保护区条例](原文/通辽市罕山国家级自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196618f7a9f1e02) | 18 | [第 3 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L52) · [第 5 条 · 加强工作](条文补录1701.lean#L38) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 10 条 · 批准或同意等前提](条文补录501.lean#L106) · [第 12 条 · 罚款区间](数值规则.lean#L117) · [第 13 条 · 任一情形](条文补录001.lean#L420) · [第 14 条 · 罚款区间](条文补录001.lean#L437) · [第 15 条 · 列举行为行政处分核对](条文补录3401.lean#L26) |
| [通辽市肉牛种源管理条例](原文/通辽市肉牛种源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118ede9977f3b) | 20 | [第 2 条 · 地域和事项](条文补录301.lean#L390) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 7 条 · 加强工作](条文补录1701.lean#L51) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 9 条 · 并列行为核对](条文补录2301.lean#L26) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 11 条 · 阶段义务](条文补录501.lean#L119) · [第 14 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 15 条 · 禁止行为](条文补录001.lean#L454) · [第 16 条 · 并列义务](条文补录401.lean#L158) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L169) · [20](施行日期.lean#L1) |
| [通辽市蒙医正骨保护条例](原文/通辽市蒙医正骨保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601966190811c4975) | 16 | [第 5 条 · 分项义务](条文补录301.lean#L407) · [第 6 条 · 分项义务](条文补录301.lean#L433) · [第 8 条 · 职责分工事项](条文补录801.lean#L146) · [第 9 条 · 全部条件](条文补录001.lean#L477) · [第 11 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 12 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 14 条 · 倍数罚款](条文补录101.lean#L101) · [第 15 条 · 列举情形择一核对](条文补录4201.lean#L39) |
| [通辽市蒙古族音乐类非物质文化遗产保护条例](原文/通辽市蒙古族音乐类非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190952c593616d1) | 23 | [第 2 条 · 地域和事项](条文补录301.lean#L460) · [第 5 条 · 分项义务](条文补录301.lean#L476) · [第 6 条 · 分项义务](条文补录301.lean#L497) · [第 7 条 · 义务](行为规范001.lean#L199) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 14 条 · 条件禁止](条文补录401.lean#L171) · [第 18 条 · 罚款区间](数值规则.lean#L130) · [第 19 条 · 罚款区间](条文补录001.lean#L494) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 22 条 · 处罚转致核对](条文补录3301.lean#L40) |
| [通辽市饮用水水源保护条例](原文/通辽市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05701f21d381b) | 17 | [第 2 条 · 地域和事项](条文补录301.lean#L523) · [第 5 条 · 分项义务](条文补录301.lean#L539) · [第 6 条 · 鼓励事项](条文补录1501.lean#L138) · [第 7 条 · 分项义务](条文补录301.lean#L565) · [第 8 条 · 分项义务](条文补录301.lean#L587) · [第 10 条 · 职责分工事项](条文补录801.lean#L161) · [第 11 条 · 会同分工核对](条文补录4401.lean#L12) · [第 13 条 · 禁止](行为规范001.lean#L12) · [第 14 条 · 及时办理](条文补录1201.lean#L78) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L221) |
