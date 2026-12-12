import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第二十七条（节选）　自贸试验区按照风险可控、服务实体经济的原则，
并列原则分项复核
-/
def check_13bb0ee18277_27 : Rule :=
  ⟨"自贸试验区", "按照", "风险可控", "服务实体经济", []⟩
theorem rule_13bb0ee18277_27 (e : Evidence) :
    review check_13bb0ee18277_27 e = .met ↔ confirmed check_13bb0ee18277_27 e :=
  met_iff check_13bb0ee18277_27 e
example : tests check_13bb0ee18277_27 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文节选
第三条（节选）　专利工作遵循激励创新、有效运用、依法保护、科学管理、优质服务的原则。
多项原则分项复核
-/
def check_c490ba76abd3_3 : Rule :=
  ⟨"专利工作", "遵循", "激励创新", "有效运用", ["依法保护", "科学管理", "优质服务"]⟩
theorem rule_c490ba76abd3_3 (e : Evidence) :
    review check_c490ba76abd3_3 e = .met ↔ confirmed check_c490ba76abd3_3 e :=
  met_iff check_c490ba76abd3_3 e
example : tests check_c490ba76abd3_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_f5a18c8da102_3 : Rule :=
  ⟨"优化营商环境应当", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_f5a18c8da102_3 (e : Evidence) :
    review check_f5a18c8da102_3 e = .met ↔ confirmed check_f5a18c8da102_3 e :=
  met_iff check_f5a18c8da102_3 e
example : tests check_f5a18c8da102_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第三条（节选）　公共汽车客运是具有公益性的服务行业，坚持公共利益优先、有效配置资源和安全便民、优质服务、节能环保、集约发展的原则。
多项原则分项复核
-/
def check_e8bbcef12b25_3 : Rule :=
  ⟨"公共汽车客运是具有公益性的服务行业，", "坚持", "公共利益优先", "有效配置资源和安全便民", ["优质服务", "节能环保", "集约发展"]⟩
theorem rule_e8bbcef12b25_3 (e : Evidence) :
    review check_e8bbcef12b25_3 e = .met ↔ confirmed check_e8bbcef12b25_3 e :=
  met_iff check_e8bbcef12b25_3 e
example : tests check_e8bbcef12b25_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文节选
第三条（节选）　劳动保障监察遵循公正、公开、高效、便民的原则，
多项原则分项复核
-/
def check_4a656ddb1a62_3 : Rule :=
  ⟨"劳动保障监察", "遵循", "公正", "公开", ["高效", "便民"]⟩
theorem rule_4a656ddb1a62_3 (e : Evidence) :
    review check_4a656ddb1a62_3 e = .met ↔ confirmed check_4a656ddb1a62_3 e :=
  met_iff check_4a656ddb1a62_3 e
example : tests check_4a656ddb1a62_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第三条（节选）　本市国家教育考试实行统一命题、统一考试、统一试卷评判制度，坚持公开、公平、公正原则。
多项原则分项复核
-/
def check_dcc49163d979_3 : Rule :=
  ⟨"本市国家教育考试实行统一命题、统一考试、统一试卷评判制度，", "坚持", "公开", "公平", ["公正"]⟩
theorem rule_dcc49163d979_3 (e : Evidence) :
    review check_dcc49163d979_3 e = .met ↔ confirmed check_dcc49163d979_3 e :=
  met_iff check_dcc49163d979_3 e
example : tests check_dcc49163d979_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文节选
第三条（节选）　地方金融工作应当坚持中国共产党的领导，遵循分类监管、安全审慎、防范风险、稳健发展的原则。
多项原则分项复核
-/
def check_c676c9272f7e_3 : Rule :=
  ⟨"地方金融工作应当坚持中国共产党的领导，", "遵循", "分类监管", "安全审慎", ["防范风险", "稳健发展"]⟩
theorem rule_c676c9272f7e_3 (e : Evidence) :
    review check_c676c9272f7e_3 e = .met ↔ confirmed check_c676c9272f7e_3 e :=
  met_iff check_c676c9272f7e_3 e
example : tests check_c676c9272f7e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第三条（节选）　城市管线坚持科学规划、统筹建设、资源共享、保障安全、数字赋能的原则。
多项原则分项复核
-/
def check_7b5d1b11c9b6_3 : Rule :=
  ⟨"城市管线", "坚持", "科学规划", "统筹建设", ["资源共享", "保障安全", "数字赋能"]⟩
