import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《榆林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186151f99037bc7
原文节选
第二十条（节选）　在丰富公民精神文化生活、践行绿色发展理念方面，倡导下列文明健康、绿色环保的生活方式和行为规范：（一）健康生活，积极参加全民健身、全民阅读等有益身心健康的文体娱乐活动；（二）节约资源，优先选择使用节能、节水、节材和有利于保护环境的产品及再生产品；（三）绿色出行，优先选择步行、骑自行车或者乘坐公共交通工具等；（四）其他文明健康、绿色环保的生活方式和行为规范。
按项核对政策支持
-/
def check_e047652abb26_20 : Rule :=
  ⟨"在丰富公民精神文化生活、践行绿色发展理念方面，倡导下列文明健康、绿色环保的生活方式和行为规范：", .support, ["健康生活，积极参加全民健身、全民阅读等有益身心健康的文体娱乐活动", "节约资源，优先选择使用节能、节水、节材和有利于保护环境的产品及再生产品", "绿色出行，优先选择步行、骑自行车或者乘坐公共交通工具等", "其他文明健康、绿色环保的生活方式和行为规范"]⟩
theorem rule_e047652abb26_20 (i : Nat) (e : Evidence) :
    review check_e047652abb26_20 i e = positive check_e047652abb26_20.mode ↔
    e.scope check_e047652abb26_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e047652abb26_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e047652abb26_20 i e
example : tests check_e047652abb26_20 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《榆林市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2151ec72646d
原文节选
第九条（节选）　本条例保护传承发展对象，包括下列具有历史、文学、艺术、美学价值的陕北民歌表现形式以及相关实物、场所：（一）陕北民歌的歌词、歌谱、曲调；（二）陕北民歌的演唱技法、表演形式、伴奏技艺以及方言、民俗；（三）与陕北民歌相关的传统乐器、服饰、道具等实物；（四）与陕北民歌相关的传统村落、具有代表性的历史建筑等原生性文化生态空间；（五）与陕北民歌相关的文献档案、影音资料等；（六）其他需要保护传承发展的对象。
按项核对列明范围
-/
def check_ec45eede29ec_9 : Rule :=
  ⟨"本条例保护传承发展对象，包括下列具有历史、文学、艺术、美学价值的陕北民歌表现形式以及相关实物、场所：", .includeItem, ["陕北民歌的歌词、歌谱、曲调", "陕北民歌的演唱技法、表演形式、伴奏技艺以及方言、民俗", "与陕北民歌相关的传统乐器、服饰、道具等实物", "与陕北民歌相关的传统村落、具有代表性的历史建筑等原生性文化生态空间", "与陕北民歌相关的文献档案、影音资料等", "其他需要保护传承发展的对象"]⟩
theorem rule_ec45eede29ec_9 (i : Nat) (e : Evidence) :
    review check_ec45eede29ec_9 i e = positive check_ec45eede29ec_9.mode ↔
    e.scope check_ec45eede29ec_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ec45eede29ec_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ec45eede29ec_9 i e
example : tests check_ec45eede29ec_9 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
