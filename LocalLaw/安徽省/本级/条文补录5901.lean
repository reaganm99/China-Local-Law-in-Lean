import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第九条（节选）　自贸试验区按照统筹管理、分级负责的原则，
并列原则分项复核
-/
def check_9698b9dfea35_9 : Rule :=
  ⟨"自贸试验区", "按照", "统筹管理", "分级负责", []⟩
theorem rule_9698b9dfea35_9 (e : Evidence) :
    review check_9698b9dfea35_9 e = .met ↔ confirmed check_9698b9dfea35_9 e :=
  met_iff check_9698b9dfea35_9 e
example : tests check_9698b9dfea35_9 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第六十九条（节选）　开展长三角区域协同立法，应当贯彻落实长三角一体化发展战略，坚持平等协商、优势互补、合作共赢、务实高效的原则，
多项原则分项复核
-/
def check_f6f074ff7291_69 : Rule :=
  ⟨"开展长三角区域协同立法，应当贯彻落实长三角一体化发展战略，", "坚持", "平等协商", "优势互补", ["合作共赢", "务实高效"]⟩
theorem rule_f6f074ff7291_69 (e : Evidence) :
    review check_f6f074ff7291_69 e = .met ↔ confirmed check_f6f074ff7291_69 e :=
  met_iff check_f6f074ff7291_69 e
example : tests check_f6f074ff7291_69 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第三条（节选）　优化营商环境，应当坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_7582db11e014_3 : Rule :=
  ⟨"优化营商环境，应当", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_7582db11e014_3 (e : Evidence) :
    review check_7582db11e014_3 e = .met ↔ confirmed check_7582db11e014_3 e :=
  met_iff check_7582db11e014_3 e
example : tests check_7582db11e014_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文节选
第三条（节选）　传统村落保护传承利用工作应当坚持中国共产党领导，遵循乡村自身发展规律，正确处理好传统村落保护与经济社会发展的关系，遵循系统保护、活态传承、合理利用的原则，
多项原则分项复核
-/
def check_83b51928d353_3 : Rule :=
  ⟨"传统村落保护传承利用工作应当坚持中国共产党领导，遵循乡村自身发展规律，正确处理好传统村落保护与经济社会发展的关系，", "遵循", "系统保护", "活态传承", ["合理利用"]⟩
theorem rule_83b51928d353_3 (e : Evidence) :
    review check_83b51928d353_3 e = .met ↔ confirmed check_83b51928d353_3 e :=
  met_iff check_83b51928d353_3 e
example : tests check_83b51928d353_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文节选
第二十二条（节选）　传统村落保护应当坚持真实性、完整性、延续性原则，
多项原则分项复核
-/
def check_83b51928d353_22 : Rule :=
  ⟨"传统村落保护应当", "坚持", "真实性", "完整性", ["延续性"]⟩
theorem rule_83b51928d353_22 (e : Evidence) :
    review check_83b51928d353_22 e = .met ↔ confirmed check_83b51928d353_22 e :=
  met_iff check_83b51928d353_22 e
example : tests check_83b51928d353_22 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省促进大别山等革命老区振兴发展条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c2b70b45740
原文节选
第三条（节选）　促进革命老区振兴发展坚持党的全面领导，坚持统筹兼顾、分类指导、突出重点、倾斜支持的原则，
多项原则分项复核
-/
def check_29a923e2d56e_3 : Rule :=
  ⟨"促进革命老区振兴发展坚持党的全面领导，", "坚持", "统筹兼顾", "分类指导", ["突出重点", "倾斜支持"]⟩
theorem rule_29a923e2d56e_3 (e : Evidence) :
    review check_29a923e2d56e_3 e = .met ↔ confirmed check_29a923e2d56e_3 e :=
  met_iff check_29a923e2d56e_3 e
example : tests check_29a923e2d56e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf473f0f2b
原文节选
第三条（节选）　信息化发展遵循统筹推进、创新驱动、融合发展、资源共享、惠及民生、保障安全的原则。
多项原则分项复核
-/
def check_37bd207a107a_3 : Rule :=
  ⟨"信息化发展", "遵循", "统筹推进", "创新驱动", ["融合发展", "资源共享", "惠及民生", "保障安全"]⟩
theorem rule_37bd207a107a_3 (e : Evidence) :
    review check_37bd207a107a_3 e = .met ↔ confirmed check_37bd207a107a_3 e :=
  met_iff check_37bd207a107a_3 e
