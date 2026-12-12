import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文节选
第十一条（节选）　按照省有关规定，建立全省统一的网格体系。
单类引用要求核对
-/
def check_81363e7a7b78_11 : Rule :=
  ⟨"", "按照省有关规定", .provincial, none, "建立全省统一的网格体系"⟩
theorem rule_81363e7a7b78_11 (e : Evidence) :
    review check_81363e7a7b78_11 e = .conforms ↔ aligned check_81363e7a7b78_11 e :=
  aligned_iff check_81363e7a7b78_11 e
example : tests check_81363e7a7b78_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽源市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882825815b0fbe
原文节选
第二十条（节选）　逾期未补建的，依据有关法律法规规定处理。
两类引用要求核对
-/
def check_bb748823ec89_20 : Rule :=
  ⟨"逾期未补建的，", "依据有关法律法规规定", .laws, (some .regulations), "处理"⟩
theorem rule_bb748823ec89_20 (e : Evidence) :
    review check_bb748823ec89_20 e = .conforms ↔ aligned check_bb748823ec89_20 e :=
  aligned_iff check_bb748823ec89_20 e
example : tests check_bb748823ec89_20 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
原文节选
第三十一条（节选）　车站、影剧院、商场、公园、广场等公共场所的广告设施和公共交通工具的广告介质应当按照国家规定刊播公益广告。
单类引用要求核对
-/
def check_4bd7faafca9d_31 : Rule :=
  ⟨"车站、影剧院、商场、公园、广场等公共场所的广告设施和公共交通工具的广告介质应当", "按照国家规定", .national, none, "刊播公益广告"⟩
theorem rule_4bd7faafca9d_31 (e : Evidence) :
    review check_4bd7faafca9d_31 e = .conforms ↔ aligned check_4bd7faafca9d_31 e :=
  aligned_iff check_4bd7faafca9d_31 e
example : tests check_4bd7faafca9d_31 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文节选
第十一条（节选）　保护区、准保护区的水环境质量标准，按照国家规定执行。
单类引用要求核对
-/
def check_84ac870ae1df_11 : Rule :=
  ⟨"保护区、准保护区的水环境质量标准，", "按照国家规定", .national, none, "执行"⟩
theorem rule_84ac870ae1df_11 (e : Evidence) :
    review check_84ac870ae1df_11 e = .conforms ↔ aligned check_84ac870ae1df_11 e :=
  aligned_iff check_84ac870ae1df_11 e
example : tests check_84ac870ae1df_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
