import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《江苏省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf44d58f1141
原文节选
第三十二条（节选）　企业民主管理中有关平等协商和集体合同适用《江苏省集体合同条例》。
文内指定范围与直接适用
-/
def check_ae37a3ab3520_32 : Rule :=
  ⟨none, "企业民主管理中有关平等协商和集体合同", .direct, "《江苏省集体合同条例》", false⟩
theorem rule_ae37a3ab3520_32 (e : Evidence) :
    review check_ae37a3ab3520_32 e = expected check_ae37a3ab3520_32 ↔ applies check_ae37a3ab3520_32 e :=
  conclusion_iff check_ae37a3ab3520_32 e
example : tests check_ae37a3ab3520_32 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第六十五条（节选）　本省行政区域内的示范区协调区（昆山市锦溪镇、淀山湖镇、周庄镇）推进长三角生态绿色一体化高质量发展的相关活动，参照适用本条例。
文内指定范围与参照适用
-/
def check_49cd1e9671ef_65 : Rule :=
  ⟨none, "本省行政区域内的示范区协调区（昆山市锦溪镇、淀山湖镇、周庄镇）推进长三角生态绿色一体化高质量发展的相关活动", .byReference, "本条例", false⟩
theorem rule_49cd1e9671ef_65 (e : Evidence) :
    review check_49cd1e9671ef_65 e = expected check_49cd1e9671ef_65 ↔ applies check_49cd1e9671ef_65 e :=
  conclusion_iff check_49cd1e9671ef_65 e
example : tests check_49cd1e9671ef_65 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第四十四条（节选）　企业、事业单位内部的分厂、车间或者其他内设单位的工会主席、副主席、委员的权利和义务，适用本办法关于企业、事业单位工会主席、副主席、委员的规定。
文内指定范围与直接适用
-/
def check_7c677d2a6b44_44 : Rule :=
  ⟨none, "企业、事业单位内部的分厂、车间或者其他内设单位的工会主席、副主席、委员的权利和义务", .direct, "本办法关于企业、事业单位工会主席、副主席、委员的规定", false⟩
theorem rule_7c677d2a6b44_44 (e : Evidence) :
    review check_7c677d2a6b44_44 e = expected check_7c677d2a6b44_44 ↔ applies check_7c677d2a6b44_44 e :=
  conclusion_iff check_7c677d2a6b44_44 e
example : tests check_7c677d2a6b44_44 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
