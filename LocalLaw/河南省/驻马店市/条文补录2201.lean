import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第十四条（节选）　公共消防用水设施的维护由城市公共供水企业负责，
办理管理主体
-/
def check_065526bfbc6a_14 : Rule := ⟨"公共消防用水设施的维护", "城市公共供水企业", .administer, "负责", false, false⟩
theorem rule_065526bfbc6a_14 (e : Evidence) :
    review check_065526bfbc6a_14 e = .missing ↔ gap check_065526bfbc6a_14 e :=
  gap_iff check_065526bfbc6a_14 e
example : tests check_065526bfbc6a_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第三十七条（节选）　城市公共消火栓只限于扑救火灾、消防演练时使用，所需水费由同级财政承担。
办理管理主体
-/
def check_065526bfbc6a_37 : Rule := ⟨"城市公共消火栓只限于扑救火灾、消防演练时使用，所需水费", "同级财政", .administer, "承担", false, false⟩
theorem rule_065526bfbc6a_37 (e : Evidence) :
    review check_065526bfbc6a_37 e = .missing ↔ gap check_065526bfbc6a_37 e :=
  gap_iff check_065526bfbc6a_37 e
example : tests check_065526bfbc6a_37 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第四十四条（节选）　二次供水设施的管理、维护和收费办法，由市、县人民政府制定。
制定编制主体
-/
def check_065526bfbc6a_44 : Rule := ⟨"二次供水设施的管理、维护和收费办法，", "市、县人民政府", .prepare, "制定", false, false⟩
theorem rule_065526bfbc6a_44 (e : Evidence) :
    review check_065526bfbc6a_44 e = .missing ↔ gap check_065526bfbc6a_44 e :=
  gap_iff check_065526bfbc6a_44 e
example : tests check_065526bfbc6a_44 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第十条（节选）　实行物业管理的区域，由物业服务企业负责；
办理管理主体
-/
def check_6e0584873b33_10 : Rule := ⟨"实行物业管理的区域，", "物业服务企业", .administer, "负责", false, false⟩
theorem rule_6e0584873b33_10 (e : Evidence) :
    review check_6e0584873b33_10 e = .missing ↔ gap check_6e0584873b33_10 e :=
  gap_iff check_6e0584873b33_10 e
example : tests check_6e0584873b33_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第二十九条（节选）　城市居民和单位产生的生活垃圾，由环境卫生专业服务单位统一组织收集、运输和处置，
组织实施主体
-/
def check_6e0584873b33_29 : Rule := ⟨"城市居民和单位产生的生活垃圾，", "环境卫生专业服务单位", .organize, "统一组织收集、运输和处置", false, false⟩
theorem rule_6e0584873b33_29 (e : Evidence) :
    review check_6e0584873b33_29 e = .missing ↔ gap check_6e0584873b33_29 e :=
  gap_iff check_6e0584873b33_29 e
example : tests check_6e0584873b33_29 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《驻马店市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080744f230f8e
原文节选
第十条（节选）　对山体保护工作有显著成绩的单位和个人，由市、相关县（区）人民政府给予奖励。
办理管理主体
-/
def check_5feb71f4ca71_10 : Rule := ⟨"对山体保护工作有显著成绩的单位和个人，", "市、相关县（区）人民政府", .administer, "给予奖励", false, false⟩
theorem rule_5feb71f4ca71_10 (e : Evidence) :
    review check_5feb71f4ca71_10 e = .missing ↔ gap check_5feb71f4ca71_10 e :=
  gap_iff check_5feb71f4ca71_10 e
example : tests check_5feb71f4ca71_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《驻马店市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080744f230f8e
原文节选
第二十七条（节选）　山体修复治理工程验收合格的，由山体权属单位负责管理和维护；
办理管理主体
-/
def check_5feb71f4ca71_27 : Rule := ⟨"山体修复治理工程验收合格的，", "山体权属单位", .administer, "负责管理和维护", false, false⟩
theorem rule_5feb71f4ca71_27 (e : Evidence) :
    review check_5feb71f4ca71_27 e = .missing ↔ gap check_5feb71f4ca71_27 e :=
  gap_iff check_5feb71f4ca71_27 e
example : tests check_5feb71f4ca71_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
