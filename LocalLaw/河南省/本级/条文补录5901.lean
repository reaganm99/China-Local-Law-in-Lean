import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《河南省中小微企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03d2736a4fc7
原文节选
第三条（节选）　中小微企业发展促进活动坚持积极扶持、加强引导、完善服务、依法规范、保障权益的原则，
多项原则分项复核
-/
def check_5c94361fb9ef_3 : Rule :=
  ⟨"中小微企业发展促进活动", "坚持", "积极扶持", "加强引导", ["完善服务", "依法规范", "保障权益"]⟩
theorem rule_5c94361fb9ef_3 (e : Evidence) :
    review check_5c94361fb9ef_3 e = .met ↔ confirmed check_5c94361fb9ef_3 e :=
  met_iff check_5c94361fb9ef_3 e
example : tests check_5c94361fb9ef_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河南省事业单位改革发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594772bbd2adb
原文节选
第三条（节选）　事业单位改革发展应当坚持党的领导，坚持优化协同高效、政事分开、事企分开、管办分离的原则，
多项原则分项复核
-/
def check_c5bf98457382_3 : Rule :=
  ⟨"事业单位改革发展应当坚持党的领导，", "坚持", "优化协同高效", "政事分开", ["事企分开", "管办分离"]⟩
theorem rule_c5bf98457382_3 (e : Evidence) :
    review check_c5bf98457382_3 e = .met ↔ confirmed check_c5bf98457382_3 e :=
  met_iff check_c5bf98457382_3 e
example : tests check_c5bf98457382_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河南省云台山景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e2766e531a
原文节选
第三条（节选）　云台山景区的保护坚持科学规划、统一管理、严格保护、永续利用的原则。
多项原则分项复核
-/
def check_9d14d090eaf7_3 : Rule :=
  ⟨"云台山景区的保护", "坚持", "科学规划", "统一管理", ["严格保护", "永续利用"]⟩
theorem rule_9d14d090eaf7_3 (e : Evidence) :
    review check_9d14d090eaf7_3 e = .met ↔ confirmed check_9d14d090eaf7_3 e :=
  met_iff check_9d14d090eaf7_3 e
example : tests check_9d14d090eaf7_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第三条（节选）　优化营商环境工作坚持中国共产党的领导，坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_691b26ad3739_3 : Rule :=
  ⟨"优化营商环境工作坚持中国共产党的领导，", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_691b26ad3739_3 (e : Evidence) :
    review check_691b26ad3739_3 e = .met ↔ confirmed check_691b26ad3739_3 e :=
  met_iff check_691b26ad3739_3 e
example : tests check_691b26ad3739_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文节选
第五条（节选）　住房公积金的管理实行住房公积金管理委员会决策、住房公积金管理中心运作、银行专户存储、财政监督的原则。
多项原则分项复核
-/
def check_df76a975640b_5 : Rule :=
  ⟨"住房公积金的管理", "实行", "住房公积金管理委员会决策", "住房公积金管理中心运作", ["银行专户存储", "财政监督"]⟩
theorem rule_df76a975640b_5 (e : Evidence) :
    review check_df76a975640b_5 e = .met ↔ confirmed check_df76a975640b_5 e :=
  met_iff check_df76a975640b_5 e
example : tests check_df76a975640b_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河南省信阳南湾水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e2250046dd
原文节选
第三条（节选）　南湾水库饮用水水源保护坚持以人为本、科学规划、统一管理、分级负责的原则，
多项原则分项复核
-/
def check_396681e8ad0c_3 : Rule :=
  ⟨"南湾水库饮用水水源保护", "坚持", "以人为本", "科学规划", ["统一管理", "分级负责"]⟩
theorem rule_396681e8ad0c_3 (e : Evidence) :
    review check_396681e8ad0c_3 e = .met ↔ confirmed check_396681e8ad0c_3 e :=
  met_iff check_396681e8ad0c_3 e
example : tests check_396681e8ad0c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第三条（节选）　内河航运发展应当确保防洪安全、生产生活用水需求，遵循畅通高效、绿色智慧、安全韧性、协同融合的原则。
多项原则分项复核
-/
def check_35f68b6191dd_3 : Rule :=
  ⟨"内河航运发展应当确保防洪安全、生产生活用水需求，", "遵循", "畅通高效", "绿色智慧", ["安全韧性", "协同融合"]⟩
