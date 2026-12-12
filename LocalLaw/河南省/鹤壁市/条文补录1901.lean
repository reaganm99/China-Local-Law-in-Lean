import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《鹤壁市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed89d353e7b62
原文节选
第十七条（节选）　鼓励、支持村民在传统村落内生产生活，传承鹤壁窑古瓷烧制、泥咕咕制作、大湖黄酒酿造等工艺技艺，讲述朝歌与封神榜、五岩山与孙思邈、阿斗寨与刘禅等历史传说，颂扬八路军在王家辿、刘邓大军在石林等革命故事，赓续本土年节、庙会等风情民俗。
政策表述与事项
-/
def check_dae0d98ef92d_17 : Rule := ⟨"", [.encourage, .support], .none, "村民在传统村落内生产生活，传承鹤壁窑古瓷烧制、泥咕咕制作、大湖黄酒酿造等工艺技艺，讲述朝歌与封神榜、五岩山与孙思邈、阿斗寨与刘禅等历史传说，颂扬八路军在王家辿、刘邓大军在石林等革命故事，赓续本土年节、庙会等风情民俗"⟩
theorem rule_dae0d98ef92d_17 (e : Evidence) (cs : List Claim) :
    review check_dae0d98ef92d_17 e cs = .matchesText ↔ applies check_dae0d98ef92d_17 e cs :=
  matches_iff check_dae0d98ef92d_17 e cs
example : tests check_dae0d98ef92d_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鹤壁市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1a4b6d94d2c
原文节选
第十九条（节选）　支持有条件的公园在草坪、林下空间等区域划定开放共享区域，满足人民群众搭建帐篷、运动健身、休闲游憩等户外活动需求。
政策表述与资格
-/
def check_5c0c15245c16_19 : Rule := ⟨"", [.support], .qualification "有条件的", "公园在草坪、林下空间等区域划定开放共享区域，满足人民群众搭建帐篷、运动健身、休闲游憩等户外活动需求"⟩
theorem rule_5c0c15245c16_19 (e : Evidence) (cs : List Claim) :
    review check_5c0c15245c16_19 e cs = .matchesText ↔ applies check_5c0c15245c16_19 e cs :=
  matches_iff check_5c0c15245c16_19 e cs
example : tests check_5c0c15245c16_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019454aa18d64995
原文节选
第六条（节选）　支持社会力量参与居家社区养老服务，推进养老事业与产业协同发展，满足老年人多层次、多元化、个性化的服务需求。
政策表述与事项
-/
def check_cf4b205d10d3_6 : Rule := ⟨"", [.support], .none, "社会力量参与居家社区养老服务，推进养老事业与产业协同发展，满足老年人多层次、多元化、个性化的服务需求"⟩
theorem rule_cf4b205d10d3_6 (e : Evidence) (cs : List Claim) :
    review check_cf4b205d10d3_6 e cs = .matchesText ↔ applies check_cf4b205d10d3_6 e cs :=
  matches_iff check_cf4b205d10d3_6 e cs
example : tests check_cf4b205d10d3_6 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鹤壁市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019454aa18d64995
原文节选
第十条（节选）　鼓励社会力量将闲置的医院、学校、企业厂房、商业设施、农村集体房屋以及其他可利用的社会资源，依法改造后用于居家社区养老服务。
政策表述与事项
-/
def check_cf4b205d10d3_10 : Rule := ⟨"", [.encourage], .none, "社会力量将闲置的医院、学校、企业厂房、商业设施、农村集体房屋以及其他可利用的社会资源，依法改造后用于居家社区养老服务"⟩
theorem rule_cf4b205d10d3_10 (e : Evidence) (cs : List Claim) :
    review check_cf4b205d10d3_10 e cs = .matchesText ↔ applies check_cf4b205d10d3_10 e cs :=
  matches_iff check_cf4b205d10d3_10 e cs
example : tests check_cf4b205d10d3_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鹤壁市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019454aa18d64995
原文节选
第二十条（节选）　鼓励各类教育机构通过多种形式举办或者参与老年教育，在农村幸福院、社区养老服务中心等开设老年教育教学点，方便老年人就近学习。
政策表述与事项
-/
def check_cf4b205d10d3_20 : Rule := ⟨"", [.encourage], .none, "各类教育机构通过多种形式举办或者参与老年教育，在农村幸福院、社区养老服务中心等开设老年教育教学点，方便老年人就近学习"⟩
theorem rule_cf4b205d10d3_20 (e : Evidence) (cs : List Claim) :
    review check_cf4b205d10d3_20 e cs = .matchesText ↔ applies check_cf4b205d10d3_20 e cs :=
  matches_iff check_cf4b205d10d3_20 e cs
