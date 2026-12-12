import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《贵州省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11d43b36022b
原文节选
第十条（节选）　中小企业发展专项资金管理使用应当遵循依法依规、公开透明、统筹安排、重点突出、加强监管、注重绩效的原则，
多项原则分项复核
-/
def check_65b7053ef4fc_10 : Rule :=
  ⟨"中小企业发展专项资金管理使用应当", "遵循", "依法依规", "公开透明", ["统筹安排", "重点突出", "加强监管", "注重绩效"]⟩
theorem rule_65b7053ef4fc_10 (e : Evidence) :
    review check_65b7053ef4fc_10 e = .met ↔ confirmed check_65b7053ef4fc_10 e :=
  met_iff check_65b7053ef4fc_10 e
example : tests check_65b7053ef4fc_10 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第三条（节选）　交通建设工程质量安全监督坚持依法监管、分级负责、质量第一、安全至上的原则，
多项原则分项复核
-/
def check_847767d81c15_3 : Rule :=
  ⟨"交通建设工程质量安全监督", "坚持", "依法监管", "分级负责", ["质量第一", "安全至上"]⟩
theorem rule_847767d81c15_3 (e : Evidence) :
    review check_847767d81c15_3 e = .met ↔ confirmed check_847767d81c15_3 e :=
  met_iff check_847767d81c15_3 e
example : tests check_847767d81c15_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_dfdc5c01499e_3 : Rule :=
  ⟨"优化营商环境应当", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_dfdc5c01499e_3 (e : Evidence) :
    review check_dfdc5c01499e_3 e = .met ↔ confirmed check_dfdc5c01499e_3 e :=
  met_iff check_dfdc5c01499e_3 e
example : tests check_dfdc5c01499e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文节选
第三十一条（节选）　传统村落村民所有的建（构）筑物依法出卖、出租、抵押、入股的，应当遵循自愿、公平、合法原则，
多项原则分项复核
-/
def check_bc7c48a1e45f_31 : Rule :=
  ⟨"传统村落村民所有的建（构）筑物依法出卖、出租、抵押、入股的，应当", "遵循", "自愿", "公平", ["合法"]⟩
theorem rule_bc7c48a1e45f_31 (e : Evidence) :
    review check_bc7c48a1e45f_31 e = .met ↔ confirmed check_bc7c48a1e45f_31 e :=
  met_iff check_bc7c48a1e45f_31 e
example : tests check_bc7c48a1e45f_31 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省体育条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bed27a02b2
原文节选
第二十六条（节选）　体育部门按照公开、公平、择优的原则，
多项原则分项复核
-/
def check_c455b91e5b79_26 : Rule :=
  ⟨"体育部门", "按照", "公开", "公平", ["择优"]⟩
theorem rule_c455b91e5b79_26 (e : Evidence) :
    review check_c455b91e5b79_26 e = .met ↔ confirmed check_c455b91e5b79_26 e :=
  met_iff check_c455b91e5b79_26 e
example : tests check_c455b91e5b79_26 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第三条（节选）　科技成果转化活动应当尊重科技创新和市场规律，注重经济效益、社会效益和生态效益，体现智力劳动价值分配导向，遵循自愿、互利、公平、诚实信用原则，
多项原则分项复核
-/
def check_cbe903034ad2_3 : Rule :=
  ⟨"科技成果转化活动应当尊重科技创新和市场规律，注重经济效益、社会效益和生态效益，体现智力劳动价值分配导向，", "遵循", "自愿", "互利", ["公平", "诚实信用"]⟩
theorem rule_cbe903034ad2_3 (e : Evidence) :
    review check_cbe903034ad2_3 e = .met ↔ confirmed check_cbe903034ad2_3 e :=
  met_iff check_cbe903034ad2_3 e
example : tests check_cbe903034ad2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
原文节选
第三条（节选）　信息化发展遵循统筹规划、资源共享、务实高效、立足创新、安全可靠的原则。
多项原则分项复核
-/
def check_ad01ba2e01b0_3 : Rule :=
  ⟨"信息化发展", "遵循", "统筹规划", "资源共享", ["务实高效", "立足创新", "安全可靠"]⟩
