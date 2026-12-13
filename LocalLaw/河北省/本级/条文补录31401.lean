import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《河北省乡镇人民代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2
原文节选
第二十四条（节选）　乡镇人民代表大会主席团
本地机关的归属和特定职务
-/
def jurisdiction_adb475454362_24 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席团" ∧ level ∈ ["乡", "镇"])
theorem rule_adb475454362_24 (withinArea : Bool) (body seat level : String) :
    jurisdiction_adb475454362_24 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席团" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_adb475454362_24]
example : jurisdiction_adb475454362_24 true "人民代表大会" "主席团" "乡" = true := by decide
example : jurisdiction_adb475454362_24 true "人民代表大会" "主席团" "其他层级" = false := by decide
example : jurisdiction_adb475454362_24 true "人民代表大会" "其他职务" "乡" = false := by decide
example : jurisdiction_adb475454362_24 false "人民代表大会" "主席团" "乡" = false := by decide

/- 《河北省乡镇人民代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2
原文节选
第二十七条（节选）　乡镇人民代表大会代表
本地机关的归属和特定职务
-/
def jurisdiction_adb475454362_27 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["乡", "镇"])
theorem rule_adb475454362_27 (withinArea : Bool) (body seat level : String) :
    jurisdiction_adb475454362_27 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_adb475454362_27]
example : jurisdiction_adb475454362_27 true "人民代表大会" "代表" "乡" = true := by decide
example : jurisdiction_adb475454362_27 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_adb475454362_27 true "人民代表大会" "其他职务" "乡" = false := by decide
example : jurisdiction_adb475454362_27 false "人民代表大会" "代表" "乡" = false := by decide

/- 《河北省乡镇人民代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2
原文节选
第三十六条（节选）　乡镇人民代表大会代表
本地机关的归属和特定职务
-/
def jurisdiction_adb475454362_36 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["乡", "镇"])
theorem rule_adb475454362_36 (withinArea : Bool) (body seat level : String) :
    jurisdiction_adb475454362_36 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_adb475454362_36]
example : jurisdiction_adb475454362_36 true "人民代表大会" "代表" "乡" = true := by decide
example : jurisdiction_adb475454362_36 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_adb475454362_36 true "人民代表大会" "其他职务" "乡" = false := by decide
example : jurisdiction_adb475454362_36 false "人民代表大会" "代表" "乡" = false := by decide

/- 《河北省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762636778853a6
原文节选
第三十条（节选）　省人大常委会代表工作机构
本地机关的归属和特定职务
-/
def jurisdiction_4a7ff8c618e2_30 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会代表工作机构" ∧ level ∈ ["省"])
theorem rule_4a7ff8c618e2_30 (withinArea : Bool) (body seat level : String) :
    jurisdiction_4a7ff8c618e2_30 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会代表工作机构" ∧ level ∈ ["省"] := by
  simp [jurisdiction_4a7ff8c618e2_30]
example : jurisdiction_4a7ff8c618e2_30 true "人民代表大会" "常委会代表工作机构" "省" = true := by decide
example : jurisdiction_4a7ff8c618e2_30 true "人民代表大会" "常委会代表工作机构" "其他层级" = false := by decide
example : jurisdiction_4a7ff8c618e2_30 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_4a7ff8c618e2_30 false "人民代表大会" "常委会代表工作机构" "省" = false := by decide

/- 《河北省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdaea46642a9a
原文节选
第二十条（节选）　省人民代表大会专门委员会
本地机关的归属和特定职务
-/
def jurisdiction_ed6cacded8fd_20 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "专门委员会" ∧ level ∈ ["省"])
theorem rule_ed6cacded8fd_20 (withinArea : Bool) (body seat level : String) :
    jurisdiction_ed6cacded8fd_20 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "专门委员会" ∧ level ∈ ["省"] := by
  simp [jurisdiction_ed6cacded8fd_20]
example : jurisdiction_ed6cacded8fd_20 true "人民代表大会" "专门委员会" "省" = true := by decide
example : jurisdiction_ed6cacded8fd_20 true "人民代表大会" "专门委员会" "其他层级" = false := by decide
example : jurisdiction_ed6cacded8fd_20 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_ed6cacded8fd_20 false "人民代表大会" "专门委员会" "省" = false := by decide

/- 《河北省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdaea46642a9a
原文节选
第二十四条（节选）　省人民代表大会专门委员会
本地机关的归属和特定职务
-/
def jurisdiction_ed6cacded8fd_24 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "专门委员会" ∧ level ∈ ["省"])
theorem rule_ed6cacded8fd_24 (withinArea : Bool) (body seat level : String) :
    jurisdiction_ed6cacded8fd_24 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "专门委员会" ∧ level ∈ ["省"] := by
  simp [jurisdiction_ed6cacded8fd_24]
example : jurisdiction_ed6cacded8fd_24 true "人民代表大会" "专门委员会" "省" = true := by decide
example : jurisdiction_ed6cacded8fd_24 true "人民代表大会" "专门委员会" "其他层级" = false := by decide
example : jurisdiction_ed6cacded8fd_24 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_ed6cacded8fd_24 false "人民代表大会" "专门委员会" "省" = false := by decide

/- 《河北省人民代表大会常务委员会关于监督司法机关工作的规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cdf341793
原文节选
第二条（节选）　省人民代表大会常务委员会
本地机关的归属和特定职务
-/
def jurisdiction_65abac0ec069_2 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["省"])
theorem rule_65abac0ec069_2 (withinArea : Bool) (body seat level : String) :
    jurisdiction_65abac0ec069_2 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["省"] := by
  simp [jurisdiction_65abac0ec069_2]
