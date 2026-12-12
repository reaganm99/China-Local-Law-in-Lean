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

/- 《贵港市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2a821d7208f
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照职责做好本辖区停车管理工作。
乡镇和街道职责
-/
def check_7701f799edc0_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好本辖区停车管理工作", false⟩
theorem rule_7701f799edc0_5 (xs : List Entry) :
    review check_7701f799edc0_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7701f799edc0_5 x :=
  witness _ _
example : tests check_7701f799edc0_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵港市古码头保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0934c5f7983
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当按照职责做好本辖区内古码头保护利用工作。
乡镇和街道职责
-/
def check_1956de628438_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好本辖区内古码头保护利用工作", false⟩
theorem rule_1956de628438_6 (xs : List Entry) :
    review check_1956de628438_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1956de628438_6 x :=
  witness _ _
example : tests check_1956de628438_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文节选
第二十一条（节选）　任何单位和个人不得擅自在植物上悬挂与绿化无关的物品。
普遍禁止
-/
def check_cb7414ef6d48_21 : Rule := ⟨.publicActors, "任何单位和个人", "擅自在植物上悬挂与绿化无关的物品", true⟩
theorem rule_cb7414ef6d48_21 (xs : List Entry) :
    review check_cb7414ef6d48_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cb7414ef6d48_21 x :=
  witness _ _
example : tests check_cb7414ef6d48_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文节选
第二十四条（节选）　任何单位和个人不得在建（构）筑物、公共设施、街道地面、桥梁和树木上张贴、刻画、涂写。
普遍禁止
-/
def check_cb7414ef6d48_24 : Rule := ⟨.publicActors, "任何单位和个人", "在建（构）筑物、公共设施、街道地面、桥梁和树木上张贴、刻画、涂写", true⟩
theorem rule_cb7414ef6d48_24 (xs : List Entry) :
    review check_cb7414ef6d48_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cb7414ef6d48_24 x :=
  witness _ _
example : tests check_cb7414ef6d48_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文节选
第二十七条（节选）　任何单位和个人不得挤占、堵塞用于收集、运输、中转和处置垃圾的作业场所或者通道，影响环境卫生作业。
普遍禁止
-/
def check_cb7414ef6d48_27 : Rule := ⟨.publicActors, "任何单位和个人", "挤占、堵塞用于收集、运输、中转和处置垃圾的作业场所或者通道，影响环境卫生作业", true⟩
theorem rule_cb7414ef6d48_27 (xs : List Entry) :
    review check_cb7414ef6d48_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cb7414ef6d48_27 x :=
  witness _ _
example : tests check_cb7414ef6d48_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵港市太平天国金田起义遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638b2084a54ce4
原文节选
第二十二条（节选）　任何单位和个人不得从事危害金田起义遗址保护的经营活动。
普遍禁止
-/
def check_39860db91a69_22 : Rule := ⟨.publicActors, "任何单位和个人", "从事危害金田起义遗址保护的经营活动", true⟩
theorem rule_39860db91a69_22 (xs : List Entry) :
    review check_39860db91a69_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_39860db91a69_22 x :=
  witness _ _
example : tests check_39860db91a69_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵港市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ccd48f6a6799f
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照职责做好畜禽养殖污染防治工作。
乡镇和街道职责
-/
def check_f912e94e4d4f_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好畜禽养殖污染防治工作", false⟩
theorem rule_f912e94e4d4f_4 (xs : List Entry) :
    review check_f912e94e4d4f_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f912e94e4d4f_4 x :=
  witness _ _
example : tests check_f912e94e4d4f_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
