import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《三沙市人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dbb52c4097ab9
原文节选
第三条（节选）　市人大常委会对权限范围内的本市国家机关工作人员的任命、免职、撤职、推选或者决定代理职务以及接受辞职，适用本规定。
直接适用与事项核对
-/
def check_6d38f7a3b3a0_3 : Rule :=
  ⟨none, "市人大常委会对权限范围内的本市国家机关工作人员的任命、免职、撤职、推选或者决定代理职务以及接受辞职", .direct, "本规定", false⟩
theorem rule_6d38f7a3b3a0_3 (e : Evidence) :
    review check_6d38f7a3b3a0_3 e = expected check_6d38f7a3b3a0_3 ↔ applies check_6d38f7a3b3a0_3 e :=
  conclusion_iff check_6d38f7a3b3a0_3 e
example : tests check_6d38f7a3b3a0_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第六十七条（节选）　市人民代表大会及其常务委员会作出的法规性决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_31c058ae6067_67 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出的法规性决定", .direct, "本条例的有关规定", true⟩
theorem rule_31c058ae6067_67 (e : Evidence) :
    review check_31c058ae6067_67 e = expected check_31c058ae6067_67 ↔ applies check_31c058ae6067_67 e :=
  conclusion_iff check_31c058ae6067_67 e
example : tests check_31c058ae6067_67 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《三沙市西沙群岛水资源节约与保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30846457129d
原文节选
第二条（节选）　在本市西沙群岛及其海域进行水资源开发、利用、节约、保护活动，适用本规定。
直接适用与事项核对
-/
def check_625b6affa2c4_2 : Rule :=
  ⟨none, "在本市西沙群岛及其海域进行水资源开发、利用、节约、保护活动", .direct, "本规定", false⟩
theorem rule_625b6affa2c4_2 (e : Evidence) :
    review check_625b6affa2c4_2 e = expected check_625b6affa2c4_2 ↔ applies check_625b6affa2c4_2 e :=
  conclusion_iff check_625b6affa2c4_2 e
example : tests check_625b6affa2c4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《三沙市西沙群岛水资源节约与保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30846457129d
原文节选
第三十二条（节选）　三沙市其他岛礁水资源管理参照本规定执行。
参照执行与事项核对
-/
def check_625b6affa2c4_32 : Rule :=
  ⟨none, "三沙市其他岛礁水资源管理", .byReference, "本规定执行", false⟩
theorem rule_625b6affa2c4_32 (e : Evidence) :
    review check_625b6affa2c4_32 e = expected check_625b6affa2c4_32 ↔ applies check_625b6affa2c4_32 e :=
  conclusion_iff check_625b6affa2c4_32 e
example : tests check_625b6affa2c4_32 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《三沙市西沙群岛海龟保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d42c206ea272a
原文节选
第二十九条（节选）　在本市其他岛礁及其周边海域从事海龟保护及相关活动，可以参照本规定执行。
可选参照与事项核对
-/
def check_3158c292a873_29 : Rule :=
  ⟨none, "在本市其他岛礁及其周边海域从事海龟保护及相关活动", .optional, "本规定执行", false⟩
theorem rule_3158c292a873_29 (e : Evidence) :
    review check_3158c292a873_29 e = expected check_3158c292a873_29 ↔ applies check_3158c292a873_29 e :=
  conclusion_iff check_3158c292a873_29 e
example : tests check_3158c292a873_29 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《三沙市西沙群岛爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d263fc73980
原文节选
第二条（节选）　本办法适用于西沙群岛及其海域的爱国卫生工作。
直接适用与事项核对
-/
def check_42d0ff8b8187_2 : Rule :=
  ⟨none, "西沙群岛及其海域的爱国卫生工作", .direct, "本办法", false⟩
theorem rule_42d0ff8b8187_2 (e : Evidence) :
    review check_42d0ff8b8187_2 e = expected check_42d0ff8b8187_2 ↔ applies check_42d0ff8b8187_2 e :=
  conclusion_iff check_42d0ff8b8187_2 e
example : tests check_42d0ff8b8187_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《三沙市西沙群岛爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d263fc73980
原文节选
第二十八条（节选）　三沙市其他岛礁爱国卫生管理参照本办法执行。
参照执行与事项核对
-/
def check_42d0ff8b8187_28 : Rule :=
  ⟨none, "三沙市其他岛礁爱国卫生管理", .byReference, "本办法执行", false⟩
theorem rule_42d0ff8b8187_28 (e : Evidence) :
    review check_42d0ff8b8187_28 e = expected check_42d0ff8b8187_28 ↔ applies check_42d0ff8b8187_28 e :=
  conclusion_iff check_42d0ff8b8187_28 e
example : tests check_42d0ff8b8187_28 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
