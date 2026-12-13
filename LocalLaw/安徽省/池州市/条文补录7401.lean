import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《池州市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b28f80e6957
原文节选
第八条（节选）　农村供水水源地保护按照《安徽省饮用水水源环境保护条例》规定执行。
明列依据与办理记录核对
-/
def check_6ff258f3d1be_8 : Rule :=
  ⟨"农村供水水源地保护", .record, .rule, "按照《安徽省饮用水水源环境保护条例》规定", "执行"⟩
theorem rule_6ff258f3d1be_8 (e : Evidence) :
    review check_6ff258f3d1be_8 e = .matched ↔ confirmed check_6ff258f3d1be_8 e :=
  matched_iff check_6ff258f3d1be_8 e
example : tests check_6ff258f3d1be_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《池州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
原文节选
第四十条（节选）　九华山风景名胜区内农村村民住房建设依照风景名胜区相关法律、法规的规定执行。
明列依据与办理记录核对
-/
def check_ae117bee136b_40 : Rule :=
  ⟨"九华山风景名胜区内农村村民住房建设", .record, .rule, "依照风景名胜区相关法律、法规的规定", "执行"⟩
theorem rule_ae117bee136b_40 (e : Evidence) :
    review check_ae117bee136b_40 e = .matched ↔ confirmed check_ae117bee136b_40 e :=
  matched_iff check_ae117bee136b_40 e
example : tests check_ae117bee136b_40 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文节选
第四十条（节选）　九华山风景名胜区古建筑涉及风景名胜区工程建设的，依照风景名胜区相关法律、法规的规定执行。
明列依据与办理记录核对
-/
def check_d8df5b731ae0_40 : Rule :=
  ⟨"九华山风景名胜区古建筑涉及风景名胜区工程建设的，", .record, .rule, "依照风景名胜区相关法律、法规的规定", "执行"⟩
theorem rule_d8df5b731ae0_40 (e : Evidence) :
    review check_d8df5b731ae0_40 e = .matched ↔ confirmed check_d8df5b731ae0_40 e :=
  matched_iff check_d8df5b731ae0_40 e
example : tests check_d8df5b731ae0_40 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《池州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
原文节选
第三十一条（节选）　居家养老服务机构按照规定享受相应的建设、运营补贴，
明列依据与办理记录核对
-/
def check_a25ae08e6792_31 : Rule :=
  ⟨"居家养老服务机构", .record, .rule, "按照规定", "享受相应的建设、运营补贴"⟩
theorem rule_a25ae08e6792_31 (e : Evidence) :
    review check_a25ae08e6792_31 e = .matched ↔ confirmed check_a25ae08e6792_31 e :=
  matched_iff check_a25ae08e6792_31 e
example : tests check_a25ae08e6792_31 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
