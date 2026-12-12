# 六安市地方性法规

[返回安徽省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **14 件**。其中 14 件合计 **447 条**，0 件条数待核。已开始 13 件，含 12 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [六安市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899)

国家库镜像公布日 2021-12-02，施行日 2022-03-01。

> 第十四条　禁止携带禁养犬进入重点管理区。
> 携带未在本市登记的犬只进入重点管理区的，应当持动物诊疗机构出具的免疫证明，遵守重点管理区的养犬管理规定；犬只连续逗留三个月以上的，应当按照本条例规定办理养犬登记。

[第 14 条 · 第二款 · 查看 Lean 形式化](六安市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 逗留时长以连续届满的月数输入，仅判断第二款的登记义务。
def registrationRequired (locallyRegistered inKeyArea : Bool) (completedMonths : Nat) : Prop :=
  locallyRegistered = false ∧ inKeyArea = true ∧ 3 ≤ completedMonths

theorem registrationThreshold {completedMonths : Nat} :
    registrationRequired false true completedMonths ↔ 3 ≤ completedMonths := by
  simp [registrationRequired]

example : registrationRequired false true 3 := by unfold registrationRequired; decide
example : ¬ registrationRequired false true 2 := by unfold registrationRequired; decide
example : ¬ registrationRequired true true 3 := by unfold registrationRequired; decide
example : ¬ registrationRequired false false 3 := by unfold registrationRequired; decide
```

</details>

### [六安市矛盾纠纷预防化解条例](https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4556873f7e18)

索引公布日 2026-01-08。

> 第二十三条　本条例自2026年5月1日起施行。

[第 23 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [六安市养犬管理条例](原文/六安市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899) | 36 | [14](六安市养犬管理条例.lean#L11) |
| [六安市人民代表大会及其常务委员会立法程序规定](原文/六安市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcf466ed8) | 31 | [第 23 条 · 期限余量](数值规则.lean#L11) |
| [六安市优化营商环境条例](原文/六安市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1917c26598) | 31 | [第 27 条 · 期限余量](数值规则.lean#L24) |
| [六安市城市管理行政执法条例](原文/六安市城市管理行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc507b69534b) | 37 | [第 15 条 · 期限余量](数值规则.lean#L37) |
| [六安市城市绿化条例](原文/六安市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b848d1c31536e) | 31 | [第 27 条 · 罚款区间](数值规则.lean#L55) |
| [六安市文明行为促进条例](原文/六安市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad) | 40 | [第 36 条 · 罚款区间](数值规则.lean#L68) |
| [六安市燃放烟花爆竹管理条例](原文/六安市燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e31900254537) | 21 | [第 15 条 · 罚款区间](数值规则.lean#L81) |
| [六安市物业管理条例](原文/六安市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8) | 54 | [第 13 条 · 期限余量](数值规则.lean#L94) |
| [六安市生活垃圾分类管理条例](原文/六安市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a1f1bed4cb9) | 26 | [第 22 条 · 罚款区间](数值规则.lean#L107) |
| [六安市电梯使用安全条例](原文/六安市电梯使用安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d7363a10250) | 22 | [第 17 条 · 罚款区间](数值规则.lean#L120) |
| [六安市矛盾纠纷预防化解条例](原文/六安市矛盾纠纷预防化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4556873f7e18) | 23 | [23](施行日期.lean#L1) |
| [六安市革命遗址遗迹保护条例](原文/六安市革命遗址遗迹保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182fddda501831c043f7f6f15) | 34 | [第 31 条 · 罚款区间](数值规则.lean#L133) |
| [六安市饮用水水源环境保护条例](原文/六安市饮用水水源环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a1ea4b659b6) | 31 | [第 29 条 · 罚款区间](数值规则.lean#L148) |
| [六安市海绵城市建设管理条例](原文/六安市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a1ee201356b) | 30 | — |
