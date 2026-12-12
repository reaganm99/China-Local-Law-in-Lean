import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第八条（节选）　常务委员会有关工作机构在常务委员会每届任期的最后一年提出下一届五年立法规划建议草案，由下一届常务委员会主任会议决定。
决定审批主体
-/
def check_0250b44c6cf1_8 : Rule := ⟨"常务委员会有关工作机构在常务委员会每届任期的最后一年提出下一届五年立法规划建议草案，", "下一届常务委员会主任会议", .decide, "决定", false, false⟩
theorem rule_0250b44c6cf1_8 (e : Evidence) :
    review check_0250b44c6cf1_8 e = .missing ↔ gap check_0250b44c6cf1_8 e :=
  gap_iff check_0250b44c6cf1_8 e
example : tests check_0250b44c6cf1_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文节选
第二十条（节选）　工程建设范围内的保留绿地，在建设期间由建设单位负责；
办理管理主体
-/
def check_3b4c1bf9b062_20 : Rule := ⟨"工程建设范围内的保留绿地，在建设期间", "建设单位", .administer, "负责", false, false⟩
theorem rule_3b4c1bf9b062_20 (e : Evidence) :
    review check_3b4c1bf9b062_20 e = .missing ↔ gap check_3b4c1bf9b062_20 e :=
  gap_iff check_3b4c1bf9b062_20 e
example : tests check_3b4c1bf9b062_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《乌兰察布市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0571670a846ec
原文节选
第二十条（节选）　无法确定管理责任人的，由旗县所在地镇人民政府、街道办事处负责。
办理管理主体
-/
def check_233a3a071395_20 : Rule := ⟨"无法确定管理责任人的，", "旗县所在地镇人民政府、街道办事处", .administer, "负责", false, false⟩
theorem rule_233a3a071395_20 (e : Evidence) :
    review check_233a3a071395_20 e = .missing ↔ gap check_233a3a071395_20 e :=
  gap_iff check_233a3a071395_20 e
example : tests check_233a3a071395_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
