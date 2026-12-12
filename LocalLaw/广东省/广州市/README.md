# 广州市地方性法规

[返回广东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **114 件**。其中 104 件合计 **4,798 条**，10 件条数待核。已开始 82 件，含 81 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [广州早茶传承保护规定](https://wglj.gz.gov.cn/xxgk/gzdt/tzgsgg/content/post_10753247.html)

2026年1月21日市人大常委会通过，2026年3月26日省人大常委会批准。

> 第八条　广州早茶经营者应当保障消费者的知情权和选择权，在菜单上或者以其他显著方式，向消费者明示早茶食品以传统方式现场制作或者非传统方式制作。销售以传统方式现场制作和非传统方式制作的同一种早茶食品，可以实行不同价格。
> 以传统方式现场制作的早茶食品，从食品制成到提供食用时间不超过二十四小时；因传统技艺制作需要超过二十四小时的，由市餐饮相关行业协会等予以明确。
> 广州早茶经营者应当通过设立透明式、开放式、视频监控式厨房或者参观通道等形式，向消费者展示广式点心等食品加工制作过程。

[第 8 条 · 第二款 · 查看 Lean 形式化](广州早茶传承保护规定.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def withinOrdinaryLimit (made served : Nat) : Prop :=
  made ≤ served ∧ served - made ≤ 24 * 60 * 60

theorem firstSecondOver (made served : Nat) (ordered : made ≤ served) :
    ¬ withinOrdinaryLimit made served ↔ made + 86401 ≤ served := by
  unfold withinOrdinaryLimit
  omega

example (t : Nat) : withinOrdinaryLimit t (t + 86400) := by
  unfold withinOrdinaryLimit
  omega

example (t : Nat) : ¬ withinOrdinaryLimit t (t + 86401) := by
  unfold withinOrdinaryLimit
  omega

example : ¬ withinOrdinaryLimit 100 99 := by unfold withinOrdinaryLimit; omega
```

</details>

### [广州市南沙人才发展促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b69e3e61752)

索引公布日 2026-10-14。

> 第二十条　本条例自2026年11月1日起施行。

[第 20 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261101 day

theorem boundary : ¬ started 20261031 ∧ started 20261101 := by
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
| [广州早茶传承保护规定](原文/广州早茶传承保护规定.md) | [法源](https://wglj.gz.gov.cn/xxgk/gzdt/tzgsgg/content/post_10753247.html) | 14 | [8](广州早茶传承保护规定.lean#L15) |
| [广州市不动产登记办法](原文/广州市不动产登记办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55) | 45 | [第 13 条 · 期限余量](数值规则.lean#L11) |
| [广州市专利保护和促进规定](原文/广州市专利保护和促进规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bde2e7c170964) | 20 | [第 10 条 · 期限余量](数值规则.lean#L26) |
| [广州市中新广州知识城条例](原文/广州市中新广州知识城条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76) | 63 | [第 17 条 · 期限余量](数值规则.lean#L42) |
| [广州市人才市场管理条例](原文/广州市人才市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a548169c) | 29 | [第 24 条 · 罚款区间](数值规则.lean#L56) |
| [广州市人民防空管理规定](原文/广州市人民防空管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfedd039d49f6) | 59 | [第 32 条 · 期限余量](数值规则.lean#L72) |
| [广州市优化营商环境条例](原文/广州市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef) | 92 | [第 80 条 · 期限余量](数值规则.lean#L87) |
| [广州市传统风貌建筑保护规定](原文/广州市传统风貌建筑保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892e26c908628a) | 21 | [第 20 条 · 罚款区间](数值规则.lean#L102) |
| [广州市供水用水条例](原文/广州市供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7) | 76 | [第 29 条 · 期限余量](数值规则.lean#L118) |
| [广州市供用电条例](原文/广州市供用电条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622) | 47 | [第 41 条 · 期限余量](数值规则.lean#L131) |
| [广州市依法行政条例](原文/广州市依法行政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4) | 70 | [第 42 条 · 期限余量](数值规则.lean#L144) |
| [广州市信息化促进条例](原文/广州市信息化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4) | 58 | [第 53 条 · 罚款区间](数值规则.lean#L160) |
| [广州市停车场条例](原文/广州市停车场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68) | 39 | [第 14 条 · 期限余量](数值规则.lean#L173) |
| [广州市全民健身条例](原文/广州市全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77) | 50 | [第 38 条 · 期限余量](数值规则.lean#L188) |
| [广州市公共休闲场地安全管理规定](原文/广州市公共休闲场地安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce70e73a52ee0) | 8 | [第 6 条 · 罚款区间](数值规则.lean#L202) |
| [广州市公共图书馆条例](原文/广州市公共图书馆条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22) | 58 | [第 52 条 · 期限余量](数值规则.lean#L217) |
| [广州市公共汽车电车客运管理条例](原文/广州市公共汽车电车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f) | 63 | [第 53 条 · 期限余量](数值规则.lean#L231) |
| [广州市公园条例](原文/广州市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a) | 63 | [第 47 条 · 罚款区间](数值规则.lean#L244) |
| [广州市养犬管理条例](原文/广州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843) | 61 | [第 36 条 · 期限余量](数值规则.lean#L257) |
| [广州市养老服务条例](原文/广州市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd) | 77 | [第 73 条 · 罚款区间](数值规则.lean#L270) |
| [广州市劳动关系三方协商规定](原文/广州市劳动关系三方协商规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128587b7e17cf) | 32 | [第 20 条 · 期限余量](数值规则.lean#L287) |
| [广州市南沙人才发展促进条例](原文/广州市南沙人才发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b69e3e61752) | 20 | [20](施行日期.lean#L1) |
| [广州市博物馆规定](原文/广州市博物馆规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf) | 55 | [第 28 条 · 期限余量](数值规则.lean#L302) |
| [广州市历史文化名城保护条例](原文/广州市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8) | 67 | [第 35 条 · 期限余量](数值规则.lean#L316) |
| [广州市反餐饮浪费条例](原文/广州市反餐饮浪费条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692ed91aa22bf) | 31 | [第 28 条 · 罚款区间](数值规则.lean#L330) |
| [广州市国土空间规划条例](原文/广州市国土空间规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e) | 76 | [第 72 条 · 罚款区间](数值规则.lean#L343) |
| [广州市地名管理规定](原文/广州市地名管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b82a59f7b0106) | 28 | [第 23 条 · 罚款区间](数值规则.lean#L356) |
| [广州市地方性法规制定办法](原文/广州市地方性法规制定办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664) | 78 | [第 64 条 · 期限余量](数值规则.lean#L370) |
| [广州市城市快速路路政管理条例](原文/广州市城市快速路路政管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193b95d61047668) | 18 | [第 13 条 · 罚款区间](数值规则.lean#L383) |
| [广州市城市管理综合执法条例](原文/广州市城市管理综合执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a) | 47 | [第 32 条 · 期限余量](数值规则.lean#L401) |
| [广州市城市轨道交通管理条例](原文/广州市城市轨道交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8) | 40 | [第 23 条 · 期限余量](数值规则.lean#L415) |
| [广州市城镇房地产登记办法](原文/广州市城镇房地产登记办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc) | 54 | [第 42 条 · 期限余量](数值规则.lean#L431) |
| [广州市妇女权益保障规定](原文/广州市妇女权益保障规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa) | 41 | [第 33 条 · 期限余量](数值规则.lean#L444) |
| [广州市学校安全管理条例](原文/广州市学校安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527) | 60 | [第 55 条 · 罚款区间](数值规则.lean#L458) |
| [广州市安全生产条例](原文/广州市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96) | 67 | [第 48 条 · 期限余量](数值规则.lean#L471) |
| [广州市宗教事务管理条例](原文/广州市宗教事务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33) | 44 | [第 14 条 · 期限余量](数值规则.lean#L485) |
| [广州市实施《中华人民共和国工会法》办法](原文/广州市实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444db541d606f) | 30 | [第 19 条 · 期限余量](数值规则.lean#L498) |
| [广州市巡游出租汽车客运管理条例](原文/广州市巡游出租汽车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e) | 58 | [第 16 条 · 期限余量](数值规则.lean#L512) |
| [广州市市容环境卫生管理规定](原文/广州市市容环境卫生管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1) | 64 | [第 57 条 · 罚款区间](数值规则.lean#L526) |
| [广州市平安建设条例](原文/广州市平安建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0) | 52 | [第 16 条 · 期限余量](数值规则.lean#L539) |
| [广州市幼儿园条例](原文/广州市幼儿园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d) | 62 | [第 16 条 · 期限余量](数值规则.lean#L554) |
| [广州市建筑废弃物管理条例](原文/广州市建筑废弃物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1) | 46 | [第 9 条 · 期限余量](数值规则.lean#L569) |
| [广州市快递条例](原文/广州市快递条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d501892e212ae06655) | 51 | [第 23 条 · 期限余量](数值规则.lean#L584) |
| [广州市慈善促进条例](原文/广州市慈善促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36f2629d044e) | 39 | [第 23 条 · 期限余量](数值规则.lean#L598) |
| [广州市房地产中介服务管理条例](原文/广州市房地产中介服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857e5af1739) | 36 | [第 8 条 · 期限余量](数值规则.lean#L612) |
| [广州市房屋使用安全管理条例](原文/广州市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765699f6188b) | 50 | [第 30 条 · 期限余量](数值规则.lean#L626) |
| [广州市房屋租赁管理规定](原文/广州市房屋租赁管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174099f4b89500a) | 24 | [第 22 条 · 罚款区间](数值规则.lean#L641) |
| [广州市排水条例](原文/广州市排水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f) | 61 | [第 25 条 · 期限余量](数值规则.lean#L654) |
| [广州市控制吸烟条例](原文/广州市控制吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87dc3df972e5) | 31 | [第 25 条 · 罚款区间](数值规则.lean#L668) |
| [广州市数据条例](原文/广州市数据条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de326f21619f) | 45 | [第 7 条 · 期限余量](数值规则.lean#L682) |
| [广州市文物保护规定](原文/广州市文物保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf) | 48 | [第 46 条 · 罚款区间](数值规则.lean#L697) |
| [广州市旅游条例](原文/广州市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6) | 70 | [第 65 条 · 罚款区间](数值规则.lean#L714) |
| [广州市未成年人保护规定](原文/广州市未成年人保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524) | 61 | [第 39 条 · 期限余量](数值规则.lean#L727) |
| [广州市森林公园管理条例](原文/广州市森林公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b975745b7b9e) | 25 | [第 22 条 · 罚款区间](数值规则.lean#L742) |
| [广州市残疾人权益保障条例](原文/广州市残疾人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf) | 63 | [第 50 条 · 期限余量](数值规则.lean#L757) |
| [广州市水务管理条例](原文/广州市水务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a) | 60 | [第 53 条 · 罚款区间](数值规则.lean#L771) |
| [广州市水域市容环境卫生管理条例](原文/广州市水域市容环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ea1d78854a8) | 51 | [第 41 条 · 罚款区间](数值规则.lean#L784) |
| [广州市流溪河流域保护条例](原文/广州市流溪河流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158) | 68 | [第 59 条 · 罚款区间](数值规则.lean#L797) |
| [广州市消防规定](原文/广州市消防规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e) | 41 | [第 37 条 · 罚款区间](数值规则.lean#L810) |
| [广州市湿地保护规定](原文/广州市湿地保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba) | 64 | [第 63 条 · 期限余量](数值规则.lean#L823) |
| [广州市烟花爆竹安全管理规定](原文/广州市烟花爆竹安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176219334634cb6) | 25 | [第 21 条 · 罚款区间](数值规则.lean#L837) |
| [广州市燃气管理条例](原文/广州市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd83dec355474) | 46 | [第 11 条 · 期限余量](数值规则.lean#L850) |
| [广州市物业小区电动汽车充电设施建设管理规定](原文/广州市物业小区电动汽车充电设施建设管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d0971010781) | 19 | [第 18 条 · 罚款区间](数值规则.lean#L865) |
| [广州市物业管理条例](原文/广州市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a) | 110 | [第 52 条 · 期限余量](数值规则.lean#L878) |
| [广州市生态公益林条例](原文/广州市生态公益林条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae) | 37 | [第 32 条 · 罚款区间](数值规则.lean#L893) |
| [广州市生态环境保护条例](原文/广州市生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd) | 64 | [第 24 条 · 期限余量](数值规则.lean#L911) |
| [广州市生活垃圾分类管理条例](原文/广州市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab) | 64 | [第 62 条 · 罚款区间](数值规则.lean#L924) |
| [广州市生猪屠宰和生猪产品流通管理条例](原文/广州市生猪屠宰和生猪产品流通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5) | 49 | [第 38 条 · 罚款区间](数值规则.lean#L937) |
| [广州市电动自行车管理规定](原文/广州市电动自行车管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e) | 55 | [第 14 条 · 期限余量](数值规则.lean#L950) |
| [广州市白云山风景名胜区保护条例](原文/广州市白云山风景名胜区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95b2c4a7ab7) | 34 | [第 30 条 · 期限余量](数值规则.lean#L965) |
| [广州市社会医疗保险条例](原文/广州市社会医疗保险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12) | 65 | [第 47 条 · 期限余量](数值规则.lean#L978) |
| [广州市社会工作服务条例](原文/广州市社会工作服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247) | 47 | [第 8 条 · 期限余量](数值规则.lean#L994) |
| [广州市禁止滥食野生动物条例](原文/广州市禁止滥食野生动物条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb06c70d392f) | 29 | [第 23 条 · 罚款区间](数值规则.lean#L1009) |
| [广州市绿化条例](原文/广州市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1) | 73 | [第 40 条 · 期限余量](数值规则.lean#L1022) |
| [广州市职业教育促进条例](原文/广州市职业教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd9e5553336) | 21 | [第 20 条 · 罚款区间](数值规则.lean#L1037) |
| [广州市违法建设查处条例](原文/广州市违法建设查处条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019444cefbfa7820) | 33 | [第 26 条 · 期限余量](数值规则.lean#L1050) |
| [广州市邮政管理条例](原文/广州市邮政管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97f40487c20) | 34 | [第 20 条 · 期限余量](数值规则.lean#L1065) |
| [广州市野生动物放生管理规定](原文/广州市野生动物放生管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb72537fd1ab8) | 11 | [第 10 条 · 罚款区间](数值规则.lean#L1083) |
| [广州市销售燃放烟花爆竹管理规定](原文/广州市销售燃放烟花爆竹管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c6e521baf) | 19 | [第 11 条 · 罚款区间](数值规则.lean#L1098) |
| [广州市非机动车和摩托车管理规定](原文/广州市非机动车和摩托车管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2) | 54 | [第 28 条 · 期限余量](数值规则.lean#L1112) |
| [广州市预防职务犯罪条例](原文/广州市预防职务犯罪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36) | 46 | [第 34 条 · 期限余量](数值规则.lean#L1125) |
| [广州市饮用水水源污染防治规定](原文/广州市饮用水水源污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71401f10a0d) | 32 | [第 31 条 · 罚款区间](数值规则.lean#L1139) |
| [广州国际商事仲裁中心建设条例](原文/广州国际商事仲裁中心建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8313ad26930) | 40 | — |
| [广州市中小学生心理健康促进条例](原文/广州市中小学生心理健康促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019304559eba6f6f) | 35 | — |
| [广州市临空经济区条例](原文/广州市临空经济区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d1a3d72817) | 30 | — |
| [广州市人民代表大会代表议案条例](原文/广州市人民代表大会代表议案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854be921431) | 26 | — |
| [广州市人民代表大会常务委员会关于取消广州市地方性法规中的部分行政审批和备案事项的决定](原文/广州市人民代表大会常务委员会关于取消广州市地方性法规中的部分行政审批和备案事项的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba742017414f8bd346516) | 待核 | — |
| [广州市人民代表大会常务委员会关于取消广州市地方性法规中的部分行政许可事项的决定](原文/广州市人民代表大会常务委员会关于取消广州市地方性法规中的部分行政许可事项的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287eab85391c) | 待核 | — |
| [广州市人民代表大会常务委员会关于取消广州市地方性法规中的部分行政许可事项（第二批）的决定](原文/广州市人民代表大会常务委员会关于取消广州市地方性法规中的部分行政许可事项（第二批）的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287eb3983921) | 待核 | — |
| [广州市低空经济发展条例](原文/广州市低空经济发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2b73c660ef) | 41 | — |
| [广州市公共场所外语标识管理规定](原文/广州市公共场所外语标识管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e65df1c0e84) | 11 | — |
| [广州市南沙新区条例](原文/广州市南沙新区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572) | 77 | — |
| [广州市城中村改造条例](原文/广州市城中村改造条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377) | 39 | — |
| [广州市增城经济技术开发区条例](原文/广州市增城经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f94d809505ed) | 待核 | — |
| [广州市奖励和保护见义勇为人员条例](原文/广州市奖励和保护见义勇为人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96b0ad076e6) | 25 | — |
| [广州市志愿服务规定](原文/广州市志愿服务规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024df301860715cc0320f2) | 待核 | — |
| [广州市支持民营经济发展条例](原文/广州市支持民营经济发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d23804775b7) | 41 | — |
| [广州市政务服务条例](原文/广州市政务服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa9fb883a70) | 24 | — |
| [广州市教育经费投入与管理条例](原文/广州市教育经费投入与管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96c57a776f6) | 28 | — |
| [广州市数字经济促进条例](原文/广州市数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265) | 89 | — |
| [广州市文明行为促进条例](原文/广州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081749157b20174a02b03240702) | 待核 | — |
| [广州市智能网联汽车创新发展条例](原文/广州市智能网联汽车创新发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2edeb60a92) | 38 | — |
| [广州市机动车排气污染防治规定](原文/广州市机动车排气污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bd4a203552f6e) | 33 | — |
| [广州市殡葬管理规定](原文/广州市殡葬管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfeefa07e4833) | 30 | — |
| [广州市母乳喂养促进条例](原文/广州市母乳喂养促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741fcafc7770f8) | 待核 | — |
| [广州市水上治安管理条例](原文/广州市水上治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855c8a61527) | 待核 | — |
| [广州市矛盾纠纷多元化解条例](原文/广州市矛盾纠纷多元化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c7e9e0e7734) | 41 | — |
| [广州市社会急救医疗管理条例](原文/广州市社会急救医疗管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186548a900186733fe7a7020f) | 待核 | — |
| [广州市科学技术普及条例](原文/广州市科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0) | 38 | — |
| [广州市科技创新条例](原文/广州市科技创新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6) | 95 | — |
| [广州市绣花式城市治理规定](原文/广州市绣花式城市治理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193045a87916fa8) | 13 | — |
| [广州市青年创新创业促进条例](原文/广州市青年创新创业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024faf0186071b644f2812) | 待核 | — |
| [广州市餐饮场所污染防治规定](原文/广州市餐饮场所污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ebc83dd7251) | 32 | — |
| [广州经济技术开发区条例](原文/广州经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193046351d30e94) | 34 | — |
