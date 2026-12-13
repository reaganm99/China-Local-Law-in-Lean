import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《乌鲁木齐市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a3346613fdc
原文节选
第三条（节选）　本条例所称地下综合管廊（以下简称“管廊”），是指建于城市地下用于容纳两类以上市政管线的构筑物及附属设施，包括干线管廊、支线管廊和缆线管廊。
地方用语在完整释义下的个案归类
-/
def check_34e5a026d9a4_3 : Rule :=
  ⟨"地下综合管廊（以下简称“管廊”）", "建于城市地下用于容纳两类以上市政管线的构筑物及附属设施，包括干线管廊、支线管廊和缆线管廊"⟩
theorem rule_34e5a026d9a4_3 (e : Review) :
    assess check_34e5a026d9a4_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_34e5a026d9a4_3.term = .yes ∧
      ((e.description check_34e5a026d9a4_3.meaning = .yes ∧ e.usage check_34e5a026d9a4_3.term = .no) ∨
       (e.description check_34e5a026d9a4_3.meaning = .no ∧ e.usage check_34e5a026d9a4_3.term = .yes)) :=
  conflict_iff check_34e5a026d9a4_3 e
example : tests check_34e5a026d9a4_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
