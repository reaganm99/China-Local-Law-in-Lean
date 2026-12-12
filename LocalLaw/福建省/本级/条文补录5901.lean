import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第三十八条（节选）　自贸试验区按照同等优先、适当放宽的原则，
并列原则分项复核
-/
def check_8238a70eabf2_38 : Rule :=
  ⟨"自贸试验区", "按照", "同等优先", "适当放宽", []⟩
theorem rule_8238a70eabf2_38 (e : Evidence) :
    review check_8238a70eabf2_38 e = .met ↔ confirmed check_8238a70eabf2_38 e :=
  met_iff check_8238a70eabf2_38 e
example : tests check_8238a70eabf2_38 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福建省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d36fb66643926
原文节选
第三条（节选）　促进乡村振兴应当坚持党的领导，贯彻新发展理念，按照产业兴旺、生态宜居、乡风文明、治理有效、生活富裕的总要求，遵循农业农村优先发展、农民主体地位、人与自然和谐共生、改革创新、因地制宜、规划先行、循序渐进的原则。
多项原则分项复核
-/
def check_08a28d5b3716_3 : Rule :=
  ⟨"促进乡村振兴应当坚持党的领导，贯彻新发展理念，按照产业兴旺、生态宜居、乡风文明、治理有效、生活富裕的总要求，", "遵循", "农业农村优先发展", "农民主体地位", ["人与自然和谐共生", "改革创新", "因地制宜", "规划先行", "循序渐进"]⟩
theorem rule_08a28d5b3716_3 (e : Evidence) :
    review check_08a28d5b3716_3 e = .met ↔ confirmed check_08a28d5b3716_3 e :=
  met_iff check_08a28d5b3716_3 e
example : tests check_08a28d5b3716_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福建省人民代表大会常务委员会关于福建省人民代表大会常务委员会平潭综合实验区工作委员会的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe8e7f3fba
原文节选
第六条（节选）　实验区人大工委根据工作需要，遵循精简、高效、科学的原则，
多项原则分项复核
-/
def check_9ebf55f3f669_6 : Rule :=
  ⟨"实验区人大工委根据工作需要，", "遵循", "精简", "高效", ["科学"]⟩
theorem rule_9ebf55f3f669_6 (e : Evidence) :
    review check_9ebf55f3f669_6 e = .met ↔ confirmed check_9ebf55f3f669_6 e :=
  met_iff check_9ebf55f3f669_6 e
example : tests check_9ebf55f3f669_6 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福建省企业集体协商和集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280625b847d2
原文节选
第四条（节选）　集体协商、签订集体合同应当在维护双方合法权益的基础上，遵循相互尊重、公平合理、诚实守信、平等协商的原则。
多项原则分项复核
-/
def check_4f4d54f4ee91_4 : Rule :=
  ⟨"集体协商、签订集体合同应当在维护双方合法权益的基础上，", "遵循", "相互尊重", "公平合理", ["诚实守信", "平等协商"]⟩
theorem rule_4f4d54f4ee91_4 (e : Evidence) :
    review check_4f4d54f4ee91_4 e = .met ↔ confirmed check_4f4d54f4ee91_4 e :=
  met_iff check_4f4d54f4ee91_4 e
example : tests check_4f4d54f4ee91_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文节选
第三条（节选）　促进公平竞争工作坚持中国共产党的领导，坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_189e56389d61_3 : Rule :=
  ⟨"促进公平竞争工作坚持中国共产党的领导，", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_189e56389d61_3 (e : Evidence) :
    review check_189e56389d61_3 e = .met ↔ confirmed check_189e56389d61_3 e :=
  met_iff check_189e56389d61_3 e
example : tests check_189e56389d61_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第三条（节选）　科技成果转化活动应当遵守法律法规，维护国家利益，尊重科技创新规律和市场规律，体现智力劳动价值分配导向，遵循自愿、互利、公平、诚实信用的原则，
多项原则分项复核
-/
def check_36b1793e431f_3 : Rule :=
  ⟨"科技成果转化活动应当遵守法律法规，维护国家利益，尊重科技创新规律和市场规律，体现智力劳动价值分配导向，", "遵循", "自愿", "互利", ["公平", "诚实信用"]⟩
theorem rule_36b1793e431f_3 (e : Evidence) :
    review check_36b1793e431f_3 e = .met ↔ confirmed check_36b1793e431f_3 e :=
  met_iff check_36b1793e431f_3 e
