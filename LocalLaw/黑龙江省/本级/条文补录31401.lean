import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文节选
第四条（节选）　乡镇人民代表大会
地方机关的辖区与机构类别
-/
def jurisdiction_a5e50f10c443_4 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"])
theorem rule_a5e50f10c443_4 (withinArea : Bool) (body seat level : String) :
    jurisdiction_a5e50f10c443_4 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_a5e50f10c443_4]
example : jurisdiction_a5e50f10c443_4 true "人民代表大会" "机关本身" "乡" = true := by decide
example : jurisdiction_a5e50f10c443_4 true "人民代表大会" "机关本身" "其他层级" = false := by decide
example : jurisdiction_a5e50f10c443_4 true "人民代表大会" "其他职务" "乡" = false := by decide
example : jurisdiction_a5e50f10c443_4 false "人民代表大会" "机关本身" "乡" = false := by decide

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文节选
第十九条（节选）　乡镇人民代表大会主席团成员
本地机关的归属和特定职务
-/
def jurisdiction_a5e50f10c443_19 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席团成员" ∧ level ∈ ["乡", "镇"])
theorem rule_a5e50f10c443_19 (withinArea : Bool) (body seat level : String) :
    jurisdiction_a5e50f10c443_19 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席团成员" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_a5e50f10c443_19]
example : jurisdiction_a5e50f10c443_19 true "人民代表大会" "主席团成员" "乡" = true := by decide
example : jurisdiction_a5e50f10c443_19 true "人民代表大会" "主席团成员" "其他层级" = false := by decide
example : jurisdiction_a5e50f10c443_19 true "人民代表大会" "其他职务" "乡" = false := by decide
example : jurisdiction_a5e50f10c443_19 false "人民代表大会" "主席团成员" "乡" = false := by decide

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文节选
第二十五条（节选）　乡镇人民代表大会主席
本地机关的归属和特定职务
-/
def jurisdiction_a5e50f10c443_25 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席" ∧ level ∈ ["乡", "镇"])
theorem rule_a5e50f10c443_25 (withinArea : Bool) (body seat level : String) :
    jurisdiction_a5e50f10c443_25 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_a5e50f10c443_25]
example : jurisdiction_a5e50f10c443_25 true "人民代表大会" "主席" "乡" = true := by decide
example : jurisdiction_a5e50f10c443_25 true "人民代表大会" "主席" "其他层级" = false := by decide
example : jurisdiction_a5e50f10c443_25 true "人民代表大会" "其他职务" "乡" = false := by decide
example : jurisdiction_a5e50f10c443_25 false "人民代表大会" "主席" "乡" = false := by decide

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
原文节选
第十四条（节选）　省人民代表大会主席团
本地机关的归属和特定职务
-/
def jurisdiction_0637f9d1bc83_14 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席团" ∧ level ∈ ["省"])
theorem rule_0637f9d1bc83_14 (withinArea : Bool) (body seat level : String) :
    jurisdiction_0637f9d1bc83_14 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席团" ∧ level ∈ ["省"] := by
  simp [jurisdiction_0637f9d1bc83_14]
example : jurisdiction_0637f9d1bc83_14 true "人民代表大会" "主席团" "省" = true := by decide
example : jurisdiction_0637f9d1bc83_14 true "人民代表大会" "主席团" "其他层级" = false := by decide
example : jurisdiction_0637f9d1bc83_14 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_0637f9d1bc83_14 false "人民代表大会" "主席团" "省" = false := by decide

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
原文节选
第十五条（节选）　省人民代表大会
地方机关的辖区与机构类别
-/
def jurisdiction_0637f9d1bc83_15 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_0637f9d1bc83_15 (withinArea : Bool) (body seat level : String) :
    jurisdiction_0637f9d1bc83_15 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_0637f9d1bc83_15]
example : jurisdiction_0637f9d1bc83_15 true "人民代表大会" "机关本身" "省" = true := by decide
example : jurisdiction_0637f9d1bc83_15 true "人民代表大会" "机关本身" "其他层级" = false := by decide
example : jurisdiction_0637f9d1bc83_15 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_0637f9d1bc83_15 false "人民代表大会" "机关本身" "省" = false := by decide

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
原文节选
第十七条（节选）　省人民代表大会主席团
本地机关的归属和特定职务
-/
def jurisdiction_0637f9d1bc83_17 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席团" ∧ level ∈ ["省"])
theorem rule_0637f9d1bc83_17 (withinArea : Bool) (body seat level : String) :
    jurisdiction_0637f9d1bc83_17 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席团" ∧ level ∈ ["省"] := by
  simp [jurisdiction_0637f9d1bc83_17]
