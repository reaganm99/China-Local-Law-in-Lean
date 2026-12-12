import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《南京城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e
原文节选
第二十五条（节选）　安装的照明设施要与城墙景观相协调，不得破坏城墙的结构和风貌。
直接禁止行为
-/
def check_36ace71d0dac_25 : Rule := ⟨.direct, "安装的照明设施要与城墙景观相协调，", "", "破坏城墙的结构和风貌"⟩
theorem rule_36ace71d0dac_25 (e : Evidence) :
    review check_36ace71d0dac_25 e = .conflict ↔ conflictFacts check_36ace71d0dac_25 e :=
  conflict_iff check_36ace71d0dac_25 e
example : tests check_36ace71d0dac_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市中山陵园风景区保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c32870aff
原文节选
第九条（节选）　风景区内，任何单位和个人不得违法新建、改建和扩建房屋及设施。
直接禁止行为
-/
def check_df2e58e35d50_9 : Rule := ⟨.direct, "风景区内，任何单位和个人", "", "违法新建、改建和扩建房屋及设施"⟩
theorem rule_df2e58e35d50_9 (e : Evidence) :
    review check_df2e58e35d50_9 e = .conflict ↔ conflictFacts check_df2e58e35d50_9 e :=
  conflict_iff check_df2e58e35d50_9 e
example : tests check_df2e58e35d50_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文节选
第二十条（节选）　借款人的借款期限加实际年龄一般不得超出其法定退休年龄。
直接禁止行为
-/
def check_3bb4f3e4859a_20 : Rule := ⟨.direct, "借款人的借款期限加实际年龄一般", "", "超出其法定退休年龄"⟩
theorem rule_3bb4f3e4859a_20 (e : Evidence) :
    review check_3bb4f3e4859a_20 e = .conflict ↔ conflictFacts check_3bb4f3e4859a_20 e :=
  conflict_iff check_3bb4f3e4859a_20 e
example : tests check_3bb4f3e4859a_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文节选
第二十六条（节选）　职工提前偿还部分或者全部住房公积金贷款本息，放贷方不得收取违约金。
直接禁止行为
-/
def check_3bb4f3e4859a_26 : Rule := ⟨.direct, "职工提前偿还部分或者全部住房公积金贷款本息，放贷方", "", "收取违约金"⟩
theorem rule_3bb4f3e4859a_26 (e : Evidence) :
    review check_3bb4f3e4859a_26 e = .conflict ↔ conflictFacts check_3bb4f3e4859a_26 e :=
  conflict_iff check_3bb4f3e4859a_26 e
example : tests check_3bb4f3e4859a_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文节选
第二十七条（节选）　管理中心不得向非住房公积金缴存职工发放住房公积金贷款；
直接禁止行为
-/
def check_3bb4f3e4859a_27 : Rule := ⟨.direct, "管理中心", "", "向非住房公积金缴存职工发放住房公积金贷款"⟩
theorem rule_3bb4f3e4859a_27 (e : Evidence) :
    review check_3bb4f3e4859a_27 e = .conflict ↔ conflictFacts check_3bb4f3e4859a_27 e :=
  conflict_iff check_3bb4f3e4859a_27 e
example : tests check_3bb4f3e4859a_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第三十条（节选）　禁止生产、销售或者在生产经营中使用依法淘汰的耗水量高的工艺、设备和器具。
直接禁止行为
-/
def check_489c86034bc0_30 : Rule := ⟨.direct, "", "", "生产、销售或者在生产经营中使用依法淘汰的耗水量高的工艺、设备和器具"⟩
theorem rule_489c86034bc0_30 (e : Evidence) :
    review check_489c86034bc0_30 e = .conflict ↔ conflictFacts check_489c86034bc0_30 e :=
  conflict_iff check_489c86034bc0_30 e
example : tests check_489c86034bc0_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第三十一条（节选）　无公共客运营运证的车辆不得安装顶灯、计价器、服务标志、标识等与公共客运有关的配套设施。
直接禁止行为
-/
def check_ea838167428b_31 : Rule := ⟨.direct, "无公共客运营运证的车辆", "", "安装顶灯、计价器、服务标志、标识等与公共客运有关的配套设施"⟩
theorem rule_ea838167428b_31 (e : Evidence) :
    review check_ea838167428b_31 e = .conflict ↔ conflictFacts check_ea838167428b_31 e :=
  conflict_iff check_ea838167428b_31 e
