import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第五十一条（节选）　常务委员会会议第二次审议地方性法规案，法制委员会提出关于法规草案修改情况的报告，印发常务委员会会议，由分组会议进一步审议。
明列事项的承办核对
-/
def check_8f14e4ea4198_51 : Rule :=
  ⟨"常务委员会会议第二次审议地方性法规案，法制委员会提出关于法规草案修改情况的报告，印发常务委员会会议", .matter, "分组会议进一步审议"⟩
theorem rule_8f14e4ea4198_51 (e : Evidence) :
    review check_8f14e4ea4198_51 e = .recorded ↔ e.scope check_8f14e4ea4198_51.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8f14e4ea4198_51 e = .yes ∧ e.office check_8f14e4ea4198_51.handling = .yes ∧
      e.action check_8f14e4ea4198_51.handling = .yes :=
  recorded_iff check_8f14e4ea4198_51 e
example : tests check_8f14e4ea4198_51 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第五十二条（节选）　常务委员会会议第三次审议地方性法规案，在全体会议上听取法制委员会关于法规草案审议结果的报告，由分组会议对法规草案修改稿进行审议。
明列事项的承办核对
-/
def check_8f14e4ea4198_52 : Rule :=
  ⟨"常务委员会会议第三次审议地方性法规案，在全体会议上听取法制委员会关于法规草案审议结果的报告", .matter, "分组会议对法规草案修改稿进行审议"⟩
theorem rule_8f14e4ea4198_52 (e : Evidence) :
    review check_8f14e4ea4198_52 e = .recorded ↔ e.scope check_8f14e4ea4198_52.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8f14e4ea4198_52 e = .yes ∧ e.office check_8f14e4ea4198_52.handling = .yes ∧
      e.action check_8f14e4ea4198_52.handling = .yes :=
  recorded_iff check_8f14e4ea4198_52 e
example : tests check_8f14e4ea4198_52 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文节选
第十条（节选）　需要调整物业管理区域的，由县（市、区）人民政府住房城乡建设主管部门会同自然资源主管部门、乡镇人民政府、街道办事处征求相关业主意见，考虑村（居）民委员会的布局、物业建设项目规划用地范围、建筑物规模、物业的共用设施设备等因素后调整。
明示前提的承办核对
-/
def check_fe565ba2ea69_10 : Rule :=
  ⟨"需要调整物业管理区域的", .ifCase, "县（市、区）人民政府住房城乡建设主管部门会同自然资源主管部门、乡镇人民政府、街道办事处征求相关业主意见，考虑村（居）民委员会的布局、物业建设项目规划用地范围、建筑物规模、物业的共用设施设备等因素后调整"⟩
theorem rule_fe565ba2ea69_10 (e : Evidence) :
    review check_fe565ba2ea69_10 e = .recorded ↔ e.scope check_fe565ba2ea69_10.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_fe565ba2ea69_10 e = .yes ∧ e.office check_fe565ba2ea69_10.handling = .yes ∧
      e.action check_fe565ba2ea69_10.handling = .yes :=
  recorded_iff check_fe565ba2ea69_10 e
example : tests check_fe565ba2ea69_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
