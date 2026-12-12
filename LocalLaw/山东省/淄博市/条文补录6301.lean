import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第二十条（节选）　如需变更或者撤销，应当按照法定程序提请职工代表大会重新审议通过。
明示办理依据核对
-/
def check_450c1c9ee4cc_20 : Rule :=
  ⟨"如需变更或者撤销，应当", false, "按照法定程序", "提请职工代表大会重新审议通过", .process, false⟩
theorem rule_450c1c9ee4cc_20 (e : Evidence) :
    review check_450c1c9ee4cc_20 e = .met ↔ observed check_450c1c9ee4cc_20 e :=
  met_iff check_450c1c9ee4cc_20 e
example : tests check_450c1c9ee4cc_20 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文节选
第二十四条（节选）　市、区县人民政府规划的产业功能区内的建设项目用地，在出让或者划拨前，文物行政部门应当按照权限组织或者报省文物行政部门组织考古调查、勘探、发掘，
明示办理依据核对
-/
def check_da961abc1585_24 : Rule :=
  ⟨"市、区县人民政府规划的产业功能区内的建设项目用地，在出让或者划拨前，文物行政部门应当", false, "按照权限", "组织或者报省文物行政部门组织考古调查、勘探、发掘", .power, false⟩
theorem rule_da961abc1585_24 (e : Evidence) :
    review check_da961abc1585_24 e = .met ↔ observed check_da961abc1585_24 e :=
  met_iff check_da961abc1585_24 e
example : tests check_da961abc1585_24 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文节选
第二十二条（节选）　国家机关办公建筑和大型公共建筑的所有权人或者使用权人应当按照规定对建筑能源利用效率进行测评和标识，
明示办理依据核对
-/
def check_9dc7230bb69a_22 : Rule :=
  ⟨"国家机关办公建筑和大型公共建筑的所有权人或者使用权人应当", false, "按照规定", "对建筑能源利用效率进行测评和标识", .rules, false⟩
theorem rule_9dc7230bb69a_22 (e : Evidence) :
    review check_9dc7230bb69a_22 e = .met ↔ observed check_9dc7230bb69a_22 e :=
  met_iff check_9dc7230bb69a_22 e
example : tests check_9dc7230bb69a_22 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
