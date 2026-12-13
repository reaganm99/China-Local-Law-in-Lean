import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
原文节选
第三条（节选）　本条例所称的城市道路是指在城市供车辆、行人通行的，具备一定技术条件的市政道路、桥梁及其附属设施。
本法规术语与完整定义的双向比对
-/
def check_a8236ae3b22d_3 : Rule :=
  ⟨"城市道路", "在城市供车辆、行人通行的，具备一定技术条件的市政道路、桥梁及其附属设施"⟩
theorem rule_a8236ae3b22d_3 (e : Review) :
    assess check_a8236ae3b22d_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a8236ae3b22d_3.term = .yes ∧
      ((e.description check_a8236ae3b22d_3.meaning = .yes ∧ e.usage check_a8236ae3b22d_3.term = .no) ∨
       (e.description check_a8236ae3b22d_3.meaning = .no ∧ e.usage check_a8236ae3b22d_3.term = .yes)) :=
  conflict_iff check_a8236ae3b22d_3 e
example : tests check_a8236ae3b22d_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《齐齐哈尔市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a78a5b36480
原文节选
第三条（节选）　本条例所称公共排水与污水处理设施，是指政府投资以及其他方式筹集资金建设的提供公共服务的排水与污水处理设施。
本法规术语与完整定义的双向比对
-/
def check_e7ff7a4e0033_3 : Rule :=
  ⟨"公共排水与污水处理设施", "政府投资以及其他方式筹集资金建设的提供公共服务的排水与污水处理设施"⟩
theorem rule_e7ff7a4e0033_3 (e : Review) :
    assess check_e7ff7a4e0033_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e7ff7a4e0033_3.term = .yes ∧
      ((e.description check_e7ff7a4e0033_3.meaning = .yes ∧ e.usage check_e7ff7a4e0033_3.term = .no) ∨
       (e.description check_e7ff7a4e0033_3.meaning = .no ∧ e.usage check_e7ff7a4e0033_3.term = .yes)) :=
  conflict_iff check_e7ff7a4e0033_3 e
example : tests check_e7ff7a4e0033_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《齐齐哈尔市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2
原文节选
第二条（节选）　本条例所称水资源，是指地表水和地下水。
本法规术语与完整定义的双向比对
-/
def check_a63113e4cea6_2 : Rule :=
  ⟨"水资源", "地表水和地下水"⟩
theorem rule_a63113e4cea6_2 (e : Review) :
    assess check_a63113e4cea6_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a63113e4cea6_2.term = .yes ∧
      ((e.description check_a63113e4cea6_2.meaning = .yes ∧ e.usage check_a63113e4cea6_2.term = .no) ∨
       (e.description check_a63113e4cea6_2.meaning = .no ∧ e.usage check_a63113e4cea6_2.term = .yes)) :=
  conflict_iff check_a63113e4cea6_2 e
example : tests check_a63113e4cea6_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
