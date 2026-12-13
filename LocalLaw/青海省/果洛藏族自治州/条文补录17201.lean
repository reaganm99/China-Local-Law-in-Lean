import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第三十三条（节选）　州、县人民政府应当加强对藏医药知识产权的保护和管理，依法保护藏医药的商业秘密、经方验方、诊疗技术以及未公开的科研成果，支持藏医药权利人申请藏医药注册集体商标、专利、地理标志。
明确要求的主语或事项与履行记录
-/
def check_ce04c12af57f_33 : Rule :=
  ⟨"州、县人民政府", .subject, "应当加强对藏医药知识产权的保护和管理，依法保护藏医药的商业秘密、经方验方、诊疗技术以及未公开的科研成果，支持藏医药权利人申请藏医药注册集体商标、专利、地理标志"⟩
theorem rule_ce04c12af57f_33 (e : Evidence) :
    review check_ce04c12af57f_33 e = .supports ↔ e.scope check_ce04c12af57f_33.lead = .yes ∧
      e.subject check_ce04c12af57f_33.lead = .yes ∧ frameMatches check_ce04c12af57f_33 e = .yes ∧ e.excepted = .no ∧
      found check_ce04c12af57f_33 e true = true ∧ found check_ce04c12af57f_33 e false = false :=
  support_iff check_ce04c12af57f_33 e
example : tests check_ce04c12af57f_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