example : tests check_ea838167428b_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第四十二条（节选）　外地出租汽车不得在本市行政区域内以滞留候客方式运营。
直接禁止行为
-/
def check_ea838167428b_42 : Rule := ⟨.direct, "外地出租汽车", "", "在本市行政区域内以滞留候客方式运营"⟩
theorem rule_ea838167428b_42 (e : Evidence) :
    review check_ea838167428b_42 e = .conflict ↔ conflictFacts check_ea838167428b_42 e :=
  conflict_iff check_ea838167428b_42 e
example : tests check_ea838167428b_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
原文节选
第十一条（节选）　禁止将公路作为检验机动车制动性能的试车场地。
直接禁止行为
-/
def check_62b28c224f87_11 : Rule := ⟨.direct, "", "", "将公路作为检验机动车制动性能的试车场地"⟩
theorem rule_62b28c224f87_11 (e : Evidence) :
    review check_62b28c224f87_11 e = .conflict ↔ conflictFacts check_62b28c224f87_11 e :=
  conflict_iff check_62b28c224f87_11 e
example : tests check_62b28c224f87_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
原文节选
第十二条（节选）　超过公路桥梁和隧道限载、限高、限宽、限长标准的车辆，不得在公路上行驶。
直接禁止行为
-/
def check_62b28c224f87_12 : Rule := ⟨.direct, "超过公路桥梁和隧道限载、限高、限宽、限长标准的车辆，", "", "在公路上行驶"⟩
theorem rule_62b28c224f87_12 (e : Evidence) :
    review check_62b28c224f87_12 e = .conflict ↔ conflictFacts check_62b28c224f87_12 e :=
  conflict_iff check_62b28c224f87_12 e
example : tests check_62b28c224f87_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
原文节选
第十三条（节选）　机动车辆不得在路肩上行驶。
直接禁止行为
-/
def check_62b28c224f87_13 : Rule := ⟨.direct, "机动车辆", "", "在路肩上行驶"⟩
theorem rule_62b28c224f87_13 (e : Evidence) :
    review check_62b28c224f87_13 e = .conflict ↔ conflictFacts check_62b28c224f87_13 e :=
  conflict_iff check_62b28c224f87_13 e
example : tests check_62b28c224f87_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
原文节选
第十六条（节选）　不得利用公路行道树、护栏、隔离栅、护网及其他公路设施设置广告、招牌及其他类似设施。
直接禁止行为
-/
def check_62b28c224f87_16 : Rule := ⟨.direct, "", "", "利用公路行道树、护栏、隔离栅、护网及其他公路设施设置广告、招牌及其他类似设施"⟩
theorem rule_62b28c224f87_16 (e : Evidence) :
    review check_62b28c224f87_16 e = .conflict ↔ conflictFacts check_62b28c224f87_16 e :=
  conflict_iff check_62b28c224f87_16 e
example : tests check_62b28c224f87_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
原文节选
第十八条（节选）　禁止在公路上设置各种非交通标志、标识。
直接禁止行为
-/
def check_62b28c224f87_18 : Rule := ⟨.direct, "", "", "在公路上设置各种非交通标志、标识"⟩
theorem rule_62b28c224f87_18 (e : Evidence) :
    review check_62b28c224f87_18 e = .conflict ↔ conflictFacts check_62b28c224f87_18 e :=
  conflict_iff check_62b28c224f87_18 e
example : tests check_62b28c224f87_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文节选
第八条（节选）　提倡文明养犬，养犬不得损害他人的合法权益。
直接禁止行为
-/
def check_7856588b0f28_8 : Rule := ⟨.direct, "提倡文明养犬，养犬", "", "损害他人的合法权益"⟩
theorem rule_7856588b0f28_8 (e : Evidence) :
    review check_7856588b0f28_8 e = .conflict ↔ conflictFacts check_7856588b0f28_8 e :=
  conflict_iff check_7856588b0f28_8 e
example : tests check_7856588b0f28_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文节选
第二十一条（节选）　任何人不得骚扰、虐待、无故伤害犬只。
直接禁止行为
-/
def check_7856588b0f28_21 : Rule := ⟨.direct, "任何人", "", "骚扰、虐待、无故伤害犬只"⟩
theorem rule_7856588b0f28_21 (e : Evidence) :
    review check_7856588b0f28_21 e = .conflict ↔ conflictFacts check_7856588b0f28_21 e :=
  conflict_iff check_7856588b0f28_21 e
