import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第十条（节选）　国际一流旅游城市建设应当坚持生态优先、绿色发展，突出陆海统筹、港城融合，优化空间结构、用地布局，形成“主城带动、绿隔相间、特色发展”的多中心组团式城市空间结构。
适用语境与履行义务
-/
def check_c2c9a1e27bee_10 : Rule :=
  ⟨"国际一流旅游城市建设", "国际一流旅游城市建设", "", "坚持生态优先、绿色发展，突出陆海统筹、港城融合，优化空间结构、用地布局，形成“主城带动、绿隔相间、特色发展”的多中心组团式城市空间结构", .duty⟩
theorem rule_c2c9a1e27bee_10 (e : Evidence) :
    review check_c2c9a1e27bee_10 e = outcome check_c2c9a1e27bee_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2c9a1e27bee_10.context = .yes ∧ e.party check_c2c9a1e27bee_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2c9a1e27bee_10.action = .yes ∧ qualification check_c2c9a1e27bee_10 e = .yes :=
  review_iff check_c2c9a1e27bee_10 e
example : tests check_c2c9a1e27bee_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第十五条（节选）　国际一流旅游城市建设应当践行绿水青山就是金山银山的理念，依托本市优越的自然生态禀赋，实施山水林田湖草沙一体化保护和系统治理，严格落实“河（湖）长制”“林长制”，依法查处破坏生态环境的违法行为，构建生态安全格局，为国际一流旅游城市建设提供生态环境支撑。
适用语境与履行义务
-/
def check_c2c9a1e27bee_15 : Rule :=
  ⟨"国际一流旅游城市建设", "国际一流旅游城市建设", "", "践行绿水青山就是金山银山的理念，依托本市优越的自然生态禀赋，实施山水林田湖草沙一体化保护和系统治理，严格落实“河（湖）长制”“林长制”，依法查处破坏生态环境的违法行为，构建生态安全格局，为国际一流旅游城市建设提供生态环境支撑", .duty⟩
theorem rule_c2c9a1e27bee_15 (e : Evidence) :
    review check_c2c9a1e27bee_15 e = outcome check_c2c9a1e27bee_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2c9a1e27bee_15.context = .yes ∧ e.party check_c2c9a1e27bee_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2c9a1e27bee_15.action = .yes ∧ qualification check_c2c9a1e27bee_15 e = .yes :=
  review_iff check_c2c9a1e27bee_15 e
example : tests check_c2c9a1e27bee_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第四十七条（节选）　物业服务合同（含前期物业服务合同）可以约定物业服务履约保证金。
适用语境与选择办理
-/
def check_a896823fe225_47 : Rule :=
  ⟨"物业服务合同（含前期物业服务合同）", "物业服务合同（含前期物业服务合同）", "", "约定物业服务履约保证金", .choice⟩
theorem rule_a896823fe225_47 (e : Evidence) :
    review check_a896823fe225_47 e = outcome check_a896823fe225_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_a896823fe225_47.context = .yes ∧ e.party check_a896823fe225_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a896823fe225_47.action = .yes ∧ qualification check_a896823fe225_47 e = .yes :=
  review_iff check_a896823fe225_47 e
example : tests check_a896823fe225_47 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《秦皇岛市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a
原文节选
第二十八条（节选）　电力企业以及其他电力设施所有权人或者管理人应当尽量避免对相邻不动产权利人造成损害。
适用语境与履行义务
-/
def check_c52397c7c526_28 : Rule :=
  ⟨"电力企业以及其他电力设施所有权人或者管理人", "电力企业以及其他电力设施所有权人或者管理人", "", "尽量避免对相邻不动产权利人造成损害", .duty⟩
theorem rule_c52397c7c526_28 (e : Evidence) :
    review check_c52397c7c526_28 e = outcome check_c52397c7c526_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_c52397c7c526_28.context = .yes ∧ e.party check_c52397c7c526_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c52397c7c526_28.action = .yes ∧ qualification check_c52397c7c526_28 e = .yes :=
  review_iff check_c52397c7c526_28 e
example : tests check_c52397c7c526_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
