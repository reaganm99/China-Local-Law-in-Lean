import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
原文节选
第三十三条（节选）　违反本条例第十三条第一款规定，单位和个人未依法取得营业执照，擅自设立再生资源回收站（点）或者超出核准登记经营范围从事再生资源回收经营的，由工商行政管理部门依法处罚。
同版引款前件
-/
def check_66861cdfde92_33 : Rule :=
  ⟨⟨"66861cdfde92", 13, 1, 0⟩, "单位和个人未依法取得营业执照，擅自设立再生资源回收站（点）或者超出核准登记经营范围从事再生资源回收经营的，由工商行政管理部门依法处罚"⟩
theorem rule_66861cdfde92_33 (e : Evidence) :
    review check_66861cdfde92_33 e = .triggerMatched ↔
      e.basis = check_66861cdfde92_33.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_66861cdfde92_33.remainder = .yes :=
  trigger_iff check_66861cdfde92_33 e
example : tests check_66861cdfde92_33 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《沈阳市地上不可移动文物和地下文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efc7e42f95
原文节选
第二十条（节选）　违反本条例第十五条规定，建设工程项目在施工中发现地下文物，施工单位仍继续施工，造成文物灭失、损毁的，依法承担民事责任。
同版引条前件
-/
def check_37542dca459f_20 : Rule :=
  ⟨⟨"37542dca459f", 15, 0, 0⟩, "建设工程项目在施工中发现地下文物，施工单位仍继续施工，造成文物灭失、损毁的，依法承担民事责任"⟩
theorem rule_37542dca459f_20 (e : Evidence) :
    review check_37542dca459f_20 e = .triggerMatched ↔
      e.basis = check_37542dca459f_20.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_37542dca459f_20.remainder = .yes :=
  trigger_iff check_37542dca459f_20 e
example : tests check_37542dca459f_20 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文节选
第三十七条（节选）　违反本条例第二十二条规定，排水户向城市排水设施排放污水，逾期60日仍不缴纳污水处理费和滞纳金的，由市城市建设管理部门处以应缴费额1至3倍的罚款。
同版引条前件
-/
def check_e391dbe112de_37 : Rule :=
  ⟨⟨"e391dbe112de", 22, 0, 0⟩, "排水户向城市排水设施排放污水，逾期60日仍不缴纳污水处理费和滞纳金的，由市城市建设管理部门处以应缴费额1至3倍的罚款"⟩
theorem rule_e391dbe112de_37 (e : Evidence) :
    review check_e391dbe112de_37 e = .triggerMatched ↔
      e.basis = check_e391dbe112de_37.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_e391dbe112de_37.remainder = .yes :=
  trigger_iff check_e391dbe112de_37 e
example : tests check_e391dbe112de_37 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文节选
第三十五条（节选）　违反本条例第三十二条第一款规定，除规定的收费项目外，幼儿园向在园儿童家长或者其他监护人收取其他费用的，由教育行政部门责令退还所收费用。
同版引款前件
-/
def check_7cc8d1f1f843_35 : Rule :=
  ⟨⟨"7cc8d1f1f843", 32, 1, 0⟩, "除规定的收费项目外，幼儿园向在园儿童家长或者其他监护人收取其他费用的，由教育行政部门责令退还所收费用"⟩
theorem rule_7cc8d1f1f843_35 (e : Evidence) :
    review check_7cc8d1f1f843_35 e = .triggerMatched ↔
      e.basis = check_7cc8d1f1f843_35.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_7cc8d1f1f843_35.remainder = .yes :=
  trigger_iff check_7cc8d1f1f843_35 e
example : tests check_7cc8d1f1f843_35 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第四十八条（节选）　违反本条例第二十三条规定，对以志愿服务名义进行营利性活动的组织和个人，由市或者区、县（市）民政、市场监督管理等部门依法查处。
同版引条前件
-/
def check_f4a13763b3db_48 : Rule :=
  ⟨⟨"f4a13763b3db", 23, 0, 0⟩, "对以志愿服务名义进行营利性活动的组织和个人，由市或者区、县（市）民政、市场监督管理等部门依法查处"⟩
