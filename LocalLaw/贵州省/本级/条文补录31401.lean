import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文节选
第四十五条（节选）　所在地人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_3b1abaed1961_45 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["所在地"])
theorem rule_3b1abaed1961_45 (withinArea : Bool) (body seat level : String) :
    jurisdiction_3b1abaed1961_45 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["所在地"] := by
  simp [jurisdiction_3b1abaed1961_45]
example : jurisdiction_3b1abaed1961_45 true "人民政府" "机关本身" "所在地" = true := by decide
example : jurisdiction_3b1abaed1961_45 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_3b1abaed1961_45 true "人民政府" "其他职务" "所在地" = false := by decide
example : jurisdiction_3b1abaed1961_45 false "人民政府" "机关本身" "所在地" = false := by decide

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文节选
第八条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_77cfc6987009_8 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_77cfc6987009_8 (withinArea : Bool) (body seat level : String) :
    jurisdiction_77cfc6987009_8 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_77cfc6987009_8]
example : jurisdiction_77cfc6987009_8 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_77cfc6987009_8 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_77cfc6987009_8 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_77cfc6987009_8 false "人民政府" "机关本身" "省" = false := by decide

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第四条（节选）　县级以上地方各级人民代表大会的代表
县级以上机关的属地与职能
-/
def jurisdiction_e5d95655f0a8_4 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["县级", "地级", "省级"])
theorem rule_e5d95655f0a8_4 (withinArea : Bool) (body seat level : String) :
    jurisdiction_e5d95655f0a8_4 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["县级", "地级", "省级"] := by
  simp [jurisdiction_e5d95655f0a8_4]
example : jurisdiction_e5d95655f0a8_4 true "人民代表大会" "代表" "县级" = true := by decide
example : jurisdiction_e5d95655f0a8_4 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_e5d95655f0a8_4 true "人民代表大会" "其他职务" "县级" = false := by decide
example : jurisdiction_e5d95655f0a8_4 false "人民代表大会" "代表" "县级" = false := by decide

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第三十条（节选）　各级人民代表大会常务委员会
本地机关的归属和特定职务
-/
def jurisdiction_dd21c7ed0347_30 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_dd21c7ed0347_30 (withinArea : Bool) (body seat level : String) :
    jurisdiction_dd21c7ed0347_30 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_dd21c7ed0347_30]
example : jurisdiction_dd21c7ed0347_30 true "人民代表大会" "常务委员会" "乡级" = true := by decide
example : jurisdiction_dd21c7ed0347_30 true "人民代表大会" "常务委员会" "其他层级" = false := by decide
example : jurisdiction_dd21c7ed0347_30 true "人民代表大会" "其他职务" "乡级" = false := by decide
example : jurisdiction_dd21c7ed0347_30 false "人民代表大会" "常务委员会" "乡级" = false := by decide

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第七条（节选）　各级人民政府的主要负责人
本地机关的归属和特定职务
-/
def jurisdiction_440172a91365_7 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "主要负责人" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_440172a91365_7 (withinArea : Bool) (body seat level : String) :
    jurisdiction_440172a91365_7 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "主要负责人" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_440172a91365_7]
example : jurisdiction_440172a91365_7 true "人民政府" "主要负责人" "乡级" = true := by decide
example : jurisdiction_440172a91365_7 true "人民政府" "主要负责人" "其他层级" = false := by decide
example : jurisdiction_440172a91365_7 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_440172a91365_7 false "人民政府" "主要负责人" "乡级" = false := by decide

/- 《贵州省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128888c933fb3
原文节选
第十九条（节选）　当地人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_e270f298d61e_19 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["当地"])
theorem rule_e270f298d61e_19 (withinArea : Bool) (body seat level : String) :
    jurisdiction_e270f298d61e_19 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["当地"] := by
  simp [jurisdiction_e270f298d61e_19]
example : jurisdiction_e270f298d61e_19 true "人民政府" "机关本身" "当地" = true := by decide
example : jurisdiction_e270f298d61e_19 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_e270f298d61e_19 true "人民政府" "其他职务" "当地" = false := by decide
example : jurisdiction_e270f298d61e_19 false "人民政府" "机关本身" "当地" = false := by decide

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文节选
第十二条（节选）　省人民政府林业主管部门
本地机关的归属和特定职务
-/
def jurisdiction_bf9b91065aed_12 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "林业主管部门" ∧ level ∈ ["省"])
theorem rule_bf9b91065aed_12 (withinArea : Bool) (body seat level : String) :
    jurisdiction_bf9b91065aed_12 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "林业主管部门" ∧ level ∈ ["省"] := by
  simp [jurisdiction_bf9b91065aed_12]
example : jurisdiction_bf9b91065aed_12 true "人民政府" "林业主管部门" "省" = true := by decide
example : jurisdiction_bf9b91065aed_12 true "人民政府" "林业主管部门" "其他层级" = false := by decide
example : jurisdiction_bf9b91065aed_12 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_bf9b91065aed_12 false "人民政府" "林业主管部门" "省" = false := by decide

/- 《贵州省畜禽遗传资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196143e131f20dd
原文节选
第十条（节选）　省人民政府农业农村主管部门
本地机关的归属和特定职务
-/
def jurisdiction_41498039b0bb_10 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "农业农村主管部门" ∧ level ∈ ["省"])
theorem rule_41498039b0bb_10 (withinArea : Bool) (body seat level : String) :
    jurisdiction_41498039b0bb_10 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "农业农村主管部门" ∧ level ∈ ["省"] := by
  simp [jurisdiction_41498039b0bb_10]
example : jurisdiction_41498039b0bb_10 true "人民政府" "农业农村主管部门" "省" = true := by decide
example : jurisdiction_41498039b0bb_10 true "人民政府" "农业农村主管部门" "其他层级" = false := by decide
example : jurisdiction_41498039b0bb_10 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_41498039b0bb_10 false "人民政府" "农业农村主管部门" "省" = false := by decide

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第五十三条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_12718b360098_53 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_12718b360098_53 (withinArea : Bool) (body seat level : String) :
    jurisdiction_12718b360098_53 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_12718b360098_53]
example : jurisdiction_12718b360098_53 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_12718b360098_53 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_12718b360098_53 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_12718b360098_53 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《贵州省科学技术资金投入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3249b947594
原文节选
第二条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_4f9d5559754f_2 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_4f9d5559754f_2 (withinArea : Bool) (body seat level : String) :
    jurisdiction_4f9d5559754f_2 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_4f9d5559754f_2]
example : jurisdiction_4f9d5559754f_2 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_4f9d5559754f_2 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_4f9d5559754f_2 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_4f9d5559754f_2 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《贵州省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f
原文节选
第三十条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_a817a50ad380_30 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_a817a50ad380_30 (withinArea : Bool) (body seat level : String) :
    jurisdiction_a817a50ad380_30 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_a817a50ad380_30]
example : jurisdiction_a817a50ad380_30 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_a817a50ad380_30 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_a817a50ad380_30 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_a817a50ad380_30 false "人民政府" "机关本身" "乡级" = false := by decide

end LocalLaw.Supplement
