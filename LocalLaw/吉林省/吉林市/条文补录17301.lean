import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第二条（节选）　本条例所称房屋权属登记，是指房屋权属登记机关（以下简称登记机关）依当事人申请或者依职权对房屋所有权、他项权利以及其他依法应当登记的房屋权利进行核准、记载、公示的行为。
地方用语在完整释义下的个案归类
-/
def check_eb81c31c59b4_2 : Rule :=
  ⟨"房屋权属登记", "房屋权属登记机关（以下简称登记机关）依当事人申请或者依职权对房屋所有权、他项权利以及其他依法应当登记的房屋权利进行核准、记载、公示的行为"⟩
theorem rule_eb81c31c59b4_2 (e : Review) :
    assess check_eb81c31c59b4_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_eb81c31c59b4_2.term = .yes ∧
      ((e.description check_eb81c31c59b4_2.meaning = .yes ∧ e.usage check_eb81c31c59b4_2.term = .no) ∨
       (e.description check_eb81c31c59b4_2.meaning = .no ∧ e.usage check_eb81c31c59b4_2.term = .yes)) :=
  conflict_iff check_eb81c31c59b4_2 e
example : tests check_eb81c31c59b4_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1
原文节选
第三条（节选）　本条例所称的爱国卫生工作，是指以开展健康教育、改善环境卫生、预防控制疾病等为内容，旨在提高人民群众卫生素质和健康水平的群众性、社会性卫生活动。
地方用语在完整释义下的个案归类
-/
def check_331f7a43daa4_3 : Rule :=
  ⟨"爱国卫生工作", "以开展健康教育、改善环境卫生、预防控制疾病等为内容，旨在提高人民群众卫生素质和健康水平的群众性、社会性卫生活动"⟩
theorem rule_331f7a43daa4_3 (e : Review) :
    assess check_331f7a43daa4_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_331f7a43daa4_3.term = .yes ∧
      ((e.description check_331f7a43daa4_3.meaning = .yes ∧ e.usage check_331f7a43daa4_3.term = .no) ∨
       (e.description check_331f7a43daa4_3.meaning = .no ∧ e.usage check_331f7a43daa4_3.term = .yes)) :=
  conflict_iff check_331f7a43daa4_3 e
example : tests check_331f7a43daa4_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2
原文节选
第三条（节选）　本条例所称电梯，是指动力驱动，利用沿刚性导轨运行的箱体或者沿固定线路运行的梯级（踏步），进行升降或者平行运送人、货物的机电设备，包括载人（货）电梯、自动扶梯、自动人行道等。
地方用语在完整释义下的个案归类
-/
def check_757531087719_3 : Rule :=
  ⟨"电梯", "动力驱动，利用沿刚性导轨运行的箱体或者沿固定线路运行的梯级（踏步），进行升降或者平行运送人、货物的机电设备，包括载人（货）电梯、自动扶梯、自动人行道等"⟩
theorem rule_757531087719_3 (e : Review) :
    assess check_757531087719_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_757531087719_3.term = .yes ∧
      ((e.description check_757531087719_3.meaning = .yes ∧ e.usage check_757531087719_3.term = .no) ∨
       (e.description check_757531087719_3.meaning = .no ∧ e.usage check_757531087719_3.term = .yes)) :=
  conflict_iff check_757531087719_3 e
example : tests check_757531087719_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