example : jurisdiction_65abac0ec069_2 true "人民代表大会" "常务委员会" "省" = true := by decide
example : jurisdiction_65abac0ec069_2 true "人民代表大会" "常务委员会" "其他层级" = false := by decide
example : jurisdiction_65abac0ec069_2 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_65abac0ec069_2 false "人民代表大会" "常务委员会" "省" = false := by decide

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第五条（节选）　县级以上人民政府
县级以上机关的属地与职能
-/
def jurisdiction_91cccdceef71_5 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级", "地级", "省级"])
theorem rule_91cccdceef71_5 (withinArea : Bool) (body seat level : String) :
    jurisdiction_91cccdceef71_5 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级", "地级", "省级"] := by
  simp [jurisdiction_91cccdceef71_5]
example : jurisdiction_91cccdceef71_5 true "人民政府" "机关本身" "县级" = true := by decide
example : jurisdiction_91cccdceef71_5 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_91cccdceef71_5 true "人民政府" "其他职务" "县级" = false := by decide
example : jurisdiction_91cccdceef71_5 false "人民政府" "机关本身" "县级" = false := by decide

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第三十五条（节选）　所在地县级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_91cccdceef71_35 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级"])
theorem rule_91cccdceef71_35 (withinArea : Bool) (body seat level : String) :
    jurisdiction_91cccdceef71_35 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级"] := by
  simp [jurisdiction_91cccdceef71_35]
example : jurisdiction_91cccdceef71_35 true "人民政府" "机关本身" "县级" = true := by decide
example : jurisdiction_91cccdceef71_35 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_91cccdceef71_35 true "人民政府" "其他职务" "县级" = false := by decide
example : jurisdiction_91cccdceef71_35 false "人民政府" "机关本身" "县级" = false := by decide

/- 《河北省国家机关联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc23dc3d1e
原文节选
第二十六条（节选）　设区的市人大常委会
本地机关的归属和特定职务
-/
def jurisdiction_595d2e57a812_26 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会" ∧ level ∈ ["设区的市"])
theorem rule_595d2e57a812_26 (withinArea : Bool) (body seat level : String) :
    jurisdiction_595d2e57a812_26 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会" ∧ level ∈ ["设区的市"] := by
  simp [jurisdiction_595d2e57a812_26]
example : jurisdiction_595d2e57a812_26 true "人民代表大会" "常委会" "设区的市" = true := by decide
example : jurisdiction_595d2e57a812_26 true "人民代表大会" "常委会" "其他层级" = false := by decide
example : jurisdiction_595d2e57a812_26 true "人民代表大会" "其他职务" "设区的市" = false := by decide
example : jurisdiction_595d2e57a812_26 false "人民代表大会" "常委会" "设区的市" = false := by decide

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第二十五条（节选）　当地人民政府有关部门
本地机关的归属和特定职务
-/
def jurisdiction_111af4b3a8ea_25 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "有关部门" ∧ level ∈ ["当地"])
theorem rule_111af4b3a8ea_25 (withinArea : Bool) (body seat level : String) :
    jurisdiction_111af4b3a8ea_25 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "有关部门" ∧ level ∈ ["当地"] := by
  simp [jurisdiction_111af4b3a8ea_25]
example : jurisdiction_111af4b3a8ea_25 true "人民政府" "有关部门" "当地" = true := by decide
example : jurisdiction_111af4b3a8ea_25 true "人民政府" "有关部门" "其他层级" = false := by decide
example : jurisdiction_111af4b3a8ea_25 true "人民政府" "其他职务" "当地" = false := by decide
example : jurisdiction_111af4b3a8ea_25 false "人民政府" "有关部门" "当地" = false := by decide

/- 《河北省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877441d3535
原文节选
第三十五条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_5756c71ddf44_35 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_5756c71ddf44_35 (withinArea : Bool) (body seat level : String) :
    jurisdiction_5756c71ddf44_35 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_5756c71ddf44_35]
example : jurisdiction_5756c71ddf44_35 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_5756c71ddf44_35 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_5756c71ddf44_35 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_5756c71ddf44_35 false "人民政府" "机关本身" "省" = false := by decide

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第三十条（节选）　县级以上人民政府
县级以上机关的属地与职能
-/
def jurisdiction_85c95cf21135_30 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级", "地级", "省级"])
theorem rule_85c95cf21135_30 (withinArea : Bool) (body seat level : String) :
    jurisdiction_85c95cf21135_30 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级", "地级", "省级"] := by
  simp [jurisdiction_85c95cf21135_30]
example : jurisdiction_85c95cf21135_30 true "人民政府" "机关本身" "县级" = true := by decide
example : jurisdiction_85c95cf21135_30 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_85c95cf21135_30 true "人民政府" "其他职务" "县级" = false := by decide
example : jurisdiction_85c95cf21135_30 false "人民政府" "机关本身" "县级" = false := by decide

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文节选
第二十九条（节选）　设区的市人民政府卫生健康主管部门
本地机关的归属和特定职务
-/
def jurisdiction_f605177db084_29 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "卫生健康主管部门" ∧ level ∈ ["设区的市"])
theorem rule_f605177db084_29 (withinArea : Bool) (body seat level : String) :
    jurisdiction_f605177db084_29 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "卫生健康主管部门" ∧ level ∈ ["设区的市"] := by
  simp [jurisdiction_f605177db084_29]
example : jurisdiction_f605177db084_29 true "人民政府" "卫生健康主管部门" "设区的市" = true := by decide
example : jurisdiction_f605177db084_29 true "人民政府" "卫生健康主管部门" "其他层级" = false := by decide
example : jurisdiction_f605177db084_29 true "人民政府" "其他职务" "设区的市" = false := by decide
example : jurisdiction_f605177db084_29 false "人民政府" "卫生健康主管部门" "设区的市" = false := by decide

end LocalLaw.Supplement
