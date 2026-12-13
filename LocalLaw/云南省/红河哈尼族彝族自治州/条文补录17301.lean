import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165839cfbe10d49
原文节选
第二条（节选）　本条例所称的非物质文化遗产项目代表性传承人（以下简称非遗代表性传承人），是指经县级以上人民政府文化行政主管部门认定公布，承担国家级、省级、州级、县（市）级非物质文化遗产项目（以下简称非遗项目）保护传承责任的公民。
地方用语在完整释义下的个案归类
-/
def check_9cd403870e4a_2 : Rule :=
  ⟨"非物质文化遗产项目代表性传承人（以下简称非遗代表性传承人）", "经县级以上人民政府文化行政主管部门认定公布，承担国家级、省级、州级、县（市）级非物质文化遗产项目（以下简称非遗项目）保护传承责任的公民"⟩
theorem rule_9cd403870e4a_2 (e : Review) :
    assess check_9cd403870e4a_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9cd403870e4a_2.term = .yes ∧
      ((e.description check_9cd403870e4a_2.meaning = .yes ∧ e.usage check_9cd403870e4a_2.term = .no) ∨
       (e.description check_9cd403870e4a_2.meaning = .no ∧ e.usage check_9cd403870e4a_2.term = .yes)) :=
  conflict_iff check_9cd403870e4a_2 e
example : tests check_9cd403870e4a_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
