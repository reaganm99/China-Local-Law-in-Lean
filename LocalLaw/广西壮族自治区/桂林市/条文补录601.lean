import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《桂林市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814820aac43a6e
原文节选
第二十六条（节选）　犬只患狂犬病或者疑似患狂犬病死亡的，应当及时向动物疫病预防控制机构报告，并在动物卫生监督机构监督下按照规定进行无害化处理。
条件下的两项义务
-/
def check_01e2342ef382_26 : Branch := ⟨.dd, "犬只患狂犬病或者疑似患狂犬病死亡的", "", "及时向动物疫病预防控制机构报告", "在动物卫生监督机构监督下按照规定进行无害化处理"⟩
theorem rule_01e2342ef382_26 (e) :
    evaluate check_01e2342ef382_26 e = .opposed ↔ Violated check_01e2342ef382_26 e :=
  conflict_iff _ _
example : tests check_01e2342ef382_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文节选
第二十四条（节选）　在建（构）筑物以及建筑用地地界线范围内设置招牌的，应当整洁、美观，不得改变或者影响建筑物立面的风貌。
条件下的义务与禁止
-/
def check_ce749d8b58c7_24 : Branch := ⟨.db, "在建（构）筑物以及建筑用地地界线范围内设置招牌的", "", "整洁、美观", "改变或者影响建筑物立面的风貌"⟩
theorem rule_ce749d8b58c7_24 (e) :
    evaluate check_ce749d8b58c7_24 e = .opposed ↔ Violated check_ce749d8b58c7_24 e :=
  conflict_iff _ _
example : tests check_ce749d8b58c7_24 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文节选
第二十五条（节选）　任何单位和个人不得在树木、地面、电线杆、建（构）筑物或者其他设施上任意发布广告，不得擅自在城市道路、公共场所等区域散发宣传材料或者悬挂条幅、张贴标语等。
两项禁止
-/
def check_ce749d8b58c7_25 : Branch := ⟨.bb, "", "任何单位和个人", "在树木、地面、电线杆、建（构）筑物或者其他设施上任意发布广告", "擅自在城市道路、公共场所等区域散发宣传材料或者悬挂条幅、张贴标语等"⟩
theorem rule_ce749d8b58c7_25 (e) :
    evaluate check_ce749d8b58c7_25 e = .opposed ↔ Violated check_ce749d8b58c7_25 e :=
  conflict_iff _ _
example : tests check_ce749d8b58c7_25 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《桂林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c
原文节选
第二十五条（节选）　市政、交通、电力、通信等建设工程项目影响城市绿化的，建设单位应当在设计、施工前，会同城市绿化行政主管部门或者管理养护责任人确定保护措施。
分句条件义务
-/
def check_745aa61d92a0_25 : Branch := ⟨.d, "市政、交通、电力、通信等建设工程项目影响城市绿化的", "建设单位", "在设计、施工前，会同城市绿化行政主管部门或者管理养护责任人确定保护措施", ""⟩
theorem rule_745aa61d92a0_25 (e) :
    evaluate check_745aa61d92a0_25 e = .opposed ↔ Violated check_745aa61d92a0_25 e :=
  conflict_iff _ _
example : tests check_745aa61d92a0_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《桂林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c
原文节选
第三十二条（节选）　造成损失的，应当承担赔偿责任。
分句条件义务
-/
def check_745aa61d92a0_32 : Branch := ⟨.d, "造成损失的", "", "承担赔偿责任", ""⟩
theorem rule_745aa61d92a0_32 (e) :
    evaluate check_745aa61d92a0_32 e = .opposed ↔ Violated check_745aa61d92a0_32 e :=
  conflict_iff _ _
example : tests check_745aa61d92a0_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《桂林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c
原文节选
第三十四条（节选）　造成损失的，应当承担赔偿责任。
分句条件义务
-/
def check_745aa61d92a0_34 : Branch := ⟨.d, "造成损失的", "", "承担赔偿责任", ""⟩
theorem rule_745aa61d92a0_34 (e) :
    evaluate check_745aa61d92a0_34 e = .opposed ↔ Violated check_745aa61d92a0_34 e :=
  conflict_iff _ _
