import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《池州市九华黄精产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e5f116a30a8
原文节选
第十二条（节选）　鼓励利用电子商务、消费新场景等拓展九华黄精营销渠道，促进产销对接。
政策表述与事项
-/
def check_0d26eba84595_12 : Rule := ⟨"", [.encourage], .none, "利用电子商务、消费新场景等拓展九华黄精营销渠道，促进产销对接"⟩
theorem rule_0d26eba84595_12 (e : Evidence) (cs : List Claim) :
    review check_0d26eba84595_12 e cs = .matchesText ↔ applies check_0d26eba84595_12 e cs :=
  matches_iff check_0d26eba84595_12 e cs
example : tests check_0d26eba84595_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《池州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b2db21e6987
原文节选
第十条（节选）　鼓励并支持中小企业参与政府采购和招标投标，按照规定为中小企业预留采购份额。
政策表述与事项
-/
def check_61756dabb70e_10 : Rule := ⟨"", [.encourage, .support], .none, "中小企业参与政府采购和招标投标，按照规定为中小企业预留采购份额"⟩
theorem rule_61756dabb70e_10 (e : Evidence) (cs : List Claim) :
    review check_61756dabb70e_10 e cs = .matchesText ↔ applies check_61756dabb70e_10 e cs :=
  matches_iff check_61756dabb70e_10 e cs
example : tests check_61756dabb70e_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《池州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f6f2832823
原文节选
第七条（节选）　鼓励保险机构开发住宅电梯综合保险产品，提供住宅电梯安全保险服务。
政策表述与事项
-/
def check_2f5904455293_7 : Rule := ⟨"", [.encourage], .none, "保险机构开发住宅电梯综合保险产品，提供住宅电梯安全保险服务"⟩
theorem rule_2f5904455293_7 (e : Evidence) (cs : List Claim) :
    review check_2f5904455293_7 e cs = .matchesText ↔ applies check_2f5904455293_7 e cs :=
  matches_iff check_2f5904455293_7 e cs
example : tests check_2f5904455293_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《池州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
原文节选
第十六条（节选）　鼓励农村村民自愿有偿退出宅基地，补偿标准由县、区人民政府根据本地实际作出规定。
政策表述与事项
-/
def check_ae117bee136b_16 : Rule := ⟨"", [.encourage], .none, "农村村民自愿有偿退出宅基地，补偿标准由县、区人民政府根据本地实际作出规定"⟩
theorem rule_ae117bee136b_16 (e : Evidence) (cs : List Claim) :
    review check_ae117bee136b_16 e cs = .matchesText ↔ applies check_ae117bee136b_16 e cs :=
  matches_iff check_ae117bee136b_16 e cs
example : tests check_ae117bee136b_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文节选
第三十一条（节选）　鼓励原住居民在原址居住，改善生产生活条件，从事当地特色产业的生产经营等相关活动。
政策表述与事项
-/
def check_d8df5b731ae0_31 : Rule := ⟨"", [.encourage], .none, "原住居民在原址居住，改善生产生活条件，从事当地特色产业的生产经营等相关活动"⟩
theorem rule_d8df5b731ae0_31 (e : Evidence) (cs : List Claim) :
    review check_d8df5b731ae0_31 e cs = .matchesText ↔ applies check_d8df5b731ae0_31 e cs :=
  matches_iff check_d8df5b731ae0_31 e cs
example : tests check_d8df5b731ae0_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《池州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a
原文节选
第十五条（节选）　支持依法建立志愿服务队伍，拓宽志愿服务领域，创新志愿服务方式，推动全社会广泛参与志愿服务活动。
政策表述与事项
-/
def check_13d2d2e04aa2_15 : Rule := ⟨"", [.support], .none, "依法建立志愿服务队伍，拓宽志愿服务领域，创新志愿服务方式，推动全社会广泛参与志愿服务活动"⟩
theorem rule_13d2d2e04aa2_15 (e : Evidence) (cs : List Claim) :
    review check_13d2d2e04aa2_15 e cs = .matchesText ↔ applies check_13d2d2e04aa2_15 e cs :=
  matches_iff check_13d2d2e04aa2_15 e cs
example : tests check_13d2d2e04aa2_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《池州市旅游垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a4864d837f4
原文节选
第十条（节选）　倡导旅游经营者提供可循环利用并符合卫生要求的消费用品。
政策表述与事项
-/
def check_258bd5866c6b_10 : Rule := ⟨"", [.advocate], .none, "旅游经营者提供可循环利用并符合卫生要求的消费用品"⟩
theorem rule_258bd5866c6b_10 (e : Evidence) (cs : List Claim) :
    review check_258bd5866c6b_10 e cs = .matchesText ↔ applies check_258bd5866c6b_10 e cs :=
  matches_iff check_258bd5866c6b_10 e cs
example : tests check_258bd5866c6b_10 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
