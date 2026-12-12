import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第二十条（节选）　自贸试验区海关特殊监管区域与境外之间的管理为一线管理，自贸试验区海关特殊监管区域与境内海关特殊监管区域外之间的管理为二线管理，按照一线放开、二线安全高效管住、区内流转自由的原则，
多项原则分项复核
-/
def check_908c937e56f6_20 : Rule :=
  ⟨"自贸试验区海关特殊监管区域与境外之间的管理为一线管理，自贸试验区海关特殊监管区域与境内海关特殊监管区域外之间的管理为二线管理，", "按照", "一线放开", "二线安全高效管住", ["区内流转自由"]⟩
theorem rule_908c937e56f6_20 (e : Evidence) :
    review check_908c937e56f6_20 e = .met ↔ confirmed check_908c937e56f6_20 e :=
  met_iff check_908c937e56f6_20 e
example : tests check_908c937e56f6_20 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a025ee2313740
原文节选
第二条（节选）　省人大常委会任免国家机关工作人员，应当坚持中国共产党的领导，贯彻革命化、年轻化、知识化、专业化方针，坚持任人唯贤、德才兼备、群众公认、注重实绩的原则，
多项原则分项复核
-/
def check_17a953c60732_2 : Rule :=
  ⟨"省人大常委会任免国家机关工作人员，应当坚持中国共产党的领导，贯彻革命化、年轻化、知识化、专业化方针，", "坚持", "任人唯贤", "德才兼备", ["群众公认", "注重实绩"]⟩
theorem rule_17a953c60732_2 (e : Evidence) :
    review check_17a953c60732_2 e = .met ↔ confirmed check_17a953c60732_2 e :=
  met_iff check_17a953c60732_2 e
example : tests check_17a953c60732_2 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5190f353e
原文节选
第六条（节选）　实行市场调节价的商品和服务价格，由经营者依据生产经营成本和市场供求状况，遵循公平、合法和诚实信用原则，
并列原则分项复核
-/
def check_f86e7cb33047_6 : Rule :=
  ⟨"实行市场调节价的商品和服务价格，由经营者依据生产经营成本和市场供求状况，", "遵循", "公平", "合法和诚实信用", []⟩
theorem rule_f86e7cb33047_6 (e : Evidence) :
    review check_f86e7cb33047_6 e = .met ↔ confirmed check_f86e7cb33047_6 e :=
  met_iff check_f86e7cb33047_6 e
example : tests check_f86e7cb33047_6 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5190f353e
原文节选
第十五条（节选）　制定政府指导价、政府定价应当遵循公开、公平、公正和效率原则，
多项原则分项复核
-/
def check_f86e7cb33047_15 : Rule :=
  ⟨"制定政府指导价、政府定价应当", "遵循", "公开", "公平", ["公正和效率"]⟩
theorem rule_f86e7cb33047_15 (e : Evidence) :
    review check_f86e7cb33047_15 e = .met ↔ confirmed check_f86e7cb33047_15 e :=
  met_iff check_f86e7cb33047_15 e
example : tests check_f86e7cb33047_15 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第三条（节选）　优化营商环境应当坚持中国共产党的领导，坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_fd3f4ddfd8a6_3 : Rule :=
  ⟨"优化营商环境应当坚持中国共产党的领导，", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_fd3f4ddfd8a6_3 (e : Evidence) :
    review check_fd3f4ddfd8a6_3 e = .met ↔ confirmed check_fd3f4ddfd8a6_3 e :=
  met_iff check_fd3f4ddfd8a6_3 e
example : tests check_fd3f4ddfd8a6_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7
原文节选
第三条（节选）　科技成果转化活动应当遵循科技创新规律和市场规律，发挥企业主体作用与政府引导作用，体现智力劳动价值分配导向，遵循自愿、互利、公平、诚实信用的原则，
多项原则分项复核
-/
def check_5ba7229fe39b_3 : Rule :=
  ⟨"科技成果转化活动应当遵循科技创新规律和市场规律，发挥企业主体作用与政府引导作用，体现智力劳动价值分配导向，", "遵循", "自愿", "互利", ["公平", "诚实信用"]⟩
theorem rule_5ba7229fe39b_3 (e : Evidence) :
    review check_5ba7229fe39b_3 e = .met ↔ confirmed check_5ba7229fe39b_3 e :=
  met_iff check_5ba7229fe39b_3 e
