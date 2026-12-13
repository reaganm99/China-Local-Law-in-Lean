import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第五十八条（节选）　市中级人民法院、市人民检察院和县级人民代表大会常务委员会认为市人民政府制定的政府规章同宪法、法律、行政法规以及本省、市地方性法规和省人民政府规章相抵触的，可以向常务委员会书面提出进行审查的要求，由常务委员会工作机构送有关专门委员会审查、提出意见。
明列经办方与办理记录
-/
def check_9f0735402250_58 : Rule :=
  ⟨"市中级人民法院、市人民检察院和县级人民代表大会常务委员会认为市人民政府制定的政府规章同宪法、法律、行政法规以及本省、市地方性法规和省人民政府规章相抵触的，可以向常务委员会书面提出进行审查的要求，", "常务委员会工作机构送有关专门委员会", .listed, "审查、提出意见"⟩
theorem rule_9f0735402250_58 (e : Evidence) :
    recorded check_9f0735402250_58 e = true ↔ e.inScope check_9f0735402250_58.context = true ∧
      e.sameMatter = true ∧ required check_9f0735402250_58 e :=
  recorded_iff check_9f0735402250_58 e
example : tests check_9f0735402250_58 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《攀枝花市安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19
原文节选
第四十二条（节选）　安宁河干支流下泄流量不符合生态流量泄放要求的，由安宁河流域县级以上地方人民政府水行政主管部门提出整改措施并监督实施。
明列经办方与办理记录
-/
def check_bfeb50896226_42 : Rule :=
  ⟨"安宁河干支流下泄流量不符合生态流量泄放要求的，", "安宁河流域县级以上地方人民政府水行政主管部门", .listed, "提出整改措施并监督实施"⟩
theorem rule_bfeb50896226_42 (e : Evidence) :
    recorded check_bfeb50896226_42 e = true ↔ e.inScope check_bfeb50896226_42.context = true ∧
      e.sameMatter = true ∧ required check_bfeb50896226_42 e :=
  recorded_iff check_bfeb50896226_42 e
example : tests check_bfeb50896226_42 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
