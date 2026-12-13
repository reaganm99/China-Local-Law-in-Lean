import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，以及其他相关立法活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_c2deb917b3d7_2 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，以及其他相关立法活动", .direct, "本条例", false⟩
theorem rule_c2deb917b3d7_2 (e : Evidence) :
    review check_c2deb917b3d7_2 e = expected check_c2deb917b3d7_2 ↔ applies check_c2deb917b3d7_2 e :=
  conclusion_iff check_c2deb917b3d7_2 e
example : tests check_c2deb917b3d7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第二条（节选）　本市行政区域内城市地下空间的开发利用及其相关监督管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_54790fd5b64a_2 : Rule :=
  ⟨some "本市行政区域内", "城市地下空间的开发利用及其相关监督管理活动", .direct, "本条例", false⟩
theorem rule_54790fd5b64a_2 (e : Evidence) :
    review check_54790fd5b64a_2 e = expected check_54790fd5b64a_2 ↔ applies check_54790fd5b64a_2 e :=
  conclusion_iff check_54790fd5b64a_2 e
example : tests check_54790fd5b64a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文节选
第二条（节选）　本条例适用于本市市区。
独立分句的直接适用与事项核对
-/
def check_17f102269b67_2 : Rule :=
  ⟨none, "本市市区", .direct, "本条例", false⟩
theorem rule_17f102269b67_2 (e : Evidence) :
    review check_17f102269b67_2 e = expected check_17f102269b67_2 ↔ applies check_17f102269b67_2 e :=
  conclusion_iff check_17f102269b67_2 e
example : tests check_17f102269b67_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《徐州市山林资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288713c03e8c
原文节选
第二条（节选）　本市行政区域内山林资源的培育和保护适用本条例。
独立分句的直接适用与事项核对
-/
def check_3c4888a1fbf9_2 : Rule :=
  ⟨some "本市行政区域内", "山林资源的培育和保护", .direct, "本条例", false⟩
theorem rule_3c4888a1fbf9_2 (e : Evidence) :
    review check_3c4888a1fbf9_2 e = expected check_3c4888a1fbf9_2 ↔ applies check_3c4888a1fbf9_2 e :=
  conclusion_iff check_3c4888a1fbf9_2 e
example : tests check_3c4888a1fbf9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《徐州市消防救援条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920
原文节选
第二条（节选）　本市行政区域内的火灾扑救和相关应急救援工作，适用本条例。
独立分句的直接适用与事项核对
-/
def check_352ab8a51149_2 : Rule :=
  ⟨some "本市行政区域内", "的火灾扑救和相关应急救援工作", .direct, "本条例", false⟩
theorem rule_352ab8a51149_2 (e : Evidence) :
    review check_352ab8a51149_2 e = expected check_352ab8a51149_2 ↔ applies check_352ab8a51149_2 e :=
  conclusion_iff check_352ab8a51149_2 e
example : tests check_352ab8a51149_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
