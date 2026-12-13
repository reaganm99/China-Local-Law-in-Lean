import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《湖南省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01851a4ff0fa165c
原文节选
第十一条（节选）　常务委员会根据省人民检察院检察长的建议，决定撤换下级人民检察院检察长、副检察长、检察委员会委员。
所据情况和办理记录
-/
def check_6b30b4b9e108_11 : Rule :=
  ⟨"常务委员会", .circumstance, "根据省人民检察院检察长的建议", "决定撤换下级人民检察院检察长、副检察长、检察委员会委员"⟩
theorem rule_6b30b4b9e108_11 (e : Evidence) :
    review check_6b30b4b9e108_11 e = .recorded ↔ e.scope check_6b30b4b9e108_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6b30b4b9e108_11 e = .yes ∧ e.record check_6b30b4b9e108_11.action = .yes ∧
      e.follows check_6b30b4b9e108_11.basis check_6b30b4b9e108_11.action = .yes :=
  recorded_iff check_6b30b4b9e108_11 e
example : tests check_6b30b4b9e108_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410ef4a97
原文节选
第二十九条（节选）　常务委员会任命、决定任命的国家工作人员，依照《湖南省实施宪法宣誓制度办法》进行宪法宣誓。
明示办理依据和办理记录
-/
def check_6c4c3da238b9_29 : Rule :=
  ⟨"常务委员会任命、决定任命的国家工作人员，", .standard, "依照《湖南省实施宪法宣誓制度办法》", "进行宪法宣誓"⟩
theorem rule_6c4c3da238b9_29 (e : Evidence) :
    review check_6c4c3da238b9_29 e = .recorded ↔ e.scope check_6c4c3da238b9_29.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6c4c3da238b9_29 e = .yes ∧ e.record check_6c4c3da238b9_29.action = .yes ∧
      e.follows check_6c4c3da238b9_29.basis check_6c4c3da238b9_29.action = .yes :=
  recorded_iff check_6c4c3da238b9_29 e
example : tests check_6c4c3da238b9_29 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f26411343ad9
原文节选
第十三条（节选）　省农业机械管理部门根据农业机械使用者的投诉情况和农业生产的实际需要，对在用的特定种类农业机械产品的适用性、安全性、可靠性和售后服务状况，定期组织调查，并公布调查结果。
所据情况和办理记录
-/
def check_45a90e957fdf_13 : Rule :=
  ⟨"省农业机械管理部门", .circumstance, "根据农业机械使用者的投诉情况和农业生产的实际需要", "对在用的特定种类农业机械产品的适用性、安全性、可靠性和售后服务状况，定期组织调查，并公布调查结果"⟩
theorem rule_45a90e957fdf_13 (e : Evidence) :
    review check_45a90e957fdf_13 e = .recorded ↔ e.scope check_45a90e957fdf_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_45a90e957fdf_13 e = .yes ∧ e.record check_45a90e957fdf_13.action = .yes ∧
      e.follows check_45a90e957fdf_13.basis check_45a90e957fdf_13.action = .yes :=
  recorded_iff check_45a90e957fdf_13 e
example : tests check_45a90e957fdf_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第三十七条（节选）　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行统一审议，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_fc8a9b27dd84_37 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行统一审议，提出地方性法规解释草案表决稿"⟩
theorem rule_fc8a9b27dd84_37 (e : Evidence) :
    review check_fc8a9b27dd84_37 e = .recorded ↔ e.scope check_fc8a9b27dd84_37.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_fc8a9b27dd84_37 e = .yes ∧ e.record check_fc8a9b27dd84_37.action = .yes ∧
      e.follows check_fc8a9b27dd84_37.basis check_fc8a9b27dd84_37.action = .yes :=
  recorded_iff check_fc8a9b27dd84_37 e
