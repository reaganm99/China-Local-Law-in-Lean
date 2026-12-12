import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第七条（节选）　鼓励行业协会、商会等社会组织结合自身优势，做好人才沟通、联络、推荐、服务等工作。
政策表述与事项
-/
def check_f33efc3ecf96_7 : Rule := ⟨"", [.encourage], .none, "行业协会、商会等社会组织结合自身优势，做好人才沟通、联络、推荐、服务等工作"⟩
theorem rule_f33efc3ecf96_7 (e : Evidence) (cs : List Claim) :
    review check_f33efc3ecf96_7 e cs = .matchesText ↔ applies check_f33efc3ecf96_7 e cs :=
  matches_iff check_f33efc3ecf96_7 e cs
example : tests check_f33efc3ecf96_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河源市农业气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a77286d002370
原文节选
第七条（节选）　鼓励和支持农业气象科研机构、高等院校、企业结合地区实际进行农业气候资源保护和开发利用相关新技术的合作研发、成果转化、应用推广，发展智慧农业，拓展人工智能、大数据、低空探测等技术应用场景，促进农业气象科技发展。
政策表述与事项
-/
def check_efb98bcf45d6_7 : Rule := ⟨"", [.encourage, .support], .none, "农业气象科研机构、高等院校、企业结合地区实际进行农业气候资源保护和开发利用相关新技术的合作研发、成果转化、应用推广，发展智慧农业，拓展人工智能、大数据、低空探测等技术应用场景，促进农业气象科技发展"⟩
theorem rule_efb98bcf45d6_7 (e : Evidence) (cs : List Claim) :
    review check_efb98bcf45d6_7 e cs = .matchesText ↔ applies check_efb98bcf45d6_7 e cs :=
  matches_iff check_efb98bcf45d6_7 e cs
example : tests check_efb98bcf45d6_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河源市农业气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a77286d002370
原文节选
第二十五条（节选）　鼓励和支持创建具有地域特色、通过农产品气候品质评价的产品品牌，提升农产品附加值，建立健全气候生态产品价值实现机制。
政策表述与事项
-/
def check_efb98bcf45d6_25 : Rule := ⟨"", [.encourage, .support], .none, "创建具有地域特色、通过农产品气候品质评价的产品品牌，提升农产品附加值，建立健全气候生态产品价值实现机制"⟩
theorem rule_efb98bcf45d6_25 (e : Evidence) (cs : List Claim) :
    review check_efb98bcf45d6_25 e cs = .matchesText ↔ applies check_efb98bcf45d6_25 e cs :=
  matches_iff check_efb98bcf45d6_25 e cs
example : tests check_efb98bcf45d6_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河源市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d
原文节选
第二十一条（节选）　鼓励单位和个人将其收藏的重点保护恐龙化石委托给本市国有恐龙化石收藏单位代为保管、展示，或者捐赠给本市国有恐龙化石收藏单位收藏。
政策表述与事项
-/
def check_ba3344b437b2_21 : Rule := ⟨"", [.encourage], .none, "单位和个人将其收藏的重点保护恐龙化石委托给本市国有恐龙化石收藏单位代为保管、展示，或者捐赠给本市国有恐龙化石收藏单位收藏"⟩
theorem rule_ba3344b437b2_21 (e : Evidence) (cs : List Claim) :
    review check_ba3344b437b2_21 e cs = .matchesText ↔ applies check_ba3344b437b2_21 e cs :=
  matches_iff check_ba3344b437b2_21 e cs
example : tests check_ba3344b437b2_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河源市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d
原文节选
第二十五条（节选）　鼓励国有恐龙化石收藏单位向社会免费开放，定期利用恐龙地质遗迹开展科学研究、科学普及、文化交流和宣传教育等活动。
政策表述与事项
-/
def check_ba3344b437b2_25 : Rule := ⟨"", [.encourage], .none, "国有恐龙化石收藏单位向社会免费开放，定期利用恐龙地质遗迹开展科学研究、科学普及、文化交流和宣传教育等活动"⟩
theorem rule_ba3344b437b2_25 (e : Evidence) (cs : List Claim) :
    review check_ba3344b437b2_25 e cs = .matchesText ↔ applies check_ba3344b437b2_25 e cs :=
  matches_iff check_ba3344b437b2_25 e cs
