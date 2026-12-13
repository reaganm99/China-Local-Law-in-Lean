import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第三条（节选）　本办法所称草原，是指天然草原和人工草地。
本法规术语与完整定义的双向比对
-/
def check_f7d01ea47b07_3 : Rule :=
  ⟨"草原", "天然草原和人工草地"⟩
theorem rule_f7d01ea47b07_3 (e : Review) :
    assess check_f7d01ea47b07_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f7d01ea47b07_3.term = .yes ∧
      ((e.description check_f7d01ea47b07_3.meaning = .yes ∧ e.usage check_f7d01ea47b07_3.term = .no) ∨
       (e.description check_f7d01ea47b07_3.meaning = .no ∧ e.usage check_f7d01ea47b07_3.term = .yes)) :=
  conflict_iff check_f7d01ea47b07_3 e
example : tests check_f7d01ea47b07_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第十六条（节选）　本条例所称的高新技术产业发展项目是指拥有自主知识产权的高新技术研究开发和产品生产（服务）项目，包括高新技术产业化项目、重大技术装备研制和重大产业技术开发项目、产业技术创新能力建设项目、产业技术升级和结构调整项目以及其他高新技术产业发展项目。
本法规术语与完整定义的双向比对
-/
def check_28b65dc24aef_16 : Rule :=
  ⟨"高新技术产业发展项目", "拥有自主知识产权的高新技术研究开发和产品生产（服务）项目，包括高新技术产业化项目、重大技术装备研制和重大产业技术开发项目、产业技术创新能力建设项目、产业技术升级和结构调整项目以及其他高新技术产业发展项目"⟩
theorem rule_28b65dc24aef_16 (e : Review) :
    assess check_28b65dc24aef_16 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_28b65dc24aef_16.term = .yes ∧
      ((e.description check_28b65dc24aef_16.meaning = .yes ∧ e.usage check_28b65dc24aef_16.term = .no) ∨
       (e.description check_28b65dc24aef_16.meaning = .no ∧ e.usage check_28b65dc24aef_16.term = .yes)) :=
  conflict_iff check_28b65dc24aef_16 e
example : tests check_28b65dc24aef_16 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
