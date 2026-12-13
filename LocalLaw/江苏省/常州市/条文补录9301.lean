import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《常州市焦溪古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c9401777f9062b80374
原文节选
第十一条（节选）　焦溪古镇遗产核心区应当按照下列要求进行保护：（一）重点保护古镇的传统格局、街巷肌理、历史水系、建筑群体组合、不可移动文物、历史建筑、传统风貌建筑以及其他体现传统风貌的构成要素；（二）除新建、扩建必要的基础设施和公共服务设施外，不得新建、扩建建（构）筑物；（三）新建、扩建必要的基础设施和公共服务设施，以及对建（构）筑物进行修缮，应当与古镇格局风貌保持一致；（四）对影响古镇格局风貌的障碍性建筑、道路和其他基础设施，按照古镇保护规划的要求逐步实施改造或者拆除。
按项核对办理要求
-/
def check_26eddc1a7457_11 : Rule :=
  ⟨"焦溪古镇遗产核心区应当按照下列要求进行保护：", .duty, ["重点保护古镇的传统格局、街巷肌理、历史水系、建筑群体组合、不可移动文物、历史建筑、传统风貌建筑以及其他体现传统风貌的构成要素", "除新建、扩建必要的基础设施和公共服务设施外，不得新建、扩建建（构）筑物", "新建、扩建必要的基础设施和公共服务设施，以及对建（构）筑物进行修缮，应当与古镇格局风貌保持一致", "对影响古镇格局风貌的障碍性建筑、道路和其他基础设施，按照古镇保护规划的要求逐步实施改造或者拆除"]⟩
theorem rule_26eddc1a7457_11 (i : Nat) (e : Evidence) :
    review check_26eddc1a7457_11 i e = positive check_26eddc1a7457_11.mode ↔
    e.scope check_26eddc1a7457_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_26eddc1a7457_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_26eddc1a7457_11 i e
example : tests check_26eddc1a7457_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第二十五条（节选）　对已经分类的生活垃圾，按照下列规定进行分类收集、运输：（一）对可回收物实行预约或者定期收集，运输至可回收物分拣中心或者再生资源回收利用单位；（二）对有害垃圾实行预约或者定期收集，运输至依法设置的贮存、暂存场所或者处理设施点；（三）对厨余垃圾实行每日定时定点收集，使用专用车辆采用密闭方式运输至转运站或者处理设施点；（四）对其他垃圾实行每日定时定点收集，运输至转运站或者处理设施点。
按项核对办理规定
-/
def check_677d81819e91_25 : Rule :=
  ⟨"对已经分类的生活垃圾，按照下列规定进行分类收集、运输：", .standard, ["对可回收物实行预约或者定期收集，运输至可回收物分拣中心或者再生资源回收利用单位", "对有害垃圾实行预约或者定期收集，运输至依法设置的贮存、暂存场所或者处理设施点", "对厨余垃圾实行每日定时定点收集，使用专用车辆采用密闭方式运输至转运站或者处理设施点", "对其他垃圾实行每日定时定点收集，运输至转运站或者处理设施点"]⟩
theorem rule_677d81819e91_25 (i : Nat) (e : Evidence) :
    review check_677d81819e91_25 i e = positive check_677d81819e91_25.mode ↔
    e.scope check_677d81819e91_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_677d81819e91_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_677d81819e91_25 i e
example : tests check_677d81819e91_25 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
