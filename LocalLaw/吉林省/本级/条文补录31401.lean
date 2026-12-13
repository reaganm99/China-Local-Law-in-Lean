import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文节选
第二十八条（节选）　乡镇人民代表大会主席团成员
本地机关的归属和特定职务
-/
def jurisdiction_337714c0de42_28 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席团成员" ∧ level ∈ ["乡", "镇"])
theorem rule_337714c0de42_28 (withinArea : Bool) (body seat level : String) :
    jurisdiction_337714c0de42_28 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席团成员" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_337714c0de42_28]
example : jurisdiction_337714c0de42_28 true "人民代表大会" "主席团成员" "乡" = true := by decide
example : jurisdiction_337714c0de42_28 true "人民代表大会" "主席团成员" "其他层级" = false := by decide
example : jurisdiction_337714c0de42_28 true "人民代表大会" "其他职务" "乡" = false := by decide
example : jurisdiction_337714c0de42_28 false "人民代表大会" "主席团成员" "乡" = false := by decide

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文节选
第三十二条（节选）　乡镇人民代表大会
地方机关的辖区与机构类别
-/
def jurisdiction_337714c0de42_32 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"])
theorem rule_337714c0de42_32 (withinArea : Bool) (body seat level : String) :
    jurisdiction_337714c0de42_32 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_337714c0de42_32]
example : jurisdiction_337714c0de42_32 true "人民代表大会" "机关本身" "乡" = true := by decide
example : jurisdiction_337714c0de42_32 true "人民代表大会" "机关本身" "其他层级" = false := by decide
example : jurisdiction_337714c0de42_32 true "人民代表大会" "其他职务" "乡" = false := by decide
example : jurisdiction_337714c0de42_32 false "人民代表大会" "机关本身" "乡" = false := by decide

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第十二条（节选）　省人民代表大会主席团
本地机关的归属和特定职务
-/
def jurisdiction_3f7a809d3a08_12 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席团" ∧ level ∈ ["省"])
theorem rule_3f7a809d3a08_12 (withinArea : Bool) (body seat level : String) :
    jurisdiction_3f7a809d3a08_12 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席团" ∧ level ∈ ["省"] := by
  simp [jurisdiction_3f7a809d3a08_12]
example : jurisdiction_3f7a809d3a08_12 true "人民代表大会" "主席团" "省" = true := by decide
example : jurisdiction_3f7a809d3a08_12 true "人民代表大会" "主席团" "其他层级" = false := by decide
example : jurisdiction_3f7a809d3a08_12 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_3f7a809d3a08_12 false "人民代表大会" "主席团" "省" = false := by decide

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第十三条（节选）　省人民代表大会主席团
本地机关的归属和特定职务
-/
def jurisdiction_3f7a809d3a08_13 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席团" ∧ level ∈ ["省"])
theorem rule_3f7a809d3a08_13 (withinArea : Bool) (body seat level : String) :
    jurisdiction_3f7a809d3a08_13 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席团" ∧ level ∈ ["省"] := by
  simp [jurisdiction_3f7a809d3a08_13]
example : jurisdiction_3f7a809d3a08_13 true "人民代表大会" "主席团" "省" = true := by decide
example : jurisdiction_3f7a809d3a08_13 true "人民代表大会" "主席团" "其他层级" = false := by decide
example : jurisdiction_3f7a809d3a08_13 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_3f7a809d3a08_13 false "人民代表大会" "主席团" "省" = false := by decide

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第十七条（节选）　省人民代表大会
地方机关的辖区与机构类别
-/
def jurisdiction_3f7a809d3a08_17 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_3f7a809d3a08_17 (withinArea : Bool) (body seat level : String) :
    jurisdiction_3f7a809d3a08_17 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_3f7a809d3a08_17]
example : jurisdiction_3f7a809d3a08_17 true "人民代表大会" "机关本身" "省" = true := by decide
example : jurisdiction_3f7a809d3a08_17 true "人民代表大会" "机关本身" "其他层级" = false := by decide
example : jurisdiction_3f7a809d3a08_17 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_3f7a809d3a08_17 false "人民代表大会" "机关本身" "省" = false := by decide

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第二十条（节选）　省人民代表大会
地方机关的辖区与机构类别
-/
def jurisdiction_3f7a809d3a08_20 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_3f7a809d3a08_20 (withinArea : Bool) (body seat level : String) :
    jurisdiction_3f7a809d3a08_20 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_3f7a809d3a08_20]
example : jurisdiction_3f7a809d3a08_20 true "人民代表大会" "机关本身" "省" = true := by decide
example : jurisdiction_3f7a809d3a08_20 true "人民代表大会" "机关本身" "其他层级" = false := by decide
example : jurisdiction_3f7a809d3a08_20 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_3f7a809d3a08_20 false "人民代表大会" "机关本身" "省" = false := by decide

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第二十七条（节选）　省人民代表大会主席团
本地机关的归属和特定职务
-/
def jurisdiction_3f7a809d3a08_27 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席团" ∧ level ∈ ["省"])
theorem rule_3f7a809d3a08_27 (withinArea : Bool) (body seat level : String) :
    jurisdiction_3f7a809d3a08_27 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席团" ∧ level ∈ ["省"] := by
  simp [jurisdiction_3f7a809d3a08_27]
