import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《江门市华侨华人文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6f6877e3978
原文节选
第十九条（节选）　制定与华侨华人投资有关的地方性法规或者政府规章、规范性文件，应当根据实际情况，采取书面征求意见以及召开座谈会、论证会、听证会等多种形式，
实际情况和需要核对
-/
def check_145441482432_19 : Rule :=
  ⟨"制定与华侨华人投资有关的地方性法规或者政府规章、规范性文件，", .duty, .circumstance, "根据实际情况", "采取书面征求意见以及召开座谈会、论证会、听证会等多种形式"⟩
theorem rule_145441482432_19 (e : Evidence) :
    review check_145441482432_19 e = .matched ↔ confirmed check_145441482432_19 e :=
  matched_iff check_145441482432_19 e
example : tests check_145441482432_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《江门市华侨华人文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6f6877e3978
原文节选
第二十三条（节选）　对本市社会经济文化发展有突出贡献的华侨华人，按照有关规定给予表彰或者奖励。
明列依据与办理记录核对
-/
def check_145441482432_23 : Rule :=
  ⟨"对本市社会经济文化发展有突出贡献的华侨华人，", .record, .rule, "按照有关规定", "给予表彰或者奖励"⟩
theorem rule_145441482432_23 (e : Evidence) :
    review check_145441482432_23 e = .matched ↔ confirmed check_145441482432_23 e :=
  matched_iff check_145441482432_23 e
example : tests check_145441482432_23 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文节选
第二十三条（节选）　户外商业广告设施设置人应当按照有关法律、法规和规章的规定，在户外商业广告设施上发布一定数量的公益广告。
明列依据与办理记录核对
-/
def check_4b2525276af1_23 : Rule :=
  ⟨"户外商业广告设施设置人", .duty, .rule, "按照有关法律、法规和规章的规定", "在户外商业广告设施上发布一定数量的公益广告"⟩
theorem rule_4b2525276af1_23 (e : Evidence) :
    review check_4b2525276af1_23 e = .matched ↔ confirmed check_4b2525276af1_23 e :=
  matched_iff check_4b2525276af1_23 e
example : tests check_4b2525276af1_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