example : tests check_fc8a9b27dd84_37 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875ee6c33d0
原文节选
第二条（节选）　村民委员会的成员按照《湖南省村民委员会选举办法》选举产生。
明示办理依据和办理记录
-/
def check_6e5d76538edc_2 : Rule :=
  ⟨"村民委员会的成员", .standard, "按照《湖南省村民委员会选举办法》", "选举产生"⟩
theorem rule_6e5d76538edc_2 (e : Evidence) :
    review check_6e5d76538edc_2 e = .recorded ↔ e.scope check_6e5d76538edc_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6e5d76538edc_2 e = .yes ∧ e.record check_6e5d76538edc_2.action = .yes ∧
      e.follows check_6e5d76538edc_2.basis check_6e5d76538edc_2.action = .yes :=
  recorded_iff check_6e5d76538edc_2 e
example : tests check_6e5d76538edc_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018906a2f75b4585
原文节选
第三条（节选）　县级以上人民政府有关部门按照职责分工，负责本行政区域内水资源开发、利用、节约和保护的有关工作。
授权范围和办理记录
-/
def check_85db4955626b_3 : Rule :=
  ⟨"县级以上人民政府有关部门", .authorization, "按照职责分工", "负责本行政区域内水资源开发、利用、节约和保护的有关工作"⟩
theorem rule_85db4955626b_3 (e : Evidence) :
    review check_85db4955626b_3 e = .recorded ↔ e.scope check_85db4955626b_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_85db4955626b_3 e = .yes ∧ e.record check_85db4955626b_3.action = .yes ∧
      e.follows check_85db4955626b_3.basis check_85db4955626b_3.action = .yes :=
  recorded_iff check_85db4955626b_3 e
example : tests check_85db4955626b_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文节选
第四条（节选）　任期经济责任审计按照干部管理权限确定管辖范围。
授权范围和办理记录
-/
def check_eea4adf1c38c_4 : Rule :=
  ⟨"任期经济责任审计", .authorization, "按照干部管理权限", "确定管辖范围"⟩
theorem rule_eea4adf1c38c_4 (e : Evidence) :
    review check_eea4adf1c38c_4 e = .recorded ↔ e.scope check_eea4adf1c38c_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_eea4adf1c38c_4 e = .yes ∧ e.record check_eea4adf1c38c_4.action = .yes ∧
      e.follows check_eea4adf1c38c_4.basis check_eea4adf1c38c_4.action = .yes :=
  recorded_iff check_eea4adf1c38c_4 e
example : tests check_eea4adf1c38c_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文节选
第二条（节选）　崀山风景名胜区由新宁县境内的八角寨、天生桥、扶夷江、天一巷、辣椒峰、紫霞峒等景区组成，具体范围和界线按照国务院批准的风景名胜区总体规划确定。
明示办理依据和办理记录
-/
def check_a7a7aa1d3ac1_2 : Rule :=
  ⟨"崀山风景名胜区由新宁县境内的八角寨、天生桥、扶夷江、天一巷、辣椒峰、紫霞峒等景区组成，具体范围和界线", .standard, "按照国务院批准的风景名胜区总体规划", "确定"⟩
theorem rule_a7a7aa1d3ac1_2 (e : Evidence) :
    review check_a7a7aa1d3ac1_2 e = .recorded ↔ e.scope check_a7a7aa1d3ac1_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a7a7aa1d3ac1_2 e = .yes ∧ e.record check_a7a7aa1d3ac1_2.action = .yes ∧
      e.follows check_a7a7aa1d3ac1_2.basis check_a7a7aa1d3ac1_2.action = .yes :=
  recorded_iff check_a7a7aa1d3ac1_2 e
example : tests check_a7a7aa1d3ac1_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第四条（节选）　县级以上人民政府有关专业管理部门按照规定职责，对本专业勘察设计活动实施监督管理。
授权范围和办理记录
-/
def check_3a45e4edce13_4 : Rule :=
  ⟨"县级以上人民政府有关专业管理部门", .authorization, "按照规定职责", "对本专业勘察设计活动实施监督管理"⟩
