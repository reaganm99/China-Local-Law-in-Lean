import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文节选
第五十一条（节选）　本条例所称主要林木，是指国务院林业主管部门公布的目录中所列林木和省人民政府林业主管部门依法确定的林木。
本法规术语与完整定义的双向比对
-/
def check_b74b4ce88ee8_51 : Rule :=
  ⟨"主要林木", "国务院林业主管部门公布的目录中所列林木和省人民政府林业主管部门依法确定的林木"⟩
theorem rule_b74b4ce88ee8_51 (e : Review) :
    assess check_b74b4ce88ee8_51 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b74b4ce88ee8_51.term = .yes ∧
      ((e.description check_b74b4ce88ee8_51.meaning = .yes ∧ e.usage check_b74b4ce88ee8_51.term = .no) ∨
       (e.description check_b74b4ce88ee8_51.meaning = .no ∧ e.usage check_b74b4ce88ee8_51.term = .yes)) :=
  conflict_iff check_b74b4ce88ee8_51 e
example : tests check_b74b4ce88ee8_51 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
