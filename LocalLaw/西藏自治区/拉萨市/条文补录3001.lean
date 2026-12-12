import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第四十二条（节选）　罢免案应当写明罢免理由，
明示记载内容核对
-/
def check_ebd26707a46a_42 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_ebd26707a46a_42 (e : Evidence) :
    review check_ebd26707a46a_42 e = .unmet ↔ deficient check_ebd26707a46a_42 e :=
  gap_iff check_ebd26707a46a_42 e
example : tests check_ebd26707a46a_42 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第四十五条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_ebd26707a46a_45 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_ebd26707a46a_45 (e : Evidence) :
    review check_ebd26707a46a_45 e = .unmet ↔ deficient check_ebd26707a46a_45 e :=
  gap_iff check_ebd26707a46a_45 e
example : tests check_ebd26707a46a_45 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第九条（节选）　控制性详细规划应确定具体地块的建设用地范围和性质、开发强度、空间布局管理，应当包括容积率、绿地率、建筑密度、建筑高度、基础设施、公共服务设施、主要出入口方位及专项规划要求等指标。
明确事项核对
-/
def check_e7117aa80d4e_9 : Rule := ⟨"控制性详细规划应确定具体地块的建设用地范围和性质、开发强度、空间布局管理，", .specify, none, "包括", "容积率、绿地率、建筑密度、建筑高度、基础设施、公共服务设施、主要出入口方位及专项规划要求等指标", []⟩
theorem rule_e7117aa80d4e_9 (e : Evidence) :
    review check_e7117aa80d4e_9 e = .unmet ↔ deficient check_e7117aa80d4e_9 e :=
  gap_iff check_e7117aa80d4e_9 e
example : tests check_e7117aa80d4e_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文节选
第九条（节选）　村域总体规划应当明确发展目标，
明确事项核对
-/
def check_b75d8a82e50c_9 : Rule := ⟨"村域总体规划", .specify, none, "明确", "发展目标", []⟩
theorem rule_b75d8a82e50c_9 (e : Evidence) :
    review check_b75d8a82e50c_9 e = .unmet ↔ deficient check_b75d8a82e50c_9 e :=
  gap_iff check_b75d8a82e50c_9 e
example : tests check_b75d8a82e50c_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
