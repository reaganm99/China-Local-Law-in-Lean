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

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文节选
第十八条（节选）　任何单位和个人不得在城市道路、绿地、树木、护栏、杆线、路牌等公共设施晾晒物品。
普遍禁止
-/
def check_95c5dd905a4d_18 : Rule := ⟨.publicActors, "任何单位和个人", "在城市道路、绿地、树木、护栏、杆线、路牌等公共设施晾晒物品", true⟩
theorem rule_95c5dd905a4d_18 (xs : List Entry) :
    review check_95c5dd905a4d_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_95c5dd905a4d_18 x :=
  witness _ _
example : tests check_95c5dd905a4d_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河池市天然优质饮用水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c0243c86036f
原文节选
第十条（节选）　任何组织和个人不得损毁、涂改、遮盖或者擅自移动保护区标志。
普遍禁止
-/
def check_74554da5cc20_10 : Rule := ⟨.publicActors, "任何组织和个人", "损毁、涂改、遮盖或者擅自移动保护区标志", true⟩
theorem rule_74554da5cc20_10 (xs : List Entry) :
    review check_74554da5cc20_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_74554da5cc20_10 x :=
  witness _ _
example : tests check_74554da5cc20_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河池市文明行为促进规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e1554d6c01
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照各自职责，做好本辖区文明行为促进工作。
乡镇和街道职责
-/
def check_7d17ccbfc9fd_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照各自职责，做好本辖区文明行为促进工作", false⟩
theorem rule_7d17ccbfc9fd_4 (xs : List Entry) :
    review check_7d17ccbfc9fd_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7d17ccbfc9fd_4 x :=
  witness _ _
example : tests check_7d17ccbfc9fd_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河池市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3772c55c08
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当按照职责协助做好本辖区内机动车停车相关工作。
乡镇和街道职责
-/
def check_73ed7a73f7ae_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照职责协助做好本辖区内机动车停车相关工作", false⟩
theorem rule_73ed7a73f7ae_4 (xs : List Entry) :
    review check_73ed7a73f7ae_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_73ed7a73f7ae_4 x :=
  witness _ _
example : tests check_73ed7a73f7ae_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河池市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3772c55c08
原文节选
第十条（节选）　任何单位和个人不得专用或者长期使用特定的道路停车泊位。
普遍禁止
-/
def check_73ed7a73f7ae_10 : Rule := ⟨.publicActors, "任何单位和个人", "专用或者长期使用特定的道路停车泊位", true⟩
theorem rule_73ed7a73f7ae_10 (xs : List Entry) :
    review check_73ed7a73f7ae_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_73ed7a73f7ae_10 x :=
  witness _ _
example : tests check_73ed7a73f7ae_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河池市秸秆露天焚烧管理和综合利用规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2af42934ebd
原文节选
第八条（节选）　任何组织和个人不得毁坏、迁移禁烧标牌。
普遍禁止
-/
def check_fff945b99c09_8 : Rule := ⟨.publicActors, "任何组织和个人", "毁坏、迁移禁烧标牌", true⟩
theorem rule_fff945b99c09_8 (xs : List Entry) :
    review check_fff945b99c09_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fff945b99c09_8 x :=
  witness _ _
example : tests check_fff945b99c09_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河池市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c00901bf7d10
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当协助文化主管部门做好非物质文化遗产保护的相关工作。
乡镇和街道职责
-/
def check_7554250bfca3_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助文化主管部门做好非物质文化遗产保护的相关工作", false⟩
theorem rule_7554250bfca3_5 (xs : List Entry) :
    review check_7554250bfca3_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7554250bfca3_5 x :=
  witness _ _
example : tests check_7554250bfca3_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