example : tests check_7856588b0f28_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文节选
第二十七条（节选）　禁止将患有狂犬病的犬只以及被其咬伤、咬死的畜禽剥皮、出售。
直接禁止行为
-/
def check_7856588b0f28_27 : Rule := ⟨.direct, "", "", "将患有狂犬病的犬只以及被其咬伤、咬死的畜禽剥皮、出售"⟩
theorem rule_7856588b0f28_27 (e : Evidence) :
    review check_7856588b0f28_27 e = .conflict ↔ conflictFacts check_7856588b0f28_27 e :=
  conflict_iff check_7856588b0f28_27 e
example : tests check_7856588b0f28_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文节选
第二十九条（节选）　禁止在住宅小区、商住楼内设立犬只养殖、交易、培训等经营场所。
直接禁止行为
-/
def check_7856588b0f28_29 : Rule := ⟨.direct, "", "", "在住宅小区、商住楼内设立犬只养殖、交易、培训等经营场所"⟩
theorem rule_7856588b0f28_29 (e : Evidence) :
    review check_7856588b0f28_29 e = .conflict ↔ conflictFacts check_7856588b0f28_29 e :=
  conflict_iff check_7856588b0f28_29 e
example : tests check_7856588b0f28_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971
原文节选
第二十二条（节选）　市场经营者不得擅自终止市场的经营活动或者改变市场用途、业态。
擅自行为限制
-/
def check_6b0c94a089c5_22 : Rule := ⟨.unilateral, "市场经营者", "擅自", "终止市场的经营活动或者改变市场用途、业态"⟩
theorem rule_6b0c94a089c5_22 (e : Evidence) :
    review check_6b0c94a089c5_22 e = .conflict ↔ conflictFacts check_6b0c94a089c5_22 e :=
  conflict_iff check_6b0c94a089c5_22 e
example : tests check_6b0c94a089c5_22 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第十五条（节选）　禁止任何单位或者个人向江河、湖泊、运河、渠道、水库及其最高水位线以下的滩地和岸坡以及法律、法规规定的其他地点倾倒、堆放、贮存固体废物。
直接禁止行为
-/
def check_121b064c85d5_15 : Rule := ⟨.direct, "", "", "任何单位或者个人向江河、湖泊、运河、渠道、水库及其最高水位线以下的滩地和岸坡以及法律、法规规定的其他地点倾倒、堆放、贮存固体废物"⟩
theorem rule_121b064c85d5_15 (e : Evidence) :
    review check_121b064c85d5_15 e = .conflict ↔ conflictFacts check_121b064c85d5_15 e :=
  conflict_iff check_121b064c85d5_15 e
example : tests check_121b064c85d5_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第二十九条（节选）　开发建设活动不得破坏传统格局、整体风貌、历史文脉和各类历史文化资源。
直接禁止行为
-/
def check_569a40208a01_29 : Rule := ⟨.direct, "开发建设活动", "", "破坏传统格局、整体风貌、历史文脉和各类历史文化资源"⟩
theorem rule_569a40208a01_29 (e : Evidence) :
    review check_569a40208a01_29 e = .conflict ↔ conflictFacts check_569a40208a01_29 e :=
  conflict_iff check_569a40208a01_29 e
example : tests check_569a40208a01_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文节选
第三十条（节选）　禁止任何单位和个人侵害南京大屠杀死难者、幸存者的姓名、肖像、名誉等合法权益。
直接禁止行为
-/
def check_b818cb4a569f_30 : Rule := ⟨.direct, "", "", "任何单位和个人侵害南京大屠杀死难者、幸存者的姓名、肖像、名誉等合法权益"⟩
theorem rule_b818cb4a569f_30 (e : Evidence) :
    review check_b818cb4a569f_30 e = .conflict ↔ conflictFacts check_b818cb4a569f_30 e :=
  conflict_iff check_b818cb4a569f_30 e
example : tests check_b818cb4a569f_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第五十二条（节选）　写字楼楼体外侧和高层楼宇楼顶不得擅自设置门头店招、标识标志。
擅自行为限制
-/
def check_d8a6dd6de064_52 : Rule := ⟨.unilateral, "写字楼楼体外侧和高层楼宇楼顶", "擅自", "设置门头店招、标识标志"⟩
theorem rule_d8a6dd6de064_52 (e : Evidence) :
    review check_d8a6dd6de064_52 e = .conflict ↔ conflictFacts check_d8a6dd6de064_52 e :=
  conflict_iff check_d8a6dd6de064_52 e
