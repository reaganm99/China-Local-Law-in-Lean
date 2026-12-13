import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文节选
第五十八条（节选）　（二）网约车，是指依法取得网约车运输证，只能通过网络服务平台预约方式承揽乘客提供网络预约出租汽车运营服务的车辆；
分项释义同一对象核对
-/
def check_c6581baf50d3_58 : Rule :=
  ⟨"网约车", "依法取得网约车运输证，只能通过网络服务平台预约方式承揽乘客提供网络预约出租汽车运营服务", "车辆", none⟩
theorem rule_c6581baf50d3_58 (e : Evidence) :
    positive (review check_c6581baf50d3_58 e) ↔ confirmed check_c6581baf50d3_58 e :=
  positive_iff check_c6581baf50d3_58 e
example : tests check_c6581baf50d3_58 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《徐州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc520e274d7a
原文节选
第二条（节选）　本条例所称工会劳动法律监督，是指工会依法对用人单位遵守劳动法律、法规情况进行的有组织的群众监督。
术语与末尾属类同一对象核对
-/
def check_48f8df0f15a1_2 : Rule :=
  ⟨"工会劳动法律监督", "工会依法对用人单位遵守劳动法律、法规情况进行的有组织", "群众监督", none⟩
theorem rule_48f8df0f15a1_2 (e : Evidence) :
    positive (review check_48f8df0f15a1_2 e) ↔ confirmed check_48f8df0f15a1_2 e :=
  positive_iff check_48f8df0f15a1_2 e
example : tests check_48f8df0f15a1_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文节选
第三条（节选）　本条例所称扬尘污染，是指建设工程施工、建（构）筑物拆除、园林绿化施工和养护、矿山开采、宕口修复、物料运输和堆放、预拌混凝土和砂浆生产、道路保洁和养护、考古勘探和发掘等活动以及城镇建成区内因地面裸露产生的颗粒物造成的大气污染。
术语与末尾属类同一对象核对
-/
def check_daf7360b461e_3 : Rule :=
  ⟨"扬尘污染", "建设工程施工、建（构）筑物拆除、园林绿化施工和养护、矿山开采、宕口修复、物料运输和堆放、预拌混凝土和砂浆生产、道路保洁和养护、考古勘探和发掘等活动以及城镇建成区内因地面裸露产生的颗粒物造成", "大气污染", none⟩
theorem rule_daf7360b461e_3 (e : Evidence) :
    positive (review check_daf7360b461e_3 e) ↔ confirmed check_daf7360b461e_3 e :=
  positive_iff check_daf7360b461e_3 e
example : tests check_daf7360b461e_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文节选
第三条（节选）　本条例所称轨道交通，是指采用专用轨道导向运行的城市公共客运交通系统，包括地铁、轻轨等。
释义及其明列示例核对
-/
def check_9394495c249c_3 : Rule :=
  ⟨"轨道交通", "采用专用轨道导向运行", "城市公共客运交通系统", some "地铁、轻轨等"⟩
theorem rule_9394495c249c_3 (e : Evidence) :
    positive (review check_9394495c249c_3 e) ↔ confirmed check_9394495c249c_3 e :=
  positive_iff check_9394495c249c_3 e
example : tests check_9394495c249c_3 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

end LocalLaw.Supplement
