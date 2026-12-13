import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
原文节选
第十一条（节选）　工程建设项目的绿地指标由市、县人民政府依照国家有关标准，结合本地实际制定，并报同级人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_7b62e7946981_11 : Rule :=
  ⟨"工程建设项目的绿地指标由市、县人民政府依照国家有关标准，结合本地实际制定，并报", "同级人民代表大会常务委员会", .standing⟩
theorem rule_7b62e7946981_11 (e : Evidence) :
    review check_7b62e7946981_11 e = .matched ↔ confirmed check_7b62e7946981_11 e :=
  matched_iff check_7b62e7946981_11 e
example : tests check_7b62e7946981_11 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