example : tests check_37bd207a107a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d750afe5d91
原文节选
第三条（节选）　辅警管理遵循谁使用、谁管理、谁负责的原则，
多项原则分项复核
-/
def check_ef64308d471f_3 : Rule :=
  ⟨"辅警管理", "遵循", "谁使用", "谁管理", ["谁负责"]⟩
theorem rule_ef64308d471f_3 (e : Evidence) :
    review check_ef64308d471f_3 e = .met ↔ confirmed check_ef64308d471f_3 e :=
  met_iff check_ef64308d471f_3 e
example : tests check_ef64308d471f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文节选
第四条（节选）　公证机构、公证人员办理公证，应当坚持客观、公正的原则，
并列原则分项复核
-/
def check_76c26e2caae5_4 : Rule :=
  ⟨"公证机构、公证人员办理公证，应当", "坚持", "客观", "公正", []⟩
theorem rule_76c26e2caae5_4 (e : Evidence) :
    review check_76c26e2caae5_4 e = .met ↔ confirmed check_76c26e2caae5_4 e :=
  met_iff check_76c26e2caae5_4 e
example : tests check_76c26e2caae5_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ececb3b0308ca
原文节选
第四条（节选）　农业生态环境保护坚持统一规划、预防为主、防治结合的原则。
多项原则分项复核
-/
def check_41386f0ad75b_4 : Rule :=
  ⟨"农业生态环境保护", "坚持", "统一规划", "预防为主", ["防治结合"]⟩
theorem rule_41386f0ad75b_4 (e : Evidence) :
    review check_41386f0ad75b_4 e = .met ↔ confirmed check_41386f0ad75b_4 e :=
  met_iff check_41386f0ad75b_4 e
example : tests check_41386f0ad75b_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文节选
第四条（节选）　制定和实施城乡规划，应当符合科学发展的要求，遵循城乡统筹、因地制宜、合理布局、节约土地、集约发展和先规划后建设的原则，
多项原则分项复核
-/
def check_c6e0413dde15_4 : Rule :=
  ⟨"制定和实施城乡规划，应当符合科学发展的要求，", "遵循", "城乡统筹", "因地制宜", ["合理布局", "节约土地", "集约发展和先规划后建设"]⟩
theorem rule_c6e0413dde15_4 (e : Evidence) :
    review check_c6e0413dde15_4 e = .met ↔ confirmed check_c6e0413dde15_4 e :=
  met_iff check_c6e0413dde15_4 e
example : tests check_c6e0413dde15_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3eafcf1006
原文节选
第二条（节选）　居民委员会选举工作坚持中国共产党的领导，坚持以人民为中心，坚持和发展全过程人民民主，坚持公平、公正、公开的原则。
多项原则分项复核
-/
def check_3dc27f4d1066_2 : Rule :=
  ⟨"居民委员会选举工作坚持中国共产党的领导，坚持以人民为中心，坚持和发展全过程人民民主，", "坚持", "公平", "公正", ["公开"]⟩
theorem rule_3dc27f4d1066_2 (e : Evidence) :
    review check_3dc27f4d1066_2 e = .met ↔ confirmed check_3dc27f4d1066_2 e :=
  met_iff check_3dc27f4d1066_2 e
example : tests check_3dc27f4d1066_2 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第四条（节选）　宗教事务管理坚持保护合法、制止非法、遏制极端、抵御渗透、打击犯罪的原则。
多项原则分项复核
-/
def check_761811f510b9_4 : Rule :=
  ⟨"宗教事务管理", "坚持", "保护合法", "制止非法", ["遏制极端", "抵御渗透", "打击犯罪"]⟩
theorem rule_761811f510b9_4 (e : Evidence) :
    review check_761811f510b9_4 e = .met ↔ confirmed check_761811f510b9_4 e :=
  met_iff check_761811f510b9_4 e
example : tests check_761811f510b9_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843db811d82ee2
原文节选
第二十条（节选）　农民专业合作社按照依法、自愿的原则，
并列原则分项复核
-/
def check_df2309c455d7_20 : Rule :=
  ⟨"农民专业合作社", "按照", "依法", "自愿", []⟩
theorem rule_df2309c455d7_20 (e : Evidence) :
    review check_df2309c455d7_20 e = .met ↔ confirmed check_df2309c455d7_20 e :=
  met_iff check_df2309c455d7_20 e
example : tests check_df2309c455d7_20 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第二十一条（节选）　城市人民政府在城市基础设施建设中，按照统一规划、促进就业、因地制宜、方便群众的原则，
多项原则分项复核
-/
def check_f70dffa541a2_21 : Rule :=
  ⟨"城市人民政府在城市基础设施建设中，", "按照", "统一规划", "促进就业", ["因地制宜", "方便群众"]⟩
