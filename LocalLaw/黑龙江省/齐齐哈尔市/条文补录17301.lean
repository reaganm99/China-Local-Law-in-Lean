import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《齐齐哈尔市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4acf8e12c02
原文节选
第二条（节选）　本条例所称再生资源，是指在社会生产和生活消费过程中产生的，已经失去原有全部或者部分使用价值，经过回收、加工处理，能够使其重新获得使用价值的各种废弃物。
地方用语在完整释义下的个案归类
-/
def check_e06515dc428c_2 : Rule :=
  ⟨"再生资源", "在社会生产和生活消费过程中产生的，已经失去原有全部或者部分使用价值，经过回收、加工处理，能够使其重新获得使用价值的各种废弃物"⟩
theorem rule_e06515dc428c_2 (e : Review) :
    assess check_e06515dc428c_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e06515dc428c_2.term = .yes ∧
      ((e.description check_e06515dc428c_2.meaning = .yes ∧ e.usage check_e06515dc428c_2.term = .no) ∨
       (e.description check_e06515dc428c_2.meaning = .no ∧ e.usage check_e06515dc428c_2.term = .yes)) :=
  conflict_iff check_e06515dc428c_2 e
example : tests check_e06515dc428c_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《齐齐哈尔市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9
原文节选
第三条（节选）　本条例所称农业技术推广，是指通过试验、示范、培训、指导以及咨询服务等，把农业技术普及应用于农业产前、产中、产后全过程的活动。
地方用语在完整释义下的个案归类
-/
def check_d819d76c342a_3 : Rule :=
  ⟨"农业技术推广", "通过试验、示范、培训、指导以及咨询服务等，把农业技术普及应用于农业产前、产中、产后全过程的活动"⟩
theorem rule_d819d76c342a_3 (e : Review) :
    assess check_d819d76c342a_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d819d76c342a_3.term = .yes ∧
      ((e.description check_d819d76c342a_3.meaning = .yes ∧ e.usage check_d819d76c342a_3.term = .no) ∨
       (e.description check_d819d76c342a_3.meaning = .no ∧ e.usage check_d819d76c342a_3.term = .yes)) :=
  conflict_iff check_d819d76c342a_3 e
example : tests check_d819d76c342a_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
