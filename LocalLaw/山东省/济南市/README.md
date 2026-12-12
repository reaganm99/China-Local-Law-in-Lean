# 济南市地方性法规

[返回山东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **83 件**。其中 80 件合计 **3,343 条**，3 件条数待核。已开始 57 件，含 56 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [济南市地方立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e)

按索引 2025-03-24 公布版本，2025-05-01 施行。

> 第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后将地方性法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 39 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](济南市地方立法条例.lean#L13)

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

### [济南市单用途预付卡管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1666f8c8321ca)

索引公布日 2026-09-24。

> 第三十三条　本条例自2026年12月1日起施行。

[第 33 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261201 day

theorem boundary : ¬ started 20261130 ∧ started 20261201 := by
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
| [济南市地方立法条例](原文/济南市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e) | 73 | [39](济南市地方立法条例.lean#L13) |
| [济南市人民代表大会常务委员会讨论决定重大事项的规定](原文/济南市人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd7498b7c4d79) | 24 | [第 18 条 · 期限余量](数值规则.lean#L11) |
| [济南市企业民主管理条例](原文/济南市企业民主管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be) | 68 | [第 14 条 · 期限余量](数值规则.lean#L25) |
| [济南市优化营商环境条例](原文/济南市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b) | 69 | [第 62 条 · 期限余量](数值规则.lean#L40) |
| [济南市保障残疾人合法权益的若干规定](原文/济南市保障残疾人合法权益的若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4efb6fc7b07) | 34 | [第 32 条 · 罚款区间](数值规则.lean#L53) |
| [济南市停车条例](原文/济南市停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588) | 46 | [第 44 条 · 罚款区间](数值规则.lean#L69) |
| [济南市公共场所治安管理办法](原文/济南市公共场所治安管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285904bc1863) | 26 | [第 12 条 · 期限余量](数值规则.lean#L82) |
| [济南市公共场所禁止吸烟的规定](原文/济南市公共场所禁止吸烟的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840056c7f81) | 15 | [第 9 条 · 罚款区间](数值规则.lean#L101) |
| [济南市关于集会游行示威的若干规定](原文/济南市关于集会游行示威的若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4491a234a) | 20 | [第 9 条 · 期限余量](数值规则.lean#L115) |
| [济南市农村公路条例](原文/济南市农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6) | 35 | [第 25 条 · 期限余量](数值规则.lean#L129) |
| [济南市单用途预付卡管理条例](原文/济南市单用途预付卡管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1666f8c8321ca) | 33 | [33](施行日期.lean#L1) |
| [济南市历史文化名城保护条例](原文/济南市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7) | 61 | [第 55 条 · 罚款区间](数值规则.lean#L149) |
| [济南市名泉保护条例](原文/济南市名泉保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20) | 53 | [第 44 条 · 罚款区间](数值规则.lean#L162) |
| [济南市地名管理办法](原文/济南市地名管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1) | 39 | [第 12 条 · 期限余量](数值规则.lean#L175) |
| [济南市城乡规划条例](原文/济南市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713) | 98 | [第 53 条 · 期限余量](数值规则.lean#L188) |
| [济南市城市供水条例](原文/济南市城市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3) | 53 | [第 47 条 · 期限余量](数值规则.lean#L201) |
| [济南市城市公共交通条例](原文/济南市城市公共交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212) | 49 | [第 37 条 · 期限余量](数值规则.lean#L214) |
| [济南市城市市容管理条例](原文/济南市城市市容管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c) | 66 | [第 51 条 · 期限余量](数值规则.lean#L227) |
| [济南市城市建设档案管理规定](原文/济南市城市建设档案管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b143109ea) | 20 | [第 19 条 · 罚款区间](数值规则.lean#L241) |
| [济南市城市轨道交通条例](原文/济南市城市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab) | 65 | [第 58 条 · 罚款区间](数值规则.lean#L254) |
| [济南市城市道路井盖设施管理规定](原文/济南市城市道路井盖设施管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eed4e32ea3) | 17 | [第 13 条 · 罚款区间](数值规则.lean#L271) |
| [济南市城市集中供热管理条例](原文/济南市城市集中供热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3) | 52 | [第 43 条 · 罚款区间](数值规则.lean#L284) |
| [济南市大气污染防治条例](原文/济南市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7) | 44 | [第 41 条 · 罚款区间](数值规则.lean#L297) |
| [济南市妇女权益保障若干规定](原文/济南市妇女权益保障若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de) | 35 | [第 32 条 · 期限余量](数值规则.lean#L310) |
| [济南市山体保护办法](原文/济南市山体保护办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6) | 37 | [第 32 条 · 罚款区间](数值规则.lean#L323) |
| [济南市工会条例](原文/济南市工会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2) | 46 | [第 11 条 · 期限余量](数值规则.lean#L336) |
| [济南市市政设施管理条例](原文/济南市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea) | 79 | [第 75 条 · 罚款区间](数值规则.lean#L351) |
| [济南市户外广告和牌匾标识管理条例](原文/济南市户外广告和牌匾标识管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8) | 49 | [第 40 条 · 期限余量](数值规则.lean#L373) |
| [济南市房屋登记条例](原文/济南市房屋登记条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2) | 87 | [第 72 条 · 期限余量](数值规则.lean#L386) |
| [济南市教育督导条例](原文/济南市教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f042173005) | 21 | [第 13 条 · 期限余量](数值规则.lean#L399) |
| [济南市文明养犬管理条例](原文/济南市文明养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f) | 50 | [第 13 条 · 期限余量](数值规则.lean#L412) |
| [济南市文明行为促进条例](原文/济南市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c) | 47 | [第 36 条 · 罚款区间](数值规则.lean#L427) |
| [济南市文物保护规定](原文/济南市文物保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128526a57121e) | 34 | [第 10 条 · 期限余量](数值规则.lean#L440) |
| [济南市档案管理若干规定](原文/济南市档案管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a9a433a9) | 23 | [第 6 条 · 期限余量](数值规则.lean#L453) |
| [济南市森林资源保护管理办法](原文/济南市森林资源保护管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df) | 36 | [第 8 条 · 期限余量](数值规则.lean#L471) |
| [济南市水土保持条例](原文/济南市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77) | 36 | [第 34 条 · 罚款区间](数值规则.lean#L491) |
| [济南市水土保持管理办法](原文/济南市水土保持管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f227cac580694) | 31 | [第 23 条 · 罚款区间](数值规则.lean#L504) |
| [济南市水资源管理条例](原文/济南市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457) | 43 | [第 40 条 · 罚款区间](数值规则.lean#L517) |
| [济南市河道管理保护条例](原文/济南市河道管理保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d) | 48 | [第 44 条 · 罚款区间](数值规则.lean#L530) |
| [济南市烟草专卖管理条例](原文/济南市烟草专卖管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a) | 34 | [第 21 条 · 期限余量](数值规则.lean#L543) |
| [济南市燃气管理条例](原文/济南市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448) | 50 | [第 30 条 · 期限余量](数值规则.lean#L556) |
| [济南市物业管理条例](原文/济南市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8) | 95 | [第 63 条 · 期限余量](数值规则.lean#L570) |
| [济南市生活垃圾减量与分类管理条例](原文/济南市生活垃圾减量与分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19) | 54 | [第 51 条 · 罚款区间](数值规则.lean#L583) |
| [济南市电力管理条例](原文/济南市电力管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f) | 75 | [第 47 条 · 期限余量](数值规则.lean#L596) |
| [济南市电动自行车消防安全管理规定](原文/济南市电动自行车消防安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f5093f237c45) | 21 | [第 17 条 · 罚款区间](数值规则.lean#L609) |
| [济南市矿产资源管理规定](原文/济南市矿产资源管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e145e8153c) | 28 | [第 11 条 · 期限余量](数值规则.lean#L627) |
| [济南市禁止燃放烟花爆竹的规定](原文/济南市禁止燃放烟花爆竹的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169760bec805e96) | 19 | [第 15 条 · 罚款区间](数值规则.lean#L640) |
| [济南市绩效管理条例](原文/济南市绩效管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685588a5e70d86) | 36 | [第 26 条 · 期限余量](数值规则.lean#L653) |
| [济南市绿化条例](原文/济南市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b) | 58 | [第 47 条 · 期限余量](数值规则.lean#L667) |
| [济南市职业技能鉴定管理条例](原文/济南市职业技能鉴定管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284001357f7d) | 32 | [第 8 条 · 期限余量](数值规则.lean#L681) |
| [济南市节约用水条例](原文/济南市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6) | 41 | [第 37 条 · 罚款区间](数值规则.lean#L699) |
| [济南市行政审批与监督管理协同联动规定](原文/济南市行政审批与监督管理协同联动规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f48aacb1113) | 23 | [第 12 条 · 期限余量](数值规则.lean#L712) |
| [济南市道路交通安全条例](原文/济南市道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7) | 65 | [第 13 条 · 期限余量](数值规则.lean#L725) |
| [济南市防震减灾条例](原文/济南市防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e) | 50 | [第 45 条 · 罚款区间](数值规则.lean#L738) |
| [济南市院前医疗急救条例](原文/济南市院前医疗急救条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d) | 46 | [第 42 条 · 罚款区间](数值规则.lean#L751) |
| [济南市黄河流域水资源节约集约利用规定](原文/济南市黄河流域水资源节约集约利用规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11a84145c09) | 22 | [第 20 条 · 罚款区间](数值规则.lean#L764) |
| [济南高新技术产业开发区条例](原文/济南高新技术产业开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee) | 62 | [第 57 条 · 期限余量](数值规则.lean#L779) |
| [济南市12345市民服务热线条例](原文/济南市12345市民服务热线条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea) | 44 | — |
| [济南市人工影响天气安全管理规定](原文/济南市人工影响天气安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf8b3d973009) | 11 | — |
| [济南市人民代表大会常务委员会关于《济南市人民代表大会常务委员会讨论决定重大事项的规定》等八十件地方性法规适用的决定](原文/济南市人民代表大会常务委员会关于《济南市人民代表大会常务委员会讨论决定重大事项的规定》等八十件地方性法规适用的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979e017b26330) | 待核 | — |
| [济南市促进乡镇企业发展若干规定](原文/济南市促进乡镇企业发展若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e08c581f73) | 21 | — |
| [济南市促进企业技术进步条例](原文/济南市促进企业技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197873148051be1) | 32 | — |
| [济南市保障老年人合法权益若干规定](原文/济南市保障老年人合法权益若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b39cb0a0e) | 33 | — |
| [济南市农村成人教育若干规定](原文/济南市农村成人教育若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d476861388) | 20 | — |
| [济南市城市中小学校校舍场地管理办法](原文/济南市城市中小学校校舍场地管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b5ed60a37) | 29 | — |
| [济南市城市更新条例](原文/济南市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2) | 47 | — |
| [济南市宗教事务管理条例](原文/济南市宗教事务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3554c4dc092c) | 25 | — |
| [济南市实施《中华人民共和国红十字会法》办法](原文/济南市实施《中华人民共和国红十字会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d197d0bdb) | 21 | — |
| [济南市客运出租汽车管理条例](原文/济南市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c27da01843b0f7b122359) | 待核 | — |
| [济南市志愿服务条例](原文/济南市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df9ef91e7d) | 34 | — |
| [济南市性病防治条例](原文/济南市性病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285482f913fe) | 待核 | — |
| [济南市数字经济促进条例](原文/济南市数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156) | 60 | — |
| [济南市旅游促进条例](原文/济南市旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d) | 63 | — |
| [济南市既有多层住宅增设电梯规定](原文/济南市既有多层住宅增设电梯规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f02ce8313ecb) | 22 | — |
| [济南市机动车和非道路移动机械排气污染防治条例](原文/济南市机动车和非道路移动机械排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03) | 36 | — |
| [济南市村集体财务管理条例](原文/济南市村集体财务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4) | 42 | — |
| [济南市气象灾害防御条例](原文/济南市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467) | 43 | — |
| [济南市献血管理若干规定](原文/济南市献血管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4033e230c) | 15 | — |
| [济南市矛盾纠纷预防和多元化解条例](原文/济南市矛盾纠纷预防和多元化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f) | 54 | — |
| [济南市社会治安综合治理条例](原文/济南市社会治安综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b91c10a62) | 37 | — |
| [济南市科学技术进步条例](原文/济南市科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b) | 39 | — |
| [济南市行政村档案管理办法](原文/济南市行政村档案管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d500e11405) | 22 | — |
| [济南市钢结构建筑应用促进条例](原文/济南市钢结构建筑应用促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba466d23642d) | 20 | — |