theorem rule_3a45e4edce13_4 (e : Evidence) :
    review check_3a45e4edce13_4 e = .recorded ↔ e.scope check_3a45e4edce13_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3a45e4edce13_4 e = .yes ∧ e.record check_3a45e4edce13_4.action = .yes ∧
      e.follows check_3a45e4edce13_4.basis check_3a45e4edce13_4.action = .yes :=
  recorded_iff check_3a45e4edce13_4 e
example : tests check_3a45e4edce13_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省涉案物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc9ff5f15
原文节选
第二十三条（节选）　价格鉴证复核由原委托人提出申请，按照本条例规定的价格鉴证程序进行，并出具价格鉴证复核裁定结论书。
明示办理依据和办理记录
-/
def check_1e5077812212_23 : Rule :=
  ⟨"价格鉴证复核由原委托人提出申请，", .standard, "按照本条例规定的价格鉴证程序", "进行，并出具价格鉴证复核裁定结论书"⟩
theorem rule_1e5077812212_23 (e : Evidence) :
    review check_1e5077812212_23 e = .recorded ↔ e.scope check_1e5077812212_23.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1e5077812212_23 e = .yes ∧ e.record check_1e5077812212_23.action = .yes ∧
      e.follows check_1e5077812212_23.basis check_1e5077812212_23.action = .yes :=
  recorded_iff check_1e5077812212_23 e
example : tests check_1e5077812212_23 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc01de01c00b5
原文节选
第十八条（节选）　燃气价格的确定和调整，按照价格法律、法规规定的定价权限和程序办理。
明示办理依据和办理记录
-/
def check_f34796336f02_18 : Rule :=
  ⟨"燃气价格的确定和调整，", .standard, "按照价格法律、法规规定的定价权限和程序", "办理"⟩
theorem rule_f34796336f02_18 (e : Evidence) :
    review check_f34796336f02_18 e = .recorded ↔ e.scope check_f34796336f02_18.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f34796336f02_18 e = .yes ∧ e.record check_f34796336f02_18.action = .yes ∧
      e.follows check_f34796336f02_18.basis check_f34796336f02_18.action = .yes :=
  recorded_iff check_f34796336f02_18 e
example : tests check_f34796336f02_18 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文节选
第十三条（节选）　本条例第十条、第十一条、第十二条规定的补偿，按照设区的市、自治州人民政府规定的标准执行。
明示办理依据和办理记录
-/
def check_bde946273f03_13 : Rule :=
  ⟨"本条例第十条、第十一条、第十二条规定的补偿，", .standard, "按照设区的市、自治州人民政府规定的标准", "执行"⟩
theorem rule_bde946273f03_13 (e : Evidence) :
    review check_bde946273f03_13 e = .recorded ↔ e.scope check_bde946273f03_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_bde946273f03_13 e = .yes ∧ e.record check_bde946273f03_13.action = .yes ∧
      e.follows check_bde946273f03_13.basis check_bde946273f03_13.action = .yes :=
  recorded_iff check_bde946273f03_13 e
example : tests check_bde946273f03_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2db3b63c2954
原文节选
第三十七条（节选）　（三）绿色建筑利用浅层地热能供热制冷的，依据国家有关规定，享受水资源相关优惠政策。
明示办理依据和办理记录
-/
def check_373c4c22b665_37 : Rule :=
  ⟨"（三）绿色建筑利用浅层地热能供热制冷的，", .standard, "依据国家有关规定", "享受水资源相关优惠政策"⟩
theorem rule_373c4c22b665_37 (e : Evidence) :
    review check_373c4c22b665_37 e = .recorded ↔ e.scope check_373c4c22b665_37.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_373c4c22b665_37 e = .yes ∧ e.record check_373c4c22b665_37.action = .yes ∧
      e.follows check_373c4c22b665_37.basis check_373c4c22b665_37.action = .yes :=
  recorded_iff check_373c4c22b665_37 e
example : tests check_373c4c22b665_37 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
