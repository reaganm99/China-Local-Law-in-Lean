import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《常德市城市河湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610792580516
原文节选
第九条（节选）　国土空间总体规划应当包括城市河湖环境保护和城市蓝线划定的内容。
明确事项核对
-/
def check_9be2a5f6bec0_9 : Rule := ⟨"国土空间总体规划", .specify, none, "包括", "城市河湖环境保护和城市蓝线划定的内容", []⟩
theorem rule_9be2a5f6bec0_9 (e : Evidence) :
    review check_9be2a5f6bec0_9 e = .unmet ↔ deficient check_9be2a5f6bec0_9 e :=
  gap_iff check_9be2a5f6bec0_9 e
example : tests check_9be2a5f6bec0_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《常德市城市河湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610792580516
原文节选
第二十条（节选）　市、区人民政府（管理委员会）应当明确城市河湖保洁责任单位，
明确事项核对
-/
def check_9be2a5f6bec0_20 : Rule := ⟨"市、区人民政府（管理委员会）", .specify, none, "明确", "城市河湖保洁责任单位", []⟩
theorem rule_9be2a5f6bec0_20 (e : Evidence) :
    review check_9be2a5f6bec0_20 e = .unmet ↔ deficient check_9be2a5f6bec0_20 e :=
  gap_iff check_9be2a5f6bec0_20 e
example : tests check_9be2a5f6bec0_20 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《常德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0f9db85c397f
原文节选
第十六条（节选）　窗口单位服务规范、行业协会章程、商会章程、业主管理规约、村规民约、居民公约应当包含文明行为相关内容。
明确事项核对
-/
def check_4abf8979d4ce_16 : Rule := ⟨"窗口单位服务规范、行业协会章程、商会章程、业主管理规约、村规民约、居民公约", .specify, none, "包含", "文明行为相关内容", []⟩
theorem rule_4abf8979d4ce_16 (e : Evidence) :
    review check_4abf8979d4ce_16 e = .unmet ↔ deficient check_4abf8979d4ce_16 e :=
  gap_iff check_4abf8979d4ce_16 e
example : tests check_4abf8979d4ce_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
