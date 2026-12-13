import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《天津市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd
原文节选
第十一条（节选）　市人民代表大会常务委员会代表工作机构
本地机关的归属和特定职务
-/
def jurisdiction_6d1388a5ca37_11 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会代表工作机构" ∧ level ∈ ["市"])
theorem rule_6d1388a5ca37_11 (withinArea : Bool) (body seat level : String) :
    jurisdiction_6d1388a5ca37_11 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会代表工作机构" ∧ level ∈ ["市"] := by
  simp [jurisdiction_6d1388a5ca37_11]
example : jurisdiction_6d1388a5ca37_11 true "人民代表大会" "常务委员会代表工作机构" "市" = true := by decide
example : jurisdiction_6d1388a5ca37_11 true "人民代表大会" "常务委员会代表工作机构" "其他层级" = false := by decide
example : jurisdiction_6d1388a5ca37_11 true "人民代表大会" "其他职务" "市" = false := by decide
example : jurisdiction_6d1388a5ca37_11 false "人民代表大会" "常务委员会代表工作机构" "市" = false := by decide

/- 《天津市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd
原文节选
第十三条（节选）　市人民代表大会
地方机关的辖区与机构类别
-/
def jurisdiction_6d1388a5ca37_13 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["市"])
theorem rule_6d1388a5ca37_13 (withinArea : Bool) (body seat level : String) :
    jurisdiction_6d1388a5ca37_13 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["市"] := by
  simp [jurisdiction_6d1388a5ca37_13]
example : jurisdiction_6d1388a5ca37_13 true "人民代表大会" "机关本身" "市" = true := by decide
example : jurisdiction_6d1388a5ca37_13 true "人民代表大会" "机关本身" "其他层级" = false := by decide
example : jurisdiction_6d1388a5ca37_13 true "人民代表大会" "其他职务" "市" = false := by decide
example : jurisdiction_6d1388a5ca37_13 false "人民代表大会" "机关本身" "市" = false := by decide

/- 《天津市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe413ee2e03
原文节选
第二十三条（节选）　市人大常委会组成人员
本地机关的归属和特定职务
-/
def jurisdiction_989fe93b7488_23 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会组成人员" ∧ level ∈ ["市"])
theorem rule_989fe93b7488_23 (withinArea : Bool) (body seat level : String) :
    jurisdiction_989fe93b7488_23 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会组成人员" ∧ level ∈ ["市"] := by
  simp [jurisdiction_989fe93b7488_23]
example : jurisdiction_989fe93b7488_23 true "人民代表大会" "常委会组成人员" "市" = true := by decide
example : jurisdiction_989fe93b7488_23 true "人民代表大会" "常委会组成人员" "其他层级" = false := by decide
example : jurisdiction_989fe93b7488_23 true "人民代表大会" "其他职务" "市" = false := by decide
example : jurisdiction_989fe93b7488_23 false "人民代表大会" "常委会组成人员" "市" = false := by decide

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第四条（节选）　区人民代表大会代表
本地机关的归属和特定职务
-/
def jurisdiction_6c08b68ed8d9_4 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["区"])
theorem rule_6c08b68ed8d9_4 (withinArea : Bool) (body seat level : String) :
    jurisdiction_6c08b68ed8d9_4 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["区"] := by
  simp [jurisdiction_6c08b68ed8d9_4]
example : jurisdiction_6c08b68ed8d9_4 true "人民代表大会" "代表" "区" = true := by decide
example : jurisdiction_6c08b68ed8d9_4 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_6c08b68ed8d9_4 true "人民代表大会" "其他职务" "区" = false := by decide
example : jurisdiction_6c08b68ed8d9_4 false "人民代表大会" "代表" "区" = false := by decide

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第四十二条（节选）　市人民代表大会常务委员会
本地机关的归属和特定职务
-/
def jurisdiction_2f5eb3d9452c_42 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["市"])
theorem rule_2f5eb3d9452c_42 (withinArea : Bool) (body seat level : String) :
    jurisdiction_2f5eb3d9452c_42 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["市"] := by
  simp [jurisdiction_2f5eb3d9452c_42]