example : tests check_d8a6dd6de064_52 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第六十三条（节选）　行政处罚权相对集中后，原机关不得再行使同一行政处罚权；
直接禁止行为
-/
def check_d8a6dd6de064_63 : Rule := ⟨.direct, "行政处罚权相对集中后，原机关", "", "再行使同一行政处罚权"⟩
theorem rule_d8a6dd6de064_63 (e : Evidence) :
    review check_d8a6dd6de064_63 e = .conflict ↔ conflictFacts check_d8a6dd6de064_63 e :=
  conflict_iff check_d8a6dd6de064_63 e
example : tests check_d8a6dd6de064_63 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第二十九条（节选）　永久性绿地不得占用或者改变其用途。
直接禁止行为
-/
def check_6b6011b9f5ed_29 : Rule := ⟨.direct, "永久性绿地", "", "占用或者改变其用途"⟩
theorem rule_6b6011b9f5ed_29 (e : Evidence) :
    review check_6b6011b9f5ed_29 e = .conflict ↔ conflictFacts check_6b6011b9f5ed_29 e :=
  conflict_iff check_6b6011b9f5ed_29 e
example : tests check_6b6011b9f5ed_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456
原文节选
第十一条（节选）　城市道路设施维修养护单位维修道路工程，占用范围不得超出指定的安全岛间的路面及路牙外侧一点五米宽路面。
直接禁止行为
-/
def check_bb4c8abab332_11 : Rule := ⟨.direct, "城市道路设施维修养护单位维修道路工程，占用范围", "", "超出指定的安全岛间的路面及路牙外侧一点五米宽路面"⟩
theorem rule_bb4c8abab332_11 (e : Evidence) :
    review check_bb4c8abab332_11 e = .conflict ↔ conflictFacts check_bb4c8abab332_11 e :=
  conflict_iff check_bb4c8abab332_11 e
example : tests check_bb4c8abab332_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第四十五条（节选）　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目。
直接禁止行为
-/
def check_7be9f2a3a457_45 : Rule := ⟨.direct, "", "", "在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目"⟩
theorem rule_7be9f2a3a457_45 (e : Evidence) :
    review check_7be9f2a3a457_45 e = .conflict ↔ conflictFacts check_7be9f2a3a457_45 e :=
  conflict_iff check_7be9f2a3a457_45 e
example : tests check_7be9f2a3a457_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第四十九条（节选）　禁止在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质。
直接禁止行为
-/
def check_7be9f2a3a457_49 : Rule := ⟨.direct, "", "", "在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质"⟩
theorem rule_7be9f2a3a457_49 (e : Evidence) :
    review check_7be9f2a3a457_49 e = .conflict ↔ conflictFacts check_7be9f2a3a457_49 e :=
  conflict_iff check_7be9f2a3a457_49 e
example : tests check_7be9f2a3a457_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第十五条（节选）　禁止建设危害公共安全、污染环境、破坏景观、妨碍游览的项目和设施。
直接禁止行为
-/
def check_76c6519fcf02_15 : Rule := ⟨.direct, "", "", "建设危害公共安全、污染环境、破坏景观、妨碍游览的项目和设施"⟩
theorem rule_76c6519fcf02_15 (e : Evidence) :
    review check_76c6519fcf02_15 e = .conflict ↔ conflictFacts check_76c6519fcf02_15 e :=
  conflict_iff check_76c6519fcf02_15 e
example : tests check_76c6519fcf02_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb
原文节选
第二十五条（节选）　家政服务机构、消费者不得要求家政服务人员进行超出分类体检要求的项目检查；
直接禁止行为
-/
def check_592ed8f3fb06_25 : Rule := ⟨.direct, "家政服务机构、消费者", "", "要求家政服务人员进行超出分类体检要求的项目检查"⟩
theorem rule_592ed8f3fb06_25 (e : Evidence) :
    review check_592ed8f3fb06_25 e = .conflict ↔ conflictFacts check_592ed8f3fb06_25 e :=
  conflict_iff check_592ed8f3fb06_25 e
example : tests check_592ed8f3fb06_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c
原文节选
第十九条（节选）　禁止采取欺骗等手段取得技术合同认定登记证明。
直接禁止行为
-/
def check_6746d94ace10_19 : Rule := ⟨.direct, "", "", "采取欺骗等手段取得技术合同认定登记证明"⟩
theorem rule_6746d94ace10_19 (e : Evidence) :
    review check_6746d94ace10_19 e = .conflict ↔ conflictFacts check_6746d94ace10_19 e :=
  conflict_iff check_6746d94ace10_19 e
