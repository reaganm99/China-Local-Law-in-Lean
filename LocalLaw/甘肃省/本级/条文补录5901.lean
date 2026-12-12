import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《甘肃省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c9c18d045d8
原文节选
第三条（节选）　专利工作坚持激励创造、有效运用、依法保护、科学管理、便捷服务的原则。
多项原则分项复核
-/
def check_a8fc664d59d5_3 : Rule :=
  ⟨"专利工作", "坚持", "激励创造", "有效运用", ["依法保护", "科学管理", "便捷服务"]⟩
theorem rule_a8fc664d59d5_3 (e : Evidence) :
    review check_a8fc664d59d5_3 e = .met ↔ confirmed check_a8fc664d59d5_3 e :=
  met_iff check_a8fc664d59d5_3 e
example : tests check_a8fc664d59d5_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第三条（节选）　学校安全工作应当坚持以人为本、预防为主的方针，遵循教育规律，坚持政府负责、属地管理、家校共建、社会协同、综合治理的原则。
多项原则分项复核
-/
def check_a5c6ea98f137_3 : Rule :=
  ⟨"学校安全工作应当坚持以人为本、预防为主的方针，遵循教育规律，", "坚持", "政府负责", "属地管理", ["家校共建", "社会协同", "综合治理"]⟩
theorem rule_a5c6ea98f137_3 (e : Evidence) :
    review check_a5c6ea98f137_3 e = .met ↔ confirmed check_a5c6ea98f137_3 e :=
  met_iff check_a5c6ea98f137_3 e
example : tests check_a5c6ea98f137_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917cd28519739a
原文节选
第三条（节选）　交通运输综合行政执法必须坚持中国共产党的领导，遵循合法、适当、公正、公开的原则，
多项原则分项复核
-/
def check_62c94517d1d2_3 : Rule :=
  ⟨"交通运输综合行政执法必须坚持中国共产党的领导，", "遵循", "合法", "适当", ["公正", "公开"]⟩
theorem rule_62c94517d1d2_3 (e : Evidence) :
    review check_62c94517d1d2_3 e = .met ↔ confirmed check_62c94517d1d2_3 e :=
  met_iff check_62c94517d1d2_3 e
example : tests check_62c94517d1d2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fb8cca7e6ae6
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_b04f1925291a_3 : Rule :=
  ⟨"优化营商环境应当", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_b04f1925291a_3 (e : Evidence) :
    review check_b04f1925291a_3 e = .met ↔ confirmed check_b04f1925291a_3 e :=
  met_iff check_b04f1925291a_3 e
example : tests check_b04f1925291a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省公众参与制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184646c52455b71
原文节选
第四条（节选）　开展公众参与地方性法规制定活动，应当坚持以人民为中心，坚持和发展全过程人民民主，遵循公开、公正、便利和有序的原则。
多项原则分项复核
-/
def check_cd1a8c50214a_4 : Rule :=
  ⟨"开展公众参与地方性法规制定活动，应当坚持以人民为中心，坚持和发展全过程人民民主，", "遵循", "公开", "公正", ["便利和有序"]⟩
theorem rule_cd1a8c50214a_4 (e : Evidence) :
    review check_cd1a8c50214a_4 e = .met ↔ confirmed check_cd1a8c50214a_4 e :=
  met_iff check_cd1a8c50214a_4 e
example : tests check_cd1a8c50214a_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第三条（节选）　兰白自创区坚持政府推动、规划引领、创新驱动、先行先试、开放合作、绿色发展的原则。
多项原则分项复核
-/
def check_32685eeb93e6_3 : Rule :=
  ⟨"兰白自创区", "坚持", "政府推动", "规划引领", ["创新驱动", "先行先试", "开放合作", "绿色发展"]⟩
theorem rule_32685eeb93e6_3 (e : Evidence) :
    review check_32685eeb93e6_3 e = .met ↔ confirmed check_32685eeb93e6_3 e :=
  met_iff check_32685eeb93e6_3 e
