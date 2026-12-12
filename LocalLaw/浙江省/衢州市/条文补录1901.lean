import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《衢州市南孔文化传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
原文节选
第三十七条（节选）　鼓励社会资本投资南孔文化产业，促进南孔文化研究和发展。
政策表述与事项
-/
def check_a7216d840af1_37 : Rule := ⟨"", [.encourage], .none, "社会资本投资南孔文化产业，促进南孔文化研究和发展"⟩
theorem rule_a7216d840af1_37 (e : Evidence) (cs : List Claim) :
    review check_a7216d840af1_37 e cs = .matchesText ↔ applies check_a7216d840af1_37 e cs :=
  matches_iff check_a7216d840af1_37 e cs
example : tests check_a7216d840af1_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文节选
第八条（节选）　鼓励组织和个人通过捐赠、资助、提供技术或者志愿服务等方式，参与历史文化街区的保护利用。
政策表述与事项
-/
def check_4b0f51f78fb4_8 : Rule := ⟨"", [.encourage], .none, "组织和个人通过捐赠、资助、提供技术或者志愿服务等方式，参与历史文化街区的保护利用"⟩
theorem rule_4b0f51f78fb4_8 (e : Evidence) (cs : List Claim) :
    review check_4b0f51f78fb4_8 e cs = .matchesText ↔ applies check_4b0f51f78fb4_8 e cs :=
  matches_iff check_4b0f51f78fb4_8 e cs
example : tests check_4b0f51f78fb4_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第八条（节选）　鼓励组织和个人以志愿服务、捐赠或者投资等形式，参与促进围棋发展振兴。
政策表述与事项
-/
def check_1c458dddcc82_8 : Rule := ⟨"", [.encourage], .none, "组织和个人以志愿服务、捐赠或者投资等形式，参与促进围棋发展振兴"⟩
theorem rule_1c458dddcc82_8 (e : Evidence) (cs : List Claim) :
    review check_1c458dddcc82_8 e cs = .matchesText ↔ applies check_1c458dddcc82_8 e cs :=
  matches_iff check_1c458dddcc82_8 e cs
example : tests check_1c458dddcc82_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第十四条（节选）　鼓励组织和个人等社会力量依法设立围棋博物馆、展览馆，并向社会开放。
政策表述与事项
-/
def check_1c458dddcc82_14 : Rule := ⟨"", [.encourage], .none, "组织和个人等社会力量依法设立围棋博物馆、展览馆，并向社会开放"⟩
theorem rule_1c458dddcc82_14 (e : Evidence) (cs : List Claim) :
    review check_1c458dddcc82_14 e cs = .matchesText ↔ applies check_1c458dddcc82_14 e cs :=
  matches_iff check_1c458dddcc82_14 e cs
example : tests check_1c458dddcc82_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第二十条（节选）　鼓励围棋协会、围棋棋院、围棋俱乐部以及围棋培训机构等单位运用互联网技术，通过建立围棋网站、开发围棋益智游戏等方式，推动围棋普及。
政策表述与事项
-/
def check_1c458dddcc82_20 : Rule := ⟨"", [.encourage], .none, "围棋协会、围棋棋院、围棋俱乐部以及围棋培训机构等单位运用互联网技术，通过建立围棋网站、开发围棋益智游戏等方式，推动围棋普及"⟩
theorem rule_1c458dddcc82_20 (e : Evidence) (cs : List Claim) :
    review check_1c458dddcc82_20 e cs = .matchesText ↔ applies check_1c458dddcc82_20 e cs :=
  matches_iff check_1c458dddcc82_20 e cs
example : tests check_1c458dddcc82_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第二十六条（节选）　鼓励组织和个人依法设立围棋棋院、围棋俱乐部等围棋机构，开展围棋比赛、烂柯围棋文化宣传等活动。
政策表述与事项
-/
def check_1c458dddcc82_26 : Rule := ⟨"", [.encourage], .none, "组织和个人依法设立围棋棋院、围棋俱乐部等围棋机构，开展围棋比赛、烂柯围棋文化宣传等活动"⟩
theorem rule_1c458dddcc82_26 (e : Evidence) (cs : List Claim) :
    review check_1c458dddcc82_26 e cs = .matchesText ↔ applies check_1c458dddcc82_26 e cs :=
  matches_iff check_1c458dddcc82_26 e cs