example : tests check_6746d94ace10_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22
原文节选
第十条（节选）　主任督学、副主任督学由市、区人民政府和江北新区管理机构任免，不得兼任同级教育行政主管部门的领导职务；
直接禁止行为
-/
def check_b2eec7f81bf0_10 : Rule := ⟨.direct, "主任督学、副主任督学由市、区人民政府和江北新区管理机构任免，", "", "兼任同级教育行政主管部门的领导职务"⟩
theorem rule_b2eec7f81bf0_10 (e : Evidence) :
    review check_b2eec7f81bf0_10 e = .conflict ↔ conflictFacts check_b2eec7f81bf0_10 e :=
  conflict_iff check_b2eec7f81bf0_10 e
example : tests check_b2eec7f81bf0_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第三十三条（节选）　任何经营场所不得向未成年人出售烟酒以及含酒精的饮品。
直接禁止行为
-/
def check_5e2eff7eb2ce_33 : Rule := ⟨.direct, "任何经营场所", "", "向未成年人出售烟酒以及含酒精的饮品"⟩
theorem rule_5e2eff7eb2ce_33 (e : Evidence) :
    review check_5e2eff7eb2ce_33 e = .conflict ↔ conflictFacts check_5e2eff7eb2ce_33 e :=
  conflict_iff check_5e2eff7eb2ce_33 e
example : tests check_5e2eff7eb2ce_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文节选
第三十一条（节选）　既有民用建筑节能改造不得影响建筑结构安全和建筑使用功能。
直接禁止行为
-/
def check_4ac63fd6c002_31 : Rule := ⟨.direct, "既有民用建筑节能改造", "", "影响建筑结构安全和建筑使用功能"⟩
theorem rule_4ac63fd6c002_31 (e : Evidence) :
    review check_4ac63fd6c002_31 e = .conflict ↔ conflictFacts check_4ac63fd6c002_31 e :=
  conflict_iff check_4ac63fd6c002_31 e
example : tests check_4ac63fd6c002_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文节选
第二十八条（节选）　水库利用不得缩小集水面积。
直接禁止行为
-/
def check_92795730f937_28 : Rule := ⟨.direct, "水库利用", "", "缩小集水面积"⟩
theorem rule_92795730f937_28 (e : Evidence) :
    review check_92795730f937_28 e = .conflict ↔ conflictFacts check_92795730f937_28 e :=
  conflict_iff check_92795730f937_28 e
example : tests check_92795730f937_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第二十三条（节选）　禁止采用倾倒、直接填埋的方式处置。
直接禁止行为
-/
def check_ef787242ea2c_23 : Rule := ⟨.direct, "", "", "采用倾倒、直接填埋的方式处置"⟩
theorem rule_ef787242ea2c_23 (e : Evidence) :
    review check_ef787242ea2c_23 e = .conflict ↔ conflictFacts check_ef787242ea2c_23 e :=
  conflict_iff check_ef787242ea2c_23 e
example : tests check_ef787242ea2c_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文节选
第十八条（节选）　相关行政主管部门能够通过信息共享获取的流动人口信息，不得重复采集。
直接禁止行为
-/
def check_7554387f4172_18 : Rule := ⟨.direct, "相关行政主管部门能够通过信息共享获取的流动人口信息，", "", "重复采集"⟩
theorem rule_7554387f4172_18 (e : Evidence) :
    review check_7554387f4172_18 e = .conflict ↔ conflictFacts check_7554387f4172_18 e :=
  conflict_iff check_7554387f4172_18 e
example : tests check_7554387f4172_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文节选
第二十七条（节选）　为流动人口提供相关服务和便利，不得无故推诿、拖延。
直接禁止行为
-/
def check_7554387f4172_27 : Rule := ⟨.direct, "为流动人口提供相关服务和便利，", "", "无故推诿、拖延"⟩
theorem rule_7554387f4172_27 (e : Evidence) :
    review check_7554387f4172_27 e = .conflict ↔ conflictFacts check_7554387f4172_27 e :=
  conflict_iff check_7554387f4172_27 e
example : tests check_7554387f4172_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第四十七条（节选）　人员密集场所的门窗不得设置影响逃生和灭火救援的障碍物。
直接禁止行为
-/
def check_46663b52e1c9_47 : Rule := ⟨.direct, "人员密集场所的门窗", "", "设置影响逃生和灭火救援的障碍物"⟩
theorem rule_46663b52e1c9_47 (e : Evidence) :
    review check_46663b52e1c9_47 e = .conflict ↔ conflictFacts check_46663b52e1c9_47 e :=
  conflict_iff check_46663b52e1c9_47 e