theorem rule_35f68b6191dd_3 (e : Evidence) :
    review check_35f68b6191dd_3 e = .met ↔ confirmed check_35f68b6191dd_3 e :=
  met_iff check_35f68b6191dd_3 e
example : tests check_35f68b6191dd_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第三十二条（节选）　港口基础设施维护应当落实全生命周期维护要求，坚持预防为主、防治结合、规范及时、安全环保的原则，
多项原则分项复核
-/
def check_35f68b6191dd_32 : Rule :=
  ⟨"港口基础设施维护应当落实全生命周期维护要求，", "坚持", "预防为主", "防治结合", ["规范及时", "安全环保"]⟩
theorem rule_35f68b6191dd_32 (e : Evidence) :
    review check_35f68b6191dd_32 e = .met ↔ confirmed check_35f68b6191dd_32 e :=
  met_iff check_35f68b6191dd_32 e
example : tests check_35f68b6191dd_32 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第六条（节选）　村民委员会在当地人民政府指导下，按照村民自愿、民主决策原则，
并列原则分项复核
-/
def check_9104310cc12f_6 : Rule :=
  ⟨"村民委员会在当地人民政府指导下，", "按照", "村民自愿", "民主决策", []⟩
theorem rule_9104310cc12f_6 (e : Evidence) :
    review check_9104310cc12f_6 e = .met ↔ confirmed check_9104310cc12f_6 e :=
  met_iff check_9104310cc12f_6 e
example : tests check_9104310cc12f_6 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河南省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185944e390b29ce
原文节选
第三条（节选）　推进创新驱动高质量发展，应当贯彻新发展理念、构建新发展格局，坚持自立自强、自主创新、引领发展、对标一流、人才为本、改革赋能、开放融合的原则，
多项原则分项复核
-/
def check_10eb2a81027e_3 : Rule :=
  ⟨"推进创新驱动高质量发展，应当贯彻新发展理念、构建新发展格局，", "坚持", "自立自强", "自主创新", ["引领发展", "对标一流", "人才为本", "改革赋能", "开放融合"]⟩
theorem rule_10eb2a81027e_3 (e : Evidence) :
    review check_10eb2a81027e_3 e = .met ↔ confirmed check_10eb2a81027e_3 e :=
  met_iff check_10eb2a81027e_3 e
example : tests check_10eb2a81027e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文节选
第三条（节选）　南水北调饮用水水源保护应当贯彻习近平生态文明思想，实行最严格的生态环境保护制度，坚持政府主导、统筹规划、属地管理、区域协同、系统治理的原则，
多项原则分项复核
-/
def check_8c4887704ab6_3 : Rule :=
  ⟨"南水北调饮用水水源保护应当贯彻习近平生态文明思想，实行最严格的生态环境保护制度，", "坚持", "政府主导", "统筹规划", ["属地管理", "区域协同", "系统治理"]⟩
theorem rule_8c4887704ab6_3 (e : Evidence) :
    review check_8c4887704ab6_3 e = .met ↔ confirmed check_8c4887704ab6_3 e :=
  met_iff check_8c4887704ab6_3 e
example : tests check_8c4887704ab6_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河南省历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850cf2e108e
原文节选
第五条（节选）　历史文化名城的保护应当坚持科学规划、突出重点、有效保护、合理利用、加强管理的原则，
多项原则分项复核
-/
def check_053fc9e6f8cb_5 : Rule :=
  ⟨"历史文化名城的保护应当", "坚持", "科学规划", "突出重点", ["有效保护", "合理利用", "加强管理"]⟩
theorem rule_053fc9e6f8cb_5 (e : Evidence) :
    review check_053fc9e6f8cb_5 e = .met ↔ confirmed check_053fc9e6f8cb_5 e :=
  met_iff check_053fc9e6f8cb_5 e
