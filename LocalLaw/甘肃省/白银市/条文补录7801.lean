import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第五十六条（节选）　市人民政府制定的地方政府规章和市人民政府、市监察委员会、市中级人民法院、市人民检察院制定的其他规范性文件公布后，报市人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_e4ca6d605263_56 : Rule :=
  ⟨"市人民政府制定的地方政府规章和市人民政府、市监察委员会、市中级人民法院、市人民检察院制定的其他规范性文件公布后，报", "市人民代表大会常务委员会", .standing⟩
theorem rule_e4ca6d605263_56 (e : Evidence) :
    review check_e4ca6d605263_56 e = .matched ↔ confirmed check_e4ca6d605263_56 e :=
  matched_iff check_e4ca6d605263_56 e
example : tests check_e4ca6d605263_56 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
