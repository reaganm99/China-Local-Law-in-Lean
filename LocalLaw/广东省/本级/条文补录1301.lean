import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《广东省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409eae6305139
原文节选
第六条（节选）　人大街道工委组成人员不得担任国家行政机关、监察机关、审判机关和检察机关的职务；
直接禁止行为
-/
def check_7fc7232fd51f_6 : Rule := ⟨.direct, "人大街道工委组成人员", "", "担任国家行政机关、监察机关、审判机关和检察机关的职务"⟩
theorem rule_7fc7232fd51f_6 (e : Evidence) :
    review check_7fc7232fd51f_6 e = .conflict ↔ conflictFacts check_7fc7232fd51f_6 e :=
  conflict_iff check_7fc7232fd51f_6 e
example : tests check_7fc7232fd51f_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284734dd064a
原文节选
第二十七条（节选）　继续教育证书不得伪造、变造、出租、出借、转让。
直接禁止行为
-/
def check_b2edb1bc5388_27 : Rule := ⟨.direct, "继续教育证书", "", "伪造、变造、出租、出借、转让"⟩
theorem rule_b2edb1bc5388_27 (e : Evidence) :
    review check_b2edb1bc5388_27 e = .conflict ↔ conflictFacts check_b2edb1bc5388_27 e :=
  conflict_iff check_b2edb1bc5388_27 e
example : tests check_b2edb1bc5388_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省东江西江北江韩江流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858f6ed1855
原文节选
第二十一条（节选）　任何单位和个人从事开发利用水资源活动，不得影响水功能区划确定的保护目标。
直接禁止行为
-/
def check_7ddfa9096da2_21 : Rule := ⟨.direct, "任何单位和个人从事开发利用水资源活动，", "", "影响水功能区划确定的保护目标"⟩
theorem rule_7ddfa9096da2_21 (e : Evidence) :
    review check_7ddfa9096da2_21 e = .conflict ↔ conflictFacts check_7ddfa9096da2_21 e :=
  conflict_iff check_7ddfa9096da2_21 e
example : tests check_7ddfa9096da2_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第五条（节选）　不得生产、销售假冒伪劣商品。
直接禁止行为
-/
def check_8eac5d407c67_5 : Rule := ⟨.direct, "", "", "生产、销售假冒伪劣商品"⟩
theorem rule_8eac5d407c67_5 (e : Evidence) :
    review check_8eac5d407c67_5 e = .conflict ↔ conflictFacts check_8eac5d407c67_5 e :=
  conflict_iff check_8eac5d407c67_5 e
example : tests check_8eac5d407c67_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第十四条（节选）　不得代理、设计、制作、发布虚假广告。
直接禁止行为
-/
def check_8eac5d407c67_14 : Rule := ⟨.direct, "", "", "代理、设计、制作、发布虚假广告"⟩
theorem rule_8eac5d407c67_14 (e : Evidence) :
    review check_8eac5d407c67_14 e = .conflict ↔ conflictFacts check_8eac5d407c67_14 e :=
  conflict_iff check_8eac5d407c67_14 e
example : tests check_8eac5d407c67_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bac3f424c
原文节选
第三十条（节选）　禁止通过威胁、恐吓、人身攻击、人身伤害、非法限制人身自由等违法行为来解决涉企经济纠纷。
直接禁止行为
-/
def check_ee848b5b04cf_30 : Rule := ⟨.direct, "", "", "通过威胁、恐吓、人身攻击、人身伤害、非法限制人身自由等违法行为来解决涉企经济纠纷"⟩
theorem rule_ee848b5b04cf_30 (e : Evidence) :
    review check_ee848b5b04cf_30 e = .conflict ↔ conflictFacts check_ee848b5b04cf_30 e :=
  conflict_iff check_ee848b5b04cf_30 e
example : tests check_ee848b5b04cf_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文节选
第十三条（节选）　新建架空电力线路不得跨越储存易燃、易爆物品仓库的区域；
直接禁止行为
-/
def check_ee428110763c_13 : Rule := ⟨.direct, "新建架空电力线路", "", "跨越储存易燃、易爆物品仓库的区域"⟩
theorem rule_ee428110763c_13 (e : Evidence) :
    review check_ee428110763c_13 e = .conflict ↔ conflictFacts check_ee428110763c_13 e :=
  conflict_iff check_ee428110763c_13 e
example : tests check_ee428110763c_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec461599e2002
原文节选
第六十一条（节选）　国家机关、事业单位和大型企业不得违约拖欠中小企业的货物、工程、服务款项。
直接禁止行为
-/
def check_319a5831a2b3_61 : Rule := ⟨.direct, "国家机关、事业单位和大型企业", "", "违约拖欠中小企业的货物、工程、服务款项"⟩
theorem rule_319a5831a2b3_61 (e : Evidence) :
    review check_319a5831a2b3_61 e = .conflict ↔ conflictFacts check_319a5831a2b3_61 e :=
  conflict_iff check_319a5831a2b3_61 e
example : tests check_319a5831a2b3_61 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b456e5a8c1df8
原文节选
第二十条（节选）　不得侵害他人合法权益、影响他人的正常工作和生活。
直接禁止行为
-/
def check_38b348623363_20 : Rule := ⟨.direct, "", "", "侵害他人合法权益、影响他人的正常工作和生活"⟩
theorem rule_38b348623363_20 (e : Evidence) :
    review check_38b348623363_20 e = .conflict ↔ conflictFacts check_38b348623363_20 e :=
  conflict_iff check_38b348623363_20 e
example : tests check_38b348623363_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第三十条（节选）　公路用地上的树木不得任意砍伐；
直接禁止行为
-/
def check_98c9515980b5_30 : Rule := ⟨.direct, "公路用地上的树木", "", "任意砍伐"⟩
theorem rule_98c9515980b5_30 (e : Evidence) :
    review check_98c9515980b5_30 e = .conflict ↔ conflictFacts check_98c9515980b5_30 e :=
  conflict_iff check_98c9515980b5_30 e
example : tests check_98c9515980b5_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第四十三条（节选）　不得将政府还贷公路收费站发包给任何单位或者个人承包收费。
直接禁止行为
-/
def check_98c9515980b5_43 : Rule := ⟨.direct, "", "", "将政府还贷公路收费站发包给任何单位或者个人承包收费"⟩
theorem rule_98c9515980b5_43 (e : Evidence) :
    review check_98c9515980b5_43 e = .conflict ↔ conflictFacts check_98c9515980b5_43 e :=
  conflict_iff check_98c9515980b5_43 e
example : tests check_98c9515980b5_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第七十七条（节选）　养老服务组织不得招录有歧视、侮辱、虐待、遗弃老年人等严重违规失信行为的人员从事养老服务工作。
直接禁止行为
-/
def check_5097f06455cc_77 : Rule := ⟨.direct, "养老服务组织", "", "招录有歧视、侮辱、虐待、遗弃老年人等严重违规失信行为的人员从事养老服务工作"⟩
theorem rule_5097f06455cc_77 (e : Evidence) :
    review check_5097f06455cc_77 e = .conflict ↔ conflictFacts check_5097f06455cc_77 e :=
  conflict_iff check_5097f06455cc_77 e
example : tests check_5097f06455cc_77 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第三十八条（节选）　违法超限运输车辆和超过农村公路限载、限高、限宽、限长标准的车辆，不得在农村公路上行驶。
直接禁止行为
-/
def check_03304b9e1c24_38 : Rule := ⟨.direct, "违法超限运输车辆和超过农村公路限载、限高、限宽、限长标准的车辆，", "", "在农村公路上行驶"⟩
theorem rule_03304b9e1c24_38 (e : Evidence) :
    review check_03304b9e1c24_38 e = .conflict ↔ conflictFacts check_03304b9e1c24_38 e :=
  conflict_iff check_03304b9e1c24_38 e
example : tests check_03304b9e1c24_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文节选
第七条（节选）　农村集体资产受法律保护，任何单位和个人不得侵占、损害。
直接禁止行为
-/
def check_4726bd58a5b3_7 : Rule := ⟨.direct, "农村集体资产受法律保护，任何单位和个人", "", "侵占、损害"⟩
theorem rule_4726bd58a5b3_7 (e : Evidence) :
    review check_4726bd58a5b3_7 e = .conflict ↔ conflictFacts check_4726bd58a5b3_7 e :=
  conflict_iff check_4726bd58a5b3_7 e
example : tests check_4726bd58a5b3_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文节选
第二十五条（节选）　禁止非法压价发包或者出租集体资产。
直接禁止行为
-/
def check_4726bd58a5b3_25 : Rule := ⟨.direct, "", "", "非法压价发包或者出租集体资产"⟩
theorem rule_4726bd58a5b3_25 (e : Evidence) :
    review check_4726bd58a5b3_25 e = .conflict ↔ conflictFacts check_4726bd58a5b3_25 e :=
  conflict_iff check_4726bd58a5b3_25 e
example : tests check_4726bd58a5b3_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文节选
第十三条（节选）　人力资源社会保障行政部门及其劳动保障监察员依法行使劳动保障监察职权受法律保护，任何组织或者个人不得干涉和阻挠。
直接禁止行为
-/
def check_65bb8addd3c0_13 : Rule := ⟨.direct, "人力资源社会保障行政部门及其劳动保障监察员依法行使劳动保障监察职权受法律保护，任何组织或者个人", "", "干涉和阻挠"⟩
theorem rule_65bb8addd3c0_13 (e : Evidence) :
    review check_65bb8addd3c0_13 e = .conflict ↔ conflictFacts check_65bb8addd3c0_13 e :=
  conflict_iff check_65bb8addd3c0_13 e
example : tests check_65bb8addd3c0_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceddc30eca
原文节选
第十七条（节选）　未被病人血液、体液、排泄物污染的，回收利用时不得用于原用途。
直接禁止行为
-/
def check_2ea226a6781a_17 : Rule := ⟨.direct, "未被病人血液、体液、排泄物污染的，回收利用时", "", "用于原用途"⟩
theorem rule_2ea226a6781a_17 (e : Evidence) :
    review check_2ea226a6781a_17 e = .conflict ↔ conflictFacts check_2ea226a6781a_17 e :=
  conflict_iff check_2ea226a6781a_17 e
example : tests check_2ea226a6781a_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceddc30eca
原文节选
第二十七条（节选）　禁止采用工艺落后、不能保证安全和存在二次污染隐患的设施或方法处置医疗废物。
直接禁止行为
-/
def check_2ea226a6781a_27 : Rule := ⟨.direct, "", "", "采用工艺落后、不能保证安全和存在二次污染隐患的设施或方法处置医疗废物"⟩
theorem rule_2ea226a6781a_27 (e : Evidence) :
    review check_2ea226a6781a_27 e = .conflict ↔ conflictFacts check_2ea226a6781a_27 e :=
  conflict_iff check_2ea226a6781a_27 e
