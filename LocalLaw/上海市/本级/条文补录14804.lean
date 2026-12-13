import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《上海市社区公共文化服务规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f789cc3811
原文节选
第十九条（节选）　社区公共文化设施内按照国家规定设置的基本公共文化服务项目，应当免费向公众开放。
单类引用要求核对
-/
def check_4634fbdddd88_19 : Rule :=
  ⟨"社区公共文化设施内", "按照国家规定", .national, none, "设置的基本公共文化服务项目，应当免费向公众开放"⟩
theorem rule_4634fbdddd88_19 (e : Evidence) :
    review check_4634fbdddd88_19 e = .conforms ↔ aligned check_4634fbdddd88_19 e :=
  aligned_iff check_4634fbdddd88_19 e
example : tests check_4634fbdddd88_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第四十三条（节选）　按照国家有关规定必须办理污染责任保险或者取得相应的财务担保的船舶，应当持有相应的证明文件。
单类引用要求核对
-/
def check_9a97b3fe4cc8_43 : Rule :=
  ⟨"", "按照国家有关规定", .national, none, "必须办理污染责任保险或者取得相应的财务担保的船舶，应当持有相应的证明文件"⟩
theorem rule_9a97b3fe4cc8_43 (e : Evidence) :
    review check_9a97b3fe4cc8_43 e = .conforms ↔ aligned check_9a97b3fe4cc8_43 e :=
  aligned_iff check_9a97b3fe4cc8_43 e
example : tests check_9a97b3fe4cc8_43 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
