import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《信阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f
原文节选
第三十三条（节选）　（一）排水，是指向排水设施排放雨水、污水，以及收纳、输送、处理、再生利用雨水和污水的行为；
分项释义同一对象核对
-/
def check_667813961dc9_33 : Rule :=
  ⟨"排水", "向排水设施排放雨水、污水，以及收纳、输送、处理、再生利用雨水和污水", "行为", none⟩
theorem rule_667813961dc9_33 (e : Evidence) :
    positive (review check_667813961dc9_33 e) ↔ confirmed check_667813961dc9_33 e :=
  positive_iff check_667813961dc9_33 e
example : tests check_667813961dc9_33 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