theorem rule_ad01ba2e01b0_3 (e : Evidence) :
    review check_ad01ba2e01b0_3 e = .met ↔ confirmed check_ad01ba2e01b0_3 e :=
  met_iff check_ad01ba2e01b0_3 e
example : tests check_ad01ba2e01b0_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第四条（节选）　辅警管理遵循依法规范、责权明晰、严格监督、合理保障和谁使用、谁管理、谁负责的原则。
多项原则分项复核
-/
def check_0eed7c43ff5b_4 : Rule :=
  ⟨"辅警管理", "遵循", "依法规范", "责权明晰", ["严格监督", "合理保障和谁使用", "谁管理", "谁负责"]⟩
theorem rule_0eed7c43ff5b_4 (e : Evidence) :
    review check_0eed7c43ff5b_4 e = .met ↔ confirmed check_0eed7c43ff5b_4 e :=
  met_iff check_0eed7c43ff5b_4 e
example : tests check_0eed7c43ff5b_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文节选
第二十九条（节选）　市州、县级人民政府应当依据省人民政府制定的动物和动物产品集中无害化处理场所建设规划，按照统筹规划、合理布局的原则，
并列原则分项复核
-/
def check_77cfc6987009_29 : Rule :=
  ⟨"市州、县级人民政府应当依据省人民政府制定的动物和动物产品集中无害化处理场所建设规划，", "按照", "统筹规划", "合理布局", []⟩
theorem rule_77cfc6987009_29 (e : Evidence) :
    review check_77cfc6987009_29 e = .met ↔ confirmed check_77cfc6987009_29 e :=
  met_iff check_77cfc6987009_29 e
example : tests check_77cfc6987009_29 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ac334135c1b
原文节选
第三条（节选）　反不正当竞争工作坚持中国共产党的领导，坚持政府监管、行业自律、社会共治、惩防并举的原则。
多项原则分项复核
-/
def check_023d3308a771_3 : Rule :=
  ⟨"反不正当竞争工作坚持中国共产党的领导，", "坚持", "政府监管", "行业自律", ["社会共治", "惩防并举"]⟩
theorem rule_023d3308a771_3 (e : Evidence) :
    review check_023d3308a771_3 e = .met ↔ confirmed check_023d3308a771_3 e :=
  met_iff check_023d3308a771_3 e
example : tests check_023d3308a771_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d019a7055b
原文节选
第四条（节选）　古茶树的保护管理和开发利用，坚持保护优先、科学管理、有序开发、可持续利用的原则，
多项原则分项复核
-/
def check_6ef9cc845d8f_4 : Rule :=
  ⟨"古茶树的保护管理和开发利用，", "坚持", "保护优先", "科学管理", ["有序开发", "可持续利用"]⟩
theorem rule_6ef9cc845d8f_4 (e : Evidence) :
    review check_6ef9cc845d8f_4 e = .met ↔ confirmed check_6ef9cc845d8f_4 e :=
  met_iff check_6ef9cc845d8f_4 e
example : tests check_6ef9cc845d8f_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第四条（节选）　司法鉴定遵循科学、客观、公正、合法的原则，
多项原则分项复核
-/
def check_7c4598d5db53_4 : Rule :=
  ⟨"司法鉴定", "遵循", "科学", "客观", ["公正", "合法"]⟩
theorem rule_7c4598d5db53_4 (e : Evidence) :
    review check_7c4598d5db53_4 e = .met ↔ confirmed check_7c4598d5db53_4 e :=
  met_iff check_7c4598d5db53_4 e
example : tests check_7c4598d5db53_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第三十二条（节选）　常务委员会按照精干、效能的原则，
并列原则分项复核
-/
def check_dd21c7ed0347_32 : Rule :=
  ⟨"常务委员会", "按照", "精干", "效能", []⟩
