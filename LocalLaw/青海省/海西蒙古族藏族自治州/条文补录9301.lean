import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《海西蒙古族藏族自治州移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939b1ab17e3280
原文节选
第八条（节选）　村（居）民委员会应当组织实施以下移风易俗促进工作：（一）红白喜事的礼金标准、宴席规模、宰杀牲畜数量规模等内容纳入村规民约、居民公约；（二）运用推送网络音视频、发放宣传单、开展文艺演出等多种形式，宣传移风易俗促进工作；（三）成立红白理事会、道德评议会、村（居）民议事会等群众组织，开展红白喜事监督、道德评议、邻里互助等活动；（四）教育和引导村（居）民相互了解、相互尊重、相互包容。
按项核对办理要求
-/
def check_23e49bfa13ee_8 : Rule :=
  ⟨"村（居）民委员会应当组织实施以下移风易俗促进工作：", .duty, ["红白喜事的礼金标准、宴席规模、宰杀牲畜数量规模等内容纳入村规民约、居民公约", "运用推送网络音视频、发放宣传单、开展文艺演出等多种形式，宣传移风易俗促进工作", "成立红白理事会、道德评议会、村（居）民议事会等群众组织，开展红白喜事监督、道德评议、邻里互助等活动", "教育和引导村（居）民相互了解、相互尊重、相互包容"]⟩
theorem rule_23e49bfa13ee_8 (i : Nat) (e : Evidence) :
    review check_23e49bfa13ee_8 i e = positive check_23e49bfa13ee_8.mode ↔
    e.scope check_23e49bfa13ee_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_23e49bfa13ee_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_23e49bfa13ee_8 i e
example : tests check_23e49bfa13ee_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