example : tests check_32685eeb93e6_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184643b963c13dc
原文节选
第三条（节选）　农业机械的管理应当坚持以人为本、预防事故、保障安全、节能环保、促进发展的原则。
多项原则分项复核
-/
def check_34baffc9cf3a_3 : Rule :=
  ⟨"农业机械的管理应当", "坚持", "以人为本", "预防事故", ["保障安全", "节能环保", "促进发展"]⟩
theorem rule_34baffc9cf3a_3 (e : Evidence) :
    review check_34baffc9cf3a_3 e = .met ↔ confirmed check_34baffc9cf3a_3 e :=
  met_iff check_34baffc9cf3a_3 e
example : tests check_34baffc9cf3a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fd75a4675
原文节选
第三条（节选）　农村扶贫开发应当树立创新、协调、绿色、开放、共享五大发展理念，坚持精准扶贫精准脱贫基本方略，做到扶贫开发与经济社会发展相互促进、扶贫开发与生态保护并重、扶贫开发与社会保障有效衔接、重点帮扶与集中连片特殊困难地区开发紧密结合，加大深度贫困地区脱贫攻坚力度，遵循实事求是、因地制宜、分类指导、精准扶贫的原则，
多项原则分项复核
-/
def check_d2f1038df957_3 : Rule :=
  ⟨"农村扶贫开发应当树立创新、协调、绿色、开放、共享五大发展理念，坚持精准扶贫精准脱贫基本方略，做到扶贫开发与经济社会发展相互促进、扶贫开发与生态保护并重、扶贫开发与社会保障有效衔接、重点帮扶与集中连片特殊困难地区开发紧密结合，加大深度贫困地区脱贫攻坚力度，", "遵循", "实事求是", "因地制宜", ["分类指导", "精准扶贫"]⟩
theorem rule_d2f1038df957_3 (e : Evidence) :
    review check_d2f1038df957_3 e = .met ↔ confirmed check_d2f1038df957_3 e :=
  met_iff check_d2f1038df957_3 e
example : tests check_d2f1038df957_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省农村集体财产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50309fbf550b
原文节选
第四条（节选）　农村集体财产管理坚持中国共产党的领导，坚持社会主义集体所有制，遵循依法依规、民主管理、公开透明、成员受益、共同富裕的原则。
多项原则分项复核
-/
def check_2af2d57af4c8_4 : Rule :=
  ⟨"农村集体财产管理坚持中国共产党的领导，坚持社会主义集体所有制，", "遵循", "依法依规", "民主管理", ["公开透明", "成员受益", "共同富裕"]⟩
theorem rule_2af2d57af4c8_4 (e : Evidence) :
    review check_2af2d57af4c8_4 e = .met ↔ confirmed check_2af2d57af4c8_4 e :=
  met_iff check_2af2d57af4c8_4 e
example : tests check_2af2d57af4c8_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf933d0b22bbf
原文节选
第三条（节选）　反餐饮浪费坚持厉行节约、反对浪费的原则，
并列原则分项复核
-/
def check_6576b4bf35c6_3 : Rule :=
  ⟨"反餐饮浪费", "坚持", "厉行节约", "反对浪费", []⟩
theorem rule_6576b4bf35c6_3 (e : Evidence) :
    review check_6576b4bf35c6_3 e = .met ↔ confirmed check_6576b4bf35c6_3 e :=
  met_iff check_6576b4bf35c6_3 e
example : tests check_6576b4bf35c6_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第四条（节选）　宗教事务管理坚持保护合法、制止非法、遏制极端、抵御渗透、打击犯罪的原则。
多项原则分项复核
-/
def check_4bc68c1b298e_4 : Rule :=
  ⟨"宗教事务管理", "坚持", "保护合法", "制止非法", ["遏制极端", "抵御渗透", "打击犯罪"]⟩
