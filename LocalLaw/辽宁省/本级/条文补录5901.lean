import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第十条（节选）　省人民政府和片区所在市人民政府及其有关部门，应当遵循简政放权、放管结合、优化服务的原则，
多项原则分项复核
-/
def check_717d784f77f3_10 : Rule :=
  ⟨"省人民政府和片区所在市人民政府及其有关部门，应当", "遵循", "简政放权", "放管结合", ["优化服务"]⟩
theorem rule_717d784f77f3_10 (e : Evidence) :
    review check_717d784f77f3_10 e = .met ↔ confirmed check_717d784f77f3_10 e :=
  met_iff check_717d784f77f3_10 e
example : tests check_717d784f77f3_10 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018114067e850f18
原文节选
第三条（节选）　专利工作遵循激励创造、有效运用、依法保护、科学管理的原则。
多项原则分项复核
-/
def check_c68baed0e66b_3 : Rule :=
  ⟨"专利工作", "遵循", "激励创造", "有效运用", ["依法保护", "科学管理"]⟩
theorem rule_c68baed0e66b_3 (e : Evidence) :
    review check_c68baed0e66b_3 e = .met ↔ confirmed check_c68baed0e66b_3 e :=
  met_iff check_c68baed0e66b_3 e
example : tests check_c68baed0e66b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文节选
第三条（节选）　加强人力资源开发利用，健全统一规范的人力资源市场体系，坚持党的全面领导，实施就业优先战略和人才强省战略，坚持服务发展、市场主导、政府促进、规范有序的原则。
多项原则分项复核
-/
def check_7dddee3249dd_3 : Rule :=
  ⟨"加强人力资源开发利用，健全统一规范的人力资源市场体系，坚持党的全面领导，实施就业优先战略和人才强省战略，", "坚持", "服务发展", "市场主导", ["政府促进", "规范有序"]⟩
theorem rule_7dddee3249dd_3 (e : Evidence) :
    review check_7dddee3249dd_3 e = .met ↔ confirmed check_7dddee3249dd_3 e :=
  met_iff check_7dddee3249dd_3 e
example : tests check_7dddee3249dd_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第四条（节选）　常务委员会遵循在中央的统一领导下、充分发挥地方的主动性积极性的原则，
并列原则分项复核
-/
def check_fce6857bffaa_4 : Rule :=
  ⟨"常务委员会", "遵循", "在中央的统一领导下", "充分发挥地方的主动性积极性", []⟩
theorem rule_fce6857bffaa_4 (e : Evidence) :
    review check_fce6857bffaa_4 e = .met ↔ confirmed check_fce6857bffaa_4 e :=
  met_iff check_fce6857bffaa_4 e
example : tests check_fce6857bffaa_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第四条（节选）　省人民代表大会遵循在中央的统一领导下、充分发挥地方的主动性积极性的原则，
并列原则分项复核
-/
def check_43e1d2b81e64_4 : Rule :=
  ⟨"省人民代表大会", "遵循", "在中央的统一领导下", "充分发挥地方的主动性积极性", []⟩
theorem rule_43e1d2b81e64_4 (e : Evidence) :
    review check_43e1d2b81e64_4 e = .met ↔ confirmed check_43e1d2b81e64_4 e :=
  met_iff check_43e1d2b81e64_4 e
example : tests check_43e1d2b81e64_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第五条（节选）　工资集体协商遵循合法、公平、公开、诚信、平等和协商一致的原则，
多项原则分项复核
-/
def check_872e9c994410_5 : Rule :=
  ⟨"工资集体协商", "遵循", "合法", "公平", ["公开", "诚信", "平等和协商一致"]⟩
theorem rule_872e9c994410_5 (e : Evidence) :
    review check_872e9c994410_5 e = .met ↔ confirmed check_872e9c994410_5 e :=
  met_iff check_872e9c994410_5 e
example : tests check_872e9c994410_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第五条（节选）　优化营商环境工作，应当遵循法治化、国际化、便利化的要求，坚持公开透明、公平公正、诚实守信、廉洁高效的原则。
多项原则分项复核
-/
def check_40647c718fb4_5 : Rule :=
  ⟨"优化营商环境工作，应当遵循法治化、国际化、便利化的要求，", "坚持", "公开透明", "公平公正", ["诚实守信", "廉洁高效"]⟩
theorem rule_40647c718fb4_5 (e : Evidence) :
    review check_40647c718fb4_5 e = .met ↔ confirmed check_40647c718fb4_5 e :=
  met_iff check_40647c718fb4_5 e
