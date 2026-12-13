import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第二条（节选）　本条例所称中小企业，是指在本省行政区域内依法设立的，符合国家划分标准的中型企业、小型企业和微型企业。
本法规术语与完整定义的双向比对
-/
def check_29f2b5dcb97a_2 : Rule :=
  ⟨"中小企业", "在本省行政区域内依法设立的，符合国家划分标准的中型企业、小型企业和微型企业"⟩
theorem rule_29f2b5dcb97a_2 (e : Review) :
    assess check_29f2b5dcb97a_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_29f2b5dcb97a_2.term = .yes ∧
      ((e.description check_29f2b5dcb97a_2.meaning = .yes ∧ e.usage check_29f2b5dcb97a_2.term = .no) ∨
       (e.description check_29f2b5dcb97a_2.meaning = .no ∧ e.usage check_29f2b5dcb97a_2.term = .yes)) :=
  conflict_iff check_29f2b5dcb97a_2 e
example : tests check_29f2b5dcb97a_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第二条（节选）　本条例所称农业机械是指用于农业生产及其产品初加工等相关农事活动的机械、设备。
本法规术语与完整定义的双向比对
-/
def check_5659c0141131_2 : Rule :=
  ⟨"农业机械", "用于农业生产及其产品初加工等相关农事活动的机械、设备"⟩
theorem rule_5659c0141131_2 (e : Review) :
    assess check_5659c0141131_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5659c0141131_2.term = .yes ∧
      ((e.description check_5659c0141131_2.meaning = .yes ∧ e.usage check_5659c0141131_2.term = .no) ∨
       (e.description check_5659c0141131_2.meaning = .no ∧ e.usage check_5659c0141131_2.term = .yes)) :=
  conflict_iff check_5659c0141131_2 e
example : tests check_5659c0141131_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第二条（节选）　本条例所称城镇饮用水水源是指本行政区域内用于城市和建制镇集中式供水的江河、湖泊、水库、地下水井（泉）等生活饮用水地表、地下水源。
本法规术语与完整定义的双向比对
-/
def check_38d11e89674b_2 : Rule :=
  ⟨"城镇饮用水水源", "本行政区域内用于城市和建制镇集中式供水的江河、湖泊、水库、地下水井（泉）等生活饮用水地表、地下水源"⟩
theorem rule_38d11e89674b_2 (e : Review) :
    assess check_38d11e89674b_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_38d11e89674b_2.term = .yes ∧
      ((e.description check_38d11e89674b_2.meaning = .yes ∧ e.usage check_38d11e89674b_2.term = .no) ∨
       (e.description check_38d11e89674b_2.meaning = .no ∧ e.usage check_38d11e89674b_2.term = .yes)) :=
  conflict_iff check_38d11e89674b_2 e
example : tests check_38d11e89674b_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文节选
第四十二条（节选）　本办法所称采砂是指在河道管理范围内的采挖砂、石，取土和淘金（包括淘取其他金属及非金属）。
本法规术语与完整定义的双向比对
-/
def check_417957edae3a_42 : Rule :=
  ⟨"采砂", "在河道管理范围内的采挖砂、石，取土和淘金（包括淘取其他金属及非金属）"⟩
theorem rule_417957edae3a_42 (e : Review) :
    assess check_417957edae3a_42 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_417957edae3a_42.term = .yes ∧
      ((e.description check_417957edae3a_42.meaning = .yes ∧ e.usage check_417957edae3a_42.term = .no) ∨
       (e.description check_417957edae3a_42.meaning = .no ∧ e.usage check_417957edae3a_42.term = .yes)) :=
  conflict_iff check_417957edae3a_42 e
example : tests check_417957edae3a_42 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林省水能资源开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea50bc29ca
原文节选
第三条（节选）　本条例所称水能资源，是指蕴藏在水中，可以用于水力发电的能量资源。
本法规术语与完整定义的双向比对
-/
def check_a85a2dc4d327_3 : Rule :=
  ⟨"水能资源", "蕴藏在水中，可以用于水力发电的能量资源"⟩
theorem rule_a85a2dc4d327_3 (e : Review) :
    assess check_a85a2dc4d327_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a85a2dc4d327_3.term = .yes ∧
      ((e.description check_a85a2dc4d327_3.meaning = .yes ∧ e.usage check_a85a2dc4d327_3.term = .no) ∨
       (e.description check_a85a2dc4d327_3.meaning = .no ∧ e.usage check_a85a2dc4d327_3.term = .yes)) :=
  conflict_iff check_a85a2dc4d327_3 e
