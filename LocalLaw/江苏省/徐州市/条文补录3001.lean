import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第十二条（节选）　涉及城市地下空间开发利用的详细规划，应当包括地下空间开发范围、深度、使用性质、出入口位置、连通方式、景观以及大型地下市政设施、交通设施的安全保护区范围等规划控制指标和要求。
明确事项核对
-/
def check_54790fd5b64a_12 : Rule := ⟨"涉及城市地下空间开发利用的详细规划，", .specify, none, "包括", "地下空间开发范围、深度、使用性质、出入口位置、连通方式、景观以及大型地下市政设施、交通设施的安全保护区范围等规划控制指标和要求", []⟩
theorem rule_54790fd5b64a_12 (e : Evidence) :
    review check_54790fd5b64a_12 e = .unmet ↔ deficient check_54790fd5b64a_12 e :=
  gap_iff check_54790fd5b64a_12 e
example : tests check_54790fd5b64a_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第二十九条（节选）　城市地下空间建设项目的建设用地规划许可应当载明地下空间使用性质、水平投影控制范围、垂直空间范围、建设规模等内容。
明示记载内容核对
-/
def check_54790fd5b64a_29 : Rule := ⟨"城市地下空间建设项目的建设用地规划许可", .record, none, "载明", "地下空间使用性质、水平投影控制范围、垂直空间范围、建设规模等内容", []⟩
theorem rule_54790fd5b64a_29 (e : Evidence) :
    review check_54790fd5b64a_29 e = .unmet ↔ deficient check_54790fd5b64a_29 e :=
  gap_iff check_54790fd5b64a_29 e
example : tests check_54790fd5b64a_29 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《徐州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807183a71c1b
原文节选
第六条（节选）　建筑垃圾污染防治工作规划应当明确建筑垃圾源头减量管理目标，
明确事项核对
-/
def check_9489090903e0_6 : Rule := ⟨"建筑垃圾污染防治工作规划", .specify, none, "明确", "建筑垃圾源头减量管理目标", []⟩
theorem rule_9489090903e0_6 (e : Evidence) :
    review check_9489090903e0_6 e = .unmet ↔ deficient check_9489090903e0_6 e :=
  gap_iff check_9489090903e0_6 e
example : tests check_9489090903e0_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文节选
第二十七条（节选）　开展考古勘探和发掘、文物保护单位修缮等活动，应当明确扬尘污染防治责任，
明确事项核对
-/
def check_daf7360b461e_27 : Rule := ⟨"开展考古勘探和发掘、文物保护单位修缮等活动，", .specify, none, "明确", "扬尘污染防治责任", []⟩
theorem rule_daf7360b461e_27 (e : Evidence) :
    review check_daf7360b461e_27 e = .unmet ↔ deficient check_daf7360b461e_27 e :=
  gap_iff check_daf7360b461e_27 e
example : tests check_daf7360b461e_27 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《徐州市景区土地和建筑物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6668f1564
原文节选
第六条（节选）　景区规划应当明确景区及核心景区范围、景区土地和建筑物用途等事项。
明确事项核对
-/
def check_60a15d8de365_6 : Rule := ⟨"景区规划", .specify, none, "明确", "景区及核心景区范围、景区土地和建筑物用途等事项", []⟩
theorem rule_60a15d8de365_6 (e : Evidence) :
    review check_60a15d8de365_6 e = .unmet ↔ deficient check_60a15d8de365_6 e :=
  gap_iff check_60a15d8de365_6 e
example : tests check_60a15d8de365_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文节选
第十五条（节选）　在航道上建设桥梁的，建设单位报送的航道通航条件影响评价报告中应当包括桥梁防船舶碰撞措施。
明确事项核对
-/
def check_ce61188afabf_15 : Rule := ⟨"在航道上建设桥梁的，建设单位报送的航道通航条件影响评价报告中", .specify, none, "包括", "桥梁防船舶碰撞措施", []⟩
theorem rule_ce61188afabf_15 (e : Evidence) :
    review check_ce61188afabf_15 e = .unmet ↔ deficient check_ce61188afabf_15 e :=
  gap_iff check_ce61188afabf_15 e
example : tests check_ce61188afabf_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文节选
第十五条（节选）　市、县（市）、区、镇（街道）应当明确河长制湖长制办事机构，
明确事项核对
-/
def check_1e49854159e3_15 : Rule := ⟨"市、县（市）、区、镇（街道）", .specify, none, "明确", "河长制湖长制办事机构", []⟩
theorem rule_1e49854159e3_15 (e : Evidence) :
    review check_1e49854159e3_15 e = .unmet ↔ deficient check_1e49854159e3_15 e :=
  gap_iff check_1e49854159e3_15 e
example : tests check_1e49854159e3_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第十条（节选）　生活垃圾治理专项规划应当明确生活垃圾治理目标，
明确事项核对
-/
def check_ccf36245318f_10 : Rule := ⟨"生活垃圾治理专项规划", .specify, none, "明确", "生活垃圾治理目标", []⟩
theorem rule_ccf36245318f_10 (e : Evidence) :
    review check_ccf36245318f_10 e = .unmet ↔ deficient check_ccf36245318f_10 e :=
  gap_iff check_ccf36245318f_10 e
example : tests check_ccf36245318f_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