example : tests check_2ea226a6781a_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第二十条（节选）　司法鉴定机构、司法鉴定人不得涂改、转让、出租、出借司法鉴定许可证、司法鉴定人执业证。
直接禁止行为
-/
def check_30a0141263f9_20 : Rule := ⟨.direct, "司法鉴定机构、司法鉴定人", "", "涂改、转让、出租、出借司法鉴定许可证、司法鉴定人执业证"⟩
theorem rule_30a0141263f9_20 (e : Evidence) :
    review check_30a0141263f9_20 e = .conflict ↔ conflictFacts check_30a0141263f9_20 e :=
  conflict_iff check_30a0141263f9_20 e
example : tests check_30a0141263f9_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第四十九条（节选）　司法鉴定机构、司法鉴定人不得以支付回扣或者介绍费、虚假宣传、诋毁其他同行业机构和人员等不正当手段招揽鉴定业务。
直接禁止行为
-/
def check_30a0141263f9_49 : Rule := ⟨.direct, "司法鉴定机构、司法鉴定人", "", "以支付回扣或者介绍费、虚假宣传、诋毁其他同行业机构和人员等不正当手段招揽鉴定业务"⟩
theorem rule_30a0141263f9_49 (e : Evidence) :
    review check_30a0141263f9_49 e = .conflict ↔ conflictFacts check_30a0141263f9_49 e :=
  conflict_iff check_30a0141263f9_49 e
example : tests check_30a0141263f9_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文节选
第九条（节选）　代表不得利用提出建议、批评和意见干涉具体司法案件或者招标投标等经济活动牟取个人利益。
直接禁止行为
-/
def check_80a74871a5b7_9 : Rule := ⟨.direct, "代表", "", "利用提出建议、批评和意见干涉具体司法案件或者招标投标等经济活动牟取个人利益"⟩
theorem rule_80a74871a5b7_9 (e : Evidence) :
    review check_80a74871a5b7_9 e = .conflict ↔ conflictFacts check_80a74871a5b7_9 e :=
  conflict_iff check_80a74871a5b7_9 e
example : tests check_80a74871a5b7_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第三十六条（节选）　正式代表候选人及其近亲属不得担任监票人、唱票人、计票人和流动票箱工作人员。
直接禁止行为
-/
def check_de57a38d7235_36 : Rule := ⟨.direct, "正式代表候选人及其近亲属", "", "担任监票人、唱票人、计票人和流动票箱工作人员"⟩
theorem rule_de57a38d7235_36 (e : Evidence) :
    review check_de57a38d7235_36 e = .conflict ↔ conflictFacts check_de57a38d7235_36 e :=
  conflict_iff check_de57a38d7235_36 e
example : tests check_de57a38d7235_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第五十三条（节选）　对新当选的代表，原选区选民自代表当选之日起六个月内不得以其执行代表职务不称职为由提出罢免要求。
直接禁止行为
-/
def check_de57a38d7235_53 : Rule := ⟨.direct, "对新当选的代表，原选区选民自代表当选之日起六个月内", "", "以其执行代表职务不称职为由提出罢免要求"⟩
theorem rule_de57a38d7235_53 (e : Evidence) :
    review check_de57a38d7235_53 e = .conflict ↔ conflictFacts check_de57a38d7235_53 e :=
  conflict_iff check_de57a38d7235_53 e
example : tests check_de57a38d7235_53 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文节选
第九条（节选）　已预售的商品房项目竣工验收合格交付使用前，预售人不得用该商品房项目及其土地使用权设定他项权。
直接禁止行为
-/
def check_104061040fa4_9 : Rule := ⟨.direct, "已预售的商品房项目竣工验收合格交付使用前，预售人", "", "用该商品房项目及其土地使用权设定他项权"⟩
theorem rule_104061040fa4_9 (e : Evidence) :
    review check_104061040fa4_9 e = .conflict ↔ conflictFacts check_104061040fa4_9 e :=
  conflict_iff check_104061040fa4_9 e
example : tests check_104061040fa4_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文节选
第二十条（节选）　已建固体废物集中收集、贮存、利用、处置设施的防护距离内，不得新建学校、医院、集中居住区等环境敏感目标。
直接禁止行为
-/
def check_1a1749b365d1_20 : Rule := ⟨.direct, "已建固体废物集中收集、贮存、利用、处置设施的防护距离内，", "", "新建学校、医院、集中居住区等环境敏感目标"⟩
theorem rule_1a1749b365d1_20 (e : Evidence) :
    review check_1a1749b365d1_20 e = .conflict ↔ conflictFacts check_1a1749b365d1_20 e :=
  conflict_iff check_1a1749b365d1_20 e
example : tests check_1a1749b365d1_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164397ed569767b
原文节选
第九条（节选）　其他组织和个人不得自行编纂。
直接禁止行为
-/
def check_86e00acbdc40_9 : Rule := ⟨.direct, "其他组织和个人", "", "自行编纂"⟩
theorem rule_86e00acbdc40_9 (e : Evidence) :
    review check_86e00acbdc40_9 e = .conflict ↔ conflictFacts check_86e00acbdc40_9 e :=
  conflict_iff check_86e00acbdc40_9 e
example : tests check_86e00acbdc40_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第四条（节选）　地方性法规不得与宪法、法律、行政法规相抵触。
直接禁止行为
-/
def check_a9ef6a47ad76_4 : Rule := ⟨.direct, "地方性法规", "", "与宪法、法律、行政法规相抵触"⟩
theorem rule_a9ef6a47ad76_4 (e : Evidence) :
    review check_a9ef6a47ad76_4 e = .conflict ↔ conflictFacts check_a9ef6a47ad76_4 e :=
  conflict_iff check_a9ef6a47ad76_4 e
example : tests check_a9ef6a47ad76_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第六十四条（节选）　不得擅自拆除纳入保护名录的历史建筑。
擅自行为限制
-/
def check_af315c3996bd_64 : Rule := ⟨.unilateral, "", "擅自", "拆除纳入保护名录的历史建筑"⟩
theorem rule_af315c3996bd_64 (e : Evidence) :
    review check_af315c3996bd_64 e = .conflict ↔ conflictFacts check_af315c3996bd_64 e :=
  conflict_iff check_af315c3996bd_64 e
example : tests check_af315c3996bd_64 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省城镇华侨房屋征收补偿规定》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd25c9d95efa
原文节选
第六条（节选）　华侨房屋所有人的合法权益受法律保护，任何单位和个人不得非法征收华侨房屋。
直接禁止行为
-/
def check_f3b68abb5c63_6 : Rule := ⟨.direct, "华侨房屋所有人的合法权益受法律保护，任何单位和个人", "", "非法征收华侨房屋"⟩
theorem rule_f3b68abb5c63_6 (e : Evidence) :
    review check_f3b68abb5c63_6 e = .conflict ↔ conflictFacts check_f3b68abb5c63_6 e :=
  conflict_iff check_f3b68abb5c63_6 e
example : tests check_f3b68abb5c63_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省基本农田保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fdc440faa
原文节选
第九条（节选）　禁止在基本农田保护区内取土、挖沙、采矿、采石、建房、建窑、建坟、堆放固体废弃物或者进行其他破坏基本农田的活动。
直接禁止行为
-/
def check_7d307a6cf9f1_9 : Rule := ⟨.direct, "", "", "在基本农田保护区内取土、挖沙、采矿、采石、建房、建窑、建坟、堆放固体废弃物或者进行其他破坏基本农田的活动"⟩
theorem rule_7d307a6cf9f1_9 (e : Evidence) :
    review check_7d307a6cf9f1_9 e = .conflict ↔ conflictFacts check_7d307a6cf9f1_9 e :=
  conflict_iff check_7d307a6cf9f1_9 e
example : tests check_7d307a6cf9f1_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省基本农田保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fdc440faa
原文节选
第十五条（节选）　利用基本农田从事农业生产的单位和个人，不得进行破坏耕作层及其他破坏地力的生产活动。
直接禁止行为
-/
def check_7d307a6cf9f1_15 : Rule := ⟨.direct, "利用基本农田从事农业生产的单位和个人，", "", "进行破坏耕作层及其他破坏地力的生产活动"⟩
theorem rule_7d307a6cf9f1_15 (e : Evidence) :
    review check_7d307a6cf9f1_15 e = .conflict ↔ conflictFacts check_7d307a6cf9f1_15 e :=
  conflict_iff check_7d307a6cf9f1_15 e
example : tests check_7d307a6cf9f1_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省基本农田保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fdc440faa
原文节选
第十九条（节选）　严禁污染基本农田。
直接禁止行为
-/
def check_7d307a6cf9f1_19 : Rule := ⟨.direct, "", "", "污染基本农田"⟩
theorem rule_7d307a6cf9f1_19 (e : Evidence) :
    review check_7d307a6cf9f1_19 e = .conflict ↔ conflictFacts check_7d307a6cf9f1_19 e :=
  conflict_iff check_7d307a6cf9f1_19 e
example : tests check_7d307a6cf9f1_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第二十一条（节选）　禁止安装、使用非专用生物质锅炉。
直接禁止行为
-/
def check_2365ca7868c5_21 : Rule := ⟨.direct, "", "", "安装、使用非专用生物质锅炉"⟩
theorem rule_2365ca7868c5_21 (e : Evidence) :
    review check_2365ca7868c5_21 e = .conflict ↔ conflictFacts check_2365ca7868c5_21 e :=
  conflict_iff check_2365ca7868c5_21 e
example : tests check_2365ca7868c5_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第三十八条（节选）　禁止排放检验不合格的机动车上道路行驶。
直接禁止行为
-/
def check_2365ca7868c5_38 : Rule := ⟨.direct, "", "", "排放检验不合格的机动车上道路行驶"⟩
theorem rule_2365ca7868c5_38 (e : Evidence) :
    review check_2365ca7868c5_38 e = .conflict ↔ conflictFacts check_2365ca7868c5_38 e :=
  conflict_iff check_2365ca7868c5_38 e
example : tests check_2365ca7868c5_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第五十五条（节选）　禁止生产、销售、使用含石棉物质的建筑材料。
直接禁止行为
-/
def check_2365ca7868c5_55 : Rule := ⟨.direct, "", "", "生产、销售、使用含石棉物质的建筑材料"⟩
theorem rule_2365ca7868c5_55 (e : Evidence) :
    review check_2365ca7868c5_55 e = .conflict ↔ conflictFacts check_2365ca7868c5_55 e :=
  conflict_iff check_2365ca7868c5_55 e