example : tests check_36b1793e431f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福建省华侨历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db43932325326
原文节选
第四条（节选）　华侨历史文化遗存保护工作应当坚持中国共产党的领导，以社会主义核心价值观为引领，遵循保护第一、合理利用、最小干预的原则，
多项原则分项复核
-/
def check_b7c73e090ffa_4 : Rule :=
  ⟨"华侨历史文化遗存保护工作应当坚持中国共产党的领导，以社会主义核心价值观为引领，", "遵循", "保护第一", "合理利用", ["最小干预"]⟩
theorem rule_b7c73e090ffa_4 (e : Evidence) :
    review check_b7c73e090ffa_4 e = .met ↔ confirmed check_b7c73e090ffa_4 e :=
  met_iff check_b7c73e090ffa_4 e
example : tests check_b7c73e090ffa_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福建省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979ca0582a6bdc
原文节选
第三条（节选）　反走私综合治理工作应当坚持中国共产党的领导，遵循打防结合、标本兼治、权责一致、统筹协调的原则，
多项原则分项复核
-/
def check_3f50f37c1f6e_3 : Rule :=
  ⟨"反走私综合治理工作应当坚持中国共产党的领导，", "遵循", "打防结合", "标本兼治", ["权责一致", "统筹协调"]⟩
theorem rule_3f50f37c1f6e_3 (e : Evidence) :
    review check_3f50f37c1f6e_3 e = .met ↔ confirmed check_3f50f37c1f6e_3 e :=
  met_iff check_3f50f37c1f6e_3 e
example : tests check_3f50f37c1f6e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福建省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979ca0582a6bdc
原文节选
第二十五条（节选）　相关部门应当遵循公开、公平、公正原则，
多项原则分项复核
-/
def check_3f50f37c1f6e_25 : Rule :=
  ⟨"相关部门应当", "遵循", "公开", "公平", ["公正"]⟩
theorem rule_3f50f37c1f6e_25 (e : Evidence) :
    review check_3f50f37c1f6e_25 e = .met ↔ confirmed check_3f50f37c1f6e_25 e :=
  met_iff check_3f50f37c1f6e_25 e
example : tests check_3f50f37c1f6e_25 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文节选
第四条（节选）　地方金融监督管理应当坚持促进发展与防范风险相结合，强化风险管理能力建设，遵循分类监管、安全审慎、有序规范、创新发展的原则。
多项原则分项复核
-/
def check_1559be5bd051_4 : Rule :=
  ⟨"地方金融监督管理应当坚持促进发展与防范风险相结合，强化风险管理能力建设，", "遵循", "分类监管", "安全审慎", ["有序规范", "创新发展"]⟩
theorem rule_1559be5bd051_4 (e : Evidence) :
    review check_1559be5bd051_4 e = .met ↔ confirmed check_1559be5bd051_4 e :=
  met_iff check_1559be5bd051_4 e
example : tests check_1559be5bd051_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福建省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181615df5880a38
原文节选
第四条（节选）　失业保险基金，按照国家、单位、职工合理负担的原则，
多项原则分项复核
-/
def check_0bf2f3cfdc27_4 : Rule :=
  ⟨"失业保险基金，", "按照", "国家", "单位", ["职工合理负担"]⟩
theorem rule_0bf2f3cfdc27_4 (e : Evidence) :
    review check_0bf2f3cfdc27_4 e = .met ↔ confirmed check_0bf2f3cfdc27_4 e :=
  met_iff check_0bf2f3cfdc27_4 e
example : tests check_0bf2f3cfdc27_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第三条（节选）　学校安全管理工作应当坚持中国共产党的领导，遵循以人为本、安全第一、预防为主、综合治理的原则。
多项原则分项复核
-/
def check_b5496b09eb24_3 : Rule :=
  ⟨"学校安全管理工作应当坚持中国共产党的领导，", "遵循", "以人为本", "安全第一", ["预防为主", "综合治理"]⟩
theorem rule_b5496b09eb24_3 (e : Evidence) :
    review check_b5496b09eb24_3 e = .met ↔ confirmed check_b5496b09eb24_3 e :=
  met_iff check_b5496b09eb24_3 e
