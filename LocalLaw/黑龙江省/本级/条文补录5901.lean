import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第四条（节选）　地质公园应当以保护地质遗迹为重点，坚持严格保护、科学规划、统一管理、合理开发、永续利用的原则。
多项原则分项复核
-/
def check_c8471662bcb3_4 : Rule :=
  ⟨"地质公园应当以保护地质遗迹为重点，", "坚持", "严格保护", "科学规划", ["统一管理", "合理开发", "永续利用"]⟩
theorem rule_c8471662bcb3_4 (e : Evidence) :
    review check_c8471662bcb3_4 e = .met ↔ confirmed check_c8471662bcb3_4 e :=
  met_iff check_c8471662bcb3_4 e
example : tests check_c8471662bcb3_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_d525f3e32ae3_3 : Rule :=
  ⟨"优化营商环境应当", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_d525f3e32ae3_3 (e : Evidence) :
    review check_d525f3e32ae3_3 e = .met ↔ confirmed check_d525f3e32ae3_3 e :=
  met_iff check_d525f3e32ae3_3 e
example : tests check_d525f3e32ae3_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第三十八条（节选）　县级以上人民政府及其派出机构和有关部门必须尊重历史、诚实守信、依法依规、担当作为、勇于创新，按照有利于市场主体生产经营、有利于公平竞争、有利于营商环境改善、有利于社会稳定、有利于经济社会发展的原则，
多项原则分项复核
-/
def check_d525f3e32ae3_38 : Rule :=
  ⟨"县级以上人民政府及其派出机构和有关部门必须尊重历史、诚实守信、依法依规、担当作为、勇于创新，", "按照", "有利于市场主体生产经营", "有利于公平竞争", ["有利于营商环境改善", "有利于社会稳定", "有利于经济社会发展"]⟩
theorem rule_d525f3e32ae3_38 (e : Evidence) :
    review check_d525f3e32ae3_38 e = .met ↔ confirmed check_d525f3e32ae3_38 e :=
  met_iff check_d525f3e32ae3_38 e
example : tests check_d525f3e32ae3_38 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第六十三条（节选）　自然人、法人和非法人组织从事与大数据发展相关的活动应当遵守法律、法规和社会公德、伦理，遵循合法、正当、必要、诚实守信原则，
多项原则分项复核
-/
def check_c60da1b0126d_63 : Rule :=
  ⟨"自然人、法人和非法人组织从事与大数据发展相关的活动应当遵守法律、法规和社会公德、伦理，", "遵循", "合法", "正当", ["必要", "诚实守信"]⟩
theorem rule_c60da1b0126d_63 (e : Evidence) :
    review check_c60da1b0126d_63 e = .met ↔ confirmed check_c60da1b0126d_63 e :=
  met_iff check_c60da1b0126d_63 e
example : tests check_c60da1b0126d_63 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a004ad36d44b9
原文节选
第三条（节选）　科技成果转化活动应当坚持中国共产党的领导，尊重科技创新和市场规律，统筹推进教育科技人才体制机制一体改革，因地制宜发展新质生产力，发挥企业主体作用和政府引导作用，遵循自愿、互利、公平、诚实信用的原则，
多项原则分项复核
-/
def check_e2406d99cb28_3 : Rule :=
  ⟨"科技成果转化活动应当坚持中国共产党的领导，尊重科技创新和市场规律，统筹推进教育科技人才体制机制一体改革，因地制宜发展新质生产力，发挥企业主体作用和政府引导作用，", "遵循", "自愿", "互利", ["公平", "诚实信用"]⟩
theorem rule_e2406d99cb28_3 (e : Evidence) :
    review check_e2406d99cb28_3 e = .met ↔ confirmed check_e2406d99cb28_3 e :=
  met_iff check_e2406d99cb28_3 e
