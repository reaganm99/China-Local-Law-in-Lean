import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《新乡市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3d5463f4f5a
原文节选
第二十一条（节选）　一般不可移动文物灭失、损毁的，由县（市、区）文物行政主管部门组织专家鉴定，
组织实施主体
-/
def check_0b76e1a64b9a_21 : Rule := ⟨"一般不可移动文物灭失、损毁的，", "县（市、区）文物行政主管部门", .organize, "组织专家鉴定", false, false⟩
theorem rule_0b76e1a64b9a_21 (e : Evidence) :
    review check_0b76e1a64b9a_21 e = .missing ↔ gap check_0b76e1a64b9a_21 e :=
  gap_iff check_0b76e1a64b9a_21 e
example : tests check_0b76e1a64b9a_21 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《新乡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd1534938a4
原文节选
第八条（节选）　具体申报办法由市人民政府制定。
制定编制主体
-/
def check_1cb0576e86c9_8 : Rule := ⟨"具体申报办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_1cb0576e86c9_8 (e : Evidence) :
    review check_1cb0576e86c9_8 e = .missing ↔ gap check_1cb0576e86c9_8 e :=
  gap_iff check_1cb0576e86c9_8 e
example : tests check_1cb0576e86c9_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文节选
第十一条（节选）　跨县（市、区）的，由市城市市容和环境卫生行政主管部门确定。
决定审批主体
-/
def check_c7acdcf67786_11 : Rule := ⟨"跨县（市、区）的，", "市城市市容和环境卫生行政主管部门", .decide, "确定", false, false⟩
theorem rule_c7acdcf67786_11 (e : Evidence) :
    review check_c7acdcf67786_11 e = .missing ↔ gap check_c7acdcf67786_11 e :=
  gap_iff check_c7acdcf67786_11 e
example : tests check_c7acdcf67786_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第二十一条（节选）　协商不成的，由市、县（市、区）人民政府确定。
决定审批主体
-/
def check_bb090d543ca6_21 : Rule := ⟨"协商不成的，", "市、县（市、区）人民政府", .decide, "确定", false, false⟩
theorem rule_bb090d543ca6_21 (e : Evidence) :
    review check_bb090d543ca6_21 e = .missing ↔ gap check_bb090d543ca6_21 e :=
  gap_iff check_bb090d543ca6_21 e
example : tests check_bb090d543ca6_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第三十一条（节选）　承担修剪费用的办法，由市、县（市）人民政府规定。
制定编制主体
-/
def check_bb090d543ca6_31 : Rule := ⟨"承担修剪费用的办法，", "市、县（市）人民政府", .prepare, "规定", false, false⟩
theorem rule_bb090d543ca6_31 (e : Evidence) :
    review check_bb090d543ca6_31 e = .missing ↔ gap check_bb090d543ca6_31 e :=
  gap_iff check_bb090d543ca6_31 e
example : tests check_bb090d543ca6_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《新乡市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f45f753bf080b
原文节选
第二十二条（节选）　没有物业服务企业、管理单位的，由乡镇人民政府、街道办事处、村（居）民委员会负责检查、维护。
办理管理主体
-/
def check_589576e42ca4_22 : Rule := ⟨"没有物业服务企业、管理单位的，", "乡镇人民政府、街道办事处、村（居）民委员会", .administer, "负责检查、维护", false, false⟩
theorem rule_589576e42ca4_22 (e : Evidence) :
    review check_589576e42ca4_22 e = .missing ↔ gap check_589576e42ca4_22 e :=
  gap_iff check_589576e42ca4_22 e
example : tests check_589576e42ca4_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第七条（节选）　卫河、共产主义渠、天然渠、文岩渠、天然文岩渠、东孟姜女河、西孟姜女河、赵定河，由市水行政主管部门实施管理，
组织实施主体
-/
def check_1804721f0bae_7 : Rule := ⟨"卫河、共产主义渠、天然渠、文岩渠、天然文岩渠、东孟姜女河、西孟姜女河、赵定河，", "市水行政主管部门", .organize, "实施管理", false, false⟩
theorem rule_1804721f0bae_7 (e : Evidence) :
    review check_1804721f0bae_7 e = .missing ↔ gap check_1804721f0bae_7 e :=
  gap_iff check_1804721f0bae_7 e
example : tests check_1804721f0bae_7 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第二十九条（节选）　逾期不清除的，由防汛抗旱指挥机构组织强行清除，
组织实施主体
-/
def check_1804721f0bae_29 : Rule := ⟨"逾期不清除的，", "防汛抗旱指挥机构", .organize, "组织强行清除", false, false⟩
theorem rule_1804721f0bae_29 (e : Evidence) :
    review check_1804721f0bae_29 e = .missing ↔ gap check_1804721f0bae_29 e :=
  gap_iff check_1804721f0bae_29 e
example : tests check_1804721f0bae_29 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《新乡市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
原文节选
第二十九条（节选）　保修期内，由建设单位承担维护费用；
办理管理主体
-/
def check_31d9dd2d0ee7_29 : Rule := ⟨"保修期内，", "建设单位", .administer, "承担维护费用", false, false⟩
theorem rule_31d9dd2d0ee7_29 (e : Evidence) :
    review check_31d9dd2d0ee7_29 e = .missing ↔ gap check_31d9dd2d0ee7_29 e :=
  gap_iff check_31d9dd2d0ee7_29 e
example : tests check_31d9dd2d0ee7_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
