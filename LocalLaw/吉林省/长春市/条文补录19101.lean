import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《长春市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_8fad988accee_31 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_8fad988accee_31 (e : Evidence) :
    inspectCase check_8fad988accee_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8fad988accee_31.situation = .yes ∧ e.responseScope check_8fad988accee_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8fad988accee_31.branch e = .yes ∧
    e.record check_8fad988accee_31.branch check_8fad988accee_31.response = .yes :=
  documented_iff check_8fad988accee_31 e
example : tests check_8fad988accee_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长春市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
构成犯罪后依法追究的记录
-/
def check_8fad988accee_32 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_8fad988accee_32 (e : Evidence) :
    inspectCase check_8fad988accee_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8fad988accee_32.situation = .yes ∧ e.responseScope check_8fad988accee_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8fad988accee_32.branch e = .yes ∧
    e.record check_8fad988accee_32.branch check_8fad988accee_32.response = .yes :=
  documented_iff check_8fad988accee_32 e
example : tests check_8fad988accee_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任；
构成犯罪后依法追究的记录
-/
def check_ed6aa9107147_34 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_ed6aa9107147_34 (e : Evidence) :
    inspectCase check_ed6aa9107147_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ed6aa9107147_34.situation = .yes ∧ e.responseScope check_ed6aa9107147_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ed6aa9107147_34.branch e = .yes ∧
    e.record check_ed6aa9107147_34.branch check_ed6aa9107147_34.response = .yes :=
  documented_iff check_ed6aa9107147_34 e
example : tests check_ed6aa9107147_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
