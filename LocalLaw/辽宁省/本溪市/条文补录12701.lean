import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文节选
第四十三条（节选）　本条例所称承重荷载，是指直接将本身与各种外加作用力系统传递给基础地基的主要结构构件和其连接点，包括承重墙体、立杆、柱、框架柱、支墩、楼板、梁、屋架、剪力墙、悬索等。
本法规术语与完整定义的双向比对
-/
def check_41179af19f2f_43 : Rule :=
  ⟨"承重荷载", "直接将本身与各种外加作用力系统传递给基础地基的主要结构构件和其连接点，包括承重墙体、立杆、柱、框架柱、支墩、楼板、梁、屋架、剪力墙、悬索等"⟩
theorem rule_41179af19f2f_43 (e : Review) :
    assess check_41179af19f2f_43 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_41179af19f2f_43.term = .yes ∧
      ((e.description check_41179af19f2f_43.meaning = .yes ∧ e.usage check_41179af19f2f_43.term = .no) ∨
       (e.description check_41179af19f2f_43.meaning = .no ∧ e.usage check_41179af19f2f_43.term = .yes)) :=
  conflict_iff check_41179af19f2f_43 e
example : tests check_41179af19f2f_43 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《本溪市枫树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaf01490a8d
原文节选
第三条（节选）　本条例所称枫树是指本行政区域内槭树科槭属树种。
本法规术语与完整定义的双向比对
-/
def check_3a9ad7149e42_3 : Rule :=
  ⟨"枫树", "本行政区域内槭树科槭属树种"⟩
theorem rule_3a9ad7149e42_3 (e : Review) :
    assess check_3a9ad7149e42_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3a9ad7149e42_3.term = .yes ∧
      ((e.description check_3a9ad7149e42_3.meaning = .yes ∧ e.usage check_3a9ad7149e42_3.term = .no) ∨
       (e.description check_3a9ad7149e42_3.meaning = .no ∧ e.usage check_3a9ad7149e42_3.term = .yes)) :=
  conflict_iff check_3a9ad7149e42_3 e
example : tests check_3a9ad7149e42_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第三条（节选）　本条例所称科学技术进步，是指通过科学技术的研究、开发、引进、消化吸收和推广应用，改进生产和社会其他领域的物质、技术基础，提高科学技术水平和管理水平。
本法规术语与完整定义的双向比对
-/
def check_01507dc4aa16_3 : Rule :=
  ⟨"科学技术进步", "通过科学技术的研究、开发、引进、消化吸收和推广应用，改进生产和社会其他领域的物质、技术基础，提高科学技术水平和管理水平"⟩
theorem rule_01507dc4aa16_3 (e : Review) :
    assess check_01507dc4aa16_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_01507dc4aa16_3.term = .yes ∧
      ((e.description check_01507dc4aa16_3.meaning = .yes ∧ e.usage check_01507dc4aa16_3.term = .no) ∨
       (e.description check_01507dc4aa16_3.meaning = .no ∧ e.usage check_01507dc4aa16_3.term = .yes)) :=
  conflict_iff check_01507dc4aa16_3 e
example : tests check_01507dc4aa16_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
