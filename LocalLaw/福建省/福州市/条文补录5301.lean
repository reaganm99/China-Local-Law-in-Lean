import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《福州市人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807e70949c9
原文节选
第九条（节选）　代表建议、批评和意见可以在市人民代表大会会议期间向大会提出，也可以在市人民代表大会闭会期间向市人大常委会提出。
两条可选路径核对
-/
def check_a35e949f4005_9 : Rule := ⟨"代表建议、批评和意见", "在市人民代表大会会议期间向大会提出", "在市人民代表大会闭会期间向市人大常委会提出"⟩
theorem rule_a35e949f4005_9 (e : Evidence) (choice : Selection) :
    review check_a35e949f4005_9 e choice = .available ↔ fitsOption check_a35e949f4005_9 e choice :=
  review_iff check_a35e949f4005_9 e choice
example : tests check_a35e949f4005_9 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《福州市保障台湾同胞投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c3b34663
原文节选
第六条（节选）　台湾同胞投资者可以在福州市举办台湾产品展览或在福州市举办的各种展览中设立台湾产品展位，也可以举办台湾产品展销和寄售活动。
两条可选路径核对
-/
def check_5c8eb3e0c3f6_6 : Rule := ⟨"台湾同胞投资者", "在福州市举办台湾产品展览或在福州市举办的各种展览中设立台湾产品展位", "举办台湾产品展销和寄售活动"⟩
theorem rule_5c8eb3e0c3f6_6 (e : Evidence) (choice : Selection) :
    review check_5c8eb3e0c3f6_6 e choice = .available ↔ fitsOption check_5c8eb3e0c3f6_6 e choice :=
  review_iff check_5c8eb3e0c3f6_6 e choice
example : tests check_5c8eb3e0c3f6_6 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
