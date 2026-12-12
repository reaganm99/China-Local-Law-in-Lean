# 洛阳市地方性法规

[返回河南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **53 件**。其中 53 件合计 **1,968 条**，0 件条数待核。已开始 40 件，含 39 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [洛阳市停车管理条例](https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743)

2024年5月8日通过，2024年5月30日河南省人大常委会批准。

> 第二十二条　从事停车设施经营服务的，应当依法办理市场主体登记等相关手续，取得营业执照十五日内向城市管理部门备案。经营者应当对所提交材料真实性和合法性负责。
> 本条例施行前已经投入使用的公共停车设施，经营者应当在本条例施行之日起三十日内向城市管理部门备案。
> 备案内容发生变更的，经营者应当在变更之日起三十日内向原备案机关变更备案。停车设施终止营业的，应当告知备案机关，并及时向社会公布。

[第 22 条 · 第一款第一句（首次备案期限） · 查看 Lean 形式化](洛阳市停车管理条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def timelyInitialFiling (days : Nat) (withUrbanManagement : Bool) : Prop :=
  days ≤ 15 ∧ withUrbanManagement = true

theorem late_initial_filing (days : Nat) (withUrbanManagement : Bool) (late : 15 < days) :
    ¬ timelyInitialFiling days withUrbanManagement := by
  intro timely
  exact Nat.not_lt_of_ge timely.1 late

example : timelyInitialFiling 15 true := by unfold timelyInitialFiling; decide
example : ¬ timelyInitialFiling 16 true := by unfold timelyInitialFiling; decide
example : ¬ timelyInitialFiling 15 false := by unfold timelyInitialFiling; decide
```

</details>

### [洛阳市洛阳三彩保护与发展条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab2d89d5312a)

索引公布日 2025-06-13。

> 第三十七条　本条例自2025年10月1日起施行。

[第 37 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [洛阳市停车管理条例](原文/洛阳市停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743) | 45 | [22](洛阳市停车管理条例.lean#L16) |
| [洛阳市专利促进与保护条例](原文/洛阳市专利促进与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f123b730ea) | 36 | [第 33 条 · 罚款区间](数值规则.lean#L11) |
| [洛阳市中小学校学生人身伤害事故预防与处理条例](原文/洛阳市中小学校学生人身伤害事故预防与处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d438cb134e) | 37 | [第 19 条 · 期限余量](数值规则.lean#L24) |
| [洛阳市二里头遗址保护条例](原文/洛阳市二里头遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018382ff2f364c8d) | 25 | [第 21 条 · 罚款区间](数值规则.lean#L39) |
| [洛阳市人民代表大会及其常务委员会地方立法程序规定](原文/洛阳市人民代表大会及其常务委员会地方立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8) | 43 | [第 41 条 · 期限余量](数值规则.lean#L57) |
| [洛阳市伊洛河保护条例](原文/洛阳市伊洛河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a) | 41 | [第 39 条 · 罚款区间](数值规则.lean#L70) |
| [洛阳市住宅物业管理条例](原文/洛阳市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392) | 62 | [第 24 条 · 期限余量](数值规则.lean#L83) |
| [洛阳市公园和广场管理条例](原文/洛阳市公园和广场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328) | 33 | [第 27 条 · 罚款区间](数值规则.lean#L96) |
| [洛阳市关林保护条例](原文/洛阳市关林保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715620dc272a) | 25 | [第 21 条 · 罚款区间](数值规则.lean#L109) |
| [洛阳市养犬管理条例](原文/洛阳市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec29e47959ad) | 26 | [第 23 条 · 罚款区间](数值规则.lean#L122) |
| [洛阳市历史文化名城保护条例](原文/洛阳市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd) | 50 | [第 44 条 · 罚款区间](数值规则.lean#L138) |
| [洛阳市县乡公路养护管理条例](原文/洛阳市县乡公路养护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64) | 32 | [第 28 条 · 罚款区间](数值规则.lean#L151) |
| [洛阳市古树名木保护条例](原文/洛阳市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69267158a) | 27 | [第 23 条 · 罚款区间](数值规则.lean#L164) |
| [洛阳市城乡规划条例](原文/洛阳市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b) | 69 | [第 65 条 · 期限余量](数值规则.lean#L177) |
| [洛阳市城市公共交通条例](原文/洛阳市城市公共交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9) | 47 | [第 40 条 · 期限余量](数值规则.lean#L191) |
| [洛阳市城市市容和环境卫生管理条例](原文/洛阳市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d) | 47 | [第 43 条 · 罚款区间](数值规则.lean#L205) |
| [洛阳市城市河渠管理条例](原文/洛阳市城市河渠管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a) | 36 | [第 32 条 · 罚款区间](数值规则.lean#L218) |
| [洛阳市城市绿化条例](原文/洛阳市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d) | 50 | [第 33 条 · 期限余量](数值规则.lean#L236) |
| [洛阳市城市绿线管理条例](原文/洛阳市城市绿线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01636c26b51d44b0) | 20 | [第 7 条 · 期限余量](数值规则.lean#L254) |
| [洛阳市城市轨道交通条例](原文/洛阳市城市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359) | 64 | [第 33 条 · 期限余量](数值规则.lean#L268) |
| [洛阳市大气污染防治条例](原文/洛阳市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9) | 46 | [第 43 条 · 罚款区间](数值规则.lean#L281) |
| [洛阳市市政设施管理条例](原文/洛阳市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7) | 41 | [第 34 条 · 罚款区间](数值规则.lean#L294) |
| [洛阳市旅游条例](原文/洛阳市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bcdaa0aa0) | 48 | [第 40 条 · 期限余量](数值规则.lean#L314) |
| [洛阳市村级道路管理养护条例](原文/洛阳市村级道路管理养护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f84bbf38e1) | 26 | [第 23 条 · 罚款区间](数值规则.lean#L328) |
| [洛阳市水资源条例](原文/洛阳市水资源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3ec36d5049) | 30 | [第 26 条 · 罚款区间](数值规则.lean#L342) |
| [洛阳市汉魏故城保护条例](原文/洛阳市汉魏故城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de17031cdc) | 18 | [第 16 条 · 罚款区间](数值规则.lean#L357) |
| [洛阳市洛浦公园管理条例](原文/洛阳市洛浦公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331) | 40 | [第 37 条 · 罚款区间](数值规则.lean#L374) |
| [洛阳市洛阳三彩保护与发展条例](原文/洛阳市洛阳三彩保护与发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab2d89d5312a) | 37 | [37](施行日期.lean#L1) |
| [洛阳市洛阳牡丹保护与发展条例](原文/洛阳市洛阳牡丹保护与发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95) | 48 | [第 46 条 · 罚款区间](数值规则.lean#L394) |
| [洛阳市湿地保护条例](原文/洛阳市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f) | 39 | [第 35 条 · 罚款区间](数值规则.lean#L407) |
| [洛阳市燃气管理条例](原文/洛阳市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e) | 50 | [第 27 条 · 期限余量](数值规则.lean#L420) |
| [洛阳市社会团体登记管理办法](原文/洛阳市社会团体登记管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846bc6805d7) | 27 | [第 8 条 · 期限余量](数值规则.lean#L433) |
| [洛阳市节约用水条例](原文/洛阳市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f) | 48 | [第 13 条 · 期限余量](数值规则.lean#L447) |
| [洛阳市道路交通安全条例](原文/洛阳市道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c) | 59 | [第 22 条 · 期限余量](数值规则.lean#L461) |
| [洛阳市邙山陵墓群保护条例](原文/洛阳市邙山陵墓群保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d42e741346) | 22 | [第 20 条 · 罚款区间](数值规则.lean#L474) |
| [洛阳市陆浑水库饮用水水源保护条例](原文/洛阳市陆浑水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e3f837b6754) | 31 | [第 25 条 · 罚款区间](数值规则.lean#L493) |
| [洛阳市隋唐洛阳城遗址保护条例](原文/洛阳市隋唐洛阳城遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ede5f02dac) | 21 | [第 19 条 · 罚款区间](数值规则.lean#L506) |
| [洛阳市集会游行示威若干规定](原文/洛阳市集会游行示威若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284696e805b5) | 31 | [第 13 条 · 期限余量](数值规则.lean#L525) |
| [洛阳市非物质文化遗产保护条例](原文/洛阳市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4e11423e8) | 23 | [第 22 条 · 罚款区间](数值规则.lean#L538) |
| [洛阳市龙门石窟保护管理条例](原文/洛阳市龙门石窟保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d68aad1582) | 31 | [第 28 条 · 罚款区间](数值规则.lean#L551) |
| [洛阳市《文物保护法》实施细则](原文/洛阳市《文物保护法》实施细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59) | 57 | — |
| [洛阳市企业职工民主权利保障条例](原文/洛阳市企业职工民主权利保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e39f7922a9) | 28 | — |
| [洛阳市保护和奖励维护社会治安见义勇为人员条例](原文/洛阳市保护和奖励维护社会治安见义勇为人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d245cf11af) | 19 | — |
| [洛阳市城市中小学校幼儿园规划建设管理条例](原文/洛阳市城市中小学校幼儿园规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce6971c20) | 25 | — |
| [洛阳市夏玉米制种管理条例](原文/洛阳市夏玉米制种管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b17f709ee) | 23 | — |
| [洛阳市政府投资项目管理条例](原文/洛阳市政府投资项目管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee) | 36 | — |
| [洛阳市森林公园管理条例](原文/洛阳市森林公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ee1d137d) | 34 | — |
| [洛阳市民宿业促进条例](原文/洛阳市民宿业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efad10c35a43) | 31 | — |
| [洛阳市法制宣传教育条例](原文/洛阳市法制宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3fc191322) | 23 | — |
| [洛阳市环境保护教育条例](原文/洛阳市环境保护教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4203296785) | 27 | — |
| [洛阳市矿产资源管理办法](原文/洛阳市矿产资源管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd7dde1c47) | 36 | — |
| [洛阳市科学技术进步条例](原文/洛阳市科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf) | 46 | — |
| [洛阳市集中供热条例](原文/洛阳市集中供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72) | 52 | — |
