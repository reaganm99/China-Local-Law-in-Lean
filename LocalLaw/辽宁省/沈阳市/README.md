# 沈阳市地方性法规

[返回辽宁省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **69 件**。其中 69 件合计 **2,747 条**，0 件条数待核。已开始 49 件，含 48 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [沈阳市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff)

按索引 2025-04-01 公布版本，2025-05-01 施行。

> 第四十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 49 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](沈阳市制定地方性法规条例.lean#L13)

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

### [沈阳市建筑市场管理条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2)

索引公布日 2026-01-30。

> 第四十条　本条例自2026年3月1日起施行。

[第 40 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [沈阳市制定地方性法规条例](原文/沈阳市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff) | 77 | [49](沈阳市制定地方性法规条例.lean#L13) |
| [沈阳历史文化名城保护条例](原文/沈阳历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f8f13abd) | 37 | [第 35 条 · 罚款区间](数值规则.lean#L11) |
| [沈阳市住房公积金管理条例](原文/沈阳市住房公积金管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831) | 42 | [第 10 条 · 期限余量](数值规则.lean#L24) |
| [沈阳市公路路政管理条例](原文/沈阳市公路路政管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1) | 44 | [第 29 条 · 罚款区间](数值规则.lean#L37) |
| [沈阳市养犬管理条例](原文/沈阳市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d51e513e) | 24 | [第 14 条 · 期限余量](数值规则.lean#L50) |
| [沈阳市再生资源回收利用管理条例](原文/沈阳市再生资源回收利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90) | 39 | [第 36 条 · 罚款区间](数值规则.lean#L63) |
| [沈阳市农田水利设施条例](原文/沈阳市农田水利设施条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128208871622b) | 26 | [第 21 条 · 罚款区间](数值规则.lean#L76) |
| [沈阳市劳动争议调解条例](原文/沈阳市劳动争议调解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534) | 35 | [第 26 条 · 期限余量](数值规则.lean#L91) |
| [沈阳市国民经济和社会发展计划审批监督条例](原文/沈阳市国民经济和社会发展计划审批监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e815a1db5) | 21 | [第 13 条 · 期限余量](数值规则.lean#L104) |
| [沈阳市地上不可移动文物和地下文物保护条例](原文/沈阳市地上不可移动文物和地下文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efc7e42f95) | 22 | [第 15 条 · 期限余量](数值规则.lean#L117) |
| [沈阳市地铁建设与运营管理条例](原文/沈阳市地铁建设与运营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b) | 54 | [第 52 条 · 罚款区间](数值规则.lean#L130) |
| [沈阳市城乡规划条例](原文/沈阳市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143) | 43 | [第 11 条 · 期限余量](数值规则.lean#L143) |
| [沈阳市城市供水用水管理条例](原文/沈阳市城市供水用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c) | 59 | [第 47 条 · 罚款区间](数值规则.lean#L156) |
| [沈阳市城市公共汽车客运管理条例](原文/沈阳市城市公共汽车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234) | 51 | [第 47 条 · 罚款区间](数值规则.lean#L169) |
| [沈阳市城市市容和环境卫生管理条例](原文/沈阳市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd) | 70 | [第 54 条 · 罚款区间](数值规则.lean#L184) |
| [沈阳市城市建设档案管理条例](原文/沈阳市城市建设档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf) | 42 | [第 36 条 · 罚款区间](数值规则.lean#L197) |
| [沈阳市城市房屋租赁管理条例](原文/沈阳市城市房屋租赁管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9025239aa) | 27 | [第 9 条 · 期限余量](数值规则.lean#L210) |
| [沈阳市城市排水管理条例](原文/沈阳市城市排水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd) | 45 | [第 17 条 · 期限余量](数值规则.lean#L223) |
| [沈阳市城市机动车停车条例](原文/沈阳市城市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf) | 49 | [第 23 条 · 期限余量](数值规则.lean#L236) |
| [沈阳市城市绿化条例](原文/沈阳市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45) | 52 | [第 18 条 · 期限余量](数值规则.lean#L251) |
| [沈阳市城市道路管理条例](原文/沈阳市城市道路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e) | 46 | [第 13 条 · 期限余量](数值规则.lean#L265) |
| [沈阳市多规合一条例](原文/沈阳市多规合一条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882b325d1178d) | 36 | [第 17 条 · 期限余量](数值规则.lean#L278) |
| [沈阳市大气污染防治条例](原文/沈阳市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db) | 57 | [第 49 条 · 罚款区间](数值规则.lean#L291) |
| [沈阳市学前教育条例](原文/沈阳市学前教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1) | 38 | [第 12 条 · 期限余量](数值规则.lean#L304) |
| [沈阳市安全生产条例](原文/沈阳市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21) | 56 | [第 50 条 · 期限余量](数值规则.lean#L320) |
| [沈阳市居家养老服务条例](原文/沈阳市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0) | 33 | [第 31 条 · 罚款区间](数值规则.lean#L336) |
| [沈阳市工业热力管理条例](原文/沈阳市工业热力管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc344c3d2f) | 28 | [第 17 条 · 期限余量](数值规则.lean#L349) |
| [沈阳市工会劳动法律监督条例](原文/沈阳市工会劳动法律监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802089a4397) | 24 | [第 14 条 · 期限余量](数值规则.lean#L362) |
| [沈阳市市政基础设施工程质量管理条例](原文/沈阳市市政基础设施工程质量管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb4c6c2a23d6) | 28 | [第 25 条 · 罚款区间](数值规则.lean#L375) |
| [沈阳市建筑市场管理条例](原文/沈阳市建筑市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2) | 40 | [40](施行日期.lean#L1) |
| [沈阳市控制吸烟条例](原文/沈阳市控制吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5911e5a93ea6) | 28 | [第 23 条 · 罚款区间](数值规则.lean#L392) |
| [沈阳市政务数据资源共享开放条例](原文/沈阳市政务数据资源共享开放条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747aee1d6309f8) | 38 | [第 26 条 · 期限余量](数值规则.lean#L405) |
| [沈阳市故宫、福陵和昭陵保护条例](原文/沈阳市故宫、福陵和昭陵保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128022a9f43bd) | 36 | [第 28 条 · 罚款区间](数值规则.lean#L419) |
| [沈阳市文明行为促进条例](原文/沈阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895) | 41 | [第 37 条 · 罚款区间](数值规则.lean#L432) |
| [沈阳市档案管理条例](原文/沈阳市档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad) | 35 | [第 29 条 · 罚款区间](数值规则.lean#L445) |
| [沈阳市民用建筑供热用热管理条例](原文/沈阳市民用建筑供热用热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167) | 44 | [第 43 条 · 罚款区间](数值规则.lean#L458) |
| [沈阳市民用建筑节能条例](原文/沈阳市民用建筑节能条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc) | 39 | [第 33 条 · 罚款区间](数值规则.lean#L471) |
| [沈阳市水污染防治条例](原文/沈阳市水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711) | 64 | [第 59 条 · 罚款区间](数值规则.lean#L484) |
| [沈阳市湿地保护条例](原文/沈阳市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a2b2d4755571) | 33 | [第 30 条 · 罚款区间](数值规则.lean#L497) |
| [沈阳市燃气管理条例](原文/沈阳市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2) | 42 | [第 13 条 · 期限余量](数值规则.lean#L511) |
| [沈阳市物业管理条例](原文/沈阳市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0) | 55 | [第 10 条 · 期限余量](数值规则.lean#L525) |
| [沈阳市生活垃圾管理条例](原文/沈阳市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aea10a11) | 33 | [第 30 条 · 罚款区间](数值规则.lean#L538) |
| [沈阳市电梯安全条例](原文/沈阳市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861) | 49 | [第 26 条 · 期限余量](数值规则.lean#L551) |
| [沈阳市社会信用条例](原文/沈阳市社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c) | 48 | [第 38 条 · 期限余量](数值规则.lean#L564) |
| [沈阳市耕地质量保护条例](原文/沈阳市耕地质量保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aed60a17) | 30 | [第 26 条 · 罚款区间](数值规则.lean#L579) |
| [沈阳市职业卫生监督管理条例](原文/沈阳市职业卫生监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1) | 45 | [第 11 条 · 期限余量](数值规则.lean#L592) |
| [沈阳市邮政管理条例](原文/沈阳市邮政管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8) | 40 | [第 19 条 · 期限余量](数值规则.lean#L610) |
| [沈阳市防御雷电灾害条例](原文/沈阳市防御雷电灾害条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919) | 35 | [第 18 条 · 期限余量](数值规则.lean#L625) |
| [沈阳市集体合同条例](原文/沈阳市集体合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3) | 37 | [第 33 条 · 期限余量](数值规则.lean#L639) |
| [沈阳市义务教育条例](原文/沈阳市义务教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d) | 36 | — |
| [沈阳市优化营商环境条例](原文/沈阳市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b) | 60 | — |
| [沈阳市促进中小企业发展条例](原文/沈阳市促进中小企业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800b6c2421b) | 40 | — |
| [沈阳市公共体育设施条例](原文/沈阳市公共体育设施条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21d17eee19dd) | 27 | — |
| [沈阳市城市地下空间开发利用管理条例](原文/沈阳市城市地下空间开发利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93) | 36 | — |
| [沈阳市城市社区建设促进条例](原文/沈阳市城市社区建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68) | 38 | — |
| [沈阳市妇女权益保障条例](原文/沈阳市妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232dc26538) | 22 | — |
| [沈阳市志愿服务条例](原文/沈阳市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7) | 50 | — |
| [沈阳市技术市场条例](原文/沈阳市技术市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286473452363) | 24 | — |
| [沈阳市教育督导条例](原文/沈阳市教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edb0da2d6f) | 21 | — |
| [沈阳市数字经济促进条例](原文/沈阳市数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089) | 41 | — |
| [沈阳市林地建设保护条例](原文/沈阳市林地建设保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0ad08e0b61c6b) | 31 | — |
| [沈阳市残疾人保障条例](原文/沈阳市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21c8a31719ca) | 31 | — |
| [沈阳市气象灾害防御条例](原文/沈阳市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7) | 44 | — |
| [沈阳市海绵城市建设管理条例](原文/沈阳市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c61ae1a9569f1) | 28 | — |
| [沈阳市献血条例](原文/沈阳市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f6b55834bb8) | 36 | — |
| [沈阳市知识产权保护和促进条例](原文/沈阳市知识产权保护和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155) | 42 | — |
| [沈阳市科学技术普及条例](原文/沈阳市科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010) | 42 | — |
| [沈阳市科学技术进步条例](原文/沈阳市科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9) | 61 | — |
| [沈阳市院前医疗急救管理条例](原文/沈阳市院前医疗急救管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69e68a875745) | 20 | — |
