import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《广东省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d24018170ace2184f2c
原文节选
第三条（节选）　本条例所称义务植树，是指公民为国土绿化无报酬地完成一定劳动量的整地、育苗、种树、管护等绿化任务。
地方用语在完整释义下的个案归类
-/
def check_e41fec5872eb_3 : Rule :=
  ⟨"义务植树", "公民为国土绿化无报酬地完成一定劳动量的整地、育苗、种树、管护等绿化任务"⟩
theorem rule_e41fec5872eb_3 (e : Review) :
    assess check_e41fec5872eb_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e41fec5872eb_3.term = .yes ∧
      ((e.description check_e41fec5872eb_3.meaning = .yes ∧ e.usage check_e41fec5872eb_3.term = .no) ∨
       (e.description check_e41fec5872eb_3.meaning = .no ∧ e.usage check_e41fec5872eb_3.term = .yes)) :=
  conflict_iff check_e41fec5872eb_3 e
example : tests check_e41fec5872eb_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第七十二条（节选）　本条例所称学校，是指公办和民办的幼儿园、中小学校（含特殊教育学校）、中等职业学校（含技工学校）、高等学校等。
地方用语在完整释义下的个案归类
-/
def check_1f6be3fb7d81_72 : Rule :=
  ⟨"学校", "公办和民办的幼儿园、中小学校（含特殊教育学校）、中等职业学校（含技工学校）、高等学校等"⟩
theorem rule_1f6be3fb7d81_72 (e : Review) :
    assess check_1f6be3fb7d81_72 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1f6be3fb7d81_72.term = .yes ∧
      ((e.description check_1f6be3fb7d81_72.meaning = .yes ∧ e.usage check_1f6be3fb7d81_72.term = .no) ∨
       (e.description check_1f6be3fb7d81_72.meaning = .no ∧ e.usage check_1f6be3fb7d81_72.term = .yes)) :=
  conflict_iff check_1f6be3fb7d81_72 e
example : tests check_1f6be3fb7d81_72 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第十五条（节选）　本条所称四至，是指山林座落地东、南、西、北或者周边具体界址。
地方用语在完整释义下的个案归类
-/
def check_49b213a3db02_15 : Rule :=
  ⟨"四至", "山林座落地东、南、西、北或者周边具体界址"⟩
theorem rule_49b213a3db02_15 (e : Review) :
    assess check_49b213a3db02_15 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_49b213a3db02_15.term = .yes ∧
      ((e.description check_49b213a3db02_15.meaning = .yes ∧ e.usage check_49b213a3db02_15.term = .no) ∨
       (e.description check_49b213a3db02_15.meaning = .no ∧ e.usage check_49b213a3db02_15.term = .yes)) :=
  conflict_iff check_49b213a3db02_15 e
example : tests check_49b213a3db02_15 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广东省社会力量参与救灾促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224b796403b1
原文节选
第三条（节选）　本条例所称自然灾害，是指危害人类生存或者损害人类生存环境的自然现象，包括气象灾害、地震灾害、地质灾害、海洋灾害、森林火灾和重大生物灾害等。
地方用语在完整释义下的个案归类
-/
def check_2602c837660d_3 : Rule :=
  ⟨"自然灾害", "危害人类生存或者损害人类生存环境的自然现象，包括气象灾害、地震灾害、地质灾害、海洋灾害、森林火灾和重大生物灾害等"⟩
theorem rule_2602c837660d_3 (e : Review) :
    assess check_2602c837660d_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2602c837660d_3.term = .yes ∧
      ((e.description check_2602c837660d_3.meaning = .yes ∧ e.usage check_2602c837660d_3.term = .no) ∨
       (e.description check_2602c837660d_3.meaning = .no ∧ e.usage check_2602c837660d_3.term = .yes)) :=
  conflict_iff check_2602c837660d_3 e
example : tests check_2602c837660d_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广东省突发公共卫生事件应急办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e62a4f2548
原文节选
第二条（节选）　本办法所称疾病预防控制机构，是指疾病预防控制中心、职业病防治院（所）和鼠疫防治站（所）。
地方用语在完整释义下的个案归类
-/
def check_e2a7e3873933_2 : Rule :=
  ⟨"疾病预防控制机构", "疾病预防控制中心、职业病防治院（所）和鼠疫防治站（所）"⟩
theorem rule_e2a7e3873933_2 (e : Review) :
    assess check_e2a7e3873933_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e2a7e3873933_2.term = .yes ∧
      ((e.description check_e2a7e3873933_2.meaning = .yes ∧ e.usage check_e2a7e3873933_2.term = .no) ∨
       (e.description check_e2a7e3873933_2.meaning = .no ∧ e.usage check_e2a7e3873933_2.term = .yes)) :=
  conflict_iff check_e2a7e3873933_2 e
example : tests check_e2a7e3873933_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第四十五条（节选）　本条例所称的安全等级测评，是指对计算机信息系统的安全状况进行测试、评价、判断。
地方用语在完整释义下的个案归类
-/
def check_ff0f08617738_45 : Rule :=
  ⟨"安全等级测评", "对计算机信息系统的安全状况进行测试、评价、判断"⟩
theorem rule_ff0f08617738_45 (e : Review) :
    assess check_ff0f08617738_45 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ff0f08617738_45.term = .yes ∧
      ((e.description check_ff0f08617738_45.meaning = .yes ∧ e.usage check_ff0f08617738_45.term = .no) ∨
       (e.description check_ff0f08617738_45.meaning = .no ∧ e.usage check_ff0f08617738_45.term = .yes)) :=
  conflict_iff check_ff0f08617738_45 e
example : tests check_ff0f08617738_45 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广东省革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c1d5af3670
原文节选
第三条（节选）　本条例所称革命遗址，是指见证近代以来中国人民抵御外来侵略、维护国家主权、捍卫民族独立、争取人民自由和中国共产党领导中国人民进行革命、建设、改革的历史，具有纪念意义、教育意义或者史料价值的遗址。
地方用语在完整释义下的个案归类
-/
def check_7bb08f1a1c01_3 : Rule :=
  ⟨"革命遗址", "见证近代以来中国人民抵御外来侵略、维护国家主权、捍卫民族独立、争取人民自由和中国共产党领导中国人民进行革命、建设、改革的历史，具有纪念意义、教育意义或者史料价值的遗址"⟩
theorem rule_7bb08f1a1c01_3 (e : Review) :
    assess check_7bb08f1a1c01_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7bb08f1a1c01_3.term = .yes ∧
      ((e.description check_7bb08f1a1c01_3.meaning = .yes ∧ e.usage check_7bb08f1a1c01_3.term = .no) ∨
       (e.description check_7bb08f1a1c01_3.meaning = .no ∧ e.usage check_7bb08f1a1c01_3.term = .yes)) :=
  conflict_iff check_7bb08f1a1c01_3 e
example : tests check_7bb08f1a1c01_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
