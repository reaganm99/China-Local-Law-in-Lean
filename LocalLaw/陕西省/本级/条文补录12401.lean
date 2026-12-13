import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第三十九条（节选）　〔工会人员责任〕工会工作人员违反本条例规定，妨碍职工行使民主管理权利，使职工合法权益遭受损害的，由同级工会或者上级工会依法给予处分。
备选经办方的同案记录
-/
def check_e69b71c6de7d_39 : Rule :=
  ⟨"〔工会人员责任〕工会工作人员违反本条例规定，妨碍职工行使民主管理权利，使职工合法权益遭受损害的，", "同级工会", .either "上级工会", "依法给予处分"⟩
theorem rule_e69b71c6de7d_39 (e : Evidence) :
    recorded check_e69b71c6de7d_39 e = true ↔ e.inScope check_e69b71c6de7d_39.context = true ∧
      e.sameMatter = true ∧ required check_e69b71c6de7d_39 e :=
  recorded_iff check_e69b71c6de7d_39 e
example : tests check_e69b71c6de7d_39 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文节选
第三十四条（节选）　社会中介机构和专业技术人员参与国家建设项目审计工作，出具虚假审计结果，隐瞒审计中发现的违法、违规问题，或者有其他违法、违规行为的，由审计机关移送有关部门依法处理。
明列经办方与办理记录
-/
def check_17f1625481ff_34 : Rule :=
  ⟨"社会中介机构和专业技术人员参与国家建设项目审计工作，出具虚假审计结果，隐瞒审计中发现的违法、违规问题，或者有其他违法、违规行为的，", "审计机关", .listed, "移送有关部门依法处理"⟩
theorem rule_17f1625481ff_34 (e : Evidence) :
    recorded check_17f1625481ff_34 e = true ↔ e.inScope check_17f1625481ff_34.context = true ∧
      e.sameMatter = true ∧ required check_17f1625481ff_34 e :=
  recorded_iff check_17f1625481ff_34 e
example : tests check_17f1625481ff_34 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第六十九条（节选）　设区的市地方性法规案的提出、审议和表决程序，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》，参照《中华人民共和国立法法》和本条例有关的规定，由设区的市人民代表大会规定。
明列经办方与办理记录
-/
def check_83bf6fcfef56_69 : Rule :=
  ⟨"设区的市地方性法规案的提出、审议和表决程序，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》，参照《中华人民共和国立法法》和本条例有关的规定，", "设区的市人民代表大会", .listed, "规定"⟩
theorem rule_83bf6fcfef56_69 (e : Evidence) :
    recorded check_83bf6fcfef56_69 e = true ↔ e.inScope check_83bf6fcfef56_69.context = true ∧
      e.sameMatter = true ∧ required check_83bf6fcfef56_69 e :=
  recorded_iff check_83bf6fcfef56_69 e
example : tests check_83bf6fcfef56_69 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《陕西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283606d275ec
原文节选
第三十六条（节选）　拖欠教师工资及政策性补贴的，由上级机关责令其限期发放。
明列经办方与办理记录
-/
def check_e0bc554e1d1d_36 : Rule :=
  ⟨"拖欠教师工资及政策性补贴的，", "上级机关", .listed, "责令其限期发放"⟩
theorem rule_e0bc554e1d1d_36 (e : Evidence) :
    recorded check_e0bc554e1d1d_36 e = true ↔ e.inScope check_e0bc554e1d1d_36.context = true ∧
      e.sameMatter = true ∧ required check_e0bc554e1d1d_36 e :=
  recorded_iff check_e0bc554e1d1d_36 e
example : tests check_e0bc554e1d1d_36 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文节选
第十四条（节选）　村民委员会的选举由村民选举委员会主持，选举村民委员会依照《陕西省村民委员会选举办法》进行。
明列经办方与办理记录
-/
def check_30bb1f1dd100_14 : Rule :=
  ⟨"村民委员会的选举", "村民选举委员会", .listed, "主持，选举村民委员会依照《陕西省村民委员会选举办法》进行"⟩
theorem rule_30bb1f1dd100_14 (e : Evidence) :
    recorded check_30bb1f1dd100_14 e = true ↔ e.inScope check_30bb1f1dd100_14.context = true ∧
      e.sameMatter = true ∧ required check_30bb1f1dd100_14 e :=
  recorded_iff check_30bb1f1dd100_14 e
example : tests check_30bb1f1dd100_14 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第四十九条（节选）　违反本办法第三十九条第二款规定，超过核定的载畜量放牧的，由县级草原行政主管部门责令限期改正。
明列经办方与办理记录
-/
def check_f7d01ea47b07_49 : Rule :=
  ⟨"违反本办法第三十九条第二款规定，超过核定的载畜量放牧的，", "县级草原行政主管部门", .listed, "责令限期改正"⟩
