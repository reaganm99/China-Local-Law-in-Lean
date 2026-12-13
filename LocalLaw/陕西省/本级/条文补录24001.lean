import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《陕西省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017609596e883a9d
原文节选
第二条（节选）　本办法所称家庭暴力，是指家庭成员之间以殴打、捆绑、残害、限制人身自由以及经常性谩骂、恐吓、侮辱、诽谤、威胁、跟踪、骚扰等方式实施的身体、精神等侵害行为。
地方文件明列术语与完整释义
-/
def check_9820746e7b81_2 : Rule :=
  ⟨"家庭暴力", "家庭成员之间以殴打、捆绑、残害、限制人身自由以及经常性谩骂、恐吓、侮辱、诽谤、威胁、跟踪、骚扰等方式实施的身体、精神等侵害行为"⟩
theorem rule_9820746e7b81_2 (e : Review) :
    assess check_9820746e7b81_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9820746e7b81_2.term = .yes ∧
      ((e.description check_9820746e7b81_2.meaning = .yes ∧ e.usage check_9820746e7b81_2.term = .no) ∨
       (e.description check_9820746e7b81_2.meaning = .no ∧ e.usage check_9820746e7b81_2.term = .yes)) :=
  conflict_iff check_9820746e7b81_2 e
example : tests check_9820746e7b81_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
