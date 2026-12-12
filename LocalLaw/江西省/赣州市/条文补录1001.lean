import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《赣州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1b00d41c57791
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_49e04f2055dd_29 : Rule := ⟨"49e04f2055dd_29", .criminal, "构成犯罪的"⟩
theorem rule_49e04f2055dd_29 (x : Evidence) :
    review check_49e04f2055dd_29 x = .criminal ↔ supported check_49e04f2055dd_29 x :=
  supported_iff check_49e04f2055dd_29 x
example : tests check_49e04f2055dd_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《赣州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
原文节选
第四十一条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7c48223a669e_41 : Rule := ⟨"7c48223a669e_41", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_7c48223a669e_41 (x : Evidence) :
    review check_7c48223a669e_41 x = .criminal ↔ supported check_7c48223a669e_41 x :=
  supported_iff check_7c48223a669e_41 x
example : tests check_7c48223a669e_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《赣州市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a38315d914e2f
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_393ad164f86e_20 : Rule := ⟨"393ad164f86e_20", .criminal, "构成犯罪的"⟩
theorem rule_393ad164f86e_20 (x : Evidence) :
    review check_393ad164f86e_20 x = .criminal ↔ supported check_393ad164f86e_20 x :=
  supported_iff check_393ad164f86e_20 x
example : tests check_393ad164f86e_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a65a7667c67c_44 : Rule := ⟨"a65a7667c67c_44", .criminal, "构成犯罪的"⟩
theorem rule_a65a7667c67c_44 (x : Evidence) :
    review check_a65a7667c67c_44 x = .criminal ↔ supported check_a65a7667c67c_44 x :=
  supported_iff check_a65a7667c67c_44 x
example : tests check_a65a7667c67c_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