example : tests check_40647c718fb4_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省促进市场公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff0d50764ec
原文节选
第三条（节选）　促进市场公平竞争工作应当坚持党的全面领导，尊重市场经济一般规律，坚持市场化、法治化原则，
并列原则分项复核
-/
def check_88c94f584724_3 : Rule :=
  ⟨"促进市场公平竞争工作应当坚持党的全面领导，尊重市场经济一般规律，", "坚持", "市场化", "法治化", []⟩
theorem rule_88c94f584724_3 (e : Evidence) :
    review check_88c94f584724_3 e = .met ↔ confirmed check_88c94f584724_3 e :=
  met_iff check_88c94f584724_3 e
example : tests check_88c94f584724_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省农村集体资产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860cc5b1ff0
原文节选
第十一条（节选）　农村集体经济组织对其所有的机械设备、机动地、林地、草原、鱼塘、果园等资产及所属的企业，实行专业承包、租赁经营或者依法转让所有权的，应当坚持公开、公平、效益的原则。
多项原则分项复核
-/
def check_5695f3c00412_11 : Rule :=
  ⟨"农村集体经济组织对其所有的机械设备、机动地、林地、草原、鱼塘、果园等资产及所属的企业，实行专业承包、租赁经营或者依法转让所有权的，应当", "坚持", "公开", "公平", ["效益"]⟩
theorem rule_5695f3c00412_11 (e : Evidence) :
    review check_5695f3c00412_11 e = .met ↔ confirmed check_5695f3c00412_11 e :=
  met_iff check_5695f3c00412_11 e
example : tests check_5695f3c00412_11 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文节选
第十条（节选）　选区可根据实际情况，本着便于生产、便于选举工作、便于选民活动的原则，
多项原则分项复核
-/
def check_d2e74a1f21c2_10 : Rule :=
  ⟨"选区可根据实际情况，", "本着", "便于生产", "便于选举工作", ["便于选民活动"]⟩
theorem rule_d2e74a1f21c2_10 (e : Evidence) :
    review check_d2e74a1f21c2_10 e = .met ↔ confirmed check_d2e74a1f21c2_10 e :=
  met_iff check_d2e74a1f21c2_10 e
example : tests check_d2e74a1f21c2_10 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fee4854019
原文节选
第三条（节选）　反走私综合治理工作坚持联合缉私、统一处理、综合治理的原则，
多项原则分项复核
-/
def check_cbac84cf4eac_3 : Rule :=
  ⟨"反走私综合治理工作", "坚持", "联合缉私", "统一处理", ["综合治理"]⟩
theorem rule_cbac84cf4eac_3 (e : Evidence) :
    review check_cbac84cf4eac_3 e = .met ↔ confirmed check_cbac84cf4eac_3 e :=
  met_iff check_cbac84cf4eac_3 e
example : tests check_cbac84cf4eac_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第三条（节选）　固体废物污染环境防治坚持减量化、资源化、无害化原则，
多项原则分项复核
-/
def check_4ccffeecb6d9_3 : Rule :=
  ⟨"固体废物污染环境防治", "坚持", "减量化", "资源化", ["无害化"]⟩
theorem rule_4ccffeecb6d9_3 (e : Evidence) :
    review check_4ccffeecb6d9_3 e = .met ↔ confirmed check_4ccffeecb6d9_3 e :=
  met_iff check_4ccffeecb6d9_3 e
example : tests check_4ccffeecb6d9_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ff8f0507480
原文节选
第四条（节选）　地质环境保护坚持积极保护、合理开发、谁开发谁保护、谁破坏谁治理的原则。
多项原则分项复核
-/
def check_cf5fb2bd5728_4 : Rule :=
  ⟨"地质环境保护", "坚持", "积极保护", "合理开发", ["谁开发谁保护", "谁破坏谁治理"]⟩
theorem rule_cf5fb2bd5728_4 (e : Evidence) :
    review check_cf5fb2bd5728_4 e = .met ↔ confirmed check_cf5fb2bd5728_4 e :=
  met_iff check_cf5fb2bd5728_4 e
example : tests check_cf5fb2bd5728_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ff8f0507480
原文节选
第二十条（节选）　对不属于采矿权人职责或者责任人已经灭失的已被破坏的矿山地质环境，当地人民政府应当采取措施，积极予以治理，并按照谁投资、谁受益的原则，
并列原则分项复核
-/
def check_cf5fb2bd5728_20 : Rule :=
  ⟨"对不属于采矿权人职责或者责任人已经灭失的已被破坏的矿山地质环境，当地人民政府应当采取措施，积极予以治理，并", "按照", "谁投资", "谁受益", []⟩
