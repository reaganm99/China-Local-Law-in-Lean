import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第十二条（节选）　列入立法规划、立法计划的地方性法规，一般由市人民政府、专门委员会、常务委员会工作机构按照各自职责组织起草。
明列依据与办理记录核对
-/
def check_a006f5967c82_12 : Rule :=
  ⟨"列入立法规划、立法计划的地方性法规，一般由市人民政府、专门委员会、常务委员会工作机构", .record, .division, "按照各自职责", "组织起草"⟩
theorem rule_a006f5967c82_12 (e : Evidence) :
    review check_a006f5967c82_12 e = .matched ↔ confirmed check_a006f5967c82_12 e :=
  matched_iff check_a006f5967c82_12 e
example : tests check_a006f5967c82_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《镇江市金山焦山北固山南山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f2c2983613
原文节选
第二十六条（节选）　三山南山风景区内宗教活动场所管理，依照国务院《宗教事务条例》、《江苏省宗教事务条例》等规定执行。
明列依据与办理记录核对
-/
def check_16454eef4f5d_26 : Rule :=
  ⟨"三山南山风景区内宗教活动场所管理，", .record, .rule, "依照国务院《宗教事务条例》、《江苏省宗教事务条例》等规定", "执行"⟩
theorem rule_16454eef4f5d_26 (e : Evidence) :
    review check_16454eef4f5d_26 e = .matched ↔ confirmed check_16454eef4f5d_26 e :=
  matched_iff check_16454eef4f5d_26 e
example : tests check_16454eef4f5d_26 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《镇江市长江岸线资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954
原文节选
第十九条（节选）　长江豚类省级自然保护区的核心保护区和一般控制区，依照自然保护区有关法律、法规的规定开展保护和管理。
明列依据与办理记录核对
-/
def check_6e25e1714a0c_19 : Rule :=
  ⟨"长江豚类省级自然保护区的核心保护区和一般控制区，", .record, .rule, "依照自然保护区有关法律、法规的规定", "开展保护和管理"⟩
theorem rule_6e25e1714a0c_19 (e : Evidence) :
    review check_6e25e1714a0c_19 e = .matched ↔ confirmed check_6e25e1714a0c_19 e :=
  matched_iff check_6e25e1714a0c_19 e
example : tests check_6e25e1714a0c_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