example : tests check_2365ca7868c5_55 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第五十六条（节选）　不得对学生实施体罚、变相体罚或者打骂、辱骂以及其他侮辱人格尊严的行为。
直接禁止行为
-/
def check_1f6be3fb7d81_56 : Rule := ⟨.direct, "", "", "对学生实施体罚、变相体罚或者打骂、辱骂以及其他侮辱人格尊严的行为"⟩
theorem rule_1f6be3fb7d81_56 (e : Evidence) :
    review check_1f6be3fb7d81_56 e = .conflict ↔ conflictFacts check_1f6be3fb7d81_56 e :=
  conflict_iff check_1f6be3fb7d81_56 e
example : tests check_1f6be3fb7d81_56 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第十八条（节选）　非宗教团体、非宗教院校、非寺观教堂不得开展宗教教育培训。
直接禁止行为
-/
def check_64a6d65d61f0_18 : Rule := ⟨.direct, "非宗教团体、非宗教院校、非寺观教堂", "", "开展宗教教育培训"⟩
theorem rule_64a6d65d61f0_18 (e : Evidence) :
    review check_64a6d65d61f0_18 e = .conflict ↔ conflictFacts check_64a6d65d61f0_18 e :=
  conflict_iff check_64a6d65d61f0_18 e
example : tests check_64a6d65d61f0_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第二十三条（节选）　宗教活动场所的主要教职人员、管理组织主要负责人一般不得兼任其他宗教活动场所的主要教职或者管理组织主要负责人。
直接禁止行为
-/
def check_64a6d65d61f0_23 : Rule := ⟨.direct, "宗教活动场所的主要教职人员、管理组织主要负责人一般", "", "兼任其他宗教活动场所的主要教职或者管理组织主要负责人"⟩
theorem rule_64a6d65d61f0_23 (e : Evidence) :
    review check_64a6d65d61f0_23 e = .conflict ↔ conflictFacts check_64a6d65d61f0_23 e :=
  conflict_iff check_64a6d65d61f0_23 e
example : tests check_64a6d65d61f0_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第三十九条（节选）　宗教活动场所用于宗教活动的房屋、构筑物及其附属的宗教教职人员生活用房，不得转让、抵押或者作为实物投资。
直接禁止行为
-/
def check_64a6d65d61f0_39 : Rule := ⟨.direct, "宗教活动场所用于宗教活动的房屋、构筑物及其附属的宗教教职人员生活用房，", "", "转让、抵押或者作为实物投资"⟩
theorem rule_64a6d65d61f0_39 (e : Evidence) :
    review check_64a6d65d61f0_39 e = .conflict ↔ conflictFacts check_64a6d65d61f0_39 e :=
  conflict_iff check_64a6d65d61f0_39 e
example : tests check_64a6d65d61f0_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文节选
第十条（节选）　经营者不得利用虚假的、欺骗性的或者其他使人误解的价格手段欺骗、诱导消费者或者其他经营者与其进行交易。
直接禁止行为
-/
def check_a286ee24b324_10 : Rule := ⟨.direct, "经营者", "", "利用虚假的、欺骗性的或者其他使人误解的价格手段欺骗、诱导消费者或者其他经营者与其进行交易"⟩
theorem rule_a286ee24b324_10 (e : Evidence) :
    review check_a286ee24b324_10 e = .conflict ↔ conflictFacts check_a286ee24b324_10 e :=
  conflict_iff check_a286ee24b324_10 e
example : tests check_a286ee24b324_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第三条（节选）　反家庭暴力是国家、社会和每个家庭的共同责任，禁止任何形式的家庭暴力。
直接禁止行为
-/
def check_ba712d508c39_3 : Rule := ⟨.direct, "反家庭暴力是国家、社会和每个家庭的共同责任，", "", "任何形式的家庭暴力"⟩
theorem rule_ba712d508c39_3 (e : Evidence) :
    review check_ba712d508c39_3 e = .conflict ↔ conflictFacts check_ba712d508c39_3 e :=
  conflict_iff check_ba712d508c39_3 e
example : tests check_ba712d508c39_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ff63b7f73
原文节选
第二十四条（节选）　任何单位不得强行要求台湾同胞投资企业参加各类评比、赞助、产品展览等活动。
直接禁止行为
-/
def check_96c1fcec6903_24 : Rule := ⟨.direct, "任何单位", "", "强行要求台湾同胞投资企业参加各类评比、赞助、产品展览等活动"⟩
theorem rule_96c1fcec6903_24 (e : Evidence) :
    review check_96c1fcec6903_24 e = .conflict ↔ conflictFacts check_96c1fcec6903_24 e :=
  conflict_iff check_96c1fcec6903_24 e
example : tests check_96c1fcec6903_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第三十二条（节选）　用人单位的招聘广告不得以性别为由歧视妇女。
直接禁止行为
-/
def check_085a7ebd5578_32 : Rule := ⟨.direct, "用人单位的招聘广告", "", "以性别为由歧视妇女"⟩
theorem rule_085a7ebd5578_32 (e : Evidence) :
    review check_085a7ebd5578_32 e = .conflict ↔ conflictFacts check_085a7ebd5578_32 e :=
  conflict_iff check_085a7ebd5578_32 e
example : tests check_085a7ebd5578_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文节选
第二十一条（节选）　用人单位招用人员，不得歧视残疾人。
直接禁止行为
-/
def check_2445601d2c54_21 : Rule := ⟨.direct, "用人单位招用人员，", "", "歧视残疾人"⟩
theorem rule_2445601d2c54_21 (e : Evidence) :
    review check_2445601d2c54_21 e = .conflict ↔ conflictFacts check_2445601d2c54_21 e :=
  conflict_iff check_2445601d2c54_21 e
example : tests check_2445601d2c54_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文节选
第二十三条（节选）　任何单位和个人发布招聘信息，不得包含歧视性内容。
直接禁止行为
-/
def check_2445601d2c54_23 : Rule := ⟨.direct, "任何单位和个人发布招聘信息，", "", "包含歧视性内容"⟩
theorem rule_2445601d2c54_23 (e : Evidence) :
    review check_2445601d2c54_23 e = .conflict ↔ conflictFacts check_2445601d2c54_23 e :=
  conflict_iff check_2445601d2c54_23 e
example : tests check_2445601d2c54_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文节选
第二十四条（节选）　用人单位招用人员，不得因性别、身体、户籍等原因设置歧视性的薪酬标准。
直接禁止行为
-/
def check_2445601d2c54_24 : Rule := ⟨.direct, "用人单位招用人员，", "", "因性别、身体、户籍等原因设置歧视性的薪酬标准"⟩
theorem rule_2445601d2c54_24 (e : Evidence) :
    review check_2445601d2c54_24 e = .conflict ↔ conflictFacts check_2445601d2c54_24 e :=
  conflict_iff check_2445601d2c54_24 e
example : tests check_2445601d2c54_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文节选
第三十八条（节选）　工会的财产、经费和政府、单位拨给工会使用的不动产，任何组织和个人不得侵占、挪用和任意调拨。
直接禁止行为
-/
def check_9aa041a76dfb_38 : Rule := ⟨.direct, "工会的财产、经费和政府、单位拨给工会使用的不动产，任何组织和个人", "", "侵占、挪用和任意调拨"⟩
theorem rule_9aa041a76dfb_38 (e : Evidence) :
    review check_9aa041a76dfb_38 e = .conflict ↔ conflictFacts check_9aa041a76dfb_38 e :=
  conflict_iff check_9aa041a76dfb_38 e
example : tests check_9aa041a76dfb_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第三条（节选）　律师依法执业受法律保护，任何组织和个人不得以任何方式侵犯律师的合法权益。
直接禁止行为
-/
def check_3f7309f9e04f_3 : Rule := ⟨.direct, "律师依法执业受法律保护，任何组织和个人", "", "以任何方式侵犯律师的合法权益"⟩
theorem rule_3f7309f9e04f_3 (e : Evidence) :
    review check_3f7309f9e04f_3 e = .conflict ↔ conflictFacts check_3f7309f9e04f_3 e :=
  conflict_iff check_3f7309f9e04f_3 e
example : tests check_3f7309f9e04f_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第五条（节选）　任何组织和个人未经司法行政部门依法批准，不得以律师和律师事务所名义从事法律服务。
须事先取得批准
-/
def check_3f7309f9e04f_5 : Rule := ⟨.prior .approval, "任何组织和个人未经司法行政部门依法批准，", "未经司法行政部门依法批准", "以律师和律师事务所名义从事法律服务"⟩
theorem rule_3f7309f9e04f_5 (e : Evidence) :
    review check_3f7309f9e04f_5 e = .conflict ↔ conflictFacts check_3f7309f9e04f_5 e :=
  conflict_iff check_3f7309f9e04f_5 e
example : tests check_3f7309f9e04f_5 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第十八条（节选）　律师事务所不得为律师、申请律师执业人员和辅助人员违法开展法律服务提供便利。
直接禁止行为
-/
def check_3f7309f9e04f_18 : Rule := ⟨.direct, "律师事务所", "", "为律师、申请律师执业人员和辅助人员违法开展法律服务提供便利"⟩
theorem rule_3f7309f9e04f_18 (e : Evidence) :
    review check_3f7309f9e04f_18 e = .conflict ↔ conflictFacts check_3f7309f9e04f_18 e :=
  conflict_iff check_3f7309f9e04f_18 e
example : tests check_3f7309f9e04f_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第四十八条（节选）　律师不得发起、参与危害国家安全的组织或者支持、参与、实施危害国家安全的活动。
直接禁止行为
-/
def check_3f7309f9e04f_48 : Rule := ⟨.direct, "律师", "", "发起、参与危害国家安全的组织或者支持、参与、实施危害国家安全的活动"⟩
theorem rule_3f7309f9e04f_48 (e : Evidence) :
    review check_3f7309f9e04f_48 e = .conflict ↔ conflictFacts check_3f7309f9e04f_48 e :=
  conflict_iff check_3f7309f9e04f_48 e
example : tests check_3f7309f9e04f_48 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第四十九条（节选）　律师和律师事务所不得通过在互联网上发布不实宣传等方式承揽业务。
直接禁止行为
-/
def check_3f7309f9e04f_49 : Rule := ⟨.direct, "律师和律师事务所", "", "通过在互联网上发布不实宣传等方式承揽业务"⟩
theorem rule_3f7309f9e04f_49 (e : Evidence) :
    review check_3f7309f9e04f_49 e = .conflict ↔ conflictFacts check_3f7309f9e04f_49 e :=
  conflict_iff check_3f7309f9e04f_49 e
