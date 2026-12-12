import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第十九条（节选）　景区规划应当包含景区界线外合理区域，
明确事项核对
-/
def check_3511dabcf897_19 : Rule := ⟨"景区规划", .specify, none, "包含", "景区界线外合理区域", []⟩
theorem rule_3511dabcf897_19 (e : Evidence) :
    review check_3511dabcf897_19 e = .unmet ↔ deficient check_3511dabcf897_19 e :=
  gap_iff check_3511dabcf897_19 e
example : tests check_3511dabcf897_19 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《张家界市城乡建筑风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed
原文节选
第十条（节选）　市、县（区）国土空间总体规划应当明确城乡建筑风貌整体格局和城乡形态，
明确事项核对
-/
def check_bad13381ab3a_10 : Rule := ⟨"市、县（区）国土空间总体规划", .specify, none, "明确", "城乡建筑风貌整体格局和城乡形态", []⟩
theorem rule_bad13381ab3a_10 (e : Evidence) :
    review check_bad13381ab3a_10 e = .unmet ↔ deficient check_bad13381ab3a_10 e :=
  gap_iff check_bad13381ab3a_10 e
example : tests check_bad13381ab3a_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《张家界市城乡建筑风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed
原文节选
第十三条（节选）　城乡建筑风貌管理技术导则应当分别明确住宅建筑、公共建筑、生产性建筑等建筑风貌要求，
明确事项核对
-/
def check_bad13381ab3a_13 : Rule := ⟨"城乡建筑风貌管理技术导则", .specify, some "分别", "明确", "住宅建筑、公共建筑、生产性建筑等建筑风貌要求", []⟩
theorem rule_bad13381ab3a_13 (e : Evidence) :
    review check_bad13381ab3a_13 e = .unmet ↔ deficient check_bad13381ab3a_13 e :=
  gap_iff check_bad13381ab3a_13 e
example : tests check_bad13381ab3a_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《张家界市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b52065c70
原文节选
第七条（节选）　编制镇区规划和集镇规划，应当包含绿化规划内容，
明确事项核对
-/
def check_2a96f01a021d_7 : Rule := ⟨"编制镇区规划和集镇规划，", .specify, none, "包含", "绿化规划内容", []⟩
theorem rule_2a96f01a021d_7 (e : Evidence) :
    review check_2a96f01a021d_7 e = .unmet ↔ deficient check_2a96f01a021d_7 e :=
  gap_iff check_2a96f01a021d_7 e
example : tests check_2a96f01a021d_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文节选
第七条（节选）　工程建设单位依法提交的建设项目环境影响评价文件中，应当包括扬尘污染防治措施。
明确事项核对
-/
def check_9cc4ad6b4b80_7 : Rule := ⟨"工程建设单位依法提交的建设项目环境影响评价文件中，", .specify, none, "包括", "扬尘污染防治措施", []⟩
theorem rule_9cc4ad6b4b80_7 (e : Evidence) :
    review check_9cc4ad6b4b80_7 e = .unmet ↔ deficient check_9cc4ad6b4b80_7 e :=
  gap_iff check_9cc4ad6b4b80_7 e
example : tests check_9cc4ad6b4b80_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《张家界市景区无障碍环境建设规定》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a6d5c33a117da
原文节选
第八条（节选）　景区无障碍设施应当包括无障碍通行、无障碍服务和无障碍信息交流等基本设施。
明确事项核对
-/
def check_50eba88030dc_8 : Rule := ⟨"景区无障碍设施", .specify, none, "包括", "无障碍通行、无障碍服务和无障碍信息交流等基本设施", []⟩
theorem rule_50eba88030dc_8 (e : Evidence) :
    review check_50eba88030dc_8 e = .unmet ↔ deficient check_50eba88030dc_8 e :=
  gap_iff check_50eba88030dc_8 e
example : tests check_50eba88030dc_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
