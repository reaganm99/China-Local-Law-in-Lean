import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《永州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20
原文节选
第四十条（节选）　市人民代表大会及其常务委员会通过的地方性法规，由常务委员会报请省人民代表大会常务委员会批准。
明示承办与办理环节
-/
def check_bb2df585d2b3_40 : Rule :=
  ⟨"市人民代表大会及其常务委员会通过的地方性法规，", false, .standing, "常务委员会", .submission, "报请省人民代表大会常务委员会批准"⟩
theorem rule_bb2df585d2b3_40 (e : Evidence) :
    review check_bb2df585d2b3_40 e = .matched ↔ confirmed check_bb2df585d2b3_40 e :=
  matched_iff check_bb2df585d2b3_40 e
example : tests check_bb2df585d2b3_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《永州市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ff9a4472
原文节选
第十九条（节选）　违反本条例第十条规定的，由城市管理等有关行政主管部门责令限期退还、恢复原状或者限期改正，
明示承办与办理环节
-/
def check_d0707bcd21d7_19 : Rule :=
  ⟨"违反本条例第十条规定的，", false, .department, "城市管理等有关行政主管部门", .order, "责令限期退还、恢复原状或者限期改正"⟩
theorem rule_d0707bcd21d7_19 (e : Evidence) :
    review check_d0707bcd21d7_19 e = .matched ↔ confirmed check_d0707bcd21d7_19 e :=
  matched_iff check_d0707bcd21d7_19 e
example : tests check_d0707bcd21d7_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《永州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692801f2016928f18183024d
原文节选
第二十二条（节选）　所在地跨乡镇、街道的，由其所在地县（区）人民政府指定；
明示承办与办理环节
-/
def check_a45f5beba1f6_22 : Rule :=
  ⟨"所在地跨乡镇、街道的，", false, .government, "其所在地县（区）人民政府", .decision, "指定"⟩
theorem rule_a45f5beba1f6_22 (e : Evidence) :
    review check_a45f5beba1f6_22 e = .matched ↔ confirmed check_a45f5beba1f6_22 e :=
  matched_iff check_a45f5beba1f6_22 e
example : tests check_a45f5beba1f6_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