example : tests check_3f7309f9e04f_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第五十一条（节选）　律师不得以非律师身份从事有偿法律服务。
直接禁止行为
-/
def check_3f7309f9e04f_51 : Rule := ⟨.direct, "律师", "", "以非律师身份从事有偿法律服务"⟩
theorem rule_3f7309f9e04f_51 (e : Evidence) :
    review check_3f7309f9e04f_51 e = .conflict ↔ conflictFacts check_3f7309f9e04f_51 e :=
  conflict_iff check_3f7309f9e04f_51 e
example : tests check_3f7309f9e04f_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文节选
第三十九条（节选）　禁止将餐厨废弃物再利用为食品或者食品原料。
直接禁止行为
-/
def check_c16cb11b4deb_39 : Rule := ⟨.direct, "", "", "将餐厨废弃物再利用为食品或者食品原料"⟩
theorem rule_c16cb11b4deb_39 (e : Evidence) :
    review check_c16cb11b4deb_39 e = .conflict ↔ conflictFacts check_c16cb11b4deb_39 e :=
  conflict_iff check_c16cb11b4deb_39 e
example : tests check_c16cb11b4deb_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f90f274268e4
原文节选
第二十条（节选）　招标人不得将投标人是否参加开标作为否决投标或者中标的条件。
直接禁止行为
-/
def check_5a53884468f0_20 : Rule := ⟨.direct, "招标人", "", "将投标人是否参加开标作为否决投标或者中标的条件"⟩
theorem rule_5a53884468f0_20 (e : Evidence) :
    review check_5a53884468f0_20 e = .conflict ↔ conflictFacts check_5a53884468f0_20 e :=
  conflict_iff check_5a53884468f0_20 e
example : tests check_5a53884468f0_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285712141660
原文节选
第十五条（节选）　不得以学校收取的杂费抵拨教师的工资和补贴。
直接禁止行为
-/
def check_af53c6979373_15 : Rule := ⟨.direct, "", "", "以学校收取的杂费抵拨教师的工资和补贴"⟩
theorem rule_af53c6979373_15 (e : Evidence) :
    review check_af53c6979373_15 e = .conflict ↔ conflictFacts check_af53c6979373_15 e :=
  conflict_iff check_af53c6979373_15 e
example : tests check_af53c6979373_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文节选
第七条（节选）　村民委员会由主任、副主任和委员共三至七人组成，村民委员会成员之间不得有夫妻、父母子女、兄弟姐妹关系。
直接禁止行为
-/
def check_232e4e643036_7 : Rule := ⟨.direct, "村民委员会由主任、副主任和委员共三至七人组成，村民委员会成员之间", "", "有夫妻、父母子女、兄弟姐妹关系"⟩
theorem rule_232e4e643036_7 (e : Evidence) :
    review check_232e4e643036_7 e = .conflict ↔ conflictFacts check_232e4e643036_7 e :=
  conflict_iff check_232e4e643036_7 e
example : tests check_232e4e643036_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第二条（节选）　禁止基于残疾的歧视。
直接禁止行为
-/
def check_effc2d126e0f_2 : Rule := ⟨.direct, "", "", "基于残疾的歧视"⟩
theorem rule_effc2d126e0f_2 (e : Evidence) :
    review check_effc2d126e0f_2 e = .conflict ↔ conflictFacts check_effc2d126e0f_2 e :=
  conflict_iff check_effc2d126e0f_2 e
example : tests check_effc2d126e0f_2 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第十三条（节选）　民办学校不得采取支付或者变相支付生源组织费的形式组织生源。
直接禁止行为
-/
def check_3af66db4b8d8_13 : Rule := ⟨.direct, "民办学校", "", "采取支付或者变相支付生源组织费的形式组织生源"⟩
theorem rule_3af66db4b8d8_13 (e : Evidence) :
    review check_3af66db4b8d8_13 e = .conflict ↔ conflictFacts check_3af66db4b8d8_13 e :=
  conflict_iff check_3af66db4b8d8_13 e
example : tests check_3af66db4b8d8_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第二十一条（节选）　实施义务教育阶段的公办学校不得转为民办学校。
直接禁止行为
-/
def check_3af66db4b8d8_21 : Rule := ⟨.direct, "实施义务教育阶段的公办学校", "", "转为民办学校"⟩
theorem rule_3af66db4b8d8_21 (e : Evidence) :
    review check_3af66db4b8d8_21 e = .conflict ↔ conflictFacts check_3af66db4b8d8_21 e :=
  conflict_iff check_3af66db4b8d8_21 e
example : tests check_3af66db4b8d8_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文节选
第三十七条（节选）　禁止在饮用水水源保护区内设置排污口。
直接禁止行为
-/
def check_f60d1610963a_37 : Rule := ⟨.direct, "", "", "在饮用水水源保护区内设置排污口"⟩
theorem rule_f60d1610963a_37 (e : Evidence) :
    review check_f60d1610963a_37 e = .conflict ↔ conflictFacts check_f60d1610963a_37 e :=
  conflict_iff check_f60d1610963a_37 e
example : tests check_f60d1610963a_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文节选
第四十条（节选）　在有供水功能水库的管理和保护范围内，不得从事网箱养殖、开办畜禽养殖场等污染水质的活动。
直接禁止行为
-/
def check_f60d1610963a_40 : Rule := ⟨.direct, "在有供水功能水库的管理和保护范围内，", "", "从事网箱养殖、开办畜禽养殖场等污染水质的活动"⟩
theorem rule_f60d1610963a_40 (e : Evidence) :
    review check_f60d1610963a_40 e = .conflict ↔ conflictFacts check_f60d1610963a_40 e :=
  conflict_iff check_f60d1610963a_40 e
example : tests check_f60d1610963a_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文节选
第四十二条（节选）　禁止围湖造地、围垦河道、围库筑塘。
直接禁止行为
-/
def check_f60d1610963a_42 : Rule := ⟨.direct, "", "", "围湖造地、围垦河道、围库筑塘"⟩
theorem rule_f60d1610963a_42 (e : Evidence) :
    review check_f60d1610963a_42 e = .conflict ↔ conflictFacts check_f60d1610963a_42 e :=
  conflict_iff check_f60d1610963a_42 e
example : tests check_f60d1610963a_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第十一条（节选）　任何单位不得使用超过计量标准考核证书有效期的计量标准开展计量检定和计量校准工作。
直接禁止行为
-/
def check_ee598fe0c04e_11 : Rule := ⟨.direct, "任何单位", "", "使用超过计量标准考核证书有效期的计量标准开展计量检定和计量校准工作"⟩
theorem rule_ee598fe0c04e_11 (e : Evidence) :
    review check_ee598fe0c04e_11 e = .conflict ↔ conflictFacts check_ee598fe0c04e_11 e :=
  conflict_iff check_ee598fe0c04e_11 e
example : tests check_ee598fe0c04e_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第四十三条（节选）　任何单位和个人不得拒绝、阻碍计量行政主管部门依法进行的计量监督检查；
直接禁止行为
-/
def check_ee598fe0c04e_43 : Rule := ⟨.direct, "任何单位和个人", "", "拒绝、阻碍计量行政主管部门依法进行的计量监督检查"⟩
theorem rule_ee598fe0c04e_43 (e : Evidence) :
    review check_ee598fe0c04e_43 e = .conflict ↔ conflictFacts check_ee598fe0c04e_43 e :=
  conflict_iff check_ee598fe0c04e_43 e
example : tests check_ee598fe0c04e_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省封山育林条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2239fc9702aa
原文节选
第二十八条（节选）　封山育林期满，禁止采伐生态公益林；
直接禁止行为
-/
def check_5507fd7bc510_28 : Rule := ⟨.direct, "封山育林期满，", "", "采伐生态公益林"⟩
theorem rule_5507fd7bc510_28 (e : Evidence) :
    review check_5507fd7bc510_28 e = .conflict ↔ conflictFacts check_5507fd7bc510_28 e :=
  conflict_iff check_5507fd7bc510_28 e
example : tests check_5507fd7bc510_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第二十二条（节选）　禁止私自采集或者采伐岭南中药材良种繁育基地种质资源。
直接禁止行为
-/
def check_9a527fc6e3f4_22 : Rule := ⟨.direct, "", "", "私自采集或者采伐岭南中药材良种繁育基地种质资源"⟩
theorem rule_9a527fc6e3f4_22 (e : Evidence) :
    review check_9a527fc6e3f4_22 e = .conflict ↔ conflictFacts check_9a527fc6e3f4_22 e :=
  conflict_iff check_9a527fc6e3f4_22 e
example : tests check_9a527fc6e3f4_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第三十三条（节选）　种植生产不得违反生态环境保护、林地保护和水土保持法律法规的规定。
直接禁止行为
-/
def check_9a527fc6e3f4_33 : Rule := ⟨.direct, "种植生产", "", "违反生态环境保护、林地保护和水土保持法律法规的规定"⟩
theorem rule_9a527fc6e3f4_33 (e : Evidence) :
    review check_9a527fc6e3f4_33 e = .conflict ↔ conflictFacts check_9a527fc6e3f4_33 e :=
  conflict_iff check_9a527fc6e3f4_33 e
example : tests check_9a527fc6e3f4_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第十三条（节选）　各地区、各部门不得另行制定市场准入性质的负面清单。
直接禁止行为
-/
def check_4dc9ee201108_13 : Rule := ⟨.direct, "各地区、各部门", "", "另行制定市场准入性质的负面清单"⟩
theorem rule_4dc9ee201108_13 (e : Evidence) :
    review check_4dc9ee201108_13 e = .conflict ↔ conflictFacts check_4dc9ee201108_13 e :=
  conflict_iff check_4dc9ee201108_13 e
example : tests check_4dc9ee201108_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省建设工程项目使用袋装水泥和现场搅拌混凝土行政许可规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d83e775d
原文节选
第四条（节选）　设市城市的城区、县城区、中心镇镇区、开发区、珠江三角洲建制镇的建设工程项目和本省行政区域内的交通、能源、水利、港口等建设工程项目，禁止使用袋装水泥和现场搅拌混凝土。
直接禁止行为
-/
def check_5213b25b3178_4 : Rule := ⟨.direct, "设市城市的城区、县城区、中心镇镇区、开发区、珠江三角洲建制镇的建设工程项目和本省行政区域内的交通、能源、水利、港口等建设工程项目，", "", "使用袋装水泥和现场搅拌混凝土"⟩
theorem rule_5213b25b3178_4 (e : Evidence) :
    review check_5213b25b3178_4 e = .conflict ↔ conflictFacts check_5213b25b3178_4 e :=
  conflict_iff check_5213b25b3178_4 e