example : tests check_b5496b09eb24_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第四条（节选）　宗教事务管理坚持保护合法、制止非法、遏制极端、抵御渗透、打击犯罪的原则。
多项原则分项复核
-/
def check_ac423f2b220e_4 : Rule :=
  ⟨"宗教事务管理", "坚持", "保护合法", "制止非法", ["遏制极端", "抵御渗透", "打击犯罪"]⟩
theorem rule_ac423f2b220e_4 (e : Evidence) :
    review check_ac423f2b220e_4 e = .met ↔ confirmed check_ac423f2b220e_4 e :=
  met_iff check_ac423f2b220e_4 e
example : tests check_ac423f2b220e_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第三十二条（节选）　常务委员会按照精干、效能的原则，
并列原则分项复核
-/
def check_0b08bedcdc43_32 : Rule :=
  ⟨"常务委员会", "按照", "精干", "效能", []⟩
theorem rule_0b08bedcdc43_32 (e : Evidence) :
    review check_0b08bedcdc43_32 e = .met ↔ confirmed check_0b08bedcdc43_32 e :=
  met_iff check_0b08bedcdc43_32 e
example : tests check_0b08bedcdc43_32 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第五条（节选）　制定、实施和修改城乡规划，应当适应本地区城乡经济社会发展要求，遵循城乡统筹、合理布局、节约土地、集约发展和先规划后建设的原则，
多项原则分项复核
-/
def check_8bb9819fece5_5 : Rule :=
  ⟨"制定、实施和修改城乡规划，应当适应本地区城乡经济社会发展要求，", "遵循", "城乡统筹", "合理布局", ["节约土地", "集约发展和先规划后建设"]⟩
theorem rule_8bb9819fece5_5 (e : Evidence) :
    review check_8bb9819fece5_5 e = .met ↔ confirmed check_8bb9819fece5_5 e :=
  met_iff check_8bb9819fece5_5 e
example : tests check_8bb9819fece5_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第三条（节选）　房屋使用安全管理遵循预防为主、防治结合、责任明晰、属地管理、安全使用的原则。
多项原则分项复核
-/
def check_acc8978a5a84_3 : Rule :=
  ⟨"房屋使用安全管理", "遵循", "预防为主", "防治结合", ["责任明晰", "属地管理", "安全使用"]⟩
theorem rule_acc8978a5a84_3 (e : Evidence) :
    review check_acc8978a5a84_3 e = .met ↔ confirmed check_acc8978a5a84_3 e :=
  met_iff check_acc8978a5a84_3 e
example : tests check_acc8978a5a84_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第二十七条（节选）　涉台文物保护应当贯彻保护为主、合理利用、分级负责、加强管理的原则，
多项原则分项复核
-/
def check_a0463a945a8f_27 : Rule :=
  ⟨"涉台文物保护应当", "贯彻", "保护为主", "合理利用", ["分级负责", "加强管理"]⟩
theorem rule_a0463a945a8f_27 (e : Evidence) :
    review check_a0463a945a8f_27 e = .met ↔ confirmed check_a0463a945a8f_27 e :=
  met_iff check_a0463a945a8f_27 e
example : tests check_a0463a945a8f_27 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第四条（节选）　村镇建设应当改造和新建相结合，以集镇为重点，遵循统一规划、合理布局、因地制宜、节约用地、保护耕地、综合开发、配套建设、协调发展的原则。
多项原则分项复核
-/
def check_75a7ddc08d4e_4 : Rule :=
  ⟨"村镇建设应当改造和新建相结合，以集镇为重点，", "遵循", "统一规划", "合理布局", ["因地制宜", "节约用地", "保护耕地", "综合开发", "配套建设", "协调发展"]⟩
theorem rule_75a7ddc08d4e_4 (e : Evidence) :
    review check_75a7ddc08d4e_4 e = .met ↔ confirmed check_75a7ddc08d4e_4 e :=
  met_iff check_75a7ddc08d4e_4 e
example : tests check_75a7ddc08d4e_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福建省沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcd4f2704b4e
原文节选
第三条（节选）　防护林建设和保护实行统一规划、分工负责、综合治理、严格保护、注重实效的原则。
多项原则分项复核
-/
def check_dadd7591e1dd_3 : Rule :=
  ⟨"防护林建设和保护", "实行", "统一规划", "分工负责", ["综合治理", "严格保护", "注重实效"]⟩