theorem rule_7b5d1b11c9b6_3 (e : Evidence) :
    review check_7b5d1b11c9b6_3 e = .met ↔ confirmed check_7b5d1b11c9b6_3 e :=
  met_iff check_7b5d1b11c9b6_3 e
example : tests check_7b5d1b11c9b6_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第三条（节选）　大气污染防治，应当以改善大气环境质量为目标，遵循以人为本、预防为主、源头治理、规划先行、综合施策、损害担责的原则。
多项原则分项复核
-/
def check_01c5111672d9_3 : Rule :=
  ⟨"大气污染防治，应当以改善大气环境质量为目标，", "遵循", "以人为本", "预防为主", ["源头治理", "规划先行", "综合施策", "损害担责"]⟩
theorem rule_01c5111672d9_3 (e : Evidence) :
    review check_01c5111672d9_3 e = .met ↔ confirmed check_01c5111672d9_3 e :=
  met_iff check_01c5111672d9_3 e
example : tests check_01c5111672d9_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市大足石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c3a374ae132a
原文节选
第三条（节选）　大足石刻保护工作，坚持统筹规划、科学保护、深化研究、注重传承的原则，
多项原则分项复核
-/
def check_b84bd87824c1_3 : Rule :=
  ⟨"大足石刻保护工作，", "坚持", "统筹规划", "科学保护", ["深化研究", "注重传承"]⟩
theorem rule_b84bd87824c1_3 (e : Evidence) :
    review check_b84bd87824c1_3 e = .met ↔ confirmed check_b84bd87824c1_3 e :=
  met_iff check_b84bd87824c1_3 e
example : tests check_b84bd87824c1_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第三条（节选）　天然气管理坚持统筹规划、保障安全、确保供应、规范服务、绿色环保、节能高效的原则。
多项原则分项复核
-/
def check_bb459f0b56b4_3 : Rule :=
  ⟨"天然气管理", "坚持", "统筹规划", "保障安全", ["确保供应", "规范服务", "绿色环保", "节能高效"]⟩
theorem rule_bb459f0b56b4_3 (e : Evidence) :
    review check_bb459f0b56b4_3 e = .met ↔ confirmed check_bb459f0b56b4_3 e :=
  met_iff check_bb459f0b56b4_3 e
example : tests check_bb459f0b56b4_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第三十二条（节选）　人大常委会按照精干、高效的原则，
并列原则分项复核
-/
def check_5da8a2c44507_32 : Rule :=
  ⟨"人大常委会", "按照", "精干", "高效", []⟩
theorem rule_5da8a2c44507_32 (e : Evidence) :
    review check_5da8a2c44507_32 e = .met ↔ confirmed check_5da8a2c44507_32 e :=
  met_iff check_5da8a2c44507_32 e
example : tests check_5da8a2c44507_32 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第三条（节选）　生产建设活动可能引起水土流失的，实行谁生产建设谁保护、谁造成流失谁治理的原则。
并列原则分项复核
-/
def check_8216a44c56b8_3 : Rule :=
  ⟨"生产建设活动可能引起水土流失的，", "实行", "谁生产建设谁保护", "谁造成流失谁治理", []⟩
theorem rule_8216a44c56b8_3 (e : Evidence) :
    review check_8216a44c56b8_3 e = .met ↔ confirmed check_8216a44c56b8_3 e :=
  met_iff check_8216a44c56b8_3 e
example : tests check_8216a44c56b8_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第四十二条（节选）　市和区县（自治县）人民政府应按照属地管理、分级负责、归口办理的原则，
多项原则分项复核
-/
def check_540e00300e52_42 : Rule :=
  ⟨"市和区县（自治县）人民政府应", "按照", "属地管理", "分级负责", ["归口办理"]⟩
theorem rule_540e00300e52_42 (e : Evidence) :
    review check_540e00300e52_42 e = .met ↔ confirmed check_540e00300e52_42 e :=
  met_iff check_540e00300e52_42 e
example : tests check_540e00300e52_42 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文节选
第三条（节选）　居民委员会的选举工作坚持中国共产党的领导，坚持和发展全过程人民民主，坚持公开、公平、公正的原则。
多项原则分项复核
-/
def check_5dc78122069b_3 : Rule :=
  ⟨"居民委员会的选举工作坚持中国共产党的领导，坚持和发展全过程人民民主，", "坚持", "公开", "公平", ["公正"]⟩
