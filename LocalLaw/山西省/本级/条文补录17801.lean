import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山西省农民工权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e9b3a1dd0
原文节选
第二十六条（节选）　工会依法对用人单位执行国家劳动安全卫生法律、法规的情况进行监督，对发现的问题，有权要求其改正，
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_18d161dd8ce5_26 : Rule :=
  ⟨"工会依法对用人单位执行国家劳动安全卫生法律、法规的情况进行监督，对发现的问题，", "本分句依上下文确定的适用主体", "", "要求其改正", .right⟩
theorem rule_18d161dd8ce5_26 (e : Evidence) :
    review check_18d161dd8ce5_26 e = outcome check_18d161dd8ce5_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_18d161dd8ce5_26.context = .yes ∧ e.party check_18d161dd8ce5_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18d161dd8ce5_26.action = .yes ∧ qualification check_18d161dd8ce5_26 e = .yes :=
  review_iff check_18d161dd8ce5_26 e
example : tests check_18d161dd8ce5_26 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第四十二条（节选）　行人应当按照交通信号灯的指示行走，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4729a5747ba5_42 : Rule :=
  ⟨"行人", "本分句依上下文确定的适用主体", "", "按照交通信号灯的指示行走", .duty⟩
theorem rule_4729a5747ba5_42 (e : Evidence) :
    review check_4729a5747ba5_42 e = outcome check_4729a5747ba5_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_4729a5747ba5_42.context = .yes ∧ e.party check_4729a5747ba5_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4729a5747ba5_42.action = .yes ∧ qualification check_4729a5747ba5_42 e = .yes :=
  review_iff check_4729a5747ba5_42 e
example : tests check_4729a5747ba5_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9
原文节选
第三十四条（节选）　被检查单位及其工作人员在有关管理部门进行监督检查时，应当予以配合，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_638e27c35494_34 : Rule :=
  ⟨"被检查单位及其工作人员在有关管理部门进行监督检查时，", "本分句依上下文确定的适用主体", "", "予以配合", .duty⟩
theorem rule_638e27c35494_34 (e : Evidence) :
    review check_638e27c35494_34 e = outcome check_638e27c35494_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_638e27c35494_34.context = .yes ∧ e.party check_638e27c35494_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_638e27c35494_34.action = .yes ∧ qualification check_638e27c35494_34 e = .yes :=
  review_iff check_638e27c35494_34 e
example : tests check_638e27c35494_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第四十七条（节选）　旅游者有权要求旅游经营者全面、真实地介绍有关旅游服务的项目、标准、价格、安全等情况;
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d1eefdaebe9d_47 : Rule :=
  ⟨"旅游者", "本分句依上下文确定的适用主体", "", "要求旅游经营者全面、真实地介绍有关旅游服务的项目、标准、价格、安全等情况", .right⟩
theorem rule_d1eefdaebe9d_47 (e : Evidence) :
    review check_d1eefdaebe9d_47 e = outcome check_d1eefdaebe9d_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_d1eefdaebe9d_47.context = .yes ∧ e.party check_d1eefdaebe9d_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d1eefdaebe9d_47.action = .yes ∧ qualification check_d1eefdaebe9d_47 e = .yes :=
  review_iff check_d1eefdaebe9d_47 e
example : tests check_d1eefdaebe9d_47 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第三十一条（节选）　候选人或者竞选人在介绍履行职责设想时应当实事求是，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f0dd1ae32a6b_31 : Rule :=
  ⟨"候选人或者竞选人在介绍履行职责设想时", "本分句依上下文确定的适用主体", "", "实事求是", .duty⟩
theorem rule_f0dd1ae32a6b_31 (e : Evidence) :
    review check_f0dd1ae32a6b_31 e = outcome check_f0dd1ae32a6b_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0dd1ae32a6b_31.context = .yes ∧ e.party check_f0dd1ae32a6b_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0dd1ae32a6b_31.action = .yes ∧ qualification check_f0dd1ae32a6b_31 e = .yes :=
  review_iff check_f0dd1ae32a6b_31 e
example : tests check_f0dd1ae32a6b_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第五十七条（节选）　各级人民政府对具有代表性的自然生态系统区域，珍稀、濒危的野生动植物自然分布区域，重要的水源涵养区域，具有重大科学文化价值的地质构造、著名溶洞和化石分布区、火山、温泉、冰洞等自然遗迹，以及人文遗迹、古树名木，应当采取措施严格保护，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_56943767deaf_57 : Rule :=
  ⟨"各级人民政府对具有代表性的自然生态系统区域，珍稀、濒危的野生动植物自然分布区域，重要的水源涵养区域，具有重大科学文化价值的地质构造、著名溶洞和化石分布区、火山、温泉、冰洞等自然遗迹，以及人文遗迹、古树名木，", "本分句依上下文确定的适用主体", "", "采取措施严格保护", .duty⟩