theorem rule_dd21c7ed0347_32 (e : Evidence) :
    review check_dd21c7ed0347_32 e = .met ↔ confirmed check_dd21c7ed0347_32 e :=
  met_iff check_dd21c7ed0347_32 e
example : tests check_dd21c7ed0347_32 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301699e463e6e6964
原文节选
第四条（节选）　国有林场的建设和管理坚持生态为本、保护优先、科学管理、合理利用、持续发展的原则。
多项原则分项复核
-/
def check_d2f6205bd09d_4 : Rule :=
  ⟨"国有林场的建设和管理", "坚持", "生态为本", "保护优先", ["科学管理", "合理利用", "持续发展"]⟩
theorem rule_d2f6205bd09d_4 (e : Evidence) :
    review check_d2f6205bd09d_4 e = .met ↔ confirmed check_d2f6205bd09d_4 e :=
  met_iff check_d2f6205bd09d_4 e
example : tests check_d2f6205bd09d_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eff7b7191d47
原文节选
第三条（节选）　地方志工作坚持中国共产党的领导，弘扬社会主义核心价值观，铸牢中华民族共同体意识，坚持依法治志、存真求实、确保质量、修志为用的原则，
多项原则分项复核
-/
def check_351b49f9a7e9_3 : Rule :=
  ⟨"地方志工作坚持中国共产党的领导，弘扬社会主义核心价值观，铸牢中华民族共同体意识，", "坚持", "依法治志", "存真求实", ["确保质量", "修志为用"]⟩
theorem rule_351b49f9a7e9_3 (e : Evidence) :
    review check_351b49f9a7e9_3 e = .met ↔ confirmed check_351b49f9a7e9_3 e :=
  met_iff check_351b49f9a7e9_3 e
example : tests check_351b49f9a7e9_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省夜郎湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aeda6ff15b5
原文节选
第四条（节选）　夜郎湖水资源的保护和开发利用，应当遵循统一规划、加强保护、综合利用、科学开发的原则，
多项原则分项复核
-/
def check_af61c35e1ea6_4 : Rule :=
  ⟨"夜郎湖水资源的保护和开发利用，应当", "遵循", "统一规划", "加强保护", ["综合利用", "科学开发"]⟩
theorem rule_af61c35e1ea6_4 (e : Evidence) :
    review check_af61c35e1ea6_4 e = .met ↔ confirmed check_af61c35e1ea6_4 e :=
  met_iff check_af61c35e1ea6_4 e
example : tests check_af61c35e1ea6_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第十七条（节选）　扶贫对象精准识别和脱贫认定实行严格责任制，按照谁调查谁复核、谁审核谁负责的原则，
并列原则分项复核
-/
def check_fbfe4831ebdb_17 : Rule :=
  ⟨"扶贫对象精准识别和脱贫认定实行严格责任制，", "按照", "谁调查谁复核", "谁审核谁负责", []⟩
theorem rule_fbfe4831ebdb_17 (e : Evidence) :
    review check_fbfe4831ebdb_17 e = .met ↔ confirmed check_fbfe4831ebdb_17 e :=
  met_iff check_fbfe4831ebdb_17 e
example : tests check_fbfe4831ebdb_17 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第三条（节选）　安全生产工作坚持党政同责、一岗双责、齐抓共管、失职追责的原则。
多项原则分项复核
-/
def check_440172a91365_3 : Rule :=
  ⟨"安全生产工作", "坚持", "党政同责", "一岗双责", ["齐抓共管", "失职追责"]⟩
theorem rule_440172a91365_3 (e : Evidence) :
    review check_440172a91365_3 e = .met ↔ confirmed check_440172a91365_3 e :=
  met_iff check_440172a91365_3 e
example : tests check_440172a91365_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第三条（节选）　宗教事务管理坚持保护合法、制止非法、遏制极端、抵御渗透、打击犯罪的原则。
多项原则分项复核
-/
def check_5ca8e990f689_3 : Rule :=
  ⟨"宗教事务管理", "坚持", "保护合法", "制止非法", ["遏制极端", "抵御渗透", "打击犯罪"]⟩
