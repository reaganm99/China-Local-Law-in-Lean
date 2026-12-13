import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第二十四条（节选）　代表本市参加省级及以上重大体育竞赛并取得一定成绩的运动员、教练员，按照有关规定获得相应奖励。
按明文援引核对办理
-/
def check_b5d95046d618_24 : Rule :=
  ⟨"代表本市参加省级及以上重大体育竞赛并取得一定成绩的运动员、教练员，", "按照", "有关规定", "获得相应奖励", .direct⟩
theorem rule_b5d95046d618_24 (e : Evidence) :
    review check_b5d95046d618_24 e = success check_b5d95046d618_24.mode ↔
    e.scope check_b5d95046d618_24.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b5d95046d618_24.authority = .yes ∧ e.version check_b5d95046d618_24.authority = .yes ∧
    route check_b5d95046d618_24 e = .yes ∧ e.performed check_b5d95046d618_24.act = .yes ∧
    e.conformity check_b5d95046d618_24.authority check_b5d95046d618_24.act = .yes :=
  success_iff check_b5d95046d618_24 e
example : tests check_b5d95046d618_24 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第十二条（节选）　经妥善保护，传统风貌区达到历史文化名镇、历史文化街区申报条件的，应当按照有关规定及时申报。
按明文援引核对办理
-/
def check_3fcc33cad437_12 : Rule :=
  ⟨"经妥善保护，传统风貌区达到历史文化名镇、历史文化街区申报条件的，应当", "按照", "有关规定", "及时申报", .direct⟩
theorem rule_3fcc33cad437_12 (e : Evidence) :
    review check_3fcc33cad437_12 e = success check_3fcc33cad437_12.mode ↔
    e.scope check_3fcc33cad437_12.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3fcc33cad437_12.authority = .yes ∧ e.version check_3fcc33cad437_12.authority = .yes ∧
    route check_3fcc33cad437_12 e = .yes ∧ e.performed check_3fcc33cad437_12.act = .yes ∧
    e.conformity check_3fcc33cad437_12.authority check_3fcc33cad437_12.act = .yes :=
  success_iff check_3fcc33cad437_12 e
example : tests check_3fcc33cad437_12 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第十八条（节选）　经妥善保护，传统风貌建筑达到历史建筑申报条件的，应当按照有关规定及时申报。
按明文援引核对办理
-/
def check_3fcc33cad437_18 : Rule :=
  ⟨"经妥善保护，传统风貌建筑达到历史建筑申报条件的，应当", "按照", "有关规定", "及时申报", .direct⟩
theorem rule_3fcc33cad437_18 (e : Evidence) :
    review check_3fcc33cad437_18 e = success check_3fcc33cad437_18.mode ↔
    e.scope check_3fcc33cad437_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3fcc33cad437_18.authority = .yes ∧ e.version check_3fcc33cad437_18.authority = .yes ∧
    route check_3fcc33cad437_18 e = .yes ∧ e.performed check_3fcc33cad437_18.act = .yes ∧
    e.conformity check_3fcc33cad437_18.authority check_3fcc33cad437_18.act = .yes :=
  success_iff check_3fcc33cad437_18 e
example : tests check_3fcc33cad437_18 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
