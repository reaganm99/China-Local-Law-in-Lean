# 吉林省地方性法规

[返回吉林省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **231 件**。其中 209 件合计 **9,795 条**，22 件条数待核。已开始 1 件，含 1 条规则和 0 条施行日。

## 原文与 Lean 形式化

### [吉林省人口与计划生育条例](https://wsjkw.jl.gov.cn/zfxxgk/fdzdgknr/qtxx/zcfg/202111/t20211129_8302919.html)

2021年9月28日修正。

> 第四十二条　县级以上人民政府应当建立育儿补贴制度，不断完善促进生育的配套支持措施。省级财政根据各地制度实施情况给予适当补助。
> 符合法律、法规规定，结婚、生育子女的夫妻，按照下列规定给予奖励或者福利待遇：
> （一）依法办理结婚登记手续的职工，享受婚假十五天；
> （二）按政策生育子女的夫妻，可以获得延长生育假、护理假奖励，具体办法由省人民政府制定；
> （三）支持有条件的地区或企业事业单位设立父母育儿假；
> （四）子女十六周岁以前入托（园）、入学、就医等，其费用由父母所在单位根据情况给予适当补助；
> （五）对边境线一定范围内有新生儿出生的家庭，按照省有关规定给予奖励；
> （六）职工在享受婚假、产假、护理假、育儿假期间，按其正常工作对待，工资、奖金照发，其他福利待遇不变。
> 女职工经本人申请，单位同意，可延长产假至一年，产假延长期间工资按原额的百分之七十五发放，不影响调整工资、晋升级别、计算工龄。

[第 42 条 · 第三款 · 查看 Lean 形式化](吉林省人口与计划生育条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def exactPay (original paid : Nat) : Prop :=
  100 * paid = 75 * original

theorem exact_pay (original paid : Nat) :
    exactPay original paid ↔ 4 * paid = 3 * original := by
  unfold exactPay
  omega

theorem unique_pay (original a b : Nat)
    (ha : exactPay original a) (hb : exactPay original b) : a = b := by
  unfold exactPay at *
  omega

theorem quarter_pay (quarter : Nat) : exactPay (4 * quarter) (3 * quarter) := by
  unfold exactPay
  omega

example : exactPay 8000 6000 ∧ ¬ exactPay 8000 5999 := by unfold exactPay; decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [吉林省人口与计划生育条例](原文/吉林省人口与计划生育条例.md) | [法源](https://wsjkw.jl.gov.cn/zfxxgk/fdzdgknr/qtxx/zcfg/202111/t20211129_8302919.html) | 60 | [42](吉林省人口与计划生育条例.lean#L16) |
| [吉林伊通火山群国家级自然保护区管理条例](原文/吉林伊通火山群国家级自然保护区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016850625e340c86) | 25 | — |
| [吉林向海国家级自然保护区管理条例](原文/吉林向海国家级自然保护区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685012e3ba0cba) | 26 | — |
| [吉林省专利条例](原文/吉林省专利条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370) | 51 | — |
| [吉林省个体工商户条例](原文/吉林省个体工商户条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d45e57cc0) | 待核 | — |
| [吉林省中医药发展条例](原文/吉林省中医药发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738c2ca3258b1) | 50 | — |
| [吉林省义务教育条例](原文/吉林省义务教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c92240b59) | 待核 | — |
| [吉林省乡、民族乡、镇人民代表大会工作条例](原文/吉林省乡、民族乡、镇人民代表大会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac) | 37 | — |
| [吉林省乡村振兴促进条例](原文/吉林省乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706) | 89 | — |
| [吉林省乡镇和街道综合行政执法条例](原文/吉林省乡镇和街道综合行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a) | 53 | — |
| [吉林省产品质量监督条例](原文/吉林省产品质量监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024df301860fdf0c7059fd) | 待核 | — |
| [吉林省人力资源市场条例](原文/吉林省人力资源市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade5628c623a) | 51 | — |
| [吉林省人参产业条例](原文/吉林省人参产业条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5) | 61 | — |
| [吉林省人大常委会组成人员守则](原文/吉林省人大常委会组成人员守则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881f24f0784e78) | 23 | — |
| [吉林省人才发展条例](原文/吉林省人才发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a27048e0663) | 55 | — |
| [吉林省人民代表大会专门委员会工作条例](原文/吉林省人民代表大会专门委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129) | 41 | — |
| [吉林省人民代表大会代表建议、批评和意见办理条例](原文/吉林省人民代表大会代表建议、批评和意见办理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f0470d7a017b) | 38 | — |
| [吉林省人民代表大会常务委员会主任会议工作规则](原文/吉林省人民代表大会常务委员会主任会议工作规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950) | 45 | — |
| [吉林省人民代表大会常务委员会人事任免工作条例](原文/吉林省人民代表大会常务委员会人事任免工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8) | 44 | — |
| [吉林省人民代表大会常务委员会关于批准《吉林省第二个十年绿化美化吉林大地规划》的决定](原文/吉林省人民代表大会常务委员会关于批准《吉林省第二个十年绿化美化吉林大地规划》的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb004d2a8b) | 待核 | — |
| [吉林省人民代表大会常务委员会关于政府制定规章设定罚款的限额的规定](原文/吉林省人民代表大会常务委员会关于政府制定规章设定罚款的限额的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192ade7400d0763) | 待核 | — |
| [吉林省人民代表大会常务委员会关于禁止猎捕陆生野生动物的决定](原文/吉林省人民代表大会常务委员会关于禁止猎捕陆生野生动物的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017085adcffb1319) | 待核 | — |
| [吉林省人民代表大会常务委员会批准民族自治地方自治条例和单行条例工作程序的规定](原文/吉林省人民代表大会常务委员会批准民族自治地方自治条例和单行条例工作程序的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301975dd01e807091) | 19 | — |
| [吉林省人民代表大会常务委员会议事规则](原文/吉林省人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e) | 45 | — |
| [吉林省人民代表大会议事规则](原文/吉林省人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e) | 72 | — |
| [吉林省人民政府关于国家行政机关工作人员奖惩暂行办法](原文/吉林省人民政府关于国家行政机关工作人员奖惩暂行办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9eea018d6) | 待核 | — |
| [吉林省企业事业单位民主管理条例](原文/吉林省企业事业单位民主管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfaede0f86) | 待核 | — |
| [吉林省企业工资集体协商条例](原文/吉林省企业工资集体协商条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569) | 55 | — |
| [吉林省优化营商环境条例](原文/吉林省优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097) | 98 | — |
| [吉林省体育经营活动管理条例](原文/吉林省体育经营活动管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128396e5678e6) | 待核 | — |
| [吉林省供销合作社条例](原文/吉林省供销合作社条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc11170c5c) | 待核 | — |
| [吉林省促进中小企业发展条例](原文/吉林省促进中小企业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f) | 60 | — |
| [吉林省促进科技企业发展条例](原文/吉林省促进科技企业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2ed4632d2) | 22 | — |
| [吉林省促进科技成果转化条例](原文/吉林省促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9) | 57 | — |
| [吉林省保健用品管理条例](原文/吉林省保健用品管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2) | 42 | — |
| [吉林省全民健身条例](原文/吉林省全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6) | 53 | — |
| [吉林省全民阅读促进条例](原文/吉林省全民阅读促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a1d7636c) | 40 | — |
| [吉林省公共文化服务保障条例](原文/吉林省公共文化服务保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a215543401142) | 55 | — |
| [吉林省公民旁听省人大常委会会议办法](原文/吉林省公民旁听省人大常委会会议办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabc4f6f6163) | 10 | — |
| [吉林省公证条例](原文/吉林省公证条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584) | 49 | — |
| [吉林省公路条例](原文/吉林省公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9) | 74 | — |
| [吉林省公路水运工程质量和安全生产条例](原文/吉林省公路水运工程质量和安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa) | 62 | — |
| [吉林省兵役工作若干规定](原文/吉林省兵役工作若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8905427d1) | 27 | — |
| [吉林省养老服务条例](原文/吉林省养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0) | 75 | — |
| [吉林省农业机械管理条例](原文/吉林省农业机械管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91) | 62 | — |
| [吉林省农作物种子条例](原文/吉林省农作物种子条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048) | 71 | — |
| [吉林省农作物种子管理条例](原文/吉林省农作物种子管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128523dc411f2) | 待核 | — |
| [吉林省农村供水条例](原文/吉林省农村供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f22cfa20a90) | 41 | — |
| [吉林省农村公路条例](原文/吉林省农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0186019114101b31) | 38 | — |
| [吉林省农村土地承包经营管理条例](原文/吉林省农村土地承包经营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5) | 45 | — |
| [吉林省农村审计条例](原文/吉林省农村审计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa) | 45 | — |
| [吉林省农村扶贫开发条例](原文/吉林省农村扶贫开发条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ffe121ff) | 52 | — |
| [吉林省农村水利管理条例](原文/吉林省农村水利管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1) | 47 | — |
| [吉林省农村集体经济组织承包合同条例](原文/吉林省农村集体经济组织承包合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4) | 49 | — |
| [吉林省农村集体资产管理条例](原文/吉林省农村集体资产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af) | 40 | — |
| [吉林省农民专业合作社条例](原文/吉林省农民专业合作社条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b) | 47 | — |
| [吉林省劳动保障监察条例](原文/吉林省劳动保障监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f61ffdc6fde) | 33 | — |
| [吉林省劳动合同条例](原文/吉林省劳动合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce) | 54 | — |
| [吉林省博物馆条例](原文/吉林省博物馆条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f) | 53 | — |
| [吉林省危险废物污染环境防治条例](原文/吉林省危险废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f) | 46 | — |
| [吉林省历史文化名城名镇名村保护条例](原文/吉林省历史文化名城名镇名村保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e) | 51 | — |
| [吉林省县乡两级人民代表大会选举实施细则](原文/吉林省县乡两级人民代表大会选举实施细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b) | 55 | — |
| [吉林省反不正当竞争条例](原文/吉林省反不正当竞争条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a008b3a574bd6) | 23 | — |
| [吉林省反家庭暴力条例](原文/吉林省反家庭暴力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba742017452590e600d71) | 34 | — |
| [吉林省反窃电条例](原文/吉林省反窃电条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d32f9a1265) | 30 | — |
| [吉林省古树名木保护条例](原文/吉林省古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078) | 46 | — |
| [吉林省各级人民代表大会常务委员会规范性文件备案审查条例](原文/吉林省各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34) | 53 | — |
| [吉林省各级人民代表大会常务委员会讨论、决定重大事项的规定](原文/吉林省各级人民代表大会常务委员会讨论、决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189a0c9d04f0376) | 16 | — |
| [吉林省哲学社会科学普及条例](原文/吉林省哲学社会科学普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f26ff2c4f26) | 32 | — |
| [吉林省国家通用语言文字条例](原文/吉林省国家通用语言文字条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd5983e1e15e8) | 30 | — |
| [吉林省国防教育条例](原文/吉林省国防教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840c79b004b) | 43 | — |
| [吉林省土地监察条例](原文/吉林省土地监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b74610a48) | 34 | — |
| [吉林省土地管理条例](原文/吉林省土地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5) | 63 | — |
| [吉林省地方志工作条例](原文/吉林省地方志工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6a5d42113900) | 23 | — |
| [吉林省地方立法条例](原文/吉林省地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f) | 88 | — |
| [吉林省地方金融监督管理条例](原文/吉林省地方金融监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c) | 51 | — |
| [吉林省地方铁路条例](原文/吉林省地方铁路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848210e0733) | 44 | — |
| [吉林省地质灾害防治条例](原文/吉林省地质灾害防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143) | 50 | — |
| [吉林省城乡规划条例](原文/吉林省城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356) | 75 | — |
| [吉林省城乡集贸市场管理条例](原文/吉林省城乡集贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128395caa78d6) | 待核 | — |
| [吉林省城市供热条例](原文/吉林省城市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc) | 39 | — |
| [吉林省城市公共客运管理条例](原文/吉林省城市公共客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317) | 74 | — |
| [吉林省城市市容和环境卫生管理条例](原文/吉林省城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5) | 79 | — |
| [吉林省城市房产管理若干规定](原文/吉林省城市房产管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187) | 35 | — |
| [吉林省城镇饮用水水源保护条例](原文/吉林省城镇饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b) | 51 | — |
| [吉林省外商投资企业、私营企业工会条例](原文/吉林省外商投资企业、私营企业工会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7054207db) | 待核 | — |
| [吉林省多元化解纠纷促进条例](原文/吉林省多元化解纠纷促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91) | 58 | — |
| [吉林省大数据条例](原文/吉林省大数据条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943) | 96 | — |
| [吉林省大气污染防治条例](原文/吉林省大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7) | 57 | — |
| [吉林省学前教育条例](原文/吉林省学前教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254) | 61 | — |
| [吉林省安全生产条例](原文/吉林省安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128909084472c) | 待核 | — |
| [吉林省宗教事务条例](原文/吉林省宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb) | 44 | — |
| [吉林省实施《中华人民共和国人民防空法》办法](原文/吉林省实施《中华人民共和国人民防空法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500401150bc1) | 36 | — |
| [吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](原文/吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245) | 59 | — |
| [吉林省实施《中华人民共和国农业技术推广法》办法](原文/吉林省实施《中华人民共和国农业技术推广法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c95604306) | 29 | — |
| [吉林省实施《中华人民共和国反恐怖主义法》办法](原文/吉林省实施《中华人民共和国反恐怖主义法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3f841a727ef) | 28 | — |
| [吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法](原文/吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274) | 70 | — |
| [吉林省实施《中华人民共和国城市居民委员会组织法》办法](原文/吉林省实施《中华人民共和国城市居民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add20177394634e34395) | 34 | — |
| [吉林省实施《中华人民共和国妇女权益保障法》办法](原文/吉林省实施《中华人民共和国妇女权益保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c) | 44 | — |
| [吉林省实施《中华人民共和国工会法》若干规定](原文/吉林省实施《中华人民共和国工会法》若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01377d55b15b2) | 29 | — |
| [吉林省实施《中华人民共和国归侨侨眷权益保护法》办法](原文/吉林省实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128804ac93a10) | 32 | — |
| [吉林省实施《中华人民共和国村民委员会组织法》办法](原文/吉林省实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7) | 36 | — |
| [吉林省实施《中华人民共和国档案法》办法](原文/吉林省实施《中华人民共和国档案法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d45eac86da2) | 34 | — |
| [吉林省实施《中华人民共和国民族区域自治法》办法](原文/吉林省实施《中华人民共和国民族区域自治法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2ef56099) | 31 | — |
| [吉林省实施《中华人民共和国水法》办法](原文/吉林省实施《中华人民共和国水法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f) | 43 | — |
| [吉林省实施《中华人民共和国矿山安全法》办法](原文/吉林省实施《中华人民共和国矿山安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c) | 55 | — |
| [吉林省实施《中华人民共和国道路交通安全法》办法](原文/吉林省实施《中华人民共和国道路交通安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729) | 93 | — |
| [吉林省实施《中华人民共和国集会游行示威法》办法](原文/吉林省实施《中华人民共和国集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade61b526246) | 30 | — |
| [吉林省实验动物管理条例](原文/吉林省实验动物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815574d5611) | 待核 | — |
| [吉林省家庭教育促进条例](原文/吉林省家庭教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666823e2d77bf) | 31 | — |
| [吉林省少数民族教育条例](原文/吉林省少数民族教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea618829dd) | 26 | — |
| [吉林省就业促进条例](原文/吉林省就业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c13deb920534) | 61 | — |
| [吉林省市政公用设施管理条例](原文/吉林省市政公用设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128579c0c16ee) | 待核 | — |
| [吉林省广播电视设施保护条例](原文/吉林省广播电视设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174526a0485103e) | 29 | — |
| [吉林省建筑市场管理条例](原文/吉林省建筑市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d) | 44 | — |
| [吉林省建设工程勘察设计管理条例](原文/吉林省建设工程勘察设计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9) | 55 | — |
| [吉林省志愿服务条例](原文/吉林省志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2) | 39 | — |
| [吉林省性病防治管理条例](原文/吉林省性病防治管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fd8de7f56) | 31 | — |
| [吉林省慈善条例](原文/吉林省慈善条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c) | 54 | — |
| [吉林省技术市场条例](原文/吉林省技术市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be) | 43 | — |
| [吉林省收费罚款没收财物管理条例](原文/吉林省收费罚款没收财物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685005f2600c3c) | 32 | — |
| [吉林省散居少数民族权益保障条例](原文/吉林省散居少数民族权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f63dd936ff4) | 38 | — |
| [吉林省文化市场管理条例](原文/吉林省文化市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284406af037d) | 待核 | — |
| [吉林省文物保护条例](原文/吉林省文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6293556fe6) | 37 | — |
| [吉林省旅游条例](原文/吉林省旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495) | 84 | — |
| [吉林省无线电管理条例](原文/吉林省无线电管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc) | 47 | — |
| [吉林省无规定动物疫病区建设管理条例](原文/吉林省无规定动物疫病区建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35) | 82 | — |
| [吉林省未成年人保护条例](原文/吉林省未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d898fb1da0fed) | 43 | — |
| [吉林省机动车和非道路移动机械排放污染防治条例](原文/吉林省机动车和非道路移动机械排放污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa) | 38 | — |
| [吉林省村民委员会选举办法](原文/吉林省村民委员会选举办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c) | 52 | — |
| [吉林省村镇规划建设管理条例](原文/吉林省村镇规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6) | 49 | — |
| [吉林省松花江三湖保护区管理条例](原文/吉林省松花江三湖保护区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420) | 39 | — |
| [吉林省松花江流域水生态环境保护条例](原文/吉林省松花江流域水生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199033b33a63fd7) | 63 | — |
| [吉林省林业有害生物防治条例](原文/吉林省林业有害生物防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217) | 62 | — |
| [吉林省林地保护条例](原文/吉林省林地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8) | 42 | — |
| [吉林省林木种子条例](原文/吉林省林木种子条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de626061c03) | 53 | — |
| [吉林省标准化条例](原文/吉林省标准化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5) | 56 | — |
| [吉林省校园、校舍保护管理条例](原文/吉林省校园、校舍保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128586ee717c1) | 17 | — |
| [吉林省森林管理条例](原文/吉林省森林管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453) | 51 | — |
| [吉林省森林防火条例](原文/吉林省森林防火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f) | 59 | — |
| [吉林省残疾人保障条例](原文/吉林省残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd52100d71) | 待核 | — |
| [吉林省母婴保健条例](原文/吉林省母婴保健条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc) | 43 | — |
| [吉林省民族团结进步促进条例](原文/吉林省民族团结进步促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f) | 57 | — |
| [吉林省民用建筑节能与发展新型墙体材料条例](原文/吉林省民用建筑节能与发展新型墙体材料条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a52442c6d52) | 40 | — |
| [吉林省民用机场管理条例](原文/吉林省民用机场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d) | 50 | — |
| [吉林省民营经济促进条例](原文/吉林省民营经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a) | 74 | — |
| [吉林省气象信息服务条例](原文/吉林省气象信息服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3ef81812745) | 26 | — |
| [吉林省气象条例](原文/吉林省气象条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192ade05f9e0708) | 36 | — |
| [吉林省气象灾害防御条例](原文/吉林省气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019665c0d9467107) | 57 | — |
| [吉林省气象设施和气象探测环境保护条例](原文/吉林省气象设施和气象探测环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892bef4495c) | 32 | — |
| [吉林省水土保持条例](原文/吉林省水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b) | 65 | — |
| [吉林省水文条例](原文/吉林省水文条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69bbdd4b37fd) | 32 | — |
| [吉林省水网建设管理条例](原文/吉林省水网建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08) | 45 | — |
| [吉林省水能资源开发利用条例](原文/吉林省水能资源开发利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea50bc29ca) | 36 | — |
| [吉林省水路交通条例](原文/吉林省水路交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06) | 44 | — |
| [吉林省河湖长制条例](原文/吉林省河湖长制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee) | 41 | — |
| [吉林省河道管理条例](原文/吉林省河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b) | 59 | — |
| [吉林省法律援助条例](原文/吉林省法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d) | 51 | — |
| [吉林省流动人口计划生育工作若干规定](原文/吉林省流动人口计划生育工作若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2b0c911fa) | 15 | — |
| [吉林省测绘地理信息条例](原文/吉林省测绘地理信息条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c3b474dd0b74) | 50 | — |
| [吉林省消费者权益保护条例](原文/吉林省消费者权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05) | 72 | — |
| [吉林省消防条例](原文/吉林省消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c) | 71 | — |
| [吉林省清真食品管理条例](原文/吉林省清真食品管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288de91e4446) | 22 | — |
| [吉林省渔业管理条例](原文/吉林省渔业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852) | 53 | — |
| [吉林省湿地保护条例](原文/吉林省湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0136bf4e47fb3) | 36 | — |
| [吉林省燃气管理条例](原文/吉林省燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168505e01830cf0) | 37 | — |
| [吉林省爱国卫生工作条例](原文/吉林省爱国卫生工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dff04e1ed7) | 待核 | — |
| [吉林省物业管理条例](原文/吉林省物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c) | 125 | — |
| [吉林省献血条例](原文/吉林省献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030184172cb17335c7) | 25 | — |
| [吉林省生态环境保护条例](原文/吉林省生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3) | 86 | — |
| [吉林省生活饮用水卫生监督管理条例](原文/吉林省生活饮用水卫生监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e305292204) | 42 | — |
| [吉林省电力设施保护条例](原文/吉林省电力设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5) | 47 | — |
| [吉林省畜禽屠宰管理条例](原文/吉林省畜禽屠宰管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c) | 56 | — |
| [吉林省知识产权保护和促进条例](原文/吉林省知识产权保护和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0) | 58 | — |
| [吉林省矿产资源储量管理条例](原文/吉林省矿产资源储量管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e3a970cec) | 31 | — |
| [吉林省矿产资源勘查开采管理条例](原文/吉林省矿产资源勘查开采管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c) | 57 | — |
| [吉林省矿产资源开发利用保护条例](原文/吉林省矿产资源开发利用保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aab530989) | 23 | — |
| [吉林省社会信用条例](原文/吉林省社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5871bb0139b) | 待核 | — |
| [吉林省社会治安综合治理条例](原文/吉林省社会治安综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c91c2009f4) | 待核 | — |
| [吉林省禁毒条例](原文/吉林省禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1) | 42 | — |
| [吉林省科学技术协会条例](原文/吉林省科学技术协会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d8081191) | 33 | — |
| [吉林省科学技术进步条例](原文/吉林省科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4) | 69 | — |
| [吉林省粮食流通条例](原文/吉林省粮食流通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f) | 51 | — |
| [吉林省红十字会条例](原文/吉林省红十字会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c) | 41 | — |
| [吉林省红色资源保护传承条例](原文/吉林省红色资源保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8) | 56 | — |
| [吉林省组织实施宪法宣誓制度办法](原文/吉林省组织实施宪法宣誓制度办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016395966bbd4206) | 10 | — |
| [吉林省统计管理条例](原文/吉林省统计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0) | 44 | — |
| [吉林省绿化条例](原文/吉林省绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f) | 37 | — |
| [吉林省绿色建筑发展条例](原文/吉林省绿色建筑发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39) | 56 | — |
| [吉林省罚没和扣押财物管理条例](原文/吉林省罚没和扣押财物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ed6e21e8) | 31 | — |
| [吉林省老年人权益保障条例](原文/吉林省老年人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259) | 61 | — |
| [吉林省耕地质量保护条例](原文/吉林省耕地质量保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e69d4b38ed) | 41 | — |
| [吉林省职业教育校企合作促进条例](原文/吉林省职业教育校企合作促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a8ea50e04bf) | 37 | — |
| [吉林省职业教育若干规定](原文/吉林省职业教育若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e528a2242c) | 36 | — |
| [吉林省肉牛种业管理条例](原文/吉林省肉牛种业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975ddc64ae02b1) | 24 | — |
| [吉林省自然保护区条例](原文/吉林省自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892aad94947) | 29 | — |
| [吉林省艾滋病防治条例](原文/吉林省艾滋病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344) | 53 | — |
| [吉林省节约用水条例](原文/吉林省节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b) | 63 | — |
| [吉林省节约能源条例](原文/吉林省节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887af183f06) | 57 | — |
| [吉林省草原条例](原文/吉林省草原条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06) | 49 | — |
| [吉林省药品管理条例](原文/吉林省药品管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225) | 58 | — |
| [吉林省行政复议条例](原文/吉林省行政复议条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8) | 49 | — |
| [吉林省行政执法条例](原文/吉林省行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d58f23148b) | 待核 | — |
| [吉林省行政执法监督条例](原文/吉林省行政执法监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176892232b60968) | 35 | — |
| [吉林省西部地区生态环境保护与建设若干规定](原文/吉林省西部地区生态环境保护与建设若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfebc11ed2) | 31 | — |
| [吉林省见义勇为人员奖励和保护条例](原文/吉林省见义勇为人员奖励和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f02130b5) | 29 | — |
| [吉林省财会监督条例](原文/吉林省财会监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175a85bbf4ead) | 28 | — |
| [吉林省贸易计量监督条例](原文/吉林省贸易计量监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186019210313f13) | 31 | — |
| [吉林省辐射污染防治条例](原文/吉林省辐射污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb) | 45 | — |
| [吉林省边境管理条例](原文/吉林省边境管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6dfb7fde1ef8) | 38 | — |
| [吉林省辽河流域水环境保护条例](原文/吉林省辽河流域水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a) | 95 | — |
| [吉林省通信设施建设与保护条例](原文/吉林省通信设施建设与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6) | 46 | — |
| [吉林省道路运输条例](原文/吉林省道路运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1) | 61 | — |
| [吉林省邮政条例](原文/吉林省邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635) | 57 | — |
| [吉林省铁路安全管理条例](原文/吉林省铁路安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d) | 52 | — |
| [吉林省防汛条例](原文/吉林省防汛条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954) | 48 | — |
| [吉林省防震减灾条例](原文/吉林省防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab) | 59 | — |
| [吉林省陆生野生动物保护条例](原文/吉林省陆生野生动物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a20791f51e6) | 28 | — |
| [吉林省集体林业管理条例](原文/吉林省集体林业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd) | 35 | — |
| [吉林省非物质文化遗产保护条例](原文/吉林省非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cda497001) | 32 | — |
| [吉林省预算审查监督条例](原文/吉林省预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5) | 65 | — |
| [吉林省预防职务犯罪工作条例](原文/吉林省预防职务犯罪工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285683c715da) | 27 | — |
| [吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例](原文/吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354) | 55 | — |
| [吉林省饮用天然矿泉水资源开发保护条例](原文/吉林省饮用天然矿泉水资源开发保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8) | 37 | — |
| [吉林省高句丽王城、王陵及贵族墓葬保护管理条例](原文/吉林省高句丽王城、王陵及贵族墓葬保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7) | 41 | — |
| [吉林省高速公路路政管理条例](原文/吉林省高速公路路政管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f) | 48 | — |
| [吉林省黑土地保护条例](原文/吉林省黑土地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d7e2994743d) | 63 | — |
| [吉林长白山国家级自然保护区条例](原文/吉林长白山国家级自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a) | 51 | — |
| [珲春边境经济合作区管理条例](原文/珲春边境经济合作区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabae6c56140) | 23 | — |
| [长春经济技术开发区劳动管理规定](原文/长春经济技术开发区劳动管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f26a4b323c) | 24 | — |
| [长春经济技术开发区管理条例](原文/长春经济技术开发区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f792797520b) | 28 | — |
