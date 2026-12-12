import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《汕尾市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1b6454427a6
原文节选
第十二条（节选）　市、县级发展改革主管部门应当合理设置企业信用信息查询窗口，
办理程度核对
-/
def check_80f3ed62bca2_12 : Rule := ⟨"市、县级发展改革主管部门", .quality, "合理", "设置企业信用信息查询窗口"⟩
theorem rule_80f3ed62bca2_12 (e : Evidence) :
    review check_80f3ed62bca2_12 e = .met ↔ fulfilled check_80f3ed62bca2_12 e :=
  met_iff check_80f3ed62bca2_12 e
example : tests check_80f3ed62bca2_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文节选
第三十九条（节选）　单位和个人应当按照规定对生活垃圾进行分类投放。
行动与明示依据核对
-/
def check_54e14f82404f_39 : Rule := ⟨"单位和个人", .reference, "按照规定", "对生活垃圾进行分类投放"⟩
theorem rule_54e14f82404f_39 (e : Evidence) :
    review check_54e14f82404f_39 e = .met ↔ fulfilled check_54e14f82404f_39 e :=
  met_iff check_54e14f82404f_39 e
example : tests check_54e14f82404f_39 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《汕尾市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed372498f72c7
原文节选
第十二条（节选）　监察委员会、人民法院、人民检察院、行政复议机关、行政执法监督机构应当依法运用监察建议书、司法建议书、检察建议书、行政复议意见书、行政执法监督文书等形式，
行动合法性核对
-/
def check_9cb46f0e8a75_12 : Rule := ⟨"监察委员会、人民法院、人民检察院、行政复议机关、行政执法监督机构", .lawful, "依法", "运用监察建议书、司法建议书、检察建议书、行政复议意见书、行政执法监督文书等形式"⟩
theorem rule_9cb46f0e8a75_12 (e : Evidence) :
    review check_9cb46f0e8a75_12 e = .met ↔ fulfilled check_9cb46f0e8a75_12 e :=
  met_iff check_9cb46f0e8a75_12 e
example : tests check_9cb46f0e8a75_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
