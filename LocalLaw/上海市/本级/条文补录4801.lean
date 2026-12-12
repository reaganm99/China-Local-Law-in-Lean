import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《上海市中小学校外实践教育促进规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275498c0f6d2a
原文节选
第二十四条（节选）　对在校外实践教育工作中作出显著成绩的单位和个人，按照有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_528fa7c693c3_24 : Rule :=
  ⟨"对", "在校外实践教育工作中作出显著成绩的", true, true, "，按照有关规定给予", .listed⟩
theorem rule_528fa7c693c3_24 (e : Evidence) :
    review check_528fa7c693c3_24 e = .listed ↔ ready check_528fa7c693c3_24 e :=
  ready_iff check_528fa7c693c3_24 e
example : tests check_528fa7c693c3_24 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第八条（节选）　对推进示范区一体化高质量发展作出重大贡献的单位和个人，按照国家和本市有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_5179785fa92b_8 : Rule :=
  ⟨"对", "推进示范区一体化高质量发展作出重大贡献的", true, true, "，按照国家和本市有关规定给予", .listed⟩
theorem rule_5179785fa92b_8 (e : Evidence) :
    review check_5179785fa92b_8 e = .listed ↔ ready check_5179785fa92b_8 e :=
  ready_iff check_5179785fa92b_8 e
example : tests check_5179785fa92b_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文节选
第十条（节选）　对在信访工作中作出优异成绩的单位或者个人，由有关国家机关给予奖励。
奖励适用对象核对
-/
def check_aed97cad5d74_10 : Rule :=
  ⟨"对", "在信访工作中作出优异成绩的", true, true, "，由有关国家机关给予", .reward⟩
theorem rule_aed97cad5d74_10 (e : Evidence) :
    review check_aed97cad5d74_10 e = .reward ↔ ready check_aed97cad5d74_10 e :=
  ready_iff check_aed97cad5d74_10 e
example : tests check_aed97cad5d74_10 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《上海市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232
原文节选
第八条（节选）　对在本市公园的规划、建设、保护和管理中成绩显著的单位和个人，由市或者区绿化行政管理部门给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_90f9289fdf52_8 : Rule :=
  ⟨"对", "在本市公园的规划、建设、保护和管理中成绩显著的", true, true, "，由市或者区绿化行政管理部门给予", .both⟩
theorem rule_90f9289fdf52_8 (e : Evidence) :
    review check_90f9289fdf52_8 e = .both ↔ ready check_90f9289fdf52_8 e :=
  ready_iff check_90f9289fdf52_8 e
example : tests check_90f9289fdf52_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《上海市历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917
原文节选
第七条（节选）　对在历史文化名镇保护工作中做出突出贡献的单位和个人，按照国家有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_7bb476508a3b_7 : Rule :=
  ⟨"对", "在历史文化名镇保护工作中做出突出贡献的", true, true, "，按照国家有关规定给予", .both⟩
theorem rule_7bb476508a3b_7 (e : Evidence) :
    review check_7bb476508a3b_7 e = .both ↔ ready check_7bb476508a3b_7 e :=
  ready_iff check_7bb476508a3b_7 e
example : tests check_7bb476508a3b_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第十条（节选）　对在推动发展方式绿色转型工作中取得显著成绩的单位和个人，按照国家和本市有关规定，给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_0805a830aefd_10 : Rule :=
  ⟨"对", "在推动发展方式绿色转型工作中取得显著成绩的", true, true, "，按照国家和本市有关规定，给予", .listed⟩
theorem rule_0805a830aefd_10 (e : Evidence) :
    review check_0805a830aefd_10 e = .listed ↔ ready check_0805a830aefd_10 e :=
  ready_iff check_0805a830aefd_10 e
example : tests check_0805a830aefd_10 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《上海市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb50922f050c
原文节选
第七条（节选）　对保护古树、名木和古树后续资源有突出贡献的单位和个人，由市绿化行政管理部门或者区管理古树名木的部门给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_494cf19965a3_7 : Rule :=
  ⟨"对", "保护古树、名木和古树后续资源有突出贡献的", true, true, "，由市绿化行政管理部门或者区管理古树名木的部门给予", .both⟩
theorem rule_494cf19965a3_7 (e : Evidence) :
    review check_494cf19965a3_7 e = .both ↔ ready check_494cf19965a3_7 e :=
  ready_iff check_494cf19965a3_7 e
