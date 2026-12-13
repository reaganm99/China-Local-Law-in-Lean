import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第六十三条（节选）　造成人身、财产或者其他损害的，依法承担赔偿责任。
本项后果与明列前提下的赔偿和致损归属核对
-/
def check_c543ab12af9d_63 : Rule :=
  ⟨"造成人身、财产或者其他损害的", "依法承担赔偿责任", .compensate⟩
theorem rule_c543ab12af9d_63 (e : Evidence) :
    inspectCase check_c543ab12af9d_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c543ab12af9d_63.situation = .yes ∧ e.responseScope check_c543ab12af9d_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c543ab12af9d_63.branch e = .yes ∧
    e.record check_c543ab12af9d_63.branch check_c543ab12af9d_63.response = .yes :=
  documented_iff check_c543ab12af9d_63 e
example : tests check_c543ab12af9d_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第六十条（节选）　城乡规划主管部门及其他有关部门工作人员在制定或者实施城乡规划中玩忽职守、滥用职权、徇私舞弊的，或者有其他失职、渎职行为，导致城乡规划管理失控的，依法给予行政处分。
本项后果与明列前提下的处分对象及认定核对
-/
def check_8182a9dcd187_60 : Rule :=
  ⟨"城乡规划主管部门及其他有关部门工作人员在制定或者实施城乡规划中玩忽职守、滥用职权、徇私舞弊的，或者有其他失职、渎职行为，导致城乡规划管理失控的", "依法给予行政处分", .discipline⟩
theorem rule_8182a9dcd187_60 (e : Evidence) :
    inspectCase check_8182a9dcd187_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8182a9dcd187_60.situation = .yes ∧ e.responseScope check_8182a9dcd187_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8182a9dcd187_60.branch e = .yes ∧
    e.record check_8182a9dcd187_60.branch check_8182a9dcd187_60.response = .yes :=
  documented_iff check_8182a9dcd187_60 e
example : tests check_8182a9dcd187_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185528b41a42660
原文节选
第三十条（节选）　拒不提供生产者、供货者的，处违法产品货值金额等值以上三倍以下的罚款；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_eb8144c73feb_30 : Rule :=
  ⟨"拒不提供生产者、供货者的", "处违法产品货值金额等值以上三倍以下的罚款", .impose⟩
theorem rule_eb8144c73feb_30 (e : Evidence) :
    inspectCase check_eb8144c73feb_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eb8144c73feb_30.situation = .yes ∧ e.responseScope check_eb8144c73feb_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eb8144c73feb_30.branch e = .yes ∧
    e.record check_eb8144c73feb_30.branch check_eb8144c73feb_30.response = .yes :=
  documented_iff check_eb8144c73feb_30 e
example : tests check_eb8144c73feb_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185528b41a42660
原文节选
第三十一条（节选）　生产者不具备检验能力和条件或者对未经检验的产品签发合格证的，责令改正，停止该产品的生产、销售，处违法生产、销售产品货值金额等值以下的罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_eb8144c73feb_31 : Rule :=
  ⟨"生产者不具备检验能力和条件或者对未经检验的产品签发合格证的", "责令改正，停止该产品的生产、销售，处违法生产、销售产品货值金额等值以下的罚款", .impose⟩
theorem rule_eb8144c73feb_31 (e : Evidence) :
    inspectCase check_eb8144c73feb_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eb8144c73feb_31.situation = .yes ∧ e.responseScope check_eb8144c73feb_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eb8144c73feb_31.branch e = .yes ∧
    e.record check_eb8144c73feb_31.branch check_eb8144c73feb_31.response = .yes :=
  documented_iff check_eb8144c73feb_31 e
example : tests check_eb8144c73feb_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dbc7d4e2d
原文节选
第四十条（节选）　逾期不改正的，处5千元以上1万元以下罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_1b3e925060c1_40 : Rule :=
  ⟨"逾期不改正的", "处5千元以上1万元以下罚款", .impose⟩
theorem rule_1b3e925060c1_40 (e : Evidence) :
    inspectCase check_1b3e925060c1_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1b3e925060c1_40.situation = .yes ∧ e.responseScope check_1b3e925060c1_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1b3e925060c1_40.branch e = .yes ∧
    e.record check_1b3e925060c1_40.branch check_1b3e925060c1_40.response = .yes :=
  documented_iff check_1b3e925060c1_40 e
example : tests check_1b3e925060c1_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
