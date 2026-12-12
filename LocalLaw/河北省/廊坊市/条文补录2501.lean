import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当按照国家有关疾病预防控制中心机构编制标准指导意见，
行动与明示依据核对
-/
def check_e6dcb20bf463_21 : Rule := ⟨"市、县（市、区）人民政府", .reference, "按照国家有关疾病预防控制中心机构编制标准", "指导意见"⟩
theorem rule_e6dcb20bf463_21 (e : Evidence) :
    review check_e6dcb20bf463_21 e = .met ↔ fulfilled check_e6dcb20bf463_21 e :=
  met_iff check_e6dcb20bf463_21 e
example : tests check_e6dcb20bf463_21 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第六十一条（节选）　审计部门应当依法对公共卫生服务资金进行监督。
行动合法性核对
-/
def check_e6dcb20bf463_61 : Rule := ⟨"审计部门", .lawful, "依法", "对公共卫生服务资金进行监督"⟩
theorem rule_e6dcb20bf463_61 (e : Evidence) :
    review check_e6dcb20bf463_61 e = .met ↔ fulfilled check_e6dcb20bf463_61 e :=
  met_iff check_e6dcb20bf463_61 e
example : tests check_e6dcb20bf463_61 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《廊坊市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600912d026cb
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门和新闻媒体应当积极宣传国土绿化法律法规，
办理程度核对
-/
def check_ed712c418b8c_7 : Rule := ⟨"市、县（市、区）人民政府及其有关部门和新闻媒体", .quality, "积极", "宣传国土绿化法律法规"⟩
theorem rule_ed712c418b8c_7 (e : Evidence) :
    review check_ed712c418b8c_7 e = .met ↔ fulfilled check_ed712c418b8c_7 e :=
  met_iff check_ed712c418b8c_7 e
example : tests check_ed712c418b8c_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文节选
第九条（节选）　市、县级人民政府应当合理确定快递业的用地指标，
办理程度核对
-/
def check_f974640b952f_9 : Rule := ⟨"市、县级人民政府", .quality, "合理", "确定快递业的用地指标"⟩
theorem rule_f974640b952f_9 (e : Evidence) :
    review check_f974640b952f_9 e = .met ↔ fulfilled check_f974640b952f_9 e :=
  met_iff check_f974640b952f_9 e
example : tests check_f974640b952f_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文节选
第三十七条（节选）　经营快递业务的企业工会组织应当依法履行维权和服务职责，
行动合法性核对
-/
def check_f974640b952f_37 : Rule := ⟨"经营快递业务的企业工会组织", .lawful, "依法", "履行维权和服务职责"⟩
theorem rule_f974640b952f_37 (e : Evidence) :
    review check_f974640b952f_37 e = .met ↔ fulfilled check_f974640b952f_37 e :=
  met_iff check_f974640b952f_37 e
example : tests check_f974640b952f_37 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