example : tests check_5ba7229fe39b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文节选
第四条（节选）　公共数据发展和管理工作坚持中国共产党的领导，遵循统筹规划、依法有序、分类分级、安全可控的原则。
多项原则分项复核
-/
def check_45e0a4ea979f_4 : Rule :=
  ⟨"公共数据发展和管理工作坚持中国共产党的领导，", "遵循", "统筹规划", "依法有序", ["分类分级", "安全可控"]⟩
theorem rule_45e0a4ea979f_4 (e : Evidence) :
    review check_45e0a4ea979f_4 e = .met ↔ confirmed check_45e0a4ea979f_4 e :=
  met_iff check_45e0a4ea979f_4 e
example : tests check_45e0a4ea979f_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文节选
第三十七条（节选）　公共数据安全管理应当坚持统筹协调、分类分级、权责统一、预防为主、防治结合的原则，
多项原则分项复核
-/
def check_45e0a4ea979f_37 : Rule :=
  ⟨"公共数据安全管理应当", "坚持", "统筹协调", "分类分级", ["权责统一", "预防为主", "防治结合"]⟩
theorem rule_45e0a4ea979f_37 (e : Evidence) :
    review check_45e0a4ea979f_37 e = .met ↔ confirmed check_45e0a4ea979f_37 e :=
  met_iff check_45e0a4ea979f_37 e
example : tests check_45e0a4ea979f_37 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
原文节选
第三条（节选）　规划工作坚持中国共产党的领导，遵循以人为本、统筹兼顾、民主决策、规划法定的原则，
多项原则分项复核
-/
def check_df5b44209454_3 : Rule :=
  ⟨"规划工作坚持中国共产党的领导，", "遵循", "以人为本", "统筹兼顾", ["民主决策", "规划法定"]⟩
theorem rule_df5b44209454_3 (e : Evidence) :
    review check_df5b44209454_3 e = .met ↔ confirmed check_df5b44209454_3 e :=
  met_iff check_df5b44209454_3 e
example : tests check_df5b44209454_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文节选
第三条（节选）　固体废物污染防治坚持减量化、资源化、无害化和损害担责原则，
多项原则分项复核
-/
def check_309bb9be6370_3 : Rule :=
  ⟨"固体废物污染防治", "坚持", "减量化", "资源化", ["无害化和损害担责"]⟩
theorem rule_309bb9be6370_3 (e : Evidence) :
    review check_309bb9be6370_3 e = .met ↔ confirmed check_309bb9be6370_3 e :=
  met_iff check_309bb9be6370_3 e
example : tests check_309bb9be6370_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第三条（节选）　国土空间规划工作坚持中国共产党的领导，坚持以人为本、统筹兼顾、生态优先、节约集约、协同治理、数字赋能的原则，
多项原则分项复核
-/
def check_60cad60d0f0b_3 : Rule :=
  ⟨"国土空间规划工作坚持中国共产党的领导，", "坚持", "以人为本", "统筹兼顾", ["生态优先", "节约集约", "协同治理", "数字赋能"]⟩
theorem rule_60cad60d0f0b_3 (e : Evidence) :
    review check_60cad60d0f0b_3 e = .met ↔ confirmed check_60cad60d0f0b_3 e :=
  met_iff check_60cad60d0f0b_3 e
example : tests check_60cad60d0f0b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第八十三条（节选）　开展长三角区域协同立法，应当贯彻落实长三角一体化发展战略，坚持平等协商、优势互补、合作共赢、务实高效的原则，
多项原则分项复核
-/
def check_c36d7bfedabb_83 : Rule :=
  ⟨"开展长三角区域协同立法，应当贯彻落实长三角一体化发展战略，", "坚持", "平等协商", "优势互补", ["合作共赢", "务实高效"]⟩
theorem rule_c36d7bfedabb_83 (e : Evidence) :
    review check_c36d7bfedabb_83 e = .met ↔ confirmed check_c36d7bfedabb_83 e :=
  met_iff check_c36d7bfedabb_83 e
example : tests check_c36d7bfedabb_83 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省城镇社区更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247
原文节选
第三条（节选）　城镇社区更新工作坚持中国共产党的领导，坚持以人为本、绿色集约、片区统筹、共建共享、数字赋能的原则，
多项原则分项复核
-/
def check_a369c3f6ba6e_3 : Rule :=
  ⟨"城镇社区更新工作坚持中国共产党的领导，", "坚持", "以人为本", "绿色集约", ["片区统筹", "共建共享", "数字赋能"]⟩
