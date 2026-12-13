import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文节选
第四十三条（节选）　本条例所称热线知识库，是指市热线工作机构组织建立的，包含与热线事项办理相关的法律法规、政策规定、案例解读、便民信息等数据的信息平台。
术语与末尾属类同一对象核对
-/
def check_7cec47f9997d_43 : Rule :=
  ⟨"热线知识库", "市热线工作机构组织建立的，包含与热线事项办理相关的法律法规、政策规定、案例解读、便民信息等数据", "信息平台", none⟩
theorem rule_7cec47f9997d_43 (e : Evidence) :
    positive (review check_7cec47f9997d_43 e) ↔ confirmed check_7cec47f9997d_43 e :=
  positive_iff check_7cec47f9997d_43 e
example : tests check_7cec47f9997d_43 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第三条（节选）　道路停车泊位，是指在城市道路范围内施划的，供机动车临时停放的区域。
术语与末尾属类同一对象核对
-/
def check_59751a7ced43_3 : Rule :=
  ⟨"道路停车泊位", "在城市道路范围内施划的，供机动车临时停放", "区域", none⟩
theorem rule_59751a7ced43_3 (e : Evidence) :
    positive (review check_59751a7ced43_3 e) ↔ confirmed check_59751a7ced43_3 e :=
  positive_iff check_59751a7ced43_3 e
example : tests check_59751a7ced43_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第四十七条（节选）　（二）休闲船舶，是指在日照海域内载员十二人以下从事海上观光娱乐、休闲渔业、运动体验等休闲活动的船舶。
分项释义同一对象核对
-/
def check_7d936bc43c44_47 : Rule :=
  ⟨"休闲船舶", "在日照海域内载员十二人以下从事海上观光娱乐、休闲渔业、运动体验等休闲活动", "船舶", none⟩
theorem rule_7d936bc43c44_47 (e : Evidence) :
    positive (review check_7d936bc43c44_47 e) ↔ confirmed check_7d936bc43c44_47 e :=
  positive_iff check_7d936bc43c44_47 e
example : tests check_7d936bc43c44_47 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