example : tests check_5213b25b3178_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省归侨侨眷权益保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fe24c0faf
原文节选
第六条（节选）　归侨、侨眷依法申请成立的社会团体拥有的合法财产受法律保护，任何单位或者个人不得侵占或者损毁。
直接禁止行为
-/
def check_a17c065ff8c9_6 : Rule := ⟨.direct, "归侨、侨眷依法申请成立的社会团体拥有的合法财产受法律保护，任何单位或者个人", "", "侵占或者损毁"⟩
theorem rule_a17c065ff8c9_6 (e : Evidence) :
    review check_a17c065ff8c9_6 e = .conflict ↔ conflictFacts check_a17c065ff8c9_6 e :=
  conflict_iff check_a17c065ff8c9_6 e
example : tests check_a17c065ff8c9_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176609eff7276bf
原文节选
第十九条（节选）　志愿者和志愿服务组织不得利用志愿服务标志从事营利性活动。
直接禁止行为
-/
def check_2965f1952397_19 : Rule := ⟨.direct, "志愿者和志愿服务组织", "", "利用志愿服务标志从事营利性活动"⟩
theorem rule_2965f1952397_19 (e : Evidence) :
    review check_2965f1952397_19 e = .conflict ↔ conflictFacts check_2965f1952397_19 e :=
  conflict_iff check_2965f1952397_19 e
example : tests check_2965f1952397_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省房地产开发经营条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017660b8c6b97752
原文节选
第三条（节选）　金融机构、各级人民政府及其行政管理部门，不得设立开发经营企业。
直接禁止行为
-/
def check_b412aa7e86aa_3 : Rule := ⟨.direct, "金融机构、各级人民政府及其行政管理部门，", "", "设立开发经营企业"⟩
theorem rule_b412aa7e86aa_3 (e : Evidence) :
    review check_b412aa7e86aa_3 e = .conflict ↔ conflictFacts check_b412aa7e86aa_3 e :=
  conflict_iff check_b412aa7e86aa_3 e
example : tests check_b412aa7e86aa_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055ab37e78eb
原文节选
第八条（节选）　禁止在各类出版物、广播、电影、电视、音像制品、文艺表演和其他活动中出现歧视、侮辱少数民族、伤害民族感情的语言、文字、图像和行为。
直接禁止行为
-/
def check_6476eff2df5f_8 : Rule := ⟨.direct, "", "", "在各类出版物、广播、电影、电视、音像制品、文艺表演和其他活动中出现歧视、侮辱少数民族、伤害民族感情的语言、文字、图像和行为"⟩
theorem rule_6476eff2df5f_8 (e : Evidence) :
    review check_6476eff2df5f_8 e = .conflict ↔ conflictFacts check_6476eff2df5f_8 e :=
  conflict_iff check_6476eff2df5f_8 e
example : tests check_6476eff2df5f_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055ab37e78eb
原文节选
第二十三条（节选）　宾馆、旅店、招待所不得因生活习惯不同拒绝接待少数民族公民。
直接禁止行为
-/
def check_6476eff2df5f_23 : Rule := ⟨.direct, "宾馆、旅店、招待所", "", "因生活习惯不同拒绝接待少数民族公民"⟩
theorem rule_6476eff2df5f_23 (e : Evidence) :
    review check_6476eff2df5f_23 e = .conflict ↔ conflictFacts check_6476eff2df5f_23 e :=
  conflict_iff check_6476eff2df5f_23 e
example : tests check_6476eff2df5f_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省文化设施条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225a453904d7
原文节选
第十一条（节选）　在公共文化设施范围及其规划用地内，不得建设影响文化活动的其他设施。
直接禁止行为
-/
def check_296539ecca20_11 : Rule := ⟨.direct, "在公共文化设施范围及其规划用地内，", "", "建设影响文化活动的其他设施"⟩
theorem rule_296539ecca20_11 (e : Evidence) :
    review check_296539ecca20_11 e = .conflict ↔ conflictFacts check_296539ecca20_11 e :=
  conflict_iff check_296539ecca20_11 e
example : tests check_296539ecca20_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省文化设施条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225a453904d7
原文节选
第十七条（节选）　禁止擅自变更公共文化设施的性质、功能、用途。
擅自行为限制
-/
def check_296539ecca20_17 : Rule := ⟨.unilateral, "", "擅自", "变更公共文化设施的性质、功能、用途"⟩
theorem rule_296539ecca20_17 (e : Evidence) :
    review check_296539ecca20_17 e = .conflict ↔ conflictFacts check_296539ecca20_17 e :=
  conflict_iff check_296539ecca20_17 e
example : tests check_296539ecca20_17 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016a0a80a76170e7
原文节选
第十九条（节选）　使用微功率短距离无线电发射设备，不得对其他依法设置、使用的无线电台（站）产生有害干扰。
直接禁止行为
-/
def check_ef99b9ac4dbb_19 : Rule := ⟨.direct, "使用微功率短距离无线电发射设备，", "", "对其他依法设置、使用的无线电台（站）产生有害干扰"⟩
theorem rule_ef99b9ac4dbb_19 (e : Evidence) :
    review check_ef99b9ac4dbb_19 e = .conflict ↔ conflictFacts check_ef99b9ac4dbb_19 e :=
  conflict_iff check_ef99b9ac4dbb_19 e
example : tests check_ef99b9ac4dbb_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第十六条（节选）　在义务教育阶段，学校和教师不得张榜公布未成年学生的考试成绩名次；
直接禁止行为
-/
def check_a2efe1393b67_16 : Rule := ⟨.direct, "在义务教育阶段，学校和教师", "", "张榜公布未成年学生的考试成绩名次"⟩
theorem rule_a2efe1393b67_16 (e : Evidence) :
    review check_a2efe1393b67_16 e = .conflict ↔ conflictFacts check_a2efe1393b67_16 e :=
  conflict_iff check_a2efe1393b67_16 e
example : tests check_a2efe1393b67_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第二十条（节选）　不得嘲讽、辱骂、恐吓、贬损或者以其他方式歧视未成年人；
直接禁止行为
-/
def check_a2efe1393b67_20 : Rule := ⟨.direct, "", "", "嘲讽、辱骂、恐吓、贬损或者以其他方式歧视未成年人"⟩
theorem rule_a2efe1393b67_20 (e : Evidence) :
    review check_a2efe1393b67_20 e = .conflict ↔ conflictFacts check_a2efe1393b67_20 e :=
  conflict_iff check_a2efe1393b67_20 e
example : tests check_a2efe1393b67_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f105753c14
原文节选
第十一条（节选）　禁止排放检验不合格的机动车上道路行驶。
直接禁止行为
-/
def check_648788fd1c7e_11 : Rule := ⟨.direct, "", "", "排放检验不合格的机动车上道路行驶"⟩
theorem rule_648788fd1c7e_11 (e : Evidence) :
    review check_648788fd1c7e_11 e = .conflict ↔ conflictFacts check_648788fd1c7e_11 e :=
  conflict_iff check_648788fd1c7e_11 e
example : tests check_648788fd1c7e_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f105753c14
原文节选
第十二条（节选）　禁止生产、销售、进口超过国家规定的污染物排放标准或者国家已明令淘汰的机动车及车用发动机。
直接禁止行为
-/
def check_648788fd1c7e_12 : Rule := ⟨.direct, "", "", "生产、销售、进口超过国家规定的污染物排放标准或者国家已明令淘汰的机动车及车用发动机"⟩
theorem rule_648788fd1c7e_12 (e : Evidence) :
    review check_648788fd1c7e_12 e = .conflict ↔ conflictFacts check_648788fd1c7e_12 e :=
  conflict_iff check_648788fd1c7e_12 e
example : tests check_648788fd1c7e_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f105753c14
原文节选
第十三条（节选）　禁止生产、销售、进口不符合国家或者地方标准的车用燃料。
直接禁止行为
-/
def check_648788fd1c7e_13 : Rule := ⟨.direct, "", "", "生产、销售、进口不符合国家或者地方标准的车用燃料"⟩
theorem rule_648788fd1c7e_13 (e : Evidence) :
    review check_648788fd1c7e_13 e = .conflict ↔ conflictFacts check_648788fd1c7e_13 e :=
  conflict_iff check_648788fd1c7e_13 e
example : tests check_648788fd1c7e_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f105753c14
原文节选
第二十八条（节选）　生态环境、公安、交通运输、市场监督管理等主管部门及其工作人员不得要求机动车所有人、驾驶人到其指定的机构进行机动车排气污染定期检测、维修。
直接禁止行为
-/
def check_648788fd1c7e_28 : Rule := ⟨.direct, "生态环境、公安、交通运输、市场监督管理等主管部门及其工作人员", "", "要求机动车所有人、驾驶人到其指定的机构进行机动车排气污染定期检测、维修"⟩
theorem rule_648788fd1c7e_28 (e : Evidence) :
    review check_648788fd1c7e_28 e = .conflict ↔ conflictFacts check_648788fd1c7e_28 e :=
  conflict_iff check_648788fd1c7e_28 e
example : tests check_648788fd1c7e_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文节选
第七条（节选）　不得将选举经费摊派给村民。
直接禁止行为
-/
def check_d7af62f10d57_7 : Rule := ⟨.direct, "", "", "将选举经费摊派给村民"⟩
theorem rule_d7af62f10d57_7 (e : Evidence) :
    review check_d7af62f10d57_7 e = .conflict ↔ conflictFacts check_d7af62f10d57_7 e :=
  conflict_iff check_d7af62f10d57_7 e
example : tests check_d7af62f10d57_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第二十七条（节选）　当事人不得伪造、变造权属凭证等有关证明材料。
直接禁止行为
-/
def check_49b213a3db02_27 : Rule := ⟨.direct, "当事人", "", "伪造、变造权属凭证等有关证明材料"⟩
theorem rule_49b213a3db02_27 (e : Evidence) :
    review check_49b213a3db02_27 e = .conflict ↔ conflictFacts check_49b213a3db02_27 e :=
  conflict_iff check_49b213a3db02_27 e
example : tests check_49b213a3db02_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第八条（节选）　禁止生产、销售假冒伪劣商品；
直接禁止行为
-/
def check_cc1bc7fc310f_8 : Rule := ⟨.direct, "", "", "生产、销售假冒伪劣商品"⟩
theorem rule_cc1bc7fc310f_8 (e : Evidence) :
    review check_cc1bc7fc310f_8 e = .conflict ↔ conflictFacts check_cc1bc7fc310f_8 e :=
  conflict_iff check_cc1bc7fc310f_8 e
