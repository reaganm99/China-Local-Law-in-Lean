import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《常德市城市河湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610792580516
原文节选
第十六条（节选）　市、区人民政府（管理委员会）应当依照城市排水和污水处理规划，建设雨水、污水分流的排水管网和污水处理设施。
依明示要求办理
-/
def check_9be2a5f6bec0_16 : Rule := ⟨"市、区人民政府（管理委员会）", .instruction, "依照城市排水和污水处理规划", "建设雨水、污水分流的排水管网和污水处理设施"⟩
theorem rule_9be2a5f6bec0_16 (e : Evidence) :
    review check_9be2a5f6bec0_16 e = .missing ↔ gap check_9be2a5f6bec0_16 e :=
  gap_iff check_9be2a5f6bec0_16 e
example : tests check_9be2a5f6bec0_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《常德市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef715ee50ce
原文节选
第十七条（节选）　城镇生活垃圾投放管理责任人应当按照生活垃圾治理专项规划，设置收集点和收集容器，
依明示要求办理
-/
def check_b9067eec8956_17 : Rule := ⟨"城镇生活垃圾投放管理责任人", .instruction, "按照生活垃圾治理专项规划", "设置收集点和收集容器"⟩
theorem rule_b9067eec8956_17 (e : Evidence) :
    review check_b9067eec8956_17 e = .missing ↔ gap check_b9067eec8956_17 e :=
  gap_iff check_b9067eec8956_17 e
example : tests check_b9067eec8956_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《常德市西洞庭湖国际重要湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a061075dde050f
原文节选
第七条（节选）　西洞庭湖国际重要湿地周边乡镇人民政府（街道办事处）应当按照湿地保护的具体要求，做好相关工作；
依明示要求办理
-/
def check_721238442bfd_7 : Rule := ⟨"西洞庭湖国际重要湿地周边乡镇人民政府（街道办事处）", .instruction, "按照湿地保护的具体要求", "做好相关工作"⟩
theorem rule_721238442bfd_7 (e : Evidence) :
    review check_721238442bfd_7 e = .missing ↔ gap check_721238442bfd_7 e :=
  gap_iff check_721238442bfd_7 e
example : tests check_721238442bfd_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
