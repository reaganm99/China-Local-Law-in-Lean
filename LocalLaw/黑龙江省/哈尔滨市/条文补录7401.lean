import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第十五条（节选）　地方立法经费应当根据工作需要列入市本级财政预算。
实际情况和需要核对
-/
def check_bfd4409ecff7_15 : Rule :=
  ⟨"地方立法经费", .duty, .need, "根据工作需要", "列入市本级财政预算"⟩
theorem rule_bfd4409ecff7_15 (e : Evidence) :
    review check_bfd4409ecff7_15 e = .matched ↔ confirmed check_bfd4409ecff7_15 e :=
  matched_iff check_bfd4409ecff7_15 e
example : tests check_bfd4409ecff7_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第四条（节选）　沿江区、县人民政府是本辖区沿江旅游发展的责任主体，按照松花江沿江旅游发展专项规划，做好辖区内沿江旅游发展的管理、服务以及旅游项目的推进落实等相关工作。
明列依据与办理记录核对
-/
def check_f97717d27600_4 : Rule :=
  ⟨"沿江区、县人民政府是本辖区沿江旅游发展的责任主体，", .record, .plan, "按照松花江沿江旅游发展专项规划", "做好辖区内沿江旅游发展的管理、服务以及旅游项目的推进落实等相关工作"⟩
theorem rule_f97717d27600_4 (e : Evidence) :
    review check_f97717d27600_4 e = .matched ↔ confirmed check_f97717d27600_4 e :=
  matched_iff check_f97717d27600_4 e
example : tests check_f97717d27600_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第二十五条（节选）　市人民政府和沿江区、县人民政府应当根据沿江旅游发展需要，在土地调规和用地申报等方面依法给予支持。
实际情况和需要核对
-/
def check_f97717d27600_25 : Rule :=
  ⟨"市人民政府和沿江区、县人民政府", .duty, .need, "根据沿江旅游发展需要", "在土地调规和用地申报等方面依法给予支持"⟩
theorem rule_f97717d27600_25 (e : Evidence) :
    review check_f97717d27600_25 e = .matched ↔ confirmed check_f97717d27600_25 e :=
  matched_iff check_f97717d27600_25 e
example : tests check_f97717d27600_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文节选
第十四条（节选）　松花江干流其它堤段和其它河流护堤地范围，按照《黑龙江省河道管理条例》的规定确定。
明列依据与办理记录核对
-/
def check_1011717703fe_14 : Rule :=
  ⟨"松花江干流其它堤段和其它河流护堤地范围，", .record, .rule, "按照《黑龙江省河道管理条例》的规定", "确定"⟩
theorem rule_1011717703fe_14 (e : Evidence) :
    review check_1011717703fe_14 e = .matched ↔ confirmed check_1011717703fe_14 e :=
  matched_iff check_1011717703fe_14 e
example : tests check_1011717703fe_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《哈尔滨市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3f313d45bde
原文节选
第二十一条（节选）　生活垃圾处理单位应当按照分类标准接收生活垃圾，
明列依据与办理记录核对
-/
def check_c24cfc0948b1_21 : Rule :=
  ⟨"生活垃圾处理单位", .duty, .standard, "按照分类标准", "接收生活垃圾"⟩
theorem rule_c24cfc0948b1_21 (e : Evidence) :
    review check_c24cfc0948b1_21 e = .matched ↔ confirmed check_c24cfc0948b1_21 e :=
  matched_iff check_c24cfc0948b1_21 e
example : tests check_c24cfc0948b1_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第十六条（节选）　公民、法人或者其他组织可以按照听证会公告的要求，申请作为听证陈述人，
明列依据与可选行为核对
-/
def check_38db80434386_16 : Rule :=
  ⟨"公民、法人或者其他组织", .option, .requirement, "按照听证会公告的要求", "申请作为听证陈述人"⟩
theorem rule_38db80434386_16 (e : Evidence) :
    review check_38db80434386_16 e = .matched ↔ confirmed check_38db80434386_16 e :=
  matched_iff check_38db80434386_16 e
example : tests check_38db80434386_16 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
