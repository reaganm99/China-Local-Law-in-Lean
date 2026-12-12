import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文节选
第六条（节选）　其他负有安全生产监督管理职责的部门，依照有关法律、法规的规定，在各自的职责范围内对有关的安全生产工作实施监督管理。
两类引用要求核对
-/
def check_6bddf5aebdfd_6 : Rule :=
  ⟨"其他负有安全生产监督管理职责的部门，", "依照有关法律、法规的规定", .laws, (some .regulations), "在各自的职责范围内对有关的安全生产工作实施监督管理"⟩
theorem rule_6bddf5aebdfd_6 (e : Evidence) :
    review check_6bddf5aebdfd_6 e = .conforms ↔ aligned check_6bddf5aebdfd_6 e :=
  aligned_iff check_6bddf5aebdfd_6 e
example : tests check_6bddf5aebdfd_6 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文节选
第二十条（节选）　蔚县历史文化名城的布局、环境、历史风貌等，因保护不力遭到严重破坏的，按照国家和本省有关规定采取补救措施进行整改。
两类引用要求核对
-/
def check_87f7cfd59687_20 : Rule :=
  ⟨"蔚县历史文化名城的布局、环境、历史风貌等，因保护不力遭到严重破坏的，", "按照国家和本省有关规定", .national, (some .provincial), "采取补救措施进行整改"⟩
theorem rule_87f7cfd59687_20 (e : Evidence) :
    review check_87f7cfd59687_20 e = .conforms ↔ aligned check_87f7cfd59687_20 e :=
  aligned_iff check_87f7cfd59687_20 e
example : tests check_87f7cfd59687_20 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
