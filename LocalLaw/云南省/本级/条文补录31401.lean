import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第三十五条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_7a5747c9611a_35 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_7a5747c9611a_35 (withinArea : Bool) (body seat level : String) :
    jurisdiction_7a5747c9611a_35 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_7a5747c9611a_35]
example : jurisdiction_7a5747c9611a_35 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_7a5747c9611a_35 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_7a5747c9611a_35 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_7a5747c9611a_35 false "人民政府" "机关本身" "省" = false := by decide

/- 《云南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190389da1c64849
原文节选
第二十六条（节选）　省人民政府公安机关
本地机关的归属和特定职务
-/
def jurisdiction_78a7762085a8_26 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "公安机关" ∧ level ∈ ["省"])
theorem rule_78a7762085a8_26 (withinArea : Bool) (body seat level : String) :
    jurisdiction_78a7762085a8_26 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "公安机关" ∧ level ∈ ["省"] := by
  simp [jurisdiction_78a7762085a8_26]
example : jurisdiction_78a7762085a8_26 true "人民政府" "公安机关" "省" = true := by decide
example : jurisdiction_78a7762085a8_26 true "人民政府" "公安机关" "其他层级" = false := by decide
example : jurisdiction_78a7762085a8_26 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_78a7762085a8_26 false "人民政府" "公安机关" "省" = false := by decide

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第十三条（节选）　县级人大常委会
本地机关的归属和特定职务
-/
def jurisdiction_dbd3652ddcc7_13 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会" ∧ level ∈ ["县级"])
theorem rule_dbd3652ddcc7_13 (withinArea : Bool) (body seat level : String) :
    jurisdiction_dbd3652ddcc7_13 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会" ∧ level ∈ ["县级"] := by
  simp [jurisdiction_dbd3652ddcc7_13]
example : jurisdiction_dbd3652ddcc7_13 true "人民代表大会" "常委会" "县级" = true := by decide
example : jurisdiction_dbd3652ddcc7_13 true "人民代表大会" "常委会" "其他层级" = false := by decide
example : jurisdiction_dbd3652ddcc7_13 true "人民代表大会" "其他职务" "县级" = false := by decide
example : jurisdiction_dbd3652ddcc7_13 false "人民代表大会" "常委会" "县级" = false := by decide

/- 《云南省县级以上地方各级人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1c0e720b2
原文节选
第九条（节选）　县级以上地方各级人大常委会代表工作机构
县级以上机关的属地与职能
-/
def jurisdiction_e934690c6559_9 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会代表工作机构" ∧ level ∈ ["县级", "地级", "省级"])
theorem rule_e934690c6559_9 (withinArea : Bool) (body seat level : String) :
    jurisdiction_e934690c6559_9 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会代表工作机构" ∧ level ∈ ["县级", "地级", "省级"] := by
  simp [jurisdiction_e934690c6559_9]
example : jurisdiction_e934690c6559_9 true "人民代表大会" "常委会代表工作机构" "县级" = true := by decide
example : jurisdiction_e934690c6559_9 true "人民代表大会" "常委会代表工作机构" "其他层级" = false := by decide
example : jurisdiction_e934690c6559_9 true "人民代表大会" "其他职务" "县级" = false := by decide
example : jurisdiction_e934690c6559_9 false "人民代表大会" "常委会代表工作机构" "县级" = false := by decide

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第十三条（节选）　县级以上人民代表大会常务委员会
县级以上机关的属地与职能
-/
def jurisdiction_82e591382a37_13 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["县级", "地级", "省级"])
theorem rule_82e591382a37_13 (withinArea : Bool) (body seat level : String) :
    jurisdiction_82e591382a37_13 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["县级", "地级", "省级"] := by
  simp [jurisdiction_82e591382a37_13]
example : jurisdiction_82e591382a37_13 true "人民代表大会" "常务委员会" "县级" = true := by decide
example : jurisdiction_82e591382a37_13 true "人民代表大会" "常务委员会" "其他层级" = false := by decide
example : jurisdiction_82e591382a37_13 true "人民代表大会" "其他职务" "县级" = false := by decide
example : jurisdiction_82e591382a37_13 false "人民代表大会" "常务委员会" "县级" = false := by decide

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第五十二条（节选）　本级人民代表大会常务委员会
本地机关的归属和特定职务
-/
def jurisdiction_82e591382a37_52 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["本级"])
theorem rule_82e591382a37_52 (withinArea : Bool) (body seat level : String) :
    jurisdiction_82e591382a37_52 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["本级"] := by
  simp [jurisdiction_82e591382a37_52]
