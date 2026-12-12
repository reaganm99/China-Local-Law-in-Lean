import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第三十一条（节选）　公园内的经营者应当在指定的地点按照经营范围依法经营，遵守公园的管理制度，不得擅自扩大经营面积、搭建经营设施。
先义务后禁止分句核对
-/
def check_22daefde6d10_31 : Rule :=
  ⟨⟨"公园内的经营者", .must, "在指定的地点按照经营范围依法经营，遵守公园的管理制度"⟩, ⟨"公园内的经营者", .mustNot, "擅自扩大经营面积、搭建经营设施"⟩⟩
theorem rule_22daefde6d10_31 (e : Evidence) :
    review check_22daefde6d10_31 e = (.satisfied, .satisfied) ↔
      (e.applies true check_22daefde6d10_31.first = .yes ∧ e.happened true check_22daefde6d10_31.first = desired .must) ∧
      (e.applies false check_22daefde6d10_31.second = .yes ∧ e.happened false check_22daefde6d10_31.second = desired .mustNot) :=
  both_iff check_22daefde6d10_31 e
example : tests check_22daefde6d10_31 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第八条（节选）　养犬人应当依法养犬、文明养犬，不得损害他人的合法权益。
先义务后禁止分句核对
-/
def check_8d9d6755b5dc_8 : Rule :=
  ⟨⟨"养犬人", .must, "依法养犬、文明养犬"⟩, ⟨"养犬人", .mustNot, "损害他人的合法权益"⟩⟩
theorem rule_8d9d6755b5dc_8 (e : Evidence) :
    review check_8d9d6755b5dc_8 e = (.satisfied, .satisfied) ↔
      (e.applies true check_8d9d6755b5dc_8.first = .yes ∧ e.happened true check_8d9d6755b5dc_8.first = desired .must) ∧
      (e.applies false check_8d9d6755b5dc_8.second = .yes ∧ e.happened false check_8d9d6755b5dc_8.second = desired .mustNot) :=
  both_iff check_8d9d6755b5dc_8 e
example : tests check_8d9d6755b5dc_8 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《太原市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017824111b7d3c37
原文节选
第二十五条（节选）　供水、用水单位应当向城市节约用水主管部门填报年、季、月度供水和用水统计报表。供水单位应当依据注册水表将纳入考核的各用户的用水量按月报送城市节约用水主管部门。
两项义务分句核对
-/
def check_eb9b05a7743c_25 : Rule :=
  ⟨⟨"供水、用水单位", .must, "向城市节约用水主管部门填报年、季、月度供水和用水统计报表"⟩, ⟨"供水单位", .must, "依据注册水表将纳入考核的各用户的用水量按月报送城市节约用水主管部门"⟩⟩
theorem rule_eb9b05a7743c_25 (e : Evidence) :
    review check_eb9b05a7743c_25 e = (.satisfied, .satisfied) ↔
      (e.applies true check_eb9b05a7743c_25.first = .yes ∧ e.happened true check_eb9b05a7743c_25.first = desired .must) ∧
      (e.applies false check_eb9b05a7743c_25.second = .yes ∧ e.happened false check_eb9b05a7743c_25.second = desired .must) :=
  both_iff check_eb9b05a7743c_25 e
example : tests check_eb9b05a7743c_25 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《太原市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871ea872ff8
原文节选
第四条（节选）　机关、团体、企事业单位和公民应当支持见义勇为行为,尊重和保护见义勇为人员。国家工作人员应当以身作则,见义勇为。
两项义务分句核对
-/
def check_86a89776543f_4 : Rule :=
  ⟨⟨"机关、团体、企事业单位和公民", .must, "支持见义勇为行为,尊重和保护见义勇为人员"⟩, ⟨"国家工作人员", .must, "以身作则,见义勇为"⟩⟩
theorem rule_86a89776543f_4 (e : Evidence) :
    review check_86a89776543f_4 e = (.satisfied, .satisfied) ↔
      (e.applies true check_86a89776543f_4.first = .yes ∧ e.happened true check_86a89776543f_4.first = desired .must) ∧
      (e.applies false check_86a89776543f_4.second = .yes ∧ e.happened false check_86a89776543f_4.second = desired .must) :=
  both_iff check_86a89776543f_4 e
example : tests check_86a89776543f_4 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文节选
第二十二条（节选）　园林绿化、林业管理单位应当建设处置设施，对产生的枝条、树叶、枯树等垃圾进行资源化利用，不得混入生活垃圾投放。
先义务后禁止分句核对
-/
def check_785c70d9d9af_22 : Rule :=
  ⟨⟨"园林绿化、林业管理单位", .must, "建设处置设施，对产生的枝条、树叶、枯树等垃圾进行资源化利用"⟩, ⟨"园林绿化、林业管理单位", .mustNot, "混入生活垃圾投放"⟩⟩
theorem rule_785c70d9d9af_22 (e : Evidence) :
    review check_785c70d9d9af_22 e = (.satisfied, .satisfied) ↔
      (e.applies true check_785c70d9d9af_22.first = .yes ∧ e.happened true check_785c70d9d9af_22.first = desired .must) ∧
      (e.applies false check_785c70d9d9af_22.second = .yes ∧ e.happened false check_785c70d9d9af_22.second = desired .mustNot) :=
  both_iff check_785c70d9d9af_22 e
example : tests check_785c70d9d9af_22 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
