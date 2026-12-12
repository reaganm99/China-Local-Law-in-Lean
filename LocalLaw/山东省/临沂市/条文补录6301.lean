import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第十四条（节选）　市、县行业主管部门应当按照各自职责会同城乡规划主管部门，
明示办理依据核对
-/
def check_d85671a16a8c_14 : Rule :=
  ⟨"市、县行业主管部门应当", false, "按照各自职责", "会同城乡规划主管部门", .division, false⟩
theorem rule_d85671a16a8c_14 (e : Evidence) :
    review check_d85671a16a8c_14 e = .met ↔ observed check_d85671a16a8c_14 e :=
  met_iff check_d85671a16a8c_14 e
example : tests check_d85671a16a8c_14 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文节选
第三十九条（节选）　车站、影剧院、商场、公园、广场等公共场所的广告设施和公共交通工具的广告介质应当按照规定刊播公益广告。
明示办理依据核对
-/
def check_73eaa93fea6d_39 : Rule :=
  ⟨"车站、影剧院、商场、公园、广场等公共场所的广告设施和公共交通工具的广告介质应当", false, "按照规定", "刊播公益广告", .rules, false⟩
theorem rule_73eaa93fea6d_39 (e : Evidence) :
    review check_73eaa93fea6d_39 e = .met ↔ observed check_73eaa93fea6d_39 e :=
  met_iff check_73eaa93fea6d_39 e
example : tests check_73eaa93fea6d_39 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《临沂市电力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019513209e361e31
原文节选
第十三条（节选）　电力工程与公用工程、绿化工程和其他工程在新建、改建或者扩建中相互妨碍时，双方单位应当按照有关规定协商，
明示办理依据核对
-/
def check_a47a0798b4f2_13 : Rule :=
  ⟨"电力工程与公用工程、绿化工程和其他工程在新建、改建或者扩建中相互妨碍时，双方单位应当", false, "按照有关规定", "协商", .rules, false⟩
theorem rule_a47a0798b4f2_13 (e : Evidence) :
    review check_a47a0798b4f2_13 e = .met ↔ observed check_a47a0798b4f2_13 e :=
  met_iff check_a47a0798b4f2_13 e
example : tests check_a47a0798b4f2_13 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
