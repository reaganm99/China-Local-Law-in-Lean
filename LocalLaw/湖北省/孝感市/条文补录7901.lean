import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《孝感市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59
原文节选
第二十二条（节选）　在农村公路及其附属设施、农村公路用地范围内，禁止下列行为：（一）搭建棚屋、摆摊设点；（二）堆放物品、倾倒垃圾、设置障碍、挖沟引水、打场晒粮、种植作物、放养牲畜、采石、取土、填土、采空作业、焚烧物品；（三）损坏或者擅自移动、涂改、遮挡农村公路附属设施；（四）利用农村公路边沟排放污物或者进行其他损坏、污染农村公路和影响农村公路畅通的行为；（五）利用农村公路桥梁进行牵拉、吊装等危及农村公路桥梁安全的施工作业；（六）将农村公路作为检验车辆制动性能的试车场地；（七）铁轮车、履带车和其他可能损害农村公路路面的机具在农村公路上行驶。
逐项禁止与行为发生核对
-/
def check_755d4a1cd18f_22 : Rule :=
  ⟨"在农村公路及其附属设施、农村公路用地范围内，禁止下列行为：", .ban, "搭建棚屋、摆摊设点", "堆放物品、倾倒垃圾、设置障碍、挖沟引水、打场晒粮、种植作物、放养牲畜、采石、取土、填土、采空作业、焚烧物品", ["损坏或者擅自移动、涂改、遮挡农村公路附属设施",
   "利用农村公路边沟排放污物或者进行其他损坏、污染农村公路和影响农村公路畅通的行为",
   "利用农村公路桥梁进行牵拉、吊装等危及农村公路桥梁安全的施工作业",
   "将农村公路作为检验车辆制动性能的试车场地",
   "铁轮车、履带车和其他可能损害农村公路路面的机具在农村公路上行驶"]⟩
theorem rule_755d4a1cd18f_22 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_755d4a1cd18f_22 s xs = hit check_755d4a1cd18f_22.mode ↔
      s = .yes ∧ xs.length = count check_755d4a1cd18f_22 ∧ witness check_755d4a1cd18f_22.mode ∈ xs :=
  hit_iff check_755d4a1cd18f_22 s xs
example : tests check_755d4a1cd18f_22 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第三十七条（节选）　申请规划条件核实，应当提交由具备相应资质的测绘单位出具的规划条件核实测量成果报告，并具备下列条件：（一）主体及配套工程建设完成；（二）建筑物外墙装修完毕，地面达到硬化要求；（三）用地范围内应当拆除的建筑物、构筑物及其他设施拆除完毕。
逐项履行和适用性核对
-/
def check_1e8de67a4b4a_37 : Rule :=
  ⟨"申请规划条件核实，应当提交由具备相应资质的测绘单位出具的规划条件核实测量成果报告，并具备下列条件：", .joint, "主体及配套工程建设完成", "建筑物外墙装修完毕，地面达到硬化要求", ["用地范围内应当拆除的建筑物、构筑物及其他设施拆除完毕"]⟩
theorem rule_1e8de67a4b4a_37 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1e8de67a4b4a_37 s xs = hit check_1e8de67a4b4a_37.mode ↔
      s = .yes ∧ xs.length = count check_1e8de67a4b4a_37 ∧ witness check_1e8de67a4b4a_37.mode ∈ xs :=
  hit_iff check_1e8de67a4b4a_37 s xs
example : tests check_1e8de67a4b4a_37 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《孝感市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d037022c75d8e
原文节选
第六条（节选）　使用电动自行车从事快递、外卖等经营活动的企业，应当对本单位所属的电动自行车驾驶人以及用于本单位业务经营的电动自行车进行管理，并执行下列规定：（一）对驾驶人进行安全知识教育；（二）督促驾驶人使用符合国家标准的电动自行车及其充电器、蓄电池、电动机等零部件；（三）督促驾驶人规范停放电动自行车和进行安全充电。
逐项履行和适用性核对
-/
def check_7637e0731276_6 : Rule :=
  ⟨"使用电动自行车从事快递、外卖等经营活动的企业，应当对本单位所属的电动自行车驾驶人以及用于本单位业务经营的电动自行车进行管理，并执行下列规定：", .joint, "对驾驶人进行安全知识教育", "督促驾驶人使用符合国家标准的电动自行车及其充电器、蓄电池、电动机等零部件", ["督促驾驶人规范停放电动自行车和进行安全充电"]⟩
theorem rule_7637e0731276_6 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_7637e0731276_6 s xs = hit check_7637e0731276_6.mode ↔
      s = .yes ∧ xs.length = count check_7637e0731276_6 ∧ witness check_7637e0731276_6.mode ∈ xs :=
  hit_iff check_7637e0731276_6 s xs
example : tests check_7637e0731276_6 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
