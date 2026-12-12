import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《自贡市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1538db04f39db
原文节选
第二条（节选）　本条例所称中心城区，是指市人民政府所在地的城市建成区以及规划扩展区域，具体范围由市人民政府确定并向社会公布。
明示承办与办理环节
-/
def check_4fb45ad8b517_2 : Rule :=
  ⟨"本条例所称中心城区，是指市人民政府所在地的城市建成区以及规划扩展区域，具体范围", false, .government, "市人民政府", .decision, "确定并向社会公布"⟩
theorem rule_4fb45ad8b517_2 (e : Evidence) :
    review check_4fb45ad8b517_2 e = .matched ↔ confirmed check_4fb45ad8b517_2 e :=
  matched_iff check_4fb45ad8b517_2 e
example : tests check_4fb45ad8b517_2 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《自贡市井盐历史文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c
原文节选
第二十条（节选）　井盐历史文化资源的保护修缮工程，应当由具有相应资质的单位承担。
明示承办与办理环节
-/
def check_15d61d2c412f_20 : Rule :=
  ⟨"井盐历史文化资源的保护修缮工程，应当", false, .unit, "具有相应资质的单位", .operation, "承担"⟩
theorem rule_15d61d2c412f_20 (e : Evidence) :
    review check_15d61d2c412f_20 e = .matched ↔ confirmed check_15d61d2c412f_20 e :=
  matched_iff check_15d61d2c412f_20 e
example : tests check_15d61d2c412f_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第五十四条（节选）　常务委员会对政府规章作出的修改、废止或者撤销决定，由常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_ae10cae5e257_54 : Rule :=
  ⟨"常务委员会对政府规章作出的修改、废止或者撤销决定，", false, .standing, "常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_ae10cae5e257_54 (e : Evidence) :
    review check_ae10cae5e257_54 e = .matched ↔ confirmed check_ae10cae5e257_54 e :=
  matched_iff check_ae10cae5e257_54 e
example : tests check_ae10cae5e257_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文节选
第四十七条（节选）　本条例规定的行政处罚已纳入城市管理综合执法范围的，由城管执法部门实施。
明示承办与办理环节
-/
def check_7e556fc8ed1b_47 : Rule :=
  ⟨"本条例规定的行政处罚已纳入城市管理综合执法范围的，", false, .department, "城管执法部门", .operation, "实施"⟩
theorem rule_7e556fc8ed1b_47 (e : Evidence) :
    review check_7e556fc8ed1b_47 e = .matched ↔ confirmed check_7e556fc8ed1b_47 e :=
  matched_iff check_7e556fc8ed1b_47 e
example : tests check_7e556fc8ed1b_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
