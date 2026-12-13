import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《山西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501830d19fd831732
原文节选
第二十四条（节选）　由省人民政府制定
原句承办机关与指定办理环节
-/
def check_bcead7c4429f_24 : Rule :=
  ⟨"", false, .government, "省人民政府", .drafting, "制定"⟩
theorem rule_bcead7c4429f_24 (e : Evidence) :
    review check_bcead7c4429f_24 e = .matched ↔ confirmed check_bcead7c4429f_24 e :=
  matched_iff check_bcead7c4429f_24 e
example : tests check_bcead7c4429f_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山西省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a979b7465f5
原文节选
第二十八条（节选）　由省人民政府制定
原句承办机关与指定办理环节
-/
def check_996a88de39fe_28 : Rule :=
  ⟨"", false, .government, "省人民政府", .drafting, "制定"⟩
theorem rule_996a88de39fe_28 (e : Evidence) :
    review check_996a88de39fe_28 e = .matched ↔ confirmed check_996a88de39fe_28 e :=
  matched_iff check_996a88de39fe_28 e
example : tests check_996a88de39fe_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第十三条（节选）　由各该级人民代表大会常务委员会决定
原句承办机关与指定办理环节
-/
def check_4d4f4eb0ccae_13 : Rule :=
  ⟨"", false, .standing, "各该级人民代表大会常务委员会", .decision, "决定"⟩
theorem rule_4d4f4eb0ccae_13 (e : Evidence) :
    review check_4d4f4eb0ccae_13 e = .matched ↔ confirmed check_4d4f4eb0ccae_13 e :=
  matched_iff check_4d4f4eb0ccae_13 e
example : tests check_4d4f4eb0ccae_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第三条（节选）　由省人民代表大会及其常务委员会制定
原句承办机关与指定办理环节
-/
def check_5801dd930fe3_3 : Rule :=
  ⟨"", false, .standing, "省人民代表大会及其常务委员会", .drafting, "制定"⟩
theorem rule_5801dd930fe3_3 (e : Evidence) :
    review check_5801dd930fe3_3 e = .matched ↔ confirmed check_5801dd930fe3_3 e :=
  matched_iff check_5801dd930fe3_3 e
example : tests check_5801dd930fe3_3 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e0fd3504
原文节选
第十六条（节选）　由居民委员会提名组成
原句承办机关与指定办理环节
-/
def check_01a905e14c02_16 : Rule :=
  ⟨"", false, .committee, "居民委员会", .submission, "提名组成"⟩
theorem rule_01a905e14c02_16 (e : Evidence) :
    review check_01a905e14c02_16 e = .matched ↔ confirmed check_01a905e14c02_16 e :=
  matched_iff check_01a905e14c02_16 e
example : tests check_01a905e14c02_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第五条（节选）　由不动产登记机构登记造册
原句承办机关与指定办理环节
-/
def check_06e6f8ea9e51_5 : Rule :=
  ⟨"", false, .agency, "不动产登记机构", .operation, "登记造册"⟩
theorem rule_06e6f8ea9e51_5 (e : Evidence) :
    review check_06e6f8ea9e51_5 e = .matched ↔ confirmed check_06e6f8ea9e51_5 e :=
  matched_iff check_06e6f8ea9e51_5 e
example : tests check_06e6f8ea9e51_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《山西省红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c
原文节选
第十一条（节选）　由设区的市人民政府文物行政主管部门报送省人民政府文物行政主管部门
原句承办机关与指定办理环节
-/
def check_22c37e5f6dd7_11 : Rule :=
  ⟨"", false, .department, "设区的市人民政府文物行政主管部门", .submission, "报送省人民政府文物行政主管部门"⟩
theorem rule_22c37e5f6dd7_11 (e : Evidence) :
    review check_22c37e5f6dd7_11 e = .matched ↔ confirmed check_22c37e5f6dd7_11 e :=
  matched_iff check_22c37e5f6dd7_11 e
example : tests check_22c37e5f6dd7_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