theorem rule_4bc68c1b298e_4 (e : Evidence) :
    review check_4bc68c1b298e_4 e = .met ↔ confirmed check_4bc68c1b298e_4 e :=
  met_iff check_4bc68c1b298e_4 e
example : tests check_4bc68c1b298e_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184644bb0095a64
原文节选
第二十八条（节选）　省人民政府体育行政部门按照公开、公平、择优的原则，
多项原则分项复核
-/
def check_a6347e270ec6_28 : Rule :=
  ⟨"省人民政府体育行政部门", "按照", "公开", "公平", ["择优"]⟩
theorem rule_a6347e270ec6_28 (e : Evidence) :
    review check_a6347e270ec6_28 e = .met ↔ confirmed check_a6347e270ec6_28 e :=
  met_iff check_a6347e270ec6_28 e
example : tests check_a6347e270ec6_28 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第十四条（节选）　选区按照便于召开会议、讨论协商问题的原则，
并列原则分项复核
-/
def check_c41837ddbaee_14 : Rule :=
  ⟨"选区", "按照", "便于召开会议", "讨论协商问题", []⟩
theorem rule_c41837ddbaee_14 (e : Evidence) :
    review check_c41837ddbaee_14 e = .met ↔ confirmed check_c41837ddbaee_14 e :=
  met_iff check_c41837ddbaee_14 e
example : tests check_c41837ddbaee_14 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第四十四条（节选）　常务委员会按照精干、效能的原则，
并列原则分项复核
-/
def check_e774851a4655_44 : Rule :=
  ⟨"常务委员会", "按照", "精干", "效能", []⟩
theorem rule_e774851a4655_44 (e : Evidence) :
    review check_e774851a4655_44 e = .met ↔ confirmed check_e774851a4655_44 e :=
  met_iff check_e774851a4655_44 e
example : tests check_e774851a4655_44 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第三条（节选）　保护、培育、利用森林资源应当尊重自然、顺应自然，坚持生态优先、保护优先、保育结合、可持续发展的原则，
多项原则分项复核
-/
def check_f705b04fed9c_3 : Rule :=
  ⟨"保护、培育、利用森林资源应当尊重自然、顺应自然，", "坚持", "生态优先", "保护优先", ["保育结合", "可持续发展"]⟩
theorem rule_f705b04fed9c_3 (e : Evidence) :
    review check_f705b04fed9c_3 e = .met ↔ confirmed check_f705b04fed9c_3 e :=
  met_iff check_f705b04fed9c_3 e
example : tests check_f705b04fed9c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第三条（节选）　防洪工作实行全面规划、统筹兼顾、预防为主、综合治理、局部利益服从全局利益的原则。
多项原则分项复核
-/
def check_1f2c3ed51a00_3 : Rule :=
  ⟨"防洪工作", "实行", "全面规划", "统筹兼顾", ["预防为主", "综合治理", "局部利益服从全局利益"]⟩
theorem rule_1f2c3ed51a00_3 (e : Evidence) :
    review check_1f2c3ed51a00_3 e = .met ↔ confirmed check_1f2c3ed51a00_3 e :=
  met_iff check_1f2c3ed51a00_3 e
example : tests check_1f2c3ed51a00_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文节选
第三条（节选）　居民委员会选举工作坚持中国共产党的领导，坚持公平、公正、公开和民主的原则，
多项原则分项复核
-/
def check_844369fb9bf6_3 : Rule :=
  ⟨"居民委员会选举工作坚持中国共产党的领导，", "坚持", "公平", "公正", ["公开和民主"]⟩
theorem rule_844369fb9bf6_3 (e : Evidence) :
    review check_844369fb9bf6_3 e = .met ↔ confirmed check_844369fb9bf6_3 e :=
  met_iff check_844369fb9bf6_3 e
