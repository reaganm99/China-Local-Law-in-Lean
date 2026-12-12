import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第四十二条（节选）　地方性法规经批准后，由市人民代表大会常务委员会发布公告予以公布，其文本以及草案的说明、审议结果报告等，应当及时在《赤峰市人民代表大会常务委员会公报》、赤峰人大网和《赤峰日报》上以规范汉字、蒙古文两种文字刊载。
履行时间限定核对
-/
def check_68191288a642_42 : Rule :=
  ⟨"地方性法规经批准后，由市人民代表大会常务委员会发布公告予以公布，其文本以及草案的说明、审议结果报告等，应当", "在《赤峰市人民代表大会常务委员会公报》、赤峰人大网和《赤峰日报》上以规范汉字、蒙古文两种文字刊载", .timely, none⟩
theorem rule_68191288a642_42 (e : Evidence) :
    review check_68191288a642_42 e = .met ↔ fulfilled check_68191288a642_42 e :=
  met_iff check_68191288a642_42 e
example : tests check_68191288a642_42 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文节选
第十八条（节选）　农村牧区生活垃圾应当定期清运，
履行时间限定核对
-/
def check_8447f03c27c9_18 : Rule :=
  ⟨"农村牧区生活垃圾应当", "清运", .periodic, none⟩
theorem rule_8447f03c27c9_18 (e : Evidence) :
    review check_8447f03c27c9_18 e = .met ↔ fulfilled check_8447f03c27c9_18 e :=
  met_iff check_8447f03c27c9_18 e
example : tests check_8447f03c27c9_18 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文节选
第三十四条（节选）　道路应当及时维护，
履行时间限定核对
-/
def check_8447f03c27c9_34 : Rule :=
  ⟨"道路应当", "维护", .timely, none⟩
theorem rule_8447f03c27c9_34 (e : Evidence) :
    review check_8447f03c27c9_34 e = .met ↔ fulfilled check_8447f03c27c9_34 e :=
  met_iff check_8447f03c27c9_34 e
example : tests check_8447f03c27c9_34 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
