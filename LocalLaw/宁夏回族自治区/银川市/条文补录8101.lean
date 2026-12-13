import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文节选
第二十一条（节选）　养犬人应当为其准养犬只提供必要的饮食条件、活动空间和生活环境。
为字限定与同案行为核对
-/
def check_16373920787c_21 : Rule :=
  ⟨"养犬人", false, .forParty, "其准养犬只", "提供", "必要的饮食条件、活动空间和生活环境"⟩
theorem rule_16373920787c_21 (e : Evidence) :
    review check_16373920787c_21 e = .matched ↔ confirmed check_16373920787c_21 e :=
  matched_iff check_16373920787c_21 e
example : tests check_16373920787c_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《银川市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885c91b3d89
原文节选
第六条（节选）　人力资源和社会保障主管部门应当将处理结果告知提请部门。
将字限定与同案行为核对
-/
def check_c4e0bfa237bb_6 : Rule :=
  ⟨"人力资源和社会保障主管部门", false, .object, "处理结果", "告知", "提请部门"⟩
theorem rule_c4e0bfa237bb_6 (e : Evidence) :
    review check_c4e0bfa237bb_6 e = .matched ↔ confirmed check_c4e0bfa237bb_6 e :=
  matched_iff check_c4e0bfa237bb_6 e
example : tests check_c4e0bfa237bb_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《银川市牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820fa2d62a4
原文节选
第九条（节选）　设置牌匾标识应当向所在地城市管理部门提出申请，
向字限定与同案行为核对
-/
def check_246ce45bf2fa_9 : Rule :=
  ⟨"设置牌匾标识", false, .toward, "所在地城市管理部门", "提出", "申请"⟩
theorem rule_246ce45bf2fa_9 (e : Evidence) :
    review check_246ce45bf2fa_9 e = .matched ↔ confirmed check_246ce45bf2fa_9 e :=
  matched_iff check_246ce45bf2fa_9 e
example : tests check_246ce45bf2fa_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
