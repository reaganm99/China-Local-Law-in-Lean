import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第十二条（节选）　本级人民代表大会各专门委员会组成人员
本地机关的归属和特定职务
-/
def jurisdiction_2b47bed82cb9_12 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "各专门委员会组成人员" ∧ level ∈ ["本级"])
theorem rule_2b47bed82cb9_12 (withinArea : Bool) (body seat level : String) :
    jurisdiction_2b47bed82cb9_12 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "各专门委员会组成人员" ∧ level ∈ ["本级"] := by
  simp [jurisdiction_2b47bed82cb9_12]
example : jurisdiction_2b47bed82cb9_12 true "人民代表大会" "各专门委员会组成人员" "本级" = true := by decide
example : jurisdiction_2b47bed82cb9_12 true "人民代表大会" "各专门委员会组成人员" "其他层级" = false := by decide
example : jurisdiction_2b47bed82cb9_12 true "人民代表大会" "其他职务" "本级" = false := by decide
example : jurisdiction_2b47bed82cb9_12 false "人民代表大会" "各专门委员会组成人员" "本级" = false := by decide

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第三十四条（节选）　地方各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_37f5db8a9828_34 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_37f5db8a9828_34 (withinArea : Bool) (body seat level : String) :
    jurisdiction_37f5db8a9828_34 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_37f5db8a9828_34]
example : jurisdiction_37f5db8a9828_34 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_37f5db8a9828_34 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_37f5db8a9828_34 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_37f5db8a9828_34 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第九条（节选）　县级以上地方人民政府
县级以上机关的属地与职能
-/
def jurisdiction_9fa4ccb2e777_9 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级", "地级", "省级"])
theorem rule_9fa4ccb2e777_9 (withinArea : Bool) (body seat level : String) :
    jurisdiction_9fa4ccb2e777_9 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级", "地级", "省级"] := by
  simp [jurisdiction_9fa4ccb2e777_9]
example : jurisdiction_9fa4ccb2e777_9 true "人民政府" "机关本身" "县级" = true := by decide
example : jurisdiction_9fa4ccb2e777_9 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_9fa4ccb2e777_9 true "人民政府" "其他职务" "县级" = false := by decide
example : jurisdiction_9fa4ccb2e777_9 false "人民政府" "机关本身" "县级" = false := by decide

/- 《四川省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152fd1e802f6c
原文节选
第十八条（节选）　当地人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_0e2e798f30d7_18 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["当地"])
theorem rule_0e2e798f30d7_18 (withinArea : Bool) (body seat level : String) :
    jurisdiction_0e2e798f30d7_18 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["当地"] := by
  simp [jurisdiction_0e2e798f30d7_18]
example : jurisdiction_0e2e798f30d7_18 true "人民政府" "机关本身" "当地" = true := by decide
example : jurisdiction_0e2e798f30d7_18 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_0e2e798f30d7_18 true "人民政府" "其他职务" "当地" = false := by decide
example : jurisdiction_0e2e798f30d7_18 false "人民政府" "机关本身" "当地" = false := by decide

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文节选
第三十一条（节选）　省人民代表大会常务委员会代表工作机构
本地机关的归属和特定职务
-/
def jurisdiction_fd90b509d8b8_31 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会代表工作机构" ∧ level ∈ ["省"])
theorem rule_fd90b509d8b8_31 (withinArea : Bool) (body seat level : String) :
    jurisdiction_fd90b509d8b8_31 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会代表工作机构" ∧ level ∈ ["省"] := by
  simp [jurisdiction_fd90b509d8b8_31]
example : jurisdiction_fd90b509d8b8_31 true "人民代表大会" "常务委员会代表工作机构" "省" = true := by decide
example : jurisdiction_fd90b509d8b8_31 true "人民代表大会" "常务委员会代表工作机构" "其他层级" = false := by decide
example : jurisdiction_fd90b509d8b8_31 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_fd90b509d8b8_31 false "人民代表大会" "常务委员会代表工作机构" "省" = false := by decide

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第七十二条（节选）　省人民代表大会常务委员会组成人员
本地机关的归属和特定职务
-/
def jurisdiction_9e9f764b8b56_72 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会组成人员" ∧ level ∈ ["省"])
theorem rule_9e9f764b8b56_72 (withinArea : Bool) (body seat level : String) :
    jurisdiction_9e9f764b8b56_72 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会组成人员" ∧ level ∈ ["省"] := by
  simp [jurisdiction_9e9f764b8b56_72]
