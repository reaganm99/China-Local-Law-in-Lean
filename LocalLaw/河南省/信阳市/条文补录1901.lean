import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文节选
第四条（节选）　鼓励业主中的中国共产党党员、人大代表、政协委员、公职人员等积极参与物业管理活动，发挥模范带头作用。
政策表述与事项
-/
def check_f56bef3f9b7c_4 : Rule := ⟨"", [.encourage], .none, "业主中的中国共产党党员、人大代表、政协委员、公职人员等积极参与物业管理活动，发挥模范带头作用"⟩
theorem rule_f56bef3f9b7c_4 (e : Evidence) (cs : List Claim) :
    review check_f56bef3f9b7c_4 e cs = .matchesText ↔ applies check_f56bef3f9b7c_4 e cs :=
  matches_iff check_f56bef3f9b7c_4 e cs
example : tests check_f56bef3f9b7c_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文节选
第二十五条（节选）　鼓励有条件的物业服务人为业主提供烹饪、保洁等家政服务，为老年人、婴幼儿开展助餐、助浴、助洁、助行、助医、助急、照料看护等服务。
政策表述与资格
-/
def check_f56bef3f9b7c_25 : Rule := ⟨"", [.encourage], .qualification "有条件的", "物业服务人为业主提供烹饪、保洁等家政服务，为老年人、婴幼儿开展助餐、助浴、助洁、助行、助医、助急、照料看护等服务"⟩
theorem rule_f56bef3f9b7c_25 (e : Evidence) (cs : List Claim) :
    review check_f56bef3f9b7c_25 e cs = .matchesText ↔ applies check_f56bef3f9b7c_25 e cs :=
  matches_iff check_f56bef3f9b7c_25 e cs
example : tests check_f56bef3f9b7c_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市信阳毛尖茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb1b798e4534c
原文节选
第二十九条（节选）　支持茶旅融合发展，加强茶园休闲观光设施建设，建设茶坊、茶庄园、茶旅特色小镇和茶文化旅游景区，推动茶区景区、茶旅文化、茶旅康养一体化发展，打造美丽茶乡。
政策表述与事项
-/
def check_c7aa218003b2_29 : Rule := ⟨"", [.support], .none, "茶旅融合发展，加强茶园休闲观光设施建设，建设茶坊、茶庄园、茶旅特色小镇和茶文化旅游景区，推动茶区景区、茶旅文化、茶旅康养一体化发展，打造美丽茶乡"⟩
theorem rule_c7aa218003b2_29 (e : Evidence) (cs : List Claim) :
    review check_c7aa218003b2_29 e cs = .matchesText ↔ applies check_c7aa218003b2_29 e cs :=
  matches_iff check_c7aa218003b2_29 e cs
example : tests check_c7aa218003b2_29 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文节选
第二十六条（节选）　鼓励有条件的机关、企事业单位的专用停车场向社会开放，实现停车资源共享。
政策表述与资格
-/
def check_878f8b2750ab_26 : Rule := ⟨"", [.encourage], .qualification "有条件的", "机关、企事业单位的专用停车场向社会开放，实现停车资源共享"⟩
theorem rule_878f8b2750ab_26 (e : Evidence) (cs : List Claim) :
    review check_878f8b2750ab_26 e cs = .matchesText ↔ applies check_878f8b2750ab_26 e cs :=
  matches_iff check_878f8b2750ab_26 e cs
example : tests check_878f8b2750ab_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文节选
第二十七条（节选）　鼓励公共停车场和其他专用停车场根据市、县人民政府的要求，免费向公众开放。
政策表述与事项
-/
def check_878f8b2750ab_27 : Rule := ⟨"", [.encourage], .none, "公共停车场和其他专用停车场根据市、县人民政府的要求，免费向公众开放"⟩
theorem rule_878f8b2750ab_27 (e : Evidence) (cs : List Claim) :
    review check_878f8b2750ab_27 e cs = .matchesText ↔ applies check_878f8b2750ab_27 e cs :=
  matches_iff check_878f8b2750ab_27 e cs