example : tests check_053fc9e6f8cb_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河南省发展老年助餐服务规定》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67e31eb624f9
原文节选
第二条（节选）　老年助餐服务应当在党的领导下，坚持保障基本、普惠多样、方便可及、持续发展的原则，
多项原则分项复核
-/
def check_29f7a5152ef7_2 : Rule :=
  ⟨"老年助餐服务应当在党的领导下，", "坚持", "保障基本", "普惠多样", ["方便可及", "持续发展"]⟩
theorem rule_29f7a5152ef7_2 (e : Evidence) :
    review check_29f7a5152ef7_2 e = .met ↔ confirmed check_29f7a5152ef7_2 e :=
  met_iff check_29f7a5152ef7_2 e
example : tests check_29f7a5152ef7_2 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文节选
第三条（节选）　司法鉴定应遵循科学、客观、公正、合法的原则。
多项原则分项复核
-/
def check_d3a4547c00b5_3 : Rule :=
  ⟨"司法鉴定应", "遵循", "科学", "客观", ["公正", "合法"]⟩
theorem rule_d3a4547c00b5_3 (e : Evidence) :
    review check_d3a4547c00b5_3 e = .met ↔ confirmed check_d3a4547c00b5_3 e :=
  met_iff check_d3a4547c00b5_3 e
example : tests check_d3a4547c00b5_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文节选
第三条（节选）　地质环境保护坚持保护优先、防治结合、谁开发谁治理的原则。
多项原则分项复核
-/
def check_c9dd69faef50_3 : Rule :=
  ⟨"地质环境保护", "坚持", "保护优先", "防治结合", ["谁开发谁治理"]⟩
theorem rule_c9dd69faef50_3 (e : Evidence) :
    review check_c9dd69faef50_3 e = .met ↔ confirmed check_c9dd69faef50_3 e :=
  met_iff check_c9dd69faef50_3 e
example : tests check_c9dd69faef50_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第三十一条（节选）　城市新区的建设应按照先配套后开发、先地下后地上的原则，
并列原则分项复核
-/
def check_dfa23be1148e_31 : Rule :=
  ⟨"城市新区的建设应", "按照", "先配套后开发", "先地下后地上", []⟩
theorem rule_dfa23be1148e_31 (e : Evidence) :
    review check_dfa23be1148e_31 e = .met ↔ confirmed check_dfa23be1148e_31 e :=
  met_iff check_dfa23be1148e_31 e
example : tests check_dfa23be1148e_31 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第三十五条（节选）　黄河干支流河道管理应当服从防洪减灾和生态保护的总体安排，坚持科学规划、强化保护、系统治理、合理利用的原则。
多项原则分项复核
-/
def check_4cc19201a494_35 : Rule :=
  ⟨"黄河干支流河道管理应当服从防洪减灾和生态保护的总体安排，", "坚持", "科学规划", "强化保护", ["系统治理", "合理利用"]⟩
theorem rule_4cc19201a494_35 (e : Evidence) :
    review check_4cc19201a494_35 e = .met ↔ confirmed check_4cc19201a494_35 e :=
  met_iff check_4cc19201a494_35 e
example : tests check_4cc19201a494_35 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第四十七条（节选）　黄河流域防洪工作坚持人民至上、生命至上，遵循全面规划、统筹兼顾、预防为主、综合治理、局部利益服从全局利益的原则。
多项原则分项复核
-/
def check_4cc19201a494_47 : Rule :=
  ⟨"黄河流域防洪工作坚持人民至上、生命至上，", "遵循", "全面规划", "统筹兼顾", ["预防为主", "综合治理", "局部利益服从全局利益"]⟩
theorem rule_4cc19201a494_47 (e : Evidence) :
    review check_4cc19201a494_47 e = .met ↔ confirmed check_4cc19201a494_47 e :=
  met_iff check_4cc19201a494_47 e
example : tests check_4cc19201a494_47 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第三条（节选）　开发区建设应当坚持中国共产党的领导，贯彻新发展理念，坚持多规合一、创新驱动、集聚集约、绿色低碳的原则，
多项原则分项复核
-/
def check_1674a4dea68b_3 : Rule :=
  ⟨"开发区建设应当坚持中国共产党的领导，贯彻新发展理念，", "坚持", "多规合一", "创新驱动", ["集聚集约", "绿色低碳"]⟩
