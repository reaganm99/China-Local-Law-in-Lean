import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第六十条（节选）　市监察委员会、市中级人民法院、市人民检察院和县（市、区）人民代表大会及其常务委员会认为市人民政府规章同宪法或者法律相抵触，或者存在合法性问题的可以向市人民代表大会常务委员会书面提出进行审查的要求，由常务委员会工作机构分送有关专门委员会审查，提出意见。
明列经办方与办理记录
-/
def check_c3732a083d8c_60 : Rule :=
  ⟨"市监察委员会、市中级人民法院、市人民检察院和县（市、区）人民代表大会及其常务委员会认为市人民政府规章同宪法或者法律相抵触，或者存在合法性问题的可以向市人民代表大会常务委员会书面提出进行审查的要求，", "常务委员会工作机构分送有关专门委员会", .listed, "审查，提出意见"⟩
theorem rule_c3732a083d8c_60 (e : Evidence) :
    recorded check_c3732a083d8c_60 e = true ↔ e.inScope check_c3732a083d8c_60.context = true ∧
      e.sameMatter = true ∧ required check_c3732a083d8c_60 e :=
  recorded_iff check_c3732a083d8c_60 e
example : tests check_c3732a083d8c_60 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
