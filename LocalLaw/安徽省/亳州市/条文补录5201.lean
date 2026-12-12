import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文节选
第八条（节选）　对在历史文化名城保护工作中做出突出成绩的单位和个人，市、区人民政府按照国家和省有关规定予以表扬和奖励。
两类引用要求核对
-/
def check_58af7047817d_8 : Rule :=
  ⟨"对在历史文化名城保护工作中做出突出成绩的单位和个人，市、区人民政府", "按照国家和省有关规定", .national, (some .provincial), "予以表扬和奖励"⟩
theorem rule_58af7047817d_8 (e : Evidence) :
    review check_58af7047817d_8 e = .conforms ↔ aligned check_58af7047817d_8 e :=
  aligned_iff check_58af7047817d_8 e
example : tests check_58af7047817d_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《亳州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08508259d3791
原文节选
第八条（节选）　省级以上重要湿地的占用管控，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_3268dfc660fc_8 : Rule :=
  ⟨"省级以上重要湿地的占用管控，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_3268dfc660fc_8 (e : Evidence) :
    review check_3268dfc660fc_8 e = .conforms ↔ aligned check_3268dfc660fc_8 e :=
  aligned_iff check_3268dfc660fc_8 e
example : tests check_3268dfc660fc_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《亳州市餐饮业油烟污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81f461867d4
原文节选
第一条（节选）　为了加强餐饮业油烟污染防治，改善大气环境质量，保障公众健康，根据有关法律、行政法规规定，结合本市实际，制定本规定。
两类引用要求核对
-/
def check_4f72969ad21d_1 : Rule :=
  ⟨"为了加强餐饮业油烟污染防治，改善大气环境质量，保障公众健康，", "根据有关法律、行政法规规定", .laws, (some .administrative), "结合本市实际，制定本规定"⟩
theorem rule_4f72969ad21d_1 (e : Evidence) :
    review check_4f72969ad21d_1 e = .conforms ↔ aligned check_4f72969ad21d_1 e :=
  aligned_iff check_4f72969ad21d_1 e
example : tests check_4f72969ad21d_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