example : tests check_cc1bc7fc310f_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文节选
第十条（节选）　禁止利用标准实施妨碍商品、服务自由流通等排除、限制市场竞争的行为。
直接禁止行为
-/
def check_847b7b9ab5dc_10 : Rule := ⟨.direct, "", "", "利用标准实施妨碍商品、服务自由流通等排除、限制市场竞争的行为"⟩
theorem rule_847b7b9ab5dc_10 (e : Evidence) :
    review check_847b7b9ab5dc_10 e = .conflict ↔ conflictFacts check_847b7b9ab5dc_10 e :=
  conflict_iff check_847b7b9ab5dc_10 e
example : tests check_847b7b9ab5dc_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文节选
第三十条（节选）　不符合强制性标准的产品、服务，不得生产、销售、进口或者提供。
直接禁止行为
-/
def check_847b7b9ab5dc_30 : Rule := ⟨.direct, "不符合强制性标准的产品、服务，", "", "生产、销售、进口或者提供"⟩
theorem rule_847b7b9ab5dc_30 (e : Evidence) :
    review check_847b7b9ab5dc_30 e = .conflict ↔ conflictFacts check_847b7b9ab5dc_30 e :=
  conflict_iff check_847b7b9ab5dc_30 e
example : tests check_847b7b9ab5dc_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省母婴保健管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f6b701878cdec8e971bd
原文节选
第十五条（节选）　医疗卫生机构及其工作人员不得向孕产妇和婴儿家庭宣传、推荐和违规提供母乳代用品。
直接禁止行为
-/
def check_fadcd7aa31ed_15 : Rule := ⟨.direct, "医疗卫生机构及其工作人员", "", "向孕产妇和婴儿家庭宣传、推荐和违规提供母乳代用品"⟩
theorem rule_fadcd7aa31ed_15 (e : Evidence) :
    review check_fadcd7aa31ed_15 e = .conflict ↔ conflictFacts check_fadcd7aa31ed_15 e :=
  conflict_iff check_fadcd7aa31ed_15 e
example : tests check_fadcd7aa31ed_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文节选
第二十二条（节选）　瓶装气体托运人和承运人不得托运或者承运已充气但未按照规定涂敷信息、未设置警示标签或者充装标签的气瓶。
直接禁止行为
-/
def check_77abbe477540_22 : Rule := ⟨.direct, "瓶装气体托运人和承运人", "", "托运或者承运已充气但未按照规定涂敷信息、未设置警示标签或者充装标签的气瓶"⟩
theorem rule_77abbe477540_22 (e : Evidence) :
    review check_77abbe477540_22 e = .conflict ↔ conflictFacts check_77abbe477540_22 e :=
  conflict_iff check_77abbe477540_22 e
example : tests check_77abbe477540_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第二十六条（节选）　禁止出具虚假的产地证明或者提供虚假的产地信息。
直接禁止行为
-/
def check_60ca16bfb4cf_26 : Rule := ⟨.direct, "", "", "出具虚假的产地证明或者提供虚假的产地信息"⟩
theorem rule_60ca16bfb4cf_26 (e : Evidence) :
    review check_60ca16bfb4cf_26 e = .conflict ↔ conflictFacts check_60ca16bfb4cf_26 e :=
  conflict_iff check_60ca16bfb4cf_26 e
example : tests check_60ca16bfb4cf_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文节选
第二十八条（节选）　在以供水为主的水利工程的管理范围和保护范围内不得建设污染水体的生产经营项目。
直接禁止行为
-/
def check_986893156eb5_28 : Rule := ⟨.direct, "在以供水为主的水利工程的管理范围和保护范围内", "", "建设污染水体的生产经营项目"⟩
theorem rule_986893156eb5_28 (e : Evidence) :
    review check_986893156eb5_28 e = .conflict ↔ conflictFacts check_986893156eb5_28 e :=
  conflict_iff check_986893156eb5_28 e
example : tests check_986893156eb5_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851baff1175
原文节选
第二十条（节选）　禁止任何其他单位和个人向社会发布水文情报预报。
直接禁止行为
-/
def check_a1b48d54ba55_20 : Rule := ⟨.direct, "", "", "任何其他单位和个人向社会发布水文情报预报"⟩
theorem rule_a1b48d54ba55_20 (e : Evidence) :
    review check_a1b48d54ba55_20 e = .conflict ↔ conflictFacts check_a1b48d54ba55_20 e :=
  conflict_iff check_a1b48d54ba55_20 e
example : tests check_a1b48d54ba55_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第四十八条（节选）　禁止向江河湖泊、运河、渠道、水库及其最高水位线以下的滩地和岸坡以及法律法规规定的其他地点倾倒、堆放、存贮固体废弃物和其他污染物。
直接禁止行为
-/
def check_fa0ffd2b5a0f_48 : Rule := ⟨.direct, "", "", "向江河湖泊、运河、渠道、水库及其最高水位线以下的滩地和岸坡以及法律法规规定的其他地点倾倒、堆放、存贮固体废弃物和其他污染物"⟩
theorem rule_fa0ffd2b5a0f_48 (e : Evidence) :
    review check_fa0ffd2b5a0f_48 e = .conflict ↔ conflictFacts check_fa0ffd2b5a0f_48 e :=
  conflict_iff check_fa0ffd2b5a0f_48 e
example : tests check_fa0ffd2b5a0f_48 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省河口滩涂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4a8f20222ed
原文节选
第二十四条（节选）　生态公益林规划区、红树林和鸟类自然保护区范围内的河口滩涂，禁止开发利用。
直接禁止行为
-/
def check_1097b28602ee_24 : Rule := ⟨.direct, "生态公益林规划区、红树林和鸟类自然保护区范围内的河口滩涂，", "", "开发利用"⟩
theorem rule_1097b28602ee_24 (e : Evidence) :
    review check_1097b28602ee_24 e = .conflict ↔ conflictFacts check_1097b28602ee_24 e :=
  conflict_iff check_1097b28602ee_24 e
example : tests check_1097b28602ee_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第十六条（节选）　禁止违法占用河道临水控制线之间的行洪通道。
直接禁止行为
-/
def check_0a4d2fb00dff_16 : Rule := ⟨.direct, "", "", "违法占用河道临水控制线之间的行洪通道"⟩
theorem rule_0a4d2fb00dff_16 (e : Evidence) :
    review check_0a4d2fb00dff_16 e = .conflict ↔ conflictFacts check_0a4d2fb00dff_16 e :=
  conflict_iff check_0a4d2fb00dff_16 e
example : tests check_0a4d2fb00dff_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第十九条（节选）　禁止围垦河道。
直接禁止行为
-/
def check_0a4d2fb00dff_19 : Rule := ⟨.direct, "", "", "围垦河道"⟩
theorem rule_0a4d2fb00dff_19 (e : Evidence) :
    review check_0a4d2fb00dff_19 e = .conflict ↔ conflictFacts check_0a4d2fb00dff_19 e :=
  conflict_iff check_0a4d2fb00dff_19 e
example : tests check_0a4d2fb00dff_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第二十七条（节选）　不得开发河道管理范围内的沙洲；
直接禁止行为
-/
def check_0a4d2fb00dff_27 : Rule := ⟨.direct, "", "", "开发河道管理范围内的沙洲"⟩
theorem rule_0a4d2fb00dff_27 (e : Evidence) :
    review check_0a4d2fb00dff_27 e = .conflict ↔ conflictFacts check_0a4d2fb00dff_27 e :=
  conflict_iff check_0a4d2fb00dff_27 e
example : tests check_0a4d2fb00dff_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文节选
第三十条（节选）　无正当理由，采砂船舶不得擅自离开作业区或者指定的停泊区。
擅自行为限制
-/
def check_bdb86caab565_30 : Rule := ⟨.unilateral, "无正当理由，采砂船舶", "擅自", "离开作业区或者指定的停泊区"⟩
theorem rule_bdb86caab565_30 (e : Evidence) :
    review check_bdb86caab565_30 e = .conflict ↔ conflictFacts check_bdb86caab565_30 e :=
  conflict_iff check_bdb86caab565_30 e
example : tests check_bdb86caab565_30 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第四十八条（节选）　律师、基层法律服务工作者，律师事务所、基层法律服务所无正当理由不得拒绝承办本行政区域法律援助机构指派的法律援助事项。
直接禁止行为
-/
def check_722b769ff7dd_48 : Rule := ⟨.direct, "律师、基层法律服务工作者，律师事务所、基层法律服务所无正当理由", "", "拒绝承办本行政区域法律援助机构指派的法律援助事项"⟩
theorem rule_722b769ff7dd_48 (e : Evidence) :
    review check_722b769ff7dd_48 e = .conflict ↔ conflictFacts check_722b769ff7dd_48 e :=
  conflict_iff check_722b769ff7dd_48 e
example : tests check_722b769ff7dd_48 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bfdd5a245a
原文节选
第三十四条（节选）　禁止使用炸鱼、毒鱼、电鱼等破坏渔业资源的方法进行捕捞。
直接禁止行为
-/
def check_47305c5ca850_34 : Rule := ⟨.direct, "", "", "使用炸鱼、毒鱼、电鱼等破坏渔业资源的方法进行捕捞"⟩
theorem rule_47305c5ca850_34 (e : Evidence) :
    review check_47305c5ca850_34 e = .conflict ↔ conflictFacts check_47305c5ca850_34 e :=
  conflict_iff check_47305c5ca850_34 e
example : tests check_47305c5ca850_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643b8fe43044
原文节选
第十八条（节选）　禁止在渔港港池、锚地、航道、避风塘从事捕捞作业和养殖生产。
直接禁止行为
-/
def check_1f04223f90c3_18 : Rule := ⟨.direct, "", "", "在渔港港池、锚地、航道、避风塘从事捕捞作业和养殖生产"⟩
theorem rule_1f04223f90c3_18 (e : Evidence) :
    review check_1f04223f90c3_18 e = .conflict ↔ conflictFacts check_1f04223f90c3_18 e :=
  conflict_iff check_1f04223f90c3_18 e
example : tests check_1f04223f90c3_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第十九条（节选）　不得在巷道、河涌、河堤、河滩、池塘、沟渠倾倒或堆放垃圾和余泥。
直接禁止行为
-/
def check_27e71cb82a11_19 : Rule := ⟨.direct, "", "", "在巷道、河涌、河堤、河滩、池塘、沟渠倾倒或堆放垃圾和余泥"⟩
theorem rule_27e71cb82a11_19 (e : Evidence) :
    review check_27e71cb82a11_19 e = .conflict ↔ conflictFacts check_27e71cb82a11_19 e :=
  conflict_iff check_27e71cb82a11_19 e
