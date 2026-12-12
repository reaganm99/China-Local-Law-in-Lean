import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第十三条（节选）　在市人民代表大会常务委员会每届任期的最后一年，由主任会议提出下一届立法规划建议草案，
制定编制主体
-/
def check_d7aad9c26b2b_13 : Rule := ⟨"在市人民代表大会常务委员会每届任期的最后一年，", "主任会议", .prepare, "提出下一届立法规划建议草案", false, false⟩
theorem rule_d7aad9c26b2b_13 (e : Evidence) :
    review check_d7aad9c26b2b_13 e = .missing ↔ gap check_d7aad9c26b2b_13 e :=
  gap_iff check_d7aad9c26b2b_13 e
example : tests check_d7aad9c26b2b_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第七十四条（节选）　对同一事项的新的一般规定与旧的特别规定不一致，不能确定如何适用时，由市人民代表大会常务委员会裁决。
决定审批主体
-/
def check_d7aad9c26b2b_74 : Rule := ⟨"对同一事项的新的一般规定与旧的特别规定不一致，不能确定如何适用时，", "市人民代表大会常务委员会", .decide, "裁决", false, false⟩
theorem rule_d7aad9c26b2b_74 (e : Evidence) :
    review check_d7aad9c26b2b_74 e = .missing ↔ gap check_d7aad9c26b2b_74 e :=
  gap_iff check_d7aad9c26b2b_74 e
example : tests check_d7aad9c26b2b_74 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《阜新市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d850eb9411b3
原文节选
第七条（节选）　城市市容和环境卫生工作实行责任区制度，具体办法由市人民政府制定。
制定编制主体
-/
def check_7e4537d1923e_7 : Rule := ⟨"城市市容和环境卫生工作实行责任区制度，具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_7e4537d1923e_7 (e : Evidence) :
    review check_7e4537d1923e_7 e = .missing ↔ gap check_7e4537d1923e_7 e :=
  gap_iff check_7e4537d1923e_7 e
example : tests check_7e4537d1923e_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《阜新市温泉水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016883460a621927
原文节选
第七条（节选）　在东梁温泉城区域外开发利用温泉水资源的，由市人民政府批准。
决定审批主体
-/
def check_690f2cf3bbcb_7 : Rule := ⟨"在东梁温泉城区域外开发利用温泉水资源的，", "市人民政府", .decide, "批准", false, false⟩
theorem rule_690f2cf3bbcb_7 (e : Evidence) :
    review check_690f2cf3bbcb_7 e = .missing ↔ gap check_690f2cf3bbcb_7 e :=
  gap_iff check_690f2cf3bbcb_7 e
example : tests check_690f2cf3bbcb_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《阜新市细河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
原文节选
第二条（节选）　细河流域具体范围由市人民政府组织划定并向社会公布。
组织实施主体
-/
def check_99b2301e1739_2 : Rule := ⟨"细河流域具体范围", "市人民政府", .organize, "组织划定并向社会公布", false, false⟩
theorem rule_99b2301e1739_2 (e : Evidence) :
    review check_99b2301e1739_2 e = .missing ↔ gap check_99b2301e1739_2 e :=
  gap_iff check_99b2301e1739_2 e
example : tests check_99b2301e1739_2 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
