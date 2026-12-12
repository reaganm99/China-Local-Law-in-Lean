import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文节选
第十二条（节选）　居（村）民委员会应当派代表列席会议。
村居委员会职责
-/
def check_9f9e3262f5df_12 : Rule := ⟨.committees, "居（村）民委员会", "派代表列席会议", false⟩
theorem rule_9f9e3262f5df_12 (xs : List Entry) :
    review check_9f9e3262f5df_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9f9e3262f5df_12 x :=
  witness _ _
example : tests check_9f9e3262f5df_12 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《随州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bd69571228
原文节选
第四条（节选）　村（居）民委员会应当协助乡镇人民政府、街道办事处做好本辖区内历史文化街区和历史建筑保护工作。
村居委员会职责
-/
def check_9c8f83b0b965_4 : Rule := ⟨.committees, "村（居）民委员会", "协助乡镇人民政府、街道办事处做好本辖区内历史文化街区和历史建筑保护工作", false⟩
theorem rule_9c8f83b0b965_4 (xs : List Entry) :
    review check_9c8f83b0b965_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9c8f83b0b965_4 x :=
  witness _ _
example : tests check_9c8f83b0b965_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《随州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bd69571228
原文节选
第十二条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁保护标志。
普遍禁止
-/
def check_9c8f83b0b965_12 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁保护标志", true⟩
theorem rule_9c8f83b0b965_12 (xs : List Entry) :
    review check_9c8f83b0b965_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9c8f83b0b965_12 x :=
  witness _ _
example : tests check_9c8f83b0b965_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《随州市古银杏树保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882894540c1eab
原文节选
第八条（节选）　任何单位或者个人不得擅自移动、改变、损坏保护标识或者保护设施。
普遍禁止
-/
def check_c530c4d65959_8 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自移动、改变、损坏保护标识或者保护设施", true⟩
theorem rule_c530c4d65959_8 (xs : List Entry) :
    review check_c530c4d65959_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c530c4d65959_8 x :=
  witness _ _
example : tests check_c530c4d65959_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《随州市城乡饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af29bf2887
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当依法做好本辖区内饮用水水源保护工作。
乡镇和街道职责
-/
def check_2700e951775a_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "依法做好本辖区内饮用水水源保护工作", false⟩
theorem rule_2700e951775a_4 (xs : List Entry) :
    review check_2700e951775a_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2700e951775a_4 x :=
  witness _ _
example : tests check_2700e951775a_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《随州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c1db969e70039
原文节选
第十七条（节选）　县级以上人民政府城市管理执法部门、公安机关交通管理部门应当根据本级机动车停车设施专项规划、城市区域停车设施控制目标、道路交通状况、停车需求和周边停车设施增设等情况以及公众意见，科学设置道路停车泊位，确定道路停车泊位允许停放的时段。
县级以上职责
-/
def check_daadd49ada24_17 : Rule := ⟨.countyUp, "县级以上人民政府城市管理执法部门、公安机关交通管理部门", "根据本级机动车停车设施专项规划、城市区域停车设施控制目标、道路交通状况、停车需求和周边停车设施增设等情况以及公众意见，科学设置道路停车泊位，确定道路停车泊位允许停放的时段", false⟩
theorem rule_daadd49ada24_17 (xs : List Entry) :
    review check_daadd49ada24_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_daadd49ada24_17 x :=
  witness _ _
example : tests check_daadd49ada24_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当加强本辖区内电动自行车停放、充电安全管理，督促落实电动自行车的交通安全和消防安全责任。
乡镇和街道职责
-/
def check_fb02ac69ccf7_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强本辖区内电动自行车停放、充电安全管理，督促落实电动自行车的交通安全和消防安全责任", false⟩
theorem rule_fb02ac69ccf7_4 (xs : List Entry) :
    review check_fb02ac69ccf7_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fb02ac69ccf7_4 x :=
  witness _ _
example : tests check_fb02ac69ccf7_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《随州市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af73f7288f
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当协助做好辖区内的矿山生态修复相关工作。
乡镇和街道职责
-/
def check_36ecfb962fd3_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助做好辖区内的矿山生态修复相关工作", false⟩
theorem rule_36ecfb962fd3_4 (xs : List Entry) :
    review check_36ecfb962fd3_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_36ecfb962fd3_4 x :=
  witness _ _
example : tests check_36ecfb962fd3_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
