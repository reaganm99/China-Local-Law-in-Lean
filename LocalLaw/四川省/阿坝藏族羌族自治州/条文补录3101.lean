import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第二十四条（节选）　必要时，自治州人民代表大会主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_73c48b1aaf1b_24 : Rule := ⟨"必要时，自治州人民代表大会主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_73c48b1aaf1b_24 (e : Evidence) (c : Claim) :
    review check_73c48b1aaf1b_24 e c = .supported ↔ supported check_73c48b1aaf1b_24 e c :=
  supported_iff check_73c48b1aaf1b_24 e c
example : tests check_73c48b1aaf1b_24 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第三十一条（节选）　常务委员会审议法规案时，根据需要，可以采取分组会议、联组会议、全体会议的形式对法规草案中的主要问题进行讨论。
可选办理方式
-/
def check_73c48b1aaf1b_31 : Rule := ⟨"常务委员会审议法规案时，根据需要，", some "根据需要", none, .method, "采取", "分组会议、联组会议、全体会议的形式对法规草案中的主要问题进行讨论"⟩
theorem rule_73c48b1aaf1b_31 (e : Evidence) (c : Claim) :
    review check_73c48b1aaf1b_31 e c = .supported ↔ supported check_73c48b1aaf1b_31 e c :=
  supported_iff check_73c48b1aaf1b_31 e c
example : tests check_73c48b1aaf1b_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第四十五条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出修改案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_73c48b1aaf1b_45 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出修改案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_73c48b1aaf1b_45 (e : Evidence) (c : Claim) :
    review check_73c48b1aaf1b_45 e c = .supported ↔ supported check_73c48b1aaf1b_45 e c :=
  supported_iff check_73c48b1aaf1b_45 e c
example : tests check_73c48b1aaf1b_45 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
