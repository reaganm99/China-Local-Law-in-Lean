import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第四十四条（节选）　市、县（区）人民政府市容和环境卫生主管部门应当根据环境卫生设施建设专项规划，设置垃圾中转站、垃圾投放点、密闭式垃圾箱（筒）、垃圾处理场所等环境卫生设施。
依明示要求办理
-/
def check_758078a36296_44 : Rule := ⟨"市、县（区）人民政府市容和环境卫生主管部门", .instruction, "根据环境卫生设施建设专项规划", "设置垃圾中转站、垃圾投放点、密闭式垃圾箱（筒）、垃圾处理场所等环境卫生设施"⟩
theorem rule_758078a36296_44 (e : Evidence) :
    review check_758078a36296_44 e = .missing ↔ gap check_758078a36296_44 e :=
  gap_iff check_758078a36296_44 e
example : tests check_758078a36296_44 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《那曲市那曲冬虫夏草保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963226b38c4c17
原文节选
第二十二条（节选）　市、县（区）、乡镇人民政府和有关部门应当按照各自职责，扶持和培育那曲冬虫夏草品牌，
依明示要求办理
-/
def check_5972f075a288_22 : Rule := ⟨"市、县（区）、乡镇人民政府和有关部门", .instruction, "按照各自职责", "扶持和培育那曲冬虫夏草品牌"⟩
theorem rule_5972f075a288_22 (e : Evidence) :
    review check_5972f075a288_22 e = .missing ↔ gap check_5972f075a288_22 e :=
  gap_iff check_5972f075a288_22 e
example : tests check_5972f075a288_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