example : tests check_e2406d99cb28_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文节选
第三条（节选）　劳动力市场管理应当遵循资源配置规律，坚持统筹规划、规范管理、有利于平等竞争和促进劳动力有序流动的原则。
多项原则分项复核
-/
def check_84da2867285b_3 : Rule :=
  ⟨"劳动力市场管理应当遵循资源配置规律，", "坚持", "统筹规划", "规范管理", ["有利于平等竞争和促进劳动力有序流动"]⟩
theorem rule_84da2867285b_3 (e : Evidence) :
    review check_84da2867285b_3 e = .met ↔ confirmed check_84da2867285b_3 e :=
  met_iff check_84da2867285b_3 e
example : tests check_84da2867285b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第九条（节选）　选区可本着便于生产、工作和选民活动的原则，
并列原则分项复核
-/
def check_187968d4aeae_9 : Rule :=
  ⟨"选区可", "本着", "便于生产", "工作和选民活动", []⟩
theorem rule_187968d4aeae_9 (e : Evidence) :
    review check_187968d4aeae_9 e = .met ↔ confirmed check_187968d4aeae_9 e :=
  met_iff check_187968d4aeae_9 e
example : tests check_187968d4aeae_9 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284da3ee0c5d
原文节选
第五条（节选）　经营者拟定或者向消费者提出格式条款时，应当遵循公平、诚实信用的原则，
并列原则分项复核
-/
def check_89e90b813dbc_5 : Rule :=
  ⟨"经营者拟定或者向消费者提出格式条款时，应当", "遵循", "公平", "诚实信用", []⟩
theorem rule_89e90b813dbc_5 (e : Evidence) :
    review check_89e90b813dbc_5 e = .met ↔ confirmed check_89e90b813dbc_5 e :=
  met_iff check_89e90b813dbc_5 e
example : tests check_89e90b813dbc_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03cac11ed3fc7
原文节选
第三条（节选）　固体废物污染防治坚持减量化、资源化、无害化和污染担责原则，
多项原则分项复核
-/
def check_9e85cf7fb87a_3 : Rule :=
  ⟨"固体废物污染防治", "坚持", "减量化", "资源化", ["无害化和污染担责"]⟩
theorem rule_9e85cf7fb87a_3 (e : Evidence) :
    review check_9e85cf7fb87a_3 e = .met ↔ confirmed check_9e85cf7fb87a_3 e :=
  met_iff check_9e85cf7fb87a_3 e
example : tests check_9e85cf7fb87a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a5e501c559d
原文节选
第八条（节选）　房地产开发企业应遵循诚实、信用的原则，
并列原则分项复核
-/
def check_cd1a5c8936f2_8 : Rule :=
  ⟨"房地产开发企业应", "遵循", "诚实", "信用", []⟩
theorem rule_cd1a5c8936f2_8 (e : Evidence) :
    review check_cd1a5c8936f2_8 e = .met ↔ confirmed check_cd1a5c8936f2_8 e :=
  met_iff check_cd1a5c8936f2_8 e
example : tests check_cd1a5c8936f2_8 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第三条（节选）　防洪工作实行全面规划、统筹兼顾、预防为主、综合治理、局部利益服从全局利益的原则。
多项原则分项复核
-/
def check_d2e42380659c_3 : Rule :=
  ⟨"防洪工作", "实行", "全面规划", "统筹兼顾", ["预防为主", "综合治理", "局部利益服从全局利益"]⟩
theorem rule_d2e42380659c_3 (e : Evidence) :
    review check_d2e42380659c_3 e = .met ↔ confirmed check_d2e42380659c_3 e :=
  met_iff check_d2e42380659c_3 e
example : tests check_d2e42380659c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第三十条（节选）　在行洪河道内禁止设置阻水障碍物，已设置的按照谁设障、谁清除的原则，
并列原则分项复核
-/
def check_d2e42380659c_30 : Rule :=
  ⟨"在行洪河道内禁止设置阻水障碍物，已设置的", "按照", "谁设障", "谁清除", []⟩