theorem rule_dadd7591e1dd_3 (e : Evidence) :
    review check_dadd7591e1dd_3 e = .met ↔ confirmed check_dadd7591e1dd_3 e :=
  met_iff check_dadd7591e1dd_3 e
example : tests check_dadd7591e1dd_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第三条（节选）　海上搜寻救助应当坚持生命至上，遵循政府领导、统一指挥、属地为主、专群结合、就近快速、科学施救的原则。
多项原则分项复核
-/
def check_f310a655a25c_3 : Rule :=
  ⟨"海上搜寻救助应当坚持生命至上，", "遵循", "政府领导", "统一指挥", ["属地为主", "专群结合", "就近快速", "科学施救"]⟩
theorem rule_f310a655a25c_3 (e : Evidence) :
    review check_f310a655a25c_3 e = .met ↔ confirmed check_f310a655a25c_3 e :=
  met_iff check_f310a655a25c_3 e
example : tests check_f310a655a25c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第三条（节选）　海岸带的保护与利用遵循陆海统筹、以海定陆、保护优先、合理利用、科学管理、军民融合、可持续发展的原则。
多项原则分项复核
-/
def check_f2574a4b8563_3 : Rule :=
  ⟨"海岸带的保护与利用", "遵循", "陆海统筹", "以海定陆", ["保护优先", "合理利用", "科学管理", "军民融合", "可持续发展"]⟩
theorem rule_f2574a4b8563_3 (e : Evidence) :
    review check_f2574a4b8563_3 e = .met ↔ confirmed check_f2574a4b8563_3 e :=
  met_iff check_f2574a4b8563_3 e
example : tests check_f2574a4b8563_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福建省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6753008d634f
原文节选
第三条（节选）　促进海洋经济发展应当坚持新发展理念，遵循陆海统筹、生态优先、创新驱动、集约开发、开放合作的原则。
多项原则分项复核
-/
def check_94ce44fbded7_3 : Rule :=
  ⟨"促进海洋经济发展应当坚持新发展理念，", "遵循", "陆海统筹", "生态优先", ["创新驱动", "集约开发", "开放合作"]⟩
theorem rule_94ce44fbded7_3 (e : Evidence) :
    review check_94ce44fbded7_3 e = .met ↔ confirmed check_94ce44fbded7_3 e :=
  met_iff check_94ce44fbded7_3 e
example : tests check_94ce44fbded7_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第五十条（节选）　火灾事故调查处理应当按照科学严谨、依法依规、实事求是、注重实效的原则，
多项原则分项复核
-/
def check_ef8e53219b83_50 : Rule :=
  ⟨"火灾事故调查处理应当", "按照", "科学严谨", "依法依规", ["实事求是", "注重实效"]⟩
theorem rule_ef8e53219b83_50 (e : Evidence) :
    review check_ef8e53219b83_50 e = .met ↔ confirmed check_ef8e53219b83_50 e :=
  met_iff check_ef8e53219b83_50 e
example : tests check_ef8e53219b83_50 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第三条（节选）　物业管理推行业主自行管理与专业服务相结合的社会化、市场化管理体制，遵循以人为本、公开公平、诚实信用、市场竞争、规范服务的原则。
多项原则分项复核
-/
def check_52156570acf2_3 : Rule :=
  ⟨"物业管理推行业主自行管理与专业服务相结合的社会化、市场化管理体制，", "遵循", "以人为本", "公开公平", ["诚实信用", "市场竞争", "规范服务"]⟩
theorem rule_52156570acf2_3 (e : Evidence) :
    review check_52156570acf2_3 e = .met ↔ confirmed check_52156570acf2_3 e :=
  met_iff check_52156570acf2_3 e
example : tests check_52156570acf2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文节选
第八条（节选）　电力设施建设遵循经济、环保、安全、均衡和适度超前的原则。
多项原则分项复核
-/
def check_e3195043a382_8 : Rule :=
  ⟨"电力设施建设", "遵循", "经济", "环保", ["安全", "均衡和适度超前"]⟩
theorem rule_e3195043a382_8 (e : Evidence) :
    review check_e3195043a382_8 e = .met ↔ confirmed check_e3195043a382_8 e :=
  met_iff check_e3195043a382_8 e
