import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《湖州市桑基鱼塘系统保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8aebefc6610
原文节选
第三条（节选）　本规定所称桑基鱼塘系统，是指为适应洼地环境而形成的“塘基种桑、桑叶喂蚕、蚕沙养鱼、鱼粪肥塘、塘泥壅桑”的传统循环农业模式，以及由此衍生的生态农业景观和鱼桑文化。
本法规术语与完整定义的双向比对
-/
def check_84f01610e703_3 : Rule :=
  ⟨"桑基鱼塘系统", "为适应洼地环境而形成的“塘基种桑、桑叶喂蚕、蚕沙养鱼、鱼粪肥塘、塘泥壅桑”的传统循环农业模式，以及由此衍生的生态农业景观和鱼桑文化"⟩
theorem rule_84f01610e703_3 (e : Review) :
    assess check_84f01610e703_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_84f01610e703_3.term = .yes ∧
      ((e.description check_84f01610e703_3.meaning = .yes ∧ e.usage check_84f01610e703_3.term = .no) ∨
       (e.description check_84f01610e703_3.meaning = .no ∧ e.usage check_84f01610e703_3.term = .yes)) :=
  conflict_iff check_84f01610e703_3 e
example : tests check_84f01610e703_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖州市预防和化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523
原文节选
第三条（节选）　本条例所称矛盾纠纷，是指在自然人、法人和非法人组织之间发生的，以及国家机关因履行职责与当事人之间发生的，影响和谐的争议和冲突。
本法规术语与完整定义的双向比对
-/
def check_eaa655a05615_3 : Rule :=
  ⟨"矛盾纠纷", "在自然人、法人和非法人组织之间发生的，以及国家机关因履行职责与当事人之间发生的，影响和谐的争议和冲突"⟩
theorem rule_eaa655a05615_3 (e : Review) :
    assess check_eaa655a05615_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_eaa655a05615_3.term = .yes ∧
      ((e.description check_eaa655a05615_3.meaning = .yes ∧ e.usage check_eaa655a05615_3.term = .no) ∨
       (e.description check_eaa655a05615_3.meaning = .no ∧ e.usage check_eaa655a05615_3.term = .yes)) :=
  conflict_iff check_eaa655a05615_3 e
example : tests check_eaa655a05615_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
