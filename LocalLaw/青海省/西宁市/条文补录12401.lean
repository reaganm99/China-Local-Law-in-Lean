import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《西宁市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe940a3fbf
原文节选
第二十四条（节选）　违反本条例规定，损毁、丢失、涂改、伪造、擅自提供城建档案的，由档案行政管理部门依照《中华人民共和国档案法》、《中华人民共和国档案法实施办法》的有关规定处理。
明列经办方与办理记录
-/
def check_a064dd8dea17_24 : Rule :=
  ⟨"违反本条例规定，损毁、丢失、涂改、伪造、擅自提供城建档案的，", "档案行政管理部门", .listed, "依照《中华人民共和国档案法》、《中华人民共和国档案法实施办法》的有关规定处理"⟩
theorem rule_a064dd8dea17_24 (e : Evidence) :
    recorded check_a064dd8dea17_24 e = true ↔ e.inScope check_a064dd8dea17_24.context = true ∧
      e.sameMatter = true ∧ required check_a064dd8dea17_24 e :=
  recorded_iff check_a064dd8dea17_24 e
example : tests check_a064dd8dea17_24 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第五十五条（节选）　非道路移动机械向大气排放污染物超过排放标准，由生态环境、交通运输、城乡建设、住房保障房产、农业农村、水务等主管部门按照职责依法处理。
明列经办方与办理记录
-/
def check_28e72d5853b2_55 : Rule :=
  ⟨"非道路移动机械向大气排放污染物超过排放标准，", "生态环境、交通运输、城乡建设、住房保障房产、农业农村、水务等主管部门", .listed, "按照职责依法处理"⟩
theorem rule_28e72d5853b2_55 (e : Evidence) :
    recorded check_28e72d5853b2_55 e = true ↔ e.inScope check_28e72d5853b2_55.context = true ∧
      e.sameMatter = true ∧ required check_28e72d5853b2_55 e :=
  recorded_iff check_28e72d5853b2_55 e
example : tests check_28e72d5853b2_55 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《西宁市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280355354505
原文节选
第二十条（节选）　技术合同的认定登记由有认定登记资格的中介机构或者行业组织承担。
备选经办方的同案记录
-/
def check_c66e1fa99fdb_20 : Rule :=
  ⟨"技术合同的认定登记", "有认定登记资格的中介机构", .either "行业组织", "承担"⟩
theorem rule_c66e1fa99fdb_20 (e : Evidence) :
    recorded check_c66e1fa99fdb_20 e = true ↔ e.inScope check_c66e1fa99fdb_20.context = true ∧
      e.sameMatter = true ∧ required check_c66e1fa99fdb_20 e :=
  recorded_iff check_c66e1fa99fdb_20 e
example : tests check_c66e1fa99fdb_20 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

end LocalLaw.Supplement