theorem rule_a369c3f6ba6e_3 (e : Evidence) :
    review check_a369c3f6ba6e_3 e = .met ↔ confirmed check_a369c3f6ba6e_3 e :=
  met_iff check_a369c3f6ba6e_3 e
example : tests check_a369c3f6ba6e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529bdab010116
原文节选
第三条（节选）　大运河遗产保护应当贯彻文物工作方针，坚持保护优先、活态传承、合理利用的原则，
多项原则分项复核
-/
def check_eba578d8fae2_3 : Rule :=
  ⟨"大运河遗产保护应当贯彻文物工作方针，", "坚持", "保护优先", "活态传承", ["合理利用"]⟩
theorem rule_eba578d8fae2_3 (e : Evidence) :
    review check_eba578d8fae2_3 e = .met ↔ confirmed check_eba578d8fae2_3 e :=
  met_iff check_eba578d8fae2_3 e
example : tests check_eba578d8fae2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第四十二条（节选）　工会开展活动的场所、设施等不动产的使用和管理应当坚持公益性、服务性原则，
并列原则分项复核
-/
def check_685ed0246023_42 : Rule :=
  ⟨"工会开展活动的场所、设施等不动产的使用和管理应当", "坚持", "公益性", "服务性", []⟩
theorem rule_685ed0246023_42 (e : Evidence) :
    review check_685ed0246023_42 e = .met ↔ confirmed check_685ed0246023_42 e :=
  met_iff check_685ed0246023_42 e
example : tests check_685ed0246023_42 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第四条（节选）　广播电视事业实行统一规划和统一领导、分级管理的原则。
并列原则分项复核
-/
def check_572cf33c114c_4 : Rule :=
  ⟨"广播电视事业", "实行", "统一规划和统一领导", "分级管理", []⟩
theorem rule_572cf33c114c_4 (e : Evidence) :
    review check_572cf33c114c_4 e = .met ↔ confirmed check_572cf33c114c_4 e :=
  met_iff check_572cf33c114c_4 e
example : tests check_572cf33c114c_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第四条（节选）　从事建筑业活动应遵循公正、公平竞争、诚实信用的原则。
多项原则分项复核
-/
def check_f1f575bc8621_4 : Rule :=
  ⟨"从事建筑业活动应", "遵循", "公正", "公平竞争", ["诚实信用"]⟩
theorem rule_f1f575bc8621_4 (e : Evidence) :
    review check_f1f575bc8621_4 e = .met ↔ confirmed check_f1f575bc8621_4 e :=
  met_iff check_f1f575bc8621_4 e
example : tests check_f1f575bc8621_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369e67e62c9a
原文节选
第三条（节选）　开发区工作应当坚持中国共产党的领导，贯彻新发展理念，服务新发展格局，遵循规划引领、产业集聚、资源集约、特色发展的原则。
多项原则分项复核
-/
def check_5c1378a6bab0_3 : Rule :=
  ⟨"开发区工作应当坚持中国共产党的领导，贯彻新发展理念，服务新发展格局，", "遵循", "规划引领", "产业集聚", ["资源集约", "特色发展"]⟩
theorem rule_5c1378a6bab0_3 (e : Evidence) :
    review check_5c1378a6bab0_3 e = .met ↔ confirmed check_5c1378a6bab0_3 e :=
  met_iff check_5c1378a6bab0_3 e
example : tests check_5c1378a6bab0_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183e4b755cb2a5d
原文节选
第四条（节选）　长三角一卡通服务管理遵循协商协作、互认互通、便民利民、安全高效的基本原则。
多项原则分项复核
-/
def check_5b730631ccdc_4 : Rule :=
  ⟨"长三角一卡通服务管理", "遵循", "协商协作", "互认互通", ["便民利民", "安全高效的基本"]⟩
theorem rule_5b730631ccdc_4 (e : Evidence) :
    review check_5b730631ccdc_4 e = .met ↔ confirmed check_5b730631ccdc_4 e :=
  met_iff check_5b730631ccdc_4 e
example : tests check_5b730631ccdc_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7
原文节选
第四条（节选）　政府非税收入管理应当坚持依法、公开、高效和便民原则，
多项原则分项复核
-/
def check_bfbeabfd8dc9_4 : Rule :=
  ⟨"政府非税收入管理应当", "坚持", "依法", "公开", ["高效和便民"]⟩
theorem rule_bfbeabfd8dc9_4 (e : Evidence) :
    review check_bfbeabfd8dc9_4 e = .met ↔ confirmed check_bfbeabfd8dc9_4 e :=
  met_iff check_bfbeabfd8dc9_4 e