example : tests check_e3195043a382_8 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第四十条（节选）　闽台科学技术交流与合作遵循优势互补、互利共赢、共同发展和先行先试的原则，
多项原则分项复核
-/
def check_4463078aba46_40 : Rule :=
  ⟨"闽台科学技术交流与合作", "遵循", "优势互补", "互利共赢", ["共同发展和先行先试"]⟩
theorem rule_4463078aba46_40 (e : Evidence) :
    review check_4463078aba46_40 e = .met ↔ confirmed check_4463078aba46_40 e :=
  met_iff check_4463078aba46_40 e
example : tests check_4463078aba46_40 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福建省红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529f0d12d6c6c
原文节选
第四条（节选）　红色文化遗存的保护应当遵循保护为主、抢救第一、依法管理、科学利用、传承弘扬的原则。
多项原则分项复核
-/
def check_3e274fecfd86_4 : Rule :=
  ⟨"红色文化遗存的保护应当", "遵循", "保护为主", "抢救第一", ["依法管理", "科学利用", "传承弘扬"]⟩
theorem rule_3e274fecfd86_4 (e : Evidence) :
    review check_3e274fecfd86_4 e = .met ↔ confirmed check_3e274fecfd86_4 e :=
  met_iff check_3e274fecfd86_4 e
example : tests check_3e274fecfd86_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福建省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c4846a89
原文节选
第四条（节选）　行政事业性收费坚持依法设立、分级管理的原则，
并列原则分项复核
-/
def check_f3d71c1a3787_4 : Rule :=
  ⟨"行政事业性收费", "坚持", "依法设立", "分级管理", []⟩
theorem rule_f3d71c1a3787_4 (e : Evidence) :
    review check_f3d71c1a3787_4 e = .met ↔ confirmed check_f3d71c1a3787_4 e :=
  met_iff check_f3d71c1a3787_4 e
example : tests check_f3d71c1a3787_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福建省闽台关系档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916e1f640542ea
原文节选
第四条（节选）　闽台关系档案保护应当遵循保护为主、广泛收集、科学管护、合理利用的原则，
多项原则分项复核
-/
def check_ed8422b99659_4 : Rule :=
  ⟨"闽台关系档案保护应当", "遵循", "保护为主", "广泛收集", ["科学管护", "合理利用"]⟩
theorem rule_ed8422b99659_4 (e : Evidence) :
    review check_ed8422b99659_4 e = .met ↔ confirmed check_ed8422b99659_4 e :=
  met_iff check_ed8422b99659_4 e
example : tests check_ed8422b99659_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文节选
第三条（节选）　防洪工作实行全面规划、统筹兼顾、预防为主、综合治理、局部利益服从全局利益的原则。
多项原则分项复核
-/
def check_f0948cd3f72e_3 : Rule :=
  ⟨"防洪工作", "实行", "全面规划", "统筹兼顾", ["预防为主", "综合治理", "局部利益服从全局利益"]⟩
theorem rule_f0948cd3f72e_3 (e : Evidence) :
    review check_f0948cd3f72e_3 e = .met ↔ confirmed check_f0948cd3f72e_3 e :=
  met_iff check_f0948cd3f72e_3 e
example : tests check_f0948cd3f72e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文节选
第五条（节选）　非物质文化遗产保护、保存应当以社会主义核心价值观为引领，坚持保护为主、抢救第一、合理利用、传承发展的原则，
多项原则分项复核
-/
def check_a7b32e078eb1_5 : Rule :=
  ⟨"非物质文化遗产保护、保存应当以社会主义核心价值观为引领，", "坚持", "保护为主", "抢救第一", ["合理利用", "传承发展"]⟩
theorem rule_a7b32e078eb1_5 (e : Evidence) :
    review check_a7b32e078eb1_5 e = .met ↔ confirmed check_a7b32e078eb1_5 e :=
  met_iff check_a7b32e078eb1_5 e
example : tests check_a7b32e078eb1_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第三条（节选）　风景名胜区实行依法设立、科学规划、统一管理、严格保护、永续利用的原则。
多项原则分项复核
-/
def check_73e408255b19_3 : Rule :=
  ⟨"风景名胜区", "实行", "依法设立", "科学规划", ["统一管理", "严格保护", "永续利用"]⟩
theorem rule_73e408255b19_3 (e : Evidence) :
    review check_73e408255b19_3 e = .met ↔ confirmed check_73e408255b19_3 e :=
  met_iff check_73e408255b19_3 e
example : tests check_73e408255b19_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
