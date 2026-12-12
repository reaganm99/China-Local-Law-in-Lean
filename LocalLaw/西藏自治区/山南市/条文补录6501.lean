import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文节选
第四十条（节选）　违反本条例规定，擅自在绿地内搭建建筑物、构筑物的，由县级以上人民政府城市管理主管部门责令停止违法建设，
明示承办与办理环节
-/
def check_97f37fe3d4c7_40 : Rule :=
  ⟨"违反本条例规定，擅自在绿地内搭建建筑物、构筑物的，", false, .department, "县级以上人民政府城市管理主管部门", .order, "责令停止违法建设"⟩
theorem rule_97f37fe3d4c7_40 (e : Evidence) :
    review check_97f37fe3d4c7_40 e = .matched ↔ confirmed check_97f37fe3d4c7_40 e :=
  matched_iff check_97f37fe3d4c7_40 e
example : tests check_97f37fe3d4c7_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文节选
第十一条（节选）　确需修改的，由原编制机关组织修改，
明示承办与办理环节
-/
def check_45e070625b82_11 : Rule :=
  ⟨"确需修改的，", false, .body, "原编制机关", .operation, "组织修改"⟩
theorem rule_45e070625b82_11 (e : Evidence) :
    review check_45e070625b82_11 e = .matched ↔ confirmed check_45e070625b82_11 e :=
  matched_iff check_45e070625b82_11 e
example : tests check_45e070625b82_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第五十一条（节选）　市人民代表大会及其常务委员会制定的地方性法规，经自治区人民代表大会常务委员会批准后，由常务委员会发布公告，
明示承办与办理环节
-/
def check_c9885e79679d_51 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规，经自治区人民代表大会常务委员会批准后，", false, .standing, "常务委员会", .publication, "发布公告"⟩
theorem rule_c9885e79679d_51 (e : Evidence) :
    review check_c9885e79679d_51 e = .matched ↔ confirmed check_c9885e79679d_51 e :=
  matched_iff check_c9885e79679d_51 e
example : tests check_c9885e79679d_51 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

end LocalLaw.Supplement