example : jurisdiction_2f5eb3d9452c_42 true "人民代表大会" "常务委员会" "市" = true := by decide
example : jurisdiction_2f5eb3d9452c_42 true "人民代表大会" "常务委员会" "其他层级" = false := by decide
example : jurisdiction_2f5eb3d9452c_42 true "人民代表大会" "其他职务" "市" = false := by decide
example : jurisdiction_2f5eb3d9452c_42 false "人民代表大会" "常务委员会" "市" = false := by decide

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第十六条（节选）　本级人民代表大会专门委员会组成人员
本地机关的归属和特定职务
-/
def jurisdiction_05ecc0f8c64e_16 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "专门委员会组成人员" ∧ level ∈ ["本级"])
theorem rule_05ecc0f8c64e_16 (withinArea : Bool) (body seat level : String) :
    jurisdiction_05ecc0f8c64e_16 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "专门委员会组成人员" ∧ level ∈ ["本级"] := by
  simp [jurisdiction_05ecc0f8c64e_16]
example : jurisdiction_05ecc0f8c64e_16 true "人民代表大会" "专门委员会组成人员" "本级" = true := by decide
example : jurisdiction_05ecc0f8c64e_16 true "人民代表大会" "专门委员会组成人员" "其他层级" = false := by decide
example : jurisdiction_05ecc0f8c64e_16 true "人民代表大会" "其他职务" "本级" = false := by decide
example : jurisdiction_05ecc0f8c64e_16 false "人民代表大会" "专门委员会组成人员" "本级" = false := by decide

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第二十八条（节选）　市人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_e3ecc4fc9aeb_28 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"])
theorem rule_e3ecc4fc9aeb_28 (withinArea : Bool) (body seat level : String) :
    jurisdiction_e3ecc4fc9aeb_28 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"] := by
  simp [jurisdiction_e3ecc4fc9aeb_28]
example : jurisdiction_e3ecc4fc9aeb_28 true "人民政府" "机关本身" "市" = true := by decide
example : jurisdiction_e3ecc4fc9aeb_28 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_e3ecc4fc9aeb_28 true "人民政府" "其他职务" "市" = false := by decide
example : jurisdiction_e3ecc4fc9aeb_28 false "人民政府" "机关本身" "市" = false := by decide

/- 《天津市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a
原文节选
第二十五条（节选）　市人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_630fae7820ff_25 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"])
theorem rule_630fae7820ff_25 (withinArea : Bool) (body seat level : String) :
    jurisdiction_630fae7820ff_25 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"] := by
  simp [jurisdiction_630fae7820ff_25]
example : jurisdiction_630fae7820ff_25 true "人民政府" "机关本身" "市" = true := by decide
example : jurisdiction_630fae7820ff_25 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_630fae7820ff_25 true "人民政府" "其他职务" "市" = false := by decide
example : jurisdiction_630fae7820ff_25 false "人民政府" "机关本身" "市" = false := by decide

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第十八条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_f1feda06fcc4_18 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_f1feda06fcc4_18 (withinArea : Bool) (body seat level : String) :
    jurisdiction_f1feda06fcc4_18 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_f1feda06fcc4_18]
example : jurisdiction_f1feda06fcc4_18 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_f1feda06fcc4_18 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_f1feda06fcc4_18 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_f1feda06fcc4_18 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文节选
第十七条（节选）　各级人民政府行政首长
本地机关的归属和特定职务
-/
def jurisdiction_9a1738c56eb8_17 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "行政首长" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_9a1738c56eb8_17 (withinArea : Bool) (body seat level : String) :
    jurisdiction_9a1738c56eb8_17 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "行政首长" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_9a1738c56eb8_17]
example : jurisdiction_9a1738c56eb8_17 true "人民政府" "行政首长" "乡级" = true := by decide
example : jurisdiction_9a1738c56eb8_17 true "人民政府" "行政首长" "其他层级" = false := by decide
example : jurisdiction_9a1738c56eb8_17 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_9a1738c56eb8_17 false "人民政府" "行政首长" "乡级" = false := by decide

end LocalLaw.Supplement
