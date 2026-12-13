import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第三十一条（节选）　本级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_9b97a36c3f65_31 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["本级"])
theorem rule_9b97a36c3f65_31 (withinArea : Bool) (body seat level : String) :
    jurisdiction_9b97a36c3f65_31 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["本级"] := by
  simp [jurisdiction_9b97a36c3f65_31]
example : jurisdiction_9b97a36c3f65_31 true "人民政府" "机关本身" "本级" = true := by decide
example : jurisdiction_9b97a36c3f65_31 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_9b97a36c3f65_31 true "人民政府" "其他职务" "本级" = false := by decide
example : jurisdiction_9b97a36c3f65_31 false "人民政府" "机关本身" "本级" = false := by decide

/- 《青海省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ec2bd640847
原文节选
第七十二条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_442e73224606_72 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_442e73224606_72 (withinArea : Bool) (body seat level : String) :
    jurisdiction_442e73224606_72 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_442e73224606_72]
example : jurisdiction_442e73224606_72 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_442e73224606_72 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_442e73224606_72 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_442e73224606_72 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《青海省人大常委会同省人民代表大会代表的联系办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f567923599
原文节选
第四条（节选）　省人大代表
本地机关的归属和特定职务
-/
def jurisdiction_aab7dead4818_4 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["省"])
theorem rule_aab7dead4818_4 (withinArea : Bool) (body seat level : String) :
    jurisdiction_aab7dead4818_4 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["省"] := by
  simp [jurisdiction_aab7dead4818_4]
example : jurisdiction_aab7dead4818_4 true "人民代表大会" "代表" "省" = true := by decide
example : jurisdiction_aab7dead4818_4 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_aab7dead4818_4 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_aab7dead4818_4 false "人民代表大会" "代表" "省" = false := by decide

/- 《青海省人大常委会同省人民代表大会代表的联系办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f567923599
原文节选
第十一条（节选）　省人大代表
本地机关的归属和特定职务
-/
def jurisdiction_aab7dead4818_11 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["省"])
theorem rule_aab7dead4818_11 (withinArea : Bool) (body seat level : String) :
    jurisdiction_aab7dead4818_11 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["省"] := by
  simp [jurisdiction_aab7dead4818_11]
example : jurisdiction_aab7dead4818_11 true "人民代表大会" "代表" "省" = true := by decide
example : jurisdiction_aab7dead4818_11 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_aab7dead4818_11 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_aab7dead4818_11 false "人民代表大会" "代表" "省" = false := by decide

/- 《青海省人大常委会同省人民代表大会代表的联系办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f567923599
原文节选
第十三条（节选）　省人大常委会
本地机关的归属和特定职务
-/
def jurisdiction_aab7dead4818_13 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会" ∧ level ∈ ["省"])
theorem rule_aab7dead4818_13 (withinArea : Bool) (body seat level : String) :
    jurisdiction_aab7dead4818_13 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会" ∧ level ∈ ["省"] := by
  simp [jurisdiction_aab7dead4818_13]
example : jurisdiction_aab7dead4818_13 true "人民代表大会" "常委会" "省" = true := by decide
example : jurisdiction_aab7dead4818_13 true "人民代表大会" "常委会" "其他层级" = false := by decide
example : jurisdiction_aab7dead4818_13 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_aab7dead4818_13 false "人民代表大会" "常委会" "省" = false := by decide

/- 《青海省人大常委会同省人民代表大会代表的联系办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f567923599
原文节选
第二十二条（节选）　省人大常委会
本地机关的归属和特定职务
-/
def jurisdiction_aab7dead4818_22 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会" ∧ level ∈ ["省"])
theorem rule_aab7dead4818_22 (withinArea : Bool) (body seat level : String) :
    jurisdiction_aab7dead4818_22 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会" ∧ level ∈ ["省"] := by
  simp [jurisdiction_aab7dead4818_22]
example : jurisdiction_aab7dead4818_22 true "人民代表大会" "常委会" "省" = true := by decide
example : jurisdiction_aab7dead4818_22 true "人民代表大会" "常委会" "其他层级" = false := by decide
example : jurisdiction_aab7dead4818_22 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_aab7dead4818_22 false "人民代表大会" "常委会" "省" = false := by decide

/- 《青海省人民代表大会代表履职管理办法（试行）》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658a1f30780e20
原文节选
第一条（节选）　省人民代表大会代表
本地机关的归属和特定职务
-/
def jurisdiction_a595edca2ff9_1 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["省"])
theorem rule_a595edca2ff9_1 (withinArea : Bool) (body seat level : String) :
    jurisdiction_a595edca2ff9_1 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["省"] := by
  simp [jurisdiction_a595edca2ff9_1]
example : jurisdiction_a595edca2ff9_1 true "人民代表大会" "代表" "省" = true := by decide
example : jurisdiction_a595edca2ff9_1 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_a595edca2ff9_1 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_a595edca2ff9_1 false "人民代表大会" "代表" "省" = false := by decide