example : tests check_a85a2dc4d327_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林省矿产资源储量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e3a970cec
原文节选
第二条（节选）　本条例所称矿产资源储量，是指经过地质勘查和可行性评价工作所获得的矿产资源蕴藏量的总称。
本法规术语与完整定义的双向比对
-/
def check_958672ca2485_2 : Rule :=
  ⟨"矿产资源储量", "经过地质勘查和可行性评价工作所获得的矿产资源蕴藏量的总称"⟩
theorem rule_958672ca2485_2 (e : Review) :
    assess check_958672ca2485_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_958672ca2485_2.term = .yes ∧
      ((e.description check_958672ca2485_2.meaning = .yes ∧ e.usage check_958672ca2485_2.term = .no) ∨
       (e.description check_958672ca2485_2.meaning = .no ∧ e.usage check_958672ca2485_2.term = .yes)) :=
  conflict_iff check_958672ca2485_2 e
example : tests check_958672ca2485_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林省矿产资源储量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e3a970cec
原文节选
第三十条（节选）　本条例所称矿产资源储量报告，是指综合描述矿产资源储量的空间分布、质量、数量及其经济意义的说明文字和图表资料，包括矿产资源储量的各类勘查报告、闭坑地质报告以及矿产勘查和矿山生产阶段用于筹资、融资、探矿权或采矿权转让过程中说明矿产资源储量的有关资料。
本法规术语与完整定义的双向比对
-/
def check_958672ca2485_30 : Rule :=
  ⟨"矿产资源储量报告", "综合描述矿产资源储量的空间分布、质量、数量及其经济意义的说明文字和图表资料，包括矿产资源储量的各类勘查报告、闭坑地质报告以及矿产勘查和矿山生产阶段用于筹资、融资、探矿权或采矿权转让过程中说明矿产资源储量的有关资料"⟩
theorem rule_958672ca2485_30 (e : Review) :
    assess check_958672ca2485_30 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_958672ca2485_30.term = .yes ∧
      ((e.description check_958672ca2485_30.meaning = .yes ∧ e.usage check_958672ca2485_30.term = .no) ∨
       (e.description check_958672ca2485_30.meaning = .no ∧ e.usage check_958672ca2485_30.term = .yes)) :=
  conflict_iff check_958672ca2485_30 e
example : tests check_958672ca2485_30 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文节选
第二条（节选）　本条例所称的绿化，是指植树造林、种花、种草以及提高绿化质量等绿化建设。
本法规术语与完整定义的双向比对
-/
def check_7d0bac280339_2 : Rule :=
  ⟨"绿化", "植树造林、种花、种草以及提高绿化质量等绿化建设"⟩
theorem rule_7d0bac280339_2 (e : Review) :
    assess check_7d0bac280339_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7d0bac280339_2.term = .yes ∧
      ((e.description check_7d0bac280339_2.meaning = .yes ∧ e.usage check_7d0bac280339_2.term = .no) ∨
       (e.description check_7d0bac280339_2.meaning = .no ∧ e.usage check_7d0bac280339_2.term = .yes)) :=
  conflict_iff check_7d0bac280339_2 e
example : tests check_7d0bac280339_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
原文节选
第三条（节选）　本条例所称“集体林业”，是指乡（镇）、村集体经济组织以及其他单位和个人在农村集体所有的林地上进行培育、保护、利用森林资源的生产、经营事业。
本法规术语与完整定义的双向比对
-/
def check_97747815740f_3 : Rule :=
  ⟨"“集体林业”", "乡（镇）、村集体经济组织以及其他单位和个人在农村集体所有的林地上进行培育、保护、利用森林资源的生产、经营事业"⟩
theorem rule_97747815740f_3 (e : Review) :
    assess check_97747815740f_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_97747815740f_3.term = .yes ∧
      ((e.description check_97747815740f_3.meaning = .yes ∧ e.usage check_97747815740f_3.term = .no) ∨
       (e.description check_97747815740f_3.meaning = .no ∧ e.usage check_97747815740f_3.term = .yes)) :=
  conflict_iff check_97747815740f_3 e
example : tests check_97747815740f_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
