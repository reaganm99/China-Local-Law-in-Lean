import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《池州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b2db21e6987
原文节选
第二十七条（节选）　市和县、区人民政府应当与人民法院建立健全企业破产联动机制，
与字限定与同案行为核对
-/
def check_61756dabb70e_27 : Rule :=
  ⟨"市和县、区人民政府", false, .withParty, "人民法院", "建立", "健全企业破产联动机制"⟩
theorem rule_61756dabb70e_27 (e : Evidence) :
    review check_61756dabb70e_27 e = .matched ↔ confirmed check_61756dabb70e_27 e :=
  matched_iff check_61756dabb70e_27 e
example : tests check_61756dabb70e_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《池州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
原文节选
第三十二条（节选）　供水、供电等单位应当为取得农村宅基地批准书和乡村建设规划许可证的建房村民办理供电、供水等接入手续。
为字限定与同案行为核对
-/
def check_ae117bee136b_32 : Rule :=
  ⟨"供水、供电等单位", false, .forParty, "取得农村宅基地批准书和乡村建设规划许可证的建房村民", "办理", "供电、供水等接入手续"⟩
theorem rule_ae117bee136b_32 (e : Evidence) :
    review check_ae117bee136b_32 e = .matched ↔ confirmed check_ae117bee136b_32 e :=
  matched_iff check_ae117bee136b_32 e
example : tests check_ae117bee136b_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第十条（节选）　供水、供电、供气、邮政、通信、广播电视、公共交通和物业服务等单位，应当在各自经营服务范围内提供公共服务，
在字限定与同案行为核对
-/
def check_9ddf1a8e5ec8_10 : Rule :=
  ⟨"供水、供电、供气、邮政、通信、广播电视、公共交通和物业服务等单位，", false, .setting, "各自经营服务范围内", "提供", "公共服务"⟩
theorem rule_9ddf1a8e5ec8_10 (e : Evidence) :
    review check_9ddf1a8e5ec8_10 e = .matched ↔ confirmed check_9ddf1a8e5ec8_10 e :=
  matched_iff check_9ddf1a8e5ec8_10 e
example : tests check_9ddf1a8e5ec8_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《池州市海绵城市建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410b993d135a
原文节选
第二十七条（节选）　市和县、区人民政府应当将市政公用海绵城市建设项目运营和维护管理费用纳入本级财政年度预算。
将字限定与同案行为核对
-/
def check_6f9b970f7a58_27 : Rule :=
  ⟨"市和县、区人民政府", false, .object, "市政公用海绵城市建设项目运营和维护管理费用", "纳入", "本级财政年度预算"⟩
theorem rule_6f9b970f7a58_27 (e : Evidence) :
    review check_6f9b970f7a58_27 e = .matched ↔ confirmed check_6f9b970f7a58_27 e :=
  matched_iff check_6f9b970f7a58_27 e
example : tests check_6f9b970f7a58_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
