import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《江西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc123f493418
原文节选
第三十二条（节选）　省人民政府药品监督管理部门
本地机关的归属和特定职务
-/
def jurisdiction_6d8b49744c72_32 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "药品监督管理部门" ∧ level ∈ ["省"])
theorem rule_6d8b49744c72_32 (withinArea : Bool) (body seat level : String) :
    jurisdiction_6d8b49744c72_32 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "药品监督管理部门" ∧ level ∈ ["省"] := by
  simp [jurisdiction_6d8b49744c72_32]
example : jurisdiction_6d8b49744c72_32 true "人民政府" "药品监督管理部门" "省" = true := by decide
example : jurisdiction_6d8b49744c72_32 true "人民政府" "药品监督管理部门" "其他层级" = false := by decide
example : jurisdiction_6d8b49744c72_32 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_6d8b49744c72_32 false "人民政府" "药品监督管理部门" "省" = false := by decide

/- 《江西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc123f493418
原文节选
第三十三条（节选）　省人民政府药品监督管理部门
本地机关的归属和特定职务
-/
def jurisdiction_6d8b49744c72_33 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "药品监督管理部门" ∧ level ∈ ["省"])
theorem rule_6d8b49744c72_33 (withinArea : Bool) (body seat level : String) :
    jurisdiction_6d8b49744c72_33 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "药品监督管理部门" ∧ level ∈ ["省"] := by
  simp [jurisdiction_6d8b49744c72_33]
example : jurisdiction_6d8b49744c72_33 true "人民政府" "药品监督管理部门" "省" = true := by decide
example : jurisdiction_6d8b49744c72_33 true "人民政府" "药品监督管理部门" "其他层级" = false := by decide
example : jurisdiction_6d8b49744c72_33 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_6d8b49744c72_33 false "人民政府" "药品监督管理部门" "省" = false := by decide

/- 《江西省人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862f9312205
原文节选
第二条（节选）　省人民代表大会常务委员会主任
本地机关的归属和特定职务
-/
def jurisdiction_cd2936a0c4cb_2 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会主任" ∧ level ∈ ["省"])
theorem rule_cd2936a0c4cb_2 (withinArea : Bool) (body seat level : String) :
    jurisdiction_cd2936a0c4cb_2 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会主任" ∧ level ∈ ["省"] := by
  simp [jurisdiction_cd2936a0c4cb_2]
example : jurisdiction_cd2936a0c4cb_2 true "人民代表大会" "常务委员会主任" "省" = true := by decide
example : jurisdiction_cd2936a0c4cb_2 true "人民代表大会" "常务委员会主任" "其他层级" = false := by decide
example : jurisdiction_cd2936a0c4cb_2 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_cd2936a0c4cb_2 false "人民代表大会" "常务委员会主任" "省" = false := by decide

/- 《江西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad
原文节选
第十三条（节选）　省人民政府农业农村主管部门
本地机关的归属和特定职务
-/
def jurisdiction_71ae564d8fc3_13 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "农业农村主管部门" ∧ level ∈ ["省"])
theorem rule_71ae564d8fc3_13 (withinArea : Bool) (body seat level : String) :
    jurisdiction_71ae564d8fc3_13 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "农业农村主管部门" ∧ level ∈ ["省"] := by
  simp [jurisdiction_71ae564d8fc3_13]
example : jurisdiction_71ae564d8fc3_13 true "人民政府" "农业农村主管部门" "省" = true := by decide
example : jurisdiction_71ae564d8fc3_13 true "人民政府" "农业农村主管部门" "其他层级" = false := by decide
example : jurisdiction_71ae564d8fc3_13 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_71ae564d8fc3_13 false "人民政府" "农业农村主管部门" "省" = false := by decide

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文节选
第九条（节选）　省人民政府农业农村主管部门
本地机关的归属和特定职务
-/
def jurisdiction_e318118f0e45_9 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "农业农村主管部门" ∧ level ∈ ["省"])
theorem rule_e318118f0e45_9 (withinArea : Bool) (body seat level : String) :
    jurisdiction_e318118f0e45_9 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "农业农村主管部门" ∧ level ∈ ["省"] := by
  simp [jurisdiction_e318118f0e45_9]
example : jurisdiction_e318118f0e45_9 true "人民政府" "农业农村主管部门" "省" = true := by decide
example : jurisdiction_e318118f0e45_9 true "人民政府" "农业农村主管部门" "其他层级" = false := by decide
example : jurisdiction_e318118f0e45_9 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_e318118f0e45_9 false "人民政府" "农业农村主管部门" "省" = false := by decide

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第十三条（节选）　本级人民代表大会代表
本地机关的归属和特定职务
-/
def jurisdiction_a29e12877af3_13 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["本级"])
theorem rule_a29e12877af3_13 (withinArea : Bool) (body seat level : String) :
    jurisdiction_a29e12877af3_13 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["本级"] := by
  simp [jurisdiction_a29e12877af3_13]