example : tests check_494cf19965a3_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文节选
第十条（节选）　对在实施城市管理综合行政执法活动中作出突出贡献或者取得显著成绩的单位和个人，市和区人民政府及有关部门可以予以表彰奖励。
表彰奖励适用对象核对
-/
def check_36f69333fd7f_10 : Rule :=
  ⟨"对", "在实施城市管理综合行政执法活动中作出突出贡献或者取得显著成绩的", true, true, "，市和区人民政府及有关部门可以予以", .combined⟩
theorem rule_36f69333fd7f_10 (e : Evidence) :
    review check_36f69333fd7f_10 e = .combined ↔ ready check_36f69333fd7f_10 e :=
  ready_iff check_36f69333fd7f_10 e
example : tests check_36f69333fd7f_10 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第十三条（节选）　市或者区人民政府对在防治大气污染、保护和改善大气环境方面成绩显著的单位和个人，应当给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_8cf39f0bccc5_13 : Rule :=
  ⟨"市或者区人民政府对", "在防治大气污染、保护和改善大气环境方面成绩显著的", true, true, "，应当给予", .listed⟩
theorem rule_8cf39f0bccc5_13 (e : Evidence) :
    review check_8cf39f0bccc5_13 e = .listed ↔ ready check_8cf39f0bccc5_13 e :=
  ready_iff check_8cf39f0bccc5_13 e
example : tests check_8cf39f0bccc5_13 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第十四条（节选）　本市对在改善安全生产条件、防止生产安全事故、参加抢险救护等方面取得显著成绩的单位和个人，给予奖励。
奖励适用对象核对
-/
def check_52431c4bad2c_14 : Rule :=
  ⟨"本市对", "在改善安全生产条件、防止生产安全事故、参加抢险救护等方面取得显著成绩的", true, true, "，给予", .reward⟩
theorem rule_52431c4bad2c_14 (e : Evidence) :
    review check_52431c4bad2c_14 e = .reward ↔ ready check_52431c4bad2c_14 e :=
  ready_iff check_52431c4bad2c_14 e
example : tests check_52431c4bad2c_14 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第十一条（节选）　市、区人民政府对在促进就业工作中成绩显著的单位和个人，按照规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_cec54cbf2876_11 : Rule :=
  ⟨"市、区人民政府对", "在促进就业工作中成绩显著的", true, true, "，按照规定给予", .both⟩
theorem rule_cec54cbf2876_11 (e : Evidence) :
    review check_cec54cbf2876_11 e = .both ↔ ready check_cec54cbf2876_11 e :=
  ready_iff check_cec54cbf2876_11 e
example : tests check_cec54cbf2876_11 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第十三条（节选）　按照国家和本市有关规定，对在上海国际航运中心建设中做出突出贡献的单位和个人给予表彰奖励。
表彰奖励适用对象核对
-/
def check_508530a13f21_13 : Rule :=
  ⟨"按照国家和本市有关规定，对", "在上海国际航运中心建设中做出突出贡献的", true, true, "给予", .combined⟩
theorem rule_508530a13f21_13 (e : Evidence) :
    review check_508530a13f21_13 e = .combined ↔ ready check_508530a13f21_13 e :=
  ready_iff check_508530a13f21_13 e
example : tests check_508530a13f21_13 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文节选
第六条（节选）　（五）对为繁荣本市文化娱乐市场做出成绩的单位和个人给予表彰和奖励；
表彰和奖励适用对象核对
-/
def check_108575d75441_6 : Rule :=
  ⟨"（五）对", "为繁荣本市文化娱乐市场做出成绩的", true, true, "给予", .both⟩
theorem rule_108575d75441_6 (e : Evidence) :
    review check_108575d75441_6 e = .both ↔ ready check_108575d75441_6 e :=
  ready_iff check_108575d75441_6 e
example : tests check_108575d75441_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文节选
第七条（节选）　（四）对为繁荣文化娱乐市场做出成绩的单位和个人，给予表彰和奖励；
表彰和奖励适用对象核对
-/
def check_108575d75441_7 : Rule :=
  ⟨"（四）对", "为繁荣文化娱乐市场做出成绩的", true, true, "，给予", .both⟩
theorem rule_108575d75441_7 (e : Evidence) :
    review check_108575d75441_7 e = .both ↔ ready check_108575d75441_7 e :=
  ready_iff check_108575d75441_7 e
