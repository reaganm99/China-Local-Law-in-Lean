import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《唐山市促进企业科技进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72
原文节选
第二条（节选）　本条例所称企业科技进步，是指企业采用先进技术、工艺、设备、新型材料和科学管理方法进行的技术开发、技术改造、技术引进、吸收和创新以及科技成果推广与应用等活动。
本法规术语与完整定义的双向比对
-/
def check_e5b6c16f48c5_2 : Rule :=
  ⟨"企业科技进步", "企业采用先进技术、工艺、设备、新型材料和科学管理方法进行的技术开发、技术改造、技术引进、吸收和创新以及科技成果推广与应用等活动"⟩
theorem rule_e5b6c16f48c5_2 (e : Review) :
    assess check_e5b6c16f48c5_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e5b6c16f48c5_2.term = .yes ∧
      ((e.description check_e5b6c16f48c5_2.meaning = .yes ∧ e.usage check_e5b6c16f48c5_2.term = .no) ∨
       (e.description check_e5b6c16f48c5_2.meaning = .no ∧ e.usage check_e5b6c16f48c5_2.term = .yes)) :=
  conflict_iff check_e5b6c16f48c5_2 e
example : tests check_e5b6c16f48c5_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《唐山市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605
原文节选
第三条（节选）　本条例所称农村公路是指纳入农村公路规划，并按照公路工程技术标准修建的县道、乡道、村道及其所属设施。
本法规术语与完整定义的双向比对
-/
def check_ac3e881e7463_3 : Rule :=
  ⟨"农村公路", "纳入农村公路规划，并按照公路工程技术标准修建的县道、乡道、村道及其所属设施"⟩
theorem rule_ac3e881e7463_3 (e : Review) :
    assess check_ac3e881e7463_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ac3e881e7463_3.term = .yes ∧
      ((e.description check_ac3e881e7463_3.meaning = .yes ∧ e.usage check_ac3e881e7463_3.term = .no) ∨
       (e.description check_ac3e881e7463_3.meaning = .no ∧ e.usage check_ac3e881e7463_3.term = .yes)) :=
  conflict_iff check_ac3e881e7463_3 e
example : tests check_ac3e881e7463_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第二十二条（节选）　本条例所称业主，是指物业管理区域不动产权属证书或者不动产登记簿记载的房屋所有权人。
本法规术语与完整定义的双向比对
-/
def check_25c00395baee_22 : Rule :=
  ⟨"业主", "物业管理区域不动产权属证书或者不动产登记簿记载的房屋所有权人"⟩
theorem rule_25c00395baee_22 (e : Review) :
    assess check_25c00395baee_22 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_25c00395baee_22.term = .yes ∧
      ((e.description check_25c00395baee_22.meaning = .yes ∧ e.usage check_25c00395baee_22.term = .no) ∨
       (e.description check_25c00395baee_22.meaning = .no ∧ e.usage check_25c00395baee_22.term = .yes)) :=
  conflict_iff check_25c00395baee_22 e
example : tests check_25c00395baee_22 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
