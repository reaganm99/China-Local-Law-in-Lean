import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第五十四条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_c761efce7b55_54 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_c761efce7b55_54 (withinArea : Bool) (body seat level : String) :
    jurisdiction_c761efce7b55_54 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_c761efce7b55_54]
example : jurisdiction_c761efce7b55_54 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_c761efce7b55_54 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_c761efce7b55_54 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_c761efce7b55_54 false "人民政府" "机关本身" "省" = false := by decide

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文节选
第二十七条（节选）　乡镇人民代表大会主席
本地机关的归属和特定职务
-/
def jurisdiction_771f7932214d_27 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席" ∧ level ∈ ["乡", "镇"])
theorem rule_771f7932214d_27 (withinArea : Bool) (body seat level : String) :
    jurisdiction_771f7932214d_27 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_771f7932214d_27]
example : jurisdiction_771f7932214d_27 true "人民代表大会" "主席" "乡" = true := by decide
example : jurisdiction_771f7932214d_27 true "人民代表大会" "主席" "其他层级" = false := by decide
example : jurisdiction_771f7932214d_27 true "人民代表大会" "其他职务" "乡" = false := by decide
example : jurisdiction_771f7932214d_27 false "人民代表大会" "主席" "乡" = false := by decide

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第二条（节选）　省人民代表大会
地方机关的辖区与机构类别
-/
def jurisdiction_716516e12e56_2 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_716516e12e56_2 (withinArea : Bool) (body seat level : String) :
    jurisdiction_716516e12e56_2 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_716516e12e56_2]
example : jurisdiction_716516e12e56_2 true "人民代表大会" "机关本身" "省" = true := by decide
example : jurisdiction_716516e12e56_2 true "人民代表大会" "机关本身" "其他层级" = false := by decide
example : jurisdiction_716516e12e56_2 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_716516e12e56_2 false "人民代表大会" "机关本身" "省" = false := by decide

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第五条（节选）　所在地人民代表大会代表
本地机关的归属和特定职务
-/
def jurisdiction_de57a38d7235_5 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["所在地"])
theorem rule_de57a38d7235_5 (withinArea : Bool) (body seat level : String) :
    jurisdiction_de57a38d7235_5 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["所在地"] := by
  simp [jurisdiction_de57a38d7235_5]
example : jurisdiction_de57a38d7235_5 true "人民代表大会" "代表" "所在地" = true := by decide
example : jurisdiction_de57a38d7235_5 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_de57a38d7235_5 true "人民代表大会" "其他职务" "所在地" = false := by decide
example : jurisdiction_de57a38d7235_5 false "人民代表大会" "代表" "所在地" = false := by decide

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第十九条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_4dc9ee201108_19 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_4dc9ee201108_19 (withinArea : Bool) (body seat level : String) :
    jurisdiction_4dc9ee201108_19 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_4dc9ee201108_19]
example : jurisdiction_4dc9ee201108_19 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_4dc9ee201108_19 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_4dc9ee201108_19 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_4dc9ee201108_19 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《广东省民用核设施核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191550f4b5a0a92
原文节选
第二十一条（节选）　省人民政府有关部门
本地机关的归属和特定职务
-/
def jurisdiction_c7da45bb7b2d_21 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "有关部门" ∧ level ∈ ["省"])
theorem rule_c7da45bb7b2d_21 (withinArea : Bool) (body seat level : String) :
    jurisdiction_c7da45bb7b2d_21 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "有关部门" ∧ level ∈ ["省"] := by
  simp [jurisdiction_c7da45bb7b2d_21]
example : jurisdiction_c7da45bb7b2d_21 true "人民政府" "有关部门" "省" = true := by decide
example : jurisdiction_c7da45bb7b2d_21 true "人民政府" "有关部门" "其他层级" = false := by decide
example : jurisdiction_c7da45bb7b2d_21 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_c7da45bb7b2d_21 false "人民政府" "有关部门" "省" = false := by decide

/- 《广东省突发公共卫生事件应急办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e62a4f2548
原文节选
第二十四条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_e2a7e3873933_24 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_e2a7e3873933_24 (withinArea : Bool) (body seat level : String) :
    jurisdiction_e2a7e3873933_24 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_e2a7e3873933_24]
example : jurisdiction_e2a7e3873933_24 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_e2a7e3873933_24 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_e2a7e3873933_24 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_e2a7e3873933_24 false "人民政府" "机关本身" "乡级" = false := by decide

end LocalLaw.Supplement
