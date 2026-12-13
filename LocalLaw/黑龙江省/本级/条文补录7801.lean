import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文节选
第十五条（节选）　省农垦中级人民法院、省人民检察院农垦分院，省林区中级人民法院、省人民检察院林区分院，哈尔滨铁路运输中级法院、省人民检察院哈尔滨铁路运输分院制定的规范性文件报送省人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_f488c3c61add_15 : Rule :=
  ⟨"省农垦中级人民法院、省人民检察院农垦分院，省林区中级人民法院、省人民检察院林区分院，哈尔滨铁路运输中级法院、省人民检察院哈尔滨铁路运输分院制定的规范性文件报送", "省人民代表大会常务委员会", .standing⟩
theorem rule_f488c3c61add_15 (e : Evidence) :
    review check_f488c3c61add_15 e = .matched ↔ confirmed check_f488c3c61add_15 e :=
  matched_iff check_f488c3c61add_15 e
example : tests check_f488c3c61add_15 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
