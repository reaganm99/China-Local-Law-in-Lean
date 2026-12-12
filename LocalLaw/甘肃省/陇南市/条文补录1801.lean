import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第十九条（节选）　有关机关、组织应当根据代表团的要求，派人介绍情况。
依明示要求办理
-/
def check_344d81a25f43_19 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍情况"⟩
theorem rule_344d81a25f43_19 (e : Evidence) :
    review check_344d81a25f43_19 e = .missing ↔ gap check_344d81a25f43_19 e :=
  gap_iff check_344d81a25f43_19 e
example : tests check_344d81a25f43_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陇南市武都城区南北两山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcc8a44643a89
原文节选
第九条（节选）　南北两山绿化应当根据水资源承载能力和水利设施情况，坚持量水而行。
根据实际情况办理
-/
def check_2147d27e730c_9 : Rule := ⟨"南北两山绿化", .circumstance, "根据水资源承载能力和水利设施情况", "坚持量水而行"⟩
theorem rule_2147d27e730c_9 (e : Evidence) :
    review check_2147d27e730c_9 e = .missing ↔ gap check_2147d27e730c_9 e :=
  gap_iff check_2147d27e730c_9 e
example : tests check_2147d27e730c_9 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《陇南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065a085216769
原文节选
第七条（节选）　市人民政府应当根据经济社会发展和饮用水水源地保护的实际需要，依法报请省人民政府调整饮用水水源保护区范围。
根据实际情况办理
-/
def check_83f1837a87aa_7 : Rule := ⟨"市人民政府", .circumstance, "根据经济社会发展和饮用水水源地保护的实际需要", "依法报请省人民政府调整饮用水水源保护区范围"⟩
theorem rule_83f1837a87aa_7 (e : Evidence) :
    review check_83f1837a87aa_7 e = .missing ↔ gap check_83f1837a87aa_7 e :=
  gap_iff check_83f1837a87aa_7 e
example : tests check_83f1837a87aa_7 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
