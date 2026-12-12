import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第四十八条（节选）　市人民代表大会及其常务委员会通过的地方性法规经自治区人民代表大会常务委员会批准后，由常务委员会发布公告予以公布，其文本以及草案的说明、审议结果的报告等，应当及时在《乌兰察布市人民代表大会常务委员会公报》和《乌兰察布日报》以及乌兰察布市人大网上以规范汉字、蒙古文两种文字全文刊载。
履行时间限定核对
-/
def check_0250b44c6cf1_48 : Rule :=
  ⟨"市人民代表大会及其常务委员会通过的地方性法规经自治区人民代表大会常务委员会批准后，由常务委员会发布公告予以公布，其文本以及草案的说明、审议结果的报告等，应当", "在《乌兰察布市人民代表大会常务委员会公报》和《乌兰察布日报》以及乌兰察布市人大网上以规范汉字、蒙古文两种文字全文刊载", .timely, none⟩
theorem rule_0250b44c6cf1_48 (e : Evidence) :
    review check_0250b44c6cf1_48 e = .met ↔ fulfilled check_0250b44c6cf1_48 e :=
  met_iff check_0250b44c6cf1_48 e
example : tests check_0250b44c6cf1_48 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
