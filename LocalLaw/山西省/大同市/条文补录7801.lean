import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文节选
第二十六条（节选）　在任职期间逝世的，由原提请任命的机关及时报市人大常委会备案。
备案报送路径与载明机关
-/
def check_9fe493ce44e8_26 : Rule :=
  ⟨"在任职期间逝世的，由原提请任命的机关及时报", "市人大常委会", .standing⟩
theorem rule_9fe493ce44e8_26 (e : Evidence) :
    review check_9fe493ce44e8_26 e = .matched ↔ confirmed check_9fe493ce44e8_26 e :=
  matched_iff check_9fe493ce44e8_26 e
example : tests check_9fe493ce44e8_26 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文节选
第三十条（节选）　撤销后，报市人民代表大会备案。
备案报送路径与载明机关
-/
def check_9fe493ce44e8_30 : Rule :=
  ⟨"撤销后，报", "市人民代表大会", .assembly⟩
theorem rule_9fe493ce44e8_30 (e : Evidence) :
    review check_9fe493ce44e8_30 e = .matched ↔ confirmed check_9fe493ce44e8_30 e :=
  matched_iff check_9fe493ce44e8_30 e
example : tests check_9fe493ce44e8_30 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文节选
第三十二条（节选）　撤销后，报市人民代表大会备案。
备案报送路径与载明机关
-/
def check_9fe493ce44e8_32 : Rule :=
  ⟨"撤销后，报", "市人民代表大会", .assembly⟩
theorem rule_9fe493ce44e8_32 (e : Evidence) :
    review check_9fe493ce44e8_32 e = .matched ↔ confirmed check_9fe493ce44e8_32 e :=
  matched_iff check_9fe493ce44e8_32 e
example : tests check_9fe493ce44e8_32 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
