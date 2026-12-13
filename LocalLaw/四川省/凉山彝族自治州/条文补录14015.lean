import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第三条（节选）　本条例所称城市市容和环境卫生管理，是指政府领导、部门协作，对城市化管理区域的容貌秩序、环境卫生、设施建设、公共服务和绿化生态等进行规范和治理的活动。
本法规术语与完整定义的双向比对
-/
def check_5fbb5c80a713_3 : Rule :=
  ⟨"城市市容和环境卫生管理", "政府领导、部门协作，对城市化管理区域的容貌秩序、环境卫生、设施建设、公共服务和绿化生态等进行规范和治理的活动"⟩
theorem rule_5fbb5c80a713_3 (e : Review) :
    assess check_5fbb5c80a713_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5fbb5c80a713_3.term = .yes ∧
      ((e.description check_5fbb5c80a713_3.meaning = .yes ∧ e.usage check_5fbb5c80a713_3.term = .no) ∨
       (e.description check_5fbb5c80a713_3.meaning = .no ∧ e.usage check_5fbb5c80a713_3.term = .yes)) :=
  conflict_iff check_5fbb5c80a713_3 e
example : tests check_5fbb5c80a713_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
