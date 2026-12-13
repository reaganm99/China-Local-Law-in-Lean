import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《海南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f973553a2b
原文节选
第三条（节选）　国家机关的用语用字，由县级以上人民政府语言文字工作部门和其上一级机关负责管理和监督。
明列经办方与办理记录
-/
def check_93a2bf78f879_3 : Rule :=
  ⟨"国家机关的用语用字，", "县级以上人民政府语言文字工作部门和其上一级机关", .listed, "负责管理和监督"⟩
theorem rule_93a2bf78f879_3 (e : Evidence) :
    recorded check_93a2bf78f879_3 e = true ↔ e.inScope check_93a2bf78f879_3.context = true ∧
      e.sameMatter = true ∧ required check_93a2bf78f879_3 e :=
  recorded_iff check_93a2bf78f879_3 e
example : tests check_93a2bf78f879_3 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《海南省查处违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e6604794
原文节选
第十一条（节选）　查处乡村违法建筑的具体办法由省人民政府另行制定。
明列经办方与办理记录
-/
def check_6d3e15d1f6f2_11 : Rule :=
  ⟨"查处乡村违法建筑的具体办法", "省人民政府", .listed, "另行制定"⟩
theorem rule_6d3e15d1f6f2_11 (e : Evidence) :
    recorded check_6d3e15d1f6f2_11 e = true ↔ e.inScope check_6d3e15d1f6f2_11.context = true ∧
      e.sameMatter = true ∧ required check_6d3e15d1f6f2_11 e :=
  recorded_iff check_6d3e15d1f6f2_11 e
example : tests check_6d3e15d1f6f2_11 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《海南省铁路安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e1010497d3b40
原文节选
第十二条（节选）　铁路线路两侧禁止燃放孔明灯，具体范围由省人民政府划定并向社会公告。
明列经办方与办理记录
-/
def check_bdadb3aadfc6_12 : Rule :=
  ⟨"铁路线路两侧禁止燃放孔明灯，具体范围", "省人民政府", .listed, "划定并向社会公告"⟩
theorem rule_bdadb3aadfc6_12 (e : Evidence) :
    recorded check_bdadb3aadfc6_12 e = true ↔ e.inScope check_bdadb3aadfc6_12.context = true ∧
      e.sameMatter = true ∧ required check_bdadb3aadfc6_12 e :=
  recorded_iff check_bdadb3aadfc6_12 e
example : tests check_bdadb3aadfc6_12 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