theorem rule_5ca8e990f689_3 (e : Evidence) :
    review check_5ca8e990f689_3 e = .met ↔ confirmed check_5ca8e990f689_3 e :=
  met_iff check_5ca8e990f689_3 e
example : tests check_5ca8e990f689_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc68530cb8
原文节选
第二十六条（节选）　县级以上人民政府按照平等自愿、市场主导、优势互补、互利互惠的原则，
多项原则分项复核
-/
def check_4517c8e3a9c4_26 : Rule :=
  ⟨"县级以上人民政府", "按照", "平等自愿", "市场主导", ["优势互补", "互利互惠"]⟩
theorem rule_4517c8e3a9c4_26 (e : Evidence) :
    review check_4517c8e3a9c4_26 e = .met ↔ confirmed check_4517c8e3a9c4_26 e :=
  met_iff check_4517c8e3a9c4_26 e
example : tests check_4517c8e3a9c4_26 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文节选
第十一条（节选）　县级以上人民政府有关部门按照精简、效能的原则，
并列原则分项复核
-/
def check_0a3fa4418af9_11 : Rule :=
  ⟨"县级以上人民政府有关部门", "按照", "精简", "效能", []⟩
theorem rule_0a3fa4418af9_11 (e : Evidence) :
    review check_0a3fa4418af9_11 e = .met ↔ confirmed check_0a3fa4418af9_11 e :=
  met_iff check_0a3fa4418af9_11 e
example : tests check_0a3fa4418af9_11 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文节选
第四条（节选）　政府数据共享开放应当具有合法目的和用途，遵循正当、必要、适度的原则，
多项原则分项复核
-/
def check_edf5d9e01731_4 : Rule :=
  ⟨"政府数据共享开放应当具有合法目的和用途，", "遵循", "正当", "必要", ["适度"]⟩
theorem rule_edf5d9e01731_4 (e : Evidence) :
    review check_edf5d9e01731_4 e = .met ↔ confirmed check_edf5d9e01731_4 e :=
  met_iff check_edf5d9e01731_4 e
example : tests check_edf5d9e01731_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第四条（节选）　档案工作实行统一领导、分级管理的原则，
并列原则分项复核
-/
def check_97a7792f7b11_4 : Rule :=
  ⟨"档案工作", "实行", "统一领导", "分级管理", []⟩
theorem rule_97a7792f7b11_4 (e : Evidence) :
    review check_97a7792f7b11_4 e = .met ↔ confirmed check_97a7792f7b11_4 e :=
  met_iff check_97a7792f7b11_4 e
example : tests check_97a7792f7b11_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文节选
第三条（节选）　河道管理坚持生态优先、绿色发展、强化规划、注重保护、合理利用的原则，
多项原则分项复核
-/
def check_e26f067e61cc_3 : Rule :=
  ⟨"河道管理", "坚持", "生态优先", "绿色发展", ["强化规划", "注重保护", "合理利用"]⟩
theorem rule_e26f067e61cc_3 (e : Evidence) :
    review check_e26f067e61cc_3 e = .met ↔ confirmed check_e26f067e61cc_3 e :=
  met_iff check_e26f067e61cc_3 e
example : tests check_e26f067e61cc_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第三条（节选）　消费者权益保护工作坚持中国共产党的领导，坚持以人民为中心，遵循合法、公平、高效的原则。
多项原则分项复核
-/
def check_e89378e5bdcf_3 : Rule :=
  ⟨"消费者权益保护工作坚持中国共产党的领导，坚持以人民为中心，", "遵循", "合法", "公平", ["高效"]⟩
theorem rule_e89378e5bdcf_3 (e : Evidence) :
    review check_e89378e5bdcf_3 e = .met ↔ confirmed check_e89378e5bdcf_3 e :=
  met_iff check_e89378e5bdcf_3 e
example : tests check_e89378e5bdcf_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第三条（节选）　电梯管理坚持安全第一、为民服务、依法监管、多元共治的原则，
多项原则分项复核
-/
def check_66b9ba44518c_3 : Rule :=
  ⟨"电梯管理", "坚持", "安全第一", "为民服务", ["依法监管", "多元共治"]⟩