/- 《青海省人民代表大会代表履职管理办法（试行）》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658a1f30780e20
原文节选
第二条（节选）　省人大常委会
本地机关的归属和特定职务
-/
def jurisdiction_a595edca2ff9_2 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会" ∧ level ∈ ["省"])
theorem rule_a595edca2ff9_2 (withinArea : Bool) (body seat level : String) :
    jurisdiction_a595edca2ff9_2 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会" ∧ level ∈ ["省"] := by
  simp [jurisdiction_a595edca2ff9_2]
example : jurisdiction_a595edca2ff9_2 true "人民代表大会" "常委会" "省" = true := by decide
example : jurisdiction_a595edca2ff9_2 true "人民代表大会" "常委会" "其他层级" = false := by decide
example : jurisdiction_a595edca2ff9_2 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_a595edca2ff9_2 false "人民代表大会" "常委会" "省" = false := by decide

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第六条（节选）　省人大专门委员会
本地机关的归属和特定职务
-/
def jurisdiction_68dd06430c95_6 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "专门委员会" ∧ level ∈ ["省"])
theorem rule_68dd06430c95_6 (withinArea : Bool) (body seat level : String) :
    jurisdiction_68dd06430c95_6 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "专门委员会" ∧ level ∈ ["省"] := by
  simp [jurisdiction_68dd06430c95_6]
example : jurisdiction_68dd06430c95_6 true "人民代表大会" "专门委员会" "省" = true := by decide
example : jurisdiction_68dd06430c95_6 true "人民代表大会" "专门委员会" "其他层级" = false := by decide
example : jurisdiction_68dd06430c95_6 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_68dd06430c95_6 false "人民代表大会" "专门委员会" "省" = false := by decide

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第七条（节选）　省政府组成人员
本地机关的归属和特定职务
-/
def jurisdiction_68dd06430c95_7 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "组成人员" ∧ level ∈ ["省"])
theorem rule_68dd06430c95_7 (withinArea : Bool) (body seat level : String) :
    jurisdiction_68dd06430c95_7 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "组成人员" ∧ level ∈ ["省"] := by
  simp [jurisdiction_68dd06430c95_7]
example : jurisdiction_68dd06430c95_7 true "人民政府" "组成人员" "省" = true := by decide
example : jurisdiction_68dd06430c95_7 true "人民政府" "组成人员" "其他层级" = false := by decide
example : jurisdiction_68dd06430c95_7 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_68dd06430c95_7 false "人民政府" "组成人员" "省" = false := by decide

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第九条（节选）　省监察委员会副主任
本地机关的归属和特定职务
-/
def jurisdiction_68dd06430c95_9 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "监察委员会" ∧ seat = "副主任" ∧ level ∈ ["省"])
theorem rule_68dd06430c95_9 (withinArea : Bool) (body seat level : String) :
    jurisdiction_68dd06430c95_9 withinArea body seat level = true ↔ withinArea = true ∧ body = "监察委员会" ∧ seat = "副主任" ∧ level ∈ ["省"] := by
  simp [jurisdiction_68dd06430c95_9]
example : jurisdiction_68dd06430c95_9 true "监察委员会" "副主任" "省" = true := by decide
example : jurisdiction_68dd06430c95_9 true "监察委员会" "副主任" "其他层级" = false := by decide
example : jurisdiction_68dd06430c95_9 true "监察委员会" "其他职务" "省" = false := by decide
example : jurisdiction_68dd06430c95_9 false "监察委员会" "副主任" "省" = false := by decide

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第十一条（节选）　省人民检察院副检察长
本地机关的归属和特定职务
-/
def jurisdiction_68dd06430c95_11 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民检察院" ∧ seat = "副检察长" ∧ level ∈ ["省"])
theorem rule_68dd06430c95_11 (withinArea : Bool) (body seat level : String) :
    jurisdiction_68dd06430c95_11 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民检察院" ∧ seat = "副检察长" ∧ level ∈ ["省"] := by
  simp [jurisdiction_68dd06430c95_11]
example : jurisdiction_68dd06430c95_11 true "人民检察院" "副检察长" "省" = true := by decide
example : jurisdiction_68dd06430c95_11 true "人民检察院" "副检察长" "其他层级" = false := by decide
example : jurisdiction_68dd06430c95_11 true "人民检察院" "其他职务" "省" = false := by decide
example : jurisdiction_68dd06430c95_11 false "人民检察院" "副检察长" "省" = false := by decide

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第十二条（节选）　省人大常委会组成人员
本地机关的归属和特定职务
-/
def jurisdiction_68dd06430c95_12 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会组成人员" ∧ level ∈ ["省"])
theorem rule_68dd06430c95_12 (withinArea : Bool) (body seat level : String) :
    jurisdiction_68dd06430c95_12 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会组成人员" ∧ level ∈ ["省"] := by
  simp [jurisdiction_68dd06430c95_12]