example : tests check_878f8b2750ab_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
原文节选
第九条（节选）　鼓励开展城乡人居环境综合治理科学技术研究工作，推广、应用数字化治理和绿色环保等先进技术，提高城乡人居环境综合治理水平。
政策表述与事项
-/
def check_37343e54f7f2_9 : Rule := ⟨"", [.encourage], .none, "开展城乡人居环境综合治理科学技术研究工作，推广、应用数字化治理和绿色环保等先进技术，提高城乡人居环境综合治理水平"⟩
theorem rule_37343e54f7f2_9 (e : Evidence) (cs : List Claim) :
    review check_37343e54f7f2_9 e cs = .matchesText ↔ applies check_37343e54f7f2_9 e cs :=
  matches_iff check_37343e54f7f2_9 e cs
example : tests check_37343e54f7f2_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
原文节选
第十七条（节选）　鼓励有条件的村庄统筹考虑基础设施布局、公共空间节点、建筑布点和景观风貌等，建设宜居宜业和美乡村。
政策表述与资格
-/
def check_37343e54f7f2_17 : Rule := ⟨"", [.encourage], .qualification "有条件的", "村庄统筹考虑基础设施布局、公共空间节点、建筑布点和景观风貌等，建设宜居宜业和美乡村"⟩
theorem rule_37343e54f7f2_17 (e : Evidence) (cs : List Claim) :
    review check_37343e54f7f2_17 e cs = .matchesText ↔ applies check_37343e54f7f2_17 e cs :=
  matches_iff check_37343e54f7f2_17 e cs
example : tests check_37343e54f7f2_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
原文节选
第十八条（节选）　鼓励在庭院、水旁、路旁、村旁、宅旁种植果蔬、花木，推进村庄菜园化、果园化、花园化、游园化。
政策表述与事项
-/
def check_37343e54f7f2_18 : Rule := ⟨"", [.encourage], .none, "在庭院、水旁、路旁、村旁、宅旁种植果蔬、花木，推进村庄菜园化、果园化、花园化、游园化"⟩
theorem rule_37343e54f7f2_18 (e : Evidence) (cs : List Claim) :
    review check_37343e54f7f2_18 e cs = .matchesText ↔ applies check_37343e54f7f2_18 e cs :=
  matches_iff check_37343e54f7f2_18 e cs
example : tests check_37343e54f7f2_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第十八条（节选）　鼓励利用城乡社区综合服务设施等场所，为居（村）民婚丧嫁娶等提供普惠性社会服务。
政策表述与事项
-/
def check_dc728825f41d_18 : Rule := ⟨"", [.encourage], .none, "利用城乡社区综合服务设施等场所，为居（村）民婚丧嫁娶等提供普惠性社会服务"⟩
theorem rule_dc728825f41d_18 (e : Evidence) (cs : List Claim) :
    review check_dc728825f41d_18 e cs = .matchesText ↔ applies check_dc728825f41d_18 e cs :=
  matches_iff check_dc728825f41d_18 e cs
example : tests check_dc728825f41d_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第二十九条（节选）　支持、引导驻城乡社区单位向居（村）民免费开放停车场地、文化体育设施、会议活动场地等资源。
政策表述与事项
-/
def check_dc728825f41d_29 : Rule := ⟨"", [.support, .guide], .none, "驻城乡社区单位向居（村）民免费开放停车场地、文化体育设施、会议活动场地等资源"⟩
theorem rule_dc728825f41d_29 (e : Evidence) (cs : List Claim) :
    review check_dc728825f41d_29 e cs = .matchesText ↔ applies check_dc728825f41d_29 e cs :=
  matches_iff check_dc728825f41d_29 e cs
example : tests check_dc728825f41d_29 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《信阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f
原文节选
第十四条（节选）　鼓励运用物联网等信息化技术对井盖进行安全管理，提高安全性能，防范事故发生。
政策表述与事项
-/
def check_667813961dc9_14 : Rule := ⟨"", [.encourage], .none, "运用物联网等信息化技术对井盖进行安全管理，提高安全性能，防范事故发生"⟩
theorem rule_667813961dc9_14 (e : Evidence) (cs : List Claim) :
    review check_667813961dc9_14 e cs = .matchesText ↔ applies check_667813961dc9_14 e cs :=
  matches_iff check_667813961dc9_14 e cs
