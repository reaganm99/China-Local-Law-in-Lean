# 上海市地方性法规

[返回上海市](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **234 件**。其中 227 件合计 **10,862 条**，7 件条数待核。已开始 1 件，含 2 条规则和 0 条施行日。

## 原文与 Lean 形式化

### [上海市老年人权益保障条例](https://mzj.sh.gov.cn/MZ_zhuzhan247_0-2-8-15-55-231/20260818/48241595d6734afdaddbde7c69c8322b.html)

2016年1月29日市人大通过，2025年9月25日市人大常委会修正。

> 第四十三条　各级人民政府和有关部门应当完善线上线下服务流程，为老年人办理相关事项提供咨询引导、操作指导、优先办理等服务，推广“免申即享”、代办帮办等便利服务方式。不动产登记机构或者公安机关在办理老年人自有或者承租的住房转移、抵押、变更等不动产登记和更改户主、户口迁入等涉及老年人权益的重大事项时，应当核实老年人的真实意思表示；未经核实改变老年人的房屋产权、租赁关系或者更改户主、迁入户口的，老年人投诉后，经查证属实的，不动产登记机构、公安机关应当及时依法纠正。
> 公安机关为老年人办理居民身份证时，对行动不便的老年人，应当提供上门采集指纹、拍照、送证等便利服务。

[第 43 条 · 第一款后段 · 查看 Lean 形式化](上海市老年人权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四十三条第一款后段。假定主体为所涉不动产登记机构或公安机关。
changed 仅涵盖文中所指的产权、租赁关系、户主或户口迁入变动。
confirmedAfter 指投诉后经查证属实。没有触发此款，不能推出机关无需纠正。 -/
def correctionDue (changed verified complained confirmedAfter : Prop) : Prop :=
  changed ∧ ¬ verified ∧ complained ∧ confirmedAfter

theorem afterUnverifiedChange (changed verified complained confirmedAfter : Prop)
    (hc : changed) (hv : ¬ verified) :
    correctionDue changed verified complained confirmedAfter ↔ complained ∧ confirmedAfter := by
  simp [correctionDue, hc, hv]

example : ¬ correctionDue True False True False := by simp [correctionDue]
```

</details>

> 第四十七条　实行政府定价或者政府指导价管理的公园、旅游景点等游览参观点的门票价格应当对老年人实行优惠；鼓励实行市场调节价的游览参观点参照执行。
> 博物馆、美术馆、科技馆、纪念馆、图书馆、文化馆、群艺馆、影剧院、体育场馆等公共文化体育设施，应当向老年人免费或者优惠开放，并提供便利服务。
> 公共体育场馆应当设置适合老年人体育健身活动的设施，加强科学健身指导，设立安全警示标志，并采取相应的安全防护措施；实行收费的体育健身项目，应当给予老年人价格优惠。

[第 47 条 · 第一款 · 查看 Lean 形式化](上海市老年人权益保障条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四十七条第一款。假定游客属于老年人，且为本款所列游览参观点门票。
不确定具体优待额度，也不推断同条其他款或其他规定下的义务。 -/
inductive Pricing where
  | government
  | guided
  | market
  deriving DecidableEq

inductive Force where
  | required
  | encouraged
  deriving DecidableEq

def discount : Pricing → Force
  | .government | .guided => .required
  | .market => .encouraged

theorem dutyPriceModes (mode : Pricing) :
    discount mode = .required ↔ mode = .government ∨ mode = .guided := by
  cases mode <;> decide

example : discount .market = .encouraged := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [上海市老年人权益保障条例](原文/上海市老年人权益保障条例.md) | [法源](https://mzj.sh.gov.cn/MZ_zhuzhan247_0-2-8-15-55-231/20260818/48241595d6734afdaddbde7c69c8322b.html) | 61 | [43](上海市老年人权益保障条例.lean#L11) · [47](上海市老年人权益保障条例.lean#L29) |
| [上海口岸服务条例](原文/上海口岸服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e715700b375e) | 31 | — |
| [上海市不动产登记若干规定](原文/上海市不动产登记若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10) | 42 | — |
| [上海市专利保护条例](原文/上海市专利保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec3d072bf2) | 34 | — |
| [上海市中医药条例](原文/上海市中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0) | 58 | — |
| [上海市中华鲟保护管理条例](原文/上海市中华鲟保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201739dada33e1847) | 40 | — |
| [上海市中小学校外实践教育促进规定](原文/上海市中小学校外实践教育促进规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818192289516019275498c0f6d2a) | 25 | — |
| [上海市中小学校学生伤害事故处理条例](原文/上海市中小学校学生伤害事故处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc30c7d2b24) | 26 | — |
| [上海市乡村振兴促进条例](原文/上海市乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71) | 75 | — |
| [上海市产品质量条例](原文/上海市产品质量条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487) | 50 | — |
| [上海市人口与计划生育条例](原文/上海市人口与计划生育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4) | 48 | — |
| [上海市人民代表大会专门委员会工作条例](原文/上海市人民代表大会专门委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d07c5017789f7da8f117b) | 32 | — |
| [上海市人民代表大会关于代表建议、批评和意见的规定](原文/上海市人民代表大会关于代表建议、批评和意见的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c3259f1c87) | 30 | — |
| [上海市人民代表大会关于代表议案的规定](原文/上海市人民代表大会关于代表议案的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c29eb31c82) | 26 | — |
| [上海市人民代表大会常务委员会主任会议议事规则](原文/上海市人民代表大会常务委员会主任会议议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955f2f17835a6b) | 21 | — |
| [上海市人民代表大会常务委员会任免国家机关工作人员条例](原文/上海市人民代表大会常务委员会任免国家机关工作人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e04719544894) | 32 | — |
| [上海市人民代表大会常务委员会关于促进和保障崇明世界级生态岛建设的决定](原文/上海市人民代表大会常务委员会关于促进和保障崇明世界级生态岛建设的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab17a6da0) | 待核 | — |
| [上海市人民代表大会常务委员会关于促进和保障浦东新区改革开放再出发实现新时代高质量发展的决定](原文/上海市人民代表大会常务委员会关于促进和保障浦东新区改革开放再出发实现新时代高质量发展的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6713c8e86041) | 待核 | — |
| [上海市人民代表大会常务委员会关于加强新时代检察机关法律监督工作的决定](原文/上海市人民代表大会常务委员会关于加强新时代检察机关法律监督工作的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019319defb3d31b0) | 待核 | — |
| [上海市人民代表大会常务委员会关于加强本市基础通信管线管理的决定](原文/上海市人民代表大会常务委员会关于加强本市基础通信管线管理的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb1e61b01) | 待核 | — |
| [上海市人民代表大会常务委员会关于区和乡镇人民代表大会工作的若干规定](原文/上海市人民代表大会常务委员会关于区和乡镇人民代表大会工作的若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d784e528412d5) | 25 | — |
| [上海市人民代表大会常务委员会关于市人民政府制定规章设定行政处罚罚款限额的规定](原文/上海市人民代表大会常务委员会关于市人民政府制定规章设定行政处罚罚款限额的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d784f2026152d) | 待核 | — |
| [上海市人民代表大会常务委员会关于支持和保障长三角地区更高质量一体化发展的决定](原文/上海市人民代表大会常务委员会关于支持和保障长三角地区更高质量一体化发展的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190169039ce23014aa) | 待核 | — |
| [上海市人民代表大会常务委员会关于本市机构改革涉及地方性法规规定的行政机关职责调整问题的决定](原文/上海市人民代表大会常务委员会关于本市机构改革涉及地方性法规规定的行政机关职责调整问题的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6888227301690397be2014d9) | 待核 | — |
| [上海市人民代表大会常务委员会规范性文件备案审查条例](原文/上海市人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed) | 42 | — |
| [上海市人民代表大会常务委员会讨论、决定重大事项的规定](原文/上海市人民代表大会常务委员会讨论、决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46d783483) | 16 | — |
| [上海市人民代表大会常务委员会议事规则](原文/上海市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8) | 54 | — |
| [上海市人民代表大会议事规则](原文/上海市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e) | 81 | — |
| [上海市人民建议征集若干规定](原文/上海市人民建议征集若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd9f82ac6129) | 22 | — |
| [上海市价格管理条例](原文/上海市价格管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03) | 40 | — |
| [上海市优化营商环境条例](原文/上海市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1) | 99 | — |
| [上海市会展业条例](原文/上海市会展业条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556) | 55 | — |
| [上海市住宅物业管理规定](原文/上海市住宅物业管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707) | 95 | — |
| [上海市住房公积金管理若干规定](原文/上海市住房公积金管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efb55a2f83) | 23 | — |
| [上海市住房租赁条例](原文/上海市住房租赁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51) | 65 | — |
| [上海市体育发展条例](原文/上海市体育发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720) | 69 | — |
| [上海市供水管理条例](原文/上海市供水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0) | 48 | — |
| [上海市供用电条例](原文/上海市供用电条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600) | 43 | — |
| [上海市促进中小企业发展条例](原文/上海市促进中小企业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc304a233630) | 47 | — |
| [上海市促进农业科技进步若干规定](原文/上海市促进农业科技进步若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d2f1d14037) | 21 | — |
| [上海市促进多元化解矛盾纠纷条例](原文/上海市促进多元化解矛盾纠纷条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc) | 72 | — |
| [上海市促进大型科学仪器设施共享规定](原文/上海市促进大型科学仪器设施共享规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012) | 33 | — |
| [上海市促进家庭农场发展条例](原文/上海市促进家庭农场发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d78670c271a17) | 25 | — |
| [上海市促进电子商务发展规定](原文/上海市促进电子商务发展规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe68a33f8e) | 22 | — |
| [上海市促进科技成果转化条例](原文/上海市促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28) | 43 | — |
| [上海市促进虹桥国际中央商务区发展条例](原文/上海市促进虹桥国际中央商务区发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0) | 69 | — |
| [上海市促进邮轮经济发展若干规定](原文/上海市促进邮轮经济发展若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb1674ef90919) | 27 | — |
| [上海市促进长三角政务服务“一网通办”规定](原文/上海市促进长三角政务服务“一网通办”规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9feaca952ca) | 15 | — |
| [上海市促进长三角生态绿色一体化发展示范区高质量发展条例](原文/上海市促进长三角生态绿色一体化发展示范区高质量发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df) | 66 | — |
| [上海市保护电力设施和维护用电秩序规定](原文/上海市保护电力设施和维护用电秩序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe65a83f8a) | 22 | — |
| [上海市信访条例](原文/上海市信访条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4) | 53 | — |
| [上海市公共卫生应急管理条例](原文/上海市公共卫生应急管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34) | 85 | — |
| [上海市公共图书馆条例](原文/上海市公共图书馆条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028) | 38 | — |
| [上海市公共场所控制吸烟条例](原文/上海市公共场所控制吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181868d680801869272ed1b7e85) | 23 | — |
| [上海市公共文化服务保障与促进条例](原文/上海市公共文化服务保障与促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a) | 69 | — |
| [上海市公共汽车和电车客运管理条例](原文/上海市公共汽车和电车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647) | 55 | — |
| [上海市公园管理条例](原文/上海市公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232) | 35 | — |
| [上海市公安机关警务辅助人员管理条例](原文/上海市公安机关警务辅助人员管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e007d4bc477d) | 44 | — |
| [上海市公路管理条例](原文/上海市公路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a) | 77 | — |
| [上海市养犬管理条例](原文/上海市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24) | 61 | — |
| [上海市养老服务条例](原文/上海市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105) | 110 | — |
| [上海市农村集体资产监督管理条例](原文/上海市农村集体资产监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1) | 42 | — |
| [上海市出版物发行管理条例](原文/上海市出版物发行管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5183a2a94f3b) | 28 | — |
| [上海市出租汽车管理条例](原文/上海市出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793) | 53 | — |
| [上海市制定地方性法规条例](原文/上海市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e) | 89 | — |
| [上海市动物防疫条例](原文/上海市动物防疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181868d680801869264036f7d25) | 37 | — |
| [上海市劳动合同条例](原文/上海市劳动合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf) | 62 | — |
| [上海市区人民代表大会常务委员会街道工作委员会工作条例](原文/上海市区人民代表大会常务委员会街道工作委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4fa5883415dc) | 23 | — |
| [上海市区和乡镇人民代表大会代表直接选举实施细则](原文/上海市区和乡镇人民代表大会代表直接选举实施细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e) | 52 | — |
| [上海市医疗保障条例](原文/上海市医疗保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808) | 66 | — |
| [上海市华侨权益保护条例](原文/上海市华侨权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc077452322c) | 32 | — |
| [上海市单用途预付消费卡管理规定](原文/上海市单用途预付消费卡管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67) | 40 | — |
| [上海市历史文化名镇保护条例](原文/上海市历史文化名镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917) | 42 | — |
| [上海市历史风貌区和优秀历史建筑保护条例](原文/上海市历史风貌区和优秀历史建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0) | 55 | — |
| [上海市反不正当竞争条例](原文/上海市反不正当竞争条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b84311ad8) | 32 | — |
| [上海市反间谍安全防范条例](原文/上海市反间谍安全防范条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f99f6d00a19) | 35 | — |
| [上海市发展方式绿色转型促进条例](原文/上海市发展方式绿色转型促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211) | 57 | — |
| [上海市发展规划条例](原文/上海市发展规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca) | 40 | — |
| [上海市古树名木和古树后续资源保护条例](原文/上海市古树名木和古树后续资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb50922f050c) | 29 | — |
| [上海市台湾同胞投资权益保护规定](原文/上海市台湾同胞投资权益保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbefddc73026) | 26 | — |
| [上海市司法鉴定管理条例](原文/上海市司法鉴定管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9) | 56 | — |
| [上海市各级人民代表大会常务委员会监督条例](原文/上海市各级人民代表大会常务委员会监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82) | 68 | — |
| [上海市合同格式条款监督条例](原文/上海市合同格式条款监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fdf3bfb74d2) | 21 | — |
| [上海市商品交易市场管理条例](原文/上海市商品交易市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e70fc5af36d8) | 35 | — |
| [上海市商品包装物减量若干规定](原文/上海市商品包装物减量若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d786bd28914b5) | 12 | — |
| [上海市国防教育条例](原文/上海市国防教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285983c418e4) | 28 | — |
| [上海市土壤污染防治条例](原文/上海市土壤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7) | 55 | — |
| [上海市地下空间规划建设条例](原文/上海市地下空间规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38820c0108ba) | 35 | — |
| [上海市地名管理条例](原文/上海市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea) | 43 | — |
| [上海市地方金融监督管理条例](原文/上海市地方金融监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862) | 43 | — |
| [上海市地面沉降防治管理条例](原文/上海市地面沉降防治管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997a7fa29b429f) | 38 | — |
| [上海市城乡规划条例](原文/上海市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295) | 63 | — |
| [上海市城市更新条例](原文/上海市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932) | 64 | — |
| [上海市城市管理综合行政执法条例](原文/上海市城市管理综合行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f) | 43 | — |
| [上海市城市道路管理条例](原文/上海市城市道路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915) | 46 | — |
| [上海市外商投资条例](原文/上海市外商投资条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13) | 51 | — |
| [上海市大气污染防治条例](原文/上海市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738) | 109 | — |
| [上海市妇女权益保障条例](原文/上海市妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba) | 70 | — |
| [上海市学前教育与托育服务条例](原文/上海市学前教育与托育服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb) | 69 | — |
| [上海市安全生产条例](原文/上海市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801) | 91 | — |
| [上海市安置帮教工作规定](原文/上海市安置帮教工作规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7866b5111666) | 16 | — |
| [上海市宗教事务条例](原文/上海市宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda) | 60 | — |
| [上海市实施《中华人民共和国义务教育法》办法](原文/上海市实施《中华人民共和国义务教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d) | 52 | — |
| [上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](原文/上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9) | 68 | — |
| [上海市实施《中华人民共和国农业技术推广法》办法](原文/上海市实施《中华人民共和国农业技术推广法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285aa38c1a01) | 36 | — |
| [上海市实施《中华人民共和国农民专业合作社法》办法](原文/上海市实施《中华人民共和国农民专业合作社法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f) | 53 | — |
| [上海市实施《中华人民共和国反恐怖主义法》办法](原文/上海市实施《中华人民共和国反恐怖主义法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f49fff84047ec) | 54 | — |
| [上海市实施《中华人民共和国国家通用语言文字法》办法](原文/上海市实施《中华人民共和国国家通用语言文字法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed3d34006) | 22 | — |
| [上海市实施《中华人民共和国土地管理法》办法](原文/上海市实施《中华人民共和国土地管理法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293) | 41 | — |
| [上海市实施《中华人民共和国归侨侨眷权益保护法》办法](原文/上海市实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec) | 36 | — |
| [上海市实施《中华人民共和国教师法》办法](原文/上海市实施《中华人民共和国教师法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed29f12ceb) | 24 | — |
| [上海市实施《中华人民共和国村民委员会组织法》办法](原文/上海市实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742) | 46 | — |
| [上海市实施《中华人民共和国残疾人保障法》办法](原文/上海市实施《中华人民共和国残疾人保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e) | 60 | — |
| [上海市实施《中华人民共和国突发事件应对法》办法](原文/上海市实施《中华人民共和国突发事件应对法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686) | 46 | — |
| [上海市实施《中华人民共和国邮政法》办法](原文/上海市实施《中华人民共和国邮政法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed3c942cfd) | 36 | — |
| [上海市实施《中华人民共和国防震减灾法》办法](原文/上海市实施《中华人民共和国防震减灾法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0fb68d7710) | 36 | — |
| [上海市实施《中华人民共和国集会游行示威法》办法](原文/上海市实施《中华人民共和国集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f47cb43496) | 26 | — |
| [上海市实施宪法宣誓制度办法](原文/上海市实施宪法宣誓制度办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01662b011fe80272) | 11 | — |
| [上海市审计条例](原文/上海市审计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be) | 44 | — |
| [上海市家政服务条例](原文/上海市家政服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103) | 43 | — |
| [上海市少数民族权益保障条例](原文/上海市少数民族权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51845cb04d59) | 33 | — |
| [上海市就业促进条例](原文/上海市就业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d) | 81 | — |
| [上海市居民委员会工作条例](原文/上海市居民委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e72237ae379b) | 39 | — |
| [上海市工会条例](原文/上海市工会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f) | 55 | — |
| [上海市市容环境卫生管理条例](原文/上海市市容环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143) | 68 | — |
| [上海市市民体育健身条例](原文/上海市市民体育健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01) | 45 | — |
| [上海市市级预算审查监督规定](原文/上海市市级预算审查监督规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4ee163511) | 17 | — |
| [上海市建筑市场管理条例](原文/上海市建筑市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a) | 63 | — |
| [上海市建设工程材料管理条例](原文/上海市建设工程材料管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601955ff6e39c43b0) | 20 | — |
| [上海市建设工程质量和安全管理条例](原文/上海市建设工程质量和安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93) | 70 | — |
| [上海市征兵工作条例](原文/上海市征兵工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4) | 46 | — |
| [上海市志愿服务条例](原文/上海市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703717e8ff4f20) | 36 | — |
| [上海市急救医疗服务条例](原文/上海市急救医疗服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a) | 66 | — |
| [上海市慈善条例](原文/上海市慈善条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605) | 74 | — |
| [上海市技术市场条例](原文/上海市技术市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38157edb075b) | 29 | — |
| [上海市拆除违法建筑若干规定](原文/上海市拆除违法建筑若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc12025234c2) | 24 | — |
| [上海市排水与污水处理条例](原文/上海市排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140) | 53 | — |
| [上海市推进国际商事仲裁中心建设条例](原文/上海市推进国际商事仲裁中心建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebce82a75598) | 38 | — |
| [上海市推进国际航运中心建设条例](原文/上海市推进国际航运中心建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f) | 40 | — |
| [上海市推进国际贸易中心建设条例](原文/上海市推进国际贸易中心建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a) | 60 | — |
| [上海市推进国际金融中心建设条例](原文/上海市推进国际金融中心建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd) | 65 | — |
| [上海市推进科技创新中心建设条例](原文/上海市推进科技创新中心建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7) | 59 | — |
| [上海市教育督导条例](原文/上海市教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e723cb4f377c) | 30 | — |
| [上海市数据条例](原文/上海市数据条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d) | 91 | — |
| [上海市文化娱乐市场管理条例](原文/上海市文化娱乐市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278) | 43 | — |
| [上海市文物保护条例](原文/上海市文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7) | 44 | — |
| [上海市新建住宅交付使用许可规定](原文/上海市新建住宅交付使用许可规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786d36d81ab1) | 11 | — |
| [上海市旅游条例](原文/上海市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733) | 74 | — |
| [上海市无废城市建设条例](原文/上海市无废城市建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf) | 55 | — |
| [上海市无障碍环境建设条例](原文/上海市无障碍环境建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633) | 80 | — |
| [上海市服务办好中国国际进口博览会条例](原文/上海市服务办好中国国际进口博览会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181868d68080186979ed34d6c9f) | 40 | — |
| [上海市未成年人保护条例](原文/上海市未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d) | 87 | — |
| [上海市机关运行保障条例](原文/上海市机关运行保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181868d64220186978bf7310490) | 45 | — |
| [上海市村民委员会选举办法](原文/上海市村民委员会选举办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817be907d8017bee36c4b2076a) | 34 | — |
| [上海市查处车辆非法客运若干规定](原文/上海市查处车辆非法客运若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edbe172d7e) | 7 | — |
| [上海市标准化条例](原文/上海市标准化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84) | 44 | — |
| [上海市档案条例](原文/上海市档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d) | 57 | — |
| [上海市检验检测条例](原文/上海市检验检测条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50) | 48 | — |
| [上海市殡葬管理条例](原文/上海市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7) | 36 | — |
| [上海市母婴保健条例](原文/上海市母婴保健条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5) | 52 | — |
| [上海市民兵预备役工作条例](原文/上海市民兵预备役工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72f6337a7) | 36 | — |
| [上海市民用机场地区管理条例](原文/上海市民用机场地区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4) | 58 | — |
| [上海市民营经济促进条例](原文/上海市民营经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e) | 88 | — |
| [上海市民防条例](原文/上海市民防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551) | 48 | — |
| [上海市气象条例](原文/上海市气象条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871) | 41 | — |
| [上海市水上搜寻救助条例](原文/上海市水上搜寻救助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9) | 40 | — |
| [上海市水产养殖保护规定](原文/上海市水产养殖保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe51e136127) | 28 | — |
| [上海市水资源管理若干规定](原文/上海市水资源管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7873bc9c1580) | 33 | — |
| [上海市水路运输管理条例](原文/上海市水路运输管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807) | 51 | — |
| [上海市河道管理条例](原文/上海市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1) | 50 | — |
| [上海市法律援助若干规定](原文/上海市法律援助若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac98468492e5a) | 25 | — |
| [上海市测绘管理条例](原文/上海市测绘管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c) | 44 | — |
| [上海市消费者权益保护条例](原文/上海市消费者权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617) | 84 | — |
| [上海市消防条例](原文/上海市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654) | 78 | — |
| [上海市清真食品管理条例](原文/上海市清真食品管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb6e51b05) | 30 | — |
| [上海市漕河泾新兴技术开发区条例](原文/上海市漕河泾新兴技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc907042cc9) | 22 | — |
| [上海市烟花爆竹安全管理条例](原文/上海市烟花爆竹安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b73ac1ac8) | 33 | — |
| [上海市燃气条例](原文/上海市燃气条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94) | 62 | — |
| [上海市爱国卫生与健康促进条例](原文/上海市爱国卫生与健康促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b) | 51 | — |
| [上海市特种行业和公共场所治安管理条例](原文/上海市特种行业和公共场所治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c516119054e35) | 26 | — |
| [上海市献血条例](原文/上海市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f541bbcdc55fc) | 41 | — |
| [上海市环境保护条例](原文/上海市环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c) | 101 | — |
| [上海市生活垃圾管理条例](原文/上海市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb) | 65 | — |
| [上海市知识产权保护条例](原文/上海市知识产权保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543) | 46 | — |
| [上海市社会信用条例](原文/上海市社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97) | 56 | — |
| [上海市社会救助条例](原文/上海市社会救助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9) | 56 | — |
| [上海市社会治安综合治理条例](原文/上海市社会治安综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c) | 40 | — |
| [上海市社区公共文化服务规定](原文/上海市社区公共文化服务规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f789cc3811) | 33 | — |
| [上海市禁毒条例](原文/上海市禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00) | 60 | — |
| [上海市种子条例](原文/上海市种子条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c) | 49 | — |
| [上海市科学技术普及条例](原文/上海市科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc) | 43 | — |
| [上海市科学技术进步条例](原文/上海市科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081) | 47 | — |
| [上海市粮食安全保障条例](原文/上海市粮食安全保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6) | 65 | — |
| [上海市精神卫生条例](原文/上海市精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4) | 73 | — |
| [上海市红十字会条例](原文/上海市红十字会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c) | 42 | — |
| [上海市红色资源传承弘扬和保护利用条例](原文/上海市红色资源传承弘扬和保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874) | 58 | — |
| [上海市终身教育促进条例](原文/上海市终身教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee6144950310) | 28 | — |
| [上海市经济技术开发区条例](原文/上海市经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f478cb3491) | 30 | — |
| [上海市统计条例](原文/上海市统计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2) | 43 | — |
| [上海市绿化条例](原文/上海市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381) | 50 | — |
| [上海市绿色建筑条例](原文/上海市绿色建筑条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3) | 46 | — |
| [上海市罢免和补选各级人民代表大会代表程序的规定](原文/上海市罢免和补选各级人民代表大会代表程序的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d784e8b281887) | 30 | — |
| [上海市职业教育条例](原文/上海市职业教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74) | 71 | — |
| [上海市职业病防治条例](原文/上海市职业病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0) | 44 | — |
| [上海市职工代表大会条例](原文/上海市职工代表大会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4) | 51 | — |
| [上海市航道条例](原文/上海市航道条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5) | 42 | — |
| [上海市船舶污染防治条例](原文/上海市船舶污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a) | 62 | — |
| [上海市节约用水条例](原文/上海市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea) | 42 | — |
| [上海市节约能源条例](原文/上海市节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf) | 77 | — |
| [上海市药品和医疗器械管理条例](原文/上海市药品和医疗器械管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f) | 54 | — |
| [上海市行业协会商会条例](原文/上海市行业协会商会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34) | 49 | — |
| [上海市街道办事处条例](原文/上海市街道办事处条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c283a018432989d0819d8) | 27 | — |
| [上海市计量监督管理条例](原文/上海市计量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004) | 41 | — |
| [上海市轨道交通管理条例](原文/上海市轨道交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5) | 56 | — |
| [上海市道路交通管理条例](原文/上海市道路交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285) | 82 | — |
| [上海市道路运输管理条例](原文/上海市道路运输管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f) | 39 | — |
| [上海市遗体捐献条例](原文/上海市遗体捐献条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a3808c7b707e3) | 28 | — |
| [上海市野生动物保护条例](原文/上海市野生动物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581) | 37 | — |
| [上海市铁路安全管理条例](原文/上海市铁路安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583) | 46 | — |
| [上海市防汛条例](原文/上海市防汛条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05) | 58 | — |
| [上海市集体合同条例](原文/上海市集体合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29) | 42 | — |
| [上海市非机动车安全管理条例](原文/上海市非机动车安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4) | 50 | — |
| [上海市非物质文化遗产保护条例](原文/上海市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001) | 47 | — |
| [上海市音像制品管理条例](原文/上海市音像制品管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14) | 40 | — |
| [上海市预算审查监督条例](原文/上海市预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b) | 65 | — |
| [上海市预防未成年人犯罪条例](原文/上海市预防未成年人犯罪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296) | 60 | — |
| [上海市食品安全条例](原文/上海市食品安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5) | 115 | — |
| [上海市饮用水水源保护条例](原文/上海市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f5167092407) | 34 | — |
| [上海市高等教育促进条例](原文/上海市高等教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88) | 52 | — |
| [上海市黄浦江苏州河滨水公共空间条例](原文/上海市黄浦江苏州河滨水公共空间条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5) | 59 | — |
| [上海市鼓励引进技术的吸收与创新规定](原文/上海市鼓励引进技术的吸收与创新规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bad911afd) | 27 | — |
| [上海港口条例](原文/上海港口条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2) | 42 | — |
| [中国（上海）自由贸易试验区临港新片区条例](原文/中国（上海）自由贸易试验区临港新片区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b) | 55 | — |
| [中国（上海）自由贸易试验区条例](原文/中国（上海）自由贸易试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad) | 69 | — |