example : jurisdiction_9e9f764b8b56_72 true "人民代表大会" "常务委员会组成人员" "省" = true := by decide
example : jurisdiction_9e9f764b8b56_72 true "人民代表大会" "常务委员会组成人员" "其他层级" = false := by decide
example : jurisdiction_9e9f764b8b56_72 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_9e9f764b8b56_72 false "人民代表大会" "常务委员会组成人员" "省" = false := by decide

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第十八条（节选）　县级以上地方人民政府卫生健康主管部门
县级以上机关的属地与职能
-/
def jurisdiction_c250768a7f1e_18 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "卫生健康主管部门" ∧ level ∈ ["县级", "地级", "省级"])
theorem rule_c250768a7f1e_18 (withinArea : Bool) (body seat level : String) :
    jurisdiction_c250768a7f1e_18 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "卫生健康主管部门" ∧ level ∈ ["县级", "地级", "省级"] := by
  simp [jurisdiction_c250768a7f1e_18]
example : jurisdiction_c250768a7f1e_18 true "人民政府" "卫生健康主管部门" "县级" = true := by decide
example : jurisdiction_c250768a7f1e_18 true "人民政府" "卫生健康主管部门" "其他层级" = false := by decide
example : jurisdiction_c250768a7f1e_18 true "人民政府" "其他职务" "县级" = false := by decide
example : jurisdiction_c250768a7f1e_18 false "人民政府" "卫生健康主管部门" "县级" = false := by decide

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第五十四条（节选）　省人民政府卫生健康主管部门
本地机关的归属和特定职务
-/
def jurisdiction_c250768a7f1e_54 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "卫生健康主管部门" ∧ level ∈ ["省"])
theorem rule_c250768a7f1e_54 (withinArea : Bool) (body seat level : String) :
    jurisdiction_c250768a7f1e_54 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "卫生健康主管部门" ∧ level ∈ ["省"] := by
  simp [jurisdiction_c250768a7f1e_54]
example : jurisdiction_c250768a7f1e_54 true "人民政府" "卫生健康主管部门" "省" = true := by decide
example : jurisdiction_c250768a7f1e_54 true "人民政府" "卫生健康主管部门" "其他层级" = false := by decide
example : jurisdiction_c250768a7f1e_54 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_c250768a7f1e_54 false "人民政府" "卫生健康主管部门" "省" = false := by decide

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第十六条（节选）　地方各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_e3255757ff90_16 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_e3255757ff90_16 (withinArea : Bool) (body seat level : String) :
    jurisdiction_e3255757ff90_16 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_e3255757ff90_16]
example : jurisdiction_e3255757ff90_16 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_e3255757ff90_16 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_e3255757ff90_16 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_e3255757ff90_16 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第二十五条（节选）　地方各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_e5ac3e7d973e_25 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_e5ac3e7d973e_25 (withinArea : Bool) (body seat level : String) :
    jurisdiction_e5ac3e7d973e_25 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_e5ac3e7d973e_25]
example : jurisdiction_e5ac3e7d973e_25 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_e5ac3e7d973e_25 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_e5ac3e7d973e_25 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_e5ac3e7d973e_25 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第七十九条（节选）　省人民政府市场监督管理部门
本地机关的归属和特定职务
-/
def jurisdiction_d040942681ff_79 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "市场监督管理部门" ∧ level ∈ ["省"])
theorem rule_d040942681ff_79 (withinArea : Bool) (body seat level : String) :
    jurisdiction_d040942681ff_79 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "市场监督管理部门" ∧ level ∈ ["省"] := by
  simp [jurisdiction_d040942681ff_79]
example : jurisdiction_d040942681ff_79 true "人民政府" "市场监督管理部门" "省" = true := by decide
example : jurisdiction_d040942681ff_79 true "人民政府" "市场监督管理部门" "其他层级" = false := by decide
example : jurisdiction_d040942681ff_79 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_d040942681ff_79 false "人民政府" "市场监督管理部门" "省" = false := by decide

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第二十二条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_422eb1c415b2_22 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_422eb1c415b2_22 (withinArea : Bool) (body seat level : String) :
    jurisdiction_422eb1c415b2_22 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_422eb1c415b2_22]
example : jurisdiction_422eb1c415b2_22 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_422eb1c415b2_22 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_422eb1c415b2_22 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_422eb1c415b2_22 false "人民政府" "机关本身" "省" = false := by decide

end LocalLaw.Supplement
