import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第五十五条（节选）　供热单位违反本条例第二十二条规定未按时向住宅热用户供热的，责令限期改正；
本项后果与明列前提下的责令事项及前提核对
-/
def check_9320edbd03ef_55 : Rule :=
  ⟨"供热单位违反本条例第二十二条规定未按时向住宅热用户供热的", "责令限期改正", .rectify⟩
theorem rule_9320edbd03ef_55 (e : Evidence) :
    inspectCase check_9320edbd03ef_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9320edbd03ef_55.situation = .yes ∧ e.responseScope check_9320edbd03ef_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9320edbd03ef_55.branch e = .yes ∧
    e.record check_9320edbd03ef_55.branch check_9320edbd03ef_55.response = .yes :=
  documented_iff check_9320edbd03ef_55 e
example : tests check_9320edbd03ef_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第六十三条（节选）　因拆除违法建筑可能影响相邻建筑安全、损害无过错利害关系人合法权益，或对公共利益造成重大损害确实不能拆除的，没收实物或违法收入，可以并处违法建设工程造价百分之十以下的罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_c9f8eb2faa87_63 : Rule :=
  ⟨"因拆除违法建筑可能影响相邻建筑安全、损害无过错利害关系人合法权益，或对公共利益造成重大损害确实不能拆除的", "没收实物或违法收入，可以并处违法建设工程造价百分之十以下的罚款", .impose⟩
theorem rule_c9f8eb2faa87_63 (e : Evidence) :
    inspectCase check_c9f8eb2faa87_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c9f8eb2faa87_63.situation = .yes ∧ e.responseScope check_c9f8eb2faa87_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c9f8eb2faa87_63.branch e = .yes ∧
    e.record check_c9f8eb2faa87_63.branch check_c9f8eb2faa87_63.response = .yes :=
  documented_iff check_c9f8eb2faa87_63 e
example : tests check_c9f8eb2faa87_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
