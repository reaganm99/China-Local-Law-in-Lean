# 江苏省地方性法规

[返回江苏省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **250 件**。其中 240 件合计 **12,427 条**，10 件条数待核。已开始 1 件，含 2 条规则和 0 条施行日。

## 原文与 Lean 形式化

### [江苏省电动自行车管理条例](https://www.jsrd.gov.cn/qwfb/sjfg/202005/t20200515_1221158.shtml)

2020年5月15日通过，2020年7月1日起施行。

> 第二十条　电动自行车有下列情形之一的，不得上道路行驶：
> （一）使用满十年；
> （二）违反本条例拼装、改装或者加装；
> （三）制动、鸣号、灯光及夜间反光装置等安全设备性能不符合安全要求。

[第 20 条 · 第一至三项 · 查看 Lean 形式化](江苏省电动自行车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十条。假定属于条例所指电动自行车，使用年限为已经过的完整年数。
altered 指违反本条例拼装、改装或加装，safe 表示安全设备性能达标。
使用起点和性能认定由外部提供。排除本条禁令不代表满足所有上路条件。 -/
def vehicleBan (years : Nat) (altered safe : Prop) : Prop :=
  10 ≤ years ∨ altered ∨ ¬ safe

theorem noVehicleBan (years : Nat) (altered safe : Prop) :
    ¬ vehicleBan years altered safe ↔ years < 10 ∧ ¬ altered ∧ safe := by
  classical
  simp [vehicleBan]

example : vehicleBan 10 False True := Or.inl (by decide)
example : vehicleBan 9 False False := Or.inr (Or.inr id)
```

</details>

> 第二十一条　在道路上驾驶电动自行车应当年满十六周岁。
> 成年人驾驶电动自行车只能搭载一名十六周岁以下的未成年人，搭载六周岁以下未成年人的应当使用安全座椅。
> 十六周岁以上未成年人驾驶电动自行车不得搭载人员。
> 驾驶电动自行车载物的，应当遵守法律、法规的规定。

[第 21 条 · 第一、三款 · 查看 Lean 形式化](江苏省电动自行车管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十一条第一、三款。只考察已确认为未成年人的驾驶人，年龄按周岁，
passengers 是驾驶人之外的乘客总数。成年人载人及载物规则另行判断。 -/
def driverAge (age : Nat) : Prop := 16 ≤ age

def minorPassengerRule (age passengers : Nat) : Prop :=
  16 ≤ age → passengers = 0

theorem minorAlone (age passengers : Nat) :
    (driverAge age ∧ minorPassengerRule age passengers) ↔ 16 ≤ age ∧ passengers = 0 := by
  unfold driverAge minorPassengerRule
  omega

example : driverAge 16 ∧ ¬ minorPassengerRule 16 1 := by
  simp [driverAge, minorPassengerRule]
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [江苏省电动自行车管理条例](原文/江苏省电动自行车管理条例.md) | [法源](https://www.jsrd.gov.cn/qwfb/sjfg/202005/t20200515_1221158.shtml) | 46 | [20](江苏省电动自行车管理条例.lean#L11) · [21](江苏省电动自行车管理条例.lean#L32) |
| [中国（江苏）自由贸易试验区条例](原文/中国（江苏）自由贸易试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230) | 73 | — |
| [昆山深化两岸产业合作试验区条例](原文/昆山深化两岸产业合作试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105) | 52 | — |
| [江苏省12345热线条例](原文/江苏省12345热线条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db47a527155ef) | 36 | — |
| [江苏省不动产登记条例](原文/江苏省不动产登记条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d) | 110 | — |
| [江苏省专业技术人员继续教育条例](原文/江苏省专业技术人员继续教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb241c28512c) | 31 | — |
| [江苏省专利促进条例](原文/江苏省专利促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601953c25f04220cd) | 38 | — |
| [江苏省中医药条例](原文/江苏省中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4) | 77 | — |
| [江苏省中小企业促进条例](原文/江苏省中小企业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d) | 74 | — |
| [江苏省中小学生人身伤害事故预防与处理条例](原文/江苏省中小学生人身伤害事故预防与处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888) | 40 | — |
| [江苏省乡村振兴促进条例](原文/江苏省乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213) | 88 | — |
| [江苏省乡镇人民代表大会工作条例](原文/江苏省乡镇人民代表大会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9) | 38 | — |
| [江苏省云台山风景名胜区管理条例](原文/江苏省云台山风景名胜区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ee8606be) | 35 | — |
| [江苏省交通建设工程质量和安全生产监督管理条例](原文/江苏省交通建设工程质量和安全生产监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda) | 53 | — |
| [江苏省产业技术研究院发展促进条例](原文/江苏省产业技术研究院发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310194165b28ac5714) | 32 | — |
| [江苏省人力资源市场条例](原文/江苏省人力资源市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b6ec6a447d5) | 50 | — |
| [江苏省人口与计划生育条例](原文/江苏省人口与计划生育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449) | 47 | — |
| [江苏省人民代表大会专门委员会工作条例（试行）](原文/江苏省人民代表大会专门委员会工作条例（试行）.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949) | 37 | — |
| [江苏省人民代表大会代表建议、批评和意见处理办法](原文/江苏省人民代表大会代表建议、批评和意见处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd685dd3aad) | 27 | — |
| [江苏省人民代表大会代表议案处理办法](原文/江苏省人民代表大会代表议案处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954159a9052821) | 22 | — |
| [江苏省人民代表大会常务委员会关于停止执行《江苏省法律援助条例》等8件地方性法规中若干行政许可事项有关规定的决定](原文/江苏省人民代表大会常务委员会关于停止执行《江苏省法律援助条例》等8件地方性法规中若干行政许可事项有关规定的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0b5201067) | 待核 | — |
| [江苏省人民代表大会常务委员会关于停止执行《江苏省环境保护条例》第四十四条处罚权限规定的决定](原文/江苏省人民代表大会常务委员会关于停止执行《江苏省环境保护条例》第四十四条处罚权限规定的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e0901090) | 待核 | — |
| [江苏省人民代表大会常务委员会关于加强人民法院执行工作的决定](原文/江苏省人民代表大会常务委员会关于加强人民法院执行工作的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1e0b334855) | 待核 | — |
| [江苏省人民代表大会常务委员会关于大气污染物和水污染物环境保护税适用税额的决定](原文/江苏省人民代表大会常务委员会关于大气污染物和水污染物环境保护税适用税额的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb0b56fd4) | 待核 | — |
| [江苏省人民代表大会常务委员会关于耕地占用税适用税额的决定](原文/江苏省人民代表大会常务委员会关于耕地占用税适用税额的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cacf3b5100dec) | 待核 | — |
| [江苏省人民代表大会常务委员会关于苏州市人民政府在苏州工业园规划区内土地审批权限的决定](原文/江苏省人民代表大会常务委员会关于苏州市人民政府在苏州工业园规划区内土地审批权限的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4a8d0057f) | 待核 | — |
| [江苏省人民代表大会常务委员会关于限制开山采石的决定](原文/江苏省人民代表大会常务委员会关于限制开山采石的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2620ced60989) | 待核 | — |
| [江苏省人民代表大会常务委员会关于高邮市菱塘回族乡代表名额另加百分之五的决定](原文/江苏省人民代表大会常务委员会关于高邮市菱塘回族乡代表名额另加百分之五的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce25e90e21) | 待核 | — |
| [江苏省人民代表大会常务委员会联系省人民代表大会代表办法](原文/江苏省人民代表大会常务委员会联系省人民代表大会代表办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128349cd574a7) | 20 | — |
| [江苏省人民代表大会常务委员会议事规则](原文/江苏省人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e) | 68 | — |
| [江苏省人民代表大会议事规则](原文/江苏省人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92) | 68 | — |
| [江苏省人民调解条例](原文/江苏省人民调解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6) | 44 | — |
| [江苏省价格条例](原文/江苏省价格条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9cd96d94bf9) | 待核 | — |
| [江苏省企业事业单位内部治安保卫条例](原文/江苏省企业事业单位内部治安保卫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1) | 40 | — |
| [江苏省企业技术进步条例](原文/江苏省企业技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c84ec10931) | 35 | — |
| [江苏省企业民主管理条例](原文/江苏省企业民主管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf44d58f1141) | 33 | — |
| [江苏省优化营商环境条例](原文/江苏省优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d) | 82 | — |
| [江苏省传统工艺美术保护和发展条例](原文/江苏省传统工艺美术保护和发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a51c0d43e1ccd) | 27 | — |
| [江苏省促进和保护外商投资条例](原文/江苏省促进和保护外商投资条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea8ac090715) | 39 | — |
| [江苏省促进政务服务便利化条例](原文/江苏省促进政务服务便利化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28) | 58 | — |
| [江苏省促进科技成果转化条例](原文/江苏省促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533) | 62 | — |
| [江苏省促进长三角政务服务“一网通办”规定](原文/江苏省促进长三角政务服务“一网通办”规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db83440ff461b) | 15 | — |
| [江苏省促进长三角生态绿色一体化发展示范区高质量发展条例](原文/江苏省促进长三角生态绿色一体化发展示范区高质量发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8) | 66 | — |
| [江苏省保护和促进华侨投资条例](原文/江苏省保护和促进华侨投资条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e6c91094) | 34 | — |
| [江苏省保护和促进台湾同胞投资条例](原文/江苏省保护和促进台湾同胞投资条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b799f2e4856) | 33 | — |
| [江苏省保护和促进香港澳门投资条例](原文/江苏省保护和促进香港澳门投资条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868) | 53 | — |
| [江苏省保障和促进宜兴陶瓷高质量发展条例](原文/江苏省保障和促进宜兴陶瓷高质量发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c) | 40 | — |
| [江苏省信访条例](原文/江苏省信访条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279) | 73 | — |
| [江苏省全民义务植树条例](原文/江苏省全民义务植树条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd25b062899) | 19 | — |
| [江苏省全民健身条例](原文/江苏省全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b124b7a81) | 27 | — |
| [江苏省公共交通治安管理条例](原文/江苏省公共交通治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e) | 50 | — |
| [江苏省公共图书馆条例](原文/江苏省公共图书馆条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5) | 49 | — |
| [江苏省公共场所治安管理条例](原文/江苏省公共场所治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a520ccf131ff8) | 28 | — |
| [江苏省公共文化服务促进条例](原文/江苏省公共文化服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a) | 60 | — |
| [江苏省公共法律服务条例](原文/江苏省公共法律服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539) | 50 | — |
| [江苏省公安机关警务辅助人员管理条例](原文/江苏省公安机关警务辅助人员管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175b5e7c5927419) | 待核 | — |
| [江苏省公证条例](原文/江苏省公证条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967) | 48 | — |
| [江苏省公路条例](原文/江苏省公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c) | 78 | — |
| [江苏省养老服务条例](原文/江苏省养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a) | 86 | — |
| [江苏省内河水域船舶污染防治条例](原文/江苏省内河水域船舶污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604) | 36 | — |
| [江苏省农业机械安全监督管理条例](原文/江苏省农业机械安全监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f) | 42 | — |
| [江苏省农业机械管理条例](原文/江苏省农业机械管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab) | 44 | — |
| [江苏省农业生态环境保护条例](原文/江苏省农业生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbe2aaf393e) | 40 | — |
| [江苏省农业综合开发管理条例](原文/江苏省农业综合开发管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bb53ae0cc5) | 33 | — |
| [江苏省农产品质量安全条例](原文/江苏省农产品质量安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5) | 64 | — |
| [江苏省农村公路条例](原文/江苏省农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60) | 58 | — |
| [江苏省农村土地承包经营权保护条例](原文/江苏省农村土地承包经营权保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782) | 39 | — |
| [江苏省农村扶贫开发条例](原文/江苏省农村扶贫开发条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c644350714) | 32 | — |
| [江苏省农村水利条例](原文/江苏省农村水利条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754) | 62 | — |
| [江苏省农村集体资产管理条例](原文/江苏省农村集体资产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33) | 63 | — |
| [江苏省农民专业合作社条例](原文/江苏省农民专业合作社条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0) | 48 | — |
| [江苏省制定和批准地方性法规条例](原文/江苏省制定和批准地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e) | 92 | — |
| [江苏省动物防疫条例](原文/江苏省动物防疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c) | 49 | — |
| [江苏省劳动合同条例](原文/江苏省劳动合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8) | 60 | — |
| [江苏省医疗保障条例](原文/江苏省医疗保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1) | 83 | — |
| [江苏省医疗纠纷预防与处理条例](原文/江苏省医疗纠纷预防与处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d) | 66 | — |
| [江苏省华侨捐赠条例](原文/江苏省华侨捐赠条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0f82d10a4) | 29 | — |
| [江苏省历史文化名城名镇保护条例](原文/江苏省历史文化名城名镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808) | 44 | — |
| [江苏省反家庭暴力条例](原文/江苏省反家庭暴力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f) | 55 | — |
| [江苏省反间谍安全防范工作条例](原文/江苏省反间谍安全防范工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a40ca2e3ee6) | 20 | — |
| [江苏省发展规划条例](原文/江苏省发展规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d50d12e3bfd) | 36 | — |
| [江苏省发展高新技术条例](原文/江苏省发展高新技术条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3) | 49 | — |
| [江苏省司法鉴定管理条例](原文/江苏省司法鉴定管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696) | 53 | — |
| [江苏省各级人民代表大会常务委员会人事任免工作条例](原文/江苏省各级人民代表大会常务委员会人事任免工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40) | 42 | — |
| [江苏省各级人民代表大会常务委员会规范性文件备案审查条例](原文/江苏省各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639) | 57 | — |
| [江苏省各级人民代表大会选举实施细则](原文/江苏省各级人民代表大会选举实施细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31) | 73 | — |
| [江苏省哲学社会科学促进条例](原文/江苏省哲学社会科学促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf) | 46 | — |
| [江苏省固体废物污染环境防治条例](原文/江苏省固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7) | 84 | — |
| [江苏省国防教育条例](原文/江苏省国防教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee4c8e9202ce) | 37 | — |
| [江苏省土地管理条例](原文/江苏省土地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6) | 82 | — |
| [江苏省土壤污染防治条例](原文/江苏省土壤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3) | 78 | — |
| [江苏省地下水管理条例](原文/江苏省地下水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2) | 54 | — |
| [江苏省地名管理条例](原文/江苏省地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58) | 39 | — |
| [江苏省地方志工作条例](原文/江苏省地方志工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a39a0ea6067e) | 32 | — |
| [江苏省地方金融条例](原文/江苏省地方金融条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd) | 65 | — |
| [江苏省地质环境保护条例](原文/江苏省地质环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e) | 46 | — |
| [江苏省城乡供水管理条例](原文/江苏省城乡供水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907) | 54 | — |
| [江苏省城乡规划条例](原文/江苏省城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d) | 65 | — |
| [江苏省城市市容和环境卫生管理条例](原文/江苏省城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906) | 72 | — |
| [江苏省城市房地产交易管理条例](原文/江苏省城市房地产交易管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0) | 45 | — |
| [江苏省城市绿化管理条例](原文/江苏省城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3cd42890ace) | 26 | — |
| [江苏省基层卫生条例](原文/江苏省基层卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018928ed0c49496a) | 60 | — |
| [江苏省基本农田保护条例](原文/江苏省基本农田保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969) | 40 | — |
| [江苏省大气污染防治条例](原文/江苏省大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db) | 87 | — |
| [江苏省太湖水污染防治条例](原文/江苏省太湖水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae) | 67 | — |
| [江苏省太湖风景名胜区条例](原文/江苏省太湖风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6) | 40 | — |
| [江苏省奖励和保护见义勇为人员条例](原文/江苏省奖励和保护见义勇为人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9) | 50 | — |
| [江苏省妇女权益保障条例](原文/江苏省妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597) | 65 | — |
| [江苏省学生体质健康促进条例](原文/江苏省学生体质健康促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b720953e2465a) | 44 | — |
| [江苏省安全生产条例](原文/江苏省安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8) | 77 | — |
| [江苏省宗教事务条例](原文/江苏省宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796) | 70 | — |
| [江苏省实施《中华人民共和国义务教育法》办法](原文/江苏省实施《中华人民共和国义务教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc) | 55 | — |
| [江苏省实施《中华人民共和国人民防空法》办法](原文/江苏省实施《中华人民共和国人民防空法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3ca799d3ba4) | 39 | — |
| [江苏省实施《中华人民共和国传染病防治法》办法](原文/江苏省实施《中华人民共和国传染病防治法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3) | 45 | — |
| [江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](原文/江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19) | 50 | — |
| [江苏省实施《中华人民共和国农业技术推广法》办法](原文/江苏省实施《中华人民共和国农业技术推广法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca) | 42 | — |
| [江苏省实施《中华人民共和国反不正当竞争法》办法](原文/江苏省实施《中华人民共和国反不正当竞争法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128432296029b) | 34 | — |
| [江苏省实施《中华人民共和国国家通用语言文字法》办法](原文/江苏省实施《中华人民共和国国家通用语言文字法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c83baf091d) | 23 | — |
| [江苏省实施《中华人民共和国工会法》办法](原文/江苏省实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94) | 45 | — |
| [江苏省实施《中华人民共和国归侨侨眷权益保护法》办法](原文/江苏省实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128382aee77a3) | 28 | — |
| [江苏省实施《中华人民共和国教师法》办法](原文/江苏省实施《中华人民共和国教师法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7) | 40 | — |
| [江苏省实施《中华人民共和国村民委员会组织法》办法](原文/江苏省实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac) | 40 | — |
| [江苏省实施《中华人民共和国森林法》办法](原文/江苏省实施《中华人民共和国森林法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832) | 39 | — |
| [江苏省实施《中华人民共和国母婴保健法》办法](原文/江苏省实施《中华人民共和国母婴保健法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818180929401818f73ab237679) | 47 | — |
| [江苏省实施《中华人民共和国集会游行示威法》办法](原文/江苏省实施《中华人民共和国集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2655b8450a40) | 28 | — |
| [江苏省实施宪法宣誓制度办法](原文/江苏省实施宪法宣誓制度办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd3d0573a96) | 10 | — |
| [江苏省家庭农场促进条例](原文/江苏省家庭农场促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea47fc206ea) | 40 | — |
| [江苏省家庭教育促进条例](原文/江苏省家庭教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5) | 48 | — |
| [江苏省对台经济文化交流合作促进条例](原文/江苏省对台经济文化交流合作促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a) | 45 | — |
| [江苏省就业促进条例](原文/江苏省就业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9) | 90 | — |
| [江苏省工会劳动法律监督条例](原文/江苏省工会劳动法律监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf4111d71108) | 33 | — |
| [江苏省工资支付条例](原文/江苏省工资支付条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a) | 65 | — |
| [江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例](原文/江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd897593ac4) | 19 | — |
| [江苏省广告条例](原文/江苏省广告条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63) | 62 | — |
| [江苏省广播电视管理条例](原文/江苏省广播电视管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7) | 54 | — |
| [江苏省建筑市场管理条例](原文/江苏省建筑市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552) | 55 | — |
| [江苏省开发区条例](原文/江苏省开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5aad95e059e) | 44 | — |
| [江苏省征兵工作条例](原文/江苏省征兵工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71e80f844306) | 34 | — |
| [江苏省循环经济促进条例](原文/江苏省循环经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99) | 61 | — |
| [江苏省志愿服务条例](原文/江苏省志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c) | 55 | — |
| [江苏省惩治生产销售假冒伪劣商品行为条例](原文/江苏省惩治生产销售假冒伪劣商品行为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1) | 34 | — |
| [江苏省招标投标条例](原文/江苏省招标投标条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99) | 82 | — |
| [江苏省推进长三角区域社会保障卡居民服务一卡通规定](原文/江苏省推进长三角区域社会保障卡居民服务一卡通规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c27da01843128b1600d76) | 26 | — |
| [江苏省收费公路管理条例](原文/江苏省收费公路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e) | 59 | — |
| [江苏省教育督导条例](原文/江苏省教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb6276b56e17) | 37 | — |
| [江苏省数字经济促进条例](原文/江苏省数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052) | 85 | — |
| [江苏省数据条例](原文/江苏省数据条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb) | 79 | — |
| [江苏省文物保护条例](原文/江苏省文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09) | 42 | — |
| [江苏省旅游条例](原文/江苏省旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd) | 76 | — |
| [江苏省无线电管理条例](原文/江苏省无线电管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c) | 44 | — |
| [江苏省未成年人保护条例](原文/江苏省未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a) | 61 | — |
| [江苏省机动车和非道路移动机械排气污染防治条例](原文/江苏省机动车和非道路移动机械排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df) | 61 | — |
| [江苏省机动车维修管理条例](原文/江苏省机动车维修管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb366aee5314) | 36 | — |
| [江苏省村民委员会选举办法](原文/江苏省村民委员会选举办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b) | 52 | — |
| [江苏省林业有害生物防治条例](原文/江苏省林业有害生物防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746) | 69 | — |
| [江苏省核事故预防和应急管理条例](原文/江苏省核事故预防和应急管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5012a2409) | 40 | — |
| [江苏省档案管理条例](原文/江苏省档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c709b03b6d) | 32 | — |
| [江苏省检验检测条例](原文/江苏省检验检测条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08) | 55 | — |
| [江苏省残疾人保障条例](原文/江苏省残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb) | 67 | — |
| [江苏省殡葬管理条例](原文/江苏省殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c) | 54 | — |
| [江苏省民兵预备役工作条例](原文/江苏省民兵预备役工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c87a6b095a) | 37 | — |
| [江苏省民用航空条例](原文/江苏省民用航空条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862) | 66 | — |
| [江苏省民营经济促进条例](原文/江苏省民营经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6) | 75 | — |
| [江苏省气候资源保护和开发利用条例](原文/江苏省气候资源保护和开发利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128807b623a18) | 37 | — |
| [江苏省气象灾害防御条例](原文/江苏省气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc9bf5f5740e7) | 45 | — |
| [江苏省水上搜寻救助条例](原文/江苏省水上搜寻救助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd) | 45 | — |
| [江苏省水利工程管理条例](原文/江苏省水利工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621) | 35 | — |
| [江苏省水土保持条例](原文/江苏省水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccac97cda546a) | 37 | — |
| [江苏省水域治安管理条例](原文/江苏省水域治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8) | 45 | — |
| [江苏省水库管理条例](原文/江苏省水库管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3) | 46 | — |
| [江苏省水文条例](原文/江苏省水文条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e84a144d9) | 35 | — |
| [江苏省水污染防治条例](原文/江苏省水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a) | 84 | — |
| [江苏省水资源管理条例](原文/江苏省水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef) | 50 | — |
| [江苏省水路交通运输条例](原文/江苏省水路交通运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885) | 76 | — |
| [江苏省河道管理条例](原文/江苏省河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626) | 58 | — |
| [江苏省法律援助条例](原文/江苏省法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c) | 50 | — |
| [江苏省洪泽湖保护条例](原文/江苏省洪泽湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a) | 56 | — |
| [江苏省测绘地理信息条例](原文/江苏省测绘地理信息条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594) | 64 | — |
| [江苏省海域使用管理条例](原文/江苏省海域使用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5) | 44 | — |
| [江苏省海洋环境保护条例](原文/江苏省海洋环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb249bb38d0) | 38 | — |
| [江苏省海洋经济促进条例](原文/江苏省海洋经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9) | 52 | — |
| [江苏省消费者权益保护条例](原文/江苏省消费者权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11) | 66 | — |
| [江苏省消防条例](原文/江苏省消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61) | 94 | — |
| [江苏省渔业港口和渔业船舶管理条例](原文/江苏省渔业港口和渔业船舶管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242) | 53 | — |
| [江苏省渔业管理条例](原文/江苏省渔业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a) | 47 | — |
| [江苏省湖泊保护条例](原文/江苏省湖泊保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bba3b1a1606) | 24 | — |
| [江苏省湿地保护条例](原文/江苏省湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853) | 56 | — |
| [江苏省燃气管理条例](原文/江苏省燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11) | 67 | — |
| [江苏省爱国卫生条例](原文/江苏省爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3) | 59 | — |
| [江苏省物业管理条例](原文/江苏省物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e) | 95 | — |
| [江苏省特种设备安全条例](原文/江苏省特种设备安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348) | 49 | — |
| [江苏省献血条例](原文/江苏省献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9) | 40 | — |
| [江苏省生产经营单位安全风险管理条例](原文/江苏省生产经营单位安全风险管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181905e69170190729eeef53bcc) | 29 | — |
| [江苏省生态公益林条例](原文/江苏省生态公益林条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25) | 35 | — |
| [江苏省生态环境保护条例](原文/江苏省生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563) | 87 | — |
| [江苏省生活饮用水卫生监督条例](原文/江苏省生活饮用水卫生监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2eb9c0f72d6) | 39 | — |
| [江苏省生物多样性保护条例](原文/江苏省生物多样性保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3) | 54 | — |
| [江苏省电力条例](原文/江苏省电力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2) | 66 | — |
| [江苏省知识产权促进和保护条例](原文/江苏省知识产权促进和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8) | 68 | — |
| [江苏省社会保险基金监督条例](原文/江苏省社会保险基金监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f) | 64 | — |
| [江苏省社会保险费征缴条例](原文/江苏省社会保险费征缴条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160) | 36 | — |
| [江苏省社会信用条例](原文/江苏省社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036) | 73 | — |
| [江苏省社会治安综合治理条例](原文/江苏省社会治安综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b0cdeb1d01687) | 35 | — |
| [江苏省社会科学普及促进条例](原文/江苏省社会科学普及促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5735e0648) | 35 | — |
| [江苏省社区矫正工作条例](原文/江苏省社区矫正工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d) | 55 | — |
| [江苏省禁毒条例](原文/江苏省禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8) | 60 | — |
| [江苏省种子条例](原文/江苏省种子条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701) | 53 | — |
| [江苏省科学技术普及条例](原文/江苏省科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1) | 42 | — |
| [江苏省科学技术进步条例](原文/江苏省科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2) | 89 | — |
| [江苏省粮食流通条例](原文/江苏省粮食流通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101) | 63 | — |
| [江苏省精神卫生条例](原文/江苏省精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058) | 61 | — |
| [江苏省红十字会条例](原文/江苏省红十字会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886) | 58 | — |
| [江苏省红色资源保护利用条例](原文/江苏省红色资源保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35) | 54 | — |
| [江苏省统计条例](原文/江苏省统计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701) | 49 | — |
| [江苏省绿色建筑发展条例](原文/江苏省绿色建筑发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159) | 62 | — |
| [江苏省老年人权益保障条例](原文/江苏省老年人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7) | 54 | — |
| [江苏省耕地质量管理条例](原文/江苏省耕地质量管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc99dd0ceb) | 37 | — |
| [江苏省职业教育校企合作促进条例](原文/江苏省职业教育校企合作促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4) | 47 | — |
| [江苏省职业病防治条例](原文/江苏省职业病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc41bd557678f) | 43 | — |
| [江苏省艾滋病防治条例](原文/江苏省艾滋病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0b0ce1063) | 40 | — |
| [江苏省节约用水条例](原文/江苏省节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c2981ec6299) | 46 | — |
| [江苏省节约能源条例](原文/江苏省节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccaeaee704d2c) | 54 | — |
| [江苏省行业协会条例](原文/江苏省行业协会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c7d36d3b73) | 34 | — |
| [江苏省行政程序条例](原文/江苏省行政程序条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8) | 166 | — |
| [江苏省财会监督条例](原文/江苏省财会监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72) | 45 | — |
| [江苏省贸易计量监督管理条例](原文/江苏省贸易计量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074) | 38 | — |
| [江苏省软件产业促进条例](原文/江苏省软件产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413) | 52 | — |
| [江苏省辐射污染防治条例](原文/江苏省辐射污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901) | 44 | — |
| [江苏省通榆河水污染防治条例](原文/江苏省通榆河水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb) | 48 | — |
| [江苏省道路交通安全条例](原文/江苏省道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe) | 89 | — |
| [江苏省道路运输条例](原文/江苏省道路运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89) | 74 | — |
| [江苏省邮政条例](原文/江苏省邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec) | 65 | — |
| [江苏省野生动物保护条例](原文/江苏省野生动物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b) | 39 | — |
| [江苏省铁路安全管理条例](原文/江苏省铁路安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be) | 64 | — |
| [江苏省长江水污染防治条例](原文/江苏省长江水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb0edf338ad) | 46 | — |
| [江苏省长江船舶污染防治条例](原文/江苏省长江船舶污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857) | 70 | — |
| [江苏省防洪条例](原文/江苏省防洪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934) | 46 | — |
| [江苏省防震减灾条例](原文/江苏省防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1) | 56 | — |
| [江苏省院前医疗急救条例](原文/江苏省院前医疗急救条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804af30c916634) | 18 | — |
| [江苏省集体协商条例](原文/江苏省集体协商条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf) | 59 | — |
| [江苏省非物质文化遗产保护条例](原文/江苏省非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662) | 59 | — |
| [江苏省非税收入管理条例](原文/江苏省非税收入管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c278e7f49e3) | 39 | — |
| [江苏省预防化解矛盾纠纷条例](原文/江苏省预防化解矛盾纠纷条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad) | 50 | — |
| [江苏省预防未成年人犯罪条例](原文/江苏省预防未成年人犯罪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d) | 53 | — |
| [江苏省风景名胜区管理条例](原文/江苏省风景名胜区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3caee6c0aa6) | 34 | — |
| [江苏省食品安全条例](原文/江苏省食品安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8) | 80 | — |
| [江苏省食品小作坊和食品摊贩管理条例](原文/江苏省食品小作坊和食品摊贩管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893) | 53 | — |
| [江苏省高速公路条例](原文/江苏省高速公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3) | 67 | — |
| [江苏省高速公路灭火与应急救援条例](原文/江苏省高速公路灭火与应急救援条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a24f8ed671438) | 16 | — |
| [苏南国家自主创新示范区条例](原文/苏南国家自主创新示范区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294) | 64 | — |