theorem rule_f70dffa541a2_21 (e : Evidence) :
    review check_f70dffa541a2_21 e = .met ↔ confirmed check_f70dffa541a2_21 e :=
  met_iff check_f70dffa541a2_21 e
example : tests check_f70dffa541a2_21 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fc20126210
原文节选
第三条（节选）　公益林列入社会公益事业管理，按照严格保护、分级管理原则，
并列原则分项复核
-/
def check_772ad1cc7705_3 : Rule :=
  ⟨"公益林列入社会公益事业管理，", "按照", "严格保护", "分级管理", []⟩
theorem rule_772ad1cc7705_3 (e : Evidence) :
    review check_772ad1cc7705_3 e = .met ↔ confirmed check_772ad1cc7705_3 e :=
  met_iff check_772ad1cc7705_3 e
example : tests check_772ad1cc7705_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第三条（节选）　防洪工作实行全面规划、统筹兼顾、预防为主、综合治理、局部利益服从全局利益的原则。
多项原则分项复核
-/
def check_e15fc4cfeab0_3 : Rule :=
  ⟨"防洪工作", "实行", "全面规划", "统筹兼顾", ["预防为主", "综合治理", "局部利益服从全局利益"]⟩
theorem rule_e15fc4cfeab0_3 (e : Evidence) :
    review check_e15fc4cfeab0_3 e = .met ↔ confirmed check_e15fc4cfeab0_3 e :=
  met_iff check_e15fc4cfeab0_3 e
example : tests check_e15fc4cfeab0_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第四条（节选）　从事建筑市场活动，应当遵守法律、法规，遵循诚实守信、公平竞争、节约资源、保护生态环境的原则；
多项原则分项复核
-/
def check_7e4076edc1b0_4 : Rule :=
  ⟨"从事建筑市场活动，应当遵守法律、法规，", "遵循", "诚实守信", "公平竞争", ["节约资源", "保护生态环境"]⟩
theorem rule_7e4076edc1b0_4 (e : Evidence) :
    review check_7e4076edc1b0_4 e = .met ↔ confirmed check_7e4076edc1b0_4 e :=
  met_iff check_7e4076edc1b0_4 e
example : tests check_7e4076edc1b0_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0d0d0a71e03
原文节选
第三条（节选）　开发区应当贯彻新发展理念，坚持改革创新、规划引领、产业集聚、资源集约、绿色低碳、特色发展的原则，
多项原则分项复核
-/
def check_f9a55d8ca21e_3 : Rule :=
  ⟨"开发区应当贯彻新发展理念，", "坚持", "改革创新", "规划引领", ["产业集聚", "资源集约", "绿色低碳", "特色发展"]⟩
theorem rule_f9a55d8ca21e_3 (e : Evidence) :
    review check_f9a55d8ca21e_3 e = .met ↔ confirmed check_f9a55d8ca21e_3 e :=
  met_iff check_f9a55d8ca21e_3 e
example : tests check_f9a55d8ca21e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第十九条（节选）　引江济淮工程的水量调度与用水管理遵循先节水后调水、先治污后通水、先环保后用水的原则，
多项原则分项复核
-/
def check_69948308459d_19 : Rule :=
  ⟨"引江济淮工程的水量调度与用水管理", "遵循", "先节水后调水", "先治污后通水", ["先环保后用水"]⟩
theorem rule_69948308459d_19 (e : Evidence) :
    review check_69948308459d_19 e = .met ↔ confirmed check_69948308459d_19 e :=
  met_iff check_69948308459d_19 e
example : tests check_69948308459d_19 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843d9fff1e2f81
原文节选
第四条（节选）　长三角一卡通服务管理遵循协商协作、互认互通、便民利民、安全高效的基本原则。
多项原则分项复核
-/
def check_8762c8b02065_4 : Rule :=
  ⟨"长三角一卡通服务管理", "遵循", "协商协作", "互认互通", ["便民利民", "安全高效的基本"]⟩
theorem rule_8762c8b02065_4 (e : Evidence) :
    review check_8762c8b02065_4 e = .met ↔ confirmed check_8762c8b02065_4 e :=
  met_iff check_8762c8b02065_4 e
example : tests check_8762c8b02065_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第三条（节选）　旅游业发展应当突出地方特色，遵循政府引导、市场主导、创新驱动、产业融合、统筹推进的原则，
多项原则分项复核
-/
def check_950f5ebbbdd9_3 : Rule :=
  ⟨"旅游业发展应当突出地方特色，", "遵循", "政府引导", "市场主导", ["创新驱动", "产业融合", "统筹推进"]⟩
