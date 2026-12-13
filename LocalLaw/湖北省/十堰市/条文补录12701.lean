import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《十堰市社会保障卡一卡通服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a6a03602784
原文节选
第三条（节选）　本条例所称社会保障卡，是指由人力资源和社会保障部门按照国家统一标准制作发行，作为持卡人享受社会保障以及其他公共服务的民生服务卡。
本法规术语与完整定义的双向比对
-/
def check_60a17cdb9197_3 : Rule :=
  ⟨"社会保障卡", "由人力资源和社会保障部门按照国家统一标准制作发行，作为持卡人享受社会保障以及其他公共服务的民生服务卡"⟩
theorem rule_60a17cdb9197_3 (e : Review) :
    assess check_60a17cdb9197_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_60a17cdb9197_3.term = .yes ∧
      ((e.description check_60a17cdb9197_3.meaning = .yes ∧ e.usage check_60a17cdb9197_3.term = .no) ∨
       (e.description check_60a17cdb9197_3.meaning = .no ∧ e.usage check_60a17cdb9197_3.term = .yes)) :=
  conflict_iff check_60a17cdb9197_3 e
example : tests check_60a17cdb9197_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
