import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文节选
第三十二条（节选）　拒不改正的，没收犬只，并处每只犬二千元罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_3a41ff4b21d5_32 : Rule :=
  ⟨"拒不改正的", "没收犬只，并处每只犬二千元罚款", .impose⟩
theorem rule_3a41ff4b21d5_32 (e : Evidence) :
    inspectCase check_3a41ff4b21d5_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3a41ff4b21d5_32.situation = .yes ∧ e.responseScope check_3a41ff4b21d5_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3a41ff4b21d5_32.branch e = .yes ∧
    e.record check_3a41ff4b21d5_32.branch check_3a41ff4b21d5_32.response = .yes :=
  documented_iff check_3a41ff4b21d5_32 e
example : tests check_3a41ff4b21d5_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《松原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
原文节选
第三十二条（节选）　违反本条例第二十四条第二项规定，由公安、生态环境等部门，依据《中华人民共和国治安管理处罚法》《中华人民共和国固体废物污染环境防治法》等法律予以处罚。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_cf90b48eede3_32 : Rule :=
  ⟨"违反本条例第二十四条第二项规定", "由公安、生态环境等部门，依据《中华人民共和国治安管理处罚法》《中华人民共和国固体废物污染环境防治法》等法律予以处罚", .impose⟩
theorem rule_cf90b48eede3_32 (e : Evidence) :
    inspectCase check_cf90b48eede3_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cf90b48eede3_32.situation = .yes ∧ e.responseScope check_cf90b48eede3_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cf90b48eede3_32.branch e = .yes ∧
    e.record check_cf90b48eede3_32.branch check_cf90b48eede3_32.response = .yes :=
  documented_iff check_cf90b48eede3_32 e
example : tests check_cf90b48eede3_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
