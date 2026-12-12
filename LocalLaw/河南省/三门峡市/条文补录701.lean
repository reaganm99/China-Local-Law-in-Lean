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

/- 《三门峡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b52ea8762fa
原文节选
第十四条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁标志牌。
普遍禁止
-/
def check_f9f1e2a64f0d_14 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁标志牌", true⟩
theorem rule_f9f1e2a64f0d_14 (xs : List Entry) :
    review check_f9f1e2a64f0d_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f9f1e2a64f0d_14 x :=
  witness _ _
example : tests check_f9f1e2a64f0d_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《三门峡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb118c21b4197
原文节选
第十二条（节选）　任何单位和个人不得采伐古树后备资源。
普遍禁止
-/
def check_14725648f1b8_12 : Rule := ⟨.publicActors, "任何单位和个人", "采伐古树后备资源", true⟩
theorem rule_14725648f1b8_12 (xs : List Entry) :
    review check_14725648f1b8_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_14725648f1b8_12 x :=
  witness _ _
example : tests check_14725648f1b8_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当按照其职责分工，负责本辖区内环境卫生工作。
乡镇和街道职责
-/
def check_82213b7c4ea9_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照其职责分工，负责本辖区内环境卫生工作", false⟩
theorem rule_82213b7c4ea9_4 (xs : List Entry) :
    review check_82213b7c4ea9_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_82213b7c4ea9_4 x :=
  witness _ _
example : tests check_82213b7c4ea9_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《三门峡市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d509beb270c7b
原文节选
第十七条（节选）　任何单位和个人不得侵占、擅自移动、损毁保护界桩、界牌等保护标识。
普遍禁止
-/
def check_1f33dbecf7bf_17 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、擅自移动、损毁保护界桩、界牌等保护标识", true⟩
theorem rule_1f33dbecf7bf_17 (xs : List Entry) :
    review check_1f33dbecf7bf_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1f33dbecf7bf_17 x :=
  witness _ _
example : tests check_1f33dbecf7bf_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《三门峡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019197fd460c2a5b
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当协助有关职能部门做好电梯安全监督管理相关工作。
乡镇和街道职责
-/
def check_15acfa3d6f96_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助有关职能部门做好电梯安全监督管理相关工作", false⟩
theorem rule_15acfa3d6f96_4 (xs : List Entry) :
    review check_15acfa3d6f96_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_15acfa3d6f96_4 x :=
  witness _ _
example : tests check_15acfa3d6f96_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《三门峡市白天鹅及其栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805036c30e6b
原文节选
第二十七条（节选）　县级以上人民政府林业行政主管部门、白天鹅及其栖息地管理机构应当结合保护白天鹅宣传日、世界湿地日、河南省爱鸟周和野生动物保护宣传月等主题活动，组织和开展白天鹅及其栖息地保护宣传教育，普及相关法律、法规和科学知识，增强公民的保护意识。
县级以上职责
-/
def check_2667b19caf67_27 : Rule := ⟨.countyUp, "县级以上人民政府林业行政主管部门、白天鹅及其栖息地管理机构", "结合保护白天鹅宣传日、世界湿地日、河南省爱鸟周和野生动物保护宣传月等主题活动，组织和开展白天鹅及其栖息地保护宣传教育，普及相关法律、法规和科学知识，增强公民的保护意识", false⟩
theorem rule_2667b19caf67_27 (xs : List Entry) :
    review check_2667b19caf67_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2667b19caf67_27 x :=
  witness _ _
example : tests check_2667b19caf67_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《三门峡市白天鹅及其栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805036c30e6b
原文节选
第二十八条（节选）　县级以上人民政府应当对在白天鹅及其栖息地保护工作中做出突出贡献的单位和个人给予表彰和奖励。
县级以上职责
-/
def check_2667b19caf67_28 : Rule := ⟨.countyUp, "县级以上人民政府", "对在白天鹅及其栖息地保护工作中做出突出贡献的单位和个人给予表彰和奖励", false⟩
theorem rule_2667b19caf67_28 (xs : List Entry) :
    review check_2667b19caf67_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2667b19caf67_28 x :=
  witness _ _
example : tests check_2667b19caf67_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南小秦岭国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080509e080e6c
原文节选
第十二条（节选）　任何单位和个人不得擅自移动或者破坏小秦岭保护区的界标和保护设施。
普遍禁止
-/
def check_c3e40b26f7a9_12 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动或者破坏小秦岭保护区的界标和保护设施", true⟩
theorem rule_c3e40b26f7a9_12 (xs : List Entry) :
    review check_c3e40b26f7a9_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c3e40b26f7a9_12 x :=
  witness _ _
example : tests check_c3e40b26f7a9_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
