import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《四川省《中华人民共和国城市居民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173503614671cd6
原文节选
第十七条（节选）　居民小组的设立、撤销或调整范围，由居民委员会提出，经居民小组讨论同意，报所在地街道办事处备案。
备案报送路径与载明机关
-/
def check_28a1b24ab163_17 : Rule :=
  ⟨"居民小组的设立、撤销或调整范围，由居民委员会提出，经居民小组讨论同意，报", "所在地街道办事处", .office⟩
theorem rule_28a1b24ab163_17 (e : Evidence) :
    review check_28a1b24ab163_17 e = .matched ↔ confirmed check_28a1b24ab163_17 e :=
  matched_iff check_28a1b24ab163_17 e
example : tests check_28a1b24ab163_17 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched] := by rfl

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文节选
第十一条（节选）　省人民代表大会常务委员会任命的国家机关工作人员，在任期内死亡的，其职务自然免除，由原提请任命的机关报省人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_18882679a19f_11 : Rule :=
  ⟨"省人民代表大会常务委员会任命的国家机关工作人员，在任期内死亡的，其职务自然免除，由原提请任命的机关报", "省人民代表大会常务委员会", .standing⟩
theorem rule_18882679a19f_11 (e : Evidence) :
    review check_18882679a19f_11 e = .matched ↔ confirmed check_18882679a19f_11 e :=
  matched_iff check_18882679a19f_11 e
example : tests check_18882679a19f_11 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《四川省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e4f8660b
原文节选
第九条（节选）　4.村民委员会予以公布，并报乡（镇）人民政府备案。
备案报送路径与载明机关
-/
def check_818dbe345820_9 : Rule :=
  ⟨"4.村民委员会予以公布，并报", "乡（镇）人民政府", .government⟩
theorem rule_818dbe345820_9 (e : Evidence) :
    review check_818dbe345820_9 e = .matched ↔ confirmed check_818dbe345820_9 e :=
  matched_iff check_818dbe345820_9 e
example : tests check_818dbe345820_9 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