theorem rule_56943767deaf_57 (e : Evidence) :
    review check_56943767deaf_57 e = outcome check_56943767deaf_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_56943767deaf_57.context = .yes ∧ e.party check_56943767deaf_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56943767deaf_57.action = .yes ∧ qualification check_56943767deaf_57 e = .yes :=
  review_iff check_56943767deaf_57 e
example : tests check_56943767deaf_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文节选
第九条（节选）　任何单位和个人都有保护电力设施的义务，对危害电力设施的行为，有权制止并及时向电力管理部门或者公安机关报告。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4992678c1e0e_9 : Rule :=
  ⟨"任何单位和个人都有保护电力设施的义务，对危害电力设施的行为，", "本分句依上下文确定的适用主体", "", "制止并及时向电力管理部门或者公安机关报告", .right⟩
theorem rule_4992678c1e0e_9 (e : Evidence) :
    review check_4992678c1e0e_9 e = outcome check_4992678c1e0e_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_4992678c1e0e_9.context = .yes ∧ e.party check_4992678c1e0e_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4992678c1e0e_9.action = .yes ∧ qualification check_4992678c1e0e_9 e = .yes :=
  review_iff check_4992678c1e0e_9 e
example : tests check_4992678c1e0e_9 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文节选
第十四条（节选）　探矿权人有权在划定的勘查区块范围内进行规定的勘查作业，
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d758c040305c_14 : Rule :=
  ⟨"探矿权人", "本分句依上下文确定的适用主体", "", "在划定的勘查区块范围内进行规定的勘查作业", .right⟩
theorem rule_d758c040305c_14 (e : Evidence) :
    review check_d758c040305c_14 e = outcome check_d758c040305c_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_d758c040305c_14.context = .yes ∧ e.party check_d758c040305c_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d758c040305c_14.action = .yes ∧ qualification check_d758c040305c_14 e = .yes :=
  review_iff check_d758c040305c_14 e
example : tests check_d758c040305c_14 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第九条（节选）　相关部门或者单位及其工作人员在预防未成年人犯罪工作中知悉的未成年人隐私、个人信息等，应当依法予以保密，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e2e5ce352c7f_9 : Rule :=
  ⟨"相关部门或者单位及其工作人员在预防未成年人犯罪工作中知悉的未成年人隐私、个人信息等，", "本分句依上下文确定的适用主体", "依法", "予以保密", .duty⟩
theorem rule_e2e5ce352c7f_9 (e : Evidence) :
    review check_e2e5ce352c7f_9 e = outcome check_e2e5ce352c7f_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2e5ce352c7f_9.context = .yes ∧ e.party check_e2e5ce352c7f_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2e5ce352c7f_9.action = .yes ∧ qualification check_e2e5ce352c7f_9 e = .yes :=
  review_iff check_e2e5ce352c7f_9 e
example : tests check_e2e5ce352c7f_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第三十六条（节选）　公安机关、人民检察院、人民法院办理未成年人刑事案件，应当根据未成年人的生理、心理特点和犯罪情况，有针对性地进行法治教育，并结合其日常表现、家庭情况、悔罪态度等开展帮教和身心修复，预防未成年人重新犯罪。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e2e5ce352c7f_36 : Rule :=
  ⟨"公安机关、人民检察院、人民法院办理未成年人刑事案件，", "本分句依上下文确定的适用主体", "", "根据未成年人的生理、心理特点和犯罪情况，有针对性地进行法治教育，并结合其日常表现、家庭情况、悔罪态度等开展帮教和身心修复，预防未成年人重新犯罪", .duty⟩
theorem rule_e2e5ce352c7f_36 (e : Evidence) :
    review check_e2e5ce352c7f_36 e = outcome check_e2e5ce352c7f_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2e5ce352c7f_36.context = .yes ∧ e.party check_e2e5ce352c7f_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2e5ce352c7f_36.action = .yes ∧ qualification check_e2e5ce352c7f_36 e = .yes :=
  review_iff check_e2e5ce352c7f_36 e
example : tests check_e2e5ce352c7f_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文节选
第十六条（节选）　食品小作坊、小经营店和小摊点从事生产经营活动，不得违反《中华人民共和国食品安全法》第三十四条的规定。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e87f9fb5337d_16 : Rule :=
  ⟨"食品小作坊、小经营店和小摊点从事生产经营活动，", "本分句依上下文确定的适用主体", "", "违反《中华人民共和国食品安全法》第三十四条的规定", .ban⟩
theorem rule_e87f9fb5337d_16 (e : Evidence) :
    review check_e87f9fb5337d_16 e = outcome check_e87f9fb5337d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_e87f9fb5337d_16.context = .yes ∧ e.party check_e87f9fb5337d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e87f9fb5337d_16.action = .yes ∧ qualification check_e87f9fb5337d_16 e = .yes :=
  review_iff check_e87f9fb5337d_16 e
example : tests check_e87f9fb5337d_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