example : jurisdiction_a29e12877af3_13 true "人民代表大会" "代表" "本级" = true := by decide
example : jurisdiction_a29e12877af3_13 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_a29e12877af3_13 true "人民代表大会" "其他职务" "本级" = false := by decide
example : jurisdiction_a29e12877af3_13 false "人民代表大会" "代表" "本级" = false := by decide

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第七条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_16bc05201aec_7 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_16bc05201aec_7 (withinArea : Bool) (body seat level : String) :
    jurisdiction_16bc05201aec_7 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_16bc05201aec_7]
example : jurisdiction_16bc05201aec_7 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_16bc05201aec_7 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_16bc05201aec_7 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_16bc05201aec_7 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第二十八条（节选）　各级人民政府行政首长
本地机关的归属和特定职务
-/
def jurisdiction_b5d1a5ca8b9e_28 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "行政首长" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_b5d1a5ca8b9e_28 (withinArea : Bool) (body seat level : String) :
    jurisdiction_b5d1a5ca8b9e_28 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "行政首长" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_b5d1a5ca8b9e_28]
example : jurisdiction_b5d1a5ca8b9e_28 true "人民政府" "行政首长" "乡级" = true := by decide
example : jurisdiction_b5d1a5ca8b9e_28 true "人民政府" "行政首长" "其他层级" = false := by decide
example : jurisdiction_b5d1a5ca8b9e_28 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_b5d1a5ca8b9e_28 false "人民政府" "行政首长" "乡级" = false := by decide

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文节选
第四条（节选）　各级人民政府行政首长
本地机关的归属和特定职务
-/
def jurisdiction_71cb889bf1d7_4 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "行政首长" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_71cb889bf1d7_4 (withinArea : Bool) (body seat level : String) :
    jurisdiction_71cb889bf1d7_4 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "行政首长" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_71cb889bf1d7_4]
example : jurisdiction_71cb889bf1d7_4 true "人民政府" "行政首长" "乡级" = true := by decide
example : jurisdiction_71cb889bf1d7_4 true "人民政府" "行政首长" "其他层级" = false := by decide
example : jurisdiction_71cb889bf1d7_4 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_71cb889bf1d7_4 false "人民政府" "行政首长" "乡级" = false := by decide

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第十二条（节选）　各级人民政府主要负责人
本地机关的归属和特定职务
-/
def jurisdiction_af7a4912421b_12 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "主要负责人" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_af7a4912421b_12 (withinArea : Bool) (body seat level : String) :
    jurisdiction_af7a4912421b_12 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "主要负责人" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_af7a4912421b_12]
example : jurisdiction_af7a4912421b_12 true "人民政府" "主要负责人" "乡级" = true := by decide
example : jurisdiction_af7a4912421b_12 true "人民政府" "主要负责人" "其他层级" = false := by decide
example : jurisdiction_af7a4912421b_12 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_af7a4912421b_12 false "人民政府" "主要负责人" "乡级" = false := by decide

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
原文节选
第七条（节选）　省人民政府卫生健康主管部门
本地机关的归属和特定职务
-/
def jurisdiction_4cf6228e3d8f_7 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "卫生健康主管部门" ∧ level ∈ ["省"])
theorem rule_4cf6228e3d8f_7 (withinArea : Bool) (body seat level : String) :
    jurisdiction_4cf6228e3d8f_7 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "卫生健康主管部门" ∧ level ∈ ["省"] := by
  simp [jurisdiction_4cf6228e3d8f_7]
example : jurisdiction_4cf6228e3d8f_7 true "人民政府" "卫生健康主管部门" "省" = true := by decide
example : jurisdiction_4cf6228e3d8f_7 true "人民政府" "卫生健康主管部门" "其他层级" = false := by decide
example : jurisdiction_4cf6228e3d8f_7 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_4cf6228e3d8f_7 false "人民政府" "卫生健康主管部门" "省" = false := by decide

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第三十六条（节选）　县级以上人民代表大会常务委员会
县级以上机关的属地与职能
-/
def jurisdiction_3bed69c150c6_36 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["县级", "地级", "省级"])
theorem rule_3bed69c150c6_36 (withinArea : Bool) (body seat level : String) :
    jurisdiction_3bed69c150c6_36 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["县级", "地级", "省级"] := by
  simp [jurisdiction_3bed69c150c6_36]
example : jurisdiction_3bed69c150c6_36 true "人民代表大会" "常务委员会" "县级" = true := by decide
example : jurisdiction_3bed69c150c6_36 true "人民代表大会" "常务委员会" "其他层级" = false := by decide
example : jurisdiction_3bed69c150c6_36 true "人民代表大会" "其他职务" "县级" = false := by decide
example : jurisdiction_3bed69c150c6_36 false "人民代表大会" "常务委员会" "县级" = false := by decide

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第二十八条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_ec50cc93b5b7_28 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_ec50cc93b5b7_28 (withinArea : Bool) (body seat level : String) :
    jurisdiction_ec50cc93b5b7_28 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_ec50cc93b5b7_28]
example : jurisdiction_ec50cc93b5b7_28 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_ec50cc93b5b7_28 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_ec50cc93b5b7_28 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_ec50cc93b5b7_28 false "人民政府" "机关本身" "乡级" = false := by decide

end LocalLaw.Supplement
