# 吕梁市地方性法规

[返回山西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **27 件**。其中 27 件合计 **931 条**，0 件条数待核。已开始 21 件，含 20 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [吕梁市住宅物业管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8)

国家库镜像公布日 2024-11-27，施行日 2025-05-01。

> 第三十八条　物业服务人应当在物业服务区域的显著位置公示下列信息：
> （一）物业服务人营业执照、项目负责人基本情况、联系方式、物业服务投诉电话；
> （二）物业服务合同约定的服务内容、服务标准、收费项目、收费标准、收费方式等；
> （三）电梯、消防、监控安防、电力等专业设施设备日常维修保养单位的名称、资质、联系方式和应急处置措施等；
> （四）由物业服务人经营、管理的物业共有部分、共用设施设备的经营与收益情况；
> （五）住宅专项维修资金的使用情况；
> （六）其他依照法律、法规和物业服务合同、管理规约应当公布的信息。
> 前款第一项至第三项信息应当长期公示并及时更新；第四项、第五项信息应当每年至少公示一次，公示时间不得少于六十日。

[第 38 条 · 年度公示期限 · 查看 Lean 形式化](吕梁市住宅物业管理条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 考察适用项目在一个年度中只安排一次公示的情形。none 表示没有公示。 -/
def meetsRequirement (notice : Option Nat) : Bool :=
  match notice with
  | none => false
  | some days => decide (60 ≤ days)

theorem first_sufficient_duration (days : Nat) :
    (meetsRequirement (some days) = false ∧
      meetsRequirement (some (days + 1)) = true) ↔ days + 1 = 60 := by
  simp [meetsRequirement]
  omega

example : meetsRequirement none = false := by decide
example : meetsRequirement (some 59) = false := by decide
example : meetsRequirement (some 60) = true := by decide
```

</details>

### [吕梁市水土保持条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6)

索引公布日 2025-08-04。

> 第四十四条　本条例自2025年10月1日起施行。

[第 44 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251001 day

theorem boundary : ¬ started 20250930 ∧ started 20251001 := by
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
| [吕梁市住宅物业管理条例](原文/吕梁市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8) | 60 | [38](吕梁市住宅物业管理条例.lean#L12) |
| [吕梁市中小学校幼儿园规划建设条例](原文/吕梁市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea6a615f5d0c) | 27 | [第 7 条 · 期限余量](数值规则.lean#L11) |
| [吕梁市人民代表大会及其常务委员会立法程序规定](原文/吕梁市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8) | 44 | [第 36 条 · 期限余量](数值规则.lean#L26) |
| [吕梁市停车条例](原文/吕梁市停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a) | 43 | [第 23 条 · 期限余量](数值规则.lean#L39) |
| [吕梁市古树名木保护条例](原文/吕梁市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce) | 39 | [第 33 条 · 罚款区间](数值规则.lean#L60) |
| [吕梁市城市绿化条例](原文/吕梁市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024e9601860af34f0e2973) | 39 | [第 17 条 · 期限余量](数值规则.lean#L76) |
| [吕梁市大气污染防治条例](原文/吕梁市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7559209217a0) | 26 | [第 19 条 · 罚款区间](数值规则.lean#L91) |
| [吕梁市工业固体废物利用条例](原文/吕梁市工业固体废物利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994c3ed9ec259d) | 23 | [第 19 条 · 期限余量](数值规则.lean#L104) |
| [吕梁市扬尘污染防治条例](原文/吕梁市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc) | 42 | [第 34 条 · 罚款区间](数值规则.lean#L118) |
| [吕梁市控制和查处违法建设条例](原文/吕梁市控制和查处违法建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ce922143eb5) | 31 | [第 22 条 · 期限余量](数值规则.lean#L131) |
| [吕梁市文明行为促进条例](原文/吕梁市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e) | 54 | [第 48 条 · 罚款区间](数值规则.lean#L146) |
| [吕梁市机动车和非道路移动机械排气污染防治条例](原文/吕梁市机动车和非道路移动机械排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169faba1fb56f5a) | 33 | [第 28 条 · 罚款区间](数值规则.lean#L159) |
| [吕梁市村民自建房用作经营场所质量安全管理条例](原文/吕梁市村民自建房用作经营场所质量安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd39cf3f35870) | 18 | [第 8 条 · 期限余量](数值规则.lean#L172) |
| [吕梁市柳林泉域水资源保护条例](原文/吕梁市柳林泉域水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf) | 35 | [第 30 条 · 罚款区间](数值规则.lean#L186) |
| [吕梁市横泉水库饮用水水源保护条例](原文/吕梁市横泉水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e013b5281666) | 32 | [第 30 条 · 罚款区间](数值规则.lean#L199) |
| [吕梁市水土保持条例](原文/吕梁市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6) | 44 | [44](施行日期.lean#L1) |
| [吕梁市水污染防治条例](原文/吕梁市水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e03cdda116d7) | 28 | [第 26 条 · 期限余量](数值规则.lean#L212) |
| [吕梁市电动自行车管理条例](原文/吕梁市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d) | 47 | [第 18 条 · 期限余量](数值规则.lean#L226) |
| [吕梁市电梯使用安全条例](原文/吕梁市电梯使用安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169faaa22156fcd) | 27 | [第 24 条 · 罚款区间](数值规则.lean#L240) |
| [吕梁市碛口古镇保护条例](原文/吕梁市碛口古镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e0338a5016bc) | 30 | [第 28 条 · 罚款区间](数值规则.lean#L253) |
| [吕梁市集中供热条例](原文/吕梁市集中供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb) | 57 | [第 24 条 · 期限余量](数值规则.lean#L268) |
| [吕梁市乡村绿化条例](原文/吕梁市乡村绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f7b573c0f73eb) | 25 | — |
| [吕梁市城市道路挖掘管理条例](原文/吕梁市城市道路挖掘管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb44c75012c0) | 19 | — |
| [吕梁市志愿服务条例](原文/吕梁市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819951e05201995a6097dc2f77) | 16 | — |
| [吕梁市河道管理条例](原文/吕梁市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143) | 41 | — |
| [吕梁市禁牧休牧条例](原文/吕梁市禁牧休牧条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd3a4833559ad) | 23 | — |
| [吕梁市非物质文化遗产保护条例](原文/吕梁市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828dd786bab) | 28 | — |
