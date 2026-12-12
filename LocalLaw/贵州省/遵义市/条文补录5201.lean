import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《遵义市农村公路管理养护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199099586962ce0
原文节选
第二十八条（节选）　农村公路日常养护资金、养护工程资金的标准和筹集比例，按照国家、省的有关规定执行。
两类引用要求核对
-/
def check_be816bd445be_28 : Rule :=
  ⟨"农村公路日常养护资金、养护工程资金的标准和筹集比例，", "按照国家、省的有关规定", .national, (some .provincial), "执行"⟩
theorem rule_be816bd445be_28 (e : Evidence) :
    review check_be816bd445be_28 e = .conforms ↔ aligned check_be816bd445be_28 e :=
  aligned_iff check_be816bd445be_28 e
example : tests check_be816bd445be_28 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《遵义市海龙屯保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101636310fa742e12
原文节选
第二十一条（节选）　海龙屯馆藏文物和单体文物的修复、复制、拓印，应当按照国家有关规定经批准后，由具有相应资质的单位在海龙屯管理机构的监督下进行。
单类引用要求核对
-/
def check_8fba0bbacc4f_21 : Rule :=
  ⟨"海龙屯馆藏文物和单体文物的修复、复制、拓印，应当", "按照国家有关规定", .national, none, "经批准后，由具有相应资质的单位在海龙屯管理机构的监督下进行"⟩
theorem rule_8fba0bbacc4f_21 (e : Evidence) :
    review check_8fba0bbacc4f_21 e = .conforms ↔ aligned check_8fba0bbacc4f_21 e :=
  aligned_iff check_8fba0bbacc4f_21 e
example : tests check_8fba0bbacc4f_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《遵义市海龙屯保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101636310fa742e12
原文节选
第三十四条（节选）　因宣传、保护、管理等确需举办的，举办者应当制定活动方案，落实安全措施，按照国家有关规定经批准后开展。
单类引用要求核对
-/
def check_8fba0bbacc4f_34 : Rule :=
  ⟨"因宣传、保护、管理等确需举办的，举办者应当制定活动方案，落实安全措施，", "按照国家有关规定", .national, none, "经批准后开展"⟩
theorem rule_8fba0bbacc4f_34 (e : Evidence) :
    review check_8fba0bbacc4f_34 e = .conforms ↔ aligned check_8fba0bbacc4f_34 e :=
  aligned_iff check_8fba0bbacc4f_34 e
example : tests check_8fba0bbacc4f_34 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《遵义市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65
原文节选
第八条（节选）　县级以上人民政府对违法建设治理工作中成绩显著的单位或者个人，按照国家和省的有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_a47651b214d0_8 : Rule :=
  ⟨"县级以上人民政府对违法建设治理工作中成绩显著的单位或者个人，", "按照国家和省的有关规定", .national, (some .provincial), "给予表彰和奖励"⟩
theorem rule_a47651b214d0_8 (e : Evidence) :
    review check_a47651b214d0_8 e = .conforms ↔ aligned check_a47651b214d0_8 e :=
  aligned_iff check_a47651b214d0_8 e
example : tests check_a47651b214d0_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
