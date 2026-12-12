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

/- 《黄冈市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf72d378a1557
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当协助做好辖区内犬只的狂犬病免疫接种、登记以及流浪犬的控制和处置等工作。
乡镇和街道职责
-/
def check_e9d04fe8975e_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助做好辖区内犬只的狂犬病免疫接种、登记以及流浪犬的控制和处置等工作", false⟩
theorem rule_e9d04fe8975e_5 (xs : List Entry) :
    review check_e9d04fe8975e_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e9d04fe8975e_5 x :=
  witness _ _
example : tests check_e9d04fe8975e_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第四条（节选）　村（居）民委员会应当发挥基层群众自治组织的功能和优势，协助做好养老服务工作。
村居委员会职责
-/
def check_2fd93f15a258_4 : Rule := ⟨.committees, "村（居）民委员会", "发挥基层群众自治组织的功能和优势，协助做好养老服务工作", false⟩
theorem rule_2fd93f15a258_4 (xs : List Entry) :
    review check_2fd93f15a258_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2fd93f15a258_4 x :=
  witness _ _
example : tests check_2fd93f15a258_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第十六条（节选）　乡（镇）人民政府、街道办事处应当落实政府购买服务、经费补贴等扶持政策，推动养老服务设施建设，协调做好区域内居家社区养老服务的其他工作。
乡镇和街道职责
-/
def check_2fd93f15a258_16 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "落实政府购买服务、经费补贴等扶持政策，推动养老服务设施建设，协调做好区域内居家社区养老服务的其他工作", false⟩
theorem rule_2fd93f15a258_16 (xs : List Entry) :
    review check_2fd93f15a258_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2fd93f15a258_16 x :=
  witness _ _
example : tests check_2fd93f15a258_16 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当在职责范围内做好畜禽养殖污染防治工作，协助有关部门做好本行政区域内的畜禽养殖污染防治相关工作。
乡镇和街道职责
-/
def check_6d3924ce6023_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "在职责范围内做好畜禽养殖污染防治工作，协助有关部门做好本行政区域内的畜禽养殖污染防治相关工作", false⟩
theorem rule_6d3924ce6023_5 (xs : List Entry) :
    review check_6d3924ce6023_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d3924ce6023_5 x :=
  witness _ _
example : tests check_6d3924ce6023_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文节选
第二十五条（节选）　乡（镇）人民政府、街道办事处应当做好畜禽养殖污染防治的日常巡查工作，定期了解、核实本行政区域内畜禽养殖和污染防治相关信息，并建立电子管理台账，与相关部门数据共享。
乡镇和街道职责
-/
def check_6d3924ce6023_25 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好畜禽养殖污染防治的日常巡查工作，定期了解、核实本行政区域内畜禽养殖和污染防治相关信息，并建立电子管理台账，与相关部门数据共享", false⟩
theorem rule_6d3924ce6023_25 (xs : List Entry) :
    review check_6d3924ce6023_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d3924ce6023_25 x :=
  witness _ _
example : tests check_6d3924ce6023_25 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
