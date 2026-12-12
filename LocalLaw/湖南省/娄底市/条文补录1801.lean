import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《娄底市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f316b5653f54
原文节选
第八条（节选）　市人民政府应当按照便于识别和分类投放的原则，组织制定农村生活垃圾分类指导目录，
依明示要求办理
-/
def check_27f368b6d440_8 : Rule := ⟨"市人民政府", .instruction, "按照便于识别和分类投放的原则", "组织制定农村生活垃圾分类指导目录"⟩
theorem rule_27f368b6d440_8 (e : Evidence) :
    review check_27f368b6d440_8 e = .missing ↔ gap check_27f368b6d440_8 e :=
  gap_iff check_27f368b6d440_8 e
example : tests check_27f368b6d440_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
原文节选
第二十条（节选）　湄江风景名胜区管理机构、娄底市白马灌区管理机构、涟源市水行政主管部门和生态环境主管部门、湄江风景名胜区所在地乡镇人民政府应当按照各自职责，严格保护湄江风景名胜区内的水资源水环境，
依明示要求办理
-/
def check_b65071f4cc50_20 : Rule := ⟨"湄江风景名胜区管理机构、娄底市白马灌区管理机构、涟源市水行政主管部门和生态环境主管部门、湄江风景名胜区所在地乡镇人民政府", .instruction, "按照各自职责", "严格保护湄江风景名胜区内的水资源水环境"⟩
theorem rule_b65071f4cc50_20 (e : Evidence) :
    review check_b65071f4cc50_20 e = .missing ↔ gap check_b65071f4cc50_20 e :=
  gap_iff check_b65071f4cc50_20 e
example : tests check_b65071f4cc50_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第三十三条（节选）　市、资江流域县（市）人民政府应当根据长江流域发展规划、国土空间规划的要求，调整产业结构，
依明示要求办理
-/
def check_38abec50d712_33 : Rule := ⟨"市、资江流域县（市）人民政府", .instruction, "根据长江流域发展规划、国土空间规划的要求", "调整产业结构"⟩
theorem rule_38abec50d712_33 (e : Evidence) :
    review check_38abec50d712_33 e = .missing ↔ gap check_38abec50d712_33 e :=
  gap_iff check_38abec50d712_33 e
example : tests check_38abec50d712_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第三十七条（节选）　市、资江流域县（市）人民政府应当按照国家、省关于加强长江流域综合立体交通体系建设的要求，推进航道恢复，
依明示要求办理
-/
def check_38abec50d712_37 : Rule := ⟨"市、资江流域县（市）人民政府", .instruction, "按照国家、省关于加强长江流域综合立体交通体系建设的要求", "推进航道恢复"⟩
theorem rule_38abec50d712_37 (e : Evidence) :
    review check_38abec50d712_37 e = .missing ↔ gap check_38abec50d712_37 e :=
  gap_iff check_38abec50d712_37 e
example : tests check_38abec50d712_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