example : jurisdiction_0637f9d1bc83_17 true "人民代表大会" "主席团" "省" = true := by decide
example : jurisdiction_0637f9d1bc83_17 true "人民代表大会" "主席团" "其他层级" = false := by decide
example : jurisdiction_0637f9d1bc83_17 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_0637f9d1bc83_17 false "人民代表大会" "主席团" "省" = false := by decide

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
原文节选
第十八条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_0637f9d1bc83_18 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_0637f9d1bc83_18 (withinArea : Bool) (body seat level : String) :
    jurisdiction_0637f9d1bc83_18 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_0637f9d1bc83_18]
example : jurisdiction_0637f9d1bc83_18 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_0637f9d1bc83_18 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_0637f9d1bc83_18 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_0637f9d1bc83_18 false "人民政府" "机关本身" "省" = false := by decide

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
原文节选
第二十三条（节选）　省人民代表大会
地方机关的辖区与机构类别
-/
def jurisdiction_0637f9d1bc83_23 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_0637f9d1bc83_23 (withinArea : Bool) (body seat level : String) :
    jurisdiction_0637f9d1bc83_23 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_0637f9d1bc83_23]
example : jurisdiction_0637f9d1bc83_23 true "人民代表大会" "机关本身" "省" = true := by decide
example : jurisdiction_0637f9d1bc83_23 true "人民代表大会" "机关本身" "其他层级" = false := by decide
example : jurisdiction_0637f9d1bc83_23 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_0637f9d1bc83_23 false "人民代表大会" "机关本身" "省" = false := by decide

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第一条（节选）　省人民代表大会
地方机关的辖区与机构类别
-/
def jurisdiction_812790524f39_1 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_812790524f39_1 (withinArea : Bool) (body seat level : String) :
    jurisdiction_812790524f39_1 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_812790524f39_1]
example : jurisdiction_812790524f39_1 true "人民代表大会" "机关本身" "省" = true := by decide
example : jurisdiction_812790524f39_1 true "人民代表大会" "机关本身" "其他层级" = false := by decide
example : jurisdiction_812790524f39_1 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_812790524f39_1 false "人民代表大会" "机关本身" "省" = false := by decide

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第五十二条（节选）　省人民代表大会
地方机关的辖区与机构类别
-/
def jurisdiction_812790524f39_52 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_812790524f39_52 (withinArea : Bool) (body seat level : String) :
    jurisdiction_812790524f39_52 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_812790524f39_52]
example : jurisdiction_812790524f39_52 true "人民代表大会" "机关本身" "省" = true := by decide
example : jurisdiction_812790524f39_52 true "人民代表大会" "机关本身" "其他层级" = false := by decide
example : jurisdiction_812790524f39_52 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_812790524f39_52 false "人民代表大会" "机关本身" "省" = false := by decide

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第九十五条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_d525f3e32ae3_95 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_d525f3e32ae3_95 (withinArea : Bool) (body seat level : String) :
    jurisdiction_d525f3e32ae3_95 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_d525f3e32ae3_95]
example : jurisdiction_d525f3e32ae3_95 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_d525f3e32ae3_95 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_d525f3e32ae3_95 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_d525f3e32ae3_95 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《黑龙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a004ad36d44b9
原文节选
第七条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_e2406d99cb28_7 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_e2406d99cb28_7 (withinArea : Bool) (body seat level : String) :
    jurisdiction_e2406d99cb28_7 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_e2406d99cb28_7]
example : jurisdiction_e2406d99cb28_7 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_e2406d99cb28_7 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_e2406d99cb28_7 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_e2406d99cb28_7 false "人民政府" "机关本身" "省" = false := by decide

/- 《黑龙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d12ef33b909bb
原文节选
第三十七条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_d327951cded6_37 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_d327951cded6_37 (withinArea : Bool) (body seat level : String) :
    jurisdiction_d327951cded6_37 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_d327951cded6_37]
example : jurisdiction_d327951cded6_37 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_d327951cded6_37 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_d327951cded6_37 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_d327951cded6_37 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第二十四条（节选）　县级人民代表大会代表
本地机关的归属和特定职务
-/
def jurisdiction_187968d4aeae_24 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["县级"])
theorem rule_187968d4aeae_24 (withinArea : Bool) (body seat level : String) :
    jurisdiction_187968d4aeae_24 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["县级"] := by
  simp [jurisdiction_187968d4aeae_24]