example : jurisdiction_3f7a809d3a08_27 true "人民代表大会" "主席团" "省" = true := by decide
example : jurisdiction_3f7a809d3a08_27 true "人民代表大会" "主席团" "其他层级" = false := by decide
example : jurisdiction_3f7a809d3a08_27 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_3f7a809d3a08_27 false "人民代表大会" "主席团" "省" = false := by decide

/- 《吉林省人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f0470d7a017b
原文节选
第二十九条（节选）　省人大常委会主任会议
本地机关的归属和特定职务
-/
def jurisdiction_94d34cf9a1e6_29 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会主任会议" ∧ level ∈ ["省"])
theorem rule_94d34cf9a1e6_29 (withinArea : Bool) (body seat level : String) :
    jurisdiction_94d34cf9a1e6_29 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会主任会议" ∧ level ∈ ["省"] := by
  simp [jurisdiction_94d34cf9a1e6_29]
example : jurisdiction_94d34cf9a1e6_29 true "人民代表大会" "常委会主任会议" "省" = true := by decide
example : jurisdiction_94d34cf9a1e6_29 true "人民代表大会" "常委会主任会议" "其他层级" = false := by decide
example : jurisdiction_94d34cf9a1e6_29 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_94d34cf9a1e6_29 false "人民代表大会" "常委会主任会议" "省" = false := by decide

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第三十八条（节选）　省人民代表大会各专门委员会
本地机关的归属和特定职务
-/
def jurisdiction_896b435b3e96_38 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "各专门委员会" ∧ level ∈ ["省"])
theorem rule_896b435b3e96_38 (withinArea : Bool) (body seat level : String) :
    jurisdiction_896b435b3e96_38 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "各专门委员会" ∧ level ∈ ["省"] := by
  simp [jurisdiction_896b435b3e96_38]
example : jurisdiction_896b435b3e96_38 true "人民代表大会" "各专门委员会" "省" = true := by decide
example : jurisdiction_896b435b3e96_38 true "人民代表大会" "各专门委员会" "其他层级" = false := by decide
example : jurisdiction_896b435b3e96_38 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_896b435b3e96_38 false "人民代表大会" "各专门委员会" "省" = false := by decide

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第九条（节选）　省监察委员会副主任
本地机关的归属和特定职务
-/
def jurisdiction_9dd387639822_9 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "监察委员会" ∧ seat = "副主任" ∧ level ∈ ["省"])
theorem rule_9dd387639822_9 (withinArea : Bool) (body seat level : String) :
    jurisdiction_9dd387639822_9 withinArea body seat level = true ↔ withinArea = true ∧ body = "监察委员会" ∧ seat = "副主任" ∧ level ∈ ["省"] := by
  simp [jurisdiction_9dd387639822_9]
example : jurisdiction_9dd387639822_9 true "监察委员会" "副主任" "省" = true := by decide
example : jurisdiction_9dd387639822_9 true "监察委员会" "副主任" "其他层级" = false := by decide
example : jurisdiction_9dd387639822_9 true "监察委员会" "其他职务" "省" = false := by decide
example : jurisdiction_9dd387639822_9 false "监察委员会" "副主任" "省" = false := by decide

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第十一条（节选）　省人民检察院副检察长
本地机关的归属和特定职务
-/
def jurisdiction_9dd387639822_11 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民检察院" ∧ seat = "副检察长" ∧ level ∈ ["省"])
theorem rule_9dd387639822_11 (withinArea : Bool) (body seat level : String) :
    jurisdiction_9dd387639822_11 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民检察院" ∧ seat = "副检察长" ∧ level ∈ ["省"] := by
  simp [jurisdiction_9dd387639822_11]
example : jurisdiction_9dd387639822_11 true "人民检察院" "副检察长" "省" = true := by decide
example : jurisdiction_9dd387639822_11 true "人民检察院" "副检察长" "其他层级" = false := by decide
example : jurisdiction_9dd387639822_11 true "人民检察院" "其他职务" "省" = false := by decide
example : jurisdiction_9dd387639822_11 false "人民检察院" "副检察长" "省" = false := by decide

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第十四条（节选）　市人民法院院长
本地机关的归属和特定职务
-/
def jurisdiction_9dd387639822_14 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民法院" ∧ seat = "院长" ∧ level ∈ ["市"])
theorem rule_9dd387639822_14 (withinArea : Bool) (body seat level : String) :
    jurisdiction_9dd387639822_14 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民法院" ∧ seat = "院长" ∧ level ∈ ["市"] := by
  simp [jurisdiction_9dd387639822_14]
