import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第五十五条（节选）　本细则与国家的法律有抵触时，按国家法律规定执行。
明列依据与办理记录核对
-/
def check_12c9344db151_55 : Rule :=
  ⟨"本细则与国家的法律有抵触时，", .record, .rule, "按国家法律规定", "执行"⟩
theorem rule_12c9344db151_55 (e : Evidence) :
    review check_12c9344db151_55 e = .matched ↔ confirmed check_12c9344db151_55 e :=
  matched_iff check_12c9344db151_55 e
example : tests check_12c9344db151_55 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文节选
第三十五条（节选）　老年人、儿童、中小学生、残疾人等特殊人群按照有关规定享受免费乘车或者优惠乘车待遇。
明列依据与办理记录核对
-/
def check_f26ccb379476_35 : Rule :=
  ⟨"老年人、儿童、中小学生、残疾人等特殊人群", .record, .rule, "按照有关规定", "享受免费乘车或者优惠乘车待遇"⟩
theorem rule_f26ccb379476_35 (e : Evidence) :
    review check_f26ccb379476_35 e = .matched ↔ confirmed check_f26ccb379476_35 e :=
  matched_iff check_f26ccb379476_35 e
example : tests check_f26ccb379476_35 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《洛阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee
原文节选
第二十一条（节选）　代建项目的实施、管理依据市人民政府的有关规定执行。
明列依据与办理记录核对
-/
def check_7af87f512e5e_21 : Rule :=
  ⟨"代建项目的实施、管理", .record, .rule, "依据市人民政府的有关规定", "执行"⟩
theorem rule_7af87f512e5e_21 (e : Evidence) :
    review check_7af87f512e5e_21 e = .matched ↔ confirmed check_7af87f512e5e_21 e :=
  matched_iff check_7af87f512e5e_21 e
example : tests check_7af87f512e5e_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《洛阳市水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3ec36d5049
原文节选
第五条（节选）　自然资源和规划、生态环境、农业农村、林业、城市管理、税务等部门，按照各自职责，共同做好水资源的开发、利用、节约、保护和管理工作。
明列依据与办理记录核对
-/
def check_a9d4d3f23301_5 : Rule :=
  ⟨"自然资源和规划、生态环境、农业农村、林业、城市管理、税务等部门，", .record, .division, "按照各自职责", "共同做好水资源的开发、利用、节约、保护和管理工作"⟩
theorem rule_a9d4d3f23301_5 (e : Evidence) :
    review check_a9d4d3f23301_5 e = .matched ↔ confirmed check_a9d4d3f23301_5 e :=
  matched_iff check_a9d4d3f23301_5 e
example : tests check_a9d4d3f23301_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《洛阳市社会团体登记管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846bc6805d7
原文节选
第六条（节选）　社会团体的备案以及社会团体成立以后设立分支机构、代表机构的登记，按国务院《社会团体登记管理条例》规定执行。
明列依据与办理记录核对
-/
def check_9c37f08165b3_6 : Rule :=
  ⟨"社会团体的备案以及社会团体成立以后设立分支机构、代表机构的登记，", .record, .rule, "按国务院《社会团体登记管理条例》规定", "执行"⟩
theorem rule_9c37f08165b3_6 (e : Evidence) :
    review check_9c37f08165b3_6 e = .matched ↔ confirmed check_9c37f08165b3_6 e :=
  matched_iff check_9c37f08165b3_6 e
example : tests check_9c37f08165b3_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
