import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《西安市中等职业技术教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00
原文节选
第三十八条（节选）　违反本条例规定，中等职业教育机构不按规定收费的，由市场监督管理部门依照有关规定处理。
明列经办方与办理记录
-/
def check_ab9b3469abc2_38 : Rule :=
  ⟨"违反本条例规定，中等职业教育机构不按规定收费的，", "市场监督管理部门", .listed, "依照有关规定处理"⟩
theorem rule_ab9b3469abc2_38 (e : Evidence) :
    recorded check_ab9b3469abc2_38 e = true ↔ e.inScope check_ab9b3469abc2_38.context = true ∧
      e.sameMatter = true ∧ required check_ab9b3469abc2_38 e :=
  recorded_iff check_ab9b3469abc2_38 e
example : tests check_ab9b3469abc2_38 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第八十一条（节选）　市监察委员会、市中级人民法院、市人民检察院和各区县的人民代表大会常务委员会认为市人民政府规章同宪法、法律、行政法规、省地方性法规、市地方性法规或者省人民政府规章相抵触的，可以向市人民代表大会常务委员会提出书面审查要求，由常务委员会法制工作委员会和有关的委员会进行研究，提出意见。
明列经办方与办理记录
-/
def check_3c64ec771c33_81 : Rule :=
  ⟨"市监察委员会、市中级人民法院、市人民检察院和各区县的人民代表大会常务委员会认为市人民政府规章同宪法、法律、行政法规、省地方性法规、市地方性法规或者省人民政府规章相抵触的，可以向市人民代表大会常务委员会提出书面审查要求，", "常务委员会法制工作委员会和有关的委员会", .listed, "进行研究，提出意见"⟩
theorem rule_3c64ec771c33_81 (e : Evidence) :
    recorded check_3c64ec771c33_81 e = true ↔ e.inScope check_3c64ec771c33_81.context = true ∧
      e.sameMatter = true ∧ required check_3c64ec771c33_81 e :=
  recorded_iff check_3c64ec771c33_81 e
example : tests check_3c64ec771c33_81 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《西安市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a53ee8521e
原文节选
第二十条（节选）　价格认证中心未按规定进行价格鉴证的，由价格行政管理部门宣布价格鉴证结论无效，并责令其重新鉴证。
明列经办方与办理记录
-/
def check_c82fa09f88f7_20 : Rule :=
  ⟨"价格认证中心未按规定进行价格鉴证的，", "价格行政管理部门", .listed, "宣布价格鉴证结论无效，并责令其重新鉴证"⟩
theorem rule_c82fa09f88f7_20 (e : Evidence) :
    recorded check_c82fa09f88f7_20 e = true ↔ e.inScope check_c82fa09f88f7_20.context = true ∧
      e.sameMatter = true ∧ required check_c82fa09f88f7_20 e :=
  recorded_iff check_c82fa09f88f7_20 e
example : tests check_c82fa09f88f7_20 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第四条（节选）　生活垃圾分类指导目录由市城市管理部门组织编制并向社会公布。
明列经办方与办理记录
-/
def check_bd90f033091b_4 : Rule :=
  ⟨"生活垃圾分类指导目录", "市城市管理部门", .listed, "组织编制并向社会公布"⟩
theorem rule_bd90f033091b_4 (e : Evidence) :
    recorded check_bd90f033091b_4 e = true ↔ e.inScope check_bd90f033091b_4.context = true ∧
      e.sameMatter = true ∧ required check_bd90f033091b_4 e :=
  recorded_iff check_bd90f033091b_4 e
example : tests check_bd90f033091b_4 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文节选
第三十一条（节选）　年度具体分配方案由董事会提出，股东大会决定。
明列经办方与办理记录
-/
def check_76c98eb6d021_31 : Rule :=
  ⟨"年度具体分配方案", "董事会", .listed, "提出，股东大会决定"⟩
theorem rule_76c98eb6d021_31 (e : Evidence) :
    recorded check_76c98eb6d021_31 e = true ↔ e.inScope check_76c98eb6d021_31.context = true ∧
      e.sameMatter = true ∧ required check_76c98eb6d021_31 e :=
  recorded_iff check_76c98eb6d021_31 e
example : tests check_76c98eb6d021_31 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第五十一条（节选）　供热设施需要更新改造的，费用由设施产权人承担。
明列经办方与办理记录
-/
def check_e4c0864c3966_51 : Rule :=
  ⟨"供热设施需要更新改造的，费用", "设施产权人", .listed, "承担"⟩
theorem rule_e4c0864c3966_51 (e : Evidence) :
    recorded check_e4c0864c3966_51 e = true ↔ e.inScope check_e4c0864c3966_51.context = true ∧
      e.sameMatter = true ∧ required check_e4c0864c3966_51 e :=
  recorded_iff check_e4c0864c3966_51 e
example : tests check_e4c0864c3966_51 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
