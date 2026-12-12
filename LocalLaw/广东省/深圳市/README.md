# 深圳市地方性法规

[返回广东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **35 件**。其中 34 件合计 **1,587 条**，1 件条数待核。已开始 30 件，含 29 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [深圳市停车场规划建设和机动车停放管理条例](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455)

国家库镜像公布日 2019-08-22，施行日 2019-08-22。

> 第三十条　市公安交管部门应当根据道路临时停放方案，设置机动车道路临时停放路段。
> 为保障道路机动车正常行驶，市公安交管部门应当对临时停放路段每年至少评估一次，并根据道路交通状况、周边停车场增设情况，减少已有的道路临时停车位或者提出增加道路临时停车位的建议。
> 道路临时停放路段在交通繁忙时应当禁止停放机动车。

[第 30 条 · 临时停放路段评估 · 查看 Lean 形式化](深圳市停车场规划建设和机动车停放管理条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide
```

</details>

### [深圳市茅洲河流域协同保护规定](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765c156f18b0)

索引公布日 2025-10-23。

> 第二十条　本规定自2026年1月1日起施行。

[第 20 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [深圳市停车场规划建设和机动车停放管理条例](原文/深圳市停车场规划建设和机动车停放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455) | 56 | [30](深圳市停车场规划建设和机动车停放管理条例.lean#L12) |
| [深圳市人民代表大会代表建议、批评和意见办理规定](原文/深圳市人民代表大会代表建议、批评和意见办理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f) | 42 | [第 14 条 · 期限余量](数值规则.lean#L11) |
| [深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定](原文/深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f) | 38 | [第 34 条 · 期限余量](数值规则.lean#L24) |
| [深圳市人民代表大会常务委员会关于代表议案办理规定](原文/深圳市人民代表大会常务委员会关于代表议案办理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f38a853387) | 21 | [第 5 条 · 期限余量](数值规则.lean#L37) |
| [深圳市人民代表大会常务委员会听证条例](原文/深圳市人民代表大会常务委员会听证条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451) | 39 | [第 36 条 · 期限余量](数值规则.lean#L50) |
| [深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定](原文/深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848e23307e4) | 32 | [第 8 条 · 期限余量](数值规则.lean#L69) |
| [深圳市保障性住房条例](原文/深圳市保障性住房条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e) | 61 | [第 32 条 · 期限余量](数值规则.lean#L83) |
| [深圳市公用事业特许经营条例](原文/深圳市公用事业特许经营条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37) | 60 | [第 15 条 · 期限余量](数值规则.lean#L98) |
| [深圳市养犬管理条例](原文/深圳市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661) | 48 | [第 15 条 · 期限余量](数值规则.lean#L111) |
| [深圳市制定法规条例](原文/深圳市制定法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e) | 89 | [第 67 条 · 期限余量](数值规则.lean#L124) |
| [深圳市员工工资支付条例](原文/深圳市员工工资支付条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9) | 60 | [第 13 条 · 期限余量](数值规则.lean#L137) |
| [深圳市学校安全管理条例](原文/深圳市学校安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7) | 65 | [第 57 条 · 期限余量](数值规则.lean#L150) |
| [深圳市安全管理条例](原文/深圳市安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1) | 64 | [第 22 条 · 期限余量](数值规则.lean#L164) |
| [深圳市实施《中华人民共和国人民调解法》办法](原文/深圳市实施《中华人民共和国人民调解法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eebd682e8b) | 23 | [第 11 条 · 期限余量](数值规则.lean#L179) |
| [深圳市实施《中华人民共和国人民防空法》办法](原文/深圳市实施《中华人民共和国人民防空法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e953f077a32a2) | 55 | [第 47 条 · 罚款区间](数值规则.lean#L198) |
| [深圳市实施《中华人民共和国工会法》办法](原文/深圳市实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01) | 57 | [第 30 条 · 期限余量](数值规则.lean#L211) |
| [深圳市市、区人民代表大会常务委员会执法检查条例](原文/深圳市市、区人民代表大会常务委员会执法检查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c) | 32 | [第 15 条 · 期限余量](数值规则.lean#L225) |
| [深圳市建筑废弃物减排与利用条例](原文/深圳市建筑废弃物减排与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd) | 40 | [第 9 条 · 罚款区间](数值规则.lean#L238) |
| [深圳市建设工程质量管理条例](原文/深圳市建设工程质量管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384) | 82 | [第 58 条 · 期限余量](数值规则.lean#L252) |
| [深圳市法律援助条例](原文/深圳市法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293) | 59 | [第 29 条 · 期限余量](数值规则.lean#L265) |
| [深圳市海上交通安全条例](原文/深圳市海上交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9) | 71 | [第 65 条 · 罚款区间](数值规则.lean#L280) |
| [深圳市涉案物品价格鉴证条例](原文/深圳市涉案物品价格鉴证条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad) | 39 | [第 24 条 · 期限余量](数值规则.lean#L293) |
| [深圳市生态公益林条例](原文/深圳市生态公益林条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbe62fa53112) | 34 | [第 30 条 · 罚款区间](数值规则.lean#L306) |
| [深圳市生活垃圾分类管理条例](原文/深圳市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c) | 75 | [第 68 条 · 罚款区间](数值规则.lean#L323) |
| [深圳市畜禽屠宰与检疫检验管理条例](原文/深圳市畜禽屠宰与检疫检验管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201740acd5e7252b7) | 39 | [第 15 条 · 期限余量](数值规则.lean#L336) |
| [深圳市职业训练条例](原文/深圳市职业训练条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3692e2270) | 40 | [第 12 条 · 期限余量](数值规则.lean#L350) |
| [深圳市节约用水条例](原文/深圳市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4) | 52 | [第 15 条 · 期限余量](数值规则.lean#L363) |
| [深圳市茅洲河流域协同保护规定](原文/深圳市茅洲河流域协同保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765c156f18b0) | 20 | [20](施行日期.lean#L1) |
| [深圳市资源综合利用条例](原文/深圳市资源综合利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1) | 57 | [第 51 条 · 罚款区间](数值规则.lean#L377) |
| [深圳市食用农产品安全条例](原文/深圳市食用农产品安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cd015484ea5) | 33 | [第 25 条 · 期限余量](数值规则.lean#L390) |
| [深圳市义工服务条例](原文/深圳市义工服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551) | 36 | — |
| [深圳市人民代表大会常务委员会任免国家机关工作人员条例](原文/深圳市人民代表大会常务委员会任免国家机关工作人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba) | 36 | — |
| [深圳市建筑市场严重违法行为特别处理规定](原文/深圳市建筑市场严重违法行为特别处理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ab299ba5235) | 13 | — |
| [深圳市文化产业促进条例](原文/深圳市文化产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e387c8228e) | 待核 | — |
| [深圳市第26届世界夏季大学生运动会知识产权保护规定](原文/深圳市第26届世界夏季大学生运动会知识产权保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740aab38bd5224) | 19 | — |
