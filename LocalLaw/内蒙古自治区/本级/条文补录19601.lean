import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《内蒙古自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90a6017ee
原文节选
第二十二条（节选）　前款所列场所具体周边距离，由自治区人民政府规定。
指定办理主体与事项
-/
def check_c1c170cfee18_22 : Rule :=
  ⟨"自治区人民政府", "规定", .responsible⟩
def applies_c1c170cfee18_22 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "前款所列场所具体周边距离" && review check_c1c170cfee18_22 e == .carriedOut
theorem rule_c1c170cfee18_22 (s : String → Bool) (e : Evidence) :
    applies_c1c170cfee18_22 s e = true ↔ s "前款所列场所具体周边距离" = true ∧
    e.sameCase = true ∧ e.identity "自治区人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "规定" = .yes ∧ e.conditions = .yes ∧ e.action "自治区人民政府" "规定" = .yes := by
  unfold applies_c1c170cfee18_22
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_c1c170cfee18_22 e
example : tests check_c1c170cfee18_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_c1c170cfee18_22 (fun _ => false) e = false := rfl

/- 《内蒙古自治区引绰济辽工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1957aee30cb
原文节选
第六条（节选）　自治区人民政府确定的引绰济辽工程管理单位具体负责引绰济辽工程的质量、安全、生态环境保护、水质保护、供水保障以及日常运营维护管理。
职责主体与前置条件
-/
def check_41255d3280e0_6 : Rule :=
  ⟨"自治区人民政府确定的引绰济辽工程管理单位", "引绰济辽工程的质量、安全、生态环境保护、水质保护、供水保障以及日常运营维护管理", .responsible⟩
def applies_41255d3280e0_6 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_41255d3280e0_6 e == .carriedOut
theorem rule_41255d3280e0_6 (s : String → Bool) (e : Evidence) :
    applies_41255d3280e0_6 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "自治区人民政府确定的引绰济辽工程管理单位" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "引绰济辽工程的质量、安全、生态环境保护、水质保护、供水保障以及日常运营维护管理" = .yes ∧ e.conditions = .yes ∧ e.action "自治区人民政府确定的引绰济辽工程管理单位" "引绰济辽工程的质量、安全、生态环境保护、水质保护、供水保障以及日常运营维护管理" = .yes := by
  unfold applies_41255d3280e0_6
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_41255d3280e0_6 e
example : tests check_41255d3280e0_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_41255d3280e0_6 (fun _ => false) e = false := rfl

/- 《内蒙古自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22bd989f0eb7
原文节选
第十八条（节选）　自治区气象主管机构负责飞机增雨作业区域和地面增雨、防雹布点的审核、报批及作业资格审查，管理和调配人工影响局部天气专用物资，监督作业安全，提供技术指导和服务，进行作业效果的分析、验证。
职责主体与前置条件
-/
def check_eb56db333575_18 : Rule :=
  ⟨"自治区气象主管机构", "飞机增雨作业区域和地面增雨、防雹布点的审核、报批及作业资格审查", .responsible⟩
def applies_eb56db333575_18 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_eb56db333575_18 e == .carriedOut
theorem rule_eb56db333575_18 (s : String → Bool) (e : Evidence) :
    applies_eb56db333575_18 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "自治区气象主管机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "飞机增雨作业区域和地面增雨、防雹布点的审核、报批及作业资格审查" = .yes ∧ e.conditions = .yes ∧ e.action "自治区气象主管机构" "飞机增雨作业区域和地面增雨、防雹布点的审核、报批及作业资格审查" = .yes := by
  unfold applies_eb56db333575_18
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_eb56db333575_18 e
example : tests check_eb56db333575_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_eb56db333575_18 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
