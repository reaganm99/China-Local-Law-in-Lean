import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第五十八条（节选）　违反本条例第四十五条规定，未建立安全管理制度、落实各项安全生产责任的，由市住房城乡建设行政管理部门或者市交通运输行政管理部门执法机构依据各自职责，按照安全生产法律、法规进行处罚。
同版引条前件
-/
def check_9fe057337e06_58 : Rule :=
  ⟨⟨"9fe057337e06", 45, 0, 0⟩, "未建立安全管理制度、落实各项安全生产责任的，由市住房城乡建设行政管理部门或者市交通运输行政管理部门执法机构依据各自职责，按照安全生产法律、法规进行处罚"⟩
theorem rule_9fe057337e06_58 (e : Evidence) :
    review check_9fe057337e06_58 e = .triggerMatched ↔
      e.basis = check_9fe057337e06_58.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_9fe057337e06_58.remainder = .yes :=
  trigger_iff check_9fe057337e06_58 e
example : tests check_9fe057337e06_58 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《昆明市松华坝水库保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6
原文节选
第三十五条（节选）　违反本条例第十三条第（八）项规定的，由县级以上环境保护行政主管部门责令其停止违法行为、限期改正。
同版引项前件
-/
def check_846d07661d62_35 : Rule :=
  ⟨⟨"846d07661d62", 13, 0, 8⟩, "由县级以上环境保护行政主管部门责令其停止违法行为、限期改正"⟩
theorem rule_846d07661d62_35 (e : Evidence) :
    review check_846d07661d62_35 e = .triggerMatched ↔
      e.basis = check_846d07661d62_35.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_846d07661d62_35.remainder = .yes :=
  trigger_iff check_846d07661d62_35 e
example : tests check_846d07661d62_35 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第四十三条（节选）　违反本条例第二十三条第（二）项规定的，由相关部门依照有关法律、法规予以处罚。
同版引项前件
-/
def check_89fe06818301_43 : Rule :=
  ⟨⟨"89fe06818301", 23, 0, 2⟩, "由相关部门依照有关法律、法规予以处罚"⟩
theorem rule_89fe06818301_43 (e : Evidence) :
    review check_89fe06818301_43 e = .triggerMatched ↔
      e.basis = check_89fe06818301_43.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_89fe06818301_43.remainder = .yes :=
  trigger_iff check_89fe06818301_43 e
example : tests check_89fe06818301_43 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文节选
第三十二条（节选）　违反本条例第十八条第五款规定的，应当依法承担民事责任，并对主管人员和直接责任人给予行政处分。
同版引款前件
-/
def check_966939bbf22f_32 : Rule :=
  ⟨⟨"966939bbf22f", 18, 5, 0⟩, "应当依法承担民事责任，并对主管人员和直接责任人给予行政处分"⟩
theorem rule_966939bbf22f_32 (e : Evidence) :
    review check_966939bbf22f_32 e = .triggerMatched ↔
      e.basis = check_966939bbf22f_32.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_966939bbf22f_32.remainder = .yes :=
  trigger_iff check_966939bbf22f_32 e
example : tests check_966939bbf22f_32 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第四十四条（节选）　违反本条例第二十八条规定的，对直接责任人依法给予行政处分。
同版引条前件
-/
def check_961704906fb9_44 : Rule :=
  ⟨⟨"961704906fb9", 28, 0, 0⟩, "对直接责任人依法给予行政处分"⟩
theorem rule_961704906fb9_44 (e : Evidence) :
    review check_961704906fb9_44 e = .triggerMatched ↔
      e.basis = check_961704906fb9_44.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_961704906fb9_44.remainder = .yes :=
  trigger_iff check_961704906fb9_44 e
example : tests check_961704906fb9_44 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