example : tests check_108575d75441_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《上海市服务办好中国国际进口博览会条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979ed34d6c9f
原文节选
第八条（节选）　本市对于在服务办好进口博览会工作中作出重大贡献的单位和个人，按照有关规定予以表彰、奖励。
表彰、奖励适用对象核对
-/
def check_ef47906d77e0_8 : Rule :=
  ⟨"本市对", "于在服务办好进口博览会工作中作出重大贡献的", true, true, "，按照有关规定予以", .listed⟩
theorem rule_ef47906d77e0_8 (e : Evidence) :
    review check_ef47906d77e0_8 e = .listed ↔ ready check_ef47906d77e0_8 e :=
  ready_iff check_ef47906d77e0_8 e
example : tests check_ef47906d77e0_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第八条（节选）　对在档案收集、整理、保护、利用、信息化建设等方面做出突出贡献的单位和个人，按照国家和本市有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_d5645e67f5b6_8 : Rule :=
  ⟨"对", "在档案收集、整理、保护、利用、信息化建设等方面做出突出贡献的", true, true, "，按照国家和本市有关规定给予", .listed⟩
theorem rule_d5645e67f5b6_8 (e : Evidence) :
    review check_d5645e67f5b6_8 e = .listed ↔ ready check_d5645e67f5b6_8 e :=
  ready_iff check_d5645e67f5b6_8 e
example : tests check_d5645e67f5b6_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第八条（节选）　对在母婴保健工作中做出显著成绩和在母婴保健科学研究中取得显著成果的单位和个人，由各级人民政府予以奖励。
奖励适用对象核对
-/
def check_014077948906_8 : Rule :=
  ⟨"对", "在母婴保健工作中做出显著成绩和在母婴保健科学研究中取得显著成果的", true, true, "，由各级人民政府予以", .reward⟩
theorem rule_014077948906_8 (e : Evidence) :
    review check_014077948906_8 e = .reward ↔ ready check_014077948906_8 e :=
  ready_iff check_014077948906_8 e
example : tests check_014077948906_8 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《上海市水产养殖保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe51e136127
原文节选
第二十一条（节选）　对保护水产资源有显著成绩的单位和个人，以及检举、制止破坏水产资源行为的有功人员，区人民政府或市渔业行政管理部门应给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_9902f1bb7bab_21 : Rule :=
  ⟨"对", "保护水产资源有显著成绩的", true, true, "，以及检举、制止破坏水产资源行为的有功人员，区人民政府或市渔业行政管理部门应给予", .listed⟩
theorem rule_9902f1bb7bab_21 (e : Evidence) :
    review check_9902f1bb7bab_21 e = .listed ↔ ready check_9902f1bb7bab_21 e :=
  ready_iff check_9902f1bb7bab_21 e
example : tests check_9902f1bb7bab_21 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文节选
第十一条（节选）　对在爱国卫生与健康促进工作中做出突出贡献的单位和个人，依照有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_998b11a0c8b4_11 : Rule :=
  ⟨"对", "在爱国卫生与健康促进工作中做出突出贡献的", true, true, "，依照有关规定给予", .both⟩
theorem rule_998b11a0c8b4_11 (e : Evidence) :
    review check_998b11a0c8b4_11 e = .both ↔ ready check_998b11a0c8b4_11 e :=
  ready_iff check_998b11a0c8b4_11 e
example : tests check_998b11a0c8b4_11 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第九条（节选）　本市对在知识产权保护方面作出显著贡献的单位和个人，按照有关规定予以表彰和奖励。
表彰和奖励适用对象核对
-/
def check_e20ebd3c05f8_9 : Rule :=
  ⟨"本市对", "在知识产权保护方面作出显著贡献的", true, true, "，按照有关规定予以", .both⟩
theorem rule_e20ebd3c05f8_9 (e : Evidence) :
    review check_e20ebd3c05f8_9 e = .both ↔ ready check_e20ebd3c05f8_9 e :=
  ready_iff check_e20ebd3c05f8_9 e
example : tests check_e20ebd3c05f8_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《上海市社区公共文化服务规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f789cc3811
原文节选
第二十八条（节选）　各级人民政府及其文化行政部门对开展社区公共文化服务工作成绩显著的单位和个人，按照国家和本市有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_4634fbdddd88_28 : Rule :=
  ⟨"各级人民政府及其文化行政部门对", "开展社区公共文化服务工作成绩显著的", true, true, "，按照国家和本市有关规定给予", .both⟩
theorem rule_4634fbdddd88_28 (e : Evidence) :
    review check_4634fbdddd88_28 e = .both ↔ ready check_4634fbdddd88_28 e :=
  ready_iff check_4634fbdddd88_28 e
