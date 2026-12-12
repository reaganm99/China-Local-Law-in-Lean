import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《朝阳市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc2354165ac3
原文节选
第九条（节选）　设置户外广告应当符合户外广告设置技术规范的要求。
符合要求核对
-/
def check_7f7d1a29a307_9 : Rule := ⟨"设置户外广告", none, .matchRule, "户外广告设置技术规范的要求",
    "户外广告设置技术规范的要求", [], none⟩
theorem rule_7f7d1a29a307_9 (e : Evidence) :
    review check_7f7d1a29a307_9 e = .unmet ↔ gap check_7f7d1a29a307_9 e :=
  gap_iff check_7f7d1a29a307_9 e
example : tests check_7f7d1a29a307_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《朝阳市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61ee223629ca
原文节选
第十九条（节选）　采矿权转让的，矿山生态修复义务同时转让，采矿权受让人应当依照本条例规定，履行矿山生态修复义务。
依规办理核对
-/
def check_727bdd820ceb_19 : Rule := ⟨"采矿权转让的，矿山生态修复义务同时转让，采矿权受让人", none, .applyRule, "本条例规定",
    "本条例规定", [], some "履行矿山生态修复义务"⟩
theorem rule_727bdd820ceb_19 (e : Evidence) :
    review check_727bdd820ceb_19 e = .unmet ↔ gap check_727bdd820ceb_19 e :=
  gap_iff check_727bdd820ceb_19 e
example : tests check_727bdd820ceb_19 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
