import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文节选
第三十四条（节选）　配建中小学校、幼儿园移交前由建设单位负责管理维护，
办理管理主体
-/
def check_190ef75e96d2_34 : Rule := ⟨"配建中小学校、幼儿园移交前", "建设单位", .administer, "负责管理维护", false, false⟩
theorem rule_190ef75e96d2_34 (e : Evidence) :
    review check_190ef75e96d2_34 e = .missing ↔ gap check_190ef75e96d2_34 e :=
  gap_iff check_190ef75e96d2_34 e
example : tests check_190ef75e96d2_34 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文节选
第九条（节选）　实行物业管理的住宅区，由物业服务企业负责；
办理管理主体
-/
def check_3e99cd823179_9 : Rule := ⟨"实行物业管理的住宅区，", "物业服务企业", .administer, "负责", false, false⟩
theorem rule_3e99cd823179_9 (e : Evidence) :
    review check_3e99cd823179_9 e = .missing ↔ gap check_3e99cd823179_9 e :=
  gap_iff check_3e99cd823179_9 e
example : tests check_3e99cd823179_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文节选
第十九条（节选）　停车收费标准由市、县（市）人民政府价格主管部门依法确定并公布实施。
决定审批主体
-/
def check_3e99cd823179_19 : Rule := ⟨"停车收费标准", "市、县（市）人民政府价格主管部门", .decide, "确定并公布实施", true, false⟩
theorem rule_3e99cd823179_19 (e : Evidence) :
    review check_3e99cd823179_19 e = .missing ↔ gap check_3e99cd823179_19 e :=
  gap_iff check_3e99cd823179_19 e
example : tests check_3e99cd823179_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《南阳市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d73bea9cd78cc
原文节选
第二十三条（节选）　没有物业服务人的，由乡镇人民政府、街道办事处、村（居）民委员会负责管理、维护。
办理管理主体
-/
def check_70fb1203820c_23 : Rule := ⟨"没有物业服务人的，", "乡镇人民政府、街道办事处、村（居）民委员会", .administer, "负责管理、维护", false, false⟩
theorem rule_70fb1203820c_23 (e : Evidence) :
    review check_70fb1203820c_23 e = .missing ↔ gap check_70fb1203820c_23 e :=
  gap_iff check_70fb1203820c_23 e
example : tests check_70fb1203820c_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