example : tests check_ba3344b437b2_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河源市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d
原文节选
第三十条（节选）　支持社会力量运用网络、大数据、云计算、人工智能等信息技术，创新恐龙地质遗迹资源展示利用方式，推动恐龙地质遗迹资源合理利用与科技创新的融合。
政策表述与事项
-/
def check_ba3344b437b2_30 : Rule := ⟨"", [.support], .none, "社会力量运用网络、大数据、云计算、人工智能等信息技术，创新恐龙地质遗迹资源展示利用方式，推动恐龙地质遗迹资源合理利用与科技创新的融合"⟩
theorem rule_ba3344b437b2_30 (e : Evidence) (cs : List Claim) :
    review check_ba3344b437b2_30 e cs = .matchesText ↔ applies check_ba3344b437b2_30 e cs :=
  matches_iff check_ba3344b437b2_30 e cs
example : tests check_ba3344b437b2_30 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河源市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210679fd9369b
原文节选
第八条（节选）　鼓励、支持行业协会制定扬尘污染防治规范，加强行业自律管理。
政策表述与事项
-/
def check_e5f345f5d0d8_8 : Rule := ⟨"", [.encourage, .support], .none, "行业协会制定扬尘污染防治规范，加强行业自律管理"⟩
theorem rule_e5f345f5d0d8_8 (e : Evidence) (cs : List Claim) :
    review check_e5f345f5d0d8_8 e cs = .matchesText ↔ applies check_e5f345f5d0d8_8 e cs :=
  matches_iff check_e5f345f5d0d8_8 e cs
example : tests check_e5f345f5d0d8_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105ef73535bd
原文节选
第五条（节选）　鼓励单位和个人创作、传播有益于文明行为促进的作品，参与文明行为公益宣传。
政策表述与事项
-/
def check_d4e6b0b673cf_5 : Rule := ⟨"", [.encourage], .none, "单位和个人创作、传播有益于文明行为促进的作品，参与文明行为公益宣传"⟩
theorem rule_d4e6b0b673cf_5 (e : Evidence) (cs : List Claim) :
    review check_d4e6b0b673cf_5 e cs = .matchesText ↔ applies check_d4e6b0b673cf_5 e cs :=
  matches_iff check_d4e6b0b673cf_5 e cs
example : tests check_d4e6b0b673cf_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河源市电网建设和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21057543005e7
原文节选
第二十四条（节选）　支持和引导各类电力用户采用多元化绿色用电方式，或者与售电公司、虚拟电厂、负荷聚合商等经营主体合作，按照市场规则参与电力市场化交易和需求响应，获取经济收益。
政策表述与事项
-/
def check_b7c49c099cb0_24 : Rule := ⟨"", [.support, .guide], .none, "各类电力用户采用多元化绿色用电方式，或者与售电公司、虚拟电厂、负荷聚合商等经营主体合作，按照市场规则参与电力市场化交易和需求响应，获取经济收益"⟩
theorem rule_b7c49c099cb0_24 (e : Evidence) (cs : List Claim) :
    review check_b7c49c099cb0_24 e cs = .matchesText ↔ applies check_b7c49c099cb0_24 e cs :=
  matches_iff check_b7c49c099cb0_24 e cs
example : tests check_b7c49c099cb0_24 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文节选
第三十八条（节选）　鼓励和支持博物馆、档案馆、图书馆、纪念馆等充分利用革命旧址数据库，建立数字化展示系统，运用现代媒体和现代技术，创新革命旧址展示利用方式，增强革命历史文化传播的互动性和体验性。
政策表述与事项
-/
def check_3639ae57cd04_38 : Rule := ⟨"", [.encourage, .support], .none, "博物馆、档案馆、图书馆、纪念馆等充分利用革命旧址数据库，建立数字化展示系统，运用现代媒体和现代技术，创新革命旧址展示利用方式，增强革命历史文化传播的互动性和体验性"⟩
theorem rule_3639ae57cd04_38 (e : Evidence) (cs : List Claim) :
    review check_3639ae57cd04_38 e cs = .matchesText ↔ applies check_3639ae57cd04_38 e cs :=
  matches_iff check_3639ae57cd04_38 e cs
example : tests check_3639ae57cd04_38 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文节选
第四十一条（节选）　鼓励志愿者和志愿服务组织参与革命旧址的保护工作，在革命旧址开展指路咨询、疏导群众、义务讲解、辅教支教等志愿服务活动。
政策表述与事项
-/
def check_3639ae57cd04_41 : Rule := ⟨"", [.encourage], .none, "志愿者和志愿服务组织参与革命旧址的保护工作，在革命旧址开展指路咨询、疏导群众、义务讲解、辅教支教等志愿服务活动"⟩
theorem rule_3639ae57cd04_41 (e : Evidence) (cs : List Claim) :
    review check_3639ae57cd04_41 e cs = .matchesText ↔ applies check_3639ae57cd04_41 e cs :=
  matches_iff check_3639ae57cd04_41 e cs
example : tests check_3639ae57cd04_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
