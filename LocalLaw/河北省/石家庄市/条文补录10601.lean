import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《石家庄市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506c4087351b
原文节选
第九条（节选）　县级以上人大常委会办公厅（室）负责接收报送备案的规范性文件，由本级人大常委会秘书长（办公室主任）根据文件内容、职责分工批转人大常委会相关工作机构和备案审查工作机构。
明列事项的承办核对
-/
def check_70986d3f0121_9 : Rule :=
  ⟨"县级以上人大常委会办公厅（室）负责接收报送备案的规范性文件", .matter, "本级人大常委会秘书长（办公室主任）根据文件内容、职责分工批转人大常委会相关工作机构和备案审查工作机构"⟩
theorem rule_70986d3f0121_9 (e : Evidence) :
    review check_70986d3f0121_9 e = .recorded ↔ e.scope check_70986d3f0121_9.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_70986d3f0121_9 e = .yes ∧ e.office check_70986d3f0121_9.handling = .yes ∧
      e.action check_70986d3f0121_9.handling = .yes :=
  recorded_iff check_70986d3f0121_9 e
example : tests check_70986d3f0121_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第六十六条（节选）　对拒不停工的施工单位，由建设主管部门取消其二年内在本市参与施工投标的资格。
明列事项的承办核对
-/
def check_c9f8eb2faa87_66 : Rule :=
  ⟨"对拒不停工的施工单位", .matter, "建设主管部门取消其二年内在本市参与施工投标的资格"⟩
theorem rule_c9f8eb2faa87_66 (e : Evidence) :
    review check_c9f8eb2faa87_66 e = .recorded ↔ e.scope check_c9f8eb2faa87_66.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c9f8eb2faa87_66 e = .yes ∧ e.office check_c9f8eb2faa87_66.handling = .yes ∧
      e.action check_c9f8eb2faa87_66.handling = .yes :=
  recorded_iff check_c9f8eb2faa87_66 e
example : tests check_c9f8eb2faa87_66 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文节选
第五十条（节选）　（二）城市各类集贸市场的环境卫生设施，由集贸市场经营管理单位负责。
明列事项的承办核对
-/
def check_8483990dde02_50 : Rule :=
  ⟨"（二）城市各类集贸市场的环境卫生设施", .matter, "集贸市场经营管理单位负责"⟩
theorem rule_8483990dde02_50 (e : Evidence) :
    review check_8483990dde02_50 e = .recorded ↔ e.scope check_8483990dde02_50.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8483990dde02_50 e = .yes ∧ e.office check_8483990dde02_50.handling = .yes ∧
      e.action check_8483990dde02_50.handling = .yes :=
  recorded_iff check_8483990dde02_50 e
example : tests check_8483990dde02_50 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《石家庄市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a
原文节选
第二十二条（节选）　现有公办学校、幼儿园停办、合并、分立、搬迁，需要对用地进行调整的，由县级以上人民政府教育行政部门按照职责权限会同本级人民政府自然资源和规划、财政等有关部门，根据优化教育资源配置的原则，提出意见，报本级人民政府批准。
明示前提的承办核对
-/
def check_cf6832bcf45d_22 : Rule :=
  ⟨"现有公办学校、幼儿园停办、合并、分立、搬迁，需要对用地进行调整的", .ifCase, "县级以上人民政府教育行政部门按照职责权限会同本级人民政府自然资源和规划、财政等有关部门，根据优化教育资源配置的原则，提出意见，报本级人民政府批准"⟩
theorem rule_cf6832bcf45d_22 (e : Evidence) :
    review check_cf6832bcf45d_22 e = .recorded ↔ e.scope check_cf6832bcf45d_22.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_cf6832bcf45d_22 e = .yes ∧ e.office check_cf6832bcf45d_22.handling = .yes ∧
      e.action check_cf6832bcf45d_22.handling = .yes :=
  recorded_iff check_cf6832bcf45d_22 e
example : tests check_cf6832bcf45d_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《石家庄市西柏坡红色旅游区保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179071bd2de5cf0
原文节选
第三十六条（节选）　行政管理工作人员在西柏坡红色旅游区保护管理工作中滥用职权、玩忽职守、徇私舞弊、索贿受贿的，由有关部门按照管理权限对负有责任的主管人员和直接责任人员依法给予处理。
明示前提的承办核对
-/
def check_529e4f948d9e_36 : Rule :=
  ⟨"行政管理工作人员在西柏坡红色旅游区保护管理工作中滥用职权、玩忽职守、徇私舞弊、索贿受贿的", .ifCase, "有关部门按照管理权限对负有责任的主管人员和直接责任人员依法给予处理"⟩
theorem rule_529e4f948d9e_36 (e : Evidence) :
    review check_529e4f948d9e_36 e = .recorded ↔ e.scope check_529e4f948d9e_36.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_529e4f948d9e_36 e = .yes ∧ e.office check_529e4f948d9e_36.handling = .yes ∧
      e.action check_529e4f948d9e_36.handling = .yes :=
  recorded_iff check_529e4f948d9e_36 e
example : tests check_529e4f948d9e_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
