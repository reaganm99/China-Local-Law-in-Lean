import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第五十六条（节选）　（一）移动污染源，是指机动车、飞机、船舶、非道路移动机械等排放大气污染物的可移动污染源。
分项释义同一对象核对
-/
def check_575e05332953_56 : Rule :=
  ⟨"移动污染源", "机动车、飞机、船舶、非道路移动机械等排放大气污染物", "可移动污染源", none⟩
theorem rule_575e05332953_56 (e : Evidence) :
    positive (review check_575e05332953_56 e) ↔ confirmed check_575e05332953_56 e :=
  positive_iff check_575e05332953_56 e
example : tests check_575e05332953_56 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《资阳市安岳石刻保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee8ca2ef4b6d
原文节选
第二十条（节选）　本条例所称安岳石刻景区，是指以安岳石刻为主要景点或者景点中包含安岳石刻的景区。
术语与末尾属类同一对象核对
-/
def check_6ddd552e21a3_20 : Rule :=
  ⟨"安岳石刻景区", "以安岳石刻为主要景点或者景点中包含安岳石刻", "景区", none⟩
theorem rule_6ddd552e21a3_20 (e : Evidence) :
    positive (review check_6ddd552e21a3_20 e) ↔ confirmed check_6ddd552e21a3_20 e :=
  positive_iff check_6ddd552e21a3_20 e
example : tests check_6ddd552e21a3_20 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
