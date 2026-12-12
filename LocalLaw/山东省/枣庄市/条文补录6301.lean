import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第十一条（节选）　对于信用记录良好的企业，可以按照规定降低涉企保证金比例或者分期收缴。
可选办理依据核对
-/
def check_41a42e14d482_11 : Rule :=
  ⟨"对于信用记录良好的企业，可以", true, "按照规定", "降低涉企保证金比例或者分期收缴", .rules, false⟩
theorem rule_41a42e14d482_11 (e : Evidence) :
    review check_41a42e14d482_11 e = .met ↔ observed check_41a42e14d482_11 e :=
  met_iff check_41a42e14d482_11 e
example : tests check_41a42e14d482_11 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第三十三条（节选）　报纸、广播、电视、网络等大众传播媒介，公共场所的广告设施和公共交通工具的广告介质应当按照规定刊播公益广告，
明示办理依据核对
-/
def check_47f0f1481999_33 : Rule :=
  ⟨"报纸、广播、电视、网络等大众传播媒介，公共场所的广告设施和公共交通工具的广告介质应当", false, "按照规定", "刊播公益广告", .rules, false⟩
theorem rule_47f0f1481999_33 (e : Evidence) :
    review check_47f0f1481999_33 e = .met ↔ observed check_47f0f1481999_33 e :=
  met_iff check_47f0f1481999_33 e
example : tests check_47f0f1481999_33 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
