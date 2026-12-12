# 温州市地方性法规

[返回浙江省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **29 件**。其中 29 件合计 **952 条**，0 件条数待核。已开始 18 件，含 17 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [温州市城市绿化条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168af353d0073)

2017年10月31日市人大常委会通过，2017年11月30日省人大常委会批准。

> 第十条　除历史文化风貌区域、安全需要等特殊情况以外，温瑞塘河保护区内一般应当按照下列标准建设公共绿地：
> （一）温瑞塘河骨干河道沿岸每侧不少于三十米；
> （二）温瑞塘河重要河道沿岸每侧不少于十米；
> （三）温瑞塘河一般河道沿岸每侧不少于五米。
> 其他河道两侧公共绿地建设标准由市、县（市、区）人民政府规定。
> 鼓励城市主干道沿线和河道两侧单位实施开放式绿化。

[第 10 条 · 第一款第一至三项 · 查看 Lean 形式化](温州市城市绿化条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive Channel where
  | main | important | ordinary

def minimumCm : Channel → Nat
  | .main => 3000
  | .important => 1000
  | .ordinary => 500

def bothBanks (kind : Channel) (a b : Nat) : Prop :=
  minimumCm kind ≤ a ∧ minimumCm kind ≤ b

theorem narrowerBank (kind : Channel) (a b : Nat) :
    bothBanks kind a b ↔ minimumCm kind ≤ min a b := by
  unfold bothBanks
  omega

example : ¬ bothBanks .main 2900 3100 := by unfold bothBanks minimumCm; simp
example : bothBanks .ordinary 500 501 := by unfold bothBanks minimumCm; simp
```

</details>

### [温州市轨道交通管理条例](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7)

索引公布日 2026-06-04。

> 第五十二条　本条例自2026年7月1日起施行。

[第 52 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [温州市城市绿化条例](原文/温州市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168af353d0073) | 30 | [10](温州市城市绿化条例.lean#L15) |
| [温州市养犬管理条例](原文/温州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773) | 38 | [第 15 条 · 期限余量](数值规则.lean#L11) |
| [温州市制定地方性法规条例](原文/温州市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2) | 56 | [第 46 条 · 期限余量](数值规则.lean#L26) |
| [温州市危险住宅处置规定](原文/温州市危险住宅处置规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168b3cc33008d) | 10 | [第 5 条 · 期限余量](数值规则.lean#L39) |
| [温州市家政服务条例](原文/温州市家政服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc94143d4966) | 31 | [第 26 条 · 罚款区间](数值规则.lean#L54) |
| [温州市居家养老服务促进条例](原文/温州市居家养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1) | 45 | [第 43 条 · 罚款区间](数值规则.lean#L67) |
| [温州市市容和环境卫生管理条例](原文/温州市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3) | 53 | [第 51 条 · 罚款区间](数值规则.lean#L80) |
| [温州市市政设施管理条例](原文/温州市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307) | 45 | [第 39 条 · 罚款区间](数值规则.lean#L93) |
| [温州市教育设施规划建设管理条例](原文/温州市教育设施规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019449ba50170709) | 29 | [第 18 条 · 期限余量](数值规则.lean#L106) |
| [温州市文明行为促进条例](原文/温州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb67fb08180168129dddc4014b) | 34 | [第 30 条 · 罚款区间](数值规则.lean#L120) |
| [温州市楠溪江保护管理条例](原文/温州市楠溪江保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a800b310a27) | 24 | [第 23 条 · 罚款区间](数值规则.lean#L133) |
| [温州市泰顺廊桥保护条例](原文/温州市泰顺廊桥保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f7a622b94331) | 23 | [第 21 条 · 罚款区间](数值规则.lean#L151) |
| [温州市物业管理条例](原文/温州市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f) | 72 | [第 23 条 · 期限余量](数值规则.lean#L170) |
| [温州市瓯柑保护发展条例](原文/温州市瓯柑保护发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32) | 39 | [第 36 条 · 罚款区间](数值规则.lean#L184) |
| [温州市生态环境服务机构管理条例](原文/温州市生态环境服务机构管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a805ee93da0) | 20 | [第 19 条 · 罚款区间](数值规则.lean#L197) |
| [温州市电梯安全条例](原文/温州市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fc4d721e5a28) | 29 | [第 25 条 · 罚款区间](数值规则.lean#L210) |
| [温州市轨道交通管理条例](原文/温州市轨道交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7) | 52 | [52](施行日期.lean#L1) |
| [温州市销售燃放烟花爆竹管理规定](原文/温州市销售燃放烟花爆竹管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0acba751ca9) | 12 | [第 10 条 · 罚款区间](数值规则.lean#L224) |
| [温州市“两个健康”先行区建设促进条例](原文/温州市“两个健康”先行区建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd) | 47 | — |
| [温州市企业商业秘密保护规定](原文/温州市企业商业秘密保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601931a7ad2b109cc) | 14 | — |
| [温州市儿童友好城市建设促进条例](原文/温州市儿童友好城市建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965787b32255f6) | 28 | — |
| [温州市全民健身促进条例](原文/温州市全民健身促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff) | 38 | — |
| [温州市全民阅读促进条例](原文/温州市全民阅读促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43) | 36 | — |
| [温州市民营企业科技创新促进条例](原文/温州市民营企业科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2caf855a31cb) | 33 | — |
| [温州市气候资源保护和利用条例](原文/温州市气候资源保护和利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f85fd4fd43ba) | 25 | — |
| [温州市永嘉昆曲保护条例](原文/温州市永嘉昆曲保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da99e2d5564) | 23 | — |
| [温州市荣誉市民条例](原文/温州市荣誉市民条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce3cd5b409bc) | 16 | — |
| [温州市青年发展促进条例](原文/温州市青年发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601965781811b6971) | 30 | — |
| [龙港市社区治理条例](原文/龙港市社区治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a5f202e0e46f1) | 20 | — |
