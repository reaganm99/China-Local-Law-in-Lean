import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《湘西土家族苗族自治州农村村民住房建设若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a443da571eb
原文节选
第十五条（节选）　农村村民住房建设有下列情形之一的，依照有关法律法规处罚：(一)擅自占用耕地进行住房建设的；(二)虚假申报，违反一户一宅原则建设住房的；(三)采用欺骗手段骗取批准，非法占有土地建设住房的；(四)宅基地面积超过批准数量或者规定标准的；(五)新建住房竣工后未按规定拆除原有住房，退还原有宅基地的；（六）法律法规规定的应当予以处罚的其他情形。
连续编号分项核对·择一事由的触发
-/
def check_26d9d4c6c0ea_15 : Rule :=
  ⟨"农村村民住房建设有下列情形之一的，依照有关法律法规处罚：", .reason, ["擅自占用耕地进行住房建设的", "虚假申报，违反一户一宅原则建设住房的", "采用欺骗手段骗取批准，非法占有土地建设住房的", "宅基地面积超过批准数量或者规定标准的", "新建住房竣工后未按规定拆除原有住房，退还原有宅基地的", "法律法规规定的应当予以处罚的其他情形"]⟩
theorem rule_26d9d4c6c0ea_15 (e : Evidence) :
    confirmed check_26d9d4c6c0ea_15 e = true ↔ e.sameCase = true ∧ e.common check_26d9d4c6c0ea_15.head = .yes ∧
      (∃ s ∈ check_26d9d4c6c0ea_15.items, matched check_26d9d4c6c0ea_15 e s = true) ∧
      (requiresAll check_26d9d4c6c0ea_15.mode = true → ∀ s ∈ check_26d9d4c6c0ea_15.items, accounted check_26d9d4c6c0ea_15 e s = true) :=
  confirmed_iff check_26d9d4c6c0ea_15 e
set_option maxRecDepth 4096 in
example : tests check_26d9d4c6c0ea_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第十五条（节选）　禁止下列影响乡风建设的不文明行为：（一）倚强凌弱、打架斗殴、赌博；（二）随意丢弃病死畜禽、农药化肥及其包装废弃物；（三）占用、破坏乡村公共道路、人饮、路灯、健身器材、绿化、操场等集体设施；（四）随意倾倒垃圾污水和人畜粪便；（五）法律法规禁止的其他影响乡风文明的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_41ac4967feaa_15 : Rule :=
  ⟨"禁止下列影响乡风建设的不文明行为：", .prohibited, ["倚强凌弱、打架斗殴、赌博", "随意丢弃病死畜禽、农药化肥及其包装废弃物", "占用、破坏乡村公共道路、人饮、路灯、健身器材、绿化、操场等集体设施", "随意倾倒垃圾污水和人畜粪便", "法律法规禁止的其他影响乡风文明的行为"]⟩
theorem rule_41ac4967feaa_15 (e : Evidence) :
    confirmed check_41ac4967feaa_15 e = true ↔ e.sameCase = true ∧ e.common check_41ac4967feaa_15.head = .yes ∧
      (∃ s ∈ check_41ac4967feaa_15.items, matched check_41ac4967feaa_15 e s = true) ∧
      (requiresAll check_41ac4967feaa_15.mode = true → ∀ s ∈ check_41ac4967feaa_15.items, accounted check_41ac4967feaa_15 e s = true) :=
  confirmed_iff check_41ac4967feaa_15 e
set_option maxRecDepth 4096 in
example : tests check_41ac4967feaa_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湘西土家族苗族自治州浦市历史文化名镇保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8
原文节选
第十四条（节选）　核心区主要保护以下对象：（一）陆军监狱、李家书院、杨家院子、周家院子等文物保护单位；（二）以太平街、中正街、李家弄、烟坊弄、后街、唐家巷、余家巷等为主的保存完整、有代表性的传统街巷格局；（三）姚家大院、李家大院、郑家大院等天井屋院子和绣花楼、爱乡楼等楼阁。
连续编号分项核对·列举事项的分项归属
-/
def check_e88c8f675ce4_14 : Rule :=
  ⟨"核心区主要保护以下对象：", .candidate, ["陆军监狱、李家书院、杨家院子、周家院子等文物保护单位", "以太平街、中正街、李家弄、烟坊弄、后街、唐家巷、余家巷等为主的保存完整、有代表性的传统街巷格局", "姚家大院、李家大院、郑家大院等天井屋院子和绣花楼、爱乡楼等楼阁"]⟩
