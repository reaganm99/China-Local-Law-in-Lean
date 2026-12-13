import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第四十七条（节选）　经两次常务委员会会议审议后交付表决的地方性法规案，审议程序依照本条例第四十五条第一款和第三款有关规定进行。
按明文援引核对办理
-/
def check_77da23ff9927_47 : Rule :=
  ⟨"经两次常务委员会会议审议后交付表决的地方性法规案，审议程序", "依照", "本条例第四十五条第一款和第三款有关规定", "进行", .direct⟩
theorem rule_77da23ff9927_47 (e : Evidence) :
    review check_77da23ff9927_47 e = success check_77da23ff9927_47.mode ↔
    e.scope check_77da23ff9927_47.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_77da23ff9927_47.authority = .yes ∧ e.version check_77da23ff9927_47.authority = .yes ∧
    route check_77da23ff9927_47 e = .yes ∧ e.performed check_77da23ff9927_47.act = .yes ∧
    e.conformity check_77da23ff9927_47.authority check_77da23ff9927_47.act = .yes :=
  success_iff check_77da23ff9927_47 e
example : tests check_77da23ff9927_47 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文节选
第四十九条（节选）　大型招牌的设计、施工、竣工验收和安全检测，参照大型户外广告设施的相关规定执行。
按参照援引核对办理
-/
def check_4e484efeb2e1_49 : Rule :=
  ⟨"大型招牌的设计、施工、竣工验收和安全检测，", "参照", "大型户外广告设施的相关规定", "执行", .analogous⟩
theorem rule_4e484efeb2e1_49 (e : Evidence) :
    review check_4e484efeb2e1_49 e = success check_4e484efeb2e1_49.mode ↔
    e.scope check_4e484efeb2e1_49.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4e484efeb2e1_49.authority = .yes ∧ e.version check_4e484efeb2e1_49.authority = .yes ∧
    route check_4e484efeb2e1_49 e = .yes ∧ e.performed check_4e484efeb2e1_49.act = .yes ∧
    e.conformity check_4e484efeb2e1_49.authority check_4e484efeb2e1_49.act = .yes :=
  success_iff check_4e484efeb2e1_49 e
example : tests check_4e484efeb2e1_49 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文节选
第二十七条（节选）　市人民政府及其有关部门、市精神文明建设委员会及其办事机构应当不断完善文明行为促进和保障工作机制，建立健全文明行为表彰奖励和帮扶制度，对表现突出、成效显著的文明团体、文明个人按照有关规定给予表彰和奖励。
按明文援引核对办理
-/
def check_c6ed0a405891_27 : Rule :=
  ⟨"市人民政府及其有关部门、市精神文明建设委员会及其办事机构应当不断完善文明行为促进和保障工作机制，建立健全文明行为表彰奖励和帮扶制度，对表现突出、成效显著的文明团体、文明个人", "按照", "有关规定", "给予表彰和奖励", .direct⟩
theorem rule_c6ed0a405891_27 (e : Evidence) :
    review check_c6ed0a405891_27 e = success check_c6ed0a405891_27.mode ↔
    e.scope check_c6ed0a405891_27.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c6ed0a405891_27.authority = .yes ∧ e.version check_c6ed0a405891_27.authority = .yes ∧
    route check_c6ed0a405891_27 e = .yes ∧ e.performed check_c6ed0a405891_27.act = .yes ∧
    e.conformity check_c6ed0a405891_27.authority check_c6ed0a405891_27.act = .yes :=
  success_iff check_c6ed0a405891_27 e
example : tests check_c6ed0a405891_27 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《东莞市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930468675d0ed3
原文节选
第二十二条（节选）　市级非物质文化遗产工作站，参照本条例有关非物质文化遗产代表性项目评审的规定，经市文化主管部门认定后向社会公布。
按参照援引核对办理
-/
def check_3dc571c50201_22 : Rule :=
  ⟨"市级非物质文化遗产工作站，", "参照", "本条例有关非物质文化遗产代表性项目评审的规定", "经市文化主管部门认定后向社会公布", .analogous⟩
theorem rule_3dc571c50201_22 (e : Evidence) :
    review check_3dc571c50201_22 e = success check_3dc571c50201_22.mode ↔
    e.scope check_3dc571c50201_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3dc571c50201_22.authority = .yes ∧ e.version check_3dc571c50201_22.authority = .yes ∧
    route check_3dc571c50201_22 e = .yes ∧ e.performed check_3dc571c50201_22.act = .yes ∧
    e.conformity check_3dc571c50201_22.authority check_3dc571c50201_22.act = .yes :=
  success_iff check_3dc571c50201_22 e
example : tests check_3dc571c50201_22 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