example : tests check_46663b52e1c9_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第五十二条（节选）　保证联网设施和传输网络正常使用，不得擅自拆除或者停用。
擅自行为限制
-/
def check_46663b52e1c9_52 : Rule := ⟨.unilateral, "保证联网设施和传输网络正常使用，", "擅自", "拆除或者停用"⟩
theorem rule_46663b52e1c9_52 (e : Evidence) :
    review check_46663b52e1c9_52 e = .conflict ↔ conflictFacts check_46663b52e1c9_52 e :=
  conflict_iff check_46663b52e1c9_52 e
example : tests check_46663b52e1c9_52 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1
原文节选
第十五条（节选）　禁止在长江流域开放水域养殖、投放外来物种或者其他非本地物种种质资源。
直接禁止行为
-/
def check_1e05d82c6c55_15 : Rule := ⟨.direct, "", "", "在长江流域开放水域养殖、投放外来物种或者其他非本地物种种质资源"⟩
theorem rule_1e05d82c6c55_15 (e : Evidence) :
    review check_1e05d82c6c55_15 e = .conflict ↔ conflictFacts check_1e05d82c6c55_15 e :=
  conflict_iff check_1e05d82c6c55_15 e
example : tests check_1e05d82c6c55_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第二十八条（节选）　饮用水水源保护区内湿地的利用，不得影响饮用水水源地功能的发挥。
直接禁止行为
-/
def check_917950f65257_28 : Rule := ⟨.direct, "饮用水水源保护区内湿地的利用，", "", "影响饮用水水源地功能的发挥"⟩
theorem rule_917950f65257_28 (e : Evidence) :
    review check_917950f65257_28 e = .conflict ↔ conflictFacts check_917950f65257_28 e :=
  conflict_iff check_917950f65257_28 e
example : tests check_917950f65257_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文节选
第二十四条（节选）　禁止销售无安全保护装置的燃气灶、燃气热水器等燃气燃烧器具。
直接禁止行为
-/
def check_13a148e8e314_24 : Rule := ⟨.direct, "", "", "销售无安全保护装置的燃气灶、燃气热水器等燃气燃烧器具"⟩
theorem rule_13a148e8e314_24 (e : Evidence) :
    review check_13a148e8e314_24 e = .conflict ↔ conflictFacts check_13a148e8e314_24 e :=
  conflict_iff check_13a148e8e314_24 e
example : tests check_13a148e8e314_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16da78a04d7
原文节选
第十九条（节选）　献血者不得提供本人及其亲属的虚假信息。
直接禁止行为
-/
def check_64ce80d6b047_19 : Rule := ⟨.direct, "献血者", "", "提供本人及其亲属的虚假信息"⟩
theorem rule_64ce80d6b047_19 (e : Evidence) :
    review check_64ce80d6b047_19 e = .conflict ↔ conflictFacts check_64ce80d6b047_19 e :=
  conflict_iff check_64ce80d6b047_19 e
example : tests check_64ce80d6b047_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市玄武湖景区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac
原文节选
第十一条（节选）　禁止在玄武湖公园新建、扩建宾馆、饭店、培训中心、疗养院以及其他与景区资源保护无关的建筑和设施。
直接禁止行为
-/
def check_9cf3b30dee67_11 : Rule := ⟨.direct, "", "", "在玄武湖公园新建、扩建宾馆、饭店、培训中心、疗养院以及其他与景区资源保护无关的建筑和设施"⟩
theorem rule_9cf3b30dee67_11 (e : Evidence) :
    review check_9cf3b30dee67_11 e = .conflict ↔ conflictFacts check_9cf3b30dee67_11 e :=
  conflict_iff check_9cf3b30dee67_11 e
example : tests check_9cf3b30dee67_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市玄武湖景区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac
原文节选
第十五条（节选）　禁止任何单位和个人侵占、出让或者变相出让景区土地等资源。
直接禁止行为
-/
def check_9cf3b30dee67_15 : Rule := ⟨.direct, "", "", "任何单位和个人侵占、出让或者变相出让景区土地等资源"⟩
theorem rule_9cf3b30dee67_15 (e : Evidence) :
    review check_9cf3b30dee67_15 e = .conflict ↔ conflictFacts check_9cf3b30dee67_15 e :=
  conflict_iff check_9cf3b30dee67_15 e
