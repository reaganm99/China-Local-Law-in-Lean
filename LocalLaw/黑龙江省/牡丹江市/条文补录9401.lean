import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第四十三条（节选）　常务委员会通过并经黑龙江省人民代表大会常务委员会批准的地方性法规、地方性法规解释，通过的其他决议、决定，人事任免事项，关于市人民代表大会代表选举、补选、辞职、罢免等事项，按照有关规定予以公布。
按明文援引核对办理
-/
def check_10f051256158_43 : Rule :=
  ⟨"常务委员会通过并经黑龙江省人民代表大会常务委员会批准的地方性法规、地方性法规解释，通过的其他决议、决定，人事任免事项，关于市人民代表大会代表选举、补选、辞职、罢免等事项，", "按照", "有关规定", "予以公布", .direct⟩
theorem rule_10f051256158_43 (e : Evidence) :
    review check_10f051256158_43 e = success check_10f051256158_43.mode ↔
    e.scope check_10f051256158_43.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_10f051256158_43.authority = .yes ∧ e.version check_10f051256158_43.authority = .yes ∧
    route check_10f051256158_43 e = .yes ∧ e.performed check_10f051256158_43.act = .yes ∧
    e.conformity check_10f051256158_43.authority check_10f051256158_43.act = .yes :=
  success_iff check_10f051256158_43 e
example : tests check_10f051256158_43 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第四十一条（节选）　本市国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_4644d65bf309_41 : Rule :=
  ⟨"本市国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_4644d65bf309_41 (e : Evidence) :
    review check_4644d65bf309_41 e = success check_4644d65bf309_41.mode ↔
    e.scope check_4644d65bf309_41.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4644d65bf309_41.authority = .yes ∧ e.version check_4644d65bf309_41.authority = .yes ∧
    route check_4644d65bf309_41 e = .yes ∧ e.performed check_4644d65bf309_41.act = .yes ∧
    e.conformity check_4644d65bf309_41.authority check_4644d65bf309_41.act = .yes :=
  success_iff check_4644d65bf309_41 e
example : tests check_4644d65bf309_41 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第四十二条（节选）　市人民代表大会选举市人民代表大会常务委员会主任、副主任、秘书长、委员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长，依照《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律规定执行。
按明文援引核对办理
-/
def check_4644d65bf309_42 : Rule :=
  ⟨"市人民代表大会选举市人民代表大会常务委员会主任、副主任、秘书长、委员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长，", "依照", "《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律规定", "执行", .direct⟩
theorem rule_4644d65bf309_42 (e : Evidence) :
    review check_4644d65bf309_42 e = success check_4644d65bf309_42.mode ↔
    e.scope check_4644d65bf309_42.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4644d65bf309_42.authority = .yes ∧ e.version check_4644d65bf309_42.authority = .yes ∧
    route check_4644d65bf309_42 e = .yes ∧ e.performed check_4644d65bf309_42.act = .yes ∧
    e.conformity check_4644d65bf309_42.authority check_4644d65bf309_42.act = .yes :=
  success_iff check_4644d65bf309_42 e
example : tests check_4644d65bf309_42 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
