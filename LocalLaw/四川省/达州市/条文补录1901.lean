import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《达州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce
原文节选
第二十七条（节选）　鼓励物流企业依托物流园区对不同行业分类开通物流专线，减少物流转运环节，降低市场主体物流运输成本。
政策表述与事项
-/
def check_3940ffaaecd4_27 : Rule := ⟨"", [.encourage], .none, "物流企业依托物流园区对不同行业分类开通物流专线，减少物流转运环节，降低市场主体物流运输成本"⟩
theorem rule_3940ffaaecd4_27 (e : Evidence) (cs : List Claim) :
    review check_3940ffaaecd4_27 e cs = .matchesText ↔ applies check_3940ffaaecd4_27 e cs :=
  matches_iff check_3940ffaaecd4_27 e cs
example : tests check_3940ffaaecd4_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《达州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7
原文节选
第二十八条（节选）　鼓励和支持市场开办者、市场经营者依法成立自治管理组织，建立共建共享、多元共治的农贸市场管理模式。
政策表述与事项
-/
def check_f239a5ad7142_28 : Rule := ⟨"", [.encourage, .support], .none, "市场开办者、市场经营者依法成立自治管理组织，建立共建共享、多元共治的农贸市场管理模式"⟩
theorem rule_f239a5ad7142_28 (e : Evidence) (cs : List Claim) :
    review check_f239a5ad7142_28 e cs = .matchesText ↔ applies check_f239a5ad7142_28 e cs :=
  matches_iff check_f239a5ad7142_28 e cs
example : tests check_f239a5ad7142_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第十二条（节选）　鼓励居（村）民委员会组织居（村）民制定维护本区域市容和环境卫生公约，动员居（村）民参加市容和环境卫生治理工作。
政策表述与事项
-/
def check_efa1d446a626_12 : Rule := ⟨"", [.encourage], .none, "居（村）民委员会组织居（村）民制定维护本区域市容和环境卫生公约，动员居（村）民参加市容和环境卫生治理工作"⟩
theorem rule_efa1d446a626_12 (e : Evidence) (cs : List Claim) :
    review check_efa1d446a626_12 e cs = .matchesText ↔ applies check_efa1d446a626_12 e cs :=
  matches_iff check_efa1d446a626_12 e cs
example : tests check_efa1d446a626_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《达州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01749114f42d07f1
原文节选
第三十条（节选）　鼓励国家机关、企事业单位、社会团体、基层群众性自治组织和其他组织设立提升公民道德修养、法治意识、身心健康的主题教育场所，利用本单位场所和设施，设立爱心服务点。
政策表述与事项
-/
def check_18b744163704_30 : Rule := ⟨"", [.encourage], .none, "国家机关、企事业单位、社会团体、基层群众性自治组织和其他组织设立提升公民道德修养、法治意识、身心健康的主题教育场所，利用本单位场所和设施，设立爱心服务点"⟩
theorem rule_18b744163704_30 (e : Evidence) (cs : List Claim) :
    review check_18b744163704_30 e cs = .matchesText ↔ applies check_18b744163704_30 e cs :=
  matches_iff check_18b744163704_30 e cs
example : tests check_18b744163704_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文节选
第三十六条（节选）　鼓励具备条件的老旧住宅小区采用物业服务信托制，由物业服务人提供公开透明、质价相符的物业服务。
政策表述与资格
-/
def check_098003c0081d_36 : Rule := ⟨"", [.encourage], .qualification "具备条件的", "老旧住宅小区采用物业服务信托制，由物业服务人提供公开透明、质价相符的物业服务"⟩
theorem rule_098003c0081d_36 (e : Evidence) (cs : List Claim) :
    review check_098003c0081d_36 e cs = .matchesText ↔ applies check_098003c0081d_36 e cs :=
  matches_iff check_098003c0081d_36 e cs
example : tests check_098003c0081d_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
