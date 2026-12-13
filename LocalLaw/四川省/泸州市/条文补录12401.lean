import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第六十五条（节选）　市监察委员会、市中级人民法院、市人民检察院和县（区）人民代表大会常务委员会认为市人民政府制定的规章同宪法、法律、行政法规、本省地方性法规及省人民政府规章、本市地方性法规相抵触，或者存在其他合法性问题的，可以向市人民代表大会常务委员会书面提出进行审查的要求，由市人民代表大会有关的专门委员会和常务委员会工作机构进行审查、提出意见。
明列经办方与办理记录
-/
def check_27c17fb32b75_65 : Rule :=
  ⟨"市监察委员会、市中级人民法院、市人民检察院和县（区）人民代表大会常务委员会认为市人民政府制定的规章同宪法、法律、行政法规、本省地方性法规及省人民政府规章、本市地方性法规相抵触，或者存在其他合法性问题的，可以向市人民代表大会常务委员会书面提出进行审查的要求，", "市人民代表大会有关的专门委员会和常务委员会工作机构", .listed, "进行审查、提出意见"⟩
theorem rule_27c17fb32b75_65 (e : Evidence) :
    recorded check_27c17fb32b75_65 e = true ↔ e.inScope check_27c17fb32b75_65.context = true ∧
      e.sameMatter = true ∧ required check_27c17fb32b75_65 e :=
  recorded_iff check_27c17fb32b75_65 e
example : tests check_27c17fb32b75_65 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《泸州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837cc97a1c33b8
原文节选
第三十二条（节选）　建设、设计、施工、监理、施工图审查、运营维护等单位有违反本条例规定行为的，由市和区县人民政府住房城乡建设主管部门依照国家规定记入建筑市场信用监管系统。
明列经办方与办理记录
-/
def check_23566d75acb0_32 : Rule :=
  ⟨"建设、设计、施工、监理、施工图审查、运营维护等单位有违反本条例规定行为的，", "市和区县人民政府住房城乡建设主管部门", .listed, "依照国家规定记入建筑市场信用监管系统"⟩
theorem rule_23566d75acb0_32 (e : Evidence) :
    recorded check_23566d75acb0_32 e = true ↔ e.inScope check_23566d75acb0_32.context = true ∧
      e.sameMatter = true ∧ required check_23566d75acb0_32 e :=
  recorded_iff check_23566d75acb0_32 e
example : tests check_23566d75acb0_32 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
