import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《河北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ef20d70a18
原文节选
第三十二条（节选）　任何组织或者个人应当按照合法自愿、灵活多样的原则举办、参加全民健身活动，履行安全、有序、文明、诚信的组织、参加、观看义务。
并列主体的行为义务
-/
def check_0ddd2fef7141_32 : Rule :=
  ⟨"任何组织或者个人", [.organization, .individual], .duty, "按照合法自愿、灵活多样的原则举办、参加全民健身活动，履行安全、有序、文明、诚信的组织、参加、观看义务"⟩
theorem rule_0ddd2fef7141_32 (e : Evidence) :
    assess check_0ddd2fef7141_32 e = judge check_0ddd2fef7141_32.mode .yes ↔ e.applied check_0ddd2fef7141_32.context = .yes ∧
      (∃ c ∈ check_0ddd2fef7141_32.categories, e.identity c = .yes) ∧ e.observed check_0ddd2fef7141_32.action = .yes :=
  observed_iff check_0ddd2fef7141_32 e
example : tests check_0ddd2fef7141_32 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《河北省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb0541834ea7
原文节选
第六条（节选）　从事技术交易和技术交易服务活动的公民、法人或者其他组织应当依法向县级以上人民政府科学技术行政部门提供技术交易统计资料。
并列主体的行为义务
-/
def check_e3ca36c8df5f_6 : Rule :=
  ⟨"从事技术交易和技术交易服务活动的公民、法人或者其他组织", [.citizen, .legalPerson, .otherOrganization], .duty, "依法向县级以上人民政府科学技术行政部门提供技术交易统计资料"⟩
theorem rule_e3ca36c8df5f_6 (e : Evidence) :
    assess check_e3ca36c8df5f_6 e = judge check_e3ca36c8df5f_6.mode .yes ↔ e.applied check_e3ca36c8df5f_6.context = .yes ∧
      (∃ c ∈ check_e3ca36c8df5f_6.categories, e.identity c = .yes) ∧ e.observed check_e3ca36c8df5f_6.action = .yes :=
  observed_iff check_e3ca36c8df5f_6 e
example : tests check_e3ca36c8df5f_6 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

end LocalLaw.Supplement
