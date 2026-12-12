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

/- 《七台河市倭肯河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c14f0d6413
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当在职责范围内开展倭肯河流域水环境保护工作，进行日常巡查，发现问题及时报告并协调督促处理。
乡镇和街道职责
-/
def check_4f04aee2ba23_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在职责范围内开展倭肯河流域水环境保护工作，进行日常巡查，发现问题及时报告并协调督促处理", false⟩
theorem rule_4f04aee2ba23_5 (xs : List Entry) :
    review check_4f04aee2ba23_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f04aee2ba23_5 x :=
  witness _ _
example : tests check_4f04aee2ba23_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《七台河市医疗废物管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c2e8206435
原文节选
第四条（节选）　县级以上地方人民政府应当加强医疗废物集中处置能力建设。
县级以上职责
-/
def check_a2e226b1d298_4 : Rule := ⟨.countyUp, "县级以上地方人民政府", "加强医疗废物集中处置能力建设", false⟩
theorem rule_a2e226b1d298_4 (xs : List Entry) :
    review check_a2e226b1d298_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a2e226b1d298_4 x :=
  witness _ _
example : tests check_a2e226b1d298_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《七台河市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfee617204f2
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处应当督促本辖区内相关单位和个人做好建筑垃圾管理工作，及时发现、制止建筑垃圾处理活动中的违法行为，并向城市管理主管部门报告。
乡镇和街道职责
-/
def check_0404b09ee550_7 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "督促本辖区内相关单位和个人做好建筑垃圾管理工作，及时发现、制止建筑垃圾处理活动中的违法行为，并向城市管理主管部门报告", false⟩
theorem rule_0404b09ee550_7 (xs : List Entry) :
    review check_0404b09ee550_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0404b09ee550_7 x :=
  witness _ _
example : tests check_0404b09ee550_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《七台河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当按照县（区）精神文明建设工作机构的统筹部署，做好本辖区的文明行为促进工作。
乡镇和街道职责
-/
def check_eeaafe91fb3f_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照县（区）精神文明建设工作机构的统筹部署，做好本辖区的文明行为促进工作", false⟩
theorem rule_eeaafe91fb3f_6 (xs : List Entry) :
    review check_eeaafe91fb3f_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eeaafe91fb3f_6 x :=
  witness _ _
example : tests check_eeaafe91fb3f_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《七台河市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c05f4d6c75
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当督促本辖区内相关单位和个人做好煤矸石污染环境防治工作，及时发现、制止和配合查处煤矸石污染环境违法行为。
乡镇和街道职责
-/
def check_2a112754cd8e_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "督促本辖区内相关单位和个人做好煤矸石污染环境防治工作，及时发现、制止和配合查处煤矸石污染环境违法行为", false⟩
theorem rule_2a112754cd8e_6 (xs : List Entry) :
    review check_2a112754cd8e_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2a112754cd8e_6 x :=
  witness _ _
example : tests check_2a112754cd8e_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
