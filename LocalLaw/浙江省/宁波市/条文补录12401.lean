import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第六十条（节选）　市人民代表大会及其常务委员会可以根据改革发展的需要，决定就行政管理等领域的特定事项授权在一定期限内在部分地方暂时调整或者暂时停止适用本市地方性法规设定的部分规定，并依照本条例第五章的有关规定报请省人民代表大会常务委员会审查批准后，由市人民代表大会常务委员会发布公告予以公布。
明列经办方与办理记录
-/
def check_ff1c158752a9_60 : Rule :=
  ⟨"市人民代表大会及其常务委员会可以根据改革发展的需要，决定就行政管理等领域的特定事项授权在一定期限内在部分地方暂时调整或者暂时停止适用本市地方性法规设定的部分规定，并依照本条例第五章的有关规定报请省人民代表大会常务委员会审查批准后，", "市人民代表大会常务委员会", .listed, "发布公告予以公布"⟩
theorem rule_ff1c158752a9_60 (e : Evidence) :
    recorded check_ff1c158752a9_60 e = true ↔ e.inScope check_ff1c158752a9_60.context = true ∧
      e.sameMatter = true ∧ required check_ff1c158752a9_60 e :=
  recorded_iff check_ff1c158752a9_60 e
example : tests check_ff1c158752a9_60 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第四十一条（节选）　建设单位取得国有土地划拨决定书或者签订国有建设用地使用权出让合同的，由自然资源和规划主管部门核发建设用地规划许可证。
明列经办方与办理记录
-/
def check_b3a1bd18e58b_41 : Rule :=
  ⟨"建设单位取得国有土地划拨决定书或者签订国有建设用地使用权出让合同的，", "自然资源和规划主管部门", .listed, "核发建设用地规划许可证"⟩
theorem rule_b3a1bd18e58b_41 (e : Evidence) :
    recorded check_b3a1bd18e58b_41 e = true ↔ e.inScope check_b3a1bd18e58b_41.context = true ∧
      e.sameMatter = true ∧ required check_b3a1bd18e58b_41 e :=
  recorded_iff check_b3a1bd18e58b_41 e
example : tests check_b3a1bd18e58b_41 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第五十一条（节选）　评估机构出具虚假评估报告或者有重大遗漏的评估报告以及有违反规定的其他情形的，由住房和城乡建设、市场监管等部门依照《中华人民共和国资产评估法》等法律、法规的规定予以处理。
明列经办方与办理记录
-/
def check_1c9aab94460e_51 : Rule :=
  ⟨"评估机构出具虚假评估报告或者有重大遗漏的评估报告以及有违反规定的其他情形的，", "住房和城乡建设、市场监管等部门", .listed, "依照《中华人民共和国资产评估法》等法律、法规的规定予以处理"⟩
theorem rule_1c9aab94460e_51 (e : Evidence) :
    recorded check_1c9aab94460e_51 e = true ↔ e.inScope check_1c9aab94460e_51.context = true ∧
      e.sameMatter = true ∧ required check_1c9aab94460e_51 e :=
  recorded_iff check_1c9aab94460e_51 e
example : tests check_1c9aab94460e_51 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《宁波市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c1e1b4cbd
原文节选
第二十三条（节选）　补偿的具体办法由县（市）、区人民政府制定。
明列经办方与办理记录
-/
def check_75aea8d96bfc_23 : Rule :=
  ⟨"补偿的具体办法", "县（市）、区人民政府", .listed, "制定"⟩
theorem rule_75aea8d96bfc_23 (e : Evidence) :
    recorded check_75aea8d96bfc_23 e = true ↔ e.inScope check_75aea8d96bfc_23.context = true ∧
      e.sameMatter = true ∧ required check_75aea8d96bfc_23 e :=
  recorded_iff check_75aea8d96bfc_23 e
example : tests check_75aea8d96bfc_23 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《宁波市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c1e1b4cbd
原文节选
第二十七条（节选）　违反本条例第十二条、第十九条规定，擅自在城镇主要街道开设丧葬用品经营场所，或者擅自在市区设置公墓销售处的，由工商行政管理部门依照有关规定处理。
明列经办方与办理记录
-/
def check_75aea8d96bfc_27 : Rule :=
  ⟨"违反本条例第十二条、第十九条规定，擅自在城镇主要街道开设丧葬用品经营场所，或者擅自在市区设置公墓销售处的，", "工商行政管理部门", .listed, "依照有关规定处理"⟩
theorem rule_75aea8d96bfc_27 (e : Evidence) :
    recorded check_75aea8d96bfc_27 e = true ↔ e.inScope check_75aea8d96bfc_27.context = true ∧
      e.sameMatter = true ∧ required check_75aea8d96bfc_27 e :=
  recorded_iff check_75aea8d96bfc_27 e
example : tests check_75aea8d96bfc_27 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
