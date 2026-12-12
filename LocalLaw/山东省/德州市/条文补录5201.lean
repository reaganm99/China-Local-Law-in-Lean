import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第三十二条（节选）　保修期内的供热工程质量保修责任按照国家和省有关规定执行。
两类引用要求核对
-/
def check_43aa2e61ea56_32 : Rule :=
  ⟨"保修期内的供热工程质量保修责任", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_43aa2e61ea56_32 (e : Evidence) :
    review check_43aa2e61ea56_32 e = .conforms ↔ aligned check_43aa2e61ea56_32 e :=
  aligned_iff check_43aa2e61ea56_32 e
example : tests check_43aa2e61ea56_32 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第五十八条（节选）　养老服务组织按照国家和省有关规定享受税收优惠和行政事业性收费减免政策。
两类引用要求核对
-/
def check_ea2533851d58_58 : Rule :=
  ⟨"养老服务组织", "按照国家和省有关规定", .national, (some .provincial), "享受税收优惠和行政事业性收费减免政策"⟩
theorem rule_ea2533851d58_58 (e : Evidence) :
    review check_ea2533851d58_58 e = .conforms ↔ aligned check_ea2533851d58_58 e :=
  aligned_iff check_ea2533851d58_58 e
example : tests check_ea2533851d58_58 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
原文节选
第十五条（节选）　市、大运河沿线县（区）文化和旅游主管部门应当会同有关部门、河道管理机构，按照国家和省有关规定，建立大运河文化遗产所在地展示系统，在大运河沿线交通路口、具有典型特征点段周边和其他需要提示社会公众的地段设置标志说明碑、界桩、指示牌等标识，向公众提供真实、完整的大运河文化遗产信息。
两类引用要求核对
-/
def check_c277aa3a10cc_15 : Rule :=
  ⟨"市、大运河沿线县（区）文化和旅游主管部门应当会同有关部门、河道管理机构，", "按照国家和省有关规定", .national, (some .provincial), "建立大运河文化遗产所在地展示系统，在大运河沿线交通路口、具有典型特征点段周边和其他需要提示社会公众的地段设置标志说明碑、界桩、指示牌等标识，向公众提供真实、完整的大运河文化遗产信息"⟩
theorem rule_c277aa3a10cc_15 (e : Evidence) :
    review check_c277aa3a10cc_15 e = .conforms ↔ aligned check_c277aa3a10cc_15 e :=
  aligned_iff check_c277aa3a10cc_15 e
example : tests check_c277aa3a10cc_15 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《德州市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175787aafa0460d
原文节选
第九条（节选）　因重大节日和重要庆祝、庆典活动，确需举办焰火晚会或者其他大型焰火燃放活动的，按照国家有关规定执行。
单类引用要求核对
-/
def check_12ed4f91317e_9 : Rule :=
  ⟨"因重大节日和重要庆祝、庆典活动，确需举办焰火晚会或者其他大型焰火燃放活动的，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_12ed4f91317e_9 (e : Evidence) :
    review check_12ed4f91317e_9 e = .conforms ↔ aligned check_12ed4f91317e_9 e :=
  aligned_iff check_12ed4f91317e_9 e
example : tests check_12ed4f91317e_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
