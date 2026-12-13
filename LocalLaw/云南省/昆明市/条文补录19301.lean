import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《昆明市机动车客运行业治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d327ed125d
原文节选
第十七条（节选）　逾期不改正的，处以5000元罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_2ef9a32d987f_17 : Rule :=
  ⟨"逾期不改正的", "处以5000元罚款", .impose⟩
theorem rule_2ef9a32d987f_17 (e : Evidence) :
    inspectCase check_2ef9a32d987f_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2ef9a32d987f_17.situation = .yes ∧ e.responseScope check_2ef9a32d987f_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2ef9a32d987f_17.branch e = .yes ∧
    e.record check_2ef9a32d987f_17.branch check_2ef9a32d987f_17.response = .yes :=
  documented_iff check_2ef9a32d987f_17 e
example : tests check_2ef9a32d987f_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第六十四条（节选）　消防救援机构、住房和城乡建设主管部门、城市管理部门和公安派出所的工作人员滥用职权、玩忽职守、徇私舞弊，有下列行为之一的，依法给予行政处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_30b2145e9465_64 : Rule :=
  ⟨"消防救援机构、住房和城乡建设主管部门、城市管理部门和公安派出所的工作人员滥用职权、玩忽职守、徇私舞弊，有下列行为之一的", "依法给予行政处分", .discipline⟩
theorem rule_30b2145e9465_64 (e : Evidence) :
    inspectCase check_30b2145e9465_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_30b2145e9465_64.situation = .yes ∧ e.responseScope check_30b2145e9465_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_30b2145e9465_64.branch e = .yes ∧
    e.record check_30b2145e9465_64.branch check_30b2145e9465_64.response = .yes :=
  documented_iff check_30b2145e9465_64 e
example : tests check_30b2145e9465_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
