import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第十二条（节选）　高等院校、科研机构、企业在本市设立博士后流动站、工作站、创新实践基地的，按照规定给予经费资助；
明列依据与办理记录核对
-/
def check_dc288d5eb02b_12 : Rule :=
  ⟨"高等院校、科研机构、企业在本市设立博士后流动站、工作站、创新实践基地的，", .record, .rule, "按照规定", "给予经费资助"⟩
theorem rule_dc288d5eb02b_12 (e : Evidence) :
    review check_dc288d5eb02b_12 e = .matched ↔ confirmed check_dc288d5eb02b_12 e :=
  matched_iff check_dc288d5eb02b_12 e
example : tests check_dc288d5eb02b_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第十四条（节选）　列入立法规划、立法计划的地方性法规，一般由市人民政府、专门委员会、常务委员会工作机构按照各自职责组织起草。
明列依据与办理记录核对
-/
def check_87603b381bc0_14 : Rule :=
  ⟨"列入立法规划、立法计划的地方性法规，一般由市人民政府、专门委员会、常务委员会工作机构", .record, .division, "按照各自职责", "组织起草"⟩
theorem rule_87603b381bc0_14 (e : Evidence) :
    review check_87603b381bc0_14 e = .matched ↔ confirmed check_87603b381bc0_14 e :=
  matched_iff check_87603b381bc0_14 e
example : tests check_87603b381bc0_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《南通市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858512fb281211
原文节选
第十四条（节选）　农村宅基地自建房屋装饰装修，按照国家和省、市有关规定执行。
明列依据与办理记录核对
-/
def check_e2a012d66b7d_14 : Rule :=
  ⟨"农村宅基地自建房屋装饰装修，", .record, .rule, "按照国家和省、市有关规定", "执行"⟩
theorem rule_e2a012d66b7d_14 (e : Evidence) :
    review check_e2a012d66b7d_14 e = .matched ↔ confirmed check_e2a012d66b7d_14 e :=
  matched_iff check_e2a012d66b7d_14 e
example : tests check_e2a012d66b7d_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第八条（节选）　轨道交通的建设、运营按照国家、省、市有关规定享受政策支持和资金补贴。
明列依据与办理记录核对
-/
def check_512384e65fdf_8 : Rule :=
  ⟨"轨道交通的建设、运营", .record, .rule, "按照国家、省、市有关规定", "享受政策支持和资金补贴"⟩
theorem rule_512384e65fdf_8 (e : Evidence) :
    review check_512384e65fdf_8 e = .matched ↔ confirmed check_512384e65fdf_8 e :=
  matched_iff check_512384e65fdf_8 e
example : tests check_512384e65fdf_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
