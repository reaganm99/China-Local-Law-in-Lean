import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《浙江省人民代表大会常务委员会关于政府规章设定罚款限额的规定》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c03f327b2a
原文节选
第二条（节选）　省人民政府、设区的市人民政府规章依法对违反行政管理秩序的行为设定罚款的限额，适用本规定。
文内指定范围与直接适用
-/
def check_b8df2c8b4fc3_2 : Rule :=
  ⟨none, "省人民政府、设区的市人民政府规章依法对违反行政管理秩序的行为设定罚款的限额", .direct, "本规定", false⟩
theorem rule_b8df2c8b4fc3_2 (e : Evidence) :
    review check_b8df2c8b4fc3_2 e = expected check_b8df2c8b4fc3_2 ↔ applies check_b8df2c8b4fc3_2 e :=
  conclusion_iff check_b8df2c8b4fc3_2 e
example : tests check_b8df2c8b4fc3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第六十五条（节选）　本省行政区域内的示范区协调区（嘉兴市秀洲区王江泾镇、油车港镇）推进长三角生态绿色一体化高质量发展的相关活动，参照适用本条例。
文内指定范围与参照适用
-/
def check_e6b96dfa6709_65 : Rule :=
  ⟨none, "本省行政区域内的示范区协调区（嘉兴市秀洲区王江泾镇、油车港镇）推进长三角生态绿色一体化高质量发展的相关活动", .byReference, "本条例", false⟩
theorem rule_e6b96dfa6709_65 (e : Evidence) :
    review check_e6b96dfa6709_65 e = expected check_e6b96dfa6709_65 ↔ applies check_e6b96dfa6709_65 e :=
  conclusion_iff check_e6b96dfa6709_65 e
example : tests check_e6b96dfa6709_65 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第五十条（节选）　全部使用财政资金的事业单位、团体组织的办公建筑，适用本条例关于国家机关办公建筑的规定。
文内指定范围与直接适用
-/
def check_1084ab218d70_50 : Rule :=
  ⟨none, "全部使用财政资金的事业单位、团体组织的办公建筑", .direct, "本条例关于国家机关办公建筑的规定", false⟩
theorem rule_1084ab218d70_50 (e : Evidence) :
    review check_1084ab218d70_50 e = expected check_1084ab218d70_50 ↔ applies check_1084ab218d70_50 e :=
  conclusion_iff check_1084ab218d70_50 e
example : tests check_1084ab218d70_50 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
