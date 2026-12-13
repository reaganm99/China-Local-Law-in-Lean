import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《洛阳市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328
原文节选
第十六条（节选）　在公园和广场从事服务性经营活动，应当符合公园和广场规划，并遵守下列规定：（一）手续完备、证照齐全；（二）挂牌上岗，明示收费项目、监督举报电话；（三）生产经营食品计量准确，贮存、运输、装卸食品的容器、用具设备卫生清洁；（四）明码标价，诚信经营，不得围追兜售和欺诈游客；（五）物品摆放整齐，不占用道路，不损害绿化植物和设施；（六）符合安全规范。
逐项履行和适用性核对
-/
def check_9884e0b93c7b_16 : Rule :=
  ⟨"在公园和广场从事服务性经营活动，应当符合公园和广场规划，并遵守下列规定：", .joint, "手续完备、证照齐全", "挂牌上岗，明示收费项目、监督举报电话", ["生产经营食品计量准确，贮存、运输、装卸食品的容器、用具设备卫生清洁",
   "明码标价，诚信经营，不得围追兜售和欺诈游客",
   "物品摆放整齐，不占用道路，不损害绿化植物和设施",
   "符合安全规范"]⟩
theorem rule_9884e0b93c7b_16 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_9884e0b93c7b_16 s xs = hit check_9884e0b93c7b_16.mode ↔
      s = .yes ∧ xs.length = count check_9884e0b93c7b_16 ∧ witness check_9884e0b93c7b_16.mode ∈ xs :=
  hit_iff check_9884e0b93c7b_16 s xs
example : tests check_9884e0b93c7b_16 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《洛阳市社会团体登记管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846bc6805d7
原文节选
第十四条（节选）　社会团体接受年度检查时，应提交下列材料：（一）机构和人员的变动情况；（二）上一年度工作报告和本年度工作计划；（三）上一年度财务决算；（四）《社会团体年度检查报告书》；（五）《社会团体法人登记证书》副本；（六）其他需要报送的材料。
逐项履行和适用性核对
-/
def check_9c37f08165b3_14 : Rule :=
  ⟨"社会团体接受年度检查时，应提交下列材料：", .joint, "机构和人员的变动情况", "上一年度工作报告和本年度工作计划", ["上一年度财务决算",
   "《社会团体年度检查报告书》",
   "《社会团体法人登记证书》副本",
   "其他需要报送的材料"]⟩
theorem rule_9c37f08165b3_14 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_9c37f08165b3_14 s xs = hit check_9c37f08165b3_14.mode ↔
      s = .yes ∧ xs.length = count check_9c37f08165b3_14 ∧ witness check_9c37f08165b3_14.mode ∈ xs :=
  hit_iff check_9c37f08165b3_14 s xs
example : tests check_9c37f08165b3_14 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
