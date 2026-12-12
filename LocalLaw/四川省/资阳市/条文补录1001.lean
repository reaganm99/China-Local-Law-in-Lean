import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_c5a06f06bd49_39 : Rule := ⟨"c5a06f06bd49_39", .criminal, "构成犯罪的"⟩
theorem rule_c5a06f06bd49_39 (x : Evidence) :
    review check_c5a06f06bd49_39 x = .criminal ↔ supported check_c5a06f06bd49_39 x :=
  supported_iff check_c5a06f06bd49_39 x
example : tests check_c5a06f06bd49_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第五十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_e2b28ad575cd_56 : Rule := ⟨"e2b28ad575cd_56", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_e2b28ad575cd_56 (x : Evidence) :
    review check_e2b28ad575cd_56 x = .follow ↔ supported check_e2b28ad575cd_56 x :=
  supported_iff check_e2b28ad575cd_56 x
example : tests check_e2b28ad575cd_56 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《资阳市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df012c261d0f
原文节选
第二十六条（节选）　对违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_7783ed141a44_26 : Rule := ⟨"7783ed141a44_26", .regulations, "对违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_7783ed141a44_26 (x : Evidence) :
    review check_7783ed141a44_26 x = .follow ↔ supported check_7783ed141a44_26 x :=
  supported_iff check_7783ed141a44_26 x
example : tests check_7783ed141a44_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《资阳市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df012c261d0f
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7783ed141a44_29 : Rule := ⟨"7783ed141a44_29", .criminal, "构成犯罪的"⟩
theorem rule_7783ed141a44_29 (x : Evidence) :
    review check_7783ed141a44_29 x = .criminal ↔ supported check_7783ed141a44_29 x :=
  supported_iff check_7783ed141a44_29 x
example : tests check_7783ed141a44_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《资阳市城区建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d269c7958
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_5652cb56fbaf_28 : Rule := ⟨"5652cb56fbaf_28", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_5652cb56fbaf_28 (x : Evidence) :
    review check_5652cb56fbaf_28 x = .follow ↔ supported check_5652cb56fbaf_28 x :=
  supported_iff check_5652cb56fbaf_28 x
example : tests check_5652cb56fbaf_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《资阳市城区建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d269c7958
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5652cb56fbaf_29 : Rule := ⟨"5652cb56fbaf_29", .criminal, "构成犯罪的"⟩
theorem rule_5652cb56fbaf_29 (x : Evidence) :
    review check_5652cb56fbaf_29 x = .criminal ↔ supported check_5652cb56fbaf_29 x :=
  supported_iff check_5652cb56fbaf_29 x
example : tests check_5652cb56fbaf_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《资阳市城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643fae9a33d2
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_be2d2b58c510_30 : Rule := ⟨"be2d2b58c510_30", .criminal, "构成犯罪的"⟩
theorem rule_be2d2b58c510_30 (x : Evidence) :
    review check_be2d2b58c510_30 x = .criminal ↔ supported check_be2d2b58c510_30 x :=
  supported_iff check_be2d2b58c510_30 x
example : tests check_be2d2b58c510_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_575e05332953_55 : Rule := ⟨"575e05332953_55", .criminal, "构成犯罪的"⟩
theorem rule_575e05332953_55 (x : Evidence) :
    review check_575e05332953_55 x = .criminal ↔ supported check_575e05332953_55 x :=
  supported_iff check_575e05332953_55 x
example : tests check_575e05332953_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《资阳市安岳石刻保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee8ca2ef4b6d
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6ddd552e21a3_30 : Rule := ⟨"6ddd552e21a3_30", .criminal, "构成犯罪的"⟩
theorem rule_6ddd552e21a3_30 (x : Evidence) :
    review check_6ddd552e21a3_30 x = .criminal ↔ supported check_6ddd552e21a3_30 x :=
  supported_iff check_6ddd552e21a3_30 x
example : tests check_6ddd552e21a3_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《资阳市安岳石刻保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee8ca2ef4b6d
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6ddd552e21a3_31 : Rule := ⟨"6ddd552e21a3_31", .criminal, "构成犯罪的"⟩
theorem rule_6ddd552e21a3_31 (x : Evidence) :
    review check_6ddd552e21a3_31 x = .criminal ↔ supported check_6ddd552e21a3_31 x :=
  supported_iff check_6ddd552e21a3_31 x
example : tests check_6ddd552e21a3_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《资阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8467c397cbfe_33 : Rule := ⟨"8467c397cbfe_33", .criminal, "构成犯罪的"⟩
theorem rule_8467c397cbfe_33 (x : Evidence) :
    review check_8467c397cbfe_33 x = .criminal ↔ supported check_8467c397cbfe_33 x :=
  supported_iff check_8467c397cbfe_33 x
example : tests check_8467c397cbfe_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