theorem rule_66b9ba44518c_3 (e : Evidence) :
    review check_66b9ba44518c_3 e = .met ↔ confirmed check_66b9ba44518c_3 e :=
  met_iff check_66b9ba44518c_3 e
example : tests check_66b9ba44518c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f849e498235c
原文节选
第三条（节选）　管道保护工作坚持安全第一、预防为主、综合治理的原则，
多项原则分项复核
-/
def check_6e85c9b5517a_3 : Rule :=
  ⟨"管道保护工作", "坚持", "安全第一", "预防为主", ["综合治理"]⟩
theorem rule_6e85c9b5517a_3 (e : Evidence) :
    review check_6e85c9b5517a_3 e = .met ↔ confirmed check_6e85c9b5517a_3 e :=
  met_iff check_6e85c9b5517a_3 e
example : tests check_6e85c9b5517a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第三条（节选）　矿产资源开发利用和保护工作应当坚持中国共产党的领导，贯彻总体国家安全观，统筹发展和安全，统筹国内国际，坚持开发利用与保护并重，遵循保障安全、节约集约、科技支撑、绿色发展的原则。
多项原则分项复核
-/
def check_7d8b127ab40a_3 : Rule :=
  ⟨"矿产资源开发利用和保护工作应当坚持中国共产党的领导，贯彻总体国家安全观，统筹发展和安全，统筹国内国际，坚持开发利用与保护并重，", "遵循", "保障安全", "节约集约", ["科技支撑", "绿色发展"]⟩
theorem rule_7d8b127ab40a_3 (e : Evidence) :
    review check_7d8b127ab40a_3 e = .met ↔ confirmed check_7d8b127ab40a_3 e :=
  met_iff check_7d8b127ab40a_3 e
example : tests check_7d8b127ab40a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第十七条（节选）　市场信用信息提供单位可以依法记录自身业务活动中产生的市场信用信息，或者根据管理和服务需要，按照合法、客观、必要和自愿的原则，
多项原则分项复核
-/
def check_12718b360098_17 : Rule :=
  ⟨"市场信用信息提供单位可以依法记录自身业务活动中产生的市场信用信息，或者根据管理和服务需要，", "按照", "合法", "客观", ["必要和自愿"]⟩
theorem rule_12718b360098_17 (e : Evidence) :
    review check_12718b360098_17 e = .met ↔ confirmed check_12718b360098_17 e :=
  met_iff check_12718b360098_17 e
example : tests check_12718b360098_17 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862e94d38d1e97
原文节选
第三条（节选）　科协倡导尊重劳动、尊重知识、尊重人才、尊重创造的风尚，弘扬科学家精神，坚持独立自主、民主办会的原则，
并列原则分项复核
-/
def check_bd5939e331e1_3 : Rule :=
  ⟨"科协倡导尊重劳动、尊重知识、尊重人才、尊重创造的风尚，弘扬科学家精神，", "坚持", "独立自主", "民主办会", []⟩
theorem rule_bd5939e331e1_3 (e : Evidence) :
    review check_bd5939e331e1_3 e = .met ↔ confirmed check_bd5939e331e1_3 e :=
  met_iff check_bd5939e331e1_3 e
example : tests check_bd5939e331e1_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第四条（节选）　红色资源的保护传承利用，坚持中国共产党的领导，坚持尊重史实、科学认定、依法保护、赓续传承、合理利用的原则，
多项原则分项复核
-/
def check_de3c6091d0b1_4 : Rule :=
  ⟨"红色资源的保护传承利用，坚持中国共产党的领导，", "坚持", "尊重史实", "科学认定", ["依法保护", "赓续传承", "合理利用"]⟩
theorem rule_de3c6091d0b1_4 (e : Evidence) :
    review check_de3c6091d0b1_4 e = .met ↔ confirmed check_de3c6091d0b1_4 e :=
  met_iff check_de3c6091d0b1_4 e
