import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第三十六条（节选）　实行三次常务委员会会议审议的法规案，常务委员会会议第一次审议，依照本条例第三十五条第一款的规定执行。
按明文援引核对办理
-/
def check_10332f7df3b4_36 : Rule :=
  ⟨"实行三次常务委员会会议审议的法规案，常务委员会会议第一次审议，", "依照", "本条例第三十五条第一款的规定", "执行", .direct⟩
theorem rule_10332f7df3b4_36 (e : Evidence) :
    review check_10332f7df3b4_36 e = success check_10332f7df3b4_36.mode ↔
    e.scope check_10332f7df3b4_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_10332f7df3b4_36.authority = .yes ∧ e.version check_10332f7df3b4_36.authority = .yes ∧
    route check_10332f7df3b4_36 e = .yes ∧ e.performed check_10332f7df3b4_36.act = .yes ∧
    e.conformity check_10332f7df3b4_36.authority check_10332f7df3b4_36.act = .yes :=
  success_iff check_10332f7df3b4_36 e
example : tests check_10332f7df3b4_36 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第二十七条（节选）　历史街区内的不可移动文物、历史建筑和一般建筑物的保护，按照专项保护规划以及相关法律、法规的规定执行。
按明文援引核对办理
-/
def check_7677cf8e5ebb_27 : Rule :=
  ⟨"历史街区内的不可移动文物、历史建筑和一般建筑物的保护，", "按照", "专项保护规划以及相关法律、法规的规定", "执行", .direct⟩
theorem rule_7677cf8e5ebb_27 (e : Evidence) :
    review check_7677cf8e5ebb_27 e = success check_7677cf8e5ebb_27.mode ↔
    e.scope check_7677cf8e5ebb_27.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7677cf8e5ebb_27.authority = .yes ∧ e.version check_7677cf8e5ebb_27.authority = .yes ∧
    route check_7677cf8e5ebb_27 e = .yes ∧ e.performed check_7677cf8e5ebb_27.act = .yes ∧
    e.conformity check_7677cf8e5ebb_27.authority check_7677cf8e5ebb_27.act = .yes :=
  success_iff check_7677cf8e5ebb_27 e
example : tests check_7677cf8e5ebb_27 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