example : tests check_1c458dddcc82_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第十二条（节选）　鼓励建设植物科学展示、观赏栽植和园林造景有机结合的植物园，并列入相关建设规划。
政策表述与事项
-/
def check_6479b605db2b_12 : Rule := ⟨"", [.encourage], .none, "建设植物科学展示、观赏栽植和园林造景有机结合的植物园，并列入相关建设规划"⟩
theorem rule_6479b605db2b_12 (e : Evidence) (cs : List Claim) :
    review check_6479b605db2b_12 e cs = .matchesText ↔ applies check_6479b605db2b_12 e cs :=
  matches_iff check_6479b605db2b_12 e cs
example : tests check_6479b605db2b_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第二十二条（节选）　鼓励金融机构使用碳评价或者碳积分，为企业、个人提供优惠金融产品和特色服务。
政策表述与事项
-/
def check_6479b605db2b_22 : Rule := ⟨"", [.encourage], .none, "金融机构使用碳评价或者碳积分，为企业、个人提供优惠金融产品和特色服务"⟩
theorem rule_6479b605db2b_22 (e : Evidence) (cs : List Claim) :
    review check_6479b605db2b_22 e cs = .matchesText ↔ applies check_6479b605db2b_22 e cs :=
  matches_iff check_6479b605db2b_22 e cs
example : tests check_6479b605db2b_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第二十五条（节选）　鼓励、支持单位和个人以兴办实体、资助项目、提供服务、捐款捐物等方式，参与特色文化传承发展工作，开发与特色文化相关的内容创作、创意设计、媒体传播、版权贸易等特色产品和服务。
政策表述与事项
-/
def check_6479b605db2b_25 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人以兴办实体、资助项目、提供服务、捐款捐物等方式，参与特色文化传承发展工作，开发与特色文化相关的内容创作、创意设计、媒体传播、版权贸易等特色产品和服务"⟩
theorem rule_6479b605db2b_25 (e : Evidence) (cs : List Claim) :
    review check_6479b605db2b_25 e cs = .matchesText ↔ applies check_6479b605db2b_25 e cs :=
  matches_iff check_6479b605db2b_25 e cs
example : tests check_6479b605db2b_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衢州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a828a5b2a9b
原文节选
第十一条（节选）　鼓励、支持和引导本村、社区党组织领导成员、村（居）民委员会成员担任网格长、专职网格员。
政策表述与事项
-/
def check_5846782de0c8_11 : Rule := ⟨"", [.encourage, .support, .guide], .none, "本村、社区党组织领导成员、村（居）民委员会成员担任网格长、专职网格员"⟩
theorem rule_5846782de0c8_11 (e : Evidence) (cs : List Claim) :
    review check_5846782de0c8_11 e cs = .matchesText ↔ applies check_5846782de0c8_11 e cs :=
  matches_iff check_5846782de0c8_11 e cs
example : tests check_5846782de0c8_11 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文节选
第四条（节选）　倡导老年人建立文明、健康、积极、合理的养老消费方式。
政策表述与事项
-/
def check_e7d352b9b692_4 : Rule := ⟨"", [.advocate], .none, "老年人建立文明、健康、积极、合理的养老消费方式"⟩
theorem rule_e7d352b9b692_4 (e : Evidence) (cs : List Claim) :
    review check_e7d352b9b692_4 e cs = .matchesText ↔ applies check_e7d352b9b692_4 e cs :=
  matches_iff check_e7d352b9b692_4 e cs
example : tests check_e7d352b9b692_4 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文节选
第二十五条（节选）　鼓励各类教育机构通过多种形式举办或者参与老年教育，在农村文化礼堂、乡村振兴讲堂、乡镇（街道）居家养老服务中心、村（社区）居家养老服务照料中心等开设老年教育教学点，方便老年人就近学习。
政策表述与事项
-/
def check_e7d352b9b692_25 : Rule := ⟨"", [.encourage], .none, "各类教育机构通过多种形式举办或者参与老年教育，在农村文化礼堂、乡村振兴讲堂、乡镇（街道）居家养老服务中心、村（社区）居家养老服务照料中心等开设老年教育教学点，方便老年人就近学习"⟩
theorem rule_e7d352b9b692_25 (e : Evidence) (cs : List Claim) :
    review check_e7d352b9b692_25 e cs = .matchesText ↔ applies check_e7d352b9b692_25 e cs :=
  matches_iff check_e7d352b9b692_25 e cs
