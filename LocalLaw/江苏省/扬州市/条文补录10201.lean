import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第四十六条（节选）　违反本条例第二十六条规定，未经批准擅自进行工程建设的，或者未按照建设工程规划许可证的规定进行建设的，由城乡建设、规划、文物等主管部门按照各自职责责令改正，并依法予以处罚。
同版引条前件
-/
def check_234192e19514_46 : Rule :=
  ⟨⟨"234192e19514", 26, 0, 0⟩, "未经批准擅自进行工程建设的，或者未按照建设工程规划许可证的规定进行建设的，由城乡建设、规划、文物等主管部门按照各自职责责令改正，并依法予以处罚"⟩
theorem rule_234192e19514_46 (e : Evidence) :
    review check_234192e19514_46 e = .triggerMatched ↔
      e.basis = check_234192e19514_46.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_234192e19514_46.remainder = .yes :=
  trigger_iff check_234192e19514_46 e
example : tests check_234192e19514_46 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第四十五条（节选）　违反本条例第十四条第一款规定，建设项目未按照停车位配建标准配建停车场的，由自然资源和规划主管部门按照规划法律、法规的规定依法处理。
同版引款前件
-/
def check_0512061ac914_45 : Rule :=
  ⟨⟨"0512061ac914", 14, 1, 0⟩, "建设项目未按照停车位配建标准配建停车场的，由自然资源和规划主管部门按照规划法律、法规的规定依法处理"⟩
theorem rule_0512061ac914_45 (e : Evidence) :
    review check_0512061ac914_45 e = .triggerMatched ↔
      e.basis = check_0512061ac914_45.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_0512061ac914_45.remainder = .yes :=
  trigger_iff check_0512061ac914_45 e
example : tests check_0512061ac914_45 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
