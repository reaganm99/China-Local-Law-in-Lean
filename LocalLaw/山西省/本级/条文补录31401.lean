import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第四条（节选）　省人民代表大会
地方机关的辖区与机构类别
-/
def jurisdiction_091aa65d4696_4 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_091aa65d4696_4 (withinArea : Bool) (body seat level : String) :
    jurisdiction_091aa65d4696_4 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_091aa65d4696_4]
example : jurisdiction_091aa65d4696_4 true "人民代表大会" "机关本身" "省" = true := by decide
example : jurisdiction_091aa65d4696_4 true "人民代表大会" "机关本身" "其他层级" = false := by decide
example : jurisdiction_091aa65d4696_4 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_091aa65d4696_4 false "人民代表大会" "机关本身" "省" = false := by decide

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第十四条（节选）　省人民政府组成人员
本地机关的归属和特定职务
-/
def jurisdiction_0e2a86c0d302_14 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "组成人员" ∧ level ∈ ["省"])
theorem rule_0e2a86c0d302_14 (withinArea : Bool) (body seat level : String) :
    jurisdiction_0e2a86c0d302_14 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "组成人员" ∧ level ∈ ["省"] := by
  simp [jurisdiction_0e2a86c0d302_14]
example : jurisdiction_0e2a86c0d302_14 true "人民政府" "组成人员" "省" = true := by decide
example : jurisdiction_0e2a86c0d302_14 true "人民政府" "组成人员" "其他层级" = false := by decide
example : jurisdiction_0e2a86c0d302_14 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_0e2a86c0d302_14 false "人民政府" "组成人员" "省" = false := by decide

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第四十四条（节选）　上一级人民代表大会代表
本地机关的归属和特定职务
-/
def jurisdiction_4d4f4eb0ccae_44 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["上一级"])
theorem rule_4d4f4eb0ccae_44 (withinArea : Bool) (body seat level : String) :
    jurisdiction_4d4f4eb0ccae_44 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["上一级"] := by
  simp [jurisdiction_4d4f4eb0ccae_44]
example : jurisdiction_4d4f4eb0ccae_44 true "人民代表大会" "代表" "上一级" = true := by decide
example : jurisdiction_4d4f4eb0ccae_44 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_4d4f4eb0ccae_44 true "人民代表大会" "其他职务" "上一级" = false := by decide
example : jurisdiction_4d4f4eb0ccae_44 false "人民代表大会" "代表" "上一级" = false := by decide

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第十二条（节选）　本级人民代表大会各专门委员会组成人员
本地机关的归属和特定职务
-/
def jurisdiction_7c3410b654ad_12 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "各专门委员会组成人员" ∧ level ∈ ["本级"])
theorem rule_7c3410b654ad_12 (withinArea : Bool) (body seat level : String) :
    jurisdiction_7c3410b654ad_12 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "各专门委员会组成人员" ∧ level ∈ ["本级"] := by
  simp [jurisdiction_7c3410b654ad_12]
example : jurisdiction_7c3410b654ad_12 true "人民代表大会" "各专门委员会组成人员" "本级" = true := by decide
example : jurisdiction_7c3410b654ad_12 true "人民代表大会" "各专门委员会组成人员" "其他层级" = false := by decide
example : jurisdiction_7c3410b654ad_12 true "人民代表大会" "其他职务" "本级" = false := by decide
example : jurisdiction_7c3410b654ad_12 false "人民代表大会" "各专门委员会组成人员" "本级" = false := by decide

/- 《山西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b0f84450
原文节选
第十五条（节选）　当地人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_0e4272cdcfeb_15 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["当地"])
theorem rule_0e4272cdcfeb_15 (withinArea : Bool) (body seat level : String) :
    jurisdiction_0e4272cdcfeb_15 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["当地"] := by
  simp [jurisdiction_0e4272cdcfeb_15]
example : jurisdiction_0e4272cdcfeb_15 true "人民政府" "机关本身" "当地" = true := by decide
example : jurisdiction_0e4272cdcfeb_15 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_0e4272cdcfeb_15 true "人民政府" "其他职务" "当地" = false := by decide
example : jurisdiction_0e4272cdcfeb_15 false "人民政府" "机关本身" "当地" = false := by decide

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文节选
第三十九条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_71629d58bdc4_39 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_71629d58bdc4_39 (withinArea : Bool) (body seat level : String) :
    jurisdiction_71629d58bdc4_39 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_71629d58bdc4_39]
example : jurisdiction_71629d58bdc4_39 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_71629d58bdc4_39 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_71629d58bdc4_39 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_71629d58bdc4_39 false "人民政府" "机关本身" "省" = false := by decide

end LocalLaw.Supplement
