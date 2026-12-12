import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第四十八条（节选）　自治州人民代表大会制定的自治条例、单行条例，自治州人民代表大会及其常务委员会制定的地方性法规，如果条文本身需要进一步明确具体含义或者因新的情况需要明确适用依据的，由常务委员会负责解释。
明示承办与办理环节
-/
def check_79f67560119f_48 : Rule :=
  ⟨"自治州人民代表大会制定的自治条例、单行条例，自治州人民代表大会及其常务委员会制定的地方性法规，如果条文本身需要进一步明确具体含义或者因新的情况需要明确适用依据的，", false, .standing, "常务委员会", .response, "负责解释"⟩
theorem rule_79f67560119f_48 (e : Evidence) :
    review check_79f67560119f_48 e = .matched ↔ confirmed check_79f67560119f_48 e :=
  matched_iff check_79f67560119f_48 e
example : tests check_79f67560119f_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第五十一条（节选）　城乡社区负责人违反本条例规定，不履行城乡社区治理职责的，由村(居)民会议予以纠正；
明示承办与办理环节
-/
def check_d296dc6e4d52_51 : Rule :=
  ⟨"城乡社区负责人违反本条例规定，不履行城乡社区治理职责的，", false, .meeting, "村(居)民会议", .response, "予以纠正"⟩
theorem rule_d296dc6e4d52_51 (e : Evidence) :
    review check_d296dc6e4d52_51 e = .matched ↔ confirmed check_d296dc6e4d52_51 e :=
  matched_iff check_d296dc6e4d52_51 e
example : tests check_d296dc6e4d52_51 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