example : jurisdiction_9dd387639822_14 true "人民法院" "院长" "市" = true := by decide
example : jurisdiction_9dd387639822_14 true "人民法院" "院长" "其他层级" = false := by decide
example : jurisdiction_9dd387639822_14 true "人民法院" "其他职务" "市" = false := by decide
example : jurisdiction_9dd387639822_14 false "人民法院" "院长" "市" = false := by decide

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第九条（节选）　本级人民代表大会常务委员会
本地机关的归属和特定职务
-/
def jurisdiction_b609e7393bec_9 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["本级"])
theorem rule_b609e7393bec_9 (withinArea : Bool) (body seat level : String) :
    jurisdiction_b609e7393bec_9 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["本级"] := by
  simp [jurisdiction_b609e7393bec_9]
example : jurisdiction_b609e7393bec_9 true "人民代表大会" "常务委员会" "本级" = true := by decide
example : jurisdiction_b609e7393bec_9 true "人民代表大会" "常务委员会" "其他层级" = false := by decide
example : jurisdiction_b609e7393bec_9 true "人民代表大会" "其他职务" "本级" = false := by decide
example : jurisdiction_b609e7393bec_9 false "人民代表大会" "常务委员会" "本级" = false := by decide

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第二十五条（节选）　省人民政府药品监督管理部门
本地机关的归属和特定职务
-/
def jurisdiction_2ec210b2fe84_25 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "药品监督管理部门" ∧ level ∈ ["省"])
theorem rule_2ec210b2fe84_25 (withinArea : Bool) (body seat level : String) :
    jurisdiction_2ec210b2fe84_25 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "药品监督管理部门" ∧ level ∈ ["省"] := by
  simp [jurisdiction_2ec210b2fe84_25]
example : jurisdiction_2ec210b2fe84_25 true "人民政府" "药品监督管理部门" "省" = true := by decide
example : jurisdiction_2ec210b2fe84_25 true "人民政府" "药品监督管理部门" "其他层级" = false := by decide
example : jurisdiction_2ec210b2fe84_25 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_2ec210b2fe84_25 false "人民政府" "药品监督管理部门" "省" = false := by decide

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第二十六条（节选）　省人民政府药品监督管理部门
本地机关的归属和特定职务
-/
def jurisdiction_2ec210b2fe84_26 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "药品监督管理部门" ∧ level ∈ ["省"])
theorem rule_2ec210b2fe84_26 (withinArea : Bool) (body seat level : String) :
    jurisdiction_2ec210b2fe84_26 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "药品监督管理部门" ∧ level ∈ ["省"] := by
  simp [jurisdiction_2ec210b2fe84_26]
example : jurisdiction_2ec210b2fe84_26 true "人民政府" "药品监督管理部门" "省" = true := by decide
example : jurisdiction_2ec210b2fe84_26 true "人民政府" "药品监督管理部门" "其他层级" = false := by decide
example : jurisdiction_2ec210b2fe84_26 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_2ec210b2fe84_26 false "人民政府" "药品监督管理部门" "省" = false := by decide

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第二十八条（节选）　省人民政府药品监督管理部门
本地机关的归属和特定职务
-/
def jurisdiction_2ec210b2fe84_28 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "药品监督管理部门" ∧ level ∈ ["省"])
theorem rule_2ec210b2fe84_28 (withinArea : Bool) (body seat level : String) :
    jurisdiction_2ec210b2fe84_28 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "药品监督管理部门" ∧ level ∈ ["省"] := by
  simp [jurisdiction_2ec210b2fe84_28]
example : jurisdiction_2ec210b2fe84_28 true "人民政府" "药品监督管理部门" "省" = true := by decide
example : jurisdiction_2ec210b2fe84_28 true "人民政府" "药品监督管理部门" "其他层级" = false := by decide
example : jurisdiction_2ec210b2fe84_28 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_2ec210b2fe84_28 false "人民政府" "药品监督管理部门" "省" = false := by decide

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第二十条（节选）　省人民政府交通运输主管部门
本地机关的归属和特定职务
-/
def jurisdiction_b7611b55c640_20 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "交通运输主管部门" ∧ level ∈ ["省"])
theorem rule_b7611b55c640_20 (withinArea : Bool) (body seat level : String) :
    jurisdiction_b7611b55c640_20 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "交通运输主管部门" ∧ level ∈ ["省"] := by
  simp [jurisdiction_b7611b55c640_20]
example : jurisdiction_b7611b55c640_20 true "人民政府" "交通运输主管部门" "省" = true := by decide
example : jurisdiction_b7611b55c640_20 true "人民政府" "交通运输主管部门" "其他层级" = false := by decide
example : jurisdiction_b7611b55c640_20 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_b7611b55c640_20 false "人民政府" "交通运输主管部门" "省" = false := by decide

end LocalLaw.Supplement
