import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第八十五条（节选）　本办法所称交通安全设施，是指交通信号灯、交通标志、交通标线、交通监控、护栏等设施。
地方文件明列术语与完整释义
-/
def check_aef7a980b8d3_85 : Rule :=
  ⟨"交通安全设施", "交通信号灯、交通标志、交通标线、交通监控、护栏等设施"⟩
theorem rule_aef7a980b8d3_85 (e : Review) :
    assess check_aef7a980b8d3_85 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_aef7a980b8d3_85.term = .yes ∧
      ((e.description check_aef7a980b8d3_85.meaning = .yes ∧ e.usage check_aef7a980b8d3_85.term = .no) ∨
       (e.description check_aef7a980b8d3_85.meaning = .no ∧ e.usage check_aef7a980b8d3_85.term = .yes)) :=
  conflict_iff check_aef7a980b8d3_85 e
example : tests check_aef7a980b8d3_85 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《安徽省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197521056be39e6
原文节选
第四十四条（节选）　本条例所称抚恤优待对象，是指军人、服现役和退出现役的残疾军人、烈士遗属、因公牺牲军人遗属、病故军人遗属、军人家属、退役军人。
地方文件明列术语与完整释义
-/
def check_95cb8e645411_44 : Rule :=
  ⟨"抚恤优待对象", "军人、服现役和退出现役的残疾军人、烈士遗属、因公牺牲军人遗属、病故军人遗属、军人家属、退役军人"⟩
theorem rule_95cb8e645411_44 (e : Review) :
    assess check_95cb8e645411_44 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_95cb8e645411_44.term = .yes ∧
      ((e.description check_95cb8e645411_44.meaning = .yes ∧ e.usage check_95cb8e645411_44.term = .no) ∨
       (e.description check_95cb8e645411_44.meaning = .no ∧ e.usage check_95cb8e645411_44.term = .yes)) :=
  conflict_iff check_95cb8e645411_44 e
example : tests check_95cb8e645411_44 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《安徽省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86e6a1767
原文节选
第二条（节选）　本条例所称突发事件，是指突然发生，造成或者可能造成严重社会危害，需要采取应急处置措施予以应对的自然灾害、事故灾难、公共卫生事件和社会安全事件。
地方文件明列术语与完整释义
-/
def check_afac3910cb48_2 : Rule :=
  ⟨"突发事件", "突然发生，造成或者可能造成严重社会危害，需要采取应急处置措施予以应对的自然灾害、事故灾难、公共卫生事件和社会安全事件"⟩
theorem rule_afac3910cb48_2 (e : Review) :
    assess check_afac3910cb48_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_afac3910cb48_2.term = .yes ∧
      ((e.description check_afac3910cb48_2.meaning = .yes ∧ e.usage check_afac3910cb48_2.term = .no) ∨
       (e.description check_afac3910cb48_2.meaning = .no ∧ e.usage check_afac3910cb48_2.term = .yes)) :=
  conflict_iff check_afac3910cb48_2 e
example : tests check_afac3910cb48_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