example : tests check_745aa61d92a0_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《桂林市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f01e0f77e6cf6
原文节选
第八条（节选）　不能按期办结的，应当向申请人说明理由，并向政务服务监督管理部门报送阶段性工作情况。
条件下的两项义务
-/
def check_52a04dfa5f88_8 : Branch := ⟨.dd, "不能按期办结的", "", "向申请人说明理由", "向政务服务监督管理部门报送阶段性工作情况"⟩
theorem rule_52a04dfa5f88_8 (e) :
    evaluate check_52a04dfa5f88_8 e = .opposed ↔ Violated check_52a04dfa5f88_8 e :=
  conflict_iff _ _
example : tests check_52a04dfa5f88_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《桂林市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f01e0f77e6cf6
原文节选
第九条（节选）　申请人提交的申请材料齐全且符合法定形式的，政务服务部门应当当场受理，并出具受理通知书。
条件下的两项义务
-/
def check_52a04dfa5f88_9 : Branch := ⟨.dd, "申请人提交的申请材料齐全且符合法定形式的", "政务服务部门", "当场受理", "出具受理通知书"⟩
theorem rule_52a04dfa5f88_9 (e) :
    evaluate check_52a04dfa5f88_9 e = .opposed ↔ Violated check_52a04dfa5f88_9 e :=
  conflict_iff _ _
example : tests check_52a04dfa5f88_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《桂林市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f01e0f77e6cf6
原文节选
第十一条（节选）　政务服务部门应当按照法律、法规、规章的规定在承诺办结时限内办结或者予以答复，不得以人员调整或者不足、缺乏授权、系统升级或者无法使用等为由迟延办理或者拒绝受理。
义务与禁止
-/
def check_52a04dfa5f88_11 : Branch := ⟨.db, "", "政务服务部门", "按照法律、法规、规章的规定在承诺办结时限内办结或者予以答复", "以人员调整或者不足、缺乏授权、系统升级或者无法使用等为由迟延办理或者拒绝受理"⟩
theorem rule_52a04dfa5f88_11 (e) :
    evaluate check_52a04dfa5f88_11 e = .opposed ↔ Violated check_52a04dfa5f88_11 e :=
  conflict_iff _ _
example : tests check_52a04dfa5f88_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《桂林市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f01e0f77e6cf6
原文节选
第十五条（节选）　申请人有正当事由办理紧急事项的，政务服务部门应当通过工作日延时服务、周末节假日错时服务等方式第一时间办理，并最大限度压缩办理时间。
条件下的两项义务
-/
def check_52a04dfa5f88_15 : Branch := ⟨.dd, "申请人有正当事由办理紧急事项的", "政务服务部门", "通过工作日延时服务、周末节假日错时服务等方式第一时间办理", "最大限度压缩办理时间"⟩
theorem rule_52a04dfa5f88_15 (e) :
    evaluate check_52a04dfa5f88_15 e = .opposed ↔ Violated check_52a04dfa5f88_15 e :=
  conflict_iff _ _
example : tests check_52a04dfa5f88_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文节选
第十五条（节选）　依法取得业务经营许可的旅行社在网络交易平台经营业务的，应当以显著方式真实完整地公布旅行社名称、法定代表人、许可证编号、经营范围、经营地址、联系方式、旅游产品等信息，公布全国旅游投诉渠道。
分句条件义务
-/
def check_21f5f5333ce7_15 : Branch := ⟨.d, "依法取得业务经营许可的旅行社在网络交易平台经营业务的", "", "以显著方式真实完整地公布旅行社名称、法定代表人、许可证编号、经营范围、经营地址、联系方式、旅游产品等信息，公布全国旅游投诉渠道", ""⟩
theorem rule_21f5f5333ce7_15 (e) :
    evaluate check_21f5f5333ce7_15 e = .opposed ↔ Violated check_21f5f5333ce7_15 e :=
  conflict_iff _ _
