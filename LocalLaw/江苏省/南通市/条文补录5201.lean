import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第四十九条（节选）　经营高空、高速、水上、潜水、探险等高风险旅游项目，应当按照国家有关规定取得经营许可，配备专业救援人员和设施，提供符合国家强制性安全标准的产品和服务。
单类引用要求核对
-/
def check_b5ae21e98051_49 : Rule :=
  ⟨"经营高空、高速、水上、潜水、探险等高风险旅游项目，应当", "按照国家有关规定", .national, none, "取得经营许可，配备专业救援人员和设施，提供符合国家强制性安全标准的产品和服务"⟩
theorem rule_b5ae21e98051_49 (e : Evidence) :
    review check_b5ae21e98051_49 e = .conforms ↔ aligned check_b5ae21e98051_49 e :=
  aligned_iff check_b5ae21e98051_49 e
example : tests check_b5ae21e98051_49 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南通市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926
原文节选
第八条（节选）　市管湖泊、水库管理范围，依照有关法律、法规规定执行。
两类引用要求核对
-/
def check_39f3af7ad3ce_8 : Rule :=
  ⟨"市管湖泊、水库管理范围，", "依照有关法律、法规规定", .laws, (some .regulations), "执行"⟩
theorem rule_39f3af7ad3ce_8 (e : Evidence) :
    review check_39f3af7ad3ce_8 e = .conforms ↔ aligned check_39f3af7ad3ce_8 e :=
  aligned_iff check_39f3af7ad3ce_8 e
example : tests check_39f3af7ad3ce_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文节选
第十四条（节选）　在风景区内从事建设活动，应当经风景区管理机构审核后，依照有关法律、法规的规定办理审批手续。
两类引用要求核对
-/
def check_a3db6795d574_14 : Rule :=
  ⟨"在风景区内从事建设活动，应当经风景区管理机构审核后，", "依照有关法律、法规的规定", .laws, (some .regulations), "办理审批手续"⟩
theorem rule_a3db6795d574_14 (e : Evidence) :
    review check_a3db6795d574_14 e = .conforms ↔ aligned check_a3db6795d574_14 e :=
  aligned_iff check_a3db6795d574_14 e
example : tests check_a3db6795d574_14 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第二十条（节选）　轨道交通工程验收、不载客试运行、初期运营、正式运营按照国家和省有关规定执行。
两类引用要求核对
-/
def check_512384e65fdf_20 : Rule :=
  ⟨"轨道交通工程验收、不载客试运行、初期运营、正式运营", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_512384e65fdf_20 (e : Evidence) :
    review check_512384e65fdf_20 e = .conforms ↔ aligned check_512384e65fdf_20 e :=
  aligned_iff check_512384e65fdf_20 e
example : tests check_512384e65fdf_20 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