example : jurisdiction_187968d4aeae_24 true "人民代表大会" "代表" "县级" = true := by decide
example : jurisdiction_187968d4aeae_24 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_187968d4aeae_24 true "人民代表大会" "其他职务" "县级" = false := by decide
example : jurisdiction_187968d4aeae_24 false "人民代表大会" "代表" "县级" = false := by decide

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文节选
第十一条（节选）　县级以上各级人民代表大会常务委员会
县级以上机关的属地与职能
-/
def jurisdiction_f488c3c61add_11 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["县级", "地级", "省级"])
theorem rule_f488c3c61add_11 (withinArea : Bool) (body seat level : String) :
    jurisdiction_f488c3c61add_11 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["县级", "地级", "省级"] := by
  simp [jurisdiction_f488c3c61add_11]
example : jurisdiction_f488c3c61add_11 true "人民代表大会" "常务委员会" "县级" = true := by decide
example : jurisdiction_f488c3c61add_11 true "人民代表大会" "常务委员会" "其他层级" = false := by decide
example : jurisdiction_f488c3c61add_11 true "人民代表大会" "其他职务" "县级" = false := by decide
example : jurisdiction_f488c3c61add_11 false "人民代表大会" "常务委员会" "县级" = false := by decide

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第十七条（节选）　本级人民代表大会各专门委员会组成人员
本地机关的归属和特定职务
-/
def jurisdiction_84ad85b43a94_17 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "各专门委员会组成人员" ∧ level ∈ ["本级"])
theorem rule_84ad85b43a94_17 (withinArea : Bool) (body seat level : String) :
    jurisdiction_84ad85b43a94_17 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "各专门委员会组成人员" ∧ level ∈ ["本级"] := by
  simp [jurisdiction_84ad85b43a94_17]
example : jurisdiction_84ad85b43a94_17 true "人民代表大会" "各专门委员会组成人员" "本级" = true := by decide
example : jurisdiction_84ad85b43a94_17 true "人民代表大会" "各专门委员会组成人员" "其他层级" = false := by decide
example : jurisdiction_84ad85b43a94_17 true "人民代表大会" "其他职务" "本级" = false := by decide
example : jurisdiction_84ad85b43a94_17 false "人民代表大会" "各专门委员会组成人员" "本级" = false := by decide

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第四十六条（节选）　市人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_0de4efdd2590_46 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"])
theorem rule_0de4efdd2590_46 (withinArea : Bool) (body seat level : String) :
    jurisdiction_0de4efdd2590_46 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"] := by
  simp [jurisdiction_0de4efdd2590_46]
example : jurisdiction_0de4efdd2590_46 true "人民政府" "机关本身" "市" = true := by decide
example : jurisdiction_0de4efdd2590_46 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_0de4efdd2590_46 true "人民政府" "其他职务" "市" = false := by decide
example : jurisdiction_0de4efdd2590_46 false "人民政府" "机关本身" "市" = false := by decide

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第八条（节选）　各级人民政府的教育行政部门
本地机关的归属和特定职务
-/
def jurisdiction_32b7abce4e02_8 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "教育行政部门" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_32b7abce4e02_8 (withinArea : Bool) (body seat level : String) :
    jurisdiction_32b7abce4e02_8 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "教育行政部门" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_32b7abce4e02_8]
example : jurisdiction_32b7abce4e02_8 true "人民政府" "教育行政部门" "乡级" = true := by decide
example : jurisdiction_32b7abce4e02_8 true "人民政府" "教育行政部门" "其他层级" = false := by decide
example : jurisdiction_32b7abce4e02_8 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_32b7abce4e02_8 false "人民政府" "教育行政部门" "乡级" = false := by decide

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第七条（节选）　各级人民代表大会
地方机关的辖区与机构类别
-/
def jurisdiction_2e9ac0e0265f_7 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_2e9ac0e0265f_7 (withinArea : Bool) (body seat level : String) :
    jurisdiction_2e9ac0e0265f_7 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_2e9ac0e0265f_7]
example : jurisdiction_2e9ac0e0265f_7 true "人民代表大会" "机关本身" "乡级" = true := by decide
example : jurisdiction_2e9ac0e0265f_7 true "人民代表大会" "机关本身" "其他层级" = false := by decide
example : jurisdiction_2e9ac0e0265f_7 true "人民代表大会" "其他职务" "乡级" = false := by decide
example : jurisdiction_2e9ac0e0265f_7 false "人民代表大会" "机关本身" "乡级" = false := by decide

end LocalLaw.Supplement
