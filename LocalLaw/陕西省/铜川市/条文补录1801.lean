import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《铜川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6478bd34be9
原文节选
第五条（节选）　海绵城市建设应当按照城市新建区域建设和城市已建区域改造相结合的原则，坚持经济适用、急缓有序、突出重点。
依明示要求办理
-/
def check_68bf4bd9a833_5 : Rule := ⟨"海绵城市建设", .instruction, "按照城市新建区域建设和城市已建区域改造相结合的原则", "坚持经济适用、急缓有序、突出重点"⟩
theorem rule_68bf4bd9a833_5 (e : Evidence) :
    review check_68bf4bd9a833_5 e = .missing ↔ gap check_68bf4bd9a833_5 e :=
  gap_iff check_68bf4bd9a833_5 e
example : tests check_68bf4bd9a833_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第十一条（节选）　市、（县）区人民政府应当按照产生者付费原则，建立健全生活垃圾处理收费制度。
依明示要求办理
-/
def check_b3e9e3a88205_11 : Rule := ⟨"市、（县）区人民政府", .instruction, "按照产生者付费原则", "建立健全生活垃圾处理收费制度"⟩
theorem rule_b3e9e3a88205_11 (e : Evidence) :
    review check_b3e9e3a88205_11 e = .missing ↔ gap check_b3e9e3a88205_11 e :=
  gap_iff check_b3e9e3a88205_11 e
example : tests check_b3e9e3a88205_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
