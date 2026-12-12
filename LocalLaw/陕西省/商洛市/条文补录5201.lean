import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文节选
第二十五条（节选）　市、县（区）人民政府按照国家有关规定负责建立农村居民饮水安全工程维修养护基金，专户存储，统一用于县域内工程日常维护和更新改造。
单类引用要求核对
-/
def check_fa45f9e20bd7_25 : Rule :=
  ⟨"市、县（区）人民政府", "按照国家有关规定", .national, none, "负责建立农村居民饮水安全工程维修养护基金，专户存储，统一用于县域内工程日常维护和更新改造"⟩
theorem rule_fa45f9e20bd7_25 (e : Evidence) :
    review check_fa45f9e20bd7_25 e = .conforms ↔ aligned check_fa45f9e20bd7_25 e :=
  aligned_iff check_fa45f9e20bd7_25 e
example : tests check_fa45f9e20bd7_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《商洛市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada49ad7fcf
原文节选
第二条（节选）　农业生产排水、工业废水处理及河道防洪管理，依照有关法律、法规规定执行。
两类引用要求核对
-/
def check_25738959af5e_2 : Rule :=
  ⟨"农业生产排水、工业废水处理及河道防洪管理，", "依照有关法律、法规规定", .laws, (some .regulations), "执行"⟩
theorem rule_25738959af5e_2 (e : Evidence) :
    review check_25738959af5e_2 e = .conforms ↔ aligned check_25738959af5e_2 e :=
  aligned_iff check_25738959af5e_2 e
example : tests check_25738959af5e_2 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