theorem rule_1674a4dea68b_3 (e : Evidence) :
    review check_1674a4dea68b_3 e = .met ↔ confirmed check_1674a4dea68b_3 e :=
  met_iff check_1674a4dea68b_3 e
example : tests check_1674a4dea68b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第四条（节选）　档案工作实行统一领导、分级管理的原则，
并列原则分项复核
-/
def check_072672fd3846_4 : Rule :=
  ⟨"档案工作", "实行", "统一领导", "分级管理", []⟩
theorem rule_072672fd3846_4 (e : Evidence) :
    review check_072672fd3846_4 e = .met ↔ confirmed check_072672fd3846_4 e :=
  met_iff check_072672fd3846_4 e
example : tests check_072672fd3846_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第三十二条（节选）　丧事承办人办理丧事应遵循文明、节约的原则。
并列原则分项复核
-/
def check_64bafba1d763_32 : Rule :=
  ⟨"丧事承办人办理丧事应", "遵循", "文明", "节约", []⟩
theorem rule_64bafba1d763_32 (e : Evidence) :
    review check_64bafba1d763_32 e = .met ↔ confirmed check_64bafba1d763_32 e :=
  met_iff check_64bafba1d763_32 e
example : tests check_64bafba1d763_32 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河南省气候资源保护与开发利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164d43074736f9e
原文节选
第三条（节选）　气候资源保护与开发利用应当遵循自然生态规律，坚持保护优先、统筹规划、趋利避害、合理开发、科学利用的原则。
多项原则分项复核
-/
def check_aa763e748043_3 : Rule :=
  ⟨"气候资源保护与开发利用应当遵循自然生态规律，", "坚持", "保护优先", "统筹规划", ["趋利避害", "合理开发", "科学利用"]⟩
theorem rule_aa763e748043_3 (e : Evidence) :
    review check_aa763e748043_3 e = .met ↔ confirmed check_aa763e748043_3 e :=
  met_iff check_aa763e748043_3 e
example : tests check_aa763e748043_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736bf334430053
原文节选
第三条（节选）　气象灾害防御工作坚持以人为本、科学防御、预防为主、防治结合、统筹规划、分级负责的原则。
多项原则分项复核
-/
def check_c040931188e8_3 : Rule :=
  ⟨"气象灾害防御工作", "坚持", "以人为本", "科学防御", ["预防为主", "防治结合", "统筹规划", "分级负责"]⟩
theorem rule_c040931188e8_3 (e : Evidence) :
    review check_c040931188e8_3 e = .met ↔ confirmed check_c040931188e8_3 e :=
  met_iff check_c040931188e8_3 e
example : tests check_c040931188e8_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文节选
第二条（节选）　法律援助工作坚持中国共产党领导，坚持以人民为中心，尊重和保障人权，遵循公开、公平、公正的原则，
多项原则分项复核
-/
def check_72ee10df47e5_2 : Rule :=
  ⟨"法律援助工作坚持中国共产党领导，坚持以人民为中心，尊重和保障人权，", "遵循", "公开", "公平", ["公正"]⟩
theorem rule_72ee10df47e5_2 (e : Evidence) :
    review check_72ee10df47e5_2 e = .met ↔ confirmed check_72ee10df47e5_2 e :=
  met_iff check_72ee10df47e5_2 e
example : tests check_72ee10df47e5_2 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文节选
第三条（节选）　河南省科学院的发展促进，应当坚持党委领导、政府统筹、改革创新、开放合作、平台支撑、融合发展的基本原则，
多项原则分项复核
-/
def check_beedab703199_3 : Rule :=
  ⟨"河南省科学院的发展促进，应当", "坚持", "党委领导", "政府统筹", ["改革创新", "开放合作", "平台支撑", "融合发展的基本"]⟩
theorem rule_beedab703199_3 (e : Evidence) :
    review check_beedab703199_3 e = .met ↔ confirmed check_beedab703199_3 e :=
  met_iff check_beedab703199_3 e
