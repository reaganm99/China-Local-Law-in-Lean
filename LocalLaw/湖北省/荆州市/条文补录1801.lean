import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《荆州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
原文节选
第五条（节选）　市城市管理、财政、发展和改革、国土资源、公安、工商行政、环境保护、交通、旅游、林业、民政、民族宗教、文化、水利等部门，应当按照各自职责，共同做好古城保护工作。
依明示要求办理
-/
def check_be6abbd573cf_5 : Rule := ⟨"市城市管理、财政、发展和改革、国土资源、公安、工商行政、环境保护、交通、旅游、林业、民政、民族宗教、文化、水利等部门，", .instruction, "按照各自职责", "共同做好古城保护工作"⟩
theorem rule_be6abbd573cf_5 (e : Evidence) :
    review check_be6abbd573cf_5 e = .missing ↔ gap check_be6abbd573cf_5 e :=
  gap_iff check_be6abbd573cf_5 e
example : tests check_be6abbd573cf_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《荆州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540
原文节选
第四条（节选）　国家机关、企业事业单位和其他社会组织应当结合自身实际，开展文明创建活动，
结合特定情况办理
-/
def check_de46115e1705_4 : Rule := ⟨"国家机关、企业事业单位和其他社会组织", .consider, "结合自身实际", "开展文明创建活动"⟩
theorem rule_de46115e1705_4 (e : Evidence) :
    review check_de46115e1705_4 e = .missing ↔ gap check_de46115e1705_4 e :=
  gap_iff check_de46115e1705_4 e
example : tests check_de46115e1705_4 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第三十三条（节选）　市、区人民政府及其有关部门应当按照自然恢复为主、自然恢复与人工修复相结合的原则，依法编制沮漳河流域生态修复方案，
依明示要求办理
-/
def check_eec162da5149_33 : Rule := ⟨"市、区人民政府及其有关部门", .instruction, "按照自然恢复为主、自然恢复与人工修复相结合的原则", "依法编制沮漳河流域生态修复方案"⟩
theorem rule_eec162da5149_33 (e : Evidence) :
    review check_eec162da5149_33 e = .missing ↔ gap check_eec162da5149_33 e :=
  gap_iff check_eec162da5149_33 e
example : tests check_eec162da5149_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《荆州市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557
原文节选
第八条（节选）　市、区人民政府和纪南生态文化旅游区管理委员会应当按照相关规划的要求，优化产业布局，
依明示要求办理
-/
def check_da85bf6c716e_8 : Rule := ⟨"市、区人民政府和纪南生态文化旅游区管理委员会", .instruction, "按照相关规划的要求", "优化产业布局"⟩
theorem rule_da85bf6c716e_8 (e : Evidence) :
    review check_da85bf6c716e_8 e = .missing ↔ gap check_da85bf6c716e_8 e :=
  gap_iff check_da85bf6c716e_8 e
example : tests check_da85bf6c716e_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