example : tests check_667813961dc9_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《信阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f
原文节选
第二十五条（节选）　鼓励自建排水设施产权人委托公共排水设施的运行维护单位，对排水设施进行一体化专业维护。
政策表述与事项
-/
def check_667813961dc9_25 : Rule := ⟨"", [.encourage], .none, "自建排水设施产权人委托公共排水设施的运行维护单位，对排水设施进行一体化专业维护"⟩
theorem rule_667813961dc9_25 (e : Evidence) (cs : List Claim) :
    review check_667813961dc9_25 e cs = .matchesText ↔ applies check_667813961dc9_25 e cs :=
  matches_iff check_667813961dc9_25 e cs
example : tests check_667813961dc9_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
原文节选
第六条（节选）　鼓励和支持城市绿化科学研究，推广先进技术，发展节约型绿化，推进海绵型城市绿地建设，提高城市绿化科学技术和艺术水平。
政策表述与事项
-/
def check_413eaeab29a8_6 : Rule := ⟨"", [.encourage, .support], .none, "城市绿化科学研究，推广先进技术，发展节约型绿化，推进海绵型城市绿地建设，提高城市绿化科学技术和艺术水平"⟩
theorem rule_413eaeab29a8_6 (e : Evidence) (cs : List Claim) :
    review check_413eaeab29a8_6 e cs = .matchesText ↔ applies check_413eaeab29a8_6 e cs :=
  matches_iff check_413eaeab29a8_6 e cs
example : tests check_413eaeab29a8_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
原文节选
第二十二条（节选）　鼓励建设林荫停车场，林荫停车场绿化遮阴面积不低于停车场面积的百分之三十。
政策表述与事项
-/
def check_413eaeab29a8_22 : Rule := ⟨"", [.encourage], .none, "建设林荫停车场，林荫停车场绿化遮阴面积不低于停车场面积的百分之三十"⟩
theorem rule_413eaeab29a8_22 (e : Evidence) (cs : List Claim) :
    review check_413eaeab29a8_22 e cs = .matchesText ↔ applies check_413eaeab29a8_22 e cs :=
  matches_iff check_413eaeab29a8_22 e cs
example : tests check_413eaeab29a8_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《信阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
原文节选
第十八条（节选）　倡导公民积极参与社会公德、职业道德、家庭美德、个人品德建设。
政策表述与事项
-/
def check_75bcef496782_18 : Rule := ⟨"", [.advocate], .none, "公民积极参与社会公德、职业道德、家庭美德、个人品德建设"⟩
theorem rule_75bcef496782_18 (e : Evidence) (cs : List Claim) :
    review check_75bcef496782_18 e cs = .matchesText ↔ applies check_75bcef496782_18 e cs :=
  matches_iff check_75bcef496782_18 e cs
example : tests check_75bcef496782_18 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《信阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
原文节选
第二十二条（节选）　倡导公民为他人提供紧急救助，为需要紧急救助的人拨打紧急救助电话。
政策表述与事项
-/
def check_75bcef496782_22 : Rule := ⟨"", [.advocate], .none, "公民为他人提供紧急救助，为需要紧急救助的人拨打紧急救助电话"⟩
theorem rule_75bcef496782_22 (e : Evidence) (cs : List Claim) :
    review check_75bcef496782_22 e cs = .matchesText ↔ applies check_75bcef496782_22 e cs :=
  matches_iff check_75bcef496782_22 e cs
example : tests check_75bcef496782_22 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《信阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
原文节选
第二十三条（节选）　倡导社会新风，提倡婚事简办，不索要高价彩礼；
政策表述与事项
-/
def check_75bcef496782_23 : Rule := ⟨"", [.advocate], .none, "社会新风，提倡婚事简办，不索要高价彩礼"⟩
theorem rule_75bcef496782_23 (e : Evidence) (cs : List Claim) :
    review check_75bcef496782_23 e cs = .matchesText ↔ applies check_75bcef496782_23 e cs :=
  matches_iff check_75bcef496782_23 e cs
example : tests check_75bcef496782_23 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《信阳市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b59b4a063af
原文节选
第十一条（节选）　鼓励民宿经营者投保公众责任险、食品安全责任险、人身意外伤害险、财产险等商业保险，防范经营风险。
政策表述与事项
-/
def check_ab519164291f_11 : Rule := ⟨"", [.encourage], .none, "民宿经营者投保公众责任险、食品安全责任险、人身意外伤害险、财产险等商业保险，防范经营风险"⟩
theorem rule_ab519164291f_11 (e : Evidence) (cs : List Claim) :
    review check_ab519164291f_11 e cs = .matchesText ↔ applies check_ab519164291f_11 e cs :=
  matches_iff check_ab519164291f_11 e cs