theorem rule_950f5ebbbdd9_3 (e : Evidence) :
    review check_950f5ebbbdd9_3 e = .met ↔ confirmed check_950f5ebbbdd9_3 e :=
  met_iff check_950f5ebbbdd9_3 e
example : tests check_950f5ebbbdd9_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第三条（节选）　无线电频谱资源属于国家所有，实行统一规划、合理开发、有偿使用的原则。
多项原则分项复核
-/
def check_679c8df46a00_3 : Rule :=
  ⟨"无线电频谱资源属于国家所有，", "实行", "统一规划", "合理开发", ["有偿使用"]⟩
theorem rule_679c8df46a00_3 (e : Evidence) :
    review check_679c8df46a00_3 e = .met ↔ confirmed check_679c8df46a00_3 e :=
  met_iff check_679c8df46a00_3 e
example : tests check_679c8df46a00_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8becd8620f85
原文节选
第三条（节选）　机关运行保障工作坚持中国共产党的领导，坚持勤俭办一切事业，遵循依法、绿色、集约、公开、安全的原则，
多项原则分项复核
-/
def check_2aa9dca3357f_3 : Rule :=
  ⟨"机关运行保障工作坚持中国共产党的领导，坚持勤俭办一切事业，", "遵循", "依法", "绿色", ["集约", "公开", "安全"]⟩
theorem rule_2aa9dca3357f_3 (e : Evidence) :
    review check_2aa9dca3357f_3 e = .met ↔ confirmed check_2aa9dca3357f_3 e :=
  met_iff check_2aa9dca3357f_3 e
example : tests check_2aa9dca3357f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b394db24272
原文节选
第二条（节选）　村民委员会选举工作坚持中国共产党的领导，坚持以人民为中心，坚持和发展全过程人民民主，坚持公平、公正、公开的原则。
多项原则分项复核
-/
def check_c9e3feb27a86_2 : Rule :=
  ⟨"村民委员会选举工作坚持中国共产党的领导，坚持以人民为中心，坚持和发展全过程人民民主，", "坚持", "公平", "公正", ["公开"]⟩
theorem rule_c9e3feb27a86_2 (e : Evidence) :
    review check_c9e3feb27a86_2 e = .met ↔ confirmed check_c9e3feb27a86_2 e :=
  met_iff check_c9e3feb27a86_2 e
example : tests check_c9e3feb27a86_2 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecece4bba0930
原文节选
第三条（节选）　气候资源开发利用和保护应当遵循自然规律，坚持统筹规划、合理开发、科学利用、有效保护的原则。
多项原则分项复核
-/
def check_5c471251fbd6_3 : Rule :=
  ⟨"气候资源开发利用和保护应当遵循自然规律，", "坚持", "统筹规划", "合理开发", ["科学利用", "有效保护"]⟩
theorem rule_5c471251fbd6_3 (e : Evidence) :
    review check_5c471251fbd6_3 e = .met ↔ confirmed check_5c471251fbd6_3 e :=
  met_iff check_5c471251fbd6_3 e
example : tests check_5c471251fbd6_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文节选
第三条（节选）　水上交通安全管理按照安全第一、预防为主、方便群众、依法管理的原则，
多项原则分项复核
-/
def check_43af8a84b3e8_3 : Rule :=
  ⟨"水上交通安全管理", "按照", "安全第一", "预防为主", ["方便群众", "依法管理"]⟩
theorem rule_43af8a84b3e8_3 (e : Evidence) :
    review check_43af8a84b3e8_3 e = .met ↔ confirmed check_43af8a84b3e8_3 e :=
  met_iff check_43af8a84b3e8_3 e
example : tests check_43af8a84b3e8_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文节选
第三条（节选）　淮河流域水污染防治，应当贯彻绿色发展理念，坚持保护优先、预防为主、综合治理、全民共治、损害担责的原则，
多项原则分项复核
-/
def check_4cf22a455649_3 : Rule :=
  ⟨"淮河流域水污染防治，应当贯彻绿色发展理念，", "坚持", "保护优先", "预防为主", ["综合治理", "全民共治", "损害担责"]⟩
theorem rule_4cf22a455649_3 (e : Evidence) :
    review check_4cf22a455649_3 e = .met ↔ confirmed check_4cf22a455649_3 e :=
  met_iff check_4cf22a455649_3 e