theorem rule_d2e42380659c_30 (e : Evidence) :
    review check_d2e42380659c_30 e = .met ↔ confirmed check_d2e42380659c_30 e :=
  met_iff check_d2e42380659c_30 e
example : tests check_d2e42380659c_30 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467856d4c6626
原文节选
第二十五条（节选）　数据资源开发利用应当坚持依法规范、促进流动、合理利用、保障安全的原则，
多项原则分项复核
-/
def check_40d861e5aaf1_25 : Rule :=
  ⟨"数据资源开发利用应当", "坚持", "依法规范", "促进流动", ["合理利用", "保障安全"]⟩
theorem rule_40d861e5aaf1_25 (e : Evidence) :
    review check_40d861e5aaf1_25 e = .met ↔ confirmed check_40d861e5aaf1_25 e :=
  met_iff check_40d861e5aaf1_25 e
example : tests check_40d861e5aaf1_25 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省文明单位建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d668ee8101e
原文节选
第四条（节选）　文明单位建设应当坚持和加强党的全面领导，坚持以人民为中心，坚持社会主义物质文明和精神文明协调发展，坚持法治和德治相结合，坚持改革创新、重在建设、注重实效的原则。
多项原则分项复核
-/
def check_199f3cada03f_4 : Rule :=
  ⟨"文明单位建设应当坚持和加强党的全面领导，坚持以人民为中心，坚持社会主义物质文明和精神文明协调发展，坚持法治和德治相结合，", "坚持", "改革创新", "重在建设", ["注重实效"]⟩
theorem rule_199f3cada03f_4 (e : Evidence) :
    review check_199f3cada03f_4 e = .met ↔ confirmed check_199f3cada03f_4 e :=
  met_iff check_199f3cada03f_4 e
example : tests check_199f3cada03f_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省机关事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be99463cc49b9
原文节选
第三条（节选）　机关事务管理工作坚持中国共产党的领导，遵循保障公务、厉行节约、务实高效、公开透明的原则。
多项原则分项复核
-/
def check_cfbe950072cf_3 : Rule :=
  ⟨"机关事务管理工作坚持中国共产党的领导，", "遵循", "保障公务", "厉行节约", ["务实高效", "公开透明"]⟩
theorem rule_cfbe950072cf_3 (e : Evidence) :
    review check_cfbe950072cf_3 e = .met ↔ confirmed check_cfbe950072cf_3 e :=
  met_iff check_cfbe950072cf_3 e
example : tests check_cfbe950072cf_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946792392803e8
原文节选
第三条（节选）　实施林长制应当坚持山水林田湖草沙冰一体化保护和系统治理，遵循生态优先、保护为主、绿色发展、生态惠民、问题导向、因地制宜、党委领导、部门联动的原则，
多项原则分项复核
-/
def check_08e2b34a6958_3 : Rule :=
  ⟨"实施林长制应当坚持山水林田湖草沙冰一体化保护和系统治理，", "遵循", "生态优先", "保护为主", ["绿色发展", "生态惠民", "问题导向", "因地制宜", "党委领导", "部门联动"]⟩
theorem rule_08e2b34a6958_3 (e : Evidence) :
    review check_08e2b34a6958_3 e = .met ↔ confirmed check_08e2b34a6958_3 e :=
  met_iff check_08e2b34a6958_3 e
example : tests check_08e2b34a6958_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第四条（节选）　坚持预防与搜寻救助相结合、专业搜寻救助与社会搜寻救助相结合，遵循统一指挥、就近快速的原则。
并列原则分项复核
-/
def check_918676760e8d_4 : Rule :=
  ⟨"坚持预防与搜寻救助相结合、专业搜寻救助与社会搜寻救助相结合，", "遵循", "统一指挥", "就近快速", []⟩
theorem rule_918676760e8d_4 (e : Evidence) :
    review check_918676760e8d_4 e = .met ↔ confirmed check_918676760e8d_4 e :=
  met_iff check_918676760e8d_4 e
