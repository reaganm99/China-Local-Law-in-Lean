import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《来宾市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3c04f85c55
原文节选
第十五条（节选）　无物业服务人和业主委员会管理的居民住宅区，由乡镇人民政府、街道办事处负责组织、指导、督促业主开展施划和设置。
办理管理主体
-/
def check_db3a414dc42e_15 : Rule := ⟨"无物业服务人和业主委员会管理的居民住宅区，", "乡镇人民政府、街道办事处", .administer, "负责组织、指导、督促业主开展施划和设置", false, false⟩
theorem rule_db3a414dc42e_15 (e : Evidence) :
    review check_db3a414dc42e_15 e = .missing ↔ gap check_db3a414dc42e_15 e :=
  gap_iff check_db3a414dc42e_15 e
example : tests check_db3a414dc42e_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《来宾市忻城土司文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638a6c7c263433
原文节选
第十五条（节选）　文物的等级由自治区文物行政部门组织认定。
组织实施主体
-/
def check_d6eb366b492e_15 : Rule := ⟨"文物的等级", "自治区文物行政部门", .organize, "组织认定", false, false⟩
theorem rule_d6eb366b492e_15 (e : Evidence) :
    review check_d6eb366b492e_15 e = .missing ↔ gap check_d6eb366b492e_15 e :=
  gap_iff check_d6eb366b492e_15 e
example : tests check_d6eb366b492e_15 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第五十二条（节选）　继续审议的法规案，由法制委员会根据常务委员会审议意见进行修改，
决定审批主体
-/
def check_7e25c278474b_52 : Rule := ⟨"继续审议的法规案，", "法制委员会根据常务委员会", .decide, "审议意见进行修改", false, false⟩
theorem rule_7e25c278474b_52 (e : Evidence) :
    review check_7e25c278474b_52 e = .missing ↔ gap check_7e25c278474b_52 e :=
  gap_iff check_7e25c278474b_52 e
example : tests check_7e25c278474b_52 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《来宾市高层建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2
原文节选
第七条（节选）　应急管理部门对高层建筑消防安全工作实施监督管理，具体实施工作由消防救援机构负责。
办理管理主体
-/
def check_414f7201db68_7 : Rule := ⟨"应急管理部门对高层建筑消防安全工作实施监督管理，具体实施工作", "消防救援机构", .administer, "负责", false, false⟩
theorem rule_414f7201db68_7 (e : Evidence) :
    review check_414f7201db68_7 e = .missing ↔ gap check_414f7201db68_7 e :=
  gap_iff check_414f7201db68_7 e
example : tests check_414f7201db68_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