theorem rule_5dc78122069b_3 (e : Evidence) :
    review check_5dc78122069b_3 e = .met ↔ confirmed check_5dc78122069b_3 e :=
  met_iff check_5dc78122069b_3 e
example : tests check_5dc78122069b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第三条（节选）　开发区工作应当坚持中国共产党的领导，完整、准确、全面贯彻新发展理念，坚持改革创新、规划引领、产业集聚、资源集约、特色发展、绿色低碳的原则，
多项原则分项复核
-/
def check_319d75fe0530_3 : Rule :=
  ⟨"开发区工作应当坚持中国共产党的领导，完整、准确、全面贯彻新发展理念，", "坚持", "改革创新", "规划引领", ["产业集聚", "资源集约", "特色发展", "绿色低碳"]⟩
theorem rule_319d75fe0530_3 (e : Evidence) :
    review check_319d75fe0530_3 e = .met ↔ confirmed check_319d75fe0530_3 e :=
  met_iff check_319d75fe0530_3 e
example : tests check_319d75fe0530_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第四条（节选）　维护数据安全，应当坚持中国共产党的领导，贯彻总体国家安全观，统筹发展和安全，遵循统筹协调、各负其责、全流程管理、安全可控的原则。
多项原则分项复核
-/
def check_6bd4072b5580_4 : Rule :=
  ⟨"维护数据安全，应当坚持中国共产党的领导，贯彻总体国家安全观，统筹发展和安全，", "遵循", "统筹协调", "各负其责", ["全流程管理", "安全可控"]⟩
theorem rule_6bd4072b5580_4 (e : Evidence) :
    review check_6bd4072b5580_4 e = .met ↔ confirmed check_6bd4072b5580_4 e :=
  met_iff check_6bd4072b5580_4 e
example : tests check_6bd4072b5580_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文节选
第三条（节选）　村民委员会的选举工作应当坚持中国共产党的领导，坚持和发展全过程人民民主，坚持公开、公平、公正的原则。
多项原则分项复核
-/
def check_8932e57a0540_3 : Rule :=
  ⟨"村民委员会的选举工作应当坚持中国共产党的领导，坚持和发展全过程人民民主，", "坚持", "公开", "公平", ["公正"]⟩
theorem rule_8932e57a0540_3 (e : Evidence) :
    review check_8932e57a0540_3 e = .met ↔ confirmed check_8932e57a0540_3 e :=
  met_iff check_8932e57a0540_3 e
example : tests check_8932e57a0540_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第三条（节选）　民用航空发展遵循科学规划、安全第一、优质服务、统一高效、军民融合、适度超前的原则。
多项原则分项复核
-/
def check_aeaff8dfa986_3 : Rule :=
  ⟨"民用航空发展", "遵循", "科学规划", "安全第一", ["优质服务", "统一高效", "军民融合", "适度超前"]⟩
theorem rule_aeaff8dfa986_3 (e : Evidence) :
    review check_aeaff8dfa986_3 e = .met ↔ confirmed check_aeaff8dfa986_3 e :=
  met_iff check_aeaff8dfa986_3 e
example : tests check_aeaff8dfa986_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第四条（节选）　本市坚持平等对待、公平竞争、同等保护、共同发展的原则，
多项原则分项复核
-/
def check_b9136bcbbbc2_4 : Rule :=
  ⟨"本市", "坚持", "平等对待", "公平竞争", ["同等保护", "共同发展"]⟩
theorem rule_b9136bcbbbc2_4 (e : Evidence) :
    review check_b9136bcbbbc2_4 e = .met ↔ confirmed check_b9136bcbbbc2_4 e :=
  met_iff check_b9136bcbbbc2_4 e
example : tests check_b9136bcbbbc2_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bf199428d
原文节选
第三条（节选）　气象灾害防御遵循以人为本、科学防御、统筹规划、综合减灾的原则，
多项原则分项复核
-/
def check_655ed2704514_3 : Rule :=
  ⟨"气象灾害防御", "遵循", "以人为本", "科学防御", ["统筹规划", "综合减灾"]⟩
theorem rule_655ed2704514_3 (e : Evidence) :
    review check_655ed2704514_3 e = .met ↔ confirmed check_655ed2704514_3 e :=
  met_iff check_655ed2704514_3 e
example : tests check_655ed2704514_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第三条（节选）　水上交通安全管理按照安全第一、预防为主、方便群众、依法管理的原则，
多项原则分项复核
-/
def check_9ab1719119f5_3 : Rule :=
  ⟨"水上交通安全管理", "按照", "安全第一", "预防为主", ["方便群众", "依法管理"]⟩
