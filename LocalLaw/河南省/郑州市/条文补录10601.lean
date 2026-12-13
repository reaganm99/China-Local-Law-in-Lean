import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第三十五条（节选）　经三次常务委员会会议审议交付表决的地方性法规案，常务委员会会议第三次审议地方性法规案时，在全体会议上听取法制委员会关于地方性法规草案审议修改情况的报告，由分组会议对法制委员会提出的地方性法规草案修改稿进行审议。
明列事项的承办核对
-/
def check_c00845561029_35 : Rule :=
  ⟨"经三次常务委员会会议审议交付表决的地方性法规案，常务委员会会议第三次审议地方性法规案时，在全体会议上听取法制委员会关于地方性法规草案审议修改情况的报告", .matter, "分组会议对法制委员会提出的地方性法规草案修改稿进行审议"⟩
theorem rule_c00845561029_35 (e : Evidence) :
    review check_c00845561029_35 e = .recorded ↔ e.scope check_c00845561029_35.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c00845561029_35 e = .yes ∧ e.office check_c00845561029_35.handling = .yes ∧
      e.action check_c00845561029_35.handling = .yes :=
  recorded_iff check_c00845561029_35 e
example : tests check_c00845561029_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第四十八条（节选）　依法办理开工报告批准手续的建设工程，由市人民政府确定的管理部门依照本条例实施监督管理。
明列事项的承办核对
-/
def check_3cff60a6dfe5_48 : Rule :=
  ⟨"依法办理开工报告批准手续的建设工程", .matter, "市人民政府确定的管理部门依照本条例实施监督管理"⟩
theorem rule_3cff60a6dfe5_48 (e : Evidence) :
    review check_3cff60a6dfe5_48 e = .recorded ↔ e.scope check_3cff60a6dfe5_48.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3cff60a6dfe5_48 e = .yes ∧ e.office check_3cff60a6dfe5_48.handling = .yes ∧
      e.action check_3cff60a6dfe5_48.handling = .yes :=
  recorded_iff check_3cff60a6dfe5_48 e
example : tests check_3cff60a6dfe5_48 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第二十二条（节选）　管道燃气价格应在供气成本加税费和合理利润的基础上，按生活用气保本微利、生产经营用气合理计价的原则，由发展改革部门按价格管理权限依法审定。
明列事项的承办核对
-/
def check_c436ee3d9097_22 : Rule :=
  ⟨"管道燃气价格应在供气成本加税费和合理利润的基础上，按生活用气保本微利、生产经营用气合理计价的原则", .matter, "发展改革部门按价格管理权限依法审定"⟩
theorem rule_c436ee3d9097_22 (e : Evidence) :
    review check_c436ee3d9097_22 e = .recorded ↔ e.scope check_c436ee3d9097_22.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c436ee3d9097_22 e = .yes ∧ e.office check_c436ee3d9097_22.handling = .yes ∧
      e.action check_c436ee3d9097_22.handling = .yes :=
  recorded_iff check_c436ee3d9097_22 e
example : tests check_c436ee3d9097_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文节选
第十五条（节选）　采矿权申请人领取《采矿许可证》后，由矿区所在地县（市）、区矿产资源主管部门按照《采矿许可证》规定的矿区范围予以公告。
所列节点之后的承办核对
-/
def check_6360480652f7_15 : Rule :=
  ⟨"采矿权申请人领取《采矿许可证》后", .later, "矿区所在地县（市）、区矿产资源主管部门按照《采矿许可证》规定的矿区范围予以公告"⟩
theorem rule_6360480652f7_15 (e : Evidence) :
    review check_6360480652f7_15 e = .recorded ↔ e.scope check_6360480652f7_15.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_6360480652f7_15 e = .yes ∧ e.office check_6360480652f7_15.handling = .yes ∧
      e.action check_6360480652f7_15.handling = .yes :=
  recorded_iff check_6360480652f7_15 e
example : tests check_6360480652f7_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文节选
第二十一条（节选）　采矿权申请人弄虚作假、采取欺骗手段领取的《采矿许可证》无效，由原发证机关予以撤销。
明列事项的承办核对
-/
def check_6360480652f7_21 : Rule :=
  ⟨"采矿权申请人弄虚作假、采取欺骗手段领取的《采矿许可证》无效", .matter, "原发证机关予以撤销"⟩
theorem rule_6360480652f7_21 (e : Evidence) :
    review check_6360480652f7_21 e = .recorded ↔ e.scope check_6360480652f7_21.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_6360480652f7_21 e = .yes ∧ e.office check_6360480652f7_21.handling = .yes ∧
      e.action check_6360480652f7_21.handling = .yes :=
  recorded_iff check_6360480652f7_21 e
example : tests check_6360480652f7_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文节选
第四十二条（节选）　国家工作人员超越规定权限批准采矿、颁发《采矿许可证》的，所发的许可证无效，由本级或上一级矿产资源主管部门予以撤销。
明列事项的承办核对
-/
def check_6360480652f7_42 : Rule :=
  ⟨"国家工作人员超越规定权限批准采矿、颁发《采矿许可证》的，所发的许可证无效", .matter, "本级或上一级矿产资源主管部门予以撤销"⟩
theorem rule_6360480652f7_42 (e : Evidence) :
    review check_6360480652f7_42 e = .recorded ↔ e.scope check_6360480652f7_42.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_6360480652f7_42 e = .yes ∧ e.office check_6360480652f7_42.handling = .yes ∧
      e.action check_6360480652f7_42.handling = .yes :=
  recorded_iff check_6360480652f7_42 e
example : tests check_6360480652f7_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第十四条（节选）　每年科技贷款余额可按全市贷款余额百分之四左右的比例安排，由市人民政府与中国人民银行郑州分行及各商业银行研究确定。
明列事项的承办核对
-/
def check_f1bcee1d83e9_14 : Rule :=
  ⟨"每年科技贷款余额可按全市贷款余额百分之四左右的比例安排", .matter, "市人民政府与中国人民银行郑州分行及各商业银行研究确定"⟩
theorem rule_f1bcee1d83e9_14 (e : Evidence) :
    review check_f1bcee1d83e9_14 e = .recorded ↔ e.scope check_f1bcee1d83e9_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f1bcee1d83e9_14 e = .yes ∧ e.office check_f1bcee1d83e9_14.handling = .yes ∧
      e.action check_f1bcee1d83e9_14.handling = .yes :=
  recorded_iff check_f1bcee1d83e9_14 e
example : tests check_f1bcee1d83e9_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第三十四条（节选）　建立网格长评价机制，由网格长对网格内职能部门主动履职、业务指导、问题处置等情况实施评价，评价结果作为对职能部门考核的重要参考依据。
明列事项的承办核对
-/
def check_a143e5bd4fff_34 : Rule :=
  ⟨"建立网格长评价机制", .matter, "网格长对网格内职能部门主动履职、业务指导、问题处置等情况实施评价，评价结果作为对职能部门考核的重要参考依据"⟩
theorem rule_a143e5bd4fff_34 (e : Evidence) :
    review check_a143e5bd4fff_34 e = .recorded ↔ e.scope check_a143e5bd4fff_34.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a143e5bd4fff_34 e = .yes ∧ e.office check_a143e5bd4fff_34.handling = .yes ∧
      e.action check_a143e5bd4fff_34.handling = .yes :=
  recorded_iff check_a143e5bd4fff_34 e
example : tests check_a143e5bd4fff_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