example : tests check_918676760e8d_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文节选
第三条（节选）　法律援助工作坚持中国共产党领导，坚持以人民为中心，尊重和保障人权，遵循公开、公平、公正的原则，
多项原则分项复核
-/
def check_f3f7af0b30d0_3 : Rule :=
  ⟨"法律援助工作坚持中国共产党领导，坚持以人民为中心，尊重和保障人权，", "遵循", "公开", "公平", ["公正"]⟩
theorem rule_f3f7af0b30d0_3 (e : Evidence) :
    review check_f3f7af0b30d0_3 e = .met ↔ confirmed check_f3f7af0b30d0_3 e :=
  met_iff check_f3f7af0b30d0_3 e
example : tests check_f3f7af0b30d0_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第三条（节选）　电力设施的建设与保护，坚持安全、效能、环保、均衡的原则。
多项原则分项复核
-/
def check_6609f2a8cf6b_3 : Rule :=
  ⟨"电力设施的建设与保护，", "坚持", "安全", "效能", ["环保", "均衡"]⟩
theorem rule_6609f2a8cf6b_3 (e : Evidence) :
    review check_6609f2a8cf6b_3 e = .met ↔ confirmed check_6609f2a8cf6b_3 e :=
  met_iff check_6609f2a8cf6b_3 e
example : tests check_6609f2a8cf6b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第三条（节选）　边境管理应当坚持党委领导、政府负责、部门协作、各方参与，遵循依法管理、统筹推进、合力固边、严守国界、维护稳定的原则。
多项原则分项复核
-/
def check_745591c921d2_3 : Rule :=
  ⟨"边境管理应当坚持党委领导、政府负责、部门协作、各方参与，", "遵循", "依法管理", "统筹推进", ["合力固边", "严守国界", "维护稳定"]⟩
theorem rule_745591c921d2_3 (e : Evidence) :
    review check_745591c921d2_3 e = .met ↔ confirmed check_745591c921d2_3 e :=
  met_iff check_745591c921d2_3 e
example : tests check_745591c921d2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第三条（节选）　道路运输的发展应当遵循统筹规划、合理引导、安全便捷、节能环保、禁止封锁和垄断的原则。
多项原则分项复核
-/
def check_12453068b92d_3 : Rule :=
  ⟨"道路运输的发展应当", "遵循", "统筹规划", "合理引导", ["安全便捷", "节能环保", "禁止封锁和垄断"]⟩
theorem rule_12453068b92d_3 (e : Evidence) :
    review check_12453068b92d_3 e = .met ↔ confirmed check_12453068b92d_3 e :=
  met_iff check_12453068b92d_3 e
example : tests check_12453068b92d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03caceac735dd
原文节选
第三条（节选）　对野生动物实行保护优先、规范利用、严格监管的原则，
多项原则分项复核
-/
def check_1ee7c0d77968_3 : Rule :=
  ⟨"对野生动物", "实行", "保护优先", "规范利用", ["严格监管"]⟩
theorem rule_1ee7c0d77968_3 (e : Evidence) :
    review check_1ee7c0d77968_3 e = .met ↔ confirmed check_1ee7c0d77968_3 e :=
  met_iff check_1ee7c0d77968_3 e
example : tests check_1ee7c0d77968_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《黑龙江省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ab15b249d48b5
原文节选
第三条（节选）　促进革命老区振兴发展坚持中国共产党的全面领导，坚持科学规划、精准施策、倾斜支持、统筹发展的原则，
多项原则分项复核
-/
def check_1c689c164d0a_3 : Rule :=
  ⟨"促进革命老区振兴发展坚持中国共产党的全面领导，", "坚持", "科学规划", "精准施策", ["倾斜支持", "统筹发展"]⟩
theorem rule_1c689c164d0a_3 (e : Evidence) :
    review check_1c689c164d0a_3 e = .met ↔ confirmed check_1c689c164d0a_3 e :=
  met_iff check_1c689c164d0a_3 e
example : tests check_1c689c164d0a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