example : tests check_e7d352b9b692_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文节选
第二十一条（节选）　倡导在日常生活和公务活动中使用作揖礼。
政策表述与事项
-/
def check_96feec3a0e45_21 : Rule := ⟨"", [.advocate], .none, "在日常生活和公务活动中使用作揖礼"⟩
theorem rule_96feec3a0e45_21 (e : Evidence) (cs : List Claim) :
    review check_96feec3a0e45_21 e cs = .matchesText ↔ applies check_96feec3a0e45_21 e cs :=
  matches_iff check_96feec3a0e45_21 e cs
example : tests check_96feec3a0e45_21 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文节选
第二十四条（节选）　鼓励和支持国家机关、企事业单位和其他组织向社会免费开放厕所，在节假日向社会开放食堂、停车场。
政策表述与事项
-/
def check_96feec3a0e45_24 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、企事业单位和其他组织向社会免费开放厕所，在节假日向社会开放食堂、停车场"⟩
theorem rule_96feec3a0e45_24 (e : Evidence) (cs : List Claim) :
    review check_96feec3a0e45_24 e cs = .matchesText ↔ applies check_96feec3a0e45_24 e cs :=
  matches_iff check_96feec3a0e45_24 e cs
example : tests check_96feec3a0e45_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文节选
第二十五条（节选）　鼓励和支持国家机关、企事业单位和其他组织利用本单位场所、设施设立文明有礼服务站点，为环卫工人、协管员等户外劳动者及其他需要帮助的人员提供休息、饮用水、食物加热等便利服务。
政策表述与事项
-/
def check_96feec3a0e45_25 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、企事业单位和其他组织利用本单位场所、设施设立文明有礼服务站点，为环卫工人、协管员等户外劳动者及其他需要帮助的人员提供休息、饮用水、食物加热等便利服务"⟩
theorem rule_96feec3a0e45_25 (e : Evidence) (cs : List Claim) :
    review check_96feec3a0e45_25 e cs = .matchesText ↔ applies check_96feec3a0e45_25 e cs :=
  matches_iff check_96feec3a0e45_25 e cs
example : tests check_96feec3a0e45_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衢州市残疾人社会服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01949253f434286e
原文节选
第十条（节选）　支持、引导残疾人通过网络直播、居家电子商务、手工制作等方式实现灵活就业、居家就业。
政策表述与事项
-/
def check_fd92070b0ad0_10 : Rule := ⟨"", [.support, .guide], .none, "残疾人通过网络直播、居家电子商务、手工制作等方式实现灵活就业、居家就业"⟩
theorem rule_fd92070b0ad0_10 (e : Evidence) (cs : List Claim) :
    review check_fd92070b0ad0_10 e cs = .matchesText ↔ applies check_fd92070b0ad0_10 e cs :=
  matches_iff check_fd92070b0ad0_10 e cs
example : tests check_fd92070b0ad0_10 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衢州市残疾人社会服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01949253f434286e
原文节选
第十二条（节选）　鼓励、支持社会组织、企业和个人在来料加工、农用物资供应、农副产品收购销售等项目推广选点时，优先考虑利用残疾人家庭资源性财产，帮助残疾人家庭实现资源性财产增收。
政策表述与事项
-/
def check_fd92070b0ad0_12 : Rule := ⟨"", [.encourage, .support], .none, "社会组织、企业和个人在来料加工、农用物资供应、农副产品收购销售等项目推广选点时，优先考虑利用残疾人家庭资源性财产，帮助残疾人家庭实现资源性财产增收"⟩
theorem rule_fd92070b0ad0_12 (e : Evidence) (cs : List Claim) :
    review check_fd92070b0ad0_12 e cs = .matchesText ↔ applies check_fd92070b0ad0_12 e cs :=
  matches_iff check_fd92070b0ad0_12 e cs