theorem rule_9ab1719119f5_3 (e : Evidence) :
    review check_9ab1719119f5_3 e = .met ↔ confirmed check_9ab1719119f5_3 e :=
  met_iff check_9ab1719119f5_3 e
example : tests check_9ab1719119f5_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文节选
第六条（节选）　液化气经营遵循依法经营、公平交易、保障安全的原则。
多项原则分项复核
-/
def check_cd55c1200222_6 : Rule :=
  ⟨"液化气经营", "遵循", "依法经营", "公平交易", ["保障安全"]⟩
theorem rule_cd55c1200222_6 (e : Evidence) :
    review check_cd55c1200222_6 e = .met ↔ confirmed check_cd55c1200222_6 e :=
  met_iff check_cd55c1200222_6 e
example : tests check_cd55c1200222_6 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第四十条（节选）　本市按照区域统筹、设施共享的原则，
并列原则分项复核
-/
def check_087a2ec4ec71_40 : Rule :=
  ⟨"本市", "按照", "区域统筹", "设施共享", []⟩
theorem rule_087a2ec4ec71_40 (e : Evidence) :
    review check_087a2ec4ec71_40 e = .met ↔ confirmed check_087a2ec4ec71_40 e :=
  met_iff check_087a2ec4ec71_40 e
example : tests check_087a2ec4ec71_40 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190489e7f5c520a
原文节选
第十条（节选）　地方各级人民政府应本着因地制宜、因害设防、合理配置、讲求实效的原则，
多项原则分项复核
-/
def check_6a51f6bb66ea_10 : Rule :=
  ⟨"地方各级人民政府应", "本着", "因地制宜", "因害设防", ["合理配置", "讲求实效"]⟩
theorem rule_6a51f6bb66ea_10 (e : Evidence) :
    review check_6a51f6bb66ea_10 e = .met ↔ confirmed check_6a51f6bb66ea_10 e :=
  met_iff check_6a51f6bb66ea_10 e
example : tests check_6a51f6bb66ea_10 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文节选
第三条（节选）　航道管理遵循统筹兼顾、合理规划、综合利用、安全畅通、保护生态的原则。
多项原则分项复核
-/
def check_01b1d183b832_3 : Rule :=
  ⟨"航道管理", "遵循", "统筹兼顾", "合理规划", ["综合利用", "安全畅通", "保护生态"]⟩
theorem rule_01b1d183b832_3 (e : Evidence) :
    review check_01b1d183b832_3 e = .met ↔ confirmed check_01b1d183b832_3 e :=
  met_iff check_01b1d183b832_3 e
example : tests check_01b1d183b832_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
原文节选
第三条（节选）　船舶污染防治应当坚持预防为主、防治结合、统筹协调、综合治理原则，
多项原则分项复核
-/
def check_f2ca92bce3e8_3 : Rule :=
  ⟨"船舶污染防治应当", "坚持", "预防为主", "防治结合", ["统筹协调", "综合治理"]⟩
theorem rule_f2ca92bce3e8_3 (e : Evidence) :
    review check_f2ca92bce3e8_3 e = .met ↔ confirmed check_f2ca92bce3e8_3 e :=
  met_iff check_f2ca92bce3e8_3 e
example : tests check_f2ca92bce3e8_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第三条（节选）　艾滋病防治工作坚持预防为主、防治结合的方针，坚持综合治理、突出重点、分类指导的原则，
多项原则分项复核
-/
def check_bf2be12d91e4_3 : Rule :=
  ⟨"艾滋病防治工作坚持预防为主、防治结合的方针，", "坚持", "综合治理", "突出重点", ["分类指导"]⟩
theorem rule_bf2be12d91e4_3 (e : Evidence) :
    review check_bf2be12d91e4_3 e = .met ↔ confirmed check_bf2be12d91e4_3 e :=
  met_iff check_bf2be12d91e4_3 e
example : tests check_bf2be12d91e4_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市规范性文件管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d7523ab185b37
原文节选
第三条（节选）　规范性文件管理工作应当坚持中国共产党的领导，维护国家法治统一，遵循权责一致、程序规范、精简必要的原则。
多项原则分项复核
-/
def check_4b078fa4f571_3 : Rule :=
  ⟨"规范性文件管理工作应当坚持中国共产党的领导，维护国家法治统一，", "遵循", "权责一致", "程序规范", ["精简必要"]⟩
