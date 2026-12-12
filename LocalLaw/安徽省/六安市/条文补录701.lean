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

/- 《六安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899
原文节选
第四条（节选）　乡镇人民政府和街道办事处应当落实属地管理职责，配合有关管理部门做好养犬管理工作。
乡镇和街道职责
-/
def check_eca105f5abf1_4 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "落实属地管理职责，配合有关管理部门做好养犬管理工作", false⟩
theorem rule_eca105f5abf1_4 (xs : List Entry) :
    review check_eca105f5abf1_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eca105f5abf1_4 x :=
  witness _ _
example : tests check_eca105f5abf1_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《六安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b848d1c31536e
原文节选
第八条（节选）　任何单位和个人不得擅自变更城市绿地系统规划。
普遍禁止
-/
def check_82f56865cb01_8 : Rule := ⟨.publicActors, "任何单位和个人", "擅自变更城市绿地系统规划", true⟩
theorem rule_82f56865cb01_8 (xs : List Entry) :
    review check_82f56865cb01_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_82f56865cb01_8 x :=
  witness _ _
example : tests check_82f56865cb01_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《六安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当按照职责做好本辖区内的文明行为促进工作。
乡镇和街道职责
-/
def check_31e7b31fb763_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好本辖区内的文明行为促进工作", false⟩
theorem rule_31e7b31fb763_6 (xs : List Entry) :
    review check_31e7b31fb763_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_31e7b31fb763_6 x :=
  witness _ _
example : tests check_31e7b31fb763_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《六安市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e31900254537
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处应当做好本辖区内燃放烟花爆竹管理具体工作，加强组织协调和指导监督。
乡镇和街道职责
-/
def check_3dffe9e86d10_3 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好本辖区内燃放烟花爆竹管理具体工作，加强组织协调和指导监督", false⟩
theorem rule_3dffe9e86d10_3 (xs : List Entry) :
    review check_3dffe9e86d10_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3dffe9e86d10_3 x :=
  witness _ _
example : tests check_3dffe9e86d10_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《六安市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4556873f7e18
原文节选
第八条（节选）　乡镇人民政府、街道办事处应当根据需要组织网格员、法律明白人、人民调解员、平安守望志愿者以及人民法庭、公安派出所、司法所和辖区企事业单位等开展矛盾纠纷排查化解工作。
乡镇和街道职责
-/
def check_9f4c4a6d8c16_8 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "根据需要组织网格员、法律明白人、人民调解员、平安守望志愿者以及人民法庭、公安派出所、司法所和辖区企事业单位等开展矛盾纠纷排查化解工作", false⟩
theorem rule_9f4c4a6d8c16_8 (xs : List Entry) :
    review check_9f4c4a6d8c16_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9f4c4a6d8c16_8 x :=
  witness _ _
example : tests check_9f4c4a6d8c16_8 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《六安市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831c043f7f6f15
原文节选
第十三条（节选）　任何单位和个人不得刻划、涂污、损毁或者擅自设置、移动、拆除保护标识。
普遍禁止
-/
def check_11cf1ac2f1c6_13 : Rule := ⟨.publicActors, "任何单位和个人", "刻划、涂污、损毁或者擅自设置、移动、拆除保护标识", true⟩
theorem rule_11cf1ac2f1c6_13 (xs : List Entry) :
    review check_11cf1ac2f1c6_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_11cf1ac2f1c6_13 x :=
  witness _ _
example : tests check_11cf1ac2f1c6_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《六安市饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a1ea4b659b6
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当做好本行政区域内的饮用水水源环境保护工作，配合有关部门做好饮用水水源环境保护的有关监督管理工作。
乡镇和街道职责
-/
def check_6db625576631_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本行政区域内的饮用水水源环境保护工作，配合有关部门做好饮用水水源环境保护的有关监督管理工作", false⟩
theorem rule_6db625576631_5 (xs : List Entry) :
    review check_6db625576631_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6db625576631_5 x :=
  witness _ _
example : tests check_6db625576631_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《六安市饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a1ea4b659b6
原文节选
第十八条（节选）　县级以上人民政府水行政主管部门应当根据保护饮用水水源水质的要求，在饮用水水源保护区的上游划定必要的禁采区。
县级以上职责
-/
def check_6db625576631_18 : Rule := ⟨.countyUp, "县级以上人民政府水行政主管部门", "根据保护饮用水水源水质的要求，在饮用水水源保护区的上游划定必要的禁采区", false⟩
theorem rule_6db625576631_18 (xs : List Entry) :
    review check_6db625576631_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6db625576631_18 x :=
  witness _ _
example : tests check_6db625576631_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《六安市饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a1ea4b659b6
原文节选
第十九条（节选）　县级以上人民政府应当建立饮用水水源环境保护联席会议制度，统筹饮用水水源环境保护工作，组织开展联合集中执法行动。
县级以上职责
-/
def check_6db625576631_19 : Rule := ⟨.countyUp, "县级以上人民政府", "建立饮用水水源环境保护联席会议制度，统筹饮用水水源环境保护工作，组织开展联合集中执法行动", false⟩
theorem rule_6db625576631_19 (xs : List Entry) :
    review check_6db625576631_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6db625576631_19 x :=
  witness _ _
example : tests check_6db625576631_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《六安市饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a1ea4b659b6
原文节选
第二十二条（节选）　县级以上人民政府应当组织环境保护、水行政、卫生计生、供水等有关单位，科学划分和确定监测范围、点位和项目，建立饮用水水源水质监测监控预警预报系统，并逐步提高自动化水平。
县级以上职责
-/
def check_6db625576631_22 : Rule := ⟨.countyUp, "县级以上人民政府", "组织环境保护、水行政、卫生计生、供水等有关单位，科学划分和确定监测范围、点位和项目，建立饮用水水源水质监测监控预警预报系统，并逐步提高自动化水平", false⟩
theorem rule_6db625576631_22 (xs : List Entry) :
    review check_6db625576631_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6db625576631_22 x :=
  witness _ _
example : tests check_6db625576631_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
