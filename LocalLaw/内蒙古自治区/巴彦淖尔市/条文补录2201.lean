import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第七条（节选）　常务委员会每届任期的最后一年由常务委员会主任会议提出下一届立法规划建议草案，
制定编制主体
-/
def check_d40e41838301_7 : Rule := ⟨"常务委员会每届任期的最后一年", "常务委员会主任会议", .prepare, "提出下一届立法规划建议草案", false, false⟩
theorem rule_d40e41838301_7 (e : Evidence) :
    review check_d40e41838301_7 e = .missing ↔ gap check_d40e41838301_7 e :=
  gap_iff check_d40e41838301_7 e
example : tests check_d40e41838301_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文节选
第九条（节选）　责任区域不明确的，由旗县区人民政府确定。
决定审批主体
-/
def check_08783636acd4_9 : Rule := ⟨"责任区域不明确的，", "旗县区人民政府", .decide, "确定", false, false⟩
theorem rule_08783636acd4_9 (e : Evidence) :
    review check_08783636acd4_9 e = .missing ↔ gap check_08783636acd4_9 e :=
  gap_iff check_08783636acd4_9 e
example : tests check_08783636acd4_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《巴彦淖尔市河套灌区水利工程保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187c05ff71c1ed9
原文节选
第二十六条（节选）　经有管辖权的水行政主管部门审查同意，在流经城区、乡镇、村庄的渠沟道段落修建的市政、交通运输、景观等工程，由建设单位承担建设、管理和安全维护职责。
办理管理主体
-/
def check_846b11b91c01_26 : Rule := ⟨"经有管辖权的水行政主管部门审查同意，在流经城区、乡镇、村庄的渠沟道段落修建的市政、交通运输、景观等工程，", "建设单位", .administer, "承担建设、管理和安全维护职责", false, false⟩
theorem rule_846b11b91c01_26 (e : Evidence) :
    review check_846b11b91c01_26 e = .missing ↔ gap check_846b11b91c01_26 e :=
  gap_iff check_846b11b91c01_26 e
example : tests check_846b11b91c01_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《巴彦淖尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc
原文节选
第九条（节选）　协商不成的，由用水地旗县区人民政府和供水地旗县区人民政府报市人民政府审定。
决定审批主体
-/
def check_53f7e8d3f7b3_9 : Rule := ⟨"协商不成的，", "用水地旗县区人民政府和供水地旗县区人民政府报市人民政府", .decide, "审定", false, false⟩
theorem rule_53f7e8d3f7b3_9 (e : Evidence) :
    review check_53f7e8d3f7b3_9 e = .missing ↔ gap check_53f7e8d3f7b3_9 e :=
  gap_iff check_53f7e8d3f7b3_9 e
example : tests check_53f7e8d3f7b3_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
