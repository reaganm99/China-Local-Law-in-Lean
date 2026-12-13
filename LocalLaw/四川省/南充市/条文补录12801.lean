import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文节选
第十一条（节选）　传统地方戏剧保护内容包括：（一）声腔、表演、导演、音乐等演艺技艺；（二）剧目、剧本、曲谱等文学艺术；（三）与传统地方戏剧相关、具有代表性的服饰、乐器、道具、布景等实物和原始资料；（四）与传统地方戏剧相关的建（构）筑物、场所、遗迹等；（五）与传统地方戏剧相关的文献资料、历史档案、影像资料；（六）与传统地方戏剧相关、具有代表性的艺术样式、制作技艺等；（七）其他与传统地方戏剧相关的内容。
列举事项的分项归属
-/
def check_4b4f180cab7f_11 : Rule :=
  ⟨"传统地方戏剧保护内容包括：", .candidate, ["声腔、表演、导演、音乐等演艺技艺", "剧目、剧本、曲谱等文学艺术", "与传统地方戏剧相关、具有代表性的服饰、乐器、道具、布景等实物和原始资料", "与传统地方戏剧相关的建（构）筑物、场所、遗迹等", "与传统地方戏剧相关的文献资料、历史档案、影像资料", "与传统地方戏剧相关、具有代表性的艺术样式、制作技艺等", "其他与传统地方戏剧相关的内容"]⟩
theorem rule_4b4f180cab7f_11 (e : Evidence) :
    confirmed check_4b4f180cab7f_11 e = true ↔ e.sameCase = true ∧ e.common check_4b4f180cab7f_11.head = .yes ∧
      (∃ s ∈ check_4b4f180cab7f_11.items, matched check_4b4f180cab7f_11 e s = true) ∧
      (requiresAll check_4b4f180cab7f_11.mode = true → ∀ s ∈ check_4b4f180cab7f_11.items, accounted check_4b4f180cab7f_11 e s = true) :=
  confirmed_iff check_4b4f180cab7f_11 e
set_option maxRecDepth 4096 in
example : tests check_4b4f180cab7f_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第四十条（节选）　在下列区域内不得设置填埋式生活垃圾处理场（站、厂）：（一）饮用水水源地保护区和地下水补给区保护范围；（二）城市主导风向的上风向区域；（三）风景名胜区、自然保护区和农业保护区；（四）其他需要特别保护的区域。
列举禁令的行为命中
-/
def check_421bb1e539e8_40 : Rule :=
  ⟨"在下列区域内不得设置填埋式生活垃圾处理场（站、厂）：", .prohibited, ["饮用水水源地保护区和地下水补给区保护范围", "城市主导风向的上风向区域", "风景名胜区、自然保护区和农业保护区", "其他需要特别保护的区域"]⟩
theorem rule_421bb1e539e8_40 (e : Evidence) :
    confirmed check_421bb1e539e8_40 e = true ↔ e.sameCase = true ∧ e.common check_421bb1e539e8_40.head = .yes ∧
      (∃ s ∈ check_421bb1e539e8_40.items, matched check_421bb1e539e8_40 e s = true) ∧
      (requiresAll check_421bb1e539e8_40.mode = true → ∀ s ∈ check_421bb1e539e8_40.items, accounted check_421bb1e539e8_40 e s = true) :=
  confirmed_iff check_421bb1e539e8_40 e
set_option maxRecDepth 4096 in
example : tests check_421bb1e539e8_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