example : tests check_9cf3b30dee67_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市玄武湖景区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac
原文节选
第二十条（节选）　禁止向玄武湖水体排放污水。
直接禁止行为
-/
def check_9cf3b30dee67_20 : Rule := ⟨.direct, "", "", "向玄武湖水体排放污水"⟩
theorem rule_9cf3b30dee67_20 (e : Evidence) :
    review check_9cf3b30dee67_20 e = .conflict ↔ conflictFacts check_9cf3b30dee67_20 e :=
  conflict_iff check_9cf3b30dee67_20 e
example : tests check_9cf3b30dee67_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第二十一条（节选）　宾馆、洗浴等服务性企业不得主动向消费者提供一次性消费品。
直接禁止行为
-/
def check_ed9d801dc2e4_21 : Rule := ⟨.direct, "宾馆、洗浴等服务性企业", "", "主动向消费者提供一次性消费品"⟩
theorem rule_ed9d801dc2e4_21 (e : Evidence) :
    review check_ed9d801dc2e4_21 e = .conflict ↔ conflictFacts check_ed9d801dc2e4_21 e :=
  conflict_iff check_ed9d801dc2e4_21 e
example : tests check_ed9d801dc2e4_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第四十二条（节选）　不得对失信主体以外的第三人实施社会信用惩戒措施。
直接禁止行为
-/
def check_515e0fb155dc_42 : Rule := ⟨.direct, "", "", "对失信主体以外的第三人实施社会信用惩戒措施"⟩
theorem rule_515e0fb155dc_42 (e : Evidence) :
    review check_515e0fb155dc_42 e = .conflict ↔ conflictFacts check_515e0fb155dc_42 e :=
  conflict_iff check_515e0fb155dc_42 e
example : tests check_515e0fb155dc_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第四十七条（节选）　管理服务对象不得将本行业行政监管信用评价情况作为自身整体信用评定结果用于广告宣传等活动。
直接禁止行为
-/
def check_515e0fb155dc_47 : Rule := ⟨.direct, "管理服务对象", "", "将本行业行政监管信用评价情况作为自身整体信用评定结果用于广告宣传等活动"⟩
theorem rule_515e0fb155dc_47 (e : Evidence) :
    review check_515e0fb155dc_47 e = .conflict ↔ conflictFacts check_515e0fb155dc_47 e :=
  conflict_iff check_515e0fb155dc_47 e
example : tests check_515e0fb155dc_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第六十七条（节选）　禁止危害国家安全、损害社会公共利益、危害人体健康、违背科研诚信和科技伦理的科学技术研究开发和应用活动。
直接禁止行为
-/
def check_3287e27298cb_67 : Rule := ⟨.direct, "", "", "危害国家安全、损害社会公共利益、危害人体健康、违背科研诚信和科技伦理的科学技术研究开发和应用活动"⟩
theorem rule_3287e27298cb_67 (e : Evidence) :
    review check_3287e27298cb_67 e = .conflict ↔ conflictFacts check_3287e27298cb_67 e :=
  conflict_iff check_3287e27298cb_67 e
example : tests check_3287e27298cb_67 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第六十八条（节选）　禁止泄露国家、企业、其他组织和个人科学技术秘密。
直接禁止行为
-/
def check_3287e27298cb_68 : Rule := ⟨.direct, "", "", "泄露国家、企业、其他组织和个人科学技术秘密"⟩
theorem rule_3287e27298cb_68 (e : Evidence) :
    review check_3287e27298cb_68 e = .conflict ↔ conflictFacts check_3287e27298cb_68 e :=
  conflict_iff check_3287e27298cb_68 e
example : tests check_3287e27298cb_68 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第三十条（节选）　新建、改建、扩建道路交付使用后五年内、大型翻建道路竣工后三年内不得挖掘敷设管线。
直接禁止行为
-/
def check_6713cf1183f8_30 : Rule := ⟨.direct, "新建、改建、扩建道路交付使用后五年内、大型翻建道路竣工后三年内", "", "挖掘敷设管线"⟩
theorem rule_6713cf1183f8_30 (e : Evidence) :
    review check_6713cf1183f8_30 e = .conflict ↔ conflictFacts check_6713cf1183f8_30 e :=
  conflict_iff check_6713cf1183f8_30 e
example : tests check_6713cf1183f8_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文节选
第十九条（节选）　已栽种的树木、花卉，不得擅自砍伐、迁移。
擅自行为限制
-/
def check_24d951f38b16_19 : Rule := ⟨.unilateral, "已栽种的树木、花卉，", "擅自", "砍伐、迁移"⟩
theorem rule_24d951f38b16_19 (e : Evidence) :
    review check_24d951f38b16_19 e = .conflict ↔ conflictFacts check_24d951f38b16_19 e :=
  conflict_iff check_24d951f38b16_19 e
