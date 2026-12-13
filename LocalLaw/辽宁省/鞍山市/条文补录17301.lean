import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《鞍山市矿山地质环境治理恢复条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750
原文节选
第二条（节选）　本条例所称矿山地质环境治理恢复，是指对因矿山勘探、开采造成的山体植被破坏和土地挖损、塌陷、压占、污染及水土流失等生态破坏和环境污染，采取土地复垦和植被恢复等工程技术及生物措施进行的治理恢复活动。
地方用语在完整释义下的个案归类
-/
def check_cab53316512f_2 : Rule :=
  ⟨"矿山地质环境治理恢复", "对因矿山勘探、开采造成的山体植被破坏和土地挖损、塌陷、压占、污染及水土流失等生态破坏和环境污染，采取土地复垦和植被恢复等工程技术及生物措施进行的治理恢复活动"⟩
theorem rule_cab53316512f_2 (e : Review) :
    assess check_cab53316512f_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_cab53316512f_2.term = .yes ∧
      ((e.description check_cab53316512f_2.meaning = .yes ∧ e.usage check_cab53316512f_2.term = .no) ∨
       (e.description check_cab53316512f_2.meaning = .no ∧ e.usage check_cab53316512f_2.term = .yes)) :=
  conflict_iff check_cab53316512f_2 e
example : tests check_cab53316512f_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