theorem rule_f7d01ea47b07_49 (e : Evidence) :
    recorded check_f7d01ea47b07_49 e = true ↔ e.inScope check_f7d01ea47b07_49.context = true ∧
      e.sameMatter = true ∧ required check_f7d01ea47b07_49 e :=
  recorded_iff check_f7d01ea47b07_49 e
example : tests check_f7d01ea47b07_49 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第五十四条（节选）　因工程质量缺陷造成人身损害或财产损失的，由责任方承担相应的民事责任。
明列经办方与办理记录
-/
def check_942a65b11222_54 : Rule :=
  ⟨"因工程质量缺陷造成人身损害或财产损失的，", "责任方", .listed, "承担相应的民事责任"⟩
theorem rule_942a65b11222_54 (e : Evidence) :
    recorded check_942a65b11222_54 e = true ↔ e.inScope check_942a65b11222_54.context = true ∧
      e.sameMatter = true ∧ required check_942a65b11222_54 e :=
  recorded_iff check_942a65b11222_54 e
example : tests check_942a65b11222_54 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第三十七条（节选）　〔村委会成员、村民小组长辞职〕村民委员会成员要求辞去职务的，应当以书面形式提出，由村民会议或者村民代表会议讨论决定。
备选经办方的同案记录
-/
def check_9aa1d2537adf_37 : Rule :=
  ⟨"〔村委会成员、村民小组长辞职〕村民委员会成员要求辞去职务的，应当以书面形式提出，", "村民会议", .either "村民代表会议", "讨论决定"⟩
theorem rule_9aa1d2537adf_37 (e : Evidence) :
    recorded check_9aa1d2537adf_37 e = true ↔ e.inScope check_9aa1d2537adf_37.context = true ∧
      e.sameMatter = true ∧ required check_9aa1d2537adf_37 e :=
  recorded_iff check_9aa1d2537adf_37 e
example : tests check_9aa1d2537adf_37 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《陕西省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd1ac64b6f08
原文节选
第三条（节选）　本规定所称的民生实事项目，是指县（市、区）、乡（镇）人民政府在广泛征集人民群众和有关方面意见和建议的基础上提出，经本级人民代表大会审议票决，由本级人民政府组织实施的基础设施、公共服务、社会事业等民生类公共事业项目。
明列经办方与办理记录
-/
def check_5eb254539494_3 : Rule :=
  ⟨"本规定所称的民生实事项目，是指县（市、区）、乡（镇）人民政府在广泛征集人民群众和有关方面意见和建议的基础上提出，经本级人民代表大会审议票决，", "本级人民政府", .listed, "组织实施的基础设施、公共服务、社会事业等民生类公共事业项目"⟩
theorem rule_5eb254539494_3 (e : Evidence) :
    recorded check_5eb254539494_3 e = true ↔ e.inScope check_5eb254539494_3.context = true ∧
      e.sameMatter = true ∧ required check_5eb254539494_3 e :=
  recorded_iff check_5eb254539494_3 e
example : tests check_5eb254539494_3 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《陕西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cfbd164515d
原文节选
第十五条（节选）　护堤地、护岸地由县（市、区）人民政府组织水行政主管部门和自然资源行政主管部门划定并公告。
明列经办方与办理记录
-/
def check_5ad3c0fecc48_15 : Rule :=
  ⟨"护堤地、护岸地", "县（市、区）人民政府", .listed, "组织水行政主管部门和自然资源行政主管部门划定并公告"⟩
theorem rule_5ad3c0fecc48_15 (e : Evidence) :
    recorded check_5ad3c0fecc48_15 e = true ↔ e.inScope check_5ad3c0fecc48_15.context = true ∧
      e.sameMatter = true ∧ required check_5ad3c0fecc48_15 e :=
  recorded_iff check_5ad3c0fecc48_15 e
example : tests check_5ad3c0fecc48_15 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第十八条（节选）　城乡建设领域的工程测量活动，与房屋产权、产籍相关的房屋面积的测量，执行由国务院住房城乡建设主管部门和测绘地理信息主管部门组织编制的测量技术规范。
明列经办方与办理记录
-/
def check_e5abfe534a05_18 : Rule :=
  ⟨"城乡建设领域的工程测量活动，与房屋产权、产籍相关的房屋面积的测量，执行", "国务院住房城乡建设主管部门和测绘地理信息主管部门", .listed, "组织编制的测量技术规范"⟩
theorem rule_e5abfe534a05_18 (e : Evidence) :
    recorded check_e5abfe534a05_18 e = true ↔ e.inScope check_e5abfe534a05_18.context = true ∧
      e.sameMatter = true ∧ required check_e5abfe534a05_18 e :=
  recorded_iff check_e5abfe534a05_18 e
example : tests check_e5abfe534a05_18 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
