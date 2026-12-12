# 武汉市地方性法规

[返回湖北省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **98 件**。其中 97 件合计 **4,226 条**，1 件条数待核。已开始 72 件，含 71 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [武汉市既有住宅加装电梯条例](https://zgj.wuhan.gov.cn/xxgk/zcfgyjd_1/qtzdgkwj/202601/t20260126_2718333.shtml)

2025年8月27日武汉市人大常委会通过，9月25日湖北省人大常委会批准，2026年1月1日起施行。

> 第七条　加装电梯应当由所在单元房屋专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意。
> 加装电梯需要占用业主专有部分的，还应当征得该专有部分的业主同意。

[第 7 条 · 全条 · 查看 Lean 形式化](武汉市既有住宅加装电梯条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
structure Vote where
  total : Nat
  voting : Nat
  yes : Nat

def passes (v : Vote) : Prop :=
  0 < v.total ∧ v.yes ≤ v.voting ∧ v.voting ≤ v.total ∧
    2 * v.total ≤ 3 * v.voting ∧ 3 * v.voting ≤ 4 * v.yes

def meets (people area : Vote) (usesPrivate consent : Bool) : Prop :=
  passes people ∧ passes area ∧ (usesPrivate = true → consent = true)

theorem at_least_half (people area : Vote) (usesPrivate consent : Bool)
    (h : meets people area usesPrivate consent) :
    people.total ≤ 2 * people.yes ∧ area.total ≤ 2 * area.yes := by
  unfold meets passes at h
  omega

-- 6 户各 100 平方米。4 户参加、3 户同意，两个门槛都恰好达到。
example : meets ⟨6, 4, 3⟩ ⟨600, 400, 300⟩ false false := by
  simp [meets, passes]
-- 同意户数和面积未变，若全员参加，同意比例变为一半。
example : ¬ meets ⟨6, 6, 3⟩ ⟨600, 600, 300⟩ false false := by
  simp [meets, passes]
-- 表决达标也不能替代被占用专有部分业主的同意。
example : ¬ meets ⟨6, 4, 3⟩ ⟨600, 400, 300⟩ true false := by
  simp [meets, passes]
```

</details>

### [武汉市知识产权促进和保护条例](https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb)

索引公布日 2026-04-23。

> 第五十三条　本条例自2026年6月1日起施行。

[第 53 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [武汉市既有住宅加装电梯条例](原文/武汉市既有住宅加装电梯条例.md) | [法源](https://zgj.wuhan.gov.cn/xxgk/zcfgyjd_1/qtzdgkwj/202601/t20260126_2718333.shtml) | 35 | [7](武汉市既有住宅加装电梯条例.lean#L15) |
| [武汉东湖风景名胜区条例](原文/武汉东湖风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c) | 54 | [第 51 条 · 罚款区间](数值规则.lean#L11) |
| [武汉住房公积金管理条例](原文/武汉住房公积金管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712) | 50 | [第 18 条 · 期限余量](数值规则.lean#L32) |
| [武汉市专利管理条例](原文/武汉市专利管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e71ac6902cd) | 27 | [第 24 条 · 罚款区间](数值规则.lean#L45) |
| [武汉市中小学校安全条例](原文/武汉市中小学校安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638) | 51 | [第 42 条 · 期限余量](数值规则.lean#L61) |
| [武汉市人力资源市场促进条例](原文/武汉市人力资源市场促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161) | 38 | [第 24 条 · 期限余量](数值规则.lean#L74) |
| [武汉市人民代表大会代表议案和建议工作条例](原文/武汉市人民代表大会代表议案和建议工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8) | 43 | [第 34 条 · 期限余量](数值规则.lean#L87) |
| [武汉市住房租赁条例](原文/武汉市住房租赁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf) | 56 | [第 29 条 · 期限余量](数值规则.lean#L100) |
| [武汉市供水条例](原文/武汉市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46) | 63 | [第 51 条 · 期限余量](数值规则.lean#L113) |
| [武汉市促进科技成果转化条例](原文/武汉市促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9) | 34 | [第 30 条 · 罚款区间](数值规则.lean#L127) |
| [武汉市全民健身条例](原文/武汉市全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a) | 39 | [第 35 条 · 罚款区间](数值规则.lean#L140) |
| [武汉市公共场所治安管理规定](原文/武汉市公共场所治安管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236b2b51265e) | 23 | [第 16 条 · 罚款区间](数值规则.lean#L153) |
| [武汉市养犬管理条例](原文/武汉市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d) | 51 | [第 23 条 · 期限余量](数值规则.lean#L167) |
| [武汉市养老服务条例](原文/武汉市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b) | 82 | [第 68 条 · 期限余量](数值规则.lean#L180) |
| [武汉市再生资源回收管理条例](原文/武汉市再生资源回收管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223759d0823d2) | 31 | [第 8 条 · 期限余量](数值规则.lean#L194) |
| [武汉市农业机械化促进办法](原文/武汉市农业机械化促进办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286afdcc2981) | 25 | [第 14 条 · 期限余量](数值规则.lean#L208) |
| [武汉市历史文化风貌街区和优秀历史建筑保护条例](原文/武汉市历史文化风貌街区和优秀历史建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75) | 57 | [第 44 条 · 期限余量](数值规则.lean#L222) |
| [武汉市古树名木和古树后续资源保护条例](原文/武汉市古树名木和古树后续资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866eb0b25af) | 29 | [第 24 条 · 罚款区间](数值规则.lean#L237) |
| [武汉市地质灾害防治和地质环境保护条例](原文/武汉市地质灾害防治和地质环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883) | 54 | [第 50 条 · 罚款区间](数值规则.lean#L253) |
| [武汉市城乡规划条例](原文/武汉市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3) | 69 | [第 51 条 · 期限余量](数值规则.lean#L266) |
| [武汉市城市公共客运交通管理条例](原文/武汉市城市公共客运交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a) | 41 | [第 10 条 · 期限余量](数值规则.lean#L281) |
| [武汉市城市公园管理条例](原文/武汉市城市公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780) | 43 | [第 38 条 · 罚款区间](数值规则.lean#L297) |
| [武汉市城市桥梁隧道安全管理条例](原文/武汉市城市桥梁隧道安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d) | 40 | [第 13 条 · 期限余量](数值规则.lean#L312) |
| [武汉市城市综合管理条例](原文/武汉市城市综合管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937) | 78 | [第 49 条 · 期限余量](数值规则.lean#L326) |
| [武汉市城市绿化条例](原文/武汉市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779) | 59 | [第 54 条 · 期限余量](数值规则.lean#L341) |
| [武汉市城市节约用水条例](原文/武汉市城市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5) | 36 | [第 15 条 · 期限余量](数值规则.lean#L354) |
| [武汉市基本生态控制线管理条例](原文/武汉市基本生态控制线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4) | 49 | [第 13 条 · 期限余量](数值规则.lean#L367) |
| [武汉市宗教事务条例](原文/武汉市宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c) | 41 | [第 21 条 · 期限余量](数值规则.lean#L384) |
| [武汉市实施《中华人民共和国循环经济促进法》办法](原文/武汉市实施《中华人民共和国循环经济促进法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948) | 58 | [第 53 条 · 罚款区间](数值规则.lean#L398) |
| [武汉市实施《中华人民共和国道路交通安全法》办法](原文/武汉市实施《中华人民共和国道路交通安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379) | 80 | [第 68 条 · 罚款区间](数值规则.lean#L411) |
| [武汉市客运出租汽车管理条例](原文/武汉市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090) | 65 | [第 47 条 · 期限余量](数值规则.lean#L424) |
| [武汉市少数民族权益保障条例](原文/武汉市少数民族权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1) | 36 | [第 32 条 · 罚款区间](数值规则.lean#L437) |
| [武汉市工会审计条例](原文/武汉市工会审计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699) | 48 | [第 39 条 · 期限余量](数值规则.lean#L452) |
| [武汉市工会条例](原文/武汉市工会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e) | 45 | [第 25 条 · 期限余量](数值规则.lean#L465) |
| [武汉市市容环境卫生管理条例](原文/武汉市市容环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946) | 58 | [第 46 条 · 罚款区间](数值规则.lean#L479) |
| [武汉市府澴河流域保护条例](原文/武汉市府澴河流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa) | 51 | [第 48 条 · 罚款区间](数值规则.lean#L492) |
| [武汉市房屋安全管理条例](原文/武汉市房屋安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2) | 61 | [第 54 条 · 罚款区间](数值规则.lean#L505) |
| [武汉市托育服务促进条例](原文/武汉市托育服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95) | 46 | [第 44 条 · 罚款区间](数值规则.lean#L518) |
| [武汉市技术市场条例](原文/武汉市技术市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6) | 35 | [第 30 条 · 期限余量](数值规则.lean#L531) |
| [武汉市控制吸烟条例](原文/武汉市控制吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1) | 36 | [第 32 条 · 罚款区间](数值规则.lean#L545) |
| [武汉市控制和查处违法建设条例](原文/武汉市控制和查处违法建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf) | 35 | [第 29 条 · 罚款区间](数值规则.lean#L559) |
| [武汉市政府投资项目审计条例](原文/武汉市政府投资项目审计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167af956eba24a5) | 27 | [第 19 条 · 期限余量](数值规则.lean#L572) |
| [武汉市文化市场管理办法](原文/武汉市文化市场管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181821b262901822373bbf223d3) | 34 | [第 28 条 · 罚款区间](数值规则.lean#L586) |
| [武汉市文物保护若干规定](原文/武汉市文物保护若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867ce302685) | 24 | [第 22 条 · 罚款区间](数值规则.lean#L599) |
| [武汉市旅游条例](原文/武汉市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5) | 61 | [第 53 条 · 期限余量](数值规则.lean#L616) |
| [武汉市未成年人保护条例](原文/武汉市未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e) | 70 | [第 66 条 · 罚款区间](数值规则.lean#L631) |
| [武汉市机关、团体、企业、事业单位治安保卫工作条例](原文/武汉市机关、团体、企业、事业单位治安保卫工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236de6f52370) | 22 | [第 18 条 · 罚款区间](数值规则.lean#L645) |
| [武汉市机动车和非道路移动机械排气污染防治条例](原文/武汉市机动车和非道路移动机械排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929) | 43 | [第 22 条 · 期限余量](数值规则.lean#L658) |
| [武汉市气象灾害防御条例](原文/武汉市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317) | 38 | [第 36 条 · 罚款区间](数值规则.lean#L671) |
| [武汉市水上治安管理条例](原文/武汉市水上治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181821b2629018223720ce823c5) | 26 | [第 6 条 · 期限余量](数值规则.lean#L684) |
| [武汉市水土保持条例](原文/武汉市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181821b26290182237298e623c8) | 32 | [第 27 条 · 罚款区间](数值规则.lean#L700) |
| [武汉市水资源保护条例](原文/武汉市水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744) | 55 | [第 52 条 · 罚款区间](数值规则.lean#L713) |
| [武汉市汉剧保护传承条例](原文/武汉市汉剧保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b116ff51bf0) | 36 | [第 34 条 · 罚款区间](数值规则.lean#L729) |
| [武汉市法律援助条例](原文/武汉市法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811) | 37 | [第 24 条 · 期限余量](数值规则.lean#L742) |
| [武汉市测绘管理条例](原文/武汉市测绘管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326) | 52 | [第 35 条 · 期限余量](数值规则.lean#L755) |
| [武汉市湖泊保护条例](原文/武汉市湖泊保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d5bf03878) | 38 | [第 32 条 · 罚款区间](数值规则.lean#L769) |
| [武汉市燃放烟花爆竹安全管理规定](原文/武汉市燃放烟花爆竹安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ab125293b) | 14 | [第 8 条 · 罚款区间](数值规则.lean#L782) |
| [武汉市燃气管理条例](原文/武汉市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e) | 58 | [第 11 条 · 期限余量](数值规则.lean#L797) |
| [武汉市物业管理条例](原文/武汉市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61) | 83 | [第 11 条 · 期限余量](数值规则.lean#L810) |
| [武汉市知识产权促进和保护条例](原文/武汉市知识产权促进和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb) | 53 | [53](施行日期.lean#L1) |
| [武汉市禁止生产销售使用含磷洗涤用品规定](原文/武汉市禁止生产销售使用含磷洗涤用品规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6155784201615685f4410217) | 17 | [第 14 条 · 罚款区间](数值规则.lean#L823) |
| [武汉市禁毒条例](原文/武汉市禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a) | 58 | [第 41 条 · 期限余量](数值规则.lean#L836) |
| [武汉市精神卫生条例](原文/武汉市精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c) | 51 | [第 47 条 · 罚款区间](数值规则.lean#L853) |
| [武汉市蔬菜农药残留监督管理条例](原文/武汉市蔬菜农药残留监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862415bec09f6) | 21 | [第 14 条 · 期限余量](数值规则.lean#L869) |
| [武汉市见义勇为人员奖励和保护条例](原文/武汉市见义勇为人员奖励和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082) | 39 | [第 10 条 · 期限余量](数值规则.lean#L884) |
| [武汉市轨道交通管理条例](原文/武汉市轨道交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a) | 72 | [第 42 条 · 期限余量](数值规则.lean#L898) |
| [武汉市遗体捐献条例](原文/武汉市遗体捐献条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223752d4e23cd) | 23 | [第 19 条 · 罚款区间](数值规则.lean#L912) |
| [武汉市防洪管理规定](原文/武汉市防洪管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb60fab1935a2) | 24 | [第 22 条 · 罚款区间](数值规则.lean#L928) |
| [武汉市院前医疗急救条例](原文/武汉市院前医疗急救条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed) | 41 | [第 34 条 · 罚款区间](数值规则.lean#L947) |
| [武汉市非物质文化遗产保护条例](原文/武汉市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf) | 42 | [第 38 条 · 罚款区间](数值规则.lean#L960) |
| [武汉市预算审查监督条例](原文/武汉市预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120) | 55 | [第 37 条 · 期限余量](数值规则.lean#L973) |
| [武汉市鼓励和保护台湾同胞投资办法](原文/武汉市鼓励和保护台湾同胞投资办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630) | 38 | [第 9 条 · 期限余量](数值规则.lean#L986) |
| [武汉市人民代表大会及其常务委员会制定地方性法规办法](原文/武汉市人民代表大会及其常务委员会制定地方性法规办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6) | 59 | — |
| [武汉市人民调解条例](原文/武汉市人民调解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2) | 38 | — |
| [武汉市人民防空条例](原文/武汉市人民防空条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fffed6e6a36) | 40 | — |
| [武汉市企业和企业经营者权益保护条例](原文/武汉市企业和企业经营者权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e) | 36 | — |
| [武汉市促进革命老区发展办法](原文/武汉市促进革命老区发展办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281ea36aee) | 27 | — |
| [武汉市区人民代表大会常务委员会街道工作委员会工作条例](原文/武汉市区人民代表大会常务委员会街道工作委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a2f70949a0106) | 14 | — |
| [武汉市城市更新条例](原文/武汉市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a) | 57 | — |
| [武汉市多元化解纠纷促进条例](原文/武汉市多元化解纠纷促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561) | 53 | — |
| [武汉市实施《中华人民共和国中小企业促进法》办法](原文/武汉市实施《中华人民共和国中小企业促进法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f23594f84) | 29 | — |
| [武汉市实施《中华人民共和国残疾人保障法》办法](原文/武汉市实施《中华人民共和国残疾人保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d) | 45 | — |
| [武汉市实施《中华人民共和国红十字会法》办法](原文/武汉市实施《中华人民共和国红十字会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181809e31380180a7ff7cbd4a2a) | 26 | — |
| [武汉市建筑节能与新型墙体材料应用管理条例](原文/武汉市建筑节能与新型墙体材料应用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d) | 38 | — |
| [武汉市志愿服务条例](原文/武汉市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa) | 50 | — |
| [武汉市执法责任制工作条例](原文/武汉市执法责任制工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862e9bb0e0c19) | 待核 | — |
| [武汉市推进科技创新中心建设条例](原文/武汉市推进科技创新中心建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5) | 57 | — |
| [武汉市文明行为促进条例](原文/武汉市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df) | 48 | — |
| [武汉市智能网联汽车发展促进条例](原文/武汉市智能网联汽车发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c) | 48 | — |
| [武汉市档案管理条例](原文/武汉市档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbbe8304242f) | 27 | — |
| [武汉市森林资源管理办法](原文/武汉市森林资源管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c) | 42 | — |
| [武汉市爱国卫生促进条例](原文/武汉市爱国卫生促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201) | 42 | — |
| [武汉市献血条例](原文/武汉市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188321ae101886a41eb2e0122) | 38 | — |
| [武汉市科技创新促进条例](原文/武汉市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8) | 53 | — |
| [武汉市终身学习促进条例](原文/武汉市终身学习促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c) | 36 | — |
| [武汉市街道办事处条例](原文/武汉市街道办事处条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016402f578e57272) | 24 | — |
| [武汉市预防职务犯罪工作条例](原文/武汉市预防职务犯罪工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128057bb8471f) | 22 | — |
| [武汉经济技术开发区条例](原文/武汉经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770) | 41 | — |
