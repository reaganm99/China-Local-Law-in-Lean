import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《海南省涉企行政检查条例（试行）》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a15a1b8c2bf4
原文节选
第二十八条（节选）　对个体工商户、农民专业合作社（联合社）、民办非企业单位和社会团体等的行政检查，参照适用本条例。
文内指定范围与参照适用
-/
def check_ea681ae97780_28 : Rule :=
  ⟨none, "对个体工商户、农民专业合作社（联合社）、民办非企业单位和社会团体等的行政检查", .byReference, "本条例", false⟩
theorem rule_ea681ae97780_28 (e : Evidence) :
    review check_ea681ae97780_28 e = expected check_ea681ae97780_28 ↔ applies check_ea681ae97780_28 e :=
  conclusion_iff check_ea681ae97780_28 e
example : tests check_ea681ae97780_28 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《海南省规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018272b156915c6d
原文节选
第二条（节选）　省人民政府和有规章制定权的市人民政府制定的规章（以下简称规章），对违反行政管理秩序的行为设定罚款的限额，适用本规定。
文内指定范围与直接适用
-/
def check_22b3a6690805_2 : Rule :=
  ⟨none, "省人民政府和有规章制定权的市人民政府制定的规章（以下简称规章），对违反行政管理秩序的行为设定罚款的限额", .direct, "本规定", false⟩
theorem rule_22b3a6690805_2 (e : Evidence) :
    review check_22b3a6690805_2 e = expected check_22b3a6690805_2 ↔ applies check_22b3a6690805_2 e :=
  conclusion_iff check_22b3a6690805_2 e
example : tests check_22b3a6690805_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第四十九条（节选）　在海南自由贸易港登记的航行港澳航线的船舶参照适用本条例。
文内指定范围与参照适用
-/
def check_b4a055744cc3_49 : Rule :=
  ⟨none, "在海南自由贸易港登记的航行港澳航线的船舶", .byReference, "本条例", false⟩
theorem rule_b4a055744cc3_49 (e : Evidence) :
    review check_b4a055744cc3_49 e = expected check_b4a055744cc3_49 ↔ applies check_b4a055744cc3_49 e :=
  conclusion_iff check_b4a055744cc3_49 e
example : tests check_b4a055744cc3_49 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