example : tests check_cf4b205d10d3_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第十八条（节选）　鼓励和支持有资质的企业在商场、社区、学校等设置废弃电池、节能灯管回收网点，通过以旧换新、政府补贴等方式对废弃电池、节能灯管进行回收和再利用。
政策表述与事项
-/
def check_815670e9a2aa_18 : Rule := ⟨"", [.encourage, .support], .none, "有资质的企业在商场、社区、学校等设置废弃电池、节能灯管回收网点，通过以旧换新、政府补贴等方式对废弃电池、节能灯管进行回收和再利用"⟩
theorem rule_815670e9a2aa_18 (e : Evidence) (cs : List Claim) :
    review check_815670e9a2aa_18 e cs = .matchesText ↔ applies check_815670e9a2aa_18 e cs :=
  matches_iff check_815670e9a2aa_18 e cs
example : tests check_815670e9a2aa_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鹤壁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
原文节选
第二十二条（节选）　鼓励公民见义勇为，依法保护和奖励见义勇为人员。
政策表述与事项
-/
def check_7ba15b4c85b7_22 : Rule := ⟨"", [.encourage], .none, "公民见义勇为，依法保护和奖励见义勇为人员"⟩
theorem rule_7ba15b4c85b7_22 (e : Evidence) (cs : List Claim) :
    review check_7ba15b4c85b7_22 e cs = .matchesText ↔ applies check_7ba15b4c85b7_22 e cs :=
  matches_iff check_7ba15b4c85b7_22 e cs
example : tests check_7ba15b4c85b7_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鹤壁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
原文节选
第二十三条（节选）　鼓励公民参与慈善公益活动，维护慈善公益活动当事人的合法权益。
政策表述与事项
-/
def check_7ba15b4c85b7_23 : Rule := ⟨"", [.encourage], .none, "公民参与慈善公益活动，维护慈善公益活动当事人的合法权益"⟩
theorem rule_7ba15b4c85b7_23 (e : Evidence) (cs : List Claim) :
    review check_7ba15b4c85b7_23 e cs = .matchesText ↔ applies check_7ba15b4c85b7_23 e cs :=
  matches_iff check_7ba15b4c85b7_23 e cs
example : tests check_7ba15b4c85b7_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鹤壁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
原文节选
第二十四条（节选）　倡导、鼓励单位和个人开展先进文化的传播、优秀传统的传承和科学知识的普及活动。
政策表述与事项
-/
def check_7ba15b4c85b7_24 : Rule := ⟨"", [.advocate, .encourage], .none, "单位和个人开展先进文化的传播、优秀传统的传承和科学知识的普及活动"⟩
theorem rule_7ba15b4c85b7_24 (e : Evidence) (cs : List Claim) :
    review check_7ba15b4c85b7_24 e cs = .matchesText ↔ applies check_7ba15b4c85b7_24 e cs :=
  matches_iff check_7ba15b4c85b7_24 e cs
example : tests check_7ba15b4c85b7_24 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鹤壁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
原文节选
第二十五条（节选）　倡导移风易俗、弘扬时代新风。
政策表述与事项
-/
def check_7ba15b4c85b7_25 : Rule := ⟨"", [.advocate], .none, "移风易俗、弘扬时代新风"⟩
theorem rule_7ba15b4c85b7_25 (e : Evidence) (cs : List Claim) :
    review check_7ba15b4c85b7_25 e cs = .matchesText ↔ applies check_7ba15b4c85b7_25 e cs :=
  matches_iff check_7ba15b4c85b7_25 e cs
example : tests check_7ba15b4c85b7_25 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鹤壁市浚县古城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d4c2b60463
原文节选
第九条（节选）　鼓励单位和个人通过捐赠、资助、投资、设立公益性基金、提供技术、志愿服务、提出意见建议、开展文化研究等方式，参与古城保护工作。
政策表述与事项
-/
def check_a41118621cb2_9 : Rule := ⟨"", [.encourage], .none, "单位和个人通过捐赠、资助、投资、设立公益性基金、提供技术、志愿服务、提出意见建议、开展文化研究等方式，参与古城保护工作"⟩
theorem rule_a41118621cb2_9 (e : Evidence) (cs : List Claim) :
    review check_a41118621cb2_9 e cs = .matchesText ↔ applies check_a41118621cb2_9 e cs :=
  matches_iff check_a41118621cb2_9 e cs
example : tests check_a41118621cb2_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鹤壁市辛村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185816823860b19
原文节选
第十八条（节选）　鼓励和支持公民、法人或者其他组织利用出土文物以及相关研究成果，开发辛村遗址特色文化创意产品和衍生产品，发展文化创意产业。
政策表述与事项
-/
def check_1caf5587da9b_18 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人或者其他组织利用出土文物以及相关研究成果，开发辛村遗址特色文化创意产品和衍生产品，发展文化创意产业"⟩
theorem rule_1caf5587da9b_18 (e : Evidence) (cs : List Claim) :
    review check_1caf5587da9b_18 e cs = .matchesText ↔ applies check_1caf5587da9b_18 e cs :=
  matches_iff check_1caf5587da9b_18 e cs
example : tests check_1caf5587da9b_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