example : tests check_de3c6091d0b1_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32909a719eb
原文节选
第三条（节选）　节约用水坚持节水优先、统一规划、总量控制、合理配置、高效利用的原则，
多项原则分项复核
-/
def check_ee156d4894e9_3 : Rule :=
  ⟨"节约用水", "坚持", "节水优先", "统一规划", ["总量控制", "合理配置", "高效利用"]⟩
theorem rule_ee156d4894e9_3 (e : Evidence) :
    review check_ee156d4894e9_3 e = .met ↔ confirmed check_ee156d4894e9_3 e :=
  met_iff check_ee156d4894e9_3 e
example : tests check_ee156d4894e9_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第三条（节选）　赤水河流域经济社会发展，应当坚持生态优先、绿色发展，共抓大保护、不搞大开发，赤水河流域保护坚持统筹协调、科学规划、政府主导、多元共治、系统治理、损害担责的原则。
多项原则分项复核
-/
def check_346715be7abf_3 : Rule :=
  ⟨"赤水河流域经济社会发展，应当坚持生态优先、绿色发展，共抓大保护、不搞大开发，赤水河流域保护", "坚持", "统筹协调", "科学规划", ["政府主导", "多元共治", "系统治理", "损害担责"]⟩
theorem rule_346715be7abf_3 (e : Evidence) :
    review check_346715be7abf_3 e = .met ↔ confirmed check_346715be7abf_3 e :=
  met_iff check_346715be7abf_3 e
example : tests check_346715be7abf_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第四十八条（节选）　赤水河流域水资源开发实行最严格的水资源管理制度，遵循节水优先、以水定需、量水而行的原则，
多项原则分项复核
-/
def check_346715be7abf_48 : Rule :=
  ⟨"赤水河流域水资源开发实行最严格的水资源管理制度，", "遵循", "节水优先", "以水定需", ["量水而行"]⟩
theorem rule_346715be7abf_48 (e : Evidence) :
    review check_346715be7abf_48 e = .met ↔ confirmed check_346715be7abf_48 e :=
  met_iff check_346715be7abf_48 e
example : tests check_346715be7abf_48 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文节选
第四条（节选）　加强对重要生态系统保护和修复，对野生动物实行保护优先、规范利用、严格监管、社会共治的原则，
多项原则分项复核
-/
def check_e5c89c2fbe26_4 : Rule :=
  ⟨"加强对重要生态系统保护和修复，对野生动物", "实行", "保护优先", "规范利用", ["严格监管", "社会共治"]⟩
theorem rule_e5c89c2fbe26_4 (e : Evidence) :
    review check_e5c89c2fbe26_4 e = .met ↔ confirmed check_e5c89c2fbe26_4 e :=
  met_iff check_e5c89c2fbe26_4 e
example : tests check_e5c89c2fbe26_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf8414875427
原文节选
第三条（节选）　防震减灾工作，实行预防为主、防御与救助相结合的方针，遵循突出重点、全面防御的原则。
并列原则分项复核
-/
def check_b1002372d816_3 : Rule :=
  ⟨"防震减灾工作，实行预防为主、防御与救助相结合的方针，", "遵循", "突出重点", "全面防御", []⟩
theorem rule_b1002372d816_3 (e : Evidence) :
    review check_b1002372d816_3 e = .met ↔ confirmed check_b1002372d816_3 e :=
  met_iff check_b1002372d816_3 e
example : tests check_b1002372d816_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第三条（节选）　高速公路管理遵循安全高效、畅通便民、集中统一的原则。
多项原则分项复核
-/
def check_286b61528f3a_3 : Rule :=
  ⟨"高速公路管理", "遵循", "安全高效", "畅通便民", ["集中统一"]⟩
theorem rule_286b61528f3a_3 (e : Evidence) :
    review check_286b61528f3a_3 e = .met ↔ confirmed check_286b61528f3a_3 e :=
  met_iff check_286b61528f3a_3 e
example : tests check_286b61528f3a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
