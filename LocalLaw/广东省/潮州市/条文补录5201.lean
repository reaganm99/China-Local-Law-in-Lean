import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文节选
第十二条（节选）　在历史文化名城保护工作中做出突出贡献的单位和个人，由市、县（区）人民政府按照国家和省有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_c36883064121_12 : Rule :=
  ⟨"在历史文化名城保护工作中做出突出贡献的单位和个人，由市、县（区）人民政府", "按照国家和省有关规定", .national, (some .provincial), "给予表彰和奖励"⟩
theorem rule_c36883064121_12 (e : Evidence) :
    review check_c36883064121_12 e = .conforms ↔ aligned check_c36883064121_12 e :=
  aligned_iff check_c36883064121_12 e
example : tests check_c36883064121_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第三条（节选）　文明行为促进工作按照国家和省的规定纳入文明城市、文明村镇、文明单位、文明家庭、文明校园考评体系。
两类引用要求核对
-/
def check_16a035487d98_3 : Rule :=
  ⟨"文明行为促进工作", "按照国家和省的规定", .national, (some .provincial), "纳入文明城市、文明村镇、文明单位、文明家庭、文明校园考评体系"⟩
theorem rule_16a035487d98_3 (e : Evidence) :
    review check_16a035487d98_3 e = .conforms ↔ aligned check_16a035487d98_3 e :=
  aligned_iff check_16a035487d98_3 e
example : tests check_16a035487d98_3 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