example : tests check_fd92070b0ad0_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衢州市残疾人社会服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01949253f434286e
原文节选
第十六条（节选）　支持和引导从事餐饮服务、家政服务等社会服务机构为残疾人提供助浴、助行、助餐、保洁等居家照护服务。
政策表述与事项
-/
def check_fd92070b0ad0_16 : Rule := ⟨"", [.support, .guide], .none, "从事餐饮服务、家政服务等社会服务机构为残疾人提供助浴、助行、助餐、保洁等居家照护服务"⟩
theorem rule_fd92070b0ad0_16 (e : Evidence) (cs : List Claim) :
    review check_fd92070b0ad0_16 e cs = .matchesText ↔ applies check_fd92070b0ad0_16 e cs :=
  matches_iff check_fd92070b0ad0_16 e cs
example : tests check_fd92070b0ad0_16 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衢州市残疾人社会服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01949253f434286e
原文节选
第二十五条（节选）　鼓励商业保险机构开发适合残疾人的意外伤害、补充医疗、长期护理等商业保险产品，为残疾人提供便捷保险服务。
政策表述与事项
-/
def check_fd92070b0ad0_25 : Rule := ⟨"", [.encourage], .none, "商业保险机构开发适合残疾人的意外伤害、补充医疗、长期护理等商业保险产品，为残疾人提供便捷保险服务"⟩
theorem rule_fd92070b0ad0_25 (e : Evidence) (cs : List Claim) :
    review check_fd92070b0ad0_25 e cs = .matchesText ↔ applies check_fd92070b0ad0_25 e cs :=
  matches_iff check_fd92070b0ad0_25 e cs
example : tests check_fd92070b0ad0_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衢州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e
原文节选
第十八条（节选）　鼓励当事人就矛盾纠纷自行协商，达成和解协议。
政策表述与事项
-/
def check_f84fb5fab109_18 : Rule := ⟨"", [.encourage], .none, "当事人就矛盾纠纷自行协商，达成和解协议"⟩
theorem rule_f84fb5fab109_18 (e : Evidence) (cs : List Claim) :
    review check_f84fb5fab109_18 e cs = .matchesText ↔ applies check_f84fb5fab109_18 e cs :=
  matches_iff check_f84fb5fab109_18 e cs
example : tests check_f84fb5fab109_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衢州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e
原文节选
第二十三条（节选）　鼓励商会、行业协会设立人民调解委员会，调解涉及会员、企业的民商事纠纷。
政策表述与事项
-/
def check_f84fb5fab109_23 : Rule := ⟨"", [.encourage], .none, "商会、行业协会设立人民调解委员会，调解涉及会员、企业的民商事纠纷"⟩
theorem rule_f84fb5fab109_23 (e : Evidence) (cs : List Claim) :
    review check_f84fb5fab109_23 e cs = .matchesText ↔ applies check_f84fb5fab109_23 e cs :=
  matches_iff check_f84fb5fab109_23 e cs
example : tests check_f84fb5fab109_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衢州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e
原文节选
第三十四条（节选）　鼓励和支持聘请为人正派、热心调解工作，并具有一定文化水平、政策水平和法律知识的社会人士、专业人士担任调解员。
政策表述与事项
-/
def check_f84fb5fab109_34 : Rule := ⟨"", [.encourage, .support], .none, "聘请为人正派、热心调解工作，并具有一定文化水平、政策水平和法律知识的社会人士、专业人士担任调解员"⟩
theorem rule_f84fb5fab109_34 (e : Evidence) (cs : List Claim) :
    review check_f84fb5fab109_34 e cs = .matchesText ↔ applies check_f84fb5fab109_34 e cs :=
  matches_iff check_f84fb5fab109_34 e cs
example : tests check_f84fb5fab109_34 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衢州市碳账户建设和应用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f
原文节选
第三十条（节选）　支持金融机构在风险可控的前提下，开展基于单位碳账户、项目碳账户和个人碳账户的金融产品和服务创新，加大碳账户贷款投放，提高融资效率，降低融资成本。
政策表述与事项
-/
def check_4d16a80d1738_30 : Rule := ⟨"", [.support], .none, "金融机构在风险可控的前提下，开展基于单位碳账户、项目碳账户和个人碳账户的金融产品和服务创新，加大碳账户贷款投放，提高融资效率，降低融资成本"⟩
theorem rule_4d16a80d1738_30 (e : Evidence) (cs : List Claim) :
    review check_4d16a80d1738_30 e cs = .matchesText ↔ applies check_4d16a80d1738_30 e cs :=
  matches_iff check_4d16a80d1738_30 e cs