example : tests check_4634fbdddd88_28 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第十二条（节选）　对在粮食安全保障工作中做出突出贡献的单位和个人，按照国家和本市有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_184b7bdb6999_12 : Rule :=
  ⟨"对", "在粮食安全保障工作中做出突出贡献的", true, true, "，按照国家和本市有关规定给予", .both⟩
theorem rule_184b7bdb6999_12 (e : Evidence) :
    review check_184b7bdb6999_12 e = .both ↔ ready check_184b7bdb6999_12 e :=
  ready_iff check_184b7bdb6999_12 e
example : tests check_184b7bdb6999_12 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第十条（节选）　对在红色资源传承弘扬和保护利用工作中作出突出贡献的单位和个人，按照国家和本市有关规定，给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_37432314a98e_10 : Rule :=
  ⟨"对", "在红色资源传承弘扬和保护利用工作中作出突出贡献的", true, true, "，按照国家和本市有关规定，给予", .listed⟩
theorem rule_37432314a98e_10 (e : Evidence) :
    review check_37432314a98e_10 e = .listed ↔ ready check_37432314a98e_10 e :=
  ready_iff check_37432314a98e_10 e
example : tests check_37432314a98e_10 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《上海市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee6144950310
原文节选
第二十四条（节选）　本市对终身教育工作中作出突出成绩的单位和个人，按照有关规定给予表彰奖励。
表彰奖励适用对象核对
-/
def check_8d9c19d30985_24 : Rule :=
  ⟨"本市对", "终身教育工作中作出突出成绩的", true, true, "，按照有关规定给予", .combined⟩
theorem rule_8d9c19d30985_24 (e : Evidence) :
    review check_8d9c19d30985_24 e = .combined ↔ ready check_8d9c19d30985_24 e :=
  ready_iff check_8d9c19d30985_24 e
example : tests check_8d9c19d30985_24 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第六十四条（节选）　市和区人民政府及有关行政管理部门对技能竞赛获奖选手、技术指导团队以及为技能竞赛工作做出突出贡献的单位和个人给予表彰奖励。
表彰奖励适用对象核对
-/
def check_e2b9ecad8a81_64 : Rule :=
  ⟨"市和区人民政府及有关行政管理部门对", "技能竞赛获奖选手、技术指导团队以及为技能竞赛工作做出突出贡献的", true, true, "给予", .combined⟩
theorem rule_e2b9ecad8a81_64 (e : Evidence) :
    review check_e2b9ecad8a81_64 e = .combined ↔ ready check_e2b9ecad8a81_64 e :=
  ready_iff check_e2b9ecad8a81_64 e
example : tests check_e2b9ecad8a81_64 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文节选
第三十五条（节选）　对节水成绩显著的单位和个人，按照国家和本市有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_00e95d6e8d64_35 : Rule :=
  ⟨"对", "节水成绩显著的", true, true, "，按照国家和本市有关规定给予", .listed⟩
theorem rule_00e95d6e8d64_35 (e : Evidence) :
    review check_00e95d6e8d64_35 e = .listed ↔ ready check_00e95d6e8d64_35 e :=
  ready_iff check_00e95d6e8d64_35 e
example : tests check_00e95d6e8d64_35 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第八条（节选）　市和区人民政府对在节能或者节能科学技术研究、推广中有显著成绩的单位和个人给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_0ed908e1adff_8 : Rule :=
  ⟨"市和区人民政府对", "在节能或者节能科学技术研究、推广中有显著成绩的", true, true, "给予", .listed⟩
theorem rule_0ed908e1adff_8 (e : Evidence) :
    review check_0ed908e1adff_8 e = .listed ↔ ready check_0ed908e1adff_8 e :=
  ready_iff check_0ed908e1adff_8 e
example : tests check_0ed908e1adff_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第十二条（节选）　对在食品安全工作中做出突出贡献的单位和个人，按照国家和本市有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_aabc3adf7d85_12 : Rule :=
  ⟨"对", "在食品安全工作中做出突出贡献的", true, true, "，按照国家和本市有关规定给予", .listed⟩
theorem rule_aabc3adf7d85_12 (e : Evidence) :
    review check_aabc3adf7d85_12 e = .listed ↔ ready check_aabc3adf7d85_12 e :=
  ready_iff check_aabc3adf7d85_12 e
example : tests check_aabc3adf7d85_12 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
