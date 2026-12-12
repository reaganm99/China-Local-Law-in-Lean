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

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文节选
第二十七条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁标志牌。
普遍禁止
-/
def check_26db3c0682d0_27 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁标志牌", true⟩
theorem rule_26db3c0682d0_27 (xs : List Entry) :
    review check_26db3c0682d0_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_26db3c0682d0_27 x :=
  witness _ _
example : tests check_26db3c0682d0_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《柳州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949820e59746c
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当协助有关部门开展农贸市场监督管理工作，引导农贸市场开办者、场内经营者加强自我管理，督促其履行法定义务。
乡镇和街道职责
-/
def check_6182c57cd7c0_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助有关部门开展农贸市场监督管理工作，引导农贸市场开办者、场内经营者加强自我管理，督促其履行法定义务", false⟩
theorem rule_6182c57cd7c0_4 (xs : List Entry) :
    review check_6182c57cd7c0_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6182c57cd7c0_4 x :=
  witness _ _
example : tests check_6182c57cd7c0_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第四十二条（节选）　任何单位和个人不得擅自设置、移动、遮挡、涂改或者损毁保护标志。
普遍禁止
-/
def check_9134ee6f3886_42 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、遮挡、涂改或者损毁保护标志", true⟩
theorem rule_9134ee6f3886_42 (xs : List Entry) :
    review check_9134ee6f3886_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9134ee6f3886_42 x :=
  witness _ _
example : tests check_9134ee6f3886_42 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《柳州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182107ef99b27b8
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助做好机动车停车管理，指导村（居）民委员会、业主委员会开展停车自治。
乡镇和街道职责
-/
def check_892e1d1ea7c3_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助做好机动车停车管理，指导村（居）民委员会、业主委员会开展停车自治", false⟩
theorem rule_892e1d1ea7c3_5 (xs : List Entry) :
    review check_892e1d1ea7c3_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_892e1d1ea7c3_5 x :=
  witness _ _
example : tests check_892e1d1ea7c3_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
