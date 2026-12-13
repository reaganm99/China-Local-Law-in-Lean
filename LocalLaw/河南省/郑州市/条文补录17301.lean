import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《郑州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858131e49b0a11
原文节选
第三条（节选）　本条例所称会展业，是指通过举办会展活动，促进工业、贸易、科技、文化、旅游、物流等领域发展的综合性现代服务业。
地方用语在完整释义下的个案归类
-/
def check_a8758115b564_3 : Rule :=
  ⟨"会展业", "通过举办会展活动，促进工业、贸易、科技、文化、旅游、物流等领域发展的综合性现代服务业"⟩
theorem rule_a8758115b564_3 (e : Review) :
    assess check_a8758115b564_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a8758115b564_3.term = .yes ∧
      ((e.description check_a8758115b564_3.meaning = .yes ∧ e.usage check_a8758115b564_3.term = .no) ∨
       (e.description check_a8758115b564_3.meaning = .no ∧ e.usage check_a8758115b564_3.term = .yes)) :=
  conflict_iff check_a8758115b564_3 e
example : tests check_a8758115b564_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第三条（节选）　本条例所称房屋使用安全管理，是指房屋在使用过程中的检查维护、安全鉴定、危险治理、装饰装修以及白蚁防治等安全管理活动。
地方用语在完整释义下的个案归类
-/
def check_46296775661d_3 : Rule :=
  ⟨"房屋使用安全管理", "房屋在使用过程中的检查维护、安全鉴定、危险治理、装饰装修以及白蚁防治等安全管理活动"⟩
theorem rule_46296775661d_3 (e : Review) :
    assess check_46296775661d_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_46296775661d_3.term = .yes ∧
      ((e.description check_46296775661d_3.meaning = .yes ∧ e.usage check_46296775661d_3.term = .no) ∨
       (e.description check_46296775661d_3.meaning = .no ∧ e.usage check_46296775661d_3.term = .yes)) :=
  conflict_iff check_46296775661d_3 e
example : tests check_46296775661d_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第三条（节选）　本条例所称湿地，是指常年或者季节性积水、适宜野生生物生存、具有涵养水源、净化水质、蓄洪抗旱、调节气候和维护生物多样性等功能，并经依法认定和公布的潮湿地带、水域。
地方用语在完整释义下的个案归类
-/
def check_2f7b9219ebfa_3 : Rule :=
  ⟨"湿地", "常年或者季节性积水、适宜野生生物生存、具有涵养水源、净化水质、蓄洪抗旱、调节气候和维护生物多样性等功能，并经依法认定和公布的潮湿地带、水域"⟩
theorem rule_2f7b9219ebfa_3 (e : Review) :
    assess check_2f7b9219ebfa_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2f7b9219ebfa_3.term = .yes ∧
      ((e.description check_2f7b9219ebfa_3.meaning = .yes ∧ e.usage check_2f7b9219ebfa_3.term = .no) ∨
       (e.description check_2f7b9219ebfa_3.meaning = .no ∧ e.usage check_2f7b9219ebfa_3.term = .yes)) :=
  conflict_iff check_2f7b9219ebfa_3 e
example : tests check_2f7b9219ebfa_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《郑州市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
原文节选
第二条（节选）　本条例所称社会急救医疗，是指对急、危、重伤病员及灾害性、突发性事件伤病员，在事发现场及转送医疗机构接诊的院前紧急医疗救护。
地方用语在完整释义下的个案归类
-/
def check_1fed1a9eb02e_2 : Rule :=
  ⟨"社会急救医疗", "对急、危、重伤病员及灾害性、突发性事件伤病员，在事发现场及转送医疗机构接诊的院前紧急医疗救护"⟩
theorem rule_1fed1a9eb02e_2 (e : Review) :
    assess check_1fed1a9eb02e_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1fed1a9eb02e_2.term = .yes ∧
      ((e.description check_1fed1a9eb02e_2.meaning = .yes ∧ e.usage check_1fed1a9eb02e_2.term = .no) ∨
       (e.description check_1fed1a9eb02e_2.meaning = .no ∧ e.usage check_1fed1a9eb02e_2.term = .yes)) :=
  conflict_iff check_1fed1a9eb02e_2 e
example : tests check_1fed1a9eb02e_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文节选
第二条（节选）　本条例所称科学技术普及（以下简称科普）是指采用公众易于理解和接受的方式，向社会公众宣传、传播科学技术知识、科学思想和科学方法的活动。
地方用语在完整释义下的个案归类
-/
def check_0ed205d25778_2 : Rule :=
  ⟨"科学技术普及（以下简称科普）", "采用公众易于理解和接受的方式，向社会公众宣传、传播科学技术知识、科学思想和科学方法的活动"⟩
theorem rule_0ed205d25778_2 (e : Review) :
    assess check_0ed205d25778_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0ed205d25778_2.term = .yes ∧
      ((e.description check_0ed205d25778_2.meaning = .yes ∧ e.usage check_0ed205d25778_2.term = .no) ∨
       (e.description check_0ed205d25778_2.meaning = .no ∧ e.usage check_0ed205d25778_2.term = .yes)) :=
  conflict_iff check_0ed205d25778_2 e
example : tests check_0ed205d25778_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
