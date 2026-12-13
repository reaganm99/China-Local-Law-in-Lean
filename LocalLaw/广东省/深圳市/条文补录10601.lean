import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第三十八条（节选）　常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明和市人民代表大会专门委员会、常务委员会工作机构的初审意见报告，由分组会议对法规草案和初审意见以及其他需要审议的事项进行审议。
明列事项的承办核对
-/
def check_eed50226ea34_38 : Rule :=
  ⟨"常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明和市人民代表大会专门委员会、常务委员会工作机构的初审意见报告", .matter, "分组会议对法规草案和初审意见以及其他需要审议的事项进行审议"⟩
theorem rule_eed50226ea34_38 (e : Evidence) :
    review check_eed50226ea34_38 e = .recorded ↔ e.scope check_eed50226ea34_38.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_eed50226ea34_38 e = .yes ∧ e.office check_eed50226ea34_38.handling = .yes ∧
      e.action check_eed50226ea34_38.handling = .yes :=
  recorded_iff check_eed50226ea34_38 e
example : tests check_eed50226ea34_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第四十三条（节选）　常务委员会会议第三次审议法规案，在全体会议上听取法制委员会关于法规草案审议结果的报告，由分组会议对法规草案修改稿进行审议。
明列事项的承办核对
-/
def check_eed50226ea34_43 : Rule :=
  ⟨"常务委员会会议第三次审议法规案，在全体会议上听取法制委员会关于法规草案审议结果的报告", .matter, "分组会议对法规草案修改稿进行审议"⟩
theorem rule_eed50226ea34_43 (e : Evidence) :
    review check_eed50226ea34_43 e = .recorded ↔ e.scope check_eed50226ea34_43.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_eed50226ea34_43 e = .yes ∧ e.office check_eed50226ea34_43.handling = .yes ∧
      e.action check_eed50226ea34_43.handling = .yes :=
  recorded_iff check_eed50226ea34_43 e
example : tests check_eed50226ea34_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第六十八条（节选）　广东省人民代表大会常务委员会批准深圳市法规附修改意见的，由常务委员会法制工作机构依照修改意见进行修改，报告主任会议后公布实施，并向常务委员会报告。
明示前提的承办核对
-/
def check_eed50226ea34_68 : Rule :=
  ⟨"广东省人民代表大会常务委员会批准深圳市法规附修改意见的", .ifCase, "常务委员会法制工作机构依照修改意见进行修改，报告主任会议后公布实施，并向常务委员会报告"⟩
theorem rule_eed50226ea34_68 (e : Evidence) :
    review check_eed50226ea34_68 e = .recorded ↔ e.scope check_eed50226ea34_68.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_eed50226ea34_68 e = .yes ∧ e.office check_eed50226ea34_68.handling = .yes ∧
      e.action check_eed50226ea34_68.handling = .yes :=
  recorded_iff check_eed50226ea34_68 e
example : tests check_eed50226ea34_68 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第三十五条（节选）　实行工会工作考核制度，由上级工会对下级工会及其工会干部进行工作考核。
明列事项的承办核对
-/
def check_9e380eab44db_35 : Rule :=
  ⟨"实行工会工作考核制度", .matter, "上级工会对下级工会及其工会干部进行工作考核"⟩
theorem rule_9e380eab44db_35 (e : Evidence) :
    review check_9e380eab44db_35 e = .recorded ↔ e.scope check_9e380eab44db_35.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9e380eab44db_35 e = .yes ∧ e.office check_9e380eab44db_35.handling = .yes ∧
      e.action check_9e380eab44db_35.handling = .yes :=
  recorded_iff check_9e380eab44db_35 e
example : tests check_9e380eab44db_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
