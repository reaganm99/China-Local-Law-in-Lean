import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第五十五条（节选）　市人民代表大会有关专门委员会、常务委员会工作机构可以根据工作需要，对立法建议、地方性法规草案或者地方性法规组织立法前、立法中和立法后评估。
明列依据与可选行为核对
-/
def check_644c50a64345_55 : Rule :=
  ⟨"市人民代表大会有关专门委员会、常务委员会工作机构", .option, .need, "根据工作需要", "对立法建议、地方性法规草案或者地方性法规组织立法前、立法中和立法后评估"⟩
theorem rule_644c50a64345_55 (e : Evidence) :
    review check_644c50a64345_55 e = .matched ↔ confirmed check_644c50a64345_55 e :=
  matched_iff check_644c50a64345_55 e
example : tests check_644c50a64345_55 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文节选
第二十三条（节选）　用地单位应当按照国有建设用地使用权出让合同约定或者国有建设用地划拨决定书规定，落实对树木的处置、保护措施，
明列依据与办理记录核对
-/
def check_4dd4e4997210_23 : Rule :=
  ⟨"用地单位", .duty, .rule, "按照国有建设用地使用权出让合同约定或者国有建设用地划拨决定书规定", "落实对树木的处置、保护措施"⟩
theorem rule_4dd4e4997210_23 (e : Evidence) :
    review check_4dd4e4997210_23 e = .matched ↔ confirmed check_4dd4e4997210_23 e :=
  matched_iff check_4dd4e4997210_23 e
example : tests check_4dd4e4997210_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
