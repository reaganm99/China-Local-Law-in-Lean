import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《青岛市无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e9a633f0
原文节选
第二条（节选）　本条例所称动物，是指家畜家禽和人工饲养、合法捕获的其他动物。
地方用语在完整释义下的个案归类
-/
def check_628777519e11_2 : Rule :=
  ⟨"动物", "家畜家禽和人工饲养、合法捕获的其他动物"⟩
theorem rule_628777519e11_2 (e : Review) :
    assess check_628777519e11_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_628777519e11_2.term = .yes ∧
      ((e.description check_628777519e11_2.meaning = .yes ∧ e.usage check_628777519e11_2.term = .no) ∨
       (e.description check_628777519e11_2.meaning = .no ∧ e.usage check_628777519e11_2.term = .yes)) :=
  conflict_iff check_628777519e11_2 e
example : tests check_628777519e11_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《青岛市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb15e5af7867
原文节选
第三条（节选）　本条例所称森林防火，是指森林、林木和林地火灾的预防和扑救。
地方用语在完整释义下的个案归类
-/
def check_2dab0be2905e_3 : Rule :=
  ⟨"森林防火", "森林、林木和林地火灾的预防和扑救"⟩
theorem rule_2dab0be2905e_3 (e : Review) :
    assess check_2dab0be2905e_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2dab0be2905e_3.term = .yes ∧
      ((e.description check_2dab0be2905e_3.meaning = .yes ∧ e.usage check_2dab0be2905e_3.term = .no) ∨
       (e.description check_2dab0be2905e_3.meaning = .no ∧ e.usage check_2dab0be2905e_3.term = .yes)) :=
  conflict_iff check_2dab0be2905e_3 e
example : tests check_2dab0be2905e_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《青岛市畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb28fdf87b5e
原文节选
第三条（节选）　本条例所称畜禽是指猪、牛、羊、鸡、鸭。
地方用语在完整释义下的个案归类
-/
def check_9e90c60df0fb_3 : Rule :=
  ⟨"畜禽", "猪、牛、羊、鸡、鸭"⟩
theorem rule_9e90c60df0fb_3 (e : Review) :
    assess check_9e90c60df0fb_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9e90c60df0fb_3.term = .yes ∧
      ((e.description check_9e90c60df0fb_3.meaning = .yes ∧ e.usage check_9e90c60df0fb_3.term = .no) ∨
       (e.description check_9e90c60df0fb_3.meaning = .no ∧ e.usage check_9e90c60df0fb_3.term = .yes)) :=
  conflict_iff check_9e90c60df0fb_3 e
example : tests check_9e90c60df0fb_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《青岛市表彰与保护见义勇为公民条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ffe0c0fca
原文节选
第二条（节选）　本条例所称见义勇为，是指公民为保护国家、集体和个人的合法权益免受侵害，同各种违法犯罪行为作斗争、排除治安灾害或采取其他措施进行保护和援救的合法行为。
地方用语在完整释义下的个案归类
-/
def check_e96743a807c9_2 : Rule :=
  ⟨"见义勇为", "公民为保护国家、集体和个人的合法权益免受侵害，同各种违法犯罪行为作斗争、排除治安灾害或采取其他措施进行保护和援救的合法行为"⟩
theorem rule_e96743a807c9_2 (e : Review) :
    assess check_e96743a807c9_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e96743a807c9_2.term = .yes ∧
      ((e.description check_e96743a807c9_2.meaning = .yes ∧ e.usage check_e96743a807c9_2.term = .no) ∨
       (e.description check_e96743a807c9_2.meaning = .no ∧ e.usage check_e96743a807c9_2.term = .yes)) :=
  conflict_iff check_e96743a807c9_2 e
example : tests check_e96743a807c9_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
