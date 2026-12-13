import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第五十条（节选）　对于符合本条例第三十九条第三款规定的地方性法规案，由法制委员会进行统一审议，提出法规草案修改情况的报告和法规草案修改稿，由主任会议决定，提请市人大常委会会议进行第三次审议，或者按照本条例规定进行多次审议。
按明文援引核对办理
-/
def check_79d7e9ae22cb_50 : Rule :=
  ⟨"对于符合本条例第三十九条第三款规定的地方性法规案，由法制委员会进行统一审议，提出法规草案修改情况的报告和法规草案修改稿，由主任会议决定，提请市人大常委会会议进行第三次审议，或者", "按照", "本条例规定", "进行多次审议", .direct⟩
theorem rule_79d7e9ae22cb_50 (e : Evidence) :
    review check_79d7e9ae22cb_50 e = success check_79d7e9ae22cb_50.mode ↔
    e.scope check_79d7e9ae22cb_50.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_79d7e9ae22cb_50.authority = .yes ∧ e.version check_79d7e9ae22cb_50.authority = .yes ∧
    route check_79d7e9ae22cb_50 e = .yes ∧ e.performed check_79d7e9ae22cb_50.act = .yes ∧
    e.conformity check_79d7e9ae22cb_50.authority check_79d7e9ae22cb_50.act = .yes :=
  success_iff check_79d7e9ae22cb_50 e
example : tests check_79d7e9ae22cb_50 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《曲靖市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c222eeb900a1
原文节选
第十五条（节选）　集中式饮用水水源保护区范围确有必要调整的，由原提出划定方案的人民政府组织论证，按照本条例第十三条的规定重新报批。
按明文援引核对办理
-/
def check_d30f74bd1776_15 : Rule :=
  ⟨"集中式饮用水水源保护区范围确有必要调整的，由原提出划定方案的人民政府组织论证，", "按照", "本条例第十三条的规定", "重新报批", .direct⟩
theorem rule_d30f74bd1776_15 (e : Evidence) :
    review check_d30f74bd1776_15 e = success check_d30f74bd1776_15.mode ↔
    e.scope check_d30f74bd1776_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d30f74bd1776_15.authority = .yes ∧ e.version check_d30f74bd1776_15.authority = .yes ∧
    route check_d30f74bd1776_15 e = .yes ∧ e.performed check_d30f74bd1776_15.act = .yes ∧
    e.conformity check_d30f74bd1776_15.authority check_d30f74bd1776_15.act = .yes :=
  success_iff check_d30f74bd1776_15 e
example : tests check_d30f74bd1776_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
