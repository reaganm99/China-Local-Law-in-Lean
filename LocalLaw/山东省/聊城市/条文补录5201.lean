import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第十一条（节选）　国家和省历史文化名城、名镇、名村以及历史文化街区、传统村落、历史建筑的申报与确定程序，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_3fcc33cad437_11 : Rule :=
  ⟨"国家和省历史文化名城、名镇、名村以及历史文化街区、传统村落、历史建筑的申报与确定程序，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_3fcc33cad437_11 (e : Evidence) :
    review check_3fcc33cad437_11 e = .conforms ↔ aligned check_3fcc33cad437_11 e :=
  aligned_iff check_3fcc33cad437_11 e
example : tests check_3fcc33cad437_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《聊城市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11d45ad71a1
原文节选
第八条（节选）　需要对非居民用水单位实行计划用水管理的用水规模，由市人民政府根据国家和省有关规定，结合本市节约用水工作需要合理确定。
两类引用要求核对
-/
def check_6f6df8c23dc0_8 : Rule :=
  ⟨"需要对非居民用水单位实行计划用水管理的用水规模，由市人民政府", "根据国家和省有关规定", .national, (some .provincial), "结合本市节约用水工作需要合理确定"⟩
theorem rule_6f6df8c23dc0_8 (e : Evidence) :
    review check_6f6df8c23dc0_8 e = .conforms ↔ aligned check_6f6df8c23dc0_8 e :=
  aligned_iff check_6f6df8c23dc0_8 e
example : tests check_6f6df8c23dc0_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