example : tests check_27e71cb82a11_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第二十二条（节选）　禁止乱倒垃圾、粪便和污水。
直接禁止行为
-/
def check_27e71cb82a11_22 : Rule := ⟨.direct, "", "", "乱倒垃圾、粪便和污水"⟩
theorem rule_27e71cb82a11_22 (e : Evidence) :
    review check_27e71cb82a11_22 e = .conflict ↔ conflictFacts check_27e71cb82a11_22 e :=
  conflict_iff check_27e71cb82a11_22 e
example : tests check_27e71cb82a11_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第二十三条（节选）　任何人不得伪造业主选票、表决票、业主签名或者书面委托书。
直接禁止行为
-/
def check_ed8512bba398_23 : Rule := ⟨.direct, "任何人", "", "伪造业主选票、表决票、业主签名或者书面委托书"⟩
theorem rule_ed8512bba398_23 (e : Evidence) :
    review check_ed8512bba398_23 e = .conflict ↔ conflictFacts check_ed8512bba398_23 e :=
  conflict_iff check_ed8512bba398_23 e
example : tests check_ed8512bba398_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第三十四条（节选）　业主委员会任期届满，不得继续履行职责。
直接禁止行为
-/
def check_ed8512bba398_34 : Rule := ⟨.direct, "业主委员会任期届满，", "", "继续履行职责"⟩
theorem rule_ed8512bba398_34 (e : Evidence) :
    review check_ed8512bba398_34 e = .conflict ↔ conflictFacts check_ed8512bba398_34 e :=
  conflict_iff check_ed8512bba398_34 e
example : tests check_ed8512bba398_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第十三条（节选）　禁止伪造、变造或者使用伪造、变造的特种设备许可证书、检验检测结果、检验检测报告和鉴定结论。
直接禁止行为
-/
def check_ecbb29321be5_13 : Rule := ⟨.direct, "", "", "伪造、变造或者使用伪造、变造的特种设备许可证书、检验检测结果、检验检测报告和鉴定结论"⟩
theorem rule_ecbb29321be5_13 (e : Evidence) :
    review check_ecbb29321be5_13 e = .conflict ↔ conflictFacts check_ecbb29321be5_13 e :=
  conflict_iff check_ecbb29321be5_13 e
example : tests check_ecbb29321be5_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第十七条（节选）　不符合安全技术规范、标准的特种设备相关产品，禁止用于制造、安装、改造、修理特种设备。
直接禁止行为
-/
def check_ecbb29321be5_17 : Rule := ⟨.direct, "不符合安全技术规范、标准的特种设备相关产品，", "", "用于制造、安装、改造、修理特种设备"⟩
theorem rule_ecbb29321be5_17 (e : Evidence) :
    review check_ecbb29321be5_17 e = .conflict ↔ conflictFacts check_ecbb29321be5_17 e :=
  conflict_iff check_ecbb29321be5_17 e
example : tests check_ecbb29321be5_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第四十七条（节选）　特种设备安全监督管理部门及其工作人员不得从事特种设备生产、经营活动；
直接禁止行为
-/
def check_ecbb29321be5_47 : Rule := ⟨.direct, "特种设备安全监督管理部门及其工作人员", "", "从事特种设备生产、经营活动"⟩
theorem rule_ecbb29321be5_47 (e : Evidence) :
    review check_ecbb29321be5_47 e = .conflict ↔ conflictFacts check_ecbb29321be5_47 e :=
  conflict_iff check_ecbb29321be5_47 e
example : tests check_ecbb29321be5_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210958ccf05c0
原文节选
第五条（节选）　城市市区内不得建设污染严重、影响居民生活的化工、冶金、造纸、钢铁等重污染工业项目；
直接禁止行为
-/
def check_64dad8361302_5 : Rule := ⟨.direct, "城市市区内", "", "建设污染严重、影响居民生活的化工、冶金、造纸、钢铁等重污染工业项目"⟩
theorem rule_64dad8361302_5 (e : Evidence) :
    review check_64dad8361302_5 e = .conflict ↔ conflictFacts check_64dad8361302_5 e :=
  conflict_iff check_64dad8361302_5 e
example : tests check_64dad8361302_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3ad3a22b9
原文节选
第二十四条（节选）　从事电梯检验检测工作的机构不得从事特种设备生产、经营、监制、监销等活动。
直接禁止行为
-/
def check_14da31b3fd67_24 : Rule := ⟨.direct, "从事电梯检验检测工作的机构", "", "从事特种设备生产、经营、监制、监销等活动"⟩
theorem rule_14da31b3fd67_24 (e : Evidence) :
    review check_14da31b3fd67_24 e = .conflict ↔ conflictFacts check_14da31b3fd67_24 e :=
  conflict_iff check_14da31b3fd67_24 e
example : tests check_14da31b3fd67_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第十五条（节选）　禁止为生产假冒伪劣食盐产品、印制假冒食盐包装袋和防伪碘盐标志提供生产场地、设备、仓储保管及运输服务。
直接禁止行为
-/
def check_c7a0b5ac66f3_15 : Rule := ⟨.direct, "", "", "为生产假冒伪劣食盐产品、印制假冒食盐包装袋和防伪碘盐标志提供生产场地、设备、仓储保管及运输服务"⟩
theorem rule_c7a0b5ac66f3_15 (e : Evidence) :
    review check_c7a0b5ac66f3_15 e = .conflict ↔ conflictFacts check_c7a0b5ac66f3_15 e :=
  conflict_iff check_c7a0b5ac66f3_15 e
example : tests check_c7a0b5ac66f3_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第十六条（节选）　禁止利用井矿盐卤水晒制、熬制盐产品。
直接禁止行为
-/
def check_c7a0b5ac66f3_16 : Rule := ⟨.direct, "", "", "利用井矿盐卤水晒制、熬制盐产品"⟩
theorem rule_c7a0b5ac66f3_16 (e : Evidence) :
    review check_c7a0b5ac66f3_16 e = .conflict ↔ conflictFacts check_c7a0b5ac66f3_16 e :=
  conflict_iff check_c7a0b5ac66f3_16 e
example : tests check_c7a0b5ac66f3_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第二十八条（节选）　非碘盐、散装碘盐不得在零售市场上销售。
直接禁止行为
-/
def check_c7a0b5ac66f3_28 : Rule := ⟨.direct, "非碘盐、散装碘盐", "", "在零售市场上销售"⟩
theorem rule_c7a0b5ac66f3_28 (e : Evidence) :
    review check_c7a0b5ac66f3_28 e = .conflict ↔ conflictFacts check_c7a0b5ac66f3_28 e :=
  conflict_iff check_c7a0b5ac66f3_28 e
example : tests check_c7a0b5ac66f3_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第三十一条（节选）　食盐不得与有毒有害物品混载混放。
直接禁止行为
-/
def check_c7a0b5ac66f3_31 : Rule := ⟨.direct, "食盐", "", "与有毒有害物品混载混放"⟩
theorem rule_c7a0b5ac66f3_31 (e : Evidence) :
    review check_c7a0b5ac66f3_31 e = .conflict ↔ conflictFacts check_c7a0b5ac66f3_31 e :=
  conflict_iff check_c7a0b5ac66f3_31 e
example : tests check_c7a0b5ac66f3_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第五条（节选）　禁止隐匿、转移、侵占或者挪用社会保险基金。
直接禁止行为
-/
def check_1f31acfacfe0_5 : Rule := ⟨.direct, "", "", "隐匿、转移、侵占或者挪用社会保险基金"⟩
theorem rule_1f31acfacfe0_5 (e : Evidence) :
    review check_1f31acfacfe0_5 e = .conflict ↔ conflictFacts check_1f31acfacfe0_5 e :=
  conflict_iff check_1f31acfacfe0_5 e
example : tests check_1f31acfacfe0_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第三十六条（节选）　禁止在法律、法规或者国家规定外增设惩戒措施或者加重惩戒。
直接禁止行为
-/
def check_f33edbcd2fa9_36 : Rule := ⟨.direct, "", "", "在法律、法规或者国家规定外增设惩戒措施或者加重惩戒"⟩
theorem rule_f33edbcd2fa9_36 (e : Evidence) :
    review check_f33edbcd2fa9_36 e = .conflict ↔ conflictFacts check_f33edbcd2fa9_36 e :=
  conflict_iff check_f33edbcd2fa9_36 e
example : tests check_f33edbcd2fa9_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文节选
第十九条（节选）　职工基本养老保险个人账户不得提前支取。
直接禁止行为
-/
def check_dbc68c29efae_19 : Rule := ⟨.direct, "职工基本养老保险个人账户", "", "提前支取"⟩
theorem rule_dbc68c29efae_19 (e : Evidence) :
    review check_dbc68c29efae_19 e = .conflict ↔ conflictFacts check_dbc68c29efae_19 e :=
  conflict_iff check_dbc68c29efae_19 e
example : tests check_dbc68c29efae_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3a67e12db
原文节选
第二十九条（节选）　社会科学普及组织和社会科学普及工作者及其他单位、个人，不得以社会科学普及为名进行有损社会公共利益、扰乱社会秩序或者骗取财物的活动。
直接禁止行为
-/
def check_c2e25f8bfe74_29 : Rule := ⟨.direct, "社会科学普及组织和社会科学普及工作者及其他单位、个人，", "", "以社会科学普及为名进行有损社会公共利益、扰乱社会秩序或者骗取财物的活动"⟩
theorem rule_c2e25f8bfe74_29 (e : Evidence) :
    review check_c2e25f8bfe74_29 e = .conflict ↔ conflictFacts check_c2e25f8bfe74_29 e :=
  conflict_iff check_c2e25f8bfe74_29 e
example : tests check_c2e25f8bfe74_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省租赁房屋治安管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e080a071ec
原文节选
第九条（节选）　公安机关、租赁房屋服务管理机构开展租赁房屋治安信息管理工作不得收取费用。
直接禁止行为
-/
def check_d6857baa7519_9 : Rule := ⟨.direct, "公安机关、租赁房屋服务管理机构开展租赁房屋治安信息管理工作", "", "收取费用"⟩
theorem rule_d6857baa7519_9 (e : Evidence) :
    review check_d6857baa7519_9 e = .conflict ↔ conflictFacts check_d6857baa7519_9 e :=
  conflict_iff check_d6857baa7519_9 e
