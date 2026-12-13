import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《宁波市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f093e4f68
原文节选
第二十三条（节选）　调解活动中发生下列事由之一的，应当终止调解：（一）一方当事人拒绝或者放弃调解的；（二）人民调解委员会认为无法达成协议的；（三）发生特定的事由使调解不能进行的；（四）依法可以终止调解的其他情形。
择一事由和适用性核对
-/
def check_059b6c9e0ed7_23 : Rule :=
  ⟨"调解活动中发生下列事由之一的，应当终止调解：", .trigger, "一方当事人拒绝或者放弃调解的", "人民调解委员会认为无法达成协议的", ["发生特定的事由使调解不能进行的",
   "依法可以终止调解的其他情形"]⟩
theorem rule_059b6c9e0ed7_23 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_059b6c9e0ed7_23 s xs = hit check_059b6c9e0ed7_23.mode ↔
      s = .yes ∧ xs.length = count check_059b6c9e0ed7_23 ∧ witness check_059b6c9e0ed7_23.mode ∈ xs :=
  hit_iff check_059b6c9e0ed7_23 s xs
example : tests check_059b6c9e0ed7_23 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第六十六条（节选）　建设单位、物业服务企业或者业主委员会利用物业共用部位、共用设施设备从事经营活动的，应当按照规定开设专用账户，专户存取，单独核算，并遵守下列规定：（一）业主大会成立前，建设单位、前期物业服务企业从事经营活动的，应当将经营内容、经营方式、经营成本、专用账户信息以及经营协议等报送所在地的区（县、市）物业主管部门备案；（二）业主大会成立后，建设单位、物业服务企业从事经营活动的，应当经业主大会决定，并与业主委员会订立委托经营协议；（三）业主委员会从事经营活动的，应当经业主大会决定，建立健全财务管理制度，接管建设单位、物业服务企业物业共用部位、共用设施设备经营专用账户结余资金，向业主公开经营协议。
逐项履行和适用性核对
-/
def check_b4d71d310d83_66 : Rule :=
  ⟨"建设单位、物业服务企业或者业主委员会利用物业共用部位、共用设施设备从事经营活动的，应当按照规定开设专用账户，专户存取，单独核算，并遵守下列规定：", .joint, "业主大会成立前，建设单位、前期物业服务企业从事经营活动的，应当将经营内容、经营方式、经营成本、专用账户信息以及经营协议等报送所在地的区（县、市）物业主管部门备案", "业主大会成立后，建设单位、物业服务企业从事经营活动的，应当经业主大会决定，并与业主委员会订立委托经营协议", ["业主委员会从事经营活动的，应当经业主大会决定，建立健全财务管理制度，接管建设单位、物业服务企业物业共用部位、共用设施设备经营专用账户结余资金，向业主公开经营协议"]⟩
theorem rule_b4d71d310d83_66 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b4d71d310d83_66 s xs = hit check_b4d71d310d83_66.mode ↔
      s = .yes ∧ xs.length = count check_b4d71d310d83_66 ∧ witness check_b4d71d310d83_66.mode ∈ xs :=
  hit_iff check_b4d71d310d83_66 s xs
example : tests check_b4d71d310d83_66 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第二十一条（节选）　被征地房屋符合下列条件之一的，按照相关权属来源文件记载并结合现状调查结果认定其合法建筑面积：（一）已依法办理不动产权属登记；（二）已依法取得建房批准文件；（三）已依法取得房屋所有权、建设用地使用权来源文件；（四）根据法律、法规等规定取得相关权属证明。
择一事由和适用性核对
-/
def check_1c9aab94460e_21 : Rule :=
  ⟨"被征地房屋符合下列条件之一的，按照相关权属来源文件记载并结合现状调查结果认定其合法建筑面积：", .trigger, "已依法办理不动产权属登记", "已依法取得建房批准文件", ["已依法取得房屋所有权、建设用地使用权来源文件",
   "根据法律、法规等规定取得相关权属证明"]⟩
