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

/- 《内江市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940626334620d9
原文节选
第十二条（节选）　任何单位和个人不得擅自在农贸市场设立活禽屠宰点。
普遍禁止
-/
def check_28c996611771_12 : Rule := ⟨.publicActors, "任何单位和个人", "擅自在农贸市场设立活禽屠宰点", true⟩
theorem rule_28c996611771_12 (xs : List Entry) :
    review check_28c996611771_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_28c996611771_12 x :=
  witness _ _
example : tests check_28c996611771_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内江市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1
原文节选
第十一条（节选）　乡（镇）人民政府、街道办事处应当因地制宜设置公告栏，为依法张贴、发布信息提供便利。
乡镇和街道职责
-/
def check_3a2a65458642_11 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "因地制宜设置公告栏，为依法张贴、发布信息提供便利", false⟩
theorem rule_3a2a65458642_11 (xs : List Entry) :
    review check_3a2a65458642_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3a2a65458642_11 x :=
  witness _ _
example : tests check_3a2a65458642_11 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内江市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1
原文节选
第十三条（节选）　任何单位和个人不得擅自在停车泊位设置障碍物阻碍机动车停放。
普遍禁止
-/
def check_3a2a65458642_13 : Rule := ⟨.publicActors, "任何单位和个人", "擅自在停车泊位设置障碍物阻碍机动车停放", true⟩
theorem rule_3a2a65458642_13 (xs : List Entry) :
    review check_3a2a65458642_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3a2a65458642_13 x :=
  witness _ _
example : tests check_3a2a65458642_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dda84c36d2000
原文节选
第五条（节选）　村（居）民委员会应当加强文明行为的宣传、教育和引导，协助做好文明行为促进工作。
村居委员会职责
-/
def check_7f85c67e7fd1_5 : Rule := ⟨.committees, "村（居）民委员会", "加强文明行为的宣传、教育和引导，协助做好文明行为促进工作", false⟩
theorem rule_7f85c67e7fd1_5 (xs : List Entry) :
    review check_7f85c67e7fd1_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7f85c67e7fd1_5 x :=
  witness _ _
example : tests check_7f85c67e7fd1_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《内江市石窟石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428e4d130f47
原文节选
第十二条（节选）　任何单位和个人不得损毁标志。
普遍禁止
-/
def check_6023f0a55c06_12 : Rule := ⟨.publicActors, "任何单位和个人", "损毁标志", true⟩
theorem rule_6023f0a55c06_12 (xs : List Entry) :
    review check_6023f0a55c06_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6023f0a55c06_12 x :=
  witness _ _
example : tests check_6023f0a55c06_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