theorem rule_e88c8f675ce4_14 (e : Evidence) :
    confirmed check_e88c8f675ce4_14 e = true ↔ e.sameCase = true ∧ e.common check_e88c8f675ce4_14.head = .yes ∧
      (∃ s ∈ check_e88c8f675ce4_14.items, matched check_e88c8f675ce4_14 e s = true) ∧
      (requiresAll check_e88c8f675ce4_14.mode = true → ∀ s ∈ check_e88c8f675ce4_14.items, accounted check_e88c8f675ce4_14 e s = true) :=
  confirmed_iff check_e88c8f675ce4_14 e
set_option maxRecDepth 4096 in
example : tests check_e88c8f675ce4_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湘西土家族苗族自治州生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77fd4c5261a
原文节选
第五条（节选）　州人民政府成立生物多样性保护议事协调机构，负责下列事项：（一）提出制定保护管理方针、政策的建议，开展联合执法检查；（二）研究生物多样性保护规划或者行动计划等，建立专家咨询机制；（三）组织开展调查与评估，研究制定生物多样性保护名录；（四）协调区域协作。
连续编号分项核对·列举事项的分项归属
-/
def check_a95818d1caca_5 : Rule :=
  ⟨"州人民政府成立生物多样性保护议事协调机构，负责下列事项：", .candidate, ["提出制定保护管理方针、政策的建议，开展联合执法检查", "研究生物多样性保护规划或者行动计划等，建立专家咨询机制", "组织开展调查与评估，研究制定生物多样性保护名录", "协调区域协作"]⟩
theorem rule_a95818d1caca_5 (e : Evidence) :
    confirmed check_a95818d1caca_5 e = true ↔ e.sameCase = true ∧ e.common check_a95818d1caca_5.head = .yes ∧
      (∃ s ∈ check_a95818d1caca_5.items, matched check_a95818d1caca_5 e s = true) ∧
      (requiresAll check_a95818d1caca_5.mode = true → ∀ s ∈ check_a95818d1caca_5.items, accounted check_a95818d1caca_5 e s = true) :=
  confirmed_iff check_a95818d1caca_5 e
set_option maxRecDepth 4096 in
example : tests check_a95818d1caca_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湘西土家族苗族自治州白云山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018634297cba1235
原文节选
第十一条（节选）　白云山保护区内野生动物对人畜造成伤害的，或者对农作物、其他财产造成损失的，由保靖县人民政府按照有关规定给予补偿,但属于下列情形之一的不予补偿：(一)非法猎捕、故意伤害野生动物或者擅自进入白云山保护区造成身体伤害或者死亡的;(二)在划定的生产经营范围以外种植的农作物和经济林木造成损毁的;(三)法律法规规定不予补偿的其他情形。
连续编号分项核对·择一事由的触发
-/
def check_2b25ea31b048_11 : Rule :=
  ⟨"白云山保护区内野生动物对人畜造成伤害的，或者对农作物、其他财产造成损失的，由保靖县人民政府按照有关规定给予补偿,但属于下列情形之一的不予补偿：", .reason, ["非法猎捕、故意伤害野生动物或者擅自进入白云山保护区造成身体伤害或者死亡的", "在划定的生产经营范围以外种植的农作物和经济林木造成损毁的", "法律法规规定不予补偿的其他情形"]⟩
theorem rule_2b25ea31b048_11 (e : Evidence) :
    confirmed check_2b25ea31b048_11 e = true ↔ e.sameCase = true ∧ e.common check_2b25ea31b048_11.head = .yes ∧
      (∃ s ∈ check_2b25ea31b048_11.items, matched check_2b25ea31b048_11 e s = true) ∧
      (requiresAll check_2b25ea31b048_11.mode = true → ∀ s ∈ check_2b25ea31b048_11.items, accounted check_2b25ea31b048_11 e s = true) :=
  confirmed_iff check_2b25ea31b048_11 e