example : tests check_ab519164291f_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《信阳市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b59b4a063af
原文节选
第十三条（节选）　鼓励民宿经营者传承、展示、推广信阳菜，实现信阳饮食文化的活态传承与产业价值提升。
政策表述与事项
-/
def check_ab519164291f_13 : Rule := ⟨"", [.encourage], .none, "民宿经营者传承、展示、推广信阳菜，实现信阳饮食文化的活态传承与产业价值提升"⟩
theorem rule_ab519164291f_13 (e : Evidence) (cs : List Claim) :
    review check_ab519164291f_13 e cs = .matchesText ↔ applies check_ab519164291f_13 e cs :=
  matches_iff check_ab519164291f_13 e cs
example : tests check_ab519164291f_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《信阳市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b59b4a063af
原文节选
第十五条（节选）　支持本地民宿经营者做强做优做大自主品牌，开展连锁经营；
政策表述与事项
-/
def check_ab519164291f_15 : Rule := ⟨"", [.support], .none, "本地民宿经营者做强做优做大自主品牌，开展连锁经营"⟩
theorem rule_ab519164291f_15 (e : Evidence) (cs : List Claim) :
    review check_ab519164291f_15 e cs = .matchesText ↔ applies check_ab519164291f_15 e cs :=
  matches_iff check_ab519164291f_15 e cs
example : tests check_ab519164291f_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《信阳市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b59b4a063af
原文节选
第十六条（节选）　鼓励民宿经营者建立全流程数字化管理体系，实现智慧化运营、智能化服务、个性化体验。
政策表述与事项
-/
def check_ab519164291f_16 : Rule := ⟨"", [.encourage], .none, "民宿经营者建立全流程数字化管理体系，实现智慧化运营、智能化服务、个性化体验"⟩
theorem rule_ab519164291f_16 (e : Evidence) (cs : List Claim) :
    review check_ab519164291f_16 e cs = .matchesText ↔ applies check_ab519164291f_16 e cs :=
  matches_iff check_ab519164291f_16 e cs
example : tests check_ab519164291f_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《信阳市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9
原文节选
第二十九条（节选）　鼓励和支持博物馆、档案馆、纪念馆、陈列馆、图书馆等建立数字化展示系统和开发创意产品，利用现代传播方式拓展红色文化教育。
政策表述与事项
-/
def check_9d14e8868137_29 : Rule := ⟨"", [.encourage, .support], .none, "博物馆、档案馆、纪念馆、陈列馆、图书馆等建立数字化展示系统和开发创意产品，利用现代传播方式拓展红色文化教育"⟩
theorem rule_9d14e8868137_29 (e : Evidence) (cs : List Claim) :
    review check_9d14e8868137_29 e cs = .matchesText ↔ applies check_9d14e8868137_29 e cs :=
  matches_iff check_9d14e8868137_29 e cs
example : tests check_9d14e8868137_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《信阳市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9
原文节选
第三十条（节选）　支持将具备开放条件的不可移动红色资源开发为文化活动场所，向社会公众免费开放。
政策表述与事项
-/
def check_9d14e8868137_30 : Rule := ⟨"", [.support], .none, "将具备开放条件的不可移动红色资源开发为文化活动场所，向社会公众免费开放"⟩
theorem rule_9d14e8868137_30 (e : Evidence) (cs : List Claim) :
    review check_9d14e8868137_30 e cs = .matchesText ↔ applies check_9d14e8868137_30 e cs :=
  matches_iff check_9d14e8868137_30 e cs
example : tests check_9d14e8868137_30 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
原文节选
第十一条（节选）　引导和鼓励农民科学施肥，科学处置农业废弃物，防治农业面源污染。
政策表述与事项
-/
def check_d080b10cadfd_11 : Rule := ⟨"", [.guide, .encourage], .none, "农民科学施肥，科学处置农业废弃物，防治农业面源污染"⟩
theorem rule_d080b10cadfd_11 (e : Evidence) (cs : List Claim) :
    review check_d080b10cadfd_11 e cs = .matchesText ↔ applies check_d080b10cadfd_11 e cs :=
  matches_iff check_d080b10cadfd_11 e cs
example : tests check_d080b10cadfd_11 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
