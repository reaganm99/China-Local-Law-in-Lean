import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《朔州市人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747ae5fda309db
原文节选
第十一条（节选）　市人大常委会人事代表工作委员会会同市人民政府办公室根据代表建议、批评和意见的基本要求进行审查把关，
明列依据与办理记录核对
-/
def check_880eefcdc7c9_11 : Rule :=
  ⟨"市人大常委会人事代表工作委员会会同市人民政府办公室", .record, .requirement, "根据代表建议、批评和意见的基本要求", "进行审查把关"⟩
theorem rule_880eefcdc7c9_11 (e : Evidence) :
    review check_880eefcdc7c9_11 e = .matched ↔ confirmed check_880eefcdc7c9_11 e :=
  matched_iff check_880eefcdc7c9_11 e
example : tests check_880eefcdc7c9_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《朔州市人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ae9dfd212c4
原文节选
第二十一条（节选）　列入市人民代表大会会议议程的法规案，按照《朔州市地方立法条例》的有关规定执行。
明列依据与办理记录核对
-/
def check_14f0b318237e_21 : Rule :=
  ⟨"列入市人民代表大会会议议程的法规案，", .record, .rule, "按照《朔州市地方立法条例》的有关规定", "执行"⟩
theorem rule_14f0b318237e_21 (e : Evidence) :
    review check_14f0b318237e_21 e = .matched ↔ confirmed check_14f0b318237e_21 e :=
  matched_iff check_14f0b318237e_21 e
example : tests check_14f0b318237e_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第二条（节选）　常务委员会坚持中国共产党的领导，依照法定职权和法定程序举行会议、开展工作。
明列依据与办理记录核对
-/
def check_75b84e53d7f9_2 : Rule :=
  ⟨"常务委员会坚持中国共产党的领导，", .record, .process, "依照法定职权和法定程序", "举行会议、开展工作"⟩
theorem rule_75b84e53d7f9_2 (e : Evidence) :
    review check_75b84e53d7f9_2 e = .matched ↔ confirmed check_75b84e53d7f9_2 e :=
  matched_iff check_75b84e53d7f9_2 e
example : tests check_75b84e53d7f9_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第十四条（节选）　地方性法规案的提出和审议，依照《朔州市地方立法条例》的有关规定执行。
明列依据与办理记录核对
-/
def check_75b84e53d7f9_14 : Rule :=
  ⟨"地方性法规案的提出和审议，", .record, .rule, "依照《朔州市地方立法条例》的有关规定", "执行"⟩
theorem rule_75b84e53d7f9_14 (e : Evidence) :
    review check_75b84e53d7f9_14 e = .matched ↔ confirmed check_75b84e53d7f9_14 e :=
  matched_iff check_75b84e53d7f9_14 e
example : tests check_75b84e53d7f9_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第三十五条（节选）　业主大会、业主委员会应当按照法律、法规以及本条例规定履行职责，
明列依据与办理记录核对
-/
def check_038f39fadb8d_35 : Rule :=
  ⟨"业主大会、业主委员会", .duty, .rule, "按照法律、法规以及本条例规定", "履行职责"⟩
theorem rule_038f39fadb8d_35 (e : Evidence) :
    review check_038f39fadb8d_35 e = .matched ↔ confirmed check_038f39fadb8d_35 e :=
  matched_iff check_038f39fadb8d_35 e
example : tests check_038f39fadb8d_35 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第二条（节选）　市人民政府规章的制定、修改和废止，依照有关法律、法规和本条例有关规定执行。
明列依据与办理记录核对
-/
def check_c616770fb9e7_2 : Rule :=
  ⟨"市人民政府规章的制定、修改和废止，", .record, .rule, "依照有关法律、法规和本条例有关规定", "执行"⟩
theorem rule_c616770fb9e7_2 (e : Evidence) :
    review check_c616770fb9e7_2 e = .matched ↔ confirmed check_c616770fb9e7_2 e :=
  matched_iff check_c616770fb9e7_2 e
example : tests check_c616770fb9e7_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文节选
第二十七条（节选）　取水用水的单位和个人应当依照国家技术标准安装计量设施，
明列依据与办理记录核对
-/
def check_06ea2ab4fc2d_27 : Rule :=
  ⟨"取水用水的单位和个人", .duty, .standard, "依照国家技术标准", "安装计量设施"⟩
theorem rule_06ea2ab4fc2d_27 (e : Evidence) :
    review check_06ea2ab4fc2d_27 e = .matched ↔ confirmed check_06ea2ab4fc2d_27 e :=
  matched_iff check_06ea2ab4fc2d_27 e
example : tests check_06ea2ab4fc2d_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
