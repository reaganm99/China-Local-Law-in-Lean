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

/- 《天水市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016afc561ad5146a
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当配合古树名木保护行政主管部门对其辖区内的古树名木落实具体保护管理责任。
乡镇和街道职责
-/
def check_218e73942c8d_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合古树名木保护行政主管部门对其辖区内的古树名木落实具体保护管理责任", false⟩
theorem rule_218e73942c8d_5 (xs : List Entry) :
    review check_218e73942c8d_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_218e73942c8d_5 x :=
  witness _ _
example : tests check_218e73942c8d_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天水市大地湾遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a449edd2d51
原文节选
第十三条（节选）　任何单位和个人不得损毁或者擅自拆除、移动大地湾遗址保护标志和界桩。
普遍禁止
-/
def check_a1631e0166f2_13 : Rule := ⟨.publicActors, "任何单位和个人", "损毁或者擅自拆除、移动大地湾遗址保护标志和界桩", true⟩
theorem rule_a1631e0166f2_13 (xs : List Entry) :
    review check_a1631e0166f2_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a1631e0166f2_13 x :=
  witness _ _
example : tests check_a1631e0166f2_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06673dd421893
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照各自职责做好文明行为的宣传、落实等工作。
乡镇和街道职责
-/
def check_0b7f46101442_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照各自职责做好文明行为的宣传、落实等工作", false⟩
theorem rule_0b7f46101442_4 (xs : List Entry) :
    review check_0b7f46101442_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0b7f46101442_4 x :=
  witness _ _
example : tests check_0b7f46101442_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第五十三条（节选）　任何单位和个人不得随意倾倒、堆放养殖废弃物。
普遍禁止
-/
def check_0deb042d1e21_53 : Rule := ⟨.publicActors, "任何单位和个人", "随意倾倒、堆放养殖废弃物", true⟩
theorem rule_0deb042d1e21_53 (xs : List Entry) :
    review check_0deb042d1e21_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0deb042d1e21_53 x :=
  witness _ _
example : tests check_0deb042d1e21_53 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天水市花牛苹果产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a93495b14f9d
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当做好辖区内花牛苹果产业政策宣传、生产指导、日常服务等相关工作。
乡镇和街道职责
-/
def check_355c0388731a_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好辖区内花牛苹果产业政策宣传、生产指导、日常服务等相关工作", false⟩
theorem rule_355c0388731a_4 (xs : List Entry) :
    review check_355c0388731a_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_355c0388731a_4 x :=
  witness _ _
example : tests check_355c0388731a_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
