import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《包头市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbbd46215c12
原文节选
第二条（节选）　本条例所称义务植树是指适龄公民为国土绿化无报酬地完成规定劳动量的植树任务，或者完成相应劳动量的育苗、管护和其他绿化任务。
地方用语在完整释义下的个案归类
-/
def check_f22c9cd98c73_2 : Rule :=
  ⟨"义务植树", "适龄公民为国土绿化无报酬地完成规定劳动量的植树任务，或者完成相应劳动量的育苗、管护和其他绿化任务"⟩
theorem rule_f22c9cd98c73_2 (e : Review) :
    assess check_f22c9cd98c73_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f22c9cd98c73_2.term = .yes ∧
      ((e.description check_f22c9cd98c73_2.meaning = .yes ∧ e.usage check_f22c9cd98c73_2.term = .no) ∨
       (e.description check_f22c9cd98c73_2.meaning = .no ∧ e.usage check_f22c9cd98c73_2.term = .yes)) :=
  conflict_iff check_f22c9cd98c73_2 e
example : tests check_f22c9cd98c73_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文节选
第四十三条（节选）　本条例所称城市绿化，是指为了改善生态环境，美化生活环境，在中心城区规划范围内植树、种草、栽花、育苗，兴建和保护、管理各类绿地及其设施等活动。
地方用语在完整释义下的个案归类
-/
def check_fb6ea4ccd338_43 : Rule :=
  ⟨"城市绿化", "为了改善生态环境，美化生活环境，在中心城区规划范围内植树、种草、栽花、育苗，兴建和保护、管理各类绿地及其设施等活动"⟩
theorem rule_fb6ea4ccd338_43 (e : Review) :
    assess check_fb6ea4ccd338_43 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_fb6ea4ccd338_43.term = .yes ∧
      ((e.description check_fb6ea4ccd338_43.meaning = .yes ∧ e.usage check_fb6ea4ccd338_43.term = .no) ∨
       (e.description check_fb6ea4ccd338_43.meaning = .no ∧ e.usage check_fb6ea4ccd338_43.term = .yes)) :=
  conflict_iff check_fb6ea4ccd338_43 e
example : tests check_fb6ea4ccd338_43 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第二十五条（节选）　本条例所称城市道路是指车行道、人行道（无障碍通道）路肩、隔离带、分车岛以及与城市道路相连接的停车场及其附属设施。
地方用语在完整释义下的个案归类
-/
def check_2adbdcce9b70_25 : Rule :=
  ⟨"城市道路", "车行道、人行道（无障碍通道）路肩、隔离带、分车岛以及与城市道路相连接的停车场及其附属设施"⟩
theorem rule_2adbdcce9b70_25 (e : Review) :
    assess check_2adbdcce9b70_25 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2adbdcce9b70_25.term = .yes ∧
      ((e.description check_2adbdcce9b70_25.meaning = .yes ∧ e.usage check_2adbdcce9b70_25.term = .no) ∨
       (e.description check_2adbdcce9b70_25.meaning = .no ∧ e.usage check_2adbdcce9b70_25.term = .yes)) :=
  conflict_iff check_2adbdcce9b70_25 e
example : tests check_2adbdcce9b70_25 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第四十条（节选）　本条例所称城市桥涵是指跨河桥、人行天桥、人行地下通道（人防地下通道除外）、高架桥、立体交叉桥、涵洞等及其附属设施。
地方用语在完整释义下的个案归类
-/
def check_2adbdcce9b70_40 : Rule :=
  ⟨"城市桥涵", "跨河桥、人行天桥、人行地下通道（人防地下通道除外）、高架桥、立体交叉桥、涵洞等及其附属设施"⟩
theorem rule_2adbdcce9b70_40 (e : Review) :
    assess check_2adbdcce9b70_40 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2adbdcce9b70_40.term = .yes ∧
      ((e.description check_2adbdcce9b70_40.meaning = .yes ∧ e.usage check_2adbdcce9b70_40.term = .no) ∨
       (e.description check_2adbdcce9b70_40.meaning = .no ∧ e.usage check_2adbdcce9b70_40.term = .yes)) :=
  conflict_iff check_2adbdcce9b70_40 e
example : tests check_2adbdcce9b70_40 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《包头市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600ac182a0e61
原文节选
第二条（节选）　本条例所称科学技术普及（以下简称科普），是指采用公众易于理解、接受和参与的方式，向其传播科学精神、科学思想、科学知识和科学方法的活动。
地方用语在完整释义下的个案归类
-/
def check_db1eac3e8e24_2 : Rule :=
  ⟨"科学技术普及（以下简称科普）", "采用公众易于理解、接受和参与的方式，向其传播科学精神、科学思想、科学知识和科学方法的活动"⟩
theorem rule_db1eac3e8e24_2 (e : Review) :
    assess check_db1eac3e8e24_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_db1eac3e8e24_2.term = .yes ∧
      ((e.description check_db1eac3e8e24_2.meaning = .yes ∧ e.usage check_db1eac3e8e24_2.term = .no) ∨
       (e.description check_db1eac3e8e24_2.meaning = .no ∧ e.usage check_db1eac3e8e24_2.term = .yes)) :=
  conflict_iff check_db1eac3e8e24_2 e
example : tests check_db1eac3e8e24_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
