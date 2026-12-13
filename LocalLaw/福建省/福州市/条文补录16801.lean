import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规以及常务委员会审查市人民政府报请备案的规章，适用本条例。
独立分句的直接适用与事项核对
-/
def check_9a18f0e06cd7_2 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规以及常务委员会审查市人民政府报请备案的规章", .direct, "本条例", false⟩
theorem rule_9a18f0e06cd7_2 (e : Evidence) :
    review check_9a18f0e06cd7_2 e = expected check_9a18f0e06cd7_2 ↔ applies check_9a18f0e06cd7_2 e :=
  conclusion_iff check_9a18f0e06cd7_2 e
example : tests check_9a18f0e06cd7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《福州市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175725471de42e9
原文节选
第二条（节选）　福州市人民代表大会常务委员会（以下简称市人大常委会）任免、决定任免、批准任免、推选代理、决定代理、通过人选、接受辞职以及撤销职务等事项，适用本条例。
独立分句的直接适用与事项核对
-/
def check_06b594e3f5ab_2 : Rule :=
  ⟨none, "福州市人民代表大会常务委员会（以下简称市人大常委会）任免、决定任免、批准任免、推选代理、决定代理、通过人选、接受辞职以及撤销职务等事项", .direct, "本条例", false⟩
theorem rule_06b594e3f5ab_2 (e : Evidence) :
    review check_06b594e3f5ab_2 e = expected check_06b594e3f5ab_2 ↔ applies check_06b594e3f5ab_2 e :=
  conclusion_iff check_06b594e3f5ab_2 e
example : tests check_06b594e3f5ab_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第二条（节选）　福州历史文化名城的规划、保护、利用和管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_25f57fdafde8_2 : Rule :=
  ⟨none, "福州历史文化名城的规划、保护、利用和管理", .direct, "本条例", false⟩
theorem rule_25f57fdafde8_2 (e : Evidence) :
    review check_25f57fdafde8_2 e = expected check_25f57fdafde8_2 ↔ applies check_25f57fdafde8_2 e :=
  conclusion_iff check_25f57fdafde8_2 e
example : tests check_25f57fdafde8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文节选
第二条（节选）　本条例适用于本市鼓楼区、台江区、仓山区、晋安区、马尾区、长乐区的养犬行为以及相关管理活动。
独立分句的直接适用与事项核对
-/
def check_a9d12d9a9870_2 : Rule :=
  ⟨none, "本市鼓楼区、台江区、仓山区、晋安区、马尾区、长乐区的养犬行为以及相关管理活动", .direct, "本条例", false⟩
theorem rule_a9d12d9a9870_2 (e : Evidence) :
    review check_a9d12d9a9870_2 e = expected check_a9d12d9a9870_2 ↔ applies check_a9d12d9a9870_2 e :=
  conclusion_iff check_a9d12d9a9870_2 e
example : tests check_a9d12d9a9870_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第二条（节选）　在中华人民共和国福州海事局（以下简称海事管理机构）管辖的海域和相关水域从事航行、停泊、作业、搜救以及其他与海上交通安全有关的活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_229fb5a4feb6_2 : Rule :=
  ⟨none, "在中华人民共和国福州海事局（以下简称海事管理机构）管辖的海域和相关水域从事航行、停泊、作业、搜救以及其他与海上交通安全有关的活动", .direct, "本条例", false⟩
theorem rule_229fb5a4feb6_2 (e : Evidence) :
    review check_229fb5a4feb6_2 e = expected check_229fb5a4feb6_2 ↔ applies check_229fb5a4feb6_2 e :=
  conclusion_iff check_229fb5a4feb6_2 e
example : tests check_229fb5a4feb6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
原文节选
第二条（节选）　本条例适用于福州长乐国际机场(以下简称机场)规划用地区域保护、净空区域保护、电磁环境区域保护。
独立分句的直接适用与事项核对
-/
def check_e74110da441e_2 : Rule :=
  ⟨none, "福州长乐国际机场(以下简称机场)规划用地区域保护、净空区域保护、电磁环境区域保护", .direct, "本条例", false⟩
theorem rule_e74110da441e_2 (e : Evidence) :
    review check_e74110da441e_2 e = expected check_e74110da441e_2 ↔ applies check_e74110da441e_2 e :=
  conclusion_iff check_e74110da441e_2 e
example : tests check_e74110da441e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