example : tests check_bfbeabfd8dc9_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519
原文节选
第十八条（节选）　数据资源管理应当遵循依法规范、促进流通、合理使用、保障安全的原则，
多项原则分项复核
-/
def check_8874c67ea657_18 : Rule :=
  ⟨"数据资源管理应当", "遵循", "依法规范", "促进流通", ["合理使用", "保障安全"]⟩
theorem rule_8874c67ea657_18 (e : Evidence) :
    review check_8874c67ea657_18 e = .met ↔ confirmed check_8874c67ea657_18 e :=
  met_iff check_8874c67ea657_18 e
example : tests check_8874c67ea657_18 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第四十四条（节选）　对文物的利用实行合理、适度的原则。
并列原则分项复核
-/
def check_50e39c7537f2_44 : Rule :=
  ⟨"对文物的利用", "实行", "合理", "适度", []⟩
theorem rule_50e39c7537f2_44 (e : Evidence) :
    review check_50e39c7537f2_44 e = .met ↔ confirmed check_50e39c7537f2_44 e :=
  met_iff check_50e39c7537f2_44 e
example : tests check_50e39c7537f2_44 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省机关运行保障工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6c41028c1d6b
原文节选
第三条（节选）　机关运行保障工作应当坚持勤俭办一切事业，遵循依法、绿色、集约、公开、安全的原则。
多项原则分项复核
-/
def check_85e494e48f28_3 : Rule :=
  ⟨"机关运行保障工作应当坚持勤俭办一切事业，", "遵循", "依法", "绿色", ["集约", "公开", "安全"]⟩
theorem rule_85e494e48f28_3 (e : Evidence) :
    review check_85e494e48f28_3 e = .met ↔ confirmed check_85e494e48f28_3 e :=
  met_iff check_85e494e48f28_3 e
example : tests check_85e494e48f28_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第三条（节选）　水上交通安全管理应当以人为本，遵循安全第一、预防为主、综合治理的原则，
多项原则分项复核
-/
def check_b99909327e05_3 : Rule :=
  ⟨"水上交通安全管理应当以人为本，", "遵循", "安全第一", "预防为主", ["综合治理"]⟩
theorem rule_b99909327e05_3 (e : Evidence) :
    review check_b99909327e05_3 e = .met ↔ confirmed check_b99909327e05_3 e :=
  met_iff check_b99909327e05_3 e
example : tests check_b99909327e05_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b
原文节选
第三条（节选）　水土保持工作实行谁开发利用水土资源谁负责保护、谁造成水土流失谁负责治理的原则，
并列原则分项复核
-/
def check_db26658be02c_3 : Rule :=
  ⟨"水土保持工作", "实行", "谁开发利用水土资源谁负责保护", "谁造成水土流失谁负责治理", []⟩
theorem rule_db26658be02c_3 (e : Evidence) :
    review check_db26658be02c_3 e = .met ↔ confirmed check_db26658be02c_3 e :=
  met_iff check_db26658be02c_3 e
example : tests check_db26658be02c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
原文节选
第三条（节选）　水污染防治应当坚持预防为主、防治结合、综合治理的原则，
多项原则分项复核
-/
def check_f995474ca4e9_3 : Rule :=
  ⟨"水污染防治应当", "坚持", "预防为主", "防治结合", ["综合治理"]⟩
theorem rule_f995474ca4e9_3 (e : Evidence) :
    review check_f995474ca4e9_3 e = .met ↔ confirmed check_f995474ca4e9_3 e :=
  met_iff check_f995474ca4e9_3 e
example : tests check_f995474ca4e9_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文节选
第四条（节选）　河湖保护治理应当服从防洪排涝总体安排，坚持生态优先、绿色发展、强化保护、合理利用、统筹规划、系统治理的原则，
多项原则分项复核
-/
def check_0f4c5c2f849f_4 : Rule :=
  ⟨"河湖保护治理应当服从防洪排涝总体安排，", "坚持", "生态优先", "绿色发展", ["强化保护", "合理利用", "统筹规划", "系统治理"]⟩
theorem rule_0f4c5c2f849f_4 (e : Evidence) :
    review check_0f4c5c2f849f_4 e = .met ↔ confirmed check_0f4c5c2f849f_4 e :=
  met_iff check_0f4c5c2f849f_4 e
example : tests check_0f4c5c2f849f_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第四条（节选）　海域使用应当符合海洋功能区划，遵循统一规划、合理开发、节约集约利用和保护环境的原则，
多项原则分项复核
-/
def check_9f30a973ea2c_4 : Rule :=
  ⟨"海域使用应当符合海洋功能区划，", "遵循", "统一规划", "合理开发", ["节约集约利用和保护环境"]⟩
