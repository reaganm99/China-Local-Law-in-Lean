import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文节选
第三十四条（节选）　种子使用者因种子质量问题或者因种子的标签和使用说明标注的内容不真实遭受损失的，种子使用者可以向出售种子的经营者要求赔偿，也可以向种子生产者或者其他经营者要求赔偿。
两条可选路径核对
-/
def check_b2202d0dd9e2_34 : Rule := ⟨"种子使用者因种子质量问题或者因种子的标签和使用说明标注的内容不真实遭受损失的，种子使用者", "向出售种子的经营者要求赔偿", "向种子生产者或者其他经营者要求赔偿"⟩
theorem rule_b2202d0dd9e2_34 (e : Evidence) (choice : Selection) :
    review check_b2202d0dd9e2_34 e choice = .available ↔ fitsOption check_b2202d0dd9e2_34 e choice :=
  review_iff check_b2202d0dd9e2_34 e choice
example : tests check_b2202d0dd9e2_34 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第十九条（节选）　城镇可以按照街道办事处或者居民委员会管辖的范围划分选区，也可以根据情况按照行业和系统划分选区；
两条可选路径核对
-/
def check_e5d95655f0a8_19 : Rule := ⟨"城镇", "按照街道办事处或者居民委员会管辖的范围划分选区", "根据情况按照行业和系统划分选区"⟩
theorem rule_e5d95655f0a8_19 (e : Evidence) (choice : Selection) :
    review check_e5d95655f0a8_19 e choice = .available ↔ fitsOption check_e5d95655f0a8_19 e choice :=
  review_iff check_e5d95655f0a8_19 e choice
example : tests check_e5d95655f0a8_19 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文节选
第三十条（节选）　林木种苗使用者因林木种苗质量问题或者因种苗的标签和使用说明标注的内容不真实遭受损失的，林木种苗使用者可以向出售林木种苗的经营者要求赔偿，也可以向种苗生产者或者其他经营者要求赔偿。
两条可选路径核对
-/
def check_bf9b91065aed_30 : Rule := ⟨"林木种苗使用者因林木种苗质量问题或者因种苗的标签和使用说明标注的内容不真实遭受损失的，林木种苗使用者", "向出售林木种苗的经营者要求赔偿", "向种苗生产者或者其他经营者要求赔偿"⟩
theorem rule_bf9b91065aed_30 (e : Evidence) (choice : Selection) :
    review check_bf9b91065aed_30 e choice = .available ↔ fitsOption check_bf9b91065aed_30 e choice :=
  review_iff check_bf9b91065aed_30 e choice
example : tests check_bf9b91065aed_30 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
