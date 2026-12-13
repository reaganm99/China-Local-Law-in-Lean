import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《岳阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963bec754ac2
原文节选
第二条（节选）　岳阳市城市规划区范围内历史文化名城的规划、保护、利用和管理，适用本条例。
直接适用与事项核对
-/
def check_6327cbbf263b_2 : Rule :=
  ⟨none, "岳阳市城市规划区范围内历史文化名城的规划、保护、利用和管理", .direct, "本条例", false⟩
theorem rule_6327cbbf263b_2 (e : Evidence) :
    review check_6327cbbf263b_2 e = expected check_6327cbbf263b_2 ↔ applies check_6327cbbf263b_2 e :=
  conclusion_iff check_6327cbbf263b_2 e
example : tests check_6327cbbf263b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文节选
第二条（节选）　本条例适用于保护区自然环境和自然资源的保护、管理、利用及其相关活动。
直接适用与事项核对
-/
def check_6c24c17b7428_2 : Rule :=
  ⟨none, "保护区自然环境和自然资源的保护、管理、利用及其相关活动", .direct, "本条例", false⟩
theorem rule_6c24c17b7428_2 (e : Evidence) :
    review check_6c24c17b7428_2 e = expected check_6c24c17b7428_2 ↔ applies check_6c24c17b7428_2 e :=
  conclusion_iff check_6c24c17b7428_2 e
example : tests check_6c24c17b7428_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《岳阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec9e52cb
原文节选
第三十二条（节选）　街道办事处管辖范围内的住房建设管理以及国有农场、林场、渔场内的住房建设管理，参照本条例执行。
参照执行与事项核对
-/
def check_381442d90b91_32 : Rule :=
  ⟨none, "街道办事处管辖范围内的住房建设管理以及国有农场、林场、渔场内的住房建设管理", .byReference, "本条例执行", false⟩
theorem rule_381442d90b91_32 (e : Evidence) :
    review check_381442d90b91_32 e = expected check_381442d90b91_32 ↔ applies check_381442d90b91_32 e :=
  conclusion_iff check_381442d90b91_32 e
example : tests check_381442d90b91_32 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
原文节选
第二条（节选）　市、县（市、区）城市规划区规划建设用地范围内停车设施的规划、建设、管理和机动车停放管理适用本条例。
直接适用与事项核对
-/
def check_32942594e3c1_2 : Rule :=
  ⟨none, "市、县（市、区）城市规划区规划建设用地范围内停车设施的规划、建设、管理和机动车停放管理", .direct, "本条例", false⟩
theorem rule_32942594e3c1_2 (e : Evidence) :
    review check_32942594e3c1_2 e = expected check_32942594e3c1_2 ↔ applies check_32942594e3c1_2 e :=
  conclusion_iff check_32942594e3c1_2 e
example : tests check_32942594e3c1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
