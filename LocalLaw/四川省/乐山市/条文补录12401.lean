import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第五十七条（节选）　市中级人民法院、市人民检察院和本行政区域内的县级人民代表大会常务委员会认为市人民政府发布的规章同宪法、法律、行政法规、四川省地方性法规和本市的地方性法规相抵触的，可以向市人民代表大会常务委员会书面提出审查要求，由常务委员会法制工作机构分送有关的专门委员会、常务委员会工作机构进行审查、提出意见。
明列经办方与办理记录
-/
def check_30daabc5cd8f_57 : Rule :=
  ⟨"市中级人民法院、市人民检察院和本行政区域内的县级人民代表大会常务委员会认为市人民政府发布的规章同宪法、法律、行政法规、四川省地方性法规和本市的地方性法规相抵触的，可以向市人民代表大会常务委员会书面提出审查要求，", "常务委员会法制工作机构分送有关的专门委员会、常务委员会工作机构", .listed, "进行审查、提出意见"⟩
theorem rule_30daabc5cd8f_57 (e : Evidence) :
    recorded check_30daabc5cd8f_57 e = true ↔ e.inScope check_30daabc5cd8f_57.context = true ∧
      e.sameMatter = true ∧ required check_30daabc5cd8f_57 e :=
  recorded_iff check_30daabc5cd8f_57 e
example : tests check_30daabc5cd8f_57 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文节选
第四十六条（节选）　凡不符合城市容貌标准、环境卫生标准的建筑物或者设施，城市管理行政执法部门责令限期改造或者拆除后，当事人逾期未改造或者未拆除的，经市、县（市、区）人民政府批准，由城市管理行政执法部门组织强制拆除。
明列经办方与办理记录
-/
def check_2aaf9b5d74ea_46 : Rule :=
  ⟨"凡不符合城市容貌标准、环境卫生标准的建筑物或者设施，城市管理行政执法部门责令限期改造或者拆除后，当事人逾期未改造或者未拆除的，经市、县（市、区）人民政府批准，", "城市管理行政执法部门", .listed, "组织强制拆除"⟩
theorem rule_2aaf9b5d74ea_46 (e : Evidence) :
    recorded check_2aaf9b5d74ea_46 e = true ↔ e.inScope check_2aaf9b5d74ea_46.context = true ∧
      e.sameMatter = true ∧ required check_2aaf9b5d74ea_46 e :=
  recorded_iff check_2aaf9b5d74ea_46 e
example : tests check_2aaf9b5d74ea_46 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《乐山市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a
原文节选
第十九条（节选）　集中式饮用水水源保护区、准保护区内不符合法律、法规和本条例规定的已建成和在建的建设项目、设施、场所、建（构）筑物和排污口，由市、县（市、区）人民政府组织有关部门依法搬迁、拆除或者关闭，并按照规定组织实施生态修复。
明列经办方与办理记录
-/
def check_ee8a81935659_19 : Rule :=
  ⟨"集中式饮用水水源保护区、准保护区内不符合法律、法规和本条例规定的已建成和在建的建设项目、设施、场所、建（构）筑物和排污口，", "市、县（市、区）人民政府", .listed, "组织有关部门依法搬迁、拆除或者关闭，并按照规定组织实施生态修复"⟩
theorem rule_ee8a81935659_19 (e : Evidence) :
    recorded check_ee8a81935659_19 e = true ↔ e.inScope check_ee8a81935659_19.context = true ∧
      e.sameMatter = true ∧ required check_ee8a81935659_19 e :=
  recorded_iff check_ee8a81935659_19 e
example : tests check_ee8a81935659_19 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