example : jurisdiction_82e591382a37_52 true "人民代表大会" "常务委员会" "本级" = true := by decide
example : jurisdiction_82e591382a37_52 true "人民代表大会" "常务委员会" "其他层级" = false := by decide
example : jurisdiction_82e591382a37_52 true "人民代表大会" "其他职务" "本级" = false := by decide
example : jurisdiction_82e591382a37_52 false "人民代表大会" "常务委员会" "本级" = false := by decide

/- 《云南省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd1f261be4
原文节选
第五条（节选）　市人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_68a1d5296313_5 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"])
theorem rule_68a1d5296313_5 (withinArea : Bool) (body seat level : String) :
    jurisdiction_68a1d5296313_5 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"] := by
  simp [jurisdiction_68a1d5296313_5]
example : jurisdiction_68a1d5296313_5 true "人民政府" "机关本身" "市" = true := by decide
example : jurisdiction_68a1d5296313_5 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_68a1d5296313_5 true "人民政府" "其他职务" "市" = false := by decide
example : jurisdiction_68a1d5296313_5 false "人民政府" "机关本身" "市" = false := by decide

/- 《云南省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd1f261be4
原文节选
第十五条（节选）　市人民政府有关部门
本地机关的归属和特定职务
-/
def jurisdiction_68a1d5296313_15 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "有关部门" ∧ level ∈ ["市"])
theorem rule_68a1d5296313_15 (withinArea : Bool) (body seat level : String) :
    jurisdiction_68a1d5296313_15 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "有关部门" ∧ level ∈ ["市"] := by
  simp [jurisdiction_68a1d5296313_15]
example : jurisdiction_68a1d5296313_15 true "人民政府" "有关部门" "市" = true := by decide
example : jurisdiction_68a1d5296313_15 true "人民政府" "有关部门" "其他层级" = false := by decide
example : jurisdiction_68a1d5296313_15 true "人民政府" "其他职务" "市" = false := by decide
example : jurisdiction_68a1d5296313_15 false "人民政府" "有关部门" "市" = false := by decide

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第八条（节选）　各级人民政府主要负责人
本地机关的归属和特定职务
-/
def jurisdiction_0495550ab552_8 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "主要负责人" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_0495550ab552_8 (withinArea : Bool) (body seat level : String) :
    jurisdiction_0495550ab552_8 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "主要负责人" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_0495550ab552_8]
example : jurisdiction_0495550ab552_8 true "人民政府" "主要负责人" "乡级" = true := by decide
example : jurisdiction_0495550ab552_8 true "人民政府" "主要负责人" "其他层级" = false := by decide
example : jurisdiction_0495550ab552_8 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_0495550ab552_8 false "人民政府" "主要负责人" "乡级" = false := by decide

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第五十一条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_646339c1cae0_51 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_646339c1cae0_51 (withinArea : Bool) (body seat level : String) :
    jurisdiction_646339c1cae0_51 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_646339c1cae0_51]
example : jurisdiction_646339c1cae0_51 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_646339c1cae0_51 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_646339c1cae0_51 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_646339c1cae0_51 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第三十五条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_0b7bf317dc4a_35 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_0b7bf317dc4a_35 (withinArea : Bool) (body seat level : String) :
    jurisdiction_0b7bf317dc4a_35 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_0b7bf317dc4a_35]
example : jurisdiction_0b7bf317dc4a_35 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_0b7bf317dc4a_35 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_0b7bf317dc4a_35 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_0b7bf317dc4a_35 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《云南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940a9bd435b0
原文节选
第二十条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_44be6c3b5df0_20 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_44be6c3b5df0_20 (withinArea : Bool) (body seat level : String) :
    jurisdiction_44be6c3b5df0_20 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_44be6c3b5df0_20]
example : jurisdiction_44be6c3b5df0_20 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_44be6c3b5df0_20 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_44be6c3b5df0_20 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_44be6c3b5df0_20 false "人民政府" "机关本身" "省" = false := by decide

/- 《云南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c56c16f70
原文节选
第三条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_c082dad216e7_3 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_c082dad216e7_3 (withinArea : Bool) (body seat level : String) :
    jurisdiction_c082dad216e7_3 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_c082dad216e7_3]
example : jurisdiction_c082dad216e7_3 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_c082dad216e7_3 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_c082dad216e7_3 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_c082dad216e7_3 false "人民政府" "机关本身" "乡级" = false := by decide

end LocalLaw.Supplement
