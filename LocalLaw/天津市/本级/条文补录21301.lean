import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《天津市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392
原文节选
第四十一条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织开展法律援助工作，参照适用本规定。
文内指定范围与参照适用
-/
def check_8a4910fa2c92_41 : Rule :=
  ⟨none, "工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织开展法律援助工作", .byReference, "本规定", false⟩
theorem rule_8a4910fa2c92_41 (e : Evidence) :
    review check_8a4910fa2c92_41 e = expected check_8a4910fa2c92_41 ↔ applies check_8a4910fa2c92_41 e :=
  conclusion_iff check_8a4910fa2c92_41 e
example : tests check_8a4910fa2c92_41 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第七十三条（节选）　本市油料、食用植物油的安全保障工作参照适用本条例。
文内指定范围与参照适用
-/
def check_23a30bbbffe6_73 : Rule :=
  ⟨none, "本市油料、食用植物油的安全保障工作", .byReference, "本条例", false⟩
theorem rule_23a30bbbffe6_73 (e : Evidence) :
    review check_23a30bbbffe6_73 e = expected check_23a30bbbffe6_73 ↔ applies check_23a30bbbffe6_73 e :=
  conclusion_iff check_23a30bbbffe6_73 e
example : tests check_23a30bbbffe6_73 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第五十三条（节选）　本市纳入滨海新区国土空间规划的其他区域，参照适用本条例的相关规定。
文内指定范围与参照适用
-/
def check_3cc4e70e5bb8_53 : Rule :=
  ⟨none, "本市纳入滨海新区国土空间规划的其他区域", .byReference, "本条例的相关规定", true⟩
theorem rule_3cc4e70e5bb8_53 (e : Evidence) :
    review check_3cc4e70e5bb8_53 e = expected check_3cc4e70e5bb8_53 ↔ applies check_3cc4e70e5bb8_53 e :=
  conclusion_iff check_3cc4e70e5bb8_53 e
example : tests check_3cc4e70e5bb8_53 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

end LocalLaw.Supplement
