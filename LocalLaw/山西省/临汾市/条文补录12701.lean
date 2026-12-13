import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第二条（节选）　本条例所称农村环境卫生综合治理是指农村环境卫生基础设施建设、垃圾治理、污水治理、农业面源污染治理、村容村貌的优化保持及其监督管理等活动。
本法规术语与完整定义的双向比对
-/
def check_d2161f2e7789_2 : Rule :=
  ⟨"农村环境卫生综合治理", "农村环境卫生基础设施建设、垃圾治理、污水治理、农业面源污染治理、村容村貌的优化保持及其监督管理等活动"⟩
theorem rule_d2161f2e7789_2 (e : Review) :
    assess check_d2161f2e7789_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d2161f2e7789_2.term = .yes ∧
      ((e.description check_d2161f2e7789_2.meaning = .yes ∧ e.usage check_d2161f2e7789_2.term = .no) ∨
       (e.description check_d2161f2e7789_2.meaning = .no ∧ e.usage check_d2161f2e7789_2.term = .yes)) :=
  conflict_iff check_d2161f2e7789_2 e
example : tests check_d2161f2e7789_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《临汾市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e80ee91fb1f2d
原文节选
第二条（节选）　本条例所称的养犬人，是指饲养犬只的单位或者个人。
本法规术语与完整定义的双向比对
-/
def check_35e55a0b33be_2 : Rule :=
  ⟨"养犬人", "饲养犬只的单位或者个人"⟩
theorem rule_35e55a0b33be_2 (e : Review) :
    assess check_35e55a0b33be_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_35e55a0b33be_2.term = .yes ∧
      ((e.description check_35e55a0b33be_2.meaning = .yes ∧ e.usage check_35e55a0b33be_2.term = .no) ∨
       (e.description check_35e55a0b33be_2.meaning = .no ∧ e.usage check_35e55a0b33be_2.term = .yes)) :=
  conflict_iff check_35e55a0b33be_2 e
example : tests check_35e55a0b33be_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《临汾市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf
原文节选
第三条（节选）　本条例所称建筑垃圾，是指建设单位、施工单位新建、改建、扩建和拆除各类建筑物、构筑物、管网等，以及居民装饰装修房屋过程中所产生的弃土、弃料及其他废弃物，包括工程渣土、工程泥浆、工程垃圾、拆除垃圾和装修垃圾等。
本法规术语与完整定义的双向比对
-/
def check_c74753939a5b_3 : Rule :=
  ⟨"建筑垃圾", "建设单位、施工单位新建、改建、扩建和拆除各类建筑物、构筑物、管网等，以及居民装饰装修房屋过程中所产生的弃土、弃料及其他废弃物，包括工程渣土、工程泥浆、工程垃圾、拆除垃圾和装修垃圾等"⟩
theorem rule_c74753939a5b_3 (e : Review) :
    assess check_c74753939a5b_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c74753939a5b_3.term = .yes ∧
      ((e.description check_c74753939a5b_3.meaning = .yes ∧ e.usage check_c74753939a5b_3.term = .no) ∨
       (e.description check_c74753939a5b_3.meaning = .no ∧ e.usage check_c74753939a5b_3.term = .yes)) :=
  conflict_iff check_c74753939a5b_3 e
example : tests check_c74753939a5b_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文节选
第二条（节选）　本条例所称文物建筑，是指县级以上人民政府核定公布为文物保护单位中的建筑物和构筑物。
本法规术语与完整定义的双向比对
-/
def check_ba257292c685_2 : Rule :=
  ⟨"文物建筑", "县级以上人民政府核定公布为文物保护单位中的建筑物和构筑物"⟩
theorem rule_ba257292c685_2 (e : Review) :
    assess check_ba257292c685_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ba257292c685_2.term = .yes ∧
      ((e.description check_ba257292c685_2.meaning = .yes ∧ e.usage check_ba257292c685_2.term = .no) ∨
       (e.description check_ba257292c685_2.meaning = .no ∧ e.usage check_ba257292c685_2.term = .yes)) :=
  conflict_iff check_ba257292c685_2 e
example : tests check_ba257292c685_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
