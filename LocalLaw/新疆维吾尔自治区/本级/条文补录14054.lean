import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第五十二条（节选）　除法律、行政法规另有规定外，不得将入企检查作为行政许可、行政给付等行政行为的前提条件，不得违规异地检查。
另有规定例外核对
-/
def check_a23cba3fdac8_52 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，不得将入企检查作为行政许可、行政给付等行政行为的前提条件，不得违规异地检查", .law, [.administrative], false⟩
theorem rule_a23cba3fdac8_52 (e : Evidence) :
    review check_a23cba3fdac8_52 e = branch check_a23cba3fdac8_52 ↔ matched check_a23cba3fdac8_52 e :=
  branch_iff check_a23cba3fdac8_52 e
example : tests check_a23cba3fdac8_52 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第二条（节选）　有关法律、行政法规另有规定的，适用其规定。
另有规定援引核对
-/
def check_f852ae56985f_2 : Rule :=
  ⟨"", "有关法律、行政法规另有规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_f852ae56985f_2 (e : Evidence) :
    review check_f852ae56985f_2 e = branch check_f852ae56985f_2 ↔ matched check_f852ae56985f_2 e :=
  branch_iff check_f852ae56985f_2 e
example : tests check_f852ae56985f_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c6a19c344e
原文节选
第十五条（节选）　法律法规对禁止捕捞的水域另有规定的，从其规定。
另有规定援引核对
-/
def check_671a464ead47_15 : Rule :=
  ⟨"", "法律法规对禁止捕捞的水域另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_671a464ead47_15 (e : Evidence) :
    review check_671a464ead47_15 e = branch check_671a464ead47_15 ↔ matched check_671a464ead47_15 e :=
  branch_iff check_671a464ead47_15 e
example : tests check_671a464ead47_15 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
