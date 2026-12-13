import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《惠州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f145c2310c
原文节选
第二十五条（节选）　历史建筑根据其历史文化、艺术价值以及存续年份、完好程度等实行分类保护，由县级以上人民政府制定分类保护技术规范并颁布实施：（一）对历史文化、艺术价值高，建筑外观、结构特色突出，具有典型代表性且建筑整体保存完好的历史建筑实行重点保护；（二）对具有一定的历史文化、艺术价值，外观保存基本完好的历史建筑实行一般保护。
按共同前提逐项核对前两项归属
-/
def check_635bac02ae35_25 : Rule :=
  ⟨"历史建筑根据其历史文化、艺术价值以及存续年份、完好程度等实行分类保护，由县级以上人民政府制定分类保护技术规范并颁布实施", .member, "对历史文化、艺术价值高，建筑外观、结构特色突出，具有典型代表性且建筑整体保存完好的历史建筑实行重点保护", "对具有一定的历史文化、艺术价值，外观保存基本完好的历史建筑实行一般保护"⟩
theorem rule_635bac02ae35_25 (e : Evidence) (i : Position) :
    review check_635bac02ae35_25 e i = .listed ↔
    e.applies check_635bac02ae35_25 i (words check_635bac02ae35_25 i) = .yes ∧
    e.fact check_635bac02ae35_25 i (words check_635bac02ae35_25 i) = .yes :=
  positive_iff check_635bac02ae35_25 e i
example : tests check_635bac02ae35_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《惠州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d6278545b1e61
原文节选
第七条（节选）　在维护交通安全秩序和文明出行方面，自觉遵守下列行为规范：（一）行人在人行道内行走，不闯红灯，不乱穿马路，不跨越、倚坐道路隔离设施；（二）不在车行道上停留、拦车或者散发广告、兜售物品等；
按共同前提逐项核对前两项归属
-/
def check_43dc1652ebf3_7 : Rule :=
  ⟨"在维护交通安全秩序和文明出行方面，自觉遵守下列行为规范", .member, "行人在人行道内行走，不闯红灯，不乱穿马路，不跨越、倚坐道路隔离设施", "不在车行道上停留、拦车或者散发广告、兜售物品等"⟩
theorem rule_43dc1652ebf3_7 (e : Evidence) (i : Position) :
    review check_43dc1652ebf3_7 e i = .listed ↔
    e.applies check_43dc1652ebf3_7 i (words check_43dc1652ebf3_7 i) = .yes ∧
    e.fact check_43dc1652ebf3_7 i (words check_43dc1652ebf3_7 i) = .yes :=
  positive_iff check_43dc1652ebf3_7 e i
example : tests check_43dc1652ebf3_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《惠州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d6278545b1e61
原文节选
第十条（节选）　在维护网络文明方面，自觉遵守下列行为规范：（一）文明互动、理性表达，不攻击、侮辱、诽谤他人；不信谣，不传谣，不造谣，不编造、散布未经证实的信息；不故意编造话题“蹭热度”“博眼球”；拒绝“网暴”“人肉搜索”；（二）尊重个人隐私，未经授权不得公开或者以其他方式非法处理他人肖像、身份、家庭住址等个人信息；
按共同前提逐项核对前两项归属
-/
def check_43dc1652ebf3_10 : Rule :=
  ⟨"在维护网络文明方面，自觉遵守下列行为规范", .member, "文明互动、理性表达，不攻击、侮辱、诽谤他人；不信谣，不传谣，不造谣，不编造、散布未经证实的信息；不故意编造话题“蹭热度”“博眼球”；拒绝“网暴”“人肉搜索”", "尊重个人隐私，未经授权不得公开或者以其他方式非法处理他人肖像、身份、家庭住址等个人信息"⟩
theorem rule_43dc1652ebf3_10 (e : Evidence) (i : Position) :
    review check_43dc1652ebf3_10 e i = .listed ↔
    e.applies check_43dc1652ebf3_10 i (words check_43dc1652ebf3_10 i) = .yes ∧
    e.fact check_43dc1652ebf3_10 i (words check_43dc1652ebf3_10 i) = .yes :=
  positive_iff check_43dc1652ebf3_10 e i
example : tests check_43dc1652ebf3_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
