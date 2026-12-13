import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第四十三条（节选）　前款规定的法规案在审议时有重大问题需要进一步研究的，依照本条例第四十一条的规定办理。
按明文援引核对办理
-/
def check_88a1a68cbcbc_43 : Rule :=
  ⟨"前款规定的法规案在审议时有重大问题需要进一步研究的，", "依照", "本条例第四十一条的规定", "办理", .direct⟩
theorem rule_88a1a68cbcbc_43 (e : Evidence) :
    review check_88a1a68cbcbc_43 e = success check_88a1a68cbcbc_43.mode ↔
    e.scope check_88a1a68cbcbc_43.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_88a1a68cbcbc_43.authority = .yes ∧ e.version check_88a1a68cbcbc_43.authority = .yes ∧
    route check_88a1a68cbcbc_43 e = .yes ∧ e.performed check_88a1a68cbcbc_43.act = .yes ∧
    e.conformity check_88a1a68cbcbc_43.authority check_88a1a68cbcbc_43.act = .yes :=
  success_iff check_88a1a68cbcbc_43 e
example : tests check_88a1a68cbcbc_43 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第六十八条（节选）　市人民政府制定的规章的备案审查，按照《法规规章备案条例》《山西省各级人民代表大会常务委员会规范性文件备案审查条例》的规定执行。
按明文援引核对办理
-/
def check_88a1a68cbcbc_68 : Rule :=
  ⟨"市人民政府制定的规章的备案审查，", "按照", "《法规规章备案条例》《山西省各级人民代表大会常务委员会规范性文件备案审查条例》的规定", "执行", .direct⟩
theorem rule_88a1a68cbcbc_68 (e : Evidence) :
    review check_88a1a68cbcbc_68 e = success check_88a1a68cbcbc_68.mode ↔
    e.scope check_88a1a68cbcbc_68.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_88a1a68cbcbc_68.authority = .yes ∧ e.version check_88a1a68cbcbc_68.authority = .yes ∧
    route check_88a1a68cbcbc_68 e = .yes ∧ e.performed check_88a1a68cbcbc_68.act = .yes ∧
    e.conformity check_88a1a68cbcbc_68.authority check_88a1a68cbcbc_68.act = .yes :=
  success_iff check_88a1a68cbcbc_68 e
example : tests check_88a1a68cbcbc_68 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
