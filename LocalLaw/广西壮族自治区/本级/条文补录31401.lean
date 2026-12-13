import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第十七条（节选）　自治区人民代表大会常务委员会办公厅
本地机关的归属和特定职务
-/
def jurisdiction_0dc394c97bb9_17 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会办公厅" ∧ level ∈ ["自治区"])
theorem rule_0dc394c97bb9_17 (withinArea : Bool) (body seat level : String) :
    jurisdiction_0dc394c97bb9_17 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会办公厅" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_0dc394c97bb9_17]
example : jurisdiction_0dc394c97bb9_17 true "人民代表大会" "常务委员会办公厅" "自治区" = true := by decide
example : jurisdiction_0dc394c97bb9_17 true "人民代表大会" "常务委员会办公厅" "其他层级" = false := by decide
example : jurisdiction_0dc394c97bb9_17 true "人民代表大会" "其他职务" "自治区" = false := by decide
example : jurisdiction_0dc394c97bb9_17 false "人民代表大会" "常务委员会办公厅" "自治区" = false := by decide

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第七条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_3e6731c08208_7 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_3e6731c08208_7 (withinArea : Bool) (body seat level : String) :
    jurisdiction_3e6731c08208_7 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_3e6731c08208_7]
example : jurisdiction_3e6731c08208_7 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_3e6731c08208_7 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_3e6731c08208_7 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_3e6731c08208_7 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第十条（节选）　各级人民代表大会
地方机关的辖区与机构类别
-/
def jurisdiction_33663d30cb0a_10 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_33663d30cb0a_10 (withinArea : Bool) (body seat level : String) :
    jurisdiction_33663d30cb0a_10 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_33663d30cb0a_10]
example : jurisdiction_33663d30cb0a_10 true "人民代表大会" "机关本身" "乡级" = true := by decide
example : jurisdiction_33663d30cb0a_10 true "人民代表大会" "机关本身" "其他层级" = false := by decide
example : jurisdiction_33663d30cb0a_10 true "人民代表大会" "其他职务" "乡级" = false := by decide
example : jurisdiction_33663d30cb0a_10 false "人民代表大会" "机关本身" "乡级" = false := by decide

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第三十九条（节选）　本级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_1f21668d2bba_39 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["本级"])
theorem rule_1f21668d2bba_39 (withinArea : Bool) (body seat level : String) :
    jurisdiction_1f21668d2bba_39 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["本级"] := by
  simp [jurisdiction_1f21668d2bba_39]
example : jurisdiction_1f21668d2bba_39 true "人民政府" "机关本身" "本级" = true := by decide
example : jurisdiction_1f21668d2bba_39 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_1f21668d2bba_39 true "人民政府" "其他职务" "本级" = false := by decide
example : jurisdiction_1f21668d2bba_39 false "人民政府" "机关本身" "本级" = false := by decide

/- 《广西壮族自治区柑橘黄龙病防控规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01cdf42a06a6
原文节选
第六条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_869e5ca53212_6 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_869e5ca53212_6 (withinArea : Bool) (body seat level : String) :
    jurisdiction_869e5ca53212_6 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_869e5ca53212_6]
example : jurisdiction_869e5ca53212_6 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_869e5ca53212_6 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_869e5ca53212_6 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_869e5ca53212_6 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《广西壮族自治区柑橘黄龙病防控规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01cdf42a06a6
原文节选
第十八条（节选）　县级人民政府农业农村主管部门
本地机关的归属和特定职务
-/
def jurisdiction_869e5ca53212_18 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "农业农村主管部门" ∧ level ∈ ["县级"])
theorem rule_869e5ca53212_18 (withinArea : Bool) (body seat level : String) :
    jurisdiction_869e5ca53212_18 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "农业农村主管部门" ∧ level ∈ ["县级"] := by
  simp [jurisdiction_869e5ca53212_18]
example : jurisdiction_869e5ca53212_18 true "人民政府" "农业农村主管部门" "县级" = true := by decide
example : jurisdiction_869e5ca53212_18 true "人民政府" "农业农村主管部门" "其他层级" = false := by decide
example : jurisdiction_869e5ca53212_18 true "人民政府" "其他职务" "县级" = false := by decide
example : jurisdiction_869e5ca53212_18 false "人民政府" "农业农村主管部门" "县级" = false := by decide

/- 《广西壮族自治区献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5b8d9a02e09
原文节选
第十五条（节选）　当地人民政府卫生行政部门
本地机关的归属和特定职务
-/
def jurisdiction_7bc53df7de51_15 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "卫生行政部门" ∧ level ∈ ["当地"])
theorem rule_7bc53df7de51_15 (withinArea : Bool) (body seat level : String) :
    jurisdiction_7bc53df7de51_15 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "卫生行政部门" ∧ level ∈ ["当地"] := by
  simp [jurisdiction_7bc53df7de51_15]
example : jurisdiction_7bc53df7de51_15 true "人民政府" "卫生行政部门" "当地" = true := by decide
example : jurisdiction_7bc53df7de51_15 true "人民政府" "卫生行政部门" "其他层级" = false := by decide
example : jurisdiction_7bc53df7de51_15 true "人民政府" "其他职务" "当地" = false := by decide
example : jurisdiction_7bc53df7de51_15 false "人民政府" "卫生行政部门" "当地" = false := by decide

