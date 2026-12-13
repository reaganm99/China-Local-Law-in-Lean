import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
原文节选
第三条（节选）　本条例所称公园，是指具备园林景观和服务设施，具有改善生态、美化环境、休闲游憩、健身娱乐、传承文化、保护资源、科普教育和应急避难等功能，向公众开放的场所，包括综合公园、社区公园、专类公园、游园、口袋公园、广场以及风景游憩绿地等。
地方用语在完整释义下的个案归类
-/
def check_89b2e074d9b3_3 : Rule :=
  ⟨"公园", "具备园林景观和服务设施，具有改善生态、美化环境、休闲游憩、健身娱乐、传承文化、保护资源、科普教育和应急避难等功能，向公众开放的场所，包括综合公园、社区公园、专类公园、游园、口袋公园、广场以及风景游憩绿地等"⟩
theorem rule_89b2e074d9b3_3 (e : Review) :
    assess check_89b2e074d9b3_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_89b2e074d9b3_3.term = .yes ∧
      ((e.description check_89b2e074d9b3_3.meaning = .yes ∧ e.usage check_89b2e074d9b3_3.term = .no) ∨
       (e.description check_89b2e074d9b3_3.meaning = .no ∧ e.usage check_89b2e074d9b3_3.term = .yes)) :=
  conflict_iff check_89b2e074d9b3_3 e
example : tests check_89b2e074d9b3_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第三条（节选）　本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。
地方用语在完整释义下的个案归类
-/
def check_675c1008128c_3 : Rule :=
  ⟨"生活垃圾", "在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物"⟩
theorem rule_675c1008128c_3 (e : Review) :
    assess check_675c1008128c_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_675c1008128c_3.term = .yes ∧
      ((e.description check_675c1008128c_3.meaning = .yes ∧ e.usage check_675c1008128c_3.term = .no) ∨
       (e.description check_675c1008128c_3.meaning = .no ∧ e.usage check_675c1008128c_3.term = .yes)) :=
  conflict_iff check_675c1008128c_3 e
example : tests check_675c1008128c_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
