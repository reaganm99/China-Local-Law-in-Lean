import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第七十五条（节选）　按照本条例规定实施行政处罚的，市城市管理部门应当制定行政处罚裁量标准，通过政府网站等向社会公布，并报市人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_28ac0bec9152_75 : Rule :=
  ⟨"按照本条例规定实施行政处罚的，市城市管理部门应当制定行政处罚裁量标准，通过政府网站等向社会公布，并报", "市人民代表大会常务委员会", .standing⟩
theorem rule_28ac0bec9152_75 (e : Evidence) :
    review check_28ac0bec9152_75 e = .matched ↔ confirmed check_28ac0bec9152_75 e :=
  matched_iff check_28ac0bec9152_75 e
example : tests check_28ac0bec9152_75 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