example : tests check_21f5f5333ce7_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《桂林市漓江风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172faaffc241d6b
原文节选
第十三条（节选）　在漓江风景名胜区内进行建设活动的，建设单位、施工单位应当制定污染防治和水土保持方案，并采取有效措施保护周围景物、水体、林草植被、野生动物资源、地形地貌、名胜古迹、地质遗迹。
条件下的两项义务
-/
def check_fdd725fcc9f1_13 : Branch := ⟨.dd, "在漓江风景名胜区内进行建设活动的", "建设单位、施工单位", "制定污染防治和水土保持方案", "采取有效措施保护周围景物、水体、林草植被、野生动物资源、地形地貌、名胜古迹、地质遗迹"⟩
theorem rule_fdd725fcc9f1_13 (e) :
    evaluate check_fdd725fcc9f1_13 e = .opposed ↔ Violated check_fdd725fcc9f1_13 e :=
  conflict_iff _ _
example : tests check_fdd725fcc9f1_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《桂林市灵渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017df0ee84ab2cfe
原文节选
第二十五条（节选）　未经依法批准，不得采伐水源涵养林、水土保持林、护岸林、风景林和珍贵林木。
分句条件禁止
-/
def check_7d08e748f54f_25 : Branch := ⟨.b, "未经依法批准", "", "采伐水源涵养林、水土保持林、护岸林、风景林和珍贵林木", ""⟩
theorem rule_7d08e748f54f_25 (e) :
    evaluate check_7d08e748f54f_25 e = .opposed ↔ Violated check_7d08e748f54f_25 e :=
  conflict_iff _ _
example : tests check_7d08e748f54f_25 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文节选
第十七条（节选）　破坏严重或者在规定期限内未完成治理的，应当依法拆除或者逐步搬迁。
分句条件义务
-/
def check_3054a57c1cae_17 : Branch := ⟨.d, "破坏严重或者在规定期限内未完成治理的", "", "依法拆除或者逐步搬迁", ""⟩
theorem rule_3054a57c1cae_17 (e) :
    evaluate check_3054a57c1cae_17 e = .opposed ↔ Violated check_3054a57c1cae_17 e :=
  conflict_iff _ _
example : tests check_3054a57c1cae_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文节选
第二十五条（节选）　经认定为文物的，应当予以登记公布，并根据石刻的价值申报相应级别的文物保护单位。
条件下的两项义务
-/
def check_3054a57c1cae_25 : Branch := ⟨.dd, "经认定为文物的", "", "予以登记公布", "根据石刻的价值申报相应级别的文物保护单位"⟩
theorem rule_3054a57c1cae_25 (e) :
    evaluate check_3054a57c1cae_25 e = .opposed ↔ Violated check_3054a57c1cae_25 e :=
  conflict_iff _ _
example : tests check_3054a57c1cae_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《桂林市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade63ace70ed1
原文节选
第十二条（节选）　不听劝阻的，应当及时报告公安机关、应急管理部门。
分句条件义务
-/
def check_a10ba7c18188_12 : Branch := ⟨.d, "不听劝阻的", "", "及时报告公安机关、应急管理部门", ""⟩
theorem rule_a10ba7c18188_12 (e) :
    evaluate check_a10ba7c18188_12 e = .opposed ↔ Violated check_a10ba7c18188_12 e :=
  conflict_iff _ _
example : tests check_a10ba7c18188_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《桂林市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade63ace70ed1
原文节选
第十四条（节选）　不听劝阻的，应当及时向公安机关报告。
分句条件义务
-/
def check_a10ba7c18188_14 : Branch := ⟨.d, "不听劝阻的", "", "及时向公安机关报告", ""⟩
theorem rule_a10ba7c18188_14 (e) :
    evaluate check_a10ba7c18188_14 e = .opposed ↔ Violated check_a10ba7c18188_14 e :=
  conflict_iff _ _
example : tests check_a10ba7c18188_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
