import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第五十八条（节选）　物业服务企业、业主委员会有权依照法律、法规以及临时管理规约、管理规约，要求行为人停止侵害、消除危险、排除妨害、恢复原状、赔偿损失；
前件合读与行使权利
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fce4f4cb8ec2_58 : Rule :=
  ⟨"物业服务企业、业主委员会", "物业服务企业、业主委员会", "", "依照法律、法规以及临时管理规约、管理规约，要求行为人停止侵害、消除危险、排除妨害、恢复原状、赔偿损失", .right⟩
theorem rule_fce4f4cb8ec2_58 (e : Evidence) :
    review check_fce4f4cb8ec2_58 e = outcome check_fce4f4cb8ec2_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_fce4f4cb8ec2_58.context = .yes ∧ e.party check_fce4f4cb8ec2_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fce4f4cb8ec2_58.action = .yes ∧ qualification check_fce4f4cb8ec2_58 e = .yes :=
  review_iff check_fce4f4cb8ec2_58 e
example : tests check_fce4f4cb8ec2_58 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第七十一条（节选）　市人民政府在遵循方便快捷、公开透明的原则下，可以根据实际情况进一步细化应急维修资金使用办法。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fce4f4cb8ec2_71 : Rule :=
  ⟨"市人民政府在遵循方便快捷、公开透明的原则下，", "本分句依上下文确定的适用主体", "", "根据实际情况进一步细化应急维修资金使用办法", .choice⟩
theorem rule_fce4f4cb8ec2_71 (e : Evidence) :
    review check_fce4f4cb8ec2_71 e = outcome check_fce4f4cb8ec2_71.mode true ↔ e.sameEvent = true ∧
    e.applies check_fce4f4cb8ec2_71.context = .yes ∧ e.party check_fce4f4cb8ec2_71.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fce4f4cb8ec2_71.action = .yes ∧ qualification check_fce4f4cb8ec2_71 e = .yes :=
  review_iff check_fce4f4cb8ec2_71 e
example : tests check_fce4f4cb8ec2_71 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第七十二条（节选）　物业服务区域内，镇人民政府或者街道办事处可以召开由公安派出所、居民委员会、业主和物业服务企业等方面的代表参加的物业管理联席会议，协调解决物业管理中遇到的问题。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fce4f4cb8ec2_72 : Rule :=
  ⟨"物业服务区域内", "镇人民政府或者街道办事处", "", "召开由公安派出所、居民委员会、业主和物业服务企业等方面的代表参加的物业管理联席会议，协调解决物业管理中遇到的问题", .choice⟩
theorem rule_fce4f4cb8ec2_72 (e : Evidence) :
    review check_fce4f4cb8ec2_72 e = outcome check_fce4f4cb8ec2_72.mode true ↔ e.sameEvent = true ∧
    e.applies check_fce4f4cb8ec2_72.context = .yes ∧ e.party check_fce4f4cb8ec2_72.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fce4f4cb8ec2_72.action = .yes ∧ qualification check_fce4f4cb8ec2_72 e = .yes :=
  review_iff check_fce4f4cb8ec2_72 e
example : tests check_fce4f4cb8ec2_72 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第四十六条（节选）　向大气排放恶臭气体的企业事业单位和其他生产经营者应当科学选址，设置合理的防护距离，并安装净化装置或者采取其他措施，达标排放，防止污染环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b5e6b62656eb_46 : Rule :=
  ⟨"向大气排放恶臭气体的企业事业单位和其他生产经营者", "向大气排放恶臭气体的企业事业单位和其他生产经营者", "", "科学选址，设置合理的防护距离，并安装净化装置或者采取其他措施，达标排放，防止污染环境", .duty⟩
theorem rule_b5e6b62656eb_46 (e : Evidence) :
    review check_b5e6b62656eb_46 e = outcome check_b5e6b62656eb_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5e6b62656eb_46.context = .yes ∧ e.party check_b5e6b62656eb_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5e6b62656eb_46.action = .yes ∧ qualification check_b5e6b62656eb_46 e = .yes :=
  review_iff check_b5e6b62656eb_46 e
example : tests check_b5e6b62656eb_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《商洛市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ab670144ffc
原文节选
第四条（节选）　非物质文化遗产保护应当坚持以社会主义核心价值观为引领，贯彻保护为主、抢救第一、合理利用、传承发展的工作方针，巩固党委领导、政府负责、部门协同、社会参与的工作格局，注重其真实性、整体性和传承性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3a9cfdb4771e_4 : Rule :=
  ⟨"非物质文化遗产保护", "非物质文化遗产保护", "", "坚持以社会主义核心价值观为引领，贯彻保护为主、抢救第一、合理利用、传承发展的工作方针，巩固党委领导、政府负责、部门协同、社会参与的工作格局，注重其真实性、整体性和传承性", .duty⟩
theorem rule_3a9cfdb4771e_4 (e : Evidence) :
    review check_3a9cfdb4771e_4 e = outcome check_3a9cfdb4771e_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a9cfdb4771e_4.context = .yes ∧ e.party check_3a9cfdb4771e_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a9cfdb4771e_4.action = .yes ∧ qualification check_3a9cfdb4771e_4 e = .yes :=
  review_iff check_3a9cfdb4771e_4 e
example : tests check_3a9cfdb4771e_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