example : tests check_4d16a80d1738_30 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衢州市碳账户建设和应用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f
原文节选
第三十一条（节选）　鼓励金融机构依托碳账户数据开展环境信息披露，提高金融机构环境风险管理能力。
政策表述与事项
-/
def check_4d16a80d1738_31 : Rule := ⟨"", [.encourage], .none, "金融机构依托碳账户数据开展环境信息披露，提高金融机构环境风险管理能力"⟩
theorem rule_4d16a80d1738_31 (e : Evidence) (cs : List Claim) :
    review check_4d16a80d1738_31 e cs = .matchesText ↔ applies check_4d16a80d1738_31 e cs :=
  matches_iff check_4d16a80d1738_31 e cs
example : tests check_4d16a80d1738_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衢州市科创平台高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e
原文节选
第十三条（节选）　支持科创平台和高等学校、科研机构、企业等联合组建创新联合体，开展关键核心技术、产业共性技术协同攻关，加强应用基础研究和前沿技术研究，推动产业技术创新和应用基础研究融通发展，提升产业创新能力。
政策表述与事项
-/
def check_0cd8da420cc0_13 : Rule := ⟨"", [.support], .none, "科创平台和高等学校、科研机构、企业等联合组建创新联合体，开展关键核心技术、产业共性技术协同攻关，加强应用基础研究和前沿技术研究，推动产业技术创新和应用基础研究融通发展，提升产业创新能力"⟩
theorem rule_0cd8da420cc0_13 (e : Evidence) (cs : List Claim) :
    review check_0cd8da420cc0_13 e cs = .matchesText ↔ applies check_0cd8da420cc0_13 e cs :=
  matches_iff check_0cd8da420cc0_13 e cs
example : tests check_0cd8da420cc0_13 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衢州市科创平台高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e
原文节选
第二十四条（节选）　支持科学技术服务机构和技术经理人队伍建设，加强培育和管理工作，为科创平台成果转化提供服务。
政策表述与事项
-/
def check_0cd8da420cc0_24 : Rule := ⟨"", [.support], .none, "科学技术服务机构和技术经理人队伍建设，加强培育和管理工作，为科创平台成果转化提供服务"⟩
theorem rule_0cd8da420cc0_24 (e : Evidence) (cs : List Claim) :
    review check_0cd8da420cc0_24 e cs = .matchesText ↔ applies check_0cd8da420cc0_24 e cs :=
  matches_iff check_0cd8da420cc0_24 e cs
example : tests check_0cd8da420cc0_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衢州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d1f16c2049
原文节选
第六条（节选）　鼓励行业组织与职业学校建设行业性、区域性实习实训基地，带动和帮助中小微企业参与校企合作。
政策表述与事项
-/
def check_0bf9c85e0836_6 : Rule := ⟨"", [.encourage], .none, "行业组织与职业学校建设行业性、区域性实习实训基地，带动和帮助中小微企业参与校企合作"⟩
theorem rule_0bf9c85e0836_6 (e : Evidence) (cs : List Claim) :
    review check_0bf9c85e0836_6 e cs = .matchesText ↔ applies check_0bf9c85e0836_6 e cs :=
  matches_iff check_0bf9c85e0836_6 e cs
example : tests check_0bf9c85e0836_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衢州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d1f16c2049
原文节选
第十八条（节选）　鼓励职业学校及其教师、学生在校企合作中积极发明创造，推动科技成果转化。
政策表述与事项
-/
def check_0bf9c85e0836_18 : Rule := ⟨"", [.encourage], .none, "职业学校及其教师、学生在校企合作中积极发明创造，推动科技成果转化"⟩
theorem rule_0bf9c85e0836_18 (e : Evidence) (cs : List Claim) :
    review check_0bf9c85e0836_18 e cs = .matchesText ↔ applies check_0bf9c85e0836_18 e cs :=
  matches_iff check_0bf9c85e0836_18 e cs
example : tests check_0bf9c85e0836_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
