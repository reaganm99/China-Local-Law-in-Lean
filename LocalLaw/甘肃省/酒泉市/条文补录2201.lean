import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第五十四条（节选）　常务委员会工作机构研究拟订地方性法规解释草案，由常务委员会主任会议决定提请常务委员会会议审议。
决定审批主体
-/
def check_c3732a083d8c_54 : Rule := ⟨"常务委员会工作机构研究拟订地方性法规解释草案，", "常务委员会主任会议", .decide, "决定提请常务委员会会议审议", false, false⟩
theorem rule_c3732a083d8c_54 (e : Evidence) :
    review check_c3732a083d8c_54 e = .missing ↔ gap check_c3732a083d8c_54 e :=
  gap_iff check_c3732a083d8c_54 e
example : tests check_c3732a083d8c_54 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《酒泉市农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a47a05da8779a
原文节选
第二十条（节选）　林地上的农田防护林采伐由市、县（市、区）林业和草原主管部门依法办理采伐许可证。
办理管理主体
-/
def check_e13c6e9a5fe4_20 : Rule := ⟨"林地上的农田防护林采伐", "市、县（市、区）林业和草原主管部门", .administer, "办理采伐许可证", true, false⟩
theorem rule_e13c6e9a5fe4_20 (e : Evidence) :
    review check_e13c6e9a5fe4_20 e = .missing ↔ gap check_e13c6e9a5fe4_20 e :=
  gap_iff check_e13c6e9a5fe4_20 e
example : tests check_e13c6e9a5fe4_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文节选
第十六条（节选）　新建、扩建、改建工程建设项目和开发住宅区项目按照规划要求建设附属绿地的，由建设单位负责建设，
办理管理主体
-/
def check_bd3a2edd12a5_16 : Rule := ⟨"新建、扩建、改建工程建设项目和开发住宅区项目按照规划要求建设附属绿地的，", "建设单位", .administer, "负责建设", false, false⟩
theorem rule_bd3a2edd12a5_16 (e : Evidence) :
    review check_bd3a2edd12a5_16 e = .missing ↔ gap check_bd3a2edd12a5_16 e :=
  gap_iff check_bd3a2edd12a5_16 e
example : tests check_bd3a2edd12a5_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