example : tests check_844369fb9bf6_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文节选
第三条（节选）　村民委员会选举工作坚持中国共产党的领导，坚持公平、公正、公开和民主的原则，
多项原则分项复核
-/
def check_6171613955d9_3 : Rule :=
  ⟨"村民委员会选举工作坚持中国共产党的领导，", "坚持", "公平", "公正", ["公开和民主"]⟩
theorem rule_6171613955d9_3 (e : Evidence) :
    review check_6171613955d9_3 e = .met ↔ confirmed check_6171613955d9_3 e :=
  met_iff check_6171613955d9_3 e
example : tests check_6171613955d9_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省查处生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a62cc93e0a12
原文节选
第三条（节选）　查处生产、销售假冒伪劣商品行为，实行统一领导、分工负责、协作配合、社会监督、综合治理的原则。
多项原则分项复核
-/
def check_bcf33b333e4e_3 : Rule :=
  ⟨"查处生产、销售假冒伪劣商品行为，", "实行", "统一领导", "分工负责", ["协作配合", "社会监督", "综合治理"]⟩
theorem rule_bcf33b333e4e_3 (e : Evidence) :
    review check_bcf33b333e4e_3 e = .met ↔ confirmed check_bcf33b333e4e_3 e :=
  met_iff check_bcf33b333e4e_3 e
example : tests check_bcf33b333e4e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第四条（节选）　档案工作实行统一领导、分级管理的原则，
并列原则分项复核
-/
def check_bc9a48e43f00_4 : Rule :=
  ⟨"档案工作", "实行", "统一领导", "分级管理", []⟩
theorem rule_bc9a48e43f00_4 (e : Evidence) :
    review check_bc9a48e43f00_4 e = .met ↔ confirmed check_bc9a48e43f00_4 e :=
  met_iff check_bc9a48e43f00_4 e
example : tests check_bc9a48e43f00_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199084f8d83270a
原文节选
第四条（节选）　气候资源保护和开发利用，应当遵循自然规律，坚持统筹规划、保护优先、合理开发、科学利用、趋利避害的原则。
多项原则分项复核
-/
def check_b51748c5ba90_4 : Rule :=
  ⟨"气候资源保护和开发利用，应当遵循自然规律，", "坚持", "统筹规划", "保护优先", ["合理开发", "科学利用", "趋利避害"]⟩
theorem rule_b51748c5ba90_4 (e : Evidence) :
    review check_b51748c5ba90_4 e = .met ↔ confirmed check_b51748c5ba90_4 e :=
  met_iff check_b51748c5ba90_4 e
example : tests check_b51748c5ba90_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042089cae4f6d
原文节选
第三条（节选）　开发和利用水土资源实行谁开发谁保护、谁损坏谁补偿、谁造成水土流失谁治理的原则。
多项原则分项复核
-/
def check_bf5fd5d5fa35_3 : Rule :=
  ⟨"开发和利用水土资源", "实行", "谁开发谁保护", "谁损坏谁补偿", ["谁造成水土流失谁治理"]⟩
theorem rule_bf5fd5d5fa35_3 (e : Evidence) :
    review check_bf5fd5d5fa35_3 e = .met ↔ confirmed check_bf5fd5d5fa35_3 e :=
  met_iff check_bf5fd5d5fa35_3 e
example : tests check_bf5fd5d5fa35_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文节选
第三条（节选）　河道的保护、治理和利用，应当遵循自然规律，服从防洪总体安排，坚持全面规划、统筹兼顾、综合利用、讲求效益、绿色发展的原则。
多项原则分项复核
-/
def check_e2029201b2bb_3 : Rule :=
  ⟨"河道的保护、治理和利用，应当遵循自然规律，服从防洪总体安排，", "坚持", "全面规划", "统筹兼顾", ["综合利用", "讲求效益", "绿色发展"]⟩
theorem rule_e2029201b2bb_3 (e : Evidence) :
    review check_e2029201b2bb_3 e = .met ↔ confirmed check_e2029201b2bb_3 e :=
  met_iff check_e2029201b2bb_3 e