example : tests check_4cf22a455649_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf53950c1188
原文节选
第三条（节选）　知识产权保护和促进工作坚持中国共产党领导，遵循激励创新、有效运用、依法保护、优化服务、科学管理的原则。
多项原则分项复核
-/
def check_ba9d82092c0d_3 : Rule :=
  ⟨"知识产权保护和促进工作坚持中国共产党领导，", "遵循", "激励创新", "有效运用", ["依法保护", "优化服务", "科学管理"]⟩
theorem rule_ba9d82092c0d_3 (e : Evidence) :
    review check_ba9d82092c0d_3 e = .met ↔ confirmed check_ba9d82092c0d_3 e :=
  met_iff check_ba9d82092c0d_3 e
example : tests check_ba9d82092c0d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省矿区生态保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ecf4a49295e9d
原文节选
第三条（节选）　矿区生态保护修复应当坚持保护优先、自然恢复与人工修复相结合，遵循因地制宜、科学规划、系统治理、分类施策、合理利用的原则，
多项原则分项复核
-/
def check_113bc7058f59_3 : Rule :=
  ⟨"矿区生态保护修复应当坚持保护优先、自然恢复与人工修复相结合，", "遵循", "因地制宜", "科学规划", ["系统治理", "分类施策", "合理利用"]⟩
theorem rule_113bc7058f59_3 (e : Evidence) :
    review check_113bc7058f59_3 e = .met ↔ confirmed check_113bc7058f59_3 e :=
  met_iff check_113bc7058f59_3 e
example : tests check_113bc7058f59_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省自建房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856099b6b07071
原文节选
第三条（节选）　自建房屋安全管理遵循谁拥有谁负责、谁使用谁负责、谁主管谁负责、谁审批谁负责的原则。
多项原则分项复核
-/
def check_79468768a60d_3 : Rule :=
  ⟨"自建房屋安全管理", "遵循", "谁拥有谁负责", "谁使用谁负责", ["谁主管谁负责", "谁审批谁负责"]⟩
theorem rule_79468768a60d_3 (e : Evidence) :
    review check_79468768a60d_3 e = .met ↔ confirmed check_79468768a60d_3 e :=
  met_iff check_79468768a60d_3 e
example : tests check_79468768a60d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180746099a80f3e
原文节选
第三条（节选）　节约用水坚持统筹规划、综合利用、分类指导、市场调节的原则，
多项原则分项复核
-/
def check_bbd6fd231906_3 : Rule :=
  ⟨"节约用水", "坚持", "统筹规划", "综合利用", ["分类指导", "市场调节"]⟩
theorem rule_bbd6fd231906_3 (e : Evidence) :
    review check_bbd6fd231906_3 e = .met ↔ confirmed check_bbd6fd231906_3 e :=
  met_iff check_bbd6fd231906_3 e
example : tests check_bbd6fd231906_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c777f76b0e5f
原文节选
第三条（节选）　质量促进坚持质量第一、效益优先、安全可靠的原则，
多项原则分项复核
-/
def check_9caecd392556_3 : Rule :=
  ⟨"质量促进", "坚持", "质量第一", "效益优先", ["安全可靠"]⟩
theorem rule_9caecd392556_3 (e : Evidence) :
    review check_9caecd392556_3 e = .met ↔ confirmed check_9caecd392556_3 e :=
  met_iff check_9caecd392556_3 e
example : tests check_9caecd392556_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第三条（节选）　长江水域船舶污染防治应当贯彻新发展理念，坚持预防为主、防治结合、统筹协调、综合治理的原则。
多项原则分项复核
-/
def check_a0207cd7bf41_3 : Rule :=
  ⟨"长江水域船舶污染防治应当贯彻新发展理念，", "坚持", "预防为主", "防治结合", ["统筹协调", "综合治理"]⟩
theorem rule_a0207cd7bf41_3 (e : Evidence) :
    review check_a0207cd7bf41_3 e = .met ↔ confirmed check_a0207cd7bf41_3 e :=
  met_iff check_a0207cd7bf41_3 e
example : tests check_a0207cd7bf41_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《黄山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01b99f76c5f
原文节选
第三条（节选）　风景名胜区实行科学规划、统一管理、严格保护、永续利用的原则。
多项原则分项复核
-/
def check_f60178427837_3 : Rule :=
  ⟨"风景名胜区", "实行", "科学规划", "统一管理", ["严格保护", "永续利用"]⟩
theorem rule_f60178427837_3 (e : Evidence) :
    review check_f60178427837_3 e = .met ↔ confirmed check_f60178427837_3 e :=
  met_iff check_f60178427837_3 e
example : tests check_f60178427837_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
