import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文节选
第三十四条（节选）　因不可抗力因素导致历史建筑灭失或者损毁，确已失去保护意义，或者情况发生变化需要调整、撤销的，由市、县（市）人民政府住房和城乡建设部门会同同级自然资源、文化广电和旅游等部门提出意见，并按照历史建筑的确定程序予以调整公布。
明示前提的承办核对
-/
def check_341b2698eb44_34 : Rule :=
  ⟨"因不可抗力因素导致历史建筑灭失或者损毁，确已失去保护意义，或者情况发生变化需要调整、撤销的", .ifCase, "市、县（市）人民政府住房和城乡建设部门会同同级自然资源、文化广电和旅游等部门提出意见，并按照历史建筑的确定程序予以调整公布"⟩
theorem rule_341b2698eb44_34 (e : Evidence) :
    review check_341b2698eb44_34 e = .recorded ↔ e.scope check_341b2698eb44_34.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_341b2698eb44_34 e = .yes ∧ e.office check_341b2698eb44_34.handling = .yes ∧
      e.action check_341b2698eb44_34.handling = .yes :=
  recorded_iff check_341b2698eb44_34 e
example : tests check_341b2698eb44_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第四十条（节选）　经常务委员会会议审议的法规案，由常务委员会法制工作机构负责汇总整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关的专门委员会，并根据需要印发常务委员会会议。
明列事项的承办核对
-/
def check_1cf7b48db569_40 : Rule :=
  ⟨"经常务委员会会议审议的法规案", .matter, "常务委员会法制工作机构负责汇总整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关的专门委员会，并根据需要印发常务委员会会议"⟩
theorem rule_1cf7b48db569_40 (e : Evidence) :
    review check_1cf7b48db569_40 e = .recorded ↔ e.scope check_1cf7b48db569_40.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_1cf7b48db569_40 e = .yes ∧ e.office check_1cf7b48db569_40.handling = .yes ∧
      e.action check_1cf7b48db569_40.handling = .yes :=
  recorded_iff check_1cf7b48db569_40 e
example : tests check_1cf7b48db569_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第四十五条（节选）　常务委员会组成人员在审议法规草案时提出的意见，涉及重大问题需要协调解决的，经主任会议决定，由有关的专门委员会在闭会后进行协调。
明列事项的承办核对
-/
def check_1cf7b48db569_45 : Rule :=
  ⟨"常务委员会组成人员在审议法规草案时提出的意见，涉及重大问题需要协调解决的，经主任会议决定", .matter, "有关的专门委员会在闭会后进行协调"⟩
theorem rule_1cf7b48db569_45 (e : Evidence) :
    review check_1cf7b48db569_45 e = .recorded ↔ e.scope check_1cf7b48db569_45.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_1cf7b48db569_45 e = .yes ∧ e.office check_1cf7b48db569_45.handling = .yes ∧
      e.action check_1cf7b48db569_45.handling = .yes :=
  recorded_iff check_1cf7b48db569_45 e
example : tests check_1cf7b48db569_45 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文节选
第十二条（节选）　（二）港口、机场、铁路、城市轨道交通设施及其管理范围，由经营管理单位负责。
明列事项的承办核对
-/
def check_51533e75f860_12 : Rule :=
  ⟨"（二）港口、机场、铁路、城市轨道交通设施及其管理范围", .matter, "经营管理单位负责"⟩
theorem rule_51533e75f860_12 (e : Evidence) :
    review check_51533e75f860_12 e = .recorded ↔ e.scope check_51533e75f860_12.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_51533e75f860_12 e = .yes ∧ e.office check_51533e75f860_12.handling = .yes ∧
      e.action check_51533e75f860_12.handling = .yes :=
  recorded_iff check_51533e75f860_12 e
example : tests check_51533e75f860_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