set_option maxRecDepth 4096 in
example : tests check_2b25ea31b048_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a96211437452f
原文节选
第六条（节选）　核心保护范围内实行以下保护措施：（一）核心保护区应当保持传统格局、历史风貌、空间尺度以及与其相互依存的自然景观，历史建筑应当保持原有的高度、体量、外观形象及色彩等，不得擅自改建或者拆除；（二）除必要的基础设施和公共服务设施外，不得进行新建、扩建活动，建设活动以维修、整理、修复及内部更新为主，不得破坏历史建筑、传统风貌建筑的历史风貌、传统格局和主体结构，历史建筑、传统风貌建筑的维修、整理、修复及内部更新，按规定应当报批的，依法报批；（三）传统风貌建筑所有权人，可以依照保护规划在保持外观风貌前提下，对传统风貌建筑进行维护、修缮和整治，州、县人民政府可以从保护资金中给予补助，已坍塌的建筑，可以原址恢复；（四）传统街巷不得拓展，不得改变传统街巷的原有空间尺度，并沿用原有名称；（五）保护规划规定的其它保护措施。
连续编号分项核对·列举事项的分项归属
-/
def check_b671976286e9_6 : Rule :=
  ⟨"核心保护范围内实行以下保护措施：", .candidate, ["核心保护区应当保持传统格局、历史风貌、空间尺度以及与其相互依存的自然景观，历史建筑应当保持原有的高度、体量、外观形象及色彩等，不得擅自改建或者拆除", "除必要的基础设施和公共服务设施外，不得进行新建、扩建活动，建设活动以维修、整理、修复及内部更新为主，不得破坏历史建筑、传统风貌建筑的历史风貌、传统格局和主体结构，历史建筑、传统风貌建筑的维修、整理、修复及内部更新，按规定应当报批的，依法报批", "传统风貌建筑所有权人，可以依照保护规划在保持外观风貌前提下，对传统风貌建筑进行维护、修缮和整治，州、县人民政府可以从保护资金中给予补助，已坍塌的建筑，可以原址恢复", "传统街巷不得拓展，不得改变传统街巷的原有空间尺度，并沿用原有名称", "保护规划规定的其它保护措施"]⟩
theorem rule_b671976286e9_6 (e : Evidence) :
    confirmed check_b671976286e9_6 e = true ↔ e.sameCase = true ∧ e.common check_b671976286e9_6.head = .yes ∧
      (∃ s ∈ check_b671976286e9_6.items, matched check_b671976286e9_6 e s = true) ∧
      (requiresAll check_b671976286e9_6.mode = true → ∀ s ∈ check_b671976286e9_6.items, accounted check_b671976286e9_6 e s = true) :=
  confirmed_iff check_b671976286e9_6 e
set_option maxRecDepth 4096 in
example : tests check_b671976286e9_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湘西土家族苗族自治州边城历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692d48b201692e37ae3500d9
原文节选
第十三条（节选）　主要保护对象：（一）药王洞、古码头、国立茶师旧址等文物保护单位；（二）古民居、老商铺等特色民居；（三）协台衙门、沈从文写作楼等历史建筑；（四）古塔、古桥梁、古城墙、古寺庙等建筑物及构筑物遗址。
连续编号分项核对·列举事项的分项归属
-/
def check_175780ba3bc3_13 : Rule :=
  ⟨"主要保护对象：", .candidate, ["药王洞、古码头、国立茶师旧址等文物保护单位", "古民居、老商铺等特色民居", "协台衙门、沈从文写作楼等历史建筑", "古塔、古桥梁、古城墙、古寺庙等建筑物及构筑物遗址"]⟩
theorem rule_175780ba3bc3_13 (e : Evidence) :
    confirmed check_175780ba3bc3_13 e = true ↔ e.sameCase = true ∧ e.common check_175780ba3bc3_13.head = .yes ∧
      (∃ s ∈ check_175780ba3bc3_13.items, matched check_175780ba3bc3_13 e s = true) ∧
      (requiresAll check_175780ba3bc3_13.mode = true → ∀ s ∈ check_175780ba3bc3_13.items, accounted check_175780ba3bc3_13 e s = true) :=
  confirmed_iff check_175780ba3bc3_13 e
set_option maxRecDepth 4096 in
example : tests check_175780ba3bc3_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
