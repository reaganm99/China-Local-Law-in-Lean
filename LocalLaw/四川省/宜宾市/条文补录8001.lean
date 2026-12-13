import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第二条（节选）　有关法律法规对饮用水水源地、自然保护区等特殊区域另有规定的适用其规定。
另有规定援引核对
-/
def check_3e0cae0666fa_2 : Rule :=
  ⟨"", "有关法律法规对饮用水水源地、自然保护区等特殊区域另有规定", "的适用其规定", .law, [.regulation], true⟩
theorem rule_3e0cae0666fa_2 (e : Evidence) :
    review check_3e0cae0666fa_2 e = branch check_3e0cae0666fa_2 ↔ matched check_3e0cae0666fa_2 e :=
  branch_iff check_3e0cae0666fa_2 e
example : tests check_3e0cae0666fa_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文节选
第二十六条（节选）　地下管线工程建设单位应当在竣工验收合格后三个月内，向地下管线产权、管理单位办理移交手续，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_5791222809b9_26 : Rule :=
  ⟨"地下管线工程建设单位应当在竣工验收合格后三个月内，向地下管线产权、管理单位办理移交手续，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_5791222809b9_26 (e : Evidence) :
    review check_5791222809b9_26 e = branch check_5791222809b9_26 ↔ matched check_5791222809b9_26 e :=
  branch_iff check_5791222809b9_26 e
example : tests check_5791222809b9_26 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《宜宾市茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c02716347e95
原文节选
第二条（节选）　法律、法规对茶文化保护中涉及的文物、非物质文化遗产代表性项目及其代表性传承人、历史建筑、古树名木等另有规定的，从其规定。
另有规定援引核对
-/
def check_e092c89d0bea_2 : Rule :=
  ⟨"", "法律、法规对茶文化保护中涉及的文物、非物质文化遗产代表性项目及其代表性传承人、历史建筑、古树名木等另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_e092c89d0bea_2 (e : Evidence) :
    review check_e092c89d0bea_2 e = branch check_e092c89d0bea_2 ↔ matched check_e092c89d0bea_2 e :=
  branch_iff check_e092c89d0bea_2 e
example : tests check_e092c89d0bea_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