example : tests check_d6857baa7519_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4e77113ed
原文节选
第九条（节选）　禁止向航道倾倒泥、沙、石、垃圾或在航道两岸边坡推土挖土以及在岸边堆放垃圾及其他容易滑泻的物品等破坏、影响航道的行为。
直接禁止行为
-/
def check_07285a1726b2_9 : Rule := ⟨.direct, "", "", "向航道倾倒泥、沙、石、垃圾或在航道两岸边坡推土挖土以及在岸边堆放垃圾及其他容易滑泻的物品等破坏、影响航道的行为"⟩
theorem rule_07285a1726b2_9 (e : Evidence) :
    review check_07285a1726b2_9 e = .conflict ↔ conflictFacts check_07285a1726b2_9 e :=
  conflict_iff check_07285a1726b2_9 e
example : tests check_07285a1726b2_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4e77113ed
原文节选
第二十五条（节选）　船闸及其附属设施、船闸管理区域内依法征用的土地和划定的水域，任何单位和个人不得侵占或毁坏。
直接禁止行为
-/
def check_07285a1726b2_25 : Rule := ⟨.direct, "船闸及其附属设施、船闸管理区域内依法征用的土地和划定的水域，任何单位和个人", "", "侵占或毁坏"⟩
theorem rule_07285a1726b2_25 (e : Evidence) :
    review check_07285a1726b2_25 e = .conflict ↔ conflictFacts check_07285a1726b2_25 e :=
  conflict_iff check_07285a1726b2_25 e
example : tests check_07285a1726b2_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第十八条（节选）　禁止生产、进口、销售国家明令淘汰或者不符合强制性能源效率标准的用能产品、设备；
直接禁止行为
-/
def check_50409fafc431_18 : Rule := ⟨.direct, "", "", "生产、进口、销售国家明令淘汰或者不符合强制性能源效率标准的用能产品、设备"⟩
theorem rule_50409fafc431_18 (e : Evidence) :
    review check_50409fafc431_18 e = .conflict ↔ conflictFacts check_50409fafc431_18 e :=
  conflict_iff check_50409fafc431_18 e
example : tests check_50409fafc431_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第四十一条（节选）　禁止以热电联产、资源综合利用名义新建中、小型凝汽式发电机组。
直接禁止行为
-/
def check_50409fafc431_41 : Rule := ⟨.direct, "", "", "以热电联产、资源综合利用名义新建中、小型凝汽式发电机组"⟩
theorem rule_50409fafc431_41 (e : Evidence) :
    review check_50409fafc431_41 e = .conflict ↔ conflictFacts check_50409fafc431_41 e :=
  conflict_iff check_50409fafc431_41 e
example : tests check_50409fafc431_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文节选
第二十五条（节选）　会长、副会长、理事、秘书长不得兼任监事。
直接禁止行为
-/
def check_1ed78d4841c5_25 : Rule := ⟨.direct, "会长、副会长、理事、秘书长", "", "兼任监事"⟩
theorem rule_1ed78d4841c5_25 (e : Evidence) :
    review check_1ed78d4841c5_25 e = .conflict ↔ conflictFacts check_1ed78d4841c5_25 e :=
  conflict_iff check_1ed78d4841c5_25 e
example : tests check_1ed78d4841c5_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文节选
第二十六条（节选）　协会的财产以及其他收入受法律保护，任何单位和个人不得私分、侵占、挪用。
直接禁止行为
-/
def check_1ed78d4841c5_26 : Rule := ⟨.direct, "协会的财产以及其他收入受法律保护，任何单位和个人", "", "私分、侵占、挪用"⟩
theorem rule_1ed78d4841c5_26 (e : Evidence) :
    review check_1ed78d4841c5_26 e = .conflict ↔ conflictFacts check_1ed78d4841c5_26 e :=
  conflict_iff check_1ed78d4841c5_26 e
example : tests check_1ed78d4841c5_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文节选
第三十条（节选）　行业协会的办事机构不得与国家机关和企业、事业单位的工作机构合署办公。
直接禁止行为
-/
def check_1ed78d4841c5_30 : Rule := ⟨.direct, "行业协会的办事机构", "", "与国家机关和企业、事业单位的工作机构合署办公"⟩
theorem rule_1ed78d4841c5_30 (e : Evidence) :
    review check_1ed78d4841c5_30 e = .conflict ↔ conflictFacts check_1ed78d4841c5_30 e :=
  conflict_iff check_1ed78d4841c5_30 e
example : tests check_1ed78d4841c5_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第十二条（节选）　不得再委托其他组织或者个人实施行政执法。
直接禁止行为
-/
def check_42a641fe546f_12 : Rule := ⟨.direct, "", "", "再委托其他组织或者个人实施行政执法"⟩
theorem rule_42a641fe546f_12 (e : Evidence) :
    review check_42a641fe546f_12 e = .conflict ↔ conflictFacts check_42a641fe546f_12 e :=
  conflict_iff check_42a641fe546f_12 e
example : tests check_42a641fe546f_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第二十一条（节选）　议事协调机构不得代替相关职能部门行使行政职权。
直接禁止行为
-/
def check_1606ed57b61b_21 : Rule := ⟨.direct, "议事协调机构", "", "代替相关职能部门行使行政职权"⟩
theorem rule_1606ed57b61b_21 (e : Evidence) :
    review check_1606ed57b61b_21 e = .conflict ↔ conflictFacts check_1606ed57b61b_21 e :=
  conflict_iff check_1606ed57b61b_21 e
example : tests check_1606ed57b61b_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文节选
第三十条（节选）　非因法定原因并经法定程序，行政机关不得擅自改变已经生效的行政许可。
擅自行为限制
-/
def check_dcb392ab084b_30 : Rule := ⟨.unilateral, "非因法定原因并经法定程序，行政机关", "擅自", "改变已经生效的行政许可"⟩
theorem rule_dcb392ab084b_30 (e : Evidence) :
    review check_dcb392ab084b_30 e = .conflict ↔ conflictFacts check_dcb392ab084b_30 e :=
  conflict_iff check_dcb392ab084b_30 e
example : tests check_dcb392ab084b_30 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第九条（节选）　机动车号牌上不得喷涂、粘贴影响交通技术监控信息接收的材料。
直接禁止行为
-/
def check_9798e26ad56c_9 : Rule := ⟨.direct, "机动车号牌上", "", "喷涂、粘贴影响交通技术监控信息接收的材料"⟩
theorem rule_9798e26ad56c_9 (e : Evidence) :
    review check_9798e26ad56c_9 e = .conflict ↔ conflictFacts check_9798e26ad56c_9 e :=
  conflict_iff check_9798e26ad56c_9 e
example : tests check_9798e26ad56c_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第二十二条（节选）　超限超载检测不得收取费用。
直接禁止行为
-/
def check_9798e26ad56c_22 : Rule := ⟨.direct, "超限超载检测", "", "收取费用"⟩
theorem rule_9798e26ad56c_22 (e : Evidence) :
    review check_9798e26ad56c_22 e = .conflict ↔ conflictFacts check_9798e26ad56c_22 e :=
  conflict_iff check_9798e26ad56c_22 e
example : tests check_9798e26ad56c_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第二十三条（节选）　直通港澳运输车辆不得从事起、终点均在内地的道路运输经营。
直接禁止行为
-/
def check_853061e5b1f4_23 : Rule := ⟨.direct, "直通港澳运输车辆", "", "从事起、终点均在内地的道路运输经营"⟩
theorem rule_853061e5b1f4_23 (e : Evidence) :
    review check_853061e5b1f4_23 e = .conflict ↔ conflictFacts check_853061e5b1f4_23 e :=
  conflict_iff check_853061e5b1f4_23 e
example : tests check_853061e5b1f4_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第三十六条（节选）　培训记录不得弄虚作假。
直接禁止行为
-/
def check_853061e5b1f4_36 : Rule := ⟨.direct, "培训记录", "", "弄虚作假"⟩
theorem rule_853061e5b1f4_36 (e : Evidence) :
    review check_853061e5b1f4_36 e = .conflict ↔ conflictFacts check_853061e5b1f4_36 e :=
  conflict_iff check_853061e5b1f4_36 e
example : tests check_853061e5b1f4_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第三十八条（节选）　汽车租赁经营者不得从事或者变相从事道路运输经营活动。
直接禁止行为
-/
def check_853061e5b1f4_38 : Rule := ⟨.direct, "汽车租赁经营者", "", "从事或者变相从事道路运输经营活动"⟩
theorem rule_853061e5b1f4_38 (e : Evidence) :
    review check_853061e5b1f4_38 e = .conflict ↔ conflictFacts check_853061e5b1f4_38 e :=
  conflict_iff check_853061e5b1f4_38 e
example : tests check_853061e5b1f4_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第四十四条（节选）　道路运输驾驶员不得超时驾驶、超速行驶、疲劳驾驶等。
直接禁止行为
-/
def check_853061e5b1f4_44 : Rule := ⟨.direct, "道路运输驾驶员", "", "超时驾驶、超速行驶、疲劳驾驶等"⟩
theorem rule_853061e5b1f4_44 (e : Evidence) :
    review check_853061e5b1f4_44 e = .conflict ↔ conflictFacts check_853061e5b1f4_44 e :=
  conflict_iff check_853061e5b1f4_44 e
example : tests check_853061e5b1f4_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文节选
第二十三条（节选）　禁止出售、购买、利用国家重点保护野生动物制品。
直接禁止行为
-/
def check_325032f06bc0_23 : Rule := ⟨.direct, "", "", "出售、购买、利用国家重点保护野生动物制品"⟩
theorem rule_325032f06bc0_23 (e : Evidence) :
    review check_325032f06bc0_23 e = .conflict ↔ conflictFacts check_325032f06bc0_23 e :=
  conflict_iff check_325032f06bc0_23 e
example : tests check_325032f06bc0_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文节选
第二十九条（节选）　禁止生产、经营使用国家重点保护野生动物及其制品制作的食品。
直接禁止行为
-/
def check_325032f06bc0_29 : Rule := ⟨.direct, "", "", "生产、经营使用国家重点保护野生动物及其制品制作的食品"⟩
theorem rule_325032f06bc0_29 (e : Evidence) :
    review check_325032f06bc0_29 e = .conflict ↔ conflictFacts check_325032f06bc0_29 e :=
  conflict_iff check_325032f06bc0_29 e
example : tests check_325032f06bc0_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文节选
第三十条（节选）　禁止以家畜家禽名义食用野生动物。
直接禁止行为
-/
def check_325032f06bc0_30 : Rule := ⟨.direct, "", "", "以家畜家禽名义食用野生动物"⟩
theorem rule_325032f06bc0_30 (e : Evidence) :
    review check_325032f06bc0_30 e = .conflict ↔ conflictFacts check_325032f06bc0_30 e :=
  conflict_iff check_325032f06bc0_30 e
example : tests check_325032f06bc0_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