theorem rule_4b078fa4f571_3 (e : Evidence) :
    review check_4b078fa4f571_3 e = .met ↔ confirmed check_4b078fa4f571_3 e :=
  met_iff check_4b078fa4f571_3 e
example : tests check_4b078fa4f571_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第五条（节选）　市邮政管理部门和本条例第四条第二款规定的邮政监管派出机构（以下统称邮政管理部门）对邮政市场实施监督管理，应当遵循公开、公平、公正以及鼓励竞争、促进发展的原则。
多项原则分项复核
-/
def check_579a902cfc87_5 : Rule :=
  ⟨"市邮政管理部门和本条例第四条第二款规定的邮政监管派出机构（以下统称邮政管理部门）对邮政市场实施监督管理，应当", "遵循", "公开", "公平", ["公正以及鼓励竞争", "促进发展"]⟩
theorem rule_579a902cfc87_5 (e : Evidence) :
    review check_579a902cfc87_5 e = .met ↔ confirmed check_579a902cfc87_5 e :=
  met_iff check_579a902cfc87_5 e
example : tests check_579a902cfc87_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第三条（节选）　防汛抗旱工作坚持以人为本、科学防控、全面规划、统筹兼顾和局部利益服从全局利益的原则。
多项原则分项复核
-/
def check_fc6ab9ce9327_3 : Rule :=
  ⟨"防汛抗旱工作", "坚持", "以人为本", "科学防控", ["全面规划", "统筹兼顾和局部利益服从全局利益"]⟩
theorem rule_fc6ab9ce9327_3 (e : Evidence) :
    review check_fc6ab9ce9327_3 e = .met ↔ confirmed check_fc6ab9ce9327_3 e :=
  met_iff check_fc6ab9ce9327_3 e
example : tests check_fc6ab9ce9327_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市青年创业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9acb5e92831
原文节选
第三条（节选）　青年创业促进工作坚持中国共产党的领导，遵循青年自主、市场导向、政府引导、社会支持的原则。
多项原则分项复核
-/
def check_ea51b41c1ea1_3 : Rule :=
  ⟨"青年创业促进工作坚持中国共产党的领导，", "遵循", "青年自主", "市场导向", ["政府引导", "社会支持"]⟩
theorem rule_ea51b41c1ea1_3 (e : Evidence) :
    review check_ea51b41c1ea1_3 e = .met ↔ confirmed check_ea51b41c1ea1_3 e :=
  met_iff check_ea51b41c1ea1_3 e
example : tests check_ea51b41c1ea1_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第三条（节选）　预防未成年人犯罪坚持中国共产党的领导，坚持教育与保护、一般预防和特殊预防相结合的方针，遵循分级预防、早期干预、科学矫治、综合治理的原则。
多项原则分项复核
-/
def check_da9d7d22325c_3 : Rule :=
  ⟨"预防未成年人犯罪坚持中国共产党的领导，坚持教育与保护、一般预防和特殊预防相结合的方针，", "遵循", "分级预防", "早期干预", ["科学矫治", "综合治理"]⟩
theorem rule_da9d7d22325c_3 (e : Evidence) :
    review check_da9d7d22325c_3 e = .met ↔ confirmed check_da9d7d22325c_3 e :=
  met_iff check_da9d7d22325c_3 e
example : tests check_da9d7d22325c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第三条（节选）　风景名胜区实行科学规划、统一管理、严格保护、永续利用的原则。
多项原则分项复核
-/
def check_582f013a7e63_3 : Rule :=
  ⟨"风景名胜区", "实行", "科学规划", "统一管理", ["严格保护", "永续利用"]⟩
theorem rule_582f013a7e63_3 (e : Evidence) :
    review check_582f013a7e63_3 e = .met ↔ confirmed check_582f013a7e63_3 e :=
  met_iff check_582f013a7e63_3 e
example : tests check_582f013a7e63_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市高等级公路管线工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878272635ff
原文节选
第三条（节选）　高等级公路管线工程建设遵循统一规划、设计、建设的原则。
多项原则分项复核
-/
def check_6a3a61f06dc8_3 : Rule :=
  ⟨"高等级公路管线工程建设", "遵循", "统一规划", "设计", ["建设"]⟩
theorem rule_6a3a61f06dc8_3 (e : Evidence) :
    review check_6a3a61f06dc8_3 e = .met ↔ confirmed check_6a3a61f06dc8_3 e :=
  met_iff check_6a3a61f06dc8_3 e
example : tests check_6a3a61f06dc8_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