theorem rule_cf5fb2bd5728_20 (e : Evidence) :
    review check_cf5fb2bd5728_20 e = .met ↔ confirmed check_cf5fb2bd5728_20 e :=
  met_iff check_cf5fb2bd5728_20 e
example : tests check_cf5fb2bd5728_20 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文节选
第五条（节选）　城镇绿化应当坚持政府主导与公众参与相结合，遵循因地制宜、生态优先、科学建绿的原则，
多项原则分项复核
-/
def check_6dc80aa549da_5 : Rule :=
  ⟨"城镇绿化应当坚持政府主导与公众参与相结合，", "遵循", "因地制宜", "生态优先", ["科学建绿"]⟩
theorem rule_6dc80aa549da_5 (e : Evidence) :
    review check_6dc80aa549da_5 e = .met ↔ confirmed check_6dc80aa549da_5 e :=
  met_iff check_6dc80aa549da_5 e
example : tests check_6dc80aa549da_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文节选
第二条（节选）　大数据发展应当以强化数据治理、发挥数据效用为目标，遵循政府引导、市场主导、开放共享、创新应用、保障安全的原则。
多项原则分项复核
-/
def check_7cf02a14d973_2 : Rule :=
  ⟨"大数据发展应当以强化数据治理、发挥数据效用为目标，", "遵循", "政府引导", "市场主导", ["开放共享", "创新应用", "保障安全"]⟩
theorem rule_7cf02a14d973_2 (e : Evidence) :
    review check_7cf02a14d973_2 e = .met ↔ confirmed check_7cf02a14d973_2 e :=
  met_iff check_7cf02a14d973_2 e
example : tests check_7cf02a14d973_2 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第五条（节选）　学前教育应当遵循为社会提供公益性、普惠性公共服务的原则，
并列原则分项复核
-/
def check_c9f258317277_5 : Rule :=
  ⟨"学前教育应当", "遵循", "为社会提供公益性", "普惠性公共服务", []⟩
theorem rule_c9f258317277_5 (e : Evidence) :
    review check_c9f258317277_5 e = .met ↔ confirmed check_c9f258317277_5 e :=
  met_iff check_c9f258317277_5 e
example : tests check_c9f258317277_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be
原文节选
第五条（节选）　宗教事务管理坚持保护合法、制止非法、遏制极端、抵御渗透、打击犯罪的原则。
多项原则分项复核
-/
def check_882c7199b59d_5 : Rule :=
  ⟨"宗教事务管理", "坚持", "保护合法", "制止非法", ["遏制极端", "抵御渗透", "打击犯罪"]⟩
theorem rule_882c7199b59d_5 (e : Evidence) :
    review check_882c7199b59d_5 e = .met ↔ confirmed check_882c7199b59d_5 e :=
  met_iff check_882c7199b59d_5 e
example : tests check_882c7199b59d_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882ab90dc1771
原文节选
第三条（节选）　开发区的建设和发展应当坚持创新、协调、绿色、开放、共享的发展理念，坚持改革创新、规划引领、集聚集约、发展导向的原则，
多项原则分项复核
-/
def check_520b224087ac_3 : Rule :=
  ⟨"开发区的建设和发展应当坚持创新、协调、绿色、开放、共享的发展理念，", "坚持", "改革创新", "规划引领", ["集聚集约", "发展导向"]⟩
theorem rule_520b224087ac_3 (e : Evidence) :
    review check_520b224087ac_3 e = .met ↔ confirmed check_520b224087ac_3 e :=
  met_iff check_520b224087ac_3 e
example : tests check_520b224087ac_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168829fb94c170a
原文节选
第三条（节选）　气象灾害防御应当遵循以人民为中心、科学防御、统筹规划、分级负责的原则，
多项原则分项复核
-/
def check_bb2b6795256d_3 : Rule :=
  ⟨"气象灾害防御应当", "遵循", "以人民为中心", "科学防御", ["统筹规划", "分级负责"]⟩
theorem rule_bb2b6795256d_3 (e : Evidence) :
    review check_bb2b6795256d_3 e = .met ↔ confirmed check_bb2b6795256d_3 e :=
  met_iff check_bb2b6795256d_3 e
