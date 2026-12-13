import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文节选
第三十三条（节选）　业主委员会成员在任职期间出现以下情形之一的，业主委员会应当决定中止其成员资格，在物业管理区域内显著位置公示，并提请下一次业主大会会议终止其成员资格：（一）本人、配偶以及直系亲属与物业服务人产生直接利益关系，在本物业服务企业中任职，或者存在向其销售商品、承揽业务等其他利害关系的；（二）利用其成员资格，索取或者收受开发建设单位、物业服务人或者有关单位、个人的财物、报酬，或者谋取可能妨碍公正履行职务的其他利益的；（三）无正当理由三次不参加业主委员会会议的；（四）在住宅区违法搭建，非法侵占业主共有部位、设施设备及场地，以及存在其他损害业主共同利益或者侵害其他业主合法权益行为的；（五）存在不适合继续担任业主委员会成员的其他情形的。
择一事由和适用性核对
-/
def check_a7d2d527fada_33 : Rule :=
  ⟨"业主委员会成员在任职期间出现以下情形之一的，业主委员会应当决定中止其成员资格，在物业管理区域内显著位置公示，并提请下一次业主大会会议终止其成员资格：", .trigger, "本人、配偶以及直系亲属与物业服务人产生直接利益关系，在本物业服务企业中任职，或者存在向其销售商品、承揽业务等其他利害关系的", "利用其成员资格，索取或者收受开发建设单位、物业服务人或者有关单位、个人的财物、报酬，或者谋取可能妨碍公正履行职务的其他利益的", ["无正当理由三次不参加业主委员会会议的",
   "在住宅区违法搭建，非法侵占业主共有部位、设施设备及场地，以及存在其他损害业主共同利益或者侵害其他业主合法权益行为的",
   "存在不适合继续担任业主委员会成员的其他情形的"]⟩
theorem rule_a7d2d527fada_33 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_a7d2d527fada_33 s xs = hit check_a7d2d527fada_33.mode ↔
      s = .yes ∧ xs.length = count check_a7d2d527fada_33 ∧ witness check_a7d2d527fada_33.mode ∈ xs :=
  hit_iff check_a7d2d527fada_33 s xs
example : tests check_a7d2d527fada_33 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文节选
第十八条（节选）　任何单位和个人不得有下列擅自占用城市道路和公共场所的行为：（一）摆摊设点、兜售、揽工，散发广告等；（二）搭建建筑物、构筑物或者其他设施，堆放物料或者种植农作物；（三）在道路路缘设置接坡，在人行道和公共场地设置地锁、水泥墩等；（四）吊挂、晾晒有碍市容的物品；（五）从事洗车、喷漆、维修等经营活动；（六）超出门店经营、作业或者展示、堆放物品。
逐项禁止与行为发生核对
-/
def check_55eb2ab81a46_18 : Rule :=
  ⟨"任何单位和个人不得有下列擅自占用城市道路和公共场所的行为：", .ban, "摆摊设点、兜售、揽工，散发广告等", "搭建建筑物、构筑物或者其他设施，堆放物料或者种植农作物", ["在道路路缘设置接坡，在人行道和公共场地设置地锁、水泥墩等",
   "吊挂、晾晒有碍市容的物品",
   "从事洗车、喷漆、维修等经营活动",
   "超出门店经营、作业或者展示、堆放物品"]⟩
theorem rule_55eb2ab81a46_18 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_55eb2ab81a46_18 s xs = hit check_55eb2ab81a46_18.mode ↔
      s = .yes ∧ xs.length = count check_55eb2ab81a46_18 ∧ witness check_55eb2ab81a46_18.mode ∈ xs :=
  hit_iff check_55eb2ab81a46_18 s xs
example : tests check_55eb2ab81a46_18 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

end LocalLaw.Supplement