example : tests check_24d951f38b16_19 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第二十条（节选）　禁止以支付报酬等形式让他人替代记分。
直接禁止行为
-/
def check_e3b6f3942ad4_20 : Rule := ⟨.direct, "", "", "以支付报酬等形式让他人替代记分"⟩
theorem rule_e3b6f3942ad4_20 (e : Evidence) :
    review check_e3b6f3942ad4_20 e = .conflict ↔ conflictFacts check_e3b6f3942ad4_20 e :=
  conflict_iff check_e3b6f3942ad4_20 e
example : tests check_e3b6f3942ad4_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第二十五条（节选）　禁止改装或者改动电动自行车的电动机、限速装置、脚踏骑行设备。
直接禁止行为
-/
def check_e3b6f3942ad4_25 : Rule := ⟨.direct, "", "", "改装或者改动电动自行车的电动机、限速装置、脚踏骑行设备"⟩
theorem rule_e3b6f3942ad4_25 (e : Evidence) :
    review check_e3b6f3942ad4_25 e = .conflict ↔ conflictFacts check_e3b6f3942ad4_25 e :=
  conflict_iff check_e3b6f3942ad4_25 e
example : tests check_e3b6f3942ad4_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市防洪堤保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff294906465
原文节选
第十三条（节选）　禁止破坏、侵占、损毁防洪堤及其附属设施。
直接禁止行为
-/
def check_4a06e3ccb353_13 : Rule := ⟨.direct, "", "", "破坏、侵占、损毁防洪堤及其附属设施"⟩
theorem rule_4a06e3ccb353_13 (e : Evidence) :
    review check_4a06e3ccb353_13 e = .conflict ↔ conflictFacts check_4a06e3ccb353_13 e :=
  conflict_iff check_4a06e3ccb353_13 e
example : tests check_4a06e3ccb353_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市防洪堤保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff294906465
原文节选
第二十二条（节选）　禁止在河道内设置水牮、丁坝等危及堤防安全的建筑物和设施。
直接禁止行为
-/
def check_4a06e3ccb353_22 : Rule := ⟨.direct, "", "", "在河道内设置水牮、丁坝等危及堤防安全的建筑物和设施"⟩
theorem rule_4a06e3ccb353_22 (e : Evidence) :
    review check_4a06e3ccb353_22 e = .conflict ↔ conflictFacts check_4a06e3ccb353_22 e :=
  conflict_iff check_4a06e3ccb353_22 e
example : tests check_4a06e3ccb353_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市防洪堤保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff294906465
原文节选
第二十四条（节选）　严禁非管理人员操作涵、闸和机泵。
直接禁止行为
-/
def check_4a06e3ccb353_24 : Rule := ⟨.direct, "", "", "非管理人员操作涵、闸和机泵"⟩
theorem rule_4a06e3ccb353_24 (e : Evidence) :
    review check_4a06e3ccb353_24 e = .conflict ↔ conflictFacts check_4a06e3ccb353_24 e :=
  conflict_iff check_4a06e3ccb353_24 e
example : tests check_4a06e3ccb353_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文节选
第十四条（节选）　院前医疗急救不得采取个人承包、变相承包等形式运营。
直接禁止行为
-/
def check_fffddb5d76b9_14 : Rule := ⟨.direct, "院前医疗急救", "", "采取个人承包、变相承包等形式运营"⟩
theorem rule_fffddb5d76b9_14 (e : Evidence) :
    review check_fffddb5d76b9_14 e = .conflict ↔ conflictFacts check_fffddb5d76b9_14 e :=
  conflict_iff check_fffddb5d76b9_14 e
example : tests check_fffddb5d76b9_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文节选
第三十五条（节选）　市急救中心、急救网络医院、相关医疗机构和急救人员依法开展院前医疗急救活动受法律保护，任何单位和个人不得干扰、阻碍其正常工作。
直接禁止行为
-/
def check_fffddb5d76b9_35 : Rule := ⟨.direct, "市急救中心、急救网络医院、相关医疗机构和急救人员依法开展院前医疗急救活动受法律保护，任何单位和个人", "", "干扰、阻碍其正常工作"⟩
theorem rule_fffddb5d76b9_35 (e : Evidence) :
    review check_fffddb5d76b9_35 e = .conflict ↔ conflictFacts check_fffddb5d76b9_35 e :=
  conflict_iff check_fffddb5d76b9_35 e
example : tests check_fffddb5d76b9_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