theorem rule_f4a13763b3db_48 (e : Evidence) :
    review check_f4a13763b3db_48 e = .triggerMatched ↔
      e.basis = check_f4a13763b3db_48.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_f4a13763b3db_48.remainder = .yes :=
  trigger_iff check_f4a13763b3db_48 e
example : tests check_f4a13763b3db_48 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《沈阳市林地建设保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0ad08e0b61c6b
原文节选
第二十四条（节选）　违反本条例第二十条规定，在临时使用的林地上修建永久性建筑物，或者临时使用林地期满后一年内未恢复植被或者林业生产条件的，由市或者区、县（市）自然资源主管部门责令限期恢复植被和林业生产条件，可以处恢复植被和林业生产条件所需费用三倍以下的罚款。
同版引条前件
-/
def check_ea5a2d1917e1_24 : Rule :=
  ⟨⟨"ea5a2d1917e1", 20, 0, 0⟩, "在临时使用的林地上修建永久性建筑物，或者临时使用林地期满后一年内未恢复植被或者林业生产条件的，由市或者区、县（市）自然资源主管部门责令限期恢复植被和林业生产条件，可以处恢复植被和林业生产条件所需费用三倍以下的罚款"⟩
theorem rule_ea5a2d1917e1_24 (e : Evidence) :
    review check_ea5a2d1917e1_24 e = .triggerMatched ↔
      e.basis = check_ea5a2d1917e1_24.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_ea5a2d1917e1_24.remainder = .yes :=
  trigger_iff check_ea5a2d1917e1_24 e
example : tests check_ea5a2d1917e1_24 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《沈阳市林地建设保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0ad08e0b61c6b
原文节选
第二十五条（节选）　违反本条例第二十一条规定，未经市或者区、县（市）自然资源主管部门审核同意，擅自改变林地用途的，由市或者区、县（市）自然资源主管部门责令限期恢复植被和林业生产条件，可以处恢复植被和林业生产条件所需费用三倍以下的罚款。
同版引条前件
-/
def check_ea5a2d1917e1_25 : Rule :=
  ⟨⟨"ea5a2d1917e1", 21, 0, 0⟩, "未经市或者区、县（市）自然资源主管部门审核同意，擅自改变林地用途的，由市或者区、县（市）自然资源主管部门责令限期恢复植被和林业生产条件，可以处恢复植被和林业生产条件所需费用三倍以下的罚款"⟩
theorem rule_ea5a2d1917e1_25 (e : Evidence) :
    review check_ea5a2d1917e1_25 e = .triggerMatched ↔
      e.basis = check_ea5a2d1917e1_25.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_ea5a2d1917e1_25.remainder = .yes :=
  trigger_iff check_ea5a2d1917e1_25 e
example : tests check_ea5a2d1917e1_25 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《沈阳市林地建设保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0ad08e0b61c6b
原文节选
第二十九条（节选）　违反本条例第二十二条第四款规定，擅自移动或者毁坏林地保护标志的，由市或者区、县（市）自然资源主管部门恢复林地保护标志，所需费用由违法者承担。
同版引款前件
-/
def check_ea5a2d1917e1_29 : Rule :=
  ⟨⟨"ea5a2d1917e1", 22, 4, 0⟩, "擅自移动或者毁坏林地保护标志的，由市或者区、县（市）自然资源主管部门恢复林地保护标志，所需费用由违法者承担"⟩
theorem rule_ea5a2d1917e1_29 (e : Evidence) :
    review check_ea5a2d1917e1_29 e = .triggerMatched ↔
      e.basis = check_ea5a2d1917e1_29.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_ea5a2d1917e1_29.remainder = .yes :=
  trigger_iff check_ea5a2d1917e1_29 e
example : tests check_ea5a2d1917e1_29 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