example : tests check_bb2b6795256d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第三条（节选）　水土保持工作应当遵循预防为主、保护优先、全面规划、综合治理、因地制宜、注重效益的方针，坚持谁开发谁保护、谁造成水土流失谁治理和补偿的原则。
并列原则分项复核
-/
def check_f7223c0aa50d_3 : Rule :=
  ⟨"水土保持工作应当遵循预防为主、保护优先、全面规划、综合治理、因地制宜、注重效益的方针，", "坚持", "谁开发谁保护", "谁造成水土流失谁治理和补偿", []⟩
theorem rule_f7223c0aa50d_3 (e : Evidence) :
    review check_f7223c0aa50d_3 e = .met ↔ confirmed check_f7223c0aa50d_3 e :=
  met_iff check_f7223c0aa50d_3 e
example : tests check_f7223c0aa50d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省流动人口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d80e41cb9
原文节选
第三条（节选）　流动人口管理实行宏观控制、综合治理的方针和属地管理、谁主管谁负责的原则。
多项原则分项复核
-/
def check_b3c01b660b25_3 : Rule :=
  ⟨"流动人口管理", "实行", "宏观控制", "综合治理的方针和属地管理", ["谁主管谁负责"]⟩
theorem rule_b3c01b660b25_3 (e : Evidence) :
    review check_b3c01b660b25_3 e = .met ↔ confirmed check_b3c01b660b25_3 e :=
  met_iff check_b3c01b660b25_3 e
example : tests check_b3c01b660b25_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第二十条（节选）　网络交易平台提供者，按照中立、公正、客观原则，
多项原则分项复核
-/
def check_7a9adcfda7c8_20 : Rule :=
  ⟨"网络交易平台提供者，", "按照", "中立", "公正", ["客观"]⟩
theorem rule_7a9adcfda7c8_20 (e : Evidence) :
    review check_7a9adcfda7c8_20 e = .met ↔ confirmed check_7a9adcfda7c8_20 e :=
  met_iff check_7a9adcfda7c8_20 e
example : tests check_7a9adcfda7c8_20 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文节选
第三条（节选）　电力设施保护应当坚持预防为主、防治结合、综合治理的原则，
多项原则分项复核
-/
def check_28c7987d7db7_3 : Rule :=
  ⟨"电力设施保护应当", "坚持", "预防为主", "防治结合", ["综合治理"]⟩
theorem rule_28c7987d7db7_3 (e : Evidence) :
    review check_28c7987d7db7_3 e = .met ↔ confirmed check_28c7987d7db7_3 e :=
  met_iff check_28c7987d7db7_3 e
example : tests check_28c7987d7db7_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文节选
第三条（节选）　电梯安全管理工作应当按照管行业必须管安全、管业务必须管安全、管生产经营必须管安全的要求，坚持安全第一、预防为主、为民服务、多元共治的原则。
多项原则分项复核
-/
def check_e5f1bc90fe6c_3 : Rule :=
  ⟨"电梯安全管理工作应当按照管行业必须管安全、管业务必须管安全、管生产经营必须管安全的要求，", "坚持", "安全第一", "预防为主", ["为民服务", "多元共治"]⟩
theorem rule_e5f1bc90fe6c_3 (e : Evidence) :
    review check_e5f1bc90fe6c_3 e = .met ↔ confirmed check_e5f1bc90fe6c_3 e :=
  met_iff check_e5f1bc90fe6c_3 e
example : tests check_e5f1bc90fe6c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第十五条（节选）　民政、人力资源社会保障等部门应当坚持公开、公正、透明原则，
多项原则分项复核
-/
def check_6eb7027b236e_15 : Rule :=
  ⟨"民政、人力资源社会保障等部门应当", "坚持", "公开", "公正", ["透明"]⟩
theorem rule_6eb7027b236e_15 (e : Evidence) :
    review check_6eb7027b236e_15 e = .met ↔ confirmed check_6eb7027b236e_15 e :=
  met_iff check_6eb7027b236e_15 e
example : tests check_6eb7027b236e_15 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
原文节选
第四条（节选）　科协倡导尊重劳动、尊重知识、尊重人才、尊重创造的风尚，弘扬科学家精神，坚持独立自主、民主办会的原则，
并列原则分项复核
-/
def check_a273af02f0cb_4 : Rule :=
  ⟨"科协倡导尊重劳动、尊重知识、尊重人才、尊重创造的风尚，弘扬科学家精神，", "坚持", "独立自主", "民主办会", []⟩
theorem rule_a273af02f0cb_4 (e : Evidence) :
    review check_a273af02f0cb_4 e = .met ↔ confirmed check_a273af02f0cb_4 e :=
  met_iff check_a273af02f0cb_4 e