theorem rule_1c9aab94460e_21 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1c9aab94460e_21 s xs = hit check_1c9aab94460e_21.mode ↔
      s = .yes ∧ xs.length = count check_1c9aab94460e_21 ∧ witness check_1c9aab94460e_21.mode ∈ xs :=
  hit_iff check_1c9aab94460e_21 s xs
example : tests check_1c9aab94460e_21 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第二十三条（节选）　在同一征收土地范围内，有下列情形之一的，应当合并计户：（一）同一被补偿人有多处住宅用房；（二）同一家庭人员中被补偿人本人、配偶及其未成年子女分别有住宅用房；（三）市、区（县、市）人民政府规定的其他情形。
择一事由和适用性核对
-/
def check_1c9aab94460e_23 : Rule :=
  ⟨"在同一征收土地范围内，有下列情形之一的，应当合并计户：", .trigger, "同一被补偿人有多处住宅用房", "同一家庭人员中被补偿人本人、配偶及其未成年子女分别有住宅用房", ["市、区（县、市）人民政府规定的其他情形"]⟩
theorem rule_1c9aab94460e_23 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1c9aab94460e_23 s xs = hit check_1c9aab94460e_23.mode ↔
      s = .yes ∧ xs.length = count check_1c9aab94460e_23 ∧ witness check_1c9aab94460e_23.mode ∈ xs :=
  hit_iff check_1c9aab94460e_23 s xs
example : tests check_1c9aab94460e_23 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第二十八条（节选）　市政燃气设施确需拆除、迁移以及其他形式改动的，应当经燃气主管部门批准，并符合下列条件：（一）符合燃气专项规划；（二）有保障安全施工的设计方案和实施方案；（三）有保障用户安全正常用气和安全恢复供气的措施；（四）法律、法规规定的其他条件。
逐项履行和适用性核对
-/
def check_96e9ff15fea7_28 : Rule :=
  ⟨"市政燃气设施确需拆除、迁移以及其他形式改动的，应当经燃气主管部门批准，并符合下列条件：", .joint, "符合燃气专项规划", "有保障安全施工的设计方案和实施方案", ["有保障用户安全正常用气和安全恢复供气的措施",
   "法律、法规规定的其他条件"]⟩
theorem rule_96e9ff15fea7_28 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_96e9ff15fea7_28 s xs = hit check_96e9ff15fea7_28.mode ↔
      s = .yes ∧ xs.length = count check_96e9ff15fea7_28 ∧ witness check_96e9ff15fea7_28.mode ∈ xs :=
  hit_iff check_96e9ff15fea7_28 s xs
example : tests check_96e9ff15fea7_28 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《宁波市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685acbc6f50f56
原文节选
第三十三条（节选）　科普组织享有下列权利：（一）依法自主开展科普活动；（二）承担国家机关、人民团体、企业事业单位、社会组织和个人委托的科普活动项目；（三）从科普服务活动中获得合法收益；（四）获得荣誉、奖励和相关知识产权；（五）对科普工作提出批评、意见或者建议；（六）法律、法规规定的其他权利。
逐项权利行使核对
-/
def check_60c958db5407_33 : Rule :=
  ⟨"科普组织享有下列权利：", .right, "依法自主开展科普活动", "承担国家机关、人民团体、企业事业单位、社会组织和个人委托的科普活动项目", ["从科普服务活动中获得合法收益",
   "获得荣誉、奖励和相关知识产权",
   "对科普工作提出批评、意见或者建议",
   "法律、法规规定的其他权利"]⟩
theorem rule_60c958db5407_33 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_60c958db5407_33 s xs = hit check_60c958db5407_33.mode ↔
      s = .yes ∧ xs.length = count check_60c958db5407_33 ∧ witness check_60c958db5407_33.mode ∈ xs :=
  hit_iff check_60c958db5407_33 s xs
example : tests check_60c958db5407_33 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

end LocalLaw.Supplement
