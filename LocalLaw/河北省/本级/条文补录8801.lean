import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第四十六条（节选）　候选人的提名人或者推荐者应当向会议如实介绍候选人的基本情况，并对代表提出的问题作必要的说明。
明示并列义务同案核对
-/
def check_e331197abdc3_46 : Rule :=
  ⟨"候选人的提名人或者推荐者应当", "向会议如实介绍候选人的基本情况", "对代表提出的问题作必要的说明"⟩
theorem rule_e331197abdc3_46 (e : Evidence) :
    review check_e331197abdc3_46 e = .both ↔ e.scope = .yes ∧ e.record check_e331197abdc3_46.first = .yes ∧
    e.record check_e331197abdc3_46.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_e331197abdc3_46 e
example : tests check_e331197abdc3_46 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第十九条（节选）　行政审批部门、承担行政审批的行业主管部门应当在法定的办理时限内进一步压减时间,并向社会公开。
明示并列义务同案核对
-/
def check_cf896130120c_19 : Rule :=
  ⟨"行政审批部门、承担行政审批的行业主管部门应当", "在法定的办理时限内进一步压减时间,", "向社会公开"⟩
theorem rule_cf896130120c_19 (e : Evidence) :
    review check_cf896130120c_19 e = .both ↔ e.scope = .yes ∧ e.record check_cf896130120c_19.first = .yes ∧
    e.record check_cf896130120c_19.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_cf896130120c_19 e
example : tests check_cf896130120c_19 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第二十五条（节选）　施工单位应当按照民用建筑节能标准和审查合格的施工图设计文件的要求进行施工，并对进入施工现场的墙体材料、保温材料、门窗、采暖制冷系统和照明设备进行查验，
明示并列义务同案核对
-/
def check_b8f215997880_25 : Rule :=
  ⟨"施工单位应当", "按照民用建筑节能标准和审查合格的施工图设计文件的要求进行施工", "对进入施工现场的墙体材料、保温材料、门窗、采暖制冷系统和照明设备进行查验"⟩
theorem rule_b8f215997880_25 (e : Evidence) :
    review check_b8f215997880_25 e = .both ↔ e.scope = .yes ∧ e.record check_b8f215997880_25.first = .yes ∧
    e.record check_b8f215997880_25.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_b8f215997880_25 e
example : tests check_b8f215997880_25 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文节选
第十六条（节选）　港口经营人应当配备与其开展业务相适应的船舶污染物接收设备设施，并加强接收设备设施与城市公共转运、处置设施的衔接，
明示并列义务同案核对
-/
def check_abfd3a490c9c_16 : Rule :=
  ⟨"港口经营人应当", "配备与其开展业务相适应的船舶污染物接收设备设施", "加强接收设备设施与城市公共转运、处置设施的衔接"⟩
theorem rule_abfd3a490c9c_16 (e : Evidence) :
    review check_abfd3a490c9c_16 e = .both ↔ e.scope = .yes ∧ e.record check_abfd3a490c9c_16.first = .yes ∧
    e.record check_abfd3a490c9c_16.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_abfd3a490c9c_16 e
example : tests check_abfd3a490c9c_16 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