example : tests check_a273af02f0cb_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b122b7464ae
原文节选
第三条（节选）　节能工作应当坚持能源节约与能源开发并举，节约优先的方针，遵循宏观调控、市场导向、政策激励、技术进步、全社会参与和依法管理的原则。
多项原则分项复核
-/
def check_4aae65160395_3 : Rule :=
  ⟨"节能工作应当坚持能源节约与能源开发并举，节约优先的方针，", "遵循", "宏观调控", "市场导向", ["政策激励", "技术进步", "全社会参与和依法管理"]⟩
theorem rule_4aae65160395_3 (e : Evidence) :
    review check_4aae65160395_3 e = .met ↔ confirmed check_4aae65160395_3 e :=
  met_iff check_4aae65160395_3 e
example : tests check_4aae65160395_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省计算机信息系统安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef01872ed4
原文节选
第八条（节选）　信息系统运营、使用单位应当依据国家信息系统安全等级保护管理规范和技术标准，按照自主定级、自主保护、履行义务、承担责任的原则，
多项原则分项复核
-/
def check_f66d40c6aacc_8 : Rule :=
  ⟨"信息系统运营、使用单位应当依据国家信息系统安全等级保护管理规范和技术标准，", "按照", "自主定级", "自主保护", ["履行义务", "承担责任"]⟩
theorem rule_f66d40c6aacc_8 (e : Evidence) :
    review check_f66d40c6aacc_8 e = .met ↔ confirmed check_f66d40c6aacc_8 e :=
  met_iff check_f66d40c6aacc_8 e
example : tests check_f66d40c6aacc_8 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省边境沿海地区边防管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083
原文节选
第三条（节选）　边境、沿海地区边防管理应当坚持中国共产党的领导，遵循严守国界、合力固边、依法管理、维护稳定、服务开放、便民利民的原则。
多项原则分项复核
-/
def check_3f707828146f_3 : Rule :=
  ⟨"边境、沿海地区边防管理应当坚持中国共产党的领导，", "遵循", "严守国界", "合力固边", ["依法管理", "维护稳定", "服务开放", "便民利民"]⟩
theorem rule_3f707828146f_3 (e : Evidence) :
    review check_3f707828146f_3 e = .met ↔ confirmed check_3f707828146f_3 e :=
  met_iff check_3f707828146f_3 e
example : tests check_3f707828146f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
原文节选
第三条（节选）　铁路安全管理应当坚持安全第一、预防为主、综合治理的原则，
多项原则分项复核
-/
def check_6c13638bc8ac_3 : Rule :=
  ⟨"铁路安全管理应当", "坚持", "安全第一", "预防为主", ["综合治理"]⟩
theorem rule_6c13638bc8ac_3 (e : Evidence) :
    review check_6c13638bc8ac_3 e = .met ↔ confirmed check_6c13638bc8ac_3 e :=
  met_iff check_6c13638bc8ac_3 e
example : tests check_6c13638bc8ac_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第三条（节选）　预算审查监督应当坚持中国共产党的领导，坚持围绕和服务大局，坚持以人民为中心，坚持和发展全过程人民民主，遵循依法实施、全面覆盖、聚焦重点、注重实效的原则。
多项原则分项复核
-/
def check_1310e570443d_3 : Rule :=
  ⟨"预算审查监督应当坚持中国共产党的领导，坚持围绕和服务大局，坚持以人民为中心，坚持和发展全过程人民民主，", "遵循", "依法实施", "全面覆盖", ["聚焦重点", "注重实效"]⟩
theorem rule_1310e570443d_3 (e : Evidence) :
    review check_1310e570443d_3 e = .met ↔ confirmed check_1310e570443d_3 e :=
  met_iff check_1310e570443d_3 e
example : tests check_1310e570443d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192660718095757
原文节选
第三条（节选）　黑土地保护应当坚持数量、质量和生态并重，遵循统筹规划、因地制宜、用养结合、近期目标与远期目标结合、突出重点、综合施策的原则，
多项原则分项复核
-/
def check_84b33b841b09_3 : Rule :=
  ⟨"黑土地保护应当坚持数量、质量和生态并重，", "遵循", "统筹规划", "因地制宜", ["用养结合", "近期目标与远期目标结合", "突出重点", "综合施策"]⟩
theorem rule_84b33b841b09_3 (e : Evidence) :
    review check_84b33b841b09_3 e = .met ↔ confirmed check_84b33b841b09_3 e :=
  met_iff check_84b33b841b09_3 e
example : tests check_84b33b841b09_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
