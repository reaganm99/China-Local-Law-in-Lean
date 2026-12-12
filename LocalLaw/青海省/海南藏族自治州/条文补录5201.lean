import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《海南藏族自治州快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd5286c16ea
原文节选
第十四条（节选）　经营快递业务的企业应当按照国家有关规定为从业人员提供劳动防护用品，改善作业环境，加强对从业人员职业操守、服务规范、作业规范、安全生产和应急处置等方面的教育和培训。
单类引用要求核对
-/
def check_8bb3989fbee3_14 : Rule :=
  ⟨"经营快递业务的企业应当", "按照国家有关规定", .national, none, "为从业人员提供劳动防护用品，改善作业环境，加强对从业人员职业操守、服务规范、作业规范、安全生产和应急处置等方面的教育和培训"⟩
theorem rule_8bb3989fbee3_14 (e : Evidence) :
    review check_8bb3989fbee3_14 e = .conforms ↔ aligned check_8bb3989fbee3_14 e :=
  aligned_iff check_8bb3989fbee3_14 e
example : tests check_8bb3989fbee3_14 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