example : jurisdiction_68dd06430c95_12 true "人民代表大会" "常委会组成人员" "省" = true := by decide
example : jurisdiction_68dd06430c95_12 true "人民代表大会" "常委会组成人员" "其他层级" = false := by decide
example : jurisdiction_68dd06430c95_12 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_68dd06430c95_12 false "人民代表大会" "常委会组成人员" "省" = false := by decide

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第十三条（节选）　省政府组成人员
本地机关的归属和特定职务
-/
def jurisdiction_68dd06430c95_13 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "组成人员" ∧ level ∈ ["省"])
theorem rule_68dd06430c95_13 (withinArea : Bool) (body seat level : String) :
    jurisdiction_68dd06430c95_13 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "组成人员" ∧ level ∈ ["省"] := by
  simp [jurisdiction_68dd06430c95_13]
example : jurisdiction_68dd06430c95_13 true "人民政府" "组成人员" "省" = true := by decide
example : jurisdiction_68dd06430c95_13 true "人民政府" "组成人员" "其他层级" = false := by decide
example : jurisdiction_68dd06430c95_13 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_68dd06430c95_13 false "人民政府" "组成人员" "省" = false := by decide

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第二十三条（节选）　省人民检察院检察长
本地机关的归属和特定职务
-/
def jurisdiction_68dd06430c95_23 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民检察院" ∧ seat = "检察长" ∧ level ∈ ["省"])
theorem rule_68dd06430c95_23 (withinArea : Bool) (body seat level : String) :
    jurisdiction_68dd06430c95_23 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民检察院" ∧ seat = "检察长" ∧ level ∈ ["省"] := by
  simp [jurisdiction_68dd06430c95_23]
example : jurisdiction_68dd06430c95_23 true "人民检察院" "检察长" "省" = true := by decide
example : jurisdiction_68dd06430c95_23 true "人民检察院" "检察长" "其他层级" = false := by decide
example : jurisdiction_68dd06430c95_23 true "人民检察院" "其他职务" "省" = false := by decide
example : jurisdiction_68dd06430c95_23 false "人民检察院" "检察长" "省" = false := by decide

/- 《青海省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0f6a3492078
原文节选
第十七条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_00325e101a4f_17 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_00325e101a4f_17 (withinArea : Bool) (body seat level : String) :
    jurisdiction_00325e101a4f_17 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_00325e101a4f_17]
example : jurisdiction_00325e101a4f_17 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_00325e101a4f_17 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_00325e101a4f_17 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_00325e101a4f_17 false "人民政府" "机关本身" "省" = false := by decide

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第七条（节选）　本级人民代表大会代表
本地机关的归属和特定职务
-/
def jurisdiction_3f133be2ef77_7 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["本级"])
theorem rule_3f133be2ef77_7 (withinArea : Bool) (body seat level : String) :
    jurisdiction_3f133be2ef77_7 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["本级"] := by
  simp [jurisdiction_3f133be2ef77_7]
example : jurisdiction_3f133be2ef77_7 true "人民代表大会" "代表" "本级" = true := by decide
example : jurisdiction_3f133be2ef77_7 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_3f133be2ef77_7 true "人民代表大会" "其他职务" "本级" = false := by decide
example : jurisdiction_3f133be2ef77_7 false "人民代表大会" "代表" "本级" = false := by decide

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第三十九条（节选）　上一级人民代表大会代表
本地机关的归属和特定职务
-/
def jurisdiction_3f133be2ef77_39 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["上一级"])
theorem rule_3f133be2ef77_39 (withinArea : Bool) (body seat level : String) :
    jurisdiction_3f133be2ef77_39 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["上一级"] := by
  simp [jurisdiction_3f133be2ef77_39]
example : jurisdiction_3f133be2ef77_39 true "人民代表大会" "代表" "上一级" = true := by decide
example : jurisdiction_3f133be2ef77_39 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_3f133be2ef77_39 true "人民代表大会" "其他职务" "上一级" = false := by decide
example : jurisdiction_3f133be2ef77_39 false "人民代表大会" "代表" "上一级" = false := by decide

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第五十三条（节选）　上一级人民代表大会代表
本地机关的归属和特定职务
-/
def jurisdiction_3f133be2ef77_53 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["上一级"])
theorem rule_3f133be2ef77_53 (withinArea : Bool) (body seat level : String) :
    jurisdiction_3f133be2ef77_53 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["上一级"] := by
  simp [jurisdiction_3f133be2ef77_53]
example : jurisdiction_3f133be2ef77_53 true "人民代表大会" "代表" "上一级" = true := by decide
example : jurisdiction_3f133be2ef77_53 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_3f133be2ef77_53 true "人民代表大会" "其他职务" "上一级" = false := by decide
example : jurisdiction_3f133be2ef77_53 false "人民代表大会" "代表" "上一级" = false := by decide

end LocalLaw.Supplement
