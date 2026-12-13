import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《吉林省收费罚款没收财物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685005f2600c3c
原文节选
第二条（节选）　本条例适用于全省城乡一切社会性的收费、罚款、没收财物的活动，所有单位和个人都必须遵守。
本地文件明列的适用事项或地域
-/
def check_bc76a49b776c_2 : Rule :=
  ⟨none, "全省城乡一切社会性的收费、罚款、没收财物的活动，所有单位和个人都必须遵守", .direct, "本条例", false⟩
theorem rule_bc76a49b776c_2 (e : Evidence) :
    review check_bc76a49b776c_2 e = expected check_bc76a49b776c_2 ↔ applies check_bc76a49b776c_2 e :=
  conclusion_iff check_bc76a49b776c_2 e
example : tests check_bc76a49b776c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第二十七条（节选）　个人自采自用少量用作普通建筑材料的砂、石、粘土不适用本条例第二十五条和第二十六条的规定。
本地文件明列的不适用事项
-/
def check_14d6367da2ce_27 : Rule :=
  ⟨none, "个人自采自用少量用作普通建筑材料的砂、石、粘土", .exclude, "本条例第二十五条和第二十六条的规定", false⟩
theorem rule_14d6367da2ce_27 (e : Evidence) :
    review check_14d6367da2ce_27 e = expected check_14d6367da2ce_27 ↔ applies check_14d6367da2ce_27 e :=
  conclusion_iff check_14d6367da2ce_27 e
example : tests check_14d6367da2ce_27 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《吉林省职业教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e528a2242c
原文节选
第二条（节选）　本规定适用于本省行政区域内各级各类职业学校教育和除国家机关工作人员专门培训以外的各种形式的职业培训。
本地文件明列的适用事项或地域
-/
def check_828c7e744b38_2 : Rule :=
  ⟨some "本省行政区域内", "各级各类职业学校教育和除国家机关工作人员专门培训以外的各种形式的职业培训", .direct, "本规定", false⟩
theorem rule_828c7e744b38_2 (e : Evidence) :
    review check_828c7e744b38_2 e = expected check_828c7e744b38_2 ↔ applies check_828c7e744b38_2 e :=
  conclusion_iff check_828c7e744b38_2 e
example : tests check_828c7e744b38_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
