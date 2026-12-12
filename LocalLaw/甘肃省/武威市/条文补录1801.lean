import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第五十五条（节选）　经征求意见认为法规案不够成熟，仍需进一步论证修改的，市人民代表大会法制工作机构应当根据征求意见，进行逐项论证修改后建议列入会议议程进行表决。
根据实际情况办理
-/
def check_2655412843ea_55 : Rule := ⟨"经征求意见认为法规案不够成熟，仍需进一步论证修改的，市人民代表大会法制工作机构", .circumstance, "根据征求意见", "进行逐项论证修改后建议列入会议议程进行表决"⟩
theorem rule_2655412843ea_55 (e : Evidence) :
    review check_2655412843ea_55 e = .missing ↔ gap check_2655412843ea_55 e :=
  gap_iff check_2655412843ea_55 e
example : tests check_2655412843ea_55 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武威市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978b19a58634d1
原文节选
第十八条（节选）　市、县（区）人民政府及其有关部门应当根据电动车发展需要，组织有关部门科学规划城乡道路，
根据实际情况办理
-/
def check_c4522fdc9e03_18 : Rule := ⟨"市、县（区）人民政府及其有关部门", .circumstance, "根据电动车发展需要", "组织有关部门科学规划城乡道路"⟩
theorem rule_c4522fdc9e03_18 (e : Evidence) :
    review check_c4522fdc9e03_18 e = .missing ↔ gap check_c4522fdc9e03_18 e :=
  gap_iff check_c4522fdc9e03_18 e
example : tests check_c4522fdc9e03_18 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第二十三条（节选）　市、县（区）人民政府水行政主管部门应当按照国家及本省有关规定，确定本行政区域的重点监控用水单位名录。
依明示要求办理
-/
def check_4e54edfe860c_23 : Rule := ⟨"市、县（区）人民政府水行政主管部门", .instruction, "按照国家及本省有关规定", "确定本行政区域的重点监控用水单位名录"⟩
theorem rule_4e54edfe860c_23 (e : Evidence) :
    review check_4e54edfe860c_23 e = .missing ↔ gap check_4e54edfe860c_23 e :=
  gap_iff check_4e54edfe860c_23 e
example : tests check_4e54edfe860c_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
