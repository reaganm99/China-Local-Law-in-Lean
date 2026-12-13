import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第二十二条（节选）　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，向主席团提出关于地方性法规草案修改稿修改情况的说明和地方性法规草案表决稿。
所列节点之后的承办核对
-/
def check_ff1c158752a9_22 : Rule :=
  ⟨"地方性法规草案修改稿经各代表团审议后", .later, "法制委员会根据各代表团的审议意见进行修改，向主席团提出关于地方性法规草案修改稿修改情况的说明和地方性法规草案表决稿"⟩
theorem rule_ff1c158752a9_22 (e : Evidence) :
    review check_ff1c158752a9_22 e = .recorded ↔ e.scope check_ff1c158752a9_22.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ff1c158752a9_22 e = .yes ∧ e.office check_ff1c158752a9_22.handling = .yes ∧
      e.action check_ff1c158752a9_22.handling = .yes :=
  recorded_iff check_ff1c158752a9_22 e
example : tests check_ff1c158752a9_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第二十三条（节选）　列入市人民代表大会会议议程的地方性法规案经各代表团审议后，各方面意见比较一致的，由法制委员会根据各代表团和有关的专门委员会的审议意见，向主席团提出审议结果报告和地方性法规草案表决稿。
明示前提的承办核对
-/
def check_ff1c158752a9_23 : Rule :=
  ⟨"列入市人民代表大会会议议程的地方性法规案经各代表团审议后，各方面意见比较一致的", .ifCase, "法制委员会根据各代表团和有关的专门委员会的审议意见，向主席团提出审议结果报告和地方性法规草案表决稿"⟩
theorem rule_ff1c158752a9_23 (e : Evidence) :
    review check_ff1c158752a9_23 e = .recorded ↔ e.scope check_ff1c158752a9_23.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ff1c158752a9_23 e = .yes ∧ e.office check_ff1c158752a9_23.handling = .yes ∧
      e.action check_ff1c158752a9_23.handling = .yes :=
  recorded_iff check_ff1c158752a9_23 e
example : tests check_ff1c158752a9_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第二十六条（节选）　被征地住宅用房、安置房的市场平均价格和非住宅用房、装修、附属设施的价值等，由按照规定产生的评估机构以最终确定的征地补偿安置方案公布时间上一月首日为时点评估确定。
明列事项的承办核对
-/
def check_1c9aab94460e_26 : Rule :=
  ⟨"被征地住宅用房、安置房的市场平均价格和非住宅用房、装修、附属设施的价值等", .matter, "按照规定产生的评估机构以最终确定的征地补偿安置方案公布时间上一月首日为时点评估确定"⟩
theorem rule_1c9aab94460e_26 (e : Evidence) :
    review check_1c9aab94460e_26 e = .recorded ↔ e.scope check_1c9aab94460e_26.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_1c9aab94460e_26 e = .yes ∧ e.office check_1c9aab94460e_26.handling = .yes ∧
      e.action check_1c9aab94460e_26.handling = .yes :=
  recorded_iff check_1c9aab94460e_26 e
example : tests check_1c9aab94460e_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁波市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280806ec49f0
原文节选
第十六条（节选）　本条例施行前，单位和个人已经利用无居民海岛，其利用项目符合无居民海岛保护与利用规划的，由县（市）、区海洋行政主管部门报同级人民政府核准，办理相关手续。
明示前提的承办核对
-/
def check_f9bcf2b6665a_16 : Rule :=
  ⟨"本条例施行前，单位和个人已经利用无居民海岛，其利用项目符合无居民海岛保护与利用规划的", .ifCase, "县（市）、区海洋行政主管部门报同级人民政府核准，办理相关手续"⟩
theorem rule_f9bcf2b6665a_16 (e : Evidence) :
    review check_f9bcf2b6665a_16 e = .recorded ↔ e.scope check_f9bcf2b6665a_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f9bcf2b6665a_16 e = .yes ∧ e.office check_f9bcf2b6665a_16.handling = .yes ∧
      e.action check_f9bcf2b6665a_16.handling = .yes :=
  recorded_iff check_f9bcf2b6665a_16 e
example : tests check_f9bcf2b6665a_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁波市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5
原文节选
第十二条（节选）　民办学校校长的聘任，由学校理事会、董事会或者其他形式的决策机构决定，并报审批机关核准。
明列事项的承办核对
-/
def check_3ee3c60b51c1_12 : Rule :=
  ⟨"民办学校校长的聘任", .matter, "学校理事会、董事会或者其他形式的决策机构决定，并报审批机关核准"⟩
theorem rule_3ee3c60b51c1_12 (e : Evidence) :
    review check_3ee3c60b51c1_12 e = .recorded ↔ e.scope check_3ee3c60b51c1_12.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3ee3c60b51c1_12 e = .yes ∧ e.office check_3ee3c60b51c1_12.handling = .yes ∧
      e.action check_3ee3c60b51c1_12.handling = .yes :=
  recorded_iff check_3ee3c60b51c1_12 e
example : tests check_3ee3c60b51c1_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第六十三条（节选）　骗取市科学技术奖励的，由市科技主管部门按照规定撤销奖励，追回证书和奖金。
明示前提的承办核对
-/
def check_934c12544aa9_63 : Rule :=
  ⟨"骗取市科学技术奖励的", .ifCase, "市科技主管部门按照规定撤销奖励，追回证书和奖金"⟩
theorem rule_934c12544aa9_63 (e : Evidence) :
    review check_934c12544aa9_63 e = .recorded ↔ e.scope check_934c12544aa9_63.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_934c12544aa9_63 e = .yes ∧ e.office check_934c12544aa9_63.handling = .yes ∧
      e.action check_934c12544aa9_63.handling = .yes :=
  recorded_iff check_934c12544aa9_63 e
example : tests check_934c12544aa9_63 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
