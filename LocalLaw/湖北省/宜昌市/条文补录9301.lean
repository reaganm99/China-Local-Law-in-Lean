import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《宜昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
原文节选
第十八条（节选）　在健康、低碳、绿色生活文明方面，提倡下列行为规范：（一）节约水、电、油、气等公共资源；（二）适量点餐、取餐，厉行节约；（三）遵守餐桌礼仪，使用公筷公勺，健康饮酒，文明进餐；（四）低碳生活，绿色出行，优先选择步行、骑车或者乘坐公共交通工具出行；（五）节俭、文明操办婚丧喜庆事宜；（六）实施绿色生态殡葬，文明、环保祭祀；（七）其他健康、低碳、绿色生活文明行为规范。
按项核对政策支持
-/
def check_ac409b269bea_18 : Rule :=
  ⟨"在健康、低碳、绿色生活文明方面，提倡下列行为规范：", .support, ["节约水、电、油、气等公共资源", "适量点餐、取餐，厉行节约", "遵守餐桌礼仪，使用公筷公勺，健康饮酒，文明进餐", "低碳生活，绿色出行，优先选择步行、骑车或者乘坐公共交通工具出行", "节俭、文明操办婚丧喜庆事宜", "实施绿色生态殡葬，文明、环保祭祀", "其他健康、低碳、绿色生活文明行为规范"]⟩
theorem rule_ac409b269bea_18 (i : Nat) (e : Evidence) :
    review check_ac409b269bea_18 i e = positive check_ac409b269bea_18.mode ↔
    e.scope check_ac409b269bea_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ac409b269bea_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ac409b269bea_18 i e
example : tests check_ac409b269bea_18 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宜昌市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016909c0687c00c8
原文节选
第十条（节选）　县级以上人民政府及其文化主管部门按照下列规定对非物质文化遗产代表性项目实行分级保护：（一）对列入人类非物质文化遗产代表作名录的，编制专项保护规划，建立专题展示馆；（二）对列入国家级、省级、市级和县级非物质文化遗产名录的，按照项目保护规划要求实行保护。
按项核对办理规定
-/
def check_66c0ca4d7260_10 : Rule :=
  ⟨"县级以上人民政府及其文化主管部门按照下列规定对非物质文化遗产代表性项目实行分级保护：", .standard, ["对列入人类非物质文化遗产代表作名录的，编制专项保护规划，建立专题展示馆", "对列入国家级、省级、市级和县级非物质文化遗产名录的，按照项目保护规划要求实行保护"]⟩
theorem rule_66c0ca4d7260_10 (i : Nat) (e : Evidence) :
    review check_66c0ca4d7260_10 i e = positive check_66c0ca4d7260_10.mode ↔
    e.scope check_66c0ca4d7260_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_66c0ca4d7260_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_66c0ca4d7260_10 i e
example : tests check_66c0ca4d7260_10 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