/- 《广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127debd031d89
原文节选
第八条（节选）　自治区人民政府卫生行政部门
本地机关的归属和特定职务
-/
def jurisdiction_ff5086ee6d4a_8 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "卫生行政部门" ∧ level ∈ ["自治区"])
theorem rule_ff5086ee6d4a_8 (withinArea : Bool) (body seat level : String) :
    jurisdiction_ff5086ee6d4a_8 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "卫生行政部门" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_ff5086ee6d4a_8]
example : jurisdiction_ff5086ee6d4a_8 true "人民政府" "卫生行政部门" "自治区" = true := by decide
example : jurisdiction_ff5086ee6d4a_8 true "人民政府" "卫生行政部门" "其他层级" = false := by decide
example : jurisdiction_ff5086ee6d4a_8 true "人民政府" "其他职务" "自治区" = false := by decide
example : jurisdiction_ff5086ee6d4a_8 false "人民政府" "卫生行政部门" "自治区" = false := by decide

/- 《广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127debd031d89
原文节选
第九条（节选）　自治区人民政府卫生行政部门
本地机关的归属和特定职务
-/
def jurisdiction_ff5086ee6d4a_9 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "卫生行政部门" ∧ level ∈ ["自治区"])
theorem rule_ff5086ee6d4a_9 (withinArea : Bool) (body seat level : String) :
    jurisdiction_ff5086ee6d4a_9 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "卫生行政部门" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_ff5086ee6d4a_9]
example : jurisdiction_ff5086ee6d4a_9 true "人民政府" "卫生行政部门" "自治区" = true := by decide
example : jurisdiction_ff5086ee6d4a_9 true "人民政府" "卫生行政部门" "其他层级" = false := by decide
example : jurisdiction_ff5086ee6d4a_9 true "人民政府" "其他职务" "自治区" = false := by decide
example : jurisdiction_ff5086ee6d4a_9 false "人民政府" "卫生行政部门" "自治区" = false := by decide

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第十六条（节选）　自治区人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_fc4f32a08667_16 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["自治区"])
theorem rule_fc4f32a08667_16 (withinArea : Bool) (body seat level : String) :
    jurisdiction_fc4f32a08667_16 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_fc4f32a08667_16]
example : jurisdiction_fc4f32a08667_16 true "人民政府" "机关本身" "自治区" = true := by decide
example : jurisdiction_fc4f32a08667_16 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_fc4f32a08667_16 true "人民政府" "其他职务" "自治区" = false := by decide
example : jurisdiction_fc4f32a08667_16 false "人民政府" "机关本身" "自治区" = false := by decide

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第六十八条（节选）　自治区人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_54b7a84fb807_68 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["自治区"])
theorem rule_54b7a84fb807_68 (withinArea : Bool) (body seat level : String) :
    jurisdiction_54b7a84fb807_68 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_54b7a84fb807_68]
example : jurisdiction_54b7a84fb807_68 true "人民政府" "机关本身" "自治区" = true := by decide
example : jurisdiction_54b7a84fb807_68 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_54b7a84fb807_68 true "人民政府" "其他职务" "自治区" = false := by decide
example : jurisdiction_54b7a84fb807_68 false "人民政府" "机关本身" "自治区" = false := by decide

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第六十三条（节选）　自治区人民代表大会常务委员会主任会议
本地机关的归属和特定职务
-/
def jurisdiction_0c4bde179be1_63 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会主任会议" ∧ level ∈ ["自治区"])
theorem rule_0c4bde179be1_63 (withinArea : Bool) (body seat level : String) :
    jurisdiction_0c4bde179be1_63 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会主任会议" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_0c4bde179be1_63]
example : jurisdiction_0c4bde179be1_63 true "人民代表大会" "常务委员会主任会议" "自治区" = true := by decide
example : jurisdiction_0c4bde179be1_63 true "人民代表大会" "常务委员会主任会议" "其他层级" = false := by decide
example : jurisdiction_0c4bde179be1_63 true "人民代表大会" "其他职务" "自治区" = false := by decide
example : jurisdiction_0c4bde179be1_63 false "人民代表大会" "常务委员会主任会议" "自治区" = false := by decide

/- 《广西壮族自治区计划免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857dc84172f
原文节选
第四条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_bb4dc76cee02_4 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_bb4dc76cee02_4 (withinArea : Bool) (body seat level : String) :
    jurisdiction_bb4dc76cee02_4 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_bb4dc76cee02_4]
example : jurisdiction_bb4dc76cee02_4 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_bb4dc76cee02_4 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_bb4dc76cee02_4 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_bb4dc76cee02_4 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第二十五条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_716111822760_25 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_716111822760_25 (withinArea : Bool) (body seat level : String) :
    jurisdiction_716111822760_25 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_716111822760_25]
example : jurisdiction_716111822760_25 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_716111822760_25 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_716111822760_25 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_716111822760_25 false "人民政府" "机关本身" "乡级" = false := by decide

end LocalLaw.Supplement
