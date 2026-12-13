import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第二条（节选）　本省行政区域内公安机关警务辅助人员招聘、使用、管理、监督和保障等工作适用本条例。
独立分句的直接适用与事项核对
-/
def check_0eed7c43ff5b_2 : Rule :=
  ⟨some "本省行政区域内", "公安机关警务辅助人员招聘、使用、管理、监督和保障等工作", .direct, "本条例", false⟩
theorem rule_0eed7c43ff5b_2 (e : Evidence) :
    review check_0eed7c43ff5b_2 e = expected check_0eed7c43ff5b_2 ↔ applies check_0eed7c43ff5b_2 e :=
  conclusion_iff check_0eed7c43ff5b_2 e
example : tests check_0eed7c43ff5b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第二条（节选）　本省行政区域内固体废物污染环境的防治及其监督管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_8be41f09ca4b_2 : Rule :=
  ⟨some "本省行政区域内", "固体废物污染环境的防治及其监督管理", .direct, "本条例", false⟩
theorem rule_8be41f09ca4b_2 (e : Evidence) :
    review check_8be41f09ca4b_2 e = expected check_8be41f09ca4b_2 ↔ applies check_8be41f09ca4b_2 e :=
  conclusion_iff check_8be41f09ca4b_2 e
example : tests check_8be41f09ca4b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第二条（节选）　本条例适用于省人民代表大会及其常务委员会制定、修改、废止、解释地方性法规；
独立分句的直接适用与事项核对
-/
def check_3f94a88eb82f_2 : Rule :=
  ⟨none, "省人民代表大会及其常务委员会制定、修改、废止、解释地方性法规", .direct, "本条例", false⟩
theorem rule_3f94a88eb82f_2 (e : Evidence) :
    review check_3f94a88eb82f_2 e = expected check_3f94a88eb82f_2 ↔ applies check_3f94a88eb82f_2 e :=
  conclusion_iff check_3f94a88eb82f_2 e
example : tests check_3f94a88eb82f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文节选
第四十六条（节选）　幼儿园和其他教育机构以及学校举办的短期培训班和非全日制在校学生的人身伤害事故预防与处理，参照本条例执行。
独立分句的参照执行与事项核对
-/
def check_df810be7c986_46 : Rule :=
  ⟨none, "幼儿园和其他教育机构以及学校举办的短期培训班和非全日制在校学生的人身伤害事故预防与处理", .byReference, "本条例执行", false⟩
theorem rule_df810be7c986_46 (e : Evidence) :
    review check_df810be7c986_46 e = expected check_df810be7c986_46 ↔ applies check_df810be7c986_46 e :=
  conclusion_iff check_df810be7c986_46 e
example : tests check_df810be7c986_46 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文节选
第五条（节选）　本条例适用于本省行政区域内广播电视的管理。
独立分句的直接适用与事项核对
-/
def check_375899f30040_5 : Rule :=
  ⟨some "本省行政区域内", "广播电视的管理", .direct, "本条例", false⟩
theorem rule_375899f30040_5 (e : Evidence) :
    review check_375899f30040_5 e = expected check_375899f30040_5 ↔ applies check_375899f30040_5 e :=
  conclusion_iff check_375899f30040_5 e
example : tests check_375899f30040_5 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《贵州省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adc7d1b5e9c
原文节选
第二条（节选）　本省行政区域内从事湿地保护、利用、修复及相关管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_e9596a42e5c3_2 : Rule :=
  ⟨some "本省行政区域内", "从事湿地保护、利用、修复及相关管理活动", .direct, "本条例", false⟩
theorem rule_e9596a42e5c3_2 (e : Evidence) :
    review check_e9596a42e5c3_2 e = expected check_e9596a42e5c3_2 ↔ applies check_e9596a42e5c3_2 e :=
  conclusion_iff check_e9596a42e5c3_2 e
example : tests check_e9596a42e5c3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《贵州省畜禽遗传资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196143e131f20dd
原文节选
第二条（节选）　在本省行政区域内从事畜禽遗传资源保护利用及其监督管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_41498039b0bb_2 : Rule :=
  ⟨some "在本省行政区域内", "从事畜禽遗传资源保护利用及其监督管理活动", .direct, "本条例", false⟩
theorem rule_41498039b0bb_2 (e : Evidence) :
    review check_41498039b0bb_2 e = expected check_41498039b0bb_2 ↔ applies check_41498039b0bb_2 e :=
  conclusion_iff check_41498039b0bb_2 e
example : tests check_41498039b0bb_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文节选
第二条（节选）　在本省行政区域内从事野生动物保护及相关活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_e5c89c2fbe26_2 : Rule :=
  ⟨some "在本省行政区域内", "从事野生动物保护及相关活动", .direct, "本条例", false⟩
theorem rule_e5c89c2fbe26_2 (e : Evidence) :
    review check_e5c89c2fbe26_2 e = expected check_e5c89c2fbe26_2 ↔ applies check_e5c89c2fbe26_2 e :=
  conclusion_iff check_e5c89c2fbe26_2 e
example : tests check_e5c89c2fbe26_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文节选
第二条（节选）　本条例适用于本省县级以上人民代表大会及其常务委员会，以及乡、民族乡、镇（以下称乡镇）人民代表大会对预算的审查监督。
独立分句的直接适用与事项核对
-/
def check_143ab9313683_2 : Rule :=
  ⟨none, "本省县级以上人民代表大会及其常务委员会，以及乡、民族乡、镇（以下称乡镇）人民代表大会对预算的审查监督", .direct, "本条例", false⟩
theorem rule_143ab9313683_2 (e : Evidence) :
    review check_143ab9313683_2 e = expected check_143ab9313683_2 ↔ applies check_143ab9313683_2 e :=
  conclusion_iff check_143ab9313683_2 e
example : tests check_143ab9313683_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
