import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第二十一条（节选）　行业协会商会应当按照国家、省和本市有关规定，加强行业自律，
依明示要求办理
-/
def check_493a3e7989c6_21 : Rule := ⟨"行业协会商会", .instruction, "按照国家、省和本市有关规定", "加强行业自律"⟩
theorem rule_493a3e7989c6_21 (e : Evidence) :
    review check_493a3e7989c6_21 e = .missing ↔ gap check_493a3e7989c6_21 e :=
  gap_iff check_493a3e7989c6_21 e
example : tests check_493a3e7989c6_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《德阳市孝文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153993e893a5d
原文节选
第四条（节选）　市、县（市、区）人民政府应当根据需要，统筹做好孝文化资源保护传承工作，
根据实际情况办理
-/
def check_14dd5fec70dc_4 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据需要", "统筹做好孝文化资源保护传承工作"⟩
theorem rule_14dd5fec70dc_4 (e : Evidence) :
    review check_14dd5fec70dc_4 e = .missing ↔ gap check_14dd5fec70dc_4 e :=
  gap_iff check_14dd5fec70dc_4 e
example : tests check_14dd5fec70dc_4 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《德阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7607120bf5
原文节选
第十四条（节选）　设计单位应当按照海绵城市规划设计要求和技术规范，开展规划方案设计、初步设计和施工图设计。
依明示要求办理
-/
def check_6807aac419f3_14 : Rule := ⟨"设计单位", .instruction, "按照海绵城市规划设计要求和技术规范", "开展规划方案设计、初步设计和施工图设计"⟩
theorem rule_6807aac419f3_14 (e : Evidence) :
    review check_6807aac419f3_14 e = .missing ↔ gap check_6807aac419f3_14 e :=
  gap_iff check_6807aac419f3_14 e
example : tests check_6807aac419f3_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《德阳市绵竹年画保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01b3ee33533a
原文节选
第七条（节选）　市、县（市、区）人民政府应当根据保护工作需要，组织开展绵竹年画资源调查工作。
根据实际情况办理
-/
def check_2ce8be850ce8_7 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据保护工作需要", "组织开展绵竹年画资源调查工作"⟩
theorem rule_2ce8be850ce8_7 (e : Evidence) :
    review check_2ce8be850ce8_7 e = .missing ↔ gap check_2ce8be850ce8_7 e :=
  gap_iff check_2ce8be850ce8_7 e
example : tests check_2ce8be850ce8_7 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
