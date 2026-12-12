import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第五条（节选）　鼓励各县（区）人民政府及其有关部门在现行法治框架内，先行先试开展原创性、差异化探索，对行之有效的改革措施在全市推广。
政策表述与事项
-/
def check_0a599f01b7f1_5 : Rule := ⟨"", [.encourage], .none, "各县（区）人民政府及其有关部门在现行法治框架内，先行先试开展原创性、差异化探索，对行之有效的改革措施在全市推广"⟩
theorem rule_0a599f01b7f1_5 (e : Evidence) (cs : List Claim) :
    review check_0a599f01b7f1_5 e cs = .matchesText ↔ applies check_0a599f01b7f1_5 e cs :=
  matches_iff check_0a599f01b7f1_5 e cs
example : tests check_0a599f01b7f1_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文节选
第七条（节选）　鼓励和支持城市绿化科学研究与创新，推广养护管理先进技术，促进绿化废弃物资源化再利用。
政策表述与事项
-/
def check_599dd72c644a_7 : Rule := ⟨"", [.encourage, .support], .none, "城市绿化科学研究与创新，推广养护管理先进技术，促进绿化废弃物资源化再利用"⟩
theorem rule_599dd72c644a_7 (e : Evidence) (cs : List Claim) :
    review check_599dd72c644a_7 e cs = .matchesText ↔ applies check_599dd72c644a_7 e cs :=
  matches_iff check_599dd72c644a_7 e cs
example : tests check_599dd72c644a_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文节选
第十二条（节选）　鼓励科学栽植牡丹、芍药、木瓜等，建设特色公园。
政策表述与事项
-/
def check_599dd72c644a_12 : Rule := ⟨"", [.encourage], .none, "科学栽植牡丹、芍药、木瓜等，建设特色公园"⟩
theorem rule_599dd72c644a_12 (e : Evidence) (cs : List Claim) :
    review check_599dd72c644a_12 e cs = .matchesText ↔ applies check_599dd72c644a_12 e cs :=
  matches_iff check_599dd72c644a_12 e cs
example : tests check_599dd72c644a_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文节选
第二十二条（节选）　鼓励城市主次干道沿线单位庭院实施通透式绿化，种植观赏性强的植物。
政策表述与事项
-/
def check_599dd72c644a_22 : Rule := ⟨"", [.encourage], .none, "城市主次干道沿线单位庭院实施通透式绿化，种植观赏性强的植物"⟩
theorem rule_599dd72c644a_22 (e : Evidence) (cs : List Claim) :
    review check_599dd72c644a_22 e cs = .matchesText ↔ applies check_599dd72c644a_22 e cs :=
  matches_iff check_599dd72c644a_22 e cs
example : tests check_599dd72c644a_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文节选
第六条（节选）　鼓励采用节能、环保的新技术、新能源，推广应用数字化管理模式，提高城镇容貌和环境卫生管理效能和水平。
政策表述与事项
-/
def check_8a8b041c14cb_6 : Rule := ⟨"", [.encourage], .none, "采用节能、环保的新技术、新能源，推广应用数字化管理模式，提高城镇容貌和环境卫生管理效能和水平"⟩
theorem rule_8a8b041c14cb_6 (e : Evidence) (cs : List Claim) :
    review check_8a8b041c14cb_6 e cs = .matchesText ↔ applies check_8a8b041c14cb_6 e cs :=
  matches_iff check_8a8b041c14cb_6 e cs
example : tests check_8a8b041c14cb_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《菏泽市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702df653e54a12
原文节选
第十二条（节选）　鼓励国家机关、社会团体、企业事业单位、村民委员会、居民委员会对本单位在文明行为促进工作中表现突出的工作人员，按照有关规定进行表扬激励；
政策表述与事项
-/
def check_a34fb5399ec2_12 : Rule := ⟨"", [.encourage], .none, "国家机关、社会团体、企业事业单位、村民委员会、居民委员会对本单位在文明行为促进工作中表现突出的工作人员，按照有关规定进行表扬激励"⟩
theorem rule_a34fb5399ec2_12 (e : Evidence) (cs : List Claim) :
    review check_a34fb5399ec2_12 e cs = .matchesText ↔ applies check_a34fb5399ec2_12 e cs :=
  matches_iff check_a34fb5399ec2_12 e cs
example : tests check_a34fb5399ec2_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《菏泽市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702df653e54a12
原文节选
第十六条（节选）　鼓励国家机关、社会团体、企业事业单位、村民委员会、居民委员会利用本单位场所、设施设立爱心服务点，为户外工作人员以及其他需要帮助的人员提供便利服务。
政策表述与事项
-/
def check_a34fb5399ec2_16 : Rule := ⟨"", [.encourage], .none, "国家机关、社会团体、企业事业单位、村民委员会、居民委员会利用本单位场所、设施设立爱心服务点，为户外工作人员以及其他需要帮助的人员提供便利服务"⟩
theorem rule_a34fb5399ec2_16 (e : Evidence) (cs : List Claim) :
    review check_a34fb5399ec2_16 e cs = .matchesText ↔ applies check_a34fb5399ec2_16 e cs :=
  matches_iff check_a34fb5399ec2_16 e cs