example : tests check_beedab703199_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文节选
第三十八条（节选）　水权交易应当有利于水资源高效利用与节约保护，坚持积极稳妥、因地制宜、公正有序的原则，
多项原则分项复核
-/
def check_4e4c26197269_38 : Rule :=
  ⟨"水权交易应当有利于水资源高效利用与节约保护，", "坚持", "积极稳妥", "因地制宜", ["公正有序"]⟩
theorem rule_4e4c26197269_38 (e : Evidence) :
    review check_4e4c26197269_38 e = .met ↔ confirmed check_4e4c26197269_38 e :=
  met_iff check_4e4c26197269_38 e
example : tests check_4e4c26197269_38 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第四十五条（节选）　地震应急与救援工作实行政府统一领导、分级分部门负责、属地管理为主、协调联动的原则。
多项原则分项复核
-/
def check_8ce0bf711ffe_45 : Rule :=
  ⟨"地震应急与救援工作", "实行", "政府统一领导", "分级分部门负责", ["属地管理为主", "协调联动"]⟩
theorem rule_8ce0bf711ffe_45 (e : Evidence) :
    review check_8ce0bf711ffe_45 e = .met ↔ confirmed check_8ce0bf711ffe_45 e :=
  met_iff check_8ce0bf711ffe_45 e
example : tests check_8ce0bf711ffe_45 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河南省革命文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b408344986f31
原文节选
第四条（节选）　革命文物保护应当坚持中国共产党的领导，贯彻新时代文物工作方针，坚持政治引领、科学保护、教育为重、守正创新的原则。
多项原则分项复核
-/
def check_79fafb9e3bc0_4 : Rule :=
  ⟨"革命文物保护应当坚持中国共产党的领导，贯彻新时代文物工作方针，", "坚持", "政治引领", "科学保护", ["教育为重", "守正创新"]⟩
theorem rule_79fafb9e3bc0_4 (e : Evidence) :
    review check_79fafb9e3bc0_4 e = .met ↔ confirmed check_79fafb9e3bc0_4 e :=
  met_iff check_79fafb9e3bc0_4 e
example : tests check_79fafb9e3bc0_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第四条（节选）　黄河河道管理应当服从防洪减灾和生态保护的总体安排，坚持科学规划、强化保护、系统治理、合理利用的原则。
多项原则分项复核
-/
def check_af5bc69ebd3e_4 : Rule :=
  ⟨"黄河河道管理应当服从防洪减灾和生态保护的总体安排，", "坚持", "科学规划", "强化保护", ["系统治理", "合理利用"]⟩
theorem rule_af5bc69ebd3e_4 (e : Evidence) :
    review check_af5bc69ebd3e_4 e = .met ↔ confirmed check_af5bc69ebd3e_4 e :=
  met_iff check_af5bc69ebd3e_4 e
example : tests check_af5bc69ebd3e_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第三条（节选）　实验区应当坚持创新、协调、绿色、开放、共享的发展理念，突出国家确定的发展定位，遵循区域统筹、整体规划、协调推进、政府主导、市场运作的原则，
多项原则分项复核
-/
def check_06a9b1e47c9b_3 : Rule :=
  ⟨"实验区应当坚持创新、协调、绿色、开放、共享的发展理念，突出国家确定的发展定位，", "遵循", "区域统筹", "整体规划", ["协调推进", "政府主导", "市场运作"]⟩
theorem rule_06a9b1e47c9b_3 (e : Evidence) :
    review check_06a9b1e47c9b_3 e = .met ↔ confirmed check_06a9b1e47c9b_3 e :=
  met_iff check_06a9b1e47c9b_3 e
example : tests check_06a9b1e47c9b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第三条（节选）　自主创新示范区坚持改革创新、先行先试、开放合作、规划引领、优化布局的原则，
多项原则分项复核
-/
def check_031ee4911312_3 : Rule :=
  ⟨"自主创新示范区", "坚持", "改革创新", "先行先试", ["开放合作", "规划引领", "优化布局"]⟩
theorem rule_031ee4911312_3 (e : Evidence) :
    review check_031ee4911312_3 e = .met ↔ confirmed check_031ee4911312_3 e :=
  met_iff check_031ee4911312_3 e
example : tests check_031ee4911312_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
