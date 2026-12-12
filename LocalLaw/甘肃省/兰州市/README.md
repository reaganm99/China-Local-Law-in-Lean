# 兰州市地方性法规

[返回甘肃省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **44 件**。其中 44 件合计 **2,033 条**，0 件条数待核。已开始 31 件，含 30 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [兰州牛肉拉面产业促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a)

2026年6月23日通过，2026年9月23日甘肃省人大常委会批准。

> 第二十三条　市、县（区）人民政府市场监管部门应当对兰州牛肉拉面产品进行定期或者不定期的抽样检验，向社会公布检验结果。
> 兰州牛肉拉面生产经营者应当依法对其生产的兰州牛肉拉面产品开展食品检验，经检验不符合食品安全标准的，不得销售，并依法处置。

[第 23 条 · 第二款 · 查看 Lean 形式化](兰州牛肉拉面产业促进条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive Inspection where
  | notInspected
  | meetsStandard
  | failsStandard

def meetsInspectionRule (result : Inspection) (sold lawfullyDisposed : Bool) : Prop :=
  match result with
  | .notInspected => False
  | .meetsStandard => True
  | .failsStandard => sold = false ∧ lawfullyDisposed = true

theorem failed_inspection_iff (sold lawfullyDisposed : Bool) :
    meetsInspectionRule .failsStandard sold lawfullyDisposed ↔
      sold = false ∧ lawfullyDisposed = true := by
  rfl

example : ¬ meetsInspectionRule .notInspected false false := by
  unfold meetsInspectionRule
  decide

example : meetsInspectionRule .meetsStandard true false := by
  unfold meetsInspectionRule
  decide

example : meetsInspectionRule .failsStandard false true := by
  unfold meetsInspectionRule
  decide

example : ¬ meetsInspectionRule .failsStandard true true := by
  unfold meetsInspectionRule
  decide

example : ¬ meetsInspectionRule .failsStandard false false := by
  unfold meetsInspectionRule
  decide
```

</details>

### [兰州市黄河文化保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53)

索引公布日 2026-10-14。

> 第五十四条　本条例自2026年12月1日起施行。

[第 54 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [兰州牛肉拉面产业促进条例](原文/兰州牛肉拉面产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a) | 46 | [23](兰州牛肉拉面产业促进条例.lean#L16) |
| [兰州市中小学生人身伤害事故预防与处理条例](原文/兰州市中小学生人身伤害事故预防与处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4f5888614b1) | 51 | [第 25 条 · 期限余量](数值规则.lean#L11) |
| [兰州市什川古梨树保护条例](原文/兰州市什川古梨树保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a) | 35 | [第 31 条 · 罚款区间](数值规则.lean#L24) |
| [兰州市供水条例](原文/兰州市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2) | 60 | [第 10 条 · 期限余量](数值规则.lean#L37) |
| [兰州市供热用热条例](原文/兰州市供热用热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00) | 54 | [第 51 条 · 罚款区间](数值规则.lean#L51) |
| [兰州市公共场所控制吸烟条例](原文/兰州市公共场所控制吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4ea110935b0) | 29 | [第 24 条 · 罚款区间](数值规则.lean#L64) |
| [兰州市养犬管理条例](原文/兰州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1) | 53 | [第 26 条 · 期限余量](数值规则.lean#L77) |
| [兰州市养老服务条例](原文/兰州市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c) | 69 | [第 25 条 · 期限余量](数值规则.lean#L90) |
| [兰州市南北两山绿化管理条例](原文/兰州市南北两山绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d) | 47 | [第 37 条 · 罚款区间](数值规则.lean#L104) |
| [兰州市城乡规划条例](原文/兰州市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d) | 80 | [第 40 条 · 期限余量](数值规则.lean#L117) |
| [兰州市城市公共汽车客运管理条例](原文/兰州市城市公共汽车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29) | 51 | [第 41 条 · 期限余量](数值规则.lean#L130) |
| [兰州市城市园林绿化管理办法](原文/兰州市城市园林绿化管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d602722a3176) | 27 | [第 23 条 · 罚款区间](数值规则.lean#L144) |
| [兰州市城市市容和环境卫生管理办法](原文/兰州市城市市容和环境卫生管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b) | 44 | [第 31 条 · 罚款区间](数值规则.lean#L165) |
| [兰州市城市节约用水管理办法](原文/兰州市城市节约用水管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1135451b19a0) | 24 | [第 21 条 · 罚款区间](数值规则.lean#L178) |
| [兰州市大气污染防治条例](原文/兰州市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3) | 69 | [第 65 条 · 罚款区间](数值规则.lean#L194) |
| [兰州市客运出租汽车管理条例](原文/兰州市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34) | 64 | [第 11 条 · 期限余量](数值规则.lean#L207) |
| [兰州市市政设施管理条例](原文/兰州市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8) | 58 | [第 54 条 · 罚款区间](数值规则.lean#L221) |
| [兰州市无公害蔬菜管理条例](原文/兰州市无公害蔬菜管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99) | 43 | [第 35 条 · 罚款区间](数值规则.lean#L234) |
| [兰州市气象灾害防御条例](原文/兰州市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf) | 52 | [第 51 条 · 罚款区间](数值规则.lean#L247) |
| [兰州市清真食品管理办法](原文/兰州市清真食品管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f86dc93908) | 15 | [第 10 条 · 罚款区间](数值规则.lean#L260) |
| [兰州市烟花爆竹安全管理条例](原文/兰州市烟花爆竹安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4f368613616) | 38 | [第 35 条 · 罚款区间](数值规则.lean#L277) |
| [兰州市燃气管理条例](原文/兰州市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b) | 50 | [第 14 条 · 期限余量](数值规则.lean#L290) |
| [兰州市爱国卫生条例](原文/兰州市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515) | 50 | [第 42 条 · 期限余量](数值规则.lean#L303) |
| [兰州市物业管理条例](原文/兰州市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1) | 84 | [第 34 条 · 期限余量](数值规则.lean#L317) |
| [兰州市科学技术进步条例](原文/兰州市科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e) | 55 | [第 23 条 · 期限余量](数值规则.lean#L330) |
| [兰州市药品和医疗器械流通监督管理条例](原文/兰州市药品和医疗器械流通监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58) | 64 | [第 51 条 · 罚款区间](数值规则.lean#L344) |
| [兰州市轨道交通条例](原文/兰州市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70) | 67 | [第 38 条 · 期限余量](数值规则.lean#L357) |
| [兰州市道路交通安全管理若干规定](原文/兰州市道路交通安全管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710) | 35 | [第 24 条 · 罚款区间](数值规则.lean#L371) |
| [兰州市黄河文化保护条例](原文/兰州市黄河文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53) | 54 | [54](施行日期.lean#L1) |
| [兰州市黄河风情线大景区保护管理条例](原文/兰州市黄河风情线大景区保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7) | 54 | [第 47 条 · 罚款区间](数值规则.lean#L385) |
| [连城国家级自然保护区条例](原文/连城国家级自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec094fc4f0324) | 27 | [第 21 条 · 罚款区间](数值规则.lean#L398) |
| [兰州市保护城市重点公共绿地的规定](原文/兰州市保护城市重点公共绿地的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f67c22d8d) | 11 | — |
| [兰州市保障重点工程建设若干规定](原文/兰州市保障重点工程建设若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed16e62cd7) | 21 | — |
| [兰州市全民义务植树办法](原文/兰州市全民义务植树办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d11426b170f60) | 20 | — |
| [兰州市地方立法条例](原文/兰州市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef) | 68 | — |
| [兰州市城市安全发展条例](原文/兰州市城市安全发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961) | 74 | — |
| [兰州市文明城市建设促进条例](原文/兰州市文明城市建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb) | 55 | — |
| [兰州市机动车排气污染防治条例](原文/兰州市机动车排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03dbb30df764d) | 34 | — |
| [兰州市殡葬管理办法](原文/兰州市殡葬管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a3e3d19a1) | 29 | — |
| [兰州市河道管理条例](原文/兰州市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c) | 41 | — |
| [兰州市田字型基层治理促进条例](原文/兰州市田字型基层治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082) | 38 | — |
| [兰州市航道管理条例](原文/兰州市航道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d113af81b19f8) | 31 | — |
| [兰州经济技术开发区条例](原文/兰州经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128073e70490a) | 28 | — |
| [兰州高新技术产业开发区条例](原文/兰州高新技术产业开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7795537fe) | 34 | — |