example : tests check_a34fb5399ec2_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《菏泽市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186e408179764ae
原文节选
第二十三条（节选）　鼓励有关部门和单位运用现代技术手段，发挥新兴媒体优势，创新旅游宣传方式，提升宣传效果。
政策表述与事项
-/
def check_309a301c4f9c_23 : Rule := ⟨"", [.encourage], .none, "有关部门和单位运用现代技术手段，发挥新兴媒体优势，创新旅游宣传方式，提升宣传效果"⟩
theorem rule_309a301c4f9c_23 (e : Evidence) (cs : List Claim) :
    review check_309a301c4f9c_23 e cs = .matchesText ↔ applies check_309a301c4f9c_23 e cs :=
  matches_iff check_309a301c4f9c_23 e cs
example : tests check_309a301c4f9c_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《菏泽市牡丹产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c
原文节选
第十九条（节选）　鼓励牡丹生产经营主体采取连锁经营、专卖经营、对接商超、精细化定制等方式，推动品牌营销，拓宽销售渠道。
政策表述与事项
-/
def check_9b63ffe859fa_19 : Rule := ⟨"", [.encourage], .none, "牡丹生产经营主体采取连锁经营、专卖经营、对接商超、精细化定制等方式，推动品牌营销，拓宽销售渠道"⟩
theorem rule_9b63ffe859fa_19 (e : Evidence) (cs : List Claim) :
    review check_9b63ffe859fa_19 e cs = .matchesText ↔ applies check_9b63ffe859fa_19 e cs :=
  matches_iff check_9b63ffe859fa_19 e cs
example : tests check_9b63ffe859fa_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《菏泽市牡丹产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c
原文节选
第二十条（节选）　鼓励牡丹生产经营主体设立品牌消费体验馆、新品发布中心、创意设计坊、产地品牌创新工场等，打造体验式、互动式营销场景，增强消费体验感和吸引力。
政策表述与事项
-/
def check_9b63ffe859fa_20 : Rule := ⟨"", [.encourage], .none, "牡丹生产经营主体设立品牌消费体验馆、新品发布中心、创意设计坊、产地品牌创新工场等，打造体验式、互动式营销场景，增强消费体验感和吸引力"⟩
theorem rule_9b63ffe859fa_20 (e : Evidence) (cs : List Claim) :
    review check_9b63ffe859fa_20 e cs = .matchesText ↔ applies check_9b63ffe859fa_20 e cs :=
  matches_iff check_9b63ffe859fa_20 e cs
example : tests check_9b63ffe859fa_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《菏泽市牡丹产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c
原文节选
第二十六条（节选）　鼓励支持牡丹生产经营主体参加博览会、推介会、品牌发布会等活动，利用报刊、广播、电视、互联网、新兴媒体等宣传自有牡丹品牌，提高品牌知名度和影响力。
政策表述与事项
-/
def check_9b63ffe859fa_26 : Rule := ⟨"", [.encourage, .support], .none, "牡丹生产经营主体参加博览会、推介会、品牌发布会等活动，利用报刊、广播、电视、互联网、新兴媒体等宣传自有牡丹品牌，提高品牌知名度和影响力"⟩
theorem rule_9b63ffe859fa_26 (e : Evidence) (cs : List Claim) :
    review check_9b63ffe859fa_26 e cs = .matchesText ↔ applies check_9b63ffe859fa_26 e cs :=
  matches_iff check_9b63ffe859fa_26 e cs
example : tests check_9b63ffe859fa_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文节选
第三十八条（节选）　鼓励旧居住区综合改造后实施物业管理，由物业服务人根据业主的需求，提供环境卫生保洁、公共秩序维护、设施维修养护、绿化养护和房屋维修养护等物业服务，合理收取物业费。
政策表述与事项
-/
def check_1eda1e2d04f7_38 : Rule := ⟨"", [.encourage], .none, "旧居住区综合改造后实施物业管理，由物业服务人根据业主的需求，提供环境卫生保洁、公共秩序维护、设施维修养护、绿化养护和房屋维修养护等物业服务，合理收取物业费"⟩
theorem rule_1eda1e2d04f7_38 (e : Evidence) (cs : List Claim) :
    review check_1eda1e2d04f7_38 e cs = .matchesText ↔ applies check_1eda1e2d04f7_38 e cs :=
  matches_iff check_1eda1e2d04f7_38 e cs
example : tests check_1eda1e2d04f7_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《菏泽市黄河水资源节约集约利用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11904934fd5
原文节选
第十六条（节选）　鼓励用水单位根据用水情况开展水平衡测试，合理评价用水效益，提高水资源利用效率。
政策表述与事项
-/
def check_dcde4a77fc55_16 : Rule := ⟨"", [.encourage], .none, "用水单位根据用水情况开展水平衡测试，合理评价用水效益，提高水资源利用效率"⟩
theorem rule_dcde4a77fc55_16 (e : Evidence) (cs : List Claim) :
    review check_dcde4a77fc55_16 e cs = .matchesText ↔ applies check_dcde4a77fc55_16 e cs :=
  matches_iff check_dcde4a77fc55_16 e cs
example : tests check_dcde4a77fc55_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
