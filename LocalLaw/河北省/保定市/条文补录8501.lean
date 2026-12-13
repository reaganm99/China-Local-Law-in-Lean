import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第二条（节选）　高新区范围内的规划、建设、管理、服务及相关活动适用本条例。
直接适用与事项核对
-/
def check_06886133f445_2 : Rule :=
  ⟨none, "高新区范围内的规划、建设、管理、服务及相关活动", .direct, "本条例", false⟩
theorem rule_06886133f445_2 (e : Evidence) :
    review check_06886133f445_2 e = expected check_06886133f445_2 ↔ applies check_06886133f445_2 e :=
  conclusion_iff check_06886133f445_2 e
example : tests check_06886133f445_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第三十九条（节选）　市人民政府确定由高新区管委会实行管理的其他区域，参照本条例执行。
参照执行与事项核对
-/
def check_06886133f445_39 : Rule :=
  ⟨none, "市人民政府确定由高新区管委会实行管理的其他区域", .byReference, "本条例执行", false⟩
theorem rule_06886133f445_39 (e : Evidence) :
    review check_06886133f445_39 e = expected check_06886133f445_39 ↔ applies check_06886133f445_39 e :=
  conclusion_iff check_06886133f445_39 e
example : tests check_06886133f445_39 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第二条（节选）　本条例适用于本行政区域内中小学校、幼儿园的规划、建设。
直接适用与事项核对
-/
def check_8fee1b776d0f_2 : Rule :=
  ⟨none, "本行政区域内中小学校、幼儿园的规划、建设", .direct, "本条例", false⟩
theorem rule_8fee1b776d0f_2 (e : Evidence) :
    review check_8fee1b776d0f_2 e = expected check_8fee1b776d0f_2 ↔ applies check_8fee1b776d0f_2 e :=
  conclusion_iff check_8fee1b776d0f_2 e
example : tests check_8fee1b776d0f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《保定市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
原文节选
第四十六条（节选）　县级工业遗产的认定、保护与利用，参照本条例的有关规定执行。
参照执行与事项核对
-/
def check_0f896e9abd33_46 : Rule :=
  ⟨none, "县级工业遗产的认定、保护与利用", .byReference, "本条例的有关规定执行", true⟩
theorem rule_0f896e9abd33_46 (e : Evidence) :
    review check_0f896e9abd33_46 e = expected check_0f896e9abd33_46 ↔ applies check_0f896e9abd33_46 e :=
  conclusion_iff check_0f896e9abd33_46 e
example : tests check_0f896e9abd33_46 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第二条（节选）　外卖配送等点到点直接送达物品的活动，不适用本条例。
排除适用与事项核对
-/
def check_21a3c99fbc5d_2 : Rule :=
  ⟨none, "外卖配送等点到点直接送达物品的活动", .exclude, "本条例", false⟩
theorem rule_21a3c99fbc5d_2 (e : Evidence) :
    review check_21a3c99fbc5d_2 e = expected check_21a3c99fbc5d_2 ↔ applies check_21a3c99fbc5d_2 e :=
  conclusion_iff check_21a3c99fbc5d_2 e
example : tests check_21a3c99fbc5d_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《保定市清西陵保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e0ecf163bae
原文节选
第二条（节选）　本条例适用于清西陵陵区的保护和管理等活动。
直接适用与事项核对
-/
def check_4166e0b9b397_2 : Rule :=
  ⟨none, "清西陵陵区的保护和管理等活动", .direct, "本条例", false⟩
theorem rule_4166e0b9b397_2 (e : Evidence) :
    review check_4166e0b9b397_2 e = expected check_4166e0b9b397_2 ↔ applies check_4166e0b9b397_2 e :=
  conclusion_iff check_4166e0b9b397_2 e
example : tests check_4166e0b9b397_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第二条（节选）　本条例适用于本行政区域内白洋淀上游生态环境保护、修复和管理等活动。
直接适用与事项核对
-/
def check_78435a9a53f3_2 : Rule :=
  ⟨none, "本行政区域内白洋淀上游生态环境保护、修复和管理等活动", .direct, "本条例", false⟩
theorem rule_78435a9a53f3_2 (e : Evidence) :
    review check_78435a9a53f3_2 e = expected check_78435a9a53f3_2 ↔ applies check_78435a9a53f3_2 e :=
  conclusion_iff check_78435a9a53f3_2 e
example : tests check_78435a9a53f3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《保定市白石山景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb4102cd5467
原文节选
第二条（节选）　白石山景区的规划、建设、保护和管理等活动适用本条例。
直接适用与事项核对
-/
def check_0fd1376cb0b7_2 : Rule :=
  ⟨none, "白石山景区的规划、建设、保护和管理等活动", .direct, "本条例", false⟩
theorem rule_0fd1376cb0b7_2 (e : Evidence) :
    review check_0fd1376cb0b7_2 e = expected check_0fd1376cb0b7_2 ↔ applies check_0fd1376cb0b7_2 e :=
  conclusion_iff check_0fd1376cb0b7_2 e
example : tests check_0fd1376cb0b7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
