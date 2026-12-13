import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文节选
第三条（节选）　本条例所称红色资源是指新民主主义革命时期，在本市行政区域内传播马克思列宁主义和中国共产党团结带领人民进行革命活动所形成的具有纪念、教育意义或者史料价值的旧址、遗址、遗迹、代表性建筑、纪念设施和代表性可移动实物，以及新中国成立后兴建的与新民主主义革命有关的纪念设施。
地方用语在完整释义下的个案归类
-/
def check_dc5c40e35aa3_3 : Rule :=
  ⟨"红色资源", "新民主主义革命时期，在本市行政区域内传播马克思列宁主义和中国共产党团结带领人民进行革命活动所形成的具有纪念、教育意义或者史料价值的旧址、遗址、遗迹、代表性建筑、纪念设施和代表性可移动实物，以及新中国成立后兴建的与新民主主义革命有关的纪念设施"⟩
theorem rule_dc5c40e35aa3_3 (e : Review) :
    assess check_dc5c40e35aa3_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_dc5c40e35aa3_3.term = .yes ∧
      ((e.description check_dc5c40e35aa3_3.meaning = .yes ∧ e.usage check_dc5c40e35aa3_3.term = .no) ∨
       (e.description check_dc5c40e35aa3_3.meaning = .no ∧ e.usage check_dc5c40e35aa3_3.term = .yes)) :=
  conflict_iff check_dc5c40e35aa3_3 e
example : tests check_dc5c40e35aa3_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
