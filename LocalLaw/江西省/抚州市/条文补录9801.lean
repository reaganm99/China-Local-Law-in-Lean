import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文节选
第三十六条（节选）　住宅专项维修资金的具体管理办法，由市人民政府另行制定。
办理事项与权限核对
-/
def check_2b54dc849111_36 : Rule :=
  ⟨"住宅专项维修资金的具体管理办法，", "市人民政府", none, "另行制定", false⟩
theorem rule_2b54dc849111_36 (e : Evidence) :
    review check_2b54dc849111_36 e = seen check_2b54dc849111_36 ↔
    e.scope check_2b54dc849111_36.context = .yes ∧ e.linked = .yes ∧
    e.actor check_2b54dc849111_36.principal = .yes ∧ e.competent check_2b54dc849111_36.principal check_2b54dc849111_36.act = .yes ∧
    partnerStatus check_2b54dc849111_36 e = .yes ∧ e.recorded check_2b54dc849111_36.act = .yes :=
  seen_iff check_2b54dc849111_36 e
example : tests check_2b54dc849111_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第二十九条（节选）　常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明、有关专门委员会的审议意见报告或者常务委员会有关工作机构的审查意见报告后，由分组会议进行审议。
办理事项与权限核对
-/
def check_69034bfeb53f_29 : Rule :=
  ⟨"常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明、有关专门委员会的审议意见报告或者常务委员会有关工作机构的审查意见报告后，", "分组会议", none, "进行审议", false⟩
theorem rule_69034bfeb53f_29 (e : Evidence) :
    review check_69034bfeb53f_29 e = seen check_69034bfeb53f_29 ↔
    e.scope check_69034bfeb53f_29.context = .yes ∧ e.linked = .yes ∧
    e.actor check_69034bfeb53f_29.principal = .yes ∧ e.competent check_69034bfeb53f_29.principal check_69034bfeb53f_29.act = .yes ∧
    partnerStatus check_69034bfeb53f_29 e = .yes ∧ e.recorded check_69034bfeb53f_29.act = .yes :=
  seen_iff check_69034bfeb53f_29 e
example : tests check_69034bfeb53f_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第四十三条（节选）　市人民代表大会及其常务委员会制定的地方性法规，其规定需要进一步明确具体含义的，或者制定后出现新的情况，需要明确适用法规依据的，由常务委员会进行解释。
办理事项与权限核对
-/
def check_69034bfeb53f_43 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规，其规定需要进一步明确具体含义的，或者制定后出现新的情况，需要明确适用法规依据的，", "常务委员会", none, "进行解释", false⟩
theorem rule_69034bfeb53f_43 (e : Evidence) :
    review check_69034bfeb53f_43 e = seen check_69034bfeb53f_43 ↔
    e.scope check_69034bfeb53f_43.context = .yes ∧ e.linked = .yes ∧
    e.actor check_69034bfeb53f_43.principal = .yes ∧ e.competent check_69034bfeb53f_43.principal check_69034bfeb53f_43.act = .yes ∧
    partnerStatus check_69034bfeb53f_43 e = .yes ∧ e.recorded check_69034bfeb53f_43.act = .yes :=
  seen_iff check_69034bfeb53f_43 e
example : tests check_69034bfeb53f_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
