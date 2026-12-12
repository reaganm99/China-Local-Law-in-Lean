# 湖州市地方性法规

[返回浙江省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **26 件**。其中 26 件合计 **959 条**，0 件条数待核。已开始 23 件，含 22 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [湖州市客运出租汽车管理条例](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f)

2023年6月29日市人大常委会通过，2023年7月28日省人大常委会批准。

> 第三十四条　交通运输等部门应当完善举报投诉受理制度，公开受理方式，及时核实情况，并在三个工作日内答复；情况复杂的，应当在十五个工作日内答复。
> 举报投诉当事人应当配合调查；无正当理由不配合调查的，交通运输等部门可以按照相关证据依法处理。

[第 34 条 · 第一款中的答复期限 · 查看 Lean 形式化](湖州市客运出租汽车管理条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def timely (complex : Bool) (workDays : Nat) : Prop :=
  workDays ≤ if complex then 15 else 3

theorem complexityMatters (d : Nat) :
    (timely true d ∧ ¬ timely false d) ↔ 4 ≤ d ∧ d ≤ 15 := by
  simp only [timely, Bool.false_eq_true, ↓reduceIte]
  omega

example : timely false 3 := by unfold timely; simp
example : timely true 15 := by unfold timely; simp
example : ¬ timely true 16 := by unfold timely; simp
```

</details>

### [湖州市智能网联车辆产业创新发展条例](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bae7cbf4adc)

索引公布日 2026-06-03。

> 第三十三条　本条例自2026年7月1日起施行。

[第 33 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [湖州市客运出租汽车管理条例](原文/湖州市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f) | 41 | [34](湖州市客运出租汽车管理条例.lean#L15) |
| [湖州市乡镇街道行政规范性文件备案审查规定](原文/湖州市乡镇街道行政规范性文件备案审查规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1bc33e771b) | 15 | [第 5 条 · 期限余量](数值规则.lean#L11) |
| [湖州市养犬管理规定](原文/湖州市养犬管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de15ab09b0e61) | 18 | [第 17 条 · 期限余量](数值规则.lean#L27) |
| [湖州市农贸市场管理条例](原文/湖州市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c881129e4f90) | 32 | [第 30 条 · 罚款区间](数值规则.lean#L41) |
| [湖州市制定地方性法规条例](原文/湖州市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833) | 58 | [第 48 条 · 期限余量](数值规则.lean#L54) |
| [湖州市城乡社区体育健身设施管理规定](原文/湖州市城乡社区体育健身设施管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196578ef30e5675) | 20 | [第 18 条 · 罚款区间](数值规则.lean#L67) |
| [湖州市大气污染防治规定](原文/湖州市大气污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b28a66c329e) | 28 | [第 14 条 · 罚款区间](数值规则.lean#L82) |
| [湖州市太湖溇港世界灌溉工程遗产保护条例](原文/湖州市太湖溇港世界灌溉工程遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8a5400249a1) | 24 | [第 21 条 · 罚款区间](数值规则.lean#L96) |
| [湖州市居家养老服务条例](原文/湖州市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650) | 44 | [第 43 条 · 罚款区间](数值规则.lean#L111) |
| [湖州市市容和环境卫生管理条例](原文/湖州市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b2975734178) | 40 | [第 26 条 · 罚款区间](数值规则.lean#L124) |
| [湖州市文明行为促进条例](原文/湖州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9) | 39 | [第 32 条 · 罚款区间](数值规则.lean#L138) |
| [湖州市智能网联车辆产业创新发展条例](原文/湖州市智能网联车辆产业创新发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bae7cbf4adc) | 33 | [33](施行日期.lean#L1) |
| [湖州市桑基鱼塘系统保护规定](原文/湖州市桑基鱼塘系统保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8aebefc6610) | 23 | [第 22 条 · 罚款区间](数值规则.lean#L151) |
| [湖州市法治乡村建设条例](原文/湖州市法治乡村建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f) | 41 | [第 40 条 · 罚款区间](数值规则.lean#L167) |
| [湖州市湖笔保护和发展条例](原文/湖州市湖笔保护和发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea3d08156ea) | 32 | [第 30 条 · 罚款区间](数值规则.lean#L180) |
| [湖州市物业管理条例](原文/湖州市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a) | 54 | [第 20 条 · 期限余量](数值规则.lean#L193) |
| [湖州市生态文明典范城市建设促进条例](原文/湖州市生态文明典范城市建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177) | 78 | [第 76 条 · 罚款区间](数值规则.lean#L213) |
| [湖州市电梯使用安全条例](原文/湖州市电梯使用安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc5986ce713e) | 32 | [第 26 条 · 罚款区间](数值规则.lean#L226) |
| [湖州市禁止销售燃放烟花爆竹规定](原文/湖州市禁止销售燃放烟花爆竹规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28cf124160) | 24 | [第 20 条 · 罚款区间](数值规则.lean#L239) |
| [湖州市绿色航运条例](原文/湖州市绿色航运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168) | 43 | [第 39 条 · 罚款区间](数值规则.lean#L252) |
| [湖州市绿色金融促进条例](原文/湖州市绿色金融促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29) | 45 | [第 43 条 · 罚款区间](数值规则.lean#L265) |
| [湖州市美丽乡村建设条例](原文/湖州市美丽乡村建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b) | 47 | [第 46 条 · 罚款区间](数值规则.lean#L278) |
| [湖州市车辆停放管理条例](原文/湖州市车辆停放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e981403c2f) | 37 | [第 35 条 · 罚款区间](数值规则.lean#L291) |
| [湖州市乡村旅游促进条例](原文/湖州市乡村旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101931a908efa393f) | 34 | — |
| [湖州市青年入乡发展促进条例](原文/湖州市青年入乡发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdf37c322ebe) | 33 | — |
| [湖州市预防和化解矛盾纠纷条例](原文/湖州市预防和化解矛盾纠纷条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523) | 44 | — |
