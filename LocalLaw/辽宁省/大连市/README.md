# 大连市地方性法规

[返回辽宁省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **67 件**。其中 66 件合计 **2,710 条**，1 件条数待核。已开始 44 件，含 43 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [大连市供热用热条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8)

2024年8月23日大连市人大常委会通过修改决定，9月24日辽宁省人大常委会批准，第三次修正。

> 第二十三条　供热用热期自当年十一月五日至次年四月五日。遇到异常低温天气，市人民政府可以根据气象变化情况，决定提前供热或者延长供热时间，并给予供热单位相应补偿。
> 供热用热期全天室内温度，居民用户卧室、客厅不得低于十八摄氏度，其他有用热设施的房间不得低于十六摄氏度；非居民用户（不含工业建筑）不得低于十六摄氏度。
> 对供热用热期限、温度有特殊要求的，由供热用热双方在合同中约定。

[第 23 条 · 第二款（居民用户） · 查看 Lean 形式化](大连市供热用热条例.lean#L14)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive Room where
  | bedroom | livingRoom | otherHeated

def minimum : Room → Int
  | .bedroom | .livingRoom => 180
  | .otherHeated => 160

def meets (room : Room) (tenths : Int) : Prop :=
  minimum room ≤ tenths

theorem other_only_iff (t : Int) :
    (meets .otherHeated t ∧ ¬ meets .bedroom t ∧ ¬ meets .livingRoom t) ↔
      160 ≤ t ∧ t < 180 := by
  simp [meets, minimum]

example : ¬ meets .otherHeated 159 ∧ meets .otherHeated 160 := by
  simp [meets, minimum]
example : ¬ meets .bedroom 179 ∧ meets .livingRoom 180 := by
  simp [meets, minimum]
```

</details>

### [大连市安全生产条例](https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237)

索引公布日 2026-04-10。

> 第六十条　本条例自2026年6月1日起施行。

[第 60 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260601 day

theorem boundary : ¬ started 20260531 ∧ started 20260601 := by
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
| [大连市供热用热条例](原文/大连市供热用热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8) | 41 | [23](大连市供热用热条例.lean#L14) |
| [大连市不可移动文物保护条例](原文/大连市不可移动文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8afb83951) | 24 | [第 15 条 · 期限余量](数值规则.lean#L11) |
| [大连市人民代表大会及其常务委员会立法条例](原文/大连市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012) | 92 | [第 65 条 · 期限余量](数值规则.lean#L25) |
| [大连市人民代表大会常务委员会讨论、决定重大事项的规定](原文/大连市人民代表大会常务委员会讨论、决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106875295799d) | 24 | [第 8 条 · 期限余量](数值规则.lean#L39) |
| [大连市住房公积金管理若干规定](原文/大连市住房公积金管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802180543aa) | 29 | [第 9 条 · 期限余量](数值规则.lean#L54) |
| [大连市体育经营活动管理条例](原文/大连市体育经营活动管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b2df293017b2e90988d0197) | 26 | [第 23 条 · 罚款区间](数值规则.lean#L67) |
| [大连市供水用水条例](原文/大连市供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5) | 50 | [第 39 条 · 期限余量](数值规则.lean#L85) |
| [大连市劳动和社会保险监察条例](原文/大连市劳动和社会保险监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa0f8b3ad0) | 27 | [第 18 条 · 罚款区间](数值规则.lean#L98) |
| [大连市华侨权益保护条例](原文/大连市华侨权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119) | 35 | [第 31 条 · 期限余量](数值规则.lean#L116) |
| [大连市历史文化名城保护条例](原文/大连市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19) | 58 | [第 26 条 · 期限余量](数值规则.lean#L130) |
| [大连市商品交易市场管理条例](原文/大连市商品交易市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade) | 35 | [第 33 条 · 罚款区间](数值规则.lean#L144) |
| [大连市国土空间规划条例](原文/大连市国土空间规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da) | 74 | [第 57 条 · 期限余量](数值规则.lean#L161) |
| [大连市城市商业网点规划建设管理条例](原文/大连市城市商业网点规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8a24957e31) | 17 | [第 11 条 · 罚款区间](数值规则.lean#L176) |
| [大连市城市市容管理条例](原文/大连市城市市容管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8) | 49 | [第 33 条 · 期限余量](数值规则.lean#L189) |
| [大连市城市市政设施管理条例](原文/大连市城市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad) | 59 | [第 50 条 · 罚款区间](数值规则.lean#L203) |
| [大连市城市环境卫生管理条例](原文/大连市城市环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6) | 56 | [第 48 条 · 期限余量](数值规则.lean#L227) |
| [大连市城市绿化管理条例](原文/大连市城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8c6cea7ecc) | 30 | [第 24 条 · 罚款区间](数值规则.lean#L241) |
| [大连市城镇燃气管理条例](原文/大连市城镇燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73) | 47 | [第 34 条 · 期限余量](数值规则.lean#L259) |
| [大连市安全生产条例](原文/大连市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237) | 60 | [60](施行日期.lean#L1) |
| [大连市客运出租汽车管理条例](原文/大连市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247) | 51 | [第 37 条 · 期限余量](数值规则.lean#L273) |
| [大连市引水供水工程设施保护条例](原文/大连市引水供水工程设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a8fe2df0a5b) | 20 | [第 13 条 · 罚款区间](数值规则.lean#L287) |
| [大连市技术市场条例](原文/大连市技术市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8ec69a7f6e) | 29 | [第 22 条 · 罚款区间](数值规则.lean#L304) |
| [大连市控制吸烟条例](原文/大连市控制吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c51a155b0350) | 28 | [第 24 条 · 罚款区间](数值规则.lean#L319) |
| [大连市教育督导条例](原文/大连市教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280301d544a4) | 23 | [第 17 条 · 期限余量](数值规则.lean#L333) |
| [大连市殡葬管理条例](原文/大连市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049) | 49 | [第 24 条 · 期限余量](数值规则.lean#L346) |
| [大连市气象灾害防御条例](原文/大连市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932ad524987d46) | 42 | [第 40 条 · 罚款区间](数值规则.lean#L361) |
| [大连市水土保持条例](原文/大连市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115) | 48 | [第 45 条 · 罚款区间](数值规则.lean#L377) |
| [大连市水资源管理条例](原文/大连市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f09e30b24084) | 37 | [第 34 条 · 罚款区间](数值规则.lean#L390) |
| [大连市法律援助条例](原文/大连市法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280210c443a1) | 34 | [第 22 条 · 期限余量](数值规则.lean#L405) |
| [大连市海域使用管理条例](原文/大连市海域使用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede) | 43 | [第 11 条 · 期限余量](数值规则.lean#L418) |
| [大连市海洋环境保护条例](原文/大连市海洋环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b) | 59 | [第 52 条 · 罚款区间](数值规则.lean#L431) |
| [大连市消防条例](原文/大连市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d) | 46 | [第 42 条 · 罚款区间](数值规则.lean#L444) |
| [大连市湿地保护条例](原文/大连市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b481fa8b115e) | 31 | [第 29 条 · 罚款区间](数值规则.lean#L457) |
| [大连市物业管理条例](原文/大连市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253) | 75 | [第 62 条 · 期限余量](数值规则.lean#L471) |
| [大连市特种海产品资源保护管理条例](原文/大连市特种海产品资源保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b1b5e035a17df) | 28 | [第 20 条 · 罚款区间](数值规则.lean#L484) |
| [大连市环境保护条例](原文/大连市环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4) | 75 | [第 68 条 · 罚款区间](数值规则.lean#L503) |
| [大连市生活垃圾分类管理条例](原文/大连市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784) | 67 | [第 58 条 · 罚款区间](数值规则.lean#L516) |
| [大连市畜禽养殖污染防治条例](原文/大连市畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2eea45c67bc3) | 42 | [第 36 条 · 罚款区间](数值规则.lean#L529) |
| [大连市社会信用条例](原文/大连市社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8) | 62 | [第 42 条 · 期限余量](数值规则.lean#L542) |
| [大连市种子管理条例](原文/大连市种子管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b22c59b551a5c) | 31 | [第 23 条 · 罚款区间](数值规则.lean#L557) |
| [大连市轨道交通条例](原文/大连市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0) | 63 | [第 55 条 · 罚款区间](数值规则.lean#L580) |
| [大连市邮政条例](原文/大连市邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b) | 46 | [第 38 条 · 期限余量](数值规则.lean#L593) |
| [大连市风景名胜区条例](原文/大连市风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860dc5c1ffd) | 30 | [第 25 条 · 罚款区间](数值规则.lean#L607) |
| [大连港口条例](原文/大连港口条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942) | 40 | [第 14 条 · 期限余量](数值规则.lean#L629) |
| [大连东北亚国际物流中心建设促进条例](原文/大连东北亚国际物流中心建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61d82e672869) | 33 | — |
| [大连保税区条例](原文/大连保税区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5875bc1351e) | 21 | — |
| [大连区域性金融中心建设促进条例](原文/大连区域性金融中心建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc6255f11) | 41 | — |
| [大连太平湾合作创新区条例](原文/大连太平湾合作创新区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894468b6d83722) | 29 | — |
| [大连市人民代表大会议事规则](原文/大连市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57) | 70 | — |
| [大连市促进科技中介服务发展条例](原文/大连市促进科技中介服务发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b2530847f1ad3) | 25 | — |
| [大连市医疗卫生设施规划建设条例](原文/大连市医疗卫生设施规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1e4e2194732) | 27 | — |
| [大连市医疗纠纷预防和处理条例](原文/大连市医疗纠纷预防和处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd065fb82bef) | 31 | — |
| [大连市基层社会治理促进条例](原文/大连市基层社会治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa57932ee34b2) | 45 | — |
| [大连市外商投资促进条例](原文/大连市外商投资促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba7ed09ff0e32) | 32 | — |
| [大连市循环经济促进条例](原文/大连市循环经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7) | 37 | — |
| [大连市志愿服务条例](原文/大连市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81) | 38 | — |
| [大连市推进东北亚国际航运中心建设条例](原文/大连市推进东北亚国际航运中心建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b9761740a54) | 44 | — |
| [大连市文明行为促进条例](原文/大连市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601932ad3246c5350) | 41 | — |
| [大连市旅游条例](原文/大连市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98) | 62 | — |
| [大连市残疾人保障若干规定](原文/大连市残疾人保障若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280173e142ec) | 34 | — |
| [大连市知识产权保护与促进条例](原文/大连市知识产权保护与促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abded5b0d5e93) | 32 | — |
| [大连市经营主体服务条例](原文/大连市经营主体服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101943f6ebda35ef0) | 37 | — |
| [大连市节约用水条例](原文/大连市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e5d371c7fdd) | 待核 | — |
| [大连市通信基础设施建设与保护条例](原文/大连市通信基础设施建设与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819951e187019952208c3701b3) | 28 | — |
| [大连市防震减灾条例](原文/大连市防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f6a1e60dd) | 30 | — |
| [大连金石滩国家旅游度假区条例](原文/大连金石滩国家旅游度假区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa58327a07133) | 11 | — |
| [大连高新技术产业园区条例](原文/大连高新技术产业园区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f89f12393d) | 30 | — |