example : tests check_e2029201b2bb_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文节选
第三条（节选）　燃气工作应当坚持人民至上、生命至上，遵循安全第一、统筹规划、确保供应、规范服务、节能高效的原则。
多项原则分项复核
-/
def check_35cd305b4b5f_3 : Rule :=
  ⟨"燃气工作应当坚持人民至上、生命至上，", "遵循", "安全第一", "统筹规划", ["确保供应", "规范服务", "节能高效"]⟩
theorem rule_35cd305b4b5f_3 (e : Evidence) :
    review check_35cd305b4b5f_3 e = .met ↔ confirmed check_35cd305b4b5f_3 e :=
  met_iff check_35cd305b4b5f_3 e
example : tests check_35cd305b4b5f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文节选
第三条（节选）　生活饮用水卫生监督管理工作遵循预防为主、防治结合、分类管理的原则，
多项原则分项复核
-/
def check_793aa82f8cb6_3 : Rule :=
  ⟨"生活饮用水卫生监督管理工作", "遵循", "预防为主", "防治结合", ["分类管理"]⟩
theorem rule_793aa82f8cb6_3 (e : Evidence) :
    review check_793aa82f8cb6_3 e = .met ↔ confirmed check_793aa82f8cb6_3 e :=
  met_iff check_793aa82f8cb6_3 e
example : tests check_793aa82f8cb6_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第三条（节选）　电网建设遵循统一规划、协调发展、适度超前、节能环保、优质安全的原则。
多项原则分项复核
-/
def check_24a561237054_3 : Rule :=
  ⟨"电网建设", "遵循", "统一规划", "协调发展", ["适度超前", "节能环保", "优质安全"]⟩
theorem rule_24a561237054_3 (e : Evidence) :
    review check_24a561237054_3 e = .met ↔ confirmed check_24a561237054_3 e :=
  met_iff check_24a561237054_3 e
example : tests check_24a561237054_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d8388314904
原文节选
第三条（节选）　知识产权促进和保护工作遵循激励创造、高效运用、依法保护、科学管理和优化服务的原则。
多项原则分项复核
-/
def check_564b468649c5_3 : Rule :=
  ⟨"知识产权促进和保护工作", "遵循", "激励创造", "高效运用", ["依法保护", "科学管理和优化服务"]⟩
theorem rule_564b468649c5_3 (e : Evidence) :
    review check_564b468649c5_3 e = .met ↔ confirmed check_564b468649c5_3 e :=
  met_iff check_564b468649c5_3 e
example : tests check_564b468649c5_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文节选
第四条（节选）　红色资源的保护传承必须坚持中国共产党的领导，实行党委领导、政府负责、部门协同、社会参与的工作机制，遵循尊重史实、科学认定、严格保护、合理利用、重在传承的原则，
多项原则分项复核
-/
def check_746700117999_4 : Rule :=
  ⟨"红色资源的保护传承必须坚持中国共产党的领导，实行党委领导、政府负责、部门协同、社会参与的工作机制，", "遵循", "尊重史实", "科学认定", ["严格保护", "合理利用", "重在传承"]⟩
theorem rule_746700117999_4 (e : Evidence) :
    review check_746700117999_4 e = .met ↔ confirmed check_746700117999_4 e :=
  met_iff check_746700117999_4 e
example : tests check_746700117999_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a10ddf9473188
原文节选
第三条（节选）　节水工作应当坚持中国共产党的领导，贯彻总体国家安全观，统筹发展和安全，遵循统筹规划、综合施策、因地制宜、分类指导的原则，
多项原则分项复核
-/
def check_6a8723e49c97_3 : Rule :=
  ⟨"节水工作应当坚持中国共产党的领导，贯彻总体国家安全观，统筹发展和安全，", "遵循", "统筹规划", "综合施策", ["因地制宜", "分类指导"]⟩
