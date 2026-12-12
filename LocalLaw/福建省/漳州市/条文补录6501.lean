import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第十条（节选）　立法规划和年度立法计划由主任会议通过，
明示承办与办理环节
-/
def check_a97c2fdcdf8b_10 : Rule :=
  ⟨"立法规划和年度立法计划", false, .meeting, "主任会议", .approval, "通过"⟩
theorem rule_a97c2fdcdf8b_10 (e : Evidence) :
    review check_a97c2fdcdf8b_10 e = .matched ↔ confirmed check_a97c2fdcdf8b_10 e :=
  matched_iff check_a97c2fdcdf8b_10 e
example : tests check_a97c2fdcdf8b_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《漳州市建筑垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
原文节选
第三十一条（节选）　违反本办法第二十一条规定，擅自设立消纳场消纳建筑垃圾的，由城市管理主管部门责令限期清理，
明示承办与办理环节
-/
def check_06ea1a0f2454_31 : Rule :=
  ⟨"违反本办法第二十一条规定，擅自设立消纳场消纳建筑垃圾的，", false, .department, "城市管理主管部门", .order, "责令限期清理"⟩
theorem rule_06ea1a0f2454_31 (e : Evidence) :
    review check_06ea1a0f2454_31 e = .matched ↔ confirmed check_06ea1a0f2454_31 e :=
  matched_iff check_06ea1a0f2454_31 e
example : tests check_06ea1a0f2454_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
