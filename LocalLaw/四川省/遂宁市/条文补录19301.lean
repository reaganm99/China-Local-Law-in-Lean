import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《遂宁市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427dad5160f5
原文节选
第三十条（节选）　违反本条例第二十七条第二项规定，由公安、生态环境等部门，依据《中华人民共和国治安管理处罚法》、《中华人民共和国生态环境法典》等法律予以处罚。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_e854c666f069_30 : Rule :=
  ⟨"违反本条例第二十七条第二项规定", "由公安、生态环境等部门，依据《中华人民共和国治安管理处罚法》、《中华人民共和国生态环境法典》等法律予以处罚", .impose⟩
theorem rule_e854c666f069_30 (e : Evidence) :
    inspectCase check_e854c666f069_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e854c666f069_30.situation = .yes ∧ e.responseScope check_e854c666f069_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e854c666f069_30.branch e = .yes ∧
    e.record check_e854c666f069_30.branch check_e854c666f069_30.response = .yes :=
  documented_iff check_e854c666f069_30 e
example : tests check_e854c666f069_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
