import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《大连市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119
原文节选
第二十一条（节选）　华侨不在国内的，征收人可以通过其在本市的亲属或者代理人协助通知，也可以通过邮寄送达方式通知。
两条可选路径核对
-/
def check_54ae7fbd9045_21 : Rule := ⟨"华侨不在国内的，征收人", "通过其在本市的亲属或者代理人协助通知", "通过邮寄送达方式通知"⟩
theorem rule_54ae7fbd9045_21 (e : Evidence) (choice : Selection) :
    review check_54ae7fbd9045_21 e choice = .available ↔ fitsOption check_54ae7fbd9045_21 e choice :=
  review_iff check_54ae7fbd9045_21 e choice
example : tests check_54ae7fbd9045_21 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《大连市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280301d544a4
原文节选
第十三条（节选）　教育督导机构根据需要可以与政府有关部门联合进行教育督导，也可以将相关事项委托社会教育中介评估机构进行。
两条可选路径核对
-/
def check_d7e5847b1a5c_13 : Rule := ⟨"教育督导机构根据需要", "与政府有关部门联合进行教育督导", "将相关事项委托社会教育中介评估机构进行"⟩
theorem rule_d7e5847b1a5c_13 (e : Evidence) (choice : Selection) :
    review check_d7e5847b1a5c_13 e choice = .available ↔ fitsOption check_d7e5847b1a5c_13 e choice :=
  review_iff check_d7e5847b1a5c_13 e choice
example : tests check_d7e5847b1a5c_13 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文节选
第十七条（节选）　海域的水面、水体、海床和底土，可以整体确定使用权，也可以分别确定使用权。
两条可选路径核对
-/
def check_b0d9c219fc9c_17 : Rule := ⟨"海域的水面、水体、海床和底土，", "整体确定使用权", "分别确定使用权"⟩
theorem rule_b0d9c219fc9c_17 (e : Evidence) (choice : Selection) :
    review check_b0d9c219fc9c_17 e choice = .available ↔ fitsOption check_b0d9c219fc9c_17 e choice :=
  review_iff check_b0d9c219fc9c_17 e choice
example : tests check_b0d9c219fc9c_17 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