theorem rule_9f30a973ea2c_4 (e : Evidence) :
    review check_9f30a973ea2c_4 e = .met ↔ confirmed check_9f30a973ea2c_4 e :=
  met_iff check_9f30a973ea2c_4 e
example : tests check_9f30a973ea2c_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文节选
第三条（节选）　管道保护工作坚持安全第一、预防为主、综合治理的原则，
多项原则分项复核
-/
def check_2076f8be197a_3 : Rule :=
  ⟨"管道保护工作", "坚持", "安全第一", "预防为主", ["综合治理"]⟩
theorem rule_2076f8be197a_3 (e : Evidence) :
    review check_2076f8be197a_3 e = .met ↔ confirmed check_2076f8be197a_3 e :=
  met_iff check_2076f8be197a_3 e
example : tests check_2076f8be197a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb
原文节选
第二十三条（节选）　露天开采石矿、石灰石矿等矿产资源，必须严格按照批准的开发利用方案和采矿设计建立开采台阶，采剥作业必须遵守由上而下、分水平台阶开采的原则。
并列原则分项复核
-/
def check_92bb65534183_23 : Rule :=
  ⟨"露天开采石矿、石灰石矿等矿产资源，必须严格按照批准的开发利用方案和采矿设计建立开采台阶，采剥作业必须", "遵守", "由上而下", "分水平台阶开采", []⟩
theorem rule_92bb65534183_23 (e : Evidence) :
    review check_92bb65534183_23 e = .met ↔ confirmed check_92bb65534183_23 e :=
  met_iff check_92bb65534183_23 e
example : tests check_92bb65534183_23 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第五十三条（节选）　科学技术、财政等部门应当按照统筹规划、突出共享、优化配置、综合集成、政府主导、多方共建的原则，
多项原则分项复核
-/
def check_84498656d85e_53 : Rule :=
  ⟨"科学技术、财政等部门应当", "按照", "统筹规划", "突出共享", ["优化配置", "综合集成", "政府主导", "多方共建"]⟩
theorem rule_84498656d85e_53 (e : Evidence) :
    review check_84498656d85e_53 e = .met ↔ confirmed check_84498656d85e_53 e :=
  met_iff check_84498656d85e_53 e
example : tests check_84498656d85e_53 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第四条（节选）　红色资源保护传承坚持中国共产党的领导，坚持尊重史实、科学认定、依法保护、合理利用、大力弘扬、永续传承的原则，
多项原则分项复核
-/
def check_a0a93f3d2fce_4 : Rule :=
  ⟨"红色资源保护传承坚持中国共产党的领导，", "坚持", "尊重史实", "科学认定", ["依法保护", "合理利用", "大力弘扬", "永续传承"]⟩
theorem rule_a0a93f3d2fce_4 (e : Evidence) :
    review check_a0a93f3d2fce_4 e = .met ↔ confirmed check_a0a93f3d2fce_4 e :=
  met_iff check_a0a93f3d2fce_4 e
example : tests check_a0a93f3d2fce_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省绿色低碳转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5
原文节选
第三条（节选）　绿色低碳转型坚持中国共产党的领导，贯彻新发展理念，遵循全面转型、协同转型、创新转型、安全转型原则，
多项原则分项复核
-/
def check_d7b78ac9e847_3 : Rule :=
  ⟨"绿色低碳转型坚持中国共产党的领导，贯彻新发展理念，", "遵循", "全面转型", "协同转型", ["创新转型", "安全转型"]⟩
theorem rule_d7b78ac9e847_3 (e : Evidence) :
    review check_d7b78ac9e847_3 e = .met ↔ confirmed check_d7b78ac9e847_3 e :=
  met_iff check_d7b78ac9e847_3 e
example : tests check_d7b78ac9e847_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第四条（节选）　风景名胜区实行科学规划、统一管理、严格保护、永续利用的原则。
多项原则分项复核
-/
def check_5e3d94522811_4 : Rule :=
  ⟨"风景名胜区", "实行", "科学规划", "统一管理", ["严格保护", "永续利用"]⟩
theorem rule_5e3d94522811_4 (e : Evidence) :
    review check_5e3d94522811_4 e = .met ↔ confirmed check_5e3d94522811_4 e :=
  met_iff check_5e3d94522811_4 e
example : tests check_5e3d94522811_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