theorem rule_6a8723e49c97_3 (e : Evidence) :
    review check_6a8723e49c97_3 e = .met ↔ confirmed check_6a8723e49c97_3 e :=
  met_iff check_6a8723e49c97_3 e
example : tests check_6a8723e49c97_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第三条（节选）　道路交通安全工作遵循依法管理、高效便民的原则，
并列原则分项复核
-/
def check_00d78b626194_3 : Rule :=
  ⟨"道路交通安全工作", "遵循", "依法管理", "高效便民", []⟩
theorem rule_00d78b626194_3 (e : Evidence) :
    review check_00d78b626194_3 e = .met ↔ confirmed check_00d78b626194_3 e :=
  met_iff check_00d78b626194_3 e
example : tests check_00d78b626194_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省长城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b632274f820f5
原文节选
第三条（节选）　长城保护应当贯彻保护为主、抢救第一、合理利用、加强管理的文物工作方针，坚持科学规划、原状保护、属地管理的原则。
多项原则分项复核
-/
def check_3652e865cf0c_3 : Rule :=
  ⟨"长城保护应当贯彻保护为主、抢救第一、合理利用、加强管理的文物工作方针，", "坚持", "科学规划", "原状保护", ["属地管理"]⟩
theorem rule_3652e865cf0c_3 (e : Evidence) :
    review check_3652e865cf0c_3 e = .met ↔ confirmed check_3652e865cf0c_3 e :=
  met_iff check_3652e865cf0c_3 e
example : tests check_3652e865cf0c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第三条（节选）　预算审查监督应当坚持依法监督、聚焦重点、注重实效、公开透明的原则，
多项原则分项复核
-/
def check_82d8b8c1f167_3 : Rule :=
  ⟨"预算审查监督应当", "坚持", "依法监督", "聚焦重点", ["注重实效", "公开透明"]⟩
theorem rule_82d8b8c1f167_3 (e : Evidence) :
    review check_82d8b8c1f167_3 e = .met ↔ confirmed check_82d8b8c1f167_3 e :=
  met_iff check_82d8b8c1f167_3 e
example : tests check_82d8b8c1f167_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文节选
第三条（节选）　风景名胜区实行科学规划、统一管理、严格保护、永续利用的原则。
多项原则分项复核
-/
def check_32153ea0e1b6_3 : Rule :=
  ⟨"风景名胜区", "实行", "科学规划", "统一管理", ["严格保护", "永续利用"]⟩
theorem rule_32153ea0e1b6_3 (e : Evidence) :
    review check_32153ea0e1b6_3 e = .met ↔ confirmed check_32153ea0e1b6_3 e :=
  met_iff check_32153ea0e1b6_3 e
example : tests check_32153ea0e1b6_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文节选
第三条（节选）　麦积山风景名胜区实行科学规划、统一管理、严格保护、永续利用的原则。
多项原则分项复核
-/
def check_d24f97614274_3 : Rule :=
  ⟨"麦积山风景名胜区", "实行", "科学规划", "统一管理", ["严格保护", "永续利用"]⟩
theorem rule_d24f97614274_3 (e : Evidence) :
    review check_d24f97614274_3 e = .met ↔ confirmed check_d24f97614274_3 e :=
  met_iff check_d24f97614274_3 e
example : tests check_d24f97614274_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第八十四条（节选）　按照国家规定明确补偿范围，坚持谁受益、谁补偿原则，
并列原则分项复核
-/
def check_480693c61ae8_84 : Rule :=
  ⟨"按照国家规定明确补偿范围，", "坚持", "谁受益", "谁补偿", []⟩
theorem rule_480693c61ae8_84 (e : Evidence) :
    review check_480693c61ae8_84 e = .met ↔ confirmed check_480693c61ae8_84 e :=
  met_iff check_480693c61ae8_84 e
example : tests check_480693c61ae8_84 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
