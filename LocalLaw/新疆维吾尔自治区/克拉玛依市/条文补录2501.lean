import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第二十二条（节选）　市人民代表大会举行会议，应当合理安排会期和会议日程，
办理程度核对
-/
def check_7867c84ff0fc_22 : Rule := ⟨"市人民代表大会举行会议，", .quality, "合理", "安排会期和会议日程"⟩
theorem rule_7867c84ff0fc_22 (e : Evidence) :
    review check_7867c84ff0fc_22 e = .met ↔ fulfilled check_7867c84ff0fc_22 e :=
  met_iff check_7867c84ff0fc_22 e
example : tests check_7867c84ff0fc_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《克拉玛依市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83
原文节选
第十一条（节选）　编制城市旧区更新的近期建设规划应当优先完善市政基础设施、公共绿地和公共空间，
行动优先性核对
-/
def check_19c1c03c1a7a_11 : Rule := ⟨"编制城市旧区更新的近期建设规划", .priority, "优先", "完善市政基础设施、公共绿地和公共空间"⟩
theorem rule_19c1c03c1a7a_11 (e : Evidence) :
    review check_19c1c03c1a7a_11 e = .met ↔ fulfilled check_19c1c03c1a7a_11 e :=
  met_iff check_19c1c03c1a7a_11 e
example : tests check_19c1c03c1a7a_11 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《克拉玛依市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017698bbf7cc2ab5
原文节选
第八条（节选）　市、区人民政府作出可能对大气环境产生重大影响的决策，应当依法履行公众参与、专家论证、风险评估、合法性审查和集体讨论等程序。
行动合法性核对
-/
def check_d3d6930a6fa9_8 : Rule := ⟨"市、区人民政府作出可能对大气环境产生重大影响的决策，", .lawful, "依法", "履行公众参与、专家论证、风险评估、合法性审查和集体讨论等程序"⟩
theorem rule_d3d6930a6fa9_8 (e : Evidence) :
    review check_d3d6930a6fa9_8 e = .met ↔ fulfilled check_d3d6930a6fa9_8 e :=
  met_iff check_d3d6930a6fa9_8 e
example : tests check_d3d6930a6fa9_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《克拉玛依市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054
原文节选
第三十一条（节选）　广播、电视、网络、报刊等媒体应当积极开展有关智慧城市建设工作的社会宣传，
办理程度核对
-/
def check_5c48229f8231_31 : Rule := ⟨"广播、电视、网络、报刊等媒体", .quality, "积极", "开展有关智慧城市建设工作的社会宣传"⟩
theorem rule_5c48229f8231_31 (e : Evidence) :
    review check_5c48229f8231_31 e = .met ↔ fulfilled check_5c48229f8231_31 e :=
  met_iff check_5c48229f8231_31 e
example : tests check_5c48229f8231_31 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《克拉玛依市石油工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc612ca9d102d
原文节选
第二十二条（节选）　修缮方案应当提前征求工业和信息化主管部门的意见。
行动时效性核对
-/
def check_14f25fe57614_22 : Rule := ⟨"修缮方案", .timing, "提前", "征求工业和信息化主管部门的意见"⟩
theorem rule_14f25fe57614_22 (e : Evidence) :
    review check_14f25fe57614_22 e = .met ↔ fulfilled check_14f25fe57614_22 e :=
  met_iff check_14f25fe57614_22 e
example : tests check_14f25fe57614_22 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
