# 长春市地方性法规

[返回吉林省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **95 件**。其中 92 件合计 **4,222 条**，3 件条数待核。已开始 65 件，含 64 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [长春市公园条例](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8)

2013年6月28日通过，2013年9月27日批准，2021年10月29日修正，2021年11月25日批准，国家库索引公布日2021年12月3日。

> 第三十二条　公园应当每日开放。因维修改造等原因闭园超过二十四小时的，园林绿化主管部门应当提前予以公示。

[第 32 条 · 全文 · 查看 Lean 形式化](长春市公园条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsNoticeRequirement (qualifyingClosure : Bool)
    (seconds : Nat) (noticeGivenInAdvance : Bool) : Prop :=
  (qualifyingClosure = true ∧ 86400 < seconds) → noticeGivenInAdvance = true

theorem long_closure_requires_advance_notice (seconds : Nat) (h : 86400 < seconds)
    (noticeGivenInAdvance : Bool)
    (meets : meetsNoticeRequirement true seconds noticeGivenInAdvance) :
    noticeGivenInAdvance = true :=
  meets ⟨rfl, h⟩

example : meetsNoticeRequirement true 86400 false := by unfold meetsNoticeRequirement; decide
example : ¬ meetsNoticeRequirement true 86401 false := by unfold meetsNoticeRequirement; decide
example : meetsNoticeRequirement true 86401 true := by unfold meetsNoticeRequirement; decide
```

</details>

### [长春市知识产权保护与促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0137e073a0059)

索引公布日 2026-08-05。

> 第五十条　本条例自2026年9月1日起施行。

[第 50 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260901 day

theorem boundary : ¬ started 20260831 ∧ started 20260901 := by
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
| [长春市公园条例](原文/长春市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8) | 45 | [32](长春市公园条例.lean#L15) |
| [长春净月潭风景名胜区保护管理条例](原文/长春净月潭风景名胜区保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5) | 38 | [第 34 条 · 罚款区间](数值规则.lean#L11) |
| [长春市专利管理条例](原文/长春市专利管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128175b9257ed) | 32 | [第 30 条 · 罚款区间](数值规则.lean#L24) |
| [长春市人民代表大会常务委员会人事任免办法](原文/长春市人民代表大会常务委员会人事任免办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71) | 37 | [第 30 条 · 期限余量](数值规则.lean#L37) |
| [长春市企业负担监督管理条例](原文/长春市企业负担监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892db30497b) | 23 | [第 15 条 · 期限余量](数值规则.lean#L50) |
| [长春市伊通河城区段管理条例](原文/长春市伊通河城区段管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b50018829a330f12b4f) | 29 | [第 25 条 · 罚款区间](数值规则.lean#L64) |
| [长春市住房公积金管理条例](原文/长春市住房公积金管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3) | 45 | [第 16 条 · 期限余量](数值规则.lean#L77) |
| [长春市供水条例](原文/长春市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678) | 66 | [第 40 条 · 期限余量](数值规则.lean#L90) |
| [长春市促进中小企业发展条例](原文/长春市促进中小企业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52) | 45 | [第 43 条 · 期限余量](数值规则.lean#L104) |
| [长春市公共交通治安管理条例](原文/长春市公共交通治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666afb4227d8a) | 38 | [第 35 条 · 罚款区间](数值规则.lean#L117) |
| [长春市养犬管理条例](原文/长春市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca) | 44 | [第 18 条 · 期限余量](数值规则.lean#L130) |
| [长春市养老服务条例](原文/长春市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46) | 85 | [第 37 条 · 期限余量](数值规则.lean#L143) |
| [长春市农业机械管理条例](原文/长春市农业机械管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63) | 54 | [第 41 条 · 罚款区间](数值规则.lean#L157) |
| [长春市农村供水条例](原文/长春市农村供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666957c357ace) | 34 | [第 30 条 · 罚款区间](数值规则.lean#L170) |
| [长春市农村环境治理条例](原文/长春市农村环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983) | 54 | [第 52 条 · 罚款区间](数值规则.lean#L187) |
| [长春市制定地方性法规的规定](原文/长春市制定地方性法规的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c) | 56 | [第 40 条 · 期限余量](数值规则.lean#L200) |
| [长春市动物诊疗机构管理条例](原文/长春市动物诊疗机构管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755465c62550) | 36 | [第 32 条 · 罚款区间](数值规则.lean#L213) |
| [长春市危险废物污染环境防治条例](原文/长春市危险废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a339ea5078) | 24 | [第 23 条 · 罚款区间](数值规则.lean#L226) |
| [长春市历史文化名城保护条例](原文/长春市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2) | 52 | [第 17 条 · 期限余量](数值规则.lean#L239) |
| [长春市反餐饮浪费条例](原文/长春市反餐饮浪费条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2809b1b5f13) | 26 | [第 23 条 · 罚款区间](数值规则.lean#L253) |
| [长春市国有土地上房屋征收与补偿条例](原文/长春市国有土地上房屋征收与补偿条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3) | 40 | [第 24 条 · 期限余量](数值规则.lean#L266) |
| [长春市地震安全性评价管理条例](原文/长春市地震安全性评价管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf5901d11cb7) | 17 | [第 15 条 · 罚款区间](数值规则.lean#L281) |
| [长春市城乡规划条例](原文/长春市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8) | 84 | [第 8 条 · 期限余量](数值规则.lean#L294) |
| [长春市城市供热管理条例](原文/长春市城市供热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643) | 65 | [第 23 条 · 期限余量](数值规则.lean#L307) |
| [长春市城市公共汽电车客运管理条例](原文/长春市城市公共汽电车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10) | 49 | [第 46 条 · 罚款区间](数值规则.lean#L320) |
| [长春市城市客运出租汽车管理条例](原文/长春市城市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4) | 34 | [第 14 条 · 期限余量](数值规则.lean#L340) |
| [长春市城市建设档案管理条例](原文/长春市城市建设档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff) | 36 | [第 32 条 · 罚款区间](数值规则.lean#L353) |
| [长春市城市房地产交易管理条例](原文/长春市城市房地产交易管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5) | 49 | [第 41 条 · 期限余量](数值规则.lean#L366) |
| [长春市城市房地产开发经营管理条例](原文/长春市城市房地产开发经营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c) | 35 | [第 30 条 · 期限余量](数值规则.lean#L386) |
| [长春市城市房屋安全管理条例](原文/长春市城市房屋安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e8794c7020) | 34 | [第 30 条 · 罚款区间](数值规则.lean#L399) |
| [长春市城市绿化条例](原文/长春市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1) | 52 | [第 45 条 · 罚款区间](数值规则.lean#L412) |
| [长春市城市节约用水管理条例](原文/长春市城市节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886a0203e30) | 39 | [第 36 条 · 期限余量](数值规则.lean#L425) |
| [长春市妇女权益保障条例](原文/长春市妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137) | 44 | [第 42 条 · 期限余量](数值规则.lean#L439) |
| [长春市安全生产条例](原文/长春市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3) | 69 | [第 60 条 · 罚款区间](数值规则.lean#L452) |
| [长春市客运出租汽车管理条例](原文/长春市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702) | 66 | [第 46 条 · 期限余量](数值规则.lean#L465) |
| [长春市市容和环境卫生管理条例](原文/长春市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a) | 70 | [第 40 条 · 罚款区间](数值规则.lean#L478) |
| [长春市市政设施管理条例](原文/长春市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3) | 79 | [第 76 条 · 罚款区间](数值规则.lean#L492) |
| [长春市房屋登记条例](原文/长春市房屋登记条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f) | 83 | [第 34 条 · 期限余量](数值规则.lean#L505) |
| [长春市文物保护条例](原文/长春市文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba3676001fd9) | 33 | [第 29 条 · 罚款区间](数值规则.lean#L525) |
| [长春市旅游促进条例](原文/长春市旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0) | 56 | [第 52 条 · 罚款区间](数值规则.lean#L538) |
| [长春市无规定动物疫病区建设管理条例](原文/长春市无规定动物疫病区建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882470fd11038c) | 54 | [第 49 条 · 罚款区间](数值规则.lean#L551) |
| [长春市机动车停车场管理条例](原文/长春市机动车停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70) | 46 | [第 18 条 · 期限余量](数值规则.lean#L564) |
| [长春市档案安全保护条例](原文/长春市档案安全保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32) | 42 | [第 38 条 · 罚款区间](数值规则.lean#L586) |
| [长春市森林资源管理条例](原文/长春市森林资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72) | 58 | [第 45 条 · 罚款区间](数值规则.lean#L604) |
| [长春市气象灾害防御条例](原文/长春市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1) | 55 | [第 53 条 · 罚款区间](数值规则.lean#L617) |
| [长春市水土保持条例](原文/长春市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873cc1531bf) | 32 | [第 28 条 · 罚款区间](数值规则.lean#L633) |
| [长春市水资源管理条例](原文/长春市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1) | 43 | [第 39 条 · 罚款区间](数值规则.lean#L646) |
| [长春市永久基本农田保护条例](原文/长春市永久基本农田保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b) | 43 | [第 37 条 · 罚款区间](数值规则.lean#L659) |
| [长春市燃放烟花爆竹安全管理条例](原文/长春市燃放烟花爆竹安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f9f63887) | 17 | [第 11 条 · 罚款区间](数值规则.lean#L672) |
| [长春市燃气管理条例](原文/长春市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe) | 80 | [第 49 条 · 期限余量](数值规则.lean#L685) |
| [长春市生活垃圾分类管理条例](原文/长春市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc) | 56 | [第 51 条 · 罚款区间](数值规则.lean#L699) |
| [长春市电梯安全管理条例](原文/长春市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78) | 53 | [第 19 条 · 期限余量](数值规则.lean#L716) |
| [长春市知识产权保护与促进条例](原文/长春市知识产权保护与促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0137e073a0059) | 50 | [50](施行日期.lean#L1) |
| [长春市社会急救医疗管理条例](原文/长春市社会急救医疗管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d) | 48 | [第 46 条 · 罚款区间](数值规则.lean#L744) |
| [长春市社会科学优秀成果奖励条例](原文/长春市社会科学优秀成果奖励条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887a9403f02) | 22 | [第 15 条 · 期限余量](数值规则.lean#L757) |
| [长春市精神卫生条例](原文/长春市精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30) | 42 | [第 38 条 · 罚款区间](数值规则.lean#L770) |
| [长春市统计管理条例](原文/长春市统计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8) | 51 | [第 20 条 · 期限余量](数值规则.lean#L783) |
| [长春市肉品管理条例](原文/长春市肉品管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5) | 51 | [第 18 条 · 期限余量](数值规则.lean#L797) |
| [长春市节约用水条例](原文/长春市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d) | 49 | [第 14 条 · 期限余量](数值规则.lean#L811) |
| [长春市轨道交通管理条例](原文/长春市轨道交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff) | 57 | [第 55 条 · 罚款区间](数值规则.lean#L825) |
| [长春市邮政条例](原文/长春市邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722) | 39 | [第 29 条 · 期限余量](数值规则.lean#L838) |
| [长春市陆生野生动物保护条例](原文/长春市陆生野生动物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b) | 44 | [第 40 条 · 罚款区间](数值规则.lean#L852) |
| [长春市预算审查监督条例](原文/长春市预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816ec2c578b) | 30 | [第 12 条 · 期限余量](数值规则.lean#L866) |
| [长春市预防和制止家庭暴力条例](原文/长春市预防和制止家庭暴力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820) | 38 | [第 20 条 · 期限余量](数值规则.lean#L879) |
| [长春市饮用水水源保护条例](原文/长春市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba) | 44 | [第 31 条 · 罚款区间](数值规则.lean#L893) |
| [长春市乡村振兴促进条例](原文/长春市乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7) | 61 | — |
| [长春市人才发展促进条例](原文/长春市人才发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267) | 66 | — |
| [长春市人民代表大会专门委员会工作规则](原文/长春市人民代表大会专门委员会工作规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200188244188375e50) | 37 | — |
| [长春市人民代表大会常务委员会主任会议工作规则](原文/长春市人民代表大会常务委员会主任会议工作规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b140188243ee0bb74e1) | 16 | — |
| [长春市人民代表大会常务委员会议事规则](原文/长春市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e) | 54 | — |
| [长春市人民代表大会议事规则](原文/长春市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c) | 77 | — |
| [长春市优化营商环境条例](原文/长春市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e) | 83 | — |
| [长春市保护老年人合法权益条例](原文/长春市保护老年人合法权益条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282258096443) | 28 | — |
| [长春市全民健身条例](原文/长春市全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4) | 38 | — |
| [长春市农业技术推广条例](原文/长春市农业技术推广条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557) | 37 | — |
| [长春市农作物秸秆露天禁烧和综合利用管理条例](原文/长春市农作物秸秆露天禁烧和综合利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600aed0563053) | 待核 | — |
| [长春市地名管理条例](原文/长春市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba35c22e1f9d) | 32 | — |
| [长春市城乡社区治理促进条例](原文/长春市城乡社区治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5) | 49 | — |
| [长春市城市管理条例](原文/长春市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f) | 54 | — |
| [长春市学前教育条例](原文/长春市学前教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42) | 50 | — |
| [长春市少数民族权益保障条例](原文/长春市少数民族权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9) | 46 | — |
| [长春市散装水泥管理条例](原文/长春市散装水泥管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e756455b87b26) | 25 | — |
| [长春市文明行为促进条例](原文/长春市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278b4b56674b6) | 待核 | — |
| [长春市档案征集条例](原文/长春市档案征集条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128249bbf66e0) | 23 | — |
| [长春市残疾人保障若干规定](原文/长春市残疾人保障若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f680a936dd) | 20 | — |
| [长春市海绵城市建设管理条例](原文/长春市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f1d5f1b0a65) | 32 | — |
| [长春市物业管理条例](原文/长春市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b34d642610ce) | 待核 | — |
| [长春市科技创新条例](原文/长春市科技创新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232) | 81 | — |
| [长春市老年人权益保障条例](原文/长春市老年人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8) | 55 | — |
| [长春市节约能源条例](原文/长春市节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5ecc33630) | 27 | — |
| [长春市街道办事处工作条例](原文/长春市街道办事处工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3) | 50 | — |
| [长春市辽河流域协同保护条例](原文/长春市辽河流域协同保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a3850ec542d) | 22 | — |
| [长春汽车经济技术开发区条例](原文/长春汽车经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883) | 32 | — |
| [长春莲花山生态旅游度假区管理条例](原文/长春莲花山生态旅游度假区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bbb8a4e5276c) | 33 | — |
| [长春高新技术产业开发区条例](原文/长春高新技术产业开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1) | 53 | — |
