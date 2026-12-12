import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《内蒙古自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9df1a4b7ce2
原文节选
第十一条（节选）　专项资金管理使用坚持规范、公开、透明的原则，
多项原则分项复核
-/
def check_f5d37619ae8b_11 : Rule :=
  ⟨"专项资金管理使用", "坚持", "规范", "公开", ["透明"]⟩
theorem rule_f5d37619ae8b_11 (e : Evidence) :
    review check_f5d37619ae8b_11 e = .met ↔ confirmed check_f5d37619ae8b_11 e :=
  met_iff check_f5d37619ae8b_11 e
example : tests check_f5d37619ae8b_11 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
原文节选
第十一条（节选）　人才培养与开发应当突出经济社会发展需求导向，坚持德才兼备、以德为先的原则，
并列原则分项复核
-/
def check_1ae0a7d47f2d_11 : Rule :=
  ⟨"人才培养与开发应当突出经济社会发展需求导向，", "坚持", "德才兼备", "以德为先", []⟩
theorem rule_1ae0a7d47f2d_11 (e : Evidence) :
    review check_1ae0a7d47f2d_11 e = .met ↔ confirmed check_1ae0a7d47f2d_11 e :=
  met_iff check_1ae0a7d47f2d_11 e
example : tests check_1ae0a7d47f2d_11 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad94578a1d80
原文节选
第三条（节选）　企业民主管理工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，遵循有利于保障职工合法权益、有利于提升企业科学管理水平的原则。
并列原则分项复核
-/
def check_29dc5e47fe27_3 : Rule :=
  ⟨"企业民主管理工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，", "遵循", "有利于保障职工合法权益", "有利于提升企业科学管理水平", []⟩
theorem rule_29dc5e47fe27_3 (e : Evidence) :
    review check_29dc5e47fe27_3 e = .met ↔ confirmed check_29dc5e47fe27_3 e :=
  met_iff check_29dc5e47fe27_3 e
example : tests check_29dc5e47fe27_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
原文节选
第三条（节选）　集体合同工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循合法、平等合作、协商一致的原则。
多项原则分项复核
-/
def check_71cb23cbecdd_3 : Rule :=
  ⟨"集体合同工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，", "遵循", "合法", "平等合作", ["协商一致"]⟩
theorem rule_71cb23cbecdd_3 (e : Evidence) :
    review check_71cb23cbecdd_3 e = .met ↔ confirmed check_71cb23cbecdd_3 e :=
  met_iff check_71cb23cbecdd_3 e
example : tests check_71cb23cbecdd_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22c33d901293
原文节选
第四条（节选）　对体育市场的管理应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循放开搞活、培育扶持、正确引导、规范服务的原则。
多项原则分项复核
-/
def check_89fee36667d9_4 : Rule :=
  ⟨"对体育市场的管理应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，", "遵循", "放开搞活", "培育扶持", ["正确引导", "规范服务"]⟩
theorem rule_89fee36667d9_4 (e : Evidence) :
    review check_89fee36667d9_4 e = .met ↔ confirmed check_89fee36667d9_4 e :=
  met_iff check_89fee36667d9_4 e
example : tests check_89fee36667d9_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284
原文节选
第三条（节选）　科技成果转化活动应当尊重科技创新规律和市场规律，体现知识价值分配导向，遵循自愿、互利、公平、诚实信用原则，
多项原则分项复核
-/
def check_f430d07044b0_3 : Rule :=
  ⟨"科技成果转化活动应当尊重科技创新规律和市场规律，体现知识价值分配导向，", "遵循", "自愿", "互利", ["公平", "诚实信用"]⟩
theorem rule_f430d07044b0_3 (e : Evidence) :
    review check_f430d07044b0_3 e = .met ↔ confirmed check_f430d07044b0_3 e :=
  met_iff check_f430d07044b0_3 e
example : tests check_f430d07044b0_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第三条（节选）　保障农民工工资支付工作，应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持市场主体负责、政府依法监管、社会协同监督的原则。
多项原则分项复核
-/
def check_fc13c1e6f29c_3 : Rule :=
  ⟨"保障农民工工资支付工作，应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，", "坚持", "市场主体负责", "政府依法监管", ["社会协同监督"]⟩
theorem rule_fc13c1e6f29c_3 (e : Evidence) :
    review check_fc13c1e6f29c_3 e = .met ↔ confirmed check_fc13c1e6f29c_3 e :=
  met_iff check_fc13c1e6f29c_3 e
example : tests check_fc13c1e6f29c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区公司职工董事职工监事条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d6a13230ddc
原文节选
第四条（节选）　公司职工董事、职工监事制度的建立和完善工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持维护职工合法权益、促进企业持续健康发展的原则。
并列原则分项复核
-/
def check_71d722be9832_4 : Rule :=
  ⟨"公司职工董事、职工监事制度的建立和完善工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，", "坚持", "维护职工合法权益", "促进企业持续健康发展", []⟩
theorem rule_71d722be9832_4 (e : Evidence) :
    review check_71d722be9832_4 e = .met ↔ confirmed check_71d722be9832_4 e :=
  met_iff check_71d722be9832_4 e
example : tests check_71d722be9832_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文节选
第四条（节选）　辅警管理工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循规范管理、权责明晰、严格监督、合理保障的原则。
多项原则分项复核
-/
def check_44d81e1be872_4 : Rule :=
  ⟨"辅警管理工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，", "遵循", "规范管理", "权责明晰", ["严格监督", "合理保障"]⟩
theorem rule_44d81e1be872_4 (e : Evidence) :
    review check_44d81e1be872_4 e = .met ↔ confirmed check_44d81e1be872_4 e :=
  met_iff check_44d81e1be872_4 e
example : tests check_44d81e1be872_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文节选
第三条（节选）　公路工程质量监督工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循科学、客观、公开、公平、公正的原则。
多项原则分项复核
-/
def check_a1c634755d37_3 : Rule :=
  ⟨"公路工程质量监督工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，", "遵循", "科学", "客观", ["公开", "公平", "公正"]⟩
theorem rule_a1c634755d37_3 (e : Evidence) :
    review check_a1c634755d37_3 e = .met ↔ confirmed check_a1c634755d37_3 e :=
  met_iff check_a1c634755d37_3 e
example : tests check_a1c634755d37_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第四十七条（节选）　农村牧区公路运营应当坚持城乡统筹、以城带乡、城乡一体、客货并举、运邮结合的原则，
多项原则分项复核
-/
def check_96b796410faf_47 : Rule :=
  ⟨"农村牧区公路运营应当", "坚持", "城乡统筹", "以城带乡", ["城乡一体", "客货并举", "运邮结合"]⟩
theorem rule_96b796410faf_47 (e : Evidence) :
    review check_96b796410faf_47 e = .met ↔ confirmed check_96b796410faf_47 e :=
  met_iff check_96b796410faf_47 e
example : tests check_96b796410faf_47 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区农村牧区饮用水供水条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f158c077119
原文节选
第五条（节选）　农村牧区饮用水供水事业坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持公益属性，坚持政府主导、安全卫生、节约用水和统筹兼顾的原则。
多项原则分项复核
-/
def check_0448ab8b6778_5 : Rule :=
  ⟨"农村牧区饮用水供水事业坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持公益属性，", "坚持", "政府主导", "安全卫生", ["节约用水和统筹兼顾"]⟩
theorem rule_0448ab8b6778_5 (e : Evidence) :
    review check_0448ab8b6778_5 e = .met ↔ confirmed check_0448ab8b6778_5 e :=
  met_iff check_0448ab8b6778_5 e
example : tests check_0448ab8b6778_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区出生缺陷防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f1a664027ec
原文节选
第三条（节选）　出生缺陷防治工作应当坚持中国共产党的领导，以人民健康为中心，遵循预防为主、防治结合的原则，
并列原则分项复核
-/
def check_196bc935b676_3 : Rule :=
  ⟨"出生缺陷防治工作应当坚持中国共产党的领导，以人民健康为中心，", "遵循", "预防为主", "防治结合", []⟩
theorem rule_196bc935b676_3 (e : Evidence) :
    review check_196bc935b676_3 e = .met ↔ confirmed check_196bc935b676_3 e :=
  met_iff check_196bc935b676_3 e
example : tests check_196bc935b676_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第三条（节选）　司法鉴定工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循独立、客观、科学、公正的原则，
多项原则分项复核
-/
def check_0db48b5bed72_3 : Rule :=
  ⟨"司法鉴定工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，", "遵循", "独立", "客观", ["科学", "公正"]⟩
theorem rule_0db48b5bed72_3 (e : Evidence) :
    review check_0db48b5bed72_3 e = .met ↔ confirmed check_0db48b5bed72_3 e :=
  met_iff check_0db48b5bed72_3 e
example : tests check_0db48b5bed72_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第二条（节选）　自治区各级人民代表大会代表选举工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持充分发扬民主、严格依法办事的原则。
并列原则分项复核
-/
def check_7af522fa468a_2 : Rule :=
  ⟨"自治区各级人民代表大会代表选举工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，", "坚持", "充分发扬民主", "严格依法办事", []⟩
theorem rule_7af522fa468a_2 (e : Evidence) :
    review check_7af522fa468a_2 e = .met ↔ confirmed check_7af522fa468a_2 e :=
  met_iff check_7af522fa468a_2 e
example : tests check_7af522fa468a_2 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文节选
第四条（节选）　噪声污染防治坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，坚持统筹规划、源头防控、分类管理、社会共治、损害担责的原则。
多项原则分项复核
-/
def check_66d365ca3cf3_4 : Rule :=
  ⟨"噪声污染防治坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，", "坚持", "统筹规划", "源头防控", ["分类管理", "社会共治", "损害担责"]⟩
theorem rule_66d365ca3cf3_4 (e : Evidence) :
    review check_66d365ca3cf3_4 e = .met ↔ confirmed check_66d365ca3cf3_4 e :=
  met_iff check_66d365ca3cf3_4 e
example : tests check_66d365ca3cf3_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第三条（节选）　固体废物污染防治坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，坚持减量化、资源化和无害化的原则，
并列原则分项复核
-/
def check_36263f3e8730_3 : Rule :=
  ⟨"固体废物污染防治坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，", "坚持", "减量化", "资源化和无害化", []⟩
theorem rule_36263f3e8730_3 (e : Evidence) :
    review check_36263f3e8730_3 e = .met ↔ confirmed check_36263f3e8730_3 e :=
  met_iff check_36263f3e8730_3 e
example : tests check_36263f3e8730_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区地下水保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21046772b33aa
原文节选
第三条（节选）　地下水保护和管理坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持以水定城、以水定地、以水定人、以水定产，遵循统筹规划、节水优先、高效利用、系统治理的原则。
多项原则分项复核
-/
def check_68fb8c479f28_3 : Rule :=
  ⟨"地下水保护和管理坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持以水定城、以水定地、以水定人、以水定产，", "遵循", "统筹规划", "节水优先", ["高效利用", "系统治理"]⟩
theorem rule_68fb8c479f28_3 (e : Evidence) :
    review check_68fb8c479f28_3 e = .met ↔ confirmed check_68fb8c479f28_3 e :=
  met_iff check_68fb8c479f28_3 e
example : tests check_68fb8c479f28_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文节选
第三十五条（节选）　旗县级人民政府按照交通便利、便于作业的原则，
并列原则分项复核
-/
def check_e14b1fca1121_35 : Rule :=
  ⟨"旗县级人民政府", "按照", "交通便利", "便于作业", []⟩
theorem rule_e14b1fca1121_35 (e : Evidence) :
    review check_e14b1fca1121_35 e = .met ↔ confirmed check_e14b1fca1121_35 e :=
  met_iff check_e14b1fca1121_35 e
example : tests check_e14b1fca1121_35 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第四条（节选）　宗教事务管理坚持保护合法、制止非法、遏制极端、抵御渗透、打击犯罪的原则。
多项原则分项复核
-/
def check_2e018201071f_4 : Rule :=
  ⟨"宗教事务管理", "坚持", "保护合法", "制止非法", ["遏制极端", "抵御渗透", "打击犯罪"]⟩
theorem rule_2e018201071f_4 (e : Evidence) :
    review check_2e018201071f_4 e = .met ↔ confirmed check_2e018201071f_4 e :=
  met_iff check_2e018201071f_4 e
example : tests check_2e018201071f_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad894f881cb5
原文节选
第三条（节选）　全面实施乡村振兴战略坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，贯彻创新、协调、绿色、开放、共享的新发展理念，走中国特色社会主义乡村振兴道路，促进共同富裕，遵循农牧业农村牧区优先发展、农牧民主体地位、人与自然和谐共生、改革创新和因地制宜、规划先行、循序渐进原则，
多项原则分项复核
-/
def check_fdeaff023468_3 : Rule :=
  ⟨"全面实施乡村振兴战略坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，贯彻创新、协调、绿色、开放、共享的新发展理念，走中国特色社会主义乡村振兴道路，促进共同富裕，", "遵循", "农牧业农村牧区优先发展", "农牧民主体地位", ["人与自然和谐共生", "改革创新和因地制宜", "规划先行", "循序渐进"]⟩
theorem rule_fdeaff023468_3 (e : Evidence) :
    review check_fdeaff023468_3 e = .met ↔ confirmed check_fdeaff023468_3 e :=
  met_iff check_fdeaff023468_3 e
example : tests check_fdeaff023468_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第三十九条（节选）　征收土地涉及农村牧区农牧民住宅的，应当按照先补偿后搬迁、居住条件有所改善的原则，
并列原则分项复核
-/
def check_6e04ed47fe64_39 : Rule :=
  ⟨"征收土地涉及农村牧区农牧民住宅的，应当", "按照", "先补偿后搬迁", "居住条件有所改善", []⟩
theorem rule_6e04ed47fe64_39 (e : Evidence) :
    review check_6e04ed47fe64_39 e = .met ↔ confirmed check_6e04ed47fe64_39 e :=
  met_iff check_6e04ed47fe64_39 e
example : tests check_6e04ed47fe64_39 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第三条（节选）　森林资源的保护、培育、利用工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，践行绿水青山就是金山银山理念，尊重自然、顺应自然、保护自然，遵循生态优先、保护优先、保育结合、可持续发展的原则。
多项原则分项复核
-/
def check_b5fc6387a56f_3 : Rule :=
  ⟨"森林资源的保护、培育、利用工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，践行绿水青山就是金山银山理念，尊重自然、顺应自然、保护自然，", "遵循", "生态优先", "保护优先", ["保育结合", "可持续发展"]⟩
theorem rule_b5fc6387a56f_3 (e : Evidence) :
    review check_b5fc6387a56f_3 e = .met ↔ confirmed check_b5fc6387a56f_3 e :=
  met_iff check_b5fc6387a56f_3 e
example : tests check_b5fc6387a56f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869
原文节选
第三条（节选）　节能工作应当实施节约与开发并举，把节约放在首位的能源发展战略，坚持政府引导、市场调节、科技推动、社会参与和依法管理的原则。
多项原则分项复核
-/
def check_bba3928a378a_3 : Rule :=
  ⟨"节能工作应当实施节约与开发并举，把节约放在首位的能源发展战略，", "坚持", "政府引导", "市场调节", ["科技推动", "社会参与和依法管理"]⟩
theorem rule_bba3928a378a_3 (e : Evidence) :
    review check_bba3928a378a_3 e = .met ↔ confirmed check_bba3928a378a_3 e :=
  met_iff check_bba3928a378a_3 e
example : tests check_bba3928a378a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国行政复议法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909123cdf572f4
原文节选
第三条（节选）　行政复议机关履行行政复议职责，应当遵循合法、公正、公开、高效、便民、为民的原则，
多项原则分项复核
-/
def check_87f5d04844de_3 : Rule :=
  ⟨"行政复议机关履行行政复议职责，应当", "遵循", "合法", "公正", ["公开", "高效", "便民", "为民"]⟩
theorem rule_87f5d04844de_3 (e : Evidence) :
    review check_87f5d04844de_3 e = .met ↔ confirmed check_87f5d04844de_3 e :=
  met_iff check_87f5d04844de_3 e
example : tests check_87f5d04844de_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4c254fea065a
原文节选
第三条（节选）　工会劳动法律监督工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循依靠职工、预防为主、公正公开、协商协作的原则，
多项原则分项复核
-/
def check_2def0354ec73_3 : Rule :=
  ⟨"工会劳动法律监督工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，", "遵循", "依靠职工", "预防为主", ["公正公开", "协商协作"]⟩
theorem rule_2def0354ec73_3 (e : Evidence) :
    review check_2def0354ec73_3 e = .met ↔ confirmed check_2def0354ec73_3 e :=
  met_iff check_2def0354ec73_3 e
example : tests check_2def0354ec73_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第三条（节选）　建设国家向北开放重要桥头堡，应当以习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导，牢牢把握党中央对内蒙古的战略定位，完整、准确、全面贯彻新发展理念，遵循统筹谋划、制度引领、优势培育、内外联动、协同发展的原则，
多项原则分项复核
-/
def check_2f8fc2b24433_3 : Rule :=
  ⟨"建设国家向北开放重要桥头堡，应当以习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导，牢牢把握党中央对内蒙古的战略定位，完整、准确、全面贯彻新发展理念，", "遵循", "统筹谋划", "制度引领", ["优势培育", "内外联动", "协同发展"]⟩
theorem rule_2f8fc2b24433_3 (e : Evidence) :
    review check_2f8fc2b24433_3 e = .met ↔ confirmed check_2f8fc2b24433_3 e :=
  met_iff check_2f8fc2b24433_3 e
example : tests check_2f8fc2b24433_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区引绰济辽工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1957aee30cb
原文节选
第三条（节选）　引绰济辽工程管理和保护工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循统筹兼顾、依法管理、规范运行、保障安全的原则，
多项原则分项复核
-/
def check_41255d3280e0_3 : Rule :=
  ⟨"引绰济辽工程管理和保护工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，", "遵循", "统筹兼顾", "依法管理", ["规范运行", "保障安全"]⟩
theorem rule_41255d3280e0_3 (e : Evidence) :
    review check_41255d3280e0_3 e = .met ↔ confirmed check_41255d3280e0_3 e :=
  met_iff check_41255d3280e0_3 e
example : tests check_41255d3280e0_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fd55ff1d72f8
原文节选
第三条（节选）　机关运行保障工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循依法保障、规范运行、安全有序、务实高效、服务为本、公开透明的原则，
多项原则分项复核
-/
def check_aee5d3896f66_3 : Rule :=
  ⟨"机关运行保障工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，", "遵循", "依法保障", "规范运行", ["安全有序", "务实高效", "服务为本", "公开透明"]⟩
theorem rule_aee5d3896f66_3 (e : Evidence) :
    review check_aee5d3896f66_3 e = .met ↔ confirmed check_aee5d3896f66_3 e :=
  met_iff check_aee5d3896f66_3 e
example : tests check_aee5d3896f66_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第四条（节选）　档案工作实行统一领导、分级管理的原则，
并列原则分项复核
-/
def check_83290b3f8b79_4 : Rule :=
  ⟨"档案工作", "实行", "统一领导", "分级管理", []⟩
theorem rule_83290b3f8b79_4 (e : Evidence) :
    review check_83290b3f8b79_4 e = .met ↔ confirmed check_83290b3f8b79_4 e :=
  met_iff check_83290b3f8b79_4 e
example : tests check_83290b3f8b79_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第三条（节选）　促进民营经济发展工作坚持中国共产党的领导，以人民为中心，以铸牢中华民族共同体意识为主线，遵循平等对待、公平竞争、同等保护、共同发展的原则，
多项原则分项复核
-/
def check_0905180b55ea_3 : Rule :=
  ⟨"促进民营经济发展工作坚持中国共产党的领导，以人民为中心，以铸牢中华民族共同体意识为主线，", "遵循", "平等对待", "公平竞争", ["同等保护", "共同发展"]⟩
theorem rule_0905180b55ea_3 (e : Evidence) :
    review check_0905180b55ea_3 e = .met ↔ confirmed check_0905180b55ea_3 e :=
  met_iff check_0905180b55ea_3 e
example : tests check_0905180b55ea_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22bd989f0eb7
原文节选
第三条（节选）　气象事业是社会基础性公益事业，气象工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，将公益性服务放在首位，按照统一规划、合理布局、配套建设、协调发展的原则，
多项原则分项复核
-/
def check_eb56db333575_3 : Rule :=
  ⟨"气象事业是社会基础性公益事业，气象工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，将公益性服务放在首位，", "按照", "统一规划", "合理布局", ["配套建设", "协调发展"]⟩
theorem rule_eb56db333575_3 (e : Evidence) :
    review check_eb56db333575_3 e = .met ↔ confirmed check_eb56db333575_3 e :=
  met_iff check_eb56db333575_3 e
example : tests check_eb56db333575_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22beee531285
原文节选
第四条（节选）　气象灾害防御工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循预防为主、防抗结合、统筹规划、分工合作、分级负责的原则。
多项原则分项复核
-/
def check_4fe28eddcb00_4 : Rule :=
  ⟨"气象灾害防御工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，", "遵循", "预防为主", "防抗结合", ["统筹规划", "分工合作", "分级负责"]⟩
theorem rule_4fe28eddcb00_4 (e : Evidence) :
    review check_4fe28eddcb00_4 e = .met ↔ confirmed check_4fe28eddcb00_4 e :=
  met_iff check_4fe28eddcb00_4 e
example : tests check_4fe28eddcb00_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文节选
第三条（节选）　自治区燃气管理工作遵循统筹规划、科学发展、安全第一、规范服务、保障供应、节能高效的原则。
多项原则分项复核
-/
def check_ef5ac17367ca_3 : Rule :=
  ⟨"自治区燃气管理工作", "遵循", "统筹规划", "科学发展", ["安全第一", "规范服务", "保障供应", "节能高效"]⟩
theorem rule_ef5ac17367ca_3 (e : Evidence) :
    review check_ef5ac17367ca_3 e = .met ↔ confirmed check_ef5ac17367ca_3 e :=
  met_iff check_ef5ac17367ca_3 e
example : tests check_ef5ac17367ca_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第三条（节选）　物业管理相关活动应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循党建引领、政府组织、属地管理、业主自治、专业服务的原则。
多项原则分项复核
-/
def check_3a4804a65aff_3 : Rule :=
  ⟨"物业管理相关活动应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，", "遵循", "党建引领", "政府组织", ["属地管理", "业主自治", "专业服务"]⟩
theorem rule_3a4804a65aff_3 (e : Evidence) :
    review check_3a4804a65aff_3 e = .met ↔ confirmed check_3a4804a65aff_3 e :=
  met_iff check_3a4804a65aff_3 e
example : tests check_3a4804a65aff_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文节选
第三条（节选）　电动自行车管理工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循科学规划、保障安全、方便群众、源头管理、协同共治的原则。
多项原则分项复核
-/
def check_9139632c2e46_3 : Rule :=
  ⟨"电动自行车管理工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，", "遵循", "科学规划", "保障安全", ["方便群众", "源头管理", "协同共治"]⟩
theorem rule_9139632c2e46_3 (e : Evidence) :
    review check_9139632c2e46_3 e = .met ↔ confirmed check_9139632c2e46_3 e :=
  met_iff check_9139632c2e46_3 e
example : tests check_9139632c2e46_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文节选
第三条（节选）　畜禽屠宰管理工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循统筹规划、科学布局、风险管控、全程监管的原则。
多项原则分项复核
-/
def check_d307f81e550e_3 : Rule :=
  ⟨"畜禽屠宰管理工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，", "遵循", "统筹规划", "科学布局", ["风险管控", "全程监管"]⟩
theorem rule_d307f81e550e_3 (e : Evidence) :
    review check_d307f81e550e_3 e = .met ↔ confirmed check_d307f81e550e_3 e :=
  met_iff check_d307f81e550e_3 e
example : tests check_d307f81e550e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a193585b307e
原文节选
第五条（节选）　一卡通服务管理工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循统一规范、协同共享、集成整合、高效便民、保障安全的原则。
多项原则分项复核
-/
def check_a74ae414596f_5 : Rule :=
  ⟨"一卡通服务管理工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，", "遵循", "统一规范", "协同共享", ["集成整合", "高效便民", "保障安全"]⟩
theorem rule_a74ae414596f_5 (e : Evidence) :
    review check_a74ae414596f_5 e = .met ↔ confirmed check_a74ae414596f_5 e :=
  met_iff check_a74ae414596f_5 e
example : tests check_a74ae414596f_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文节选
第四条（节选）　自治区社会信用体系建设应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，服务和保障高质量发展，推进中国式现代化建设，遵循依法实施、政府推动、社会共建、权益保护、信息共享、奖惩结合的原则。
多项原则分项复核
-/
def check_e5e4a3629762_4 : Rule :=
  ⟨"自治区社会信用体系建设应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，服务和保障高质量发展，推进中国式现代化建设，", "遵循", "依法实施", "政府推动", ["社会共建", "权益保护", "信息共享", "奖惩结合"]⟩
theorem rule_e5e4a3629762_4 (e : Evidence) :
    review check_e5e4a3629762_4 e = .met ↔ confirmed check_e5e4a3629762_4 e :=
  met_iff check_e5e4a3629762_4 e
example : tests check_e5e4a3629762_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文节选
第二十四条（节选）　社会信用信息的采集、归集、存储、共享、公开、查询和应用等活动，应当遵循合法、正当、必要、审慎原则，
多项原则分项复核
-/
def check_e5e4a3629762_24 : Rule :=
  ⟨"社会信用信息的采集、归集、存储、共享、公开、查询和应用等活动，应当", "遵循", "合法", "正当", ["必要", "审慎"]⟩
theorem rule_e5e4a3629762_24 (e : Evidence) :
    review check_e5e4a3629762_24 e = .met ↔ confirmed check_e5e4a3629762_24 e :=
  met_iff check_e5e4a3629762_24 e
example : tests check_e5e4a3629762_24 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文节选
第三十三条（节选）　国家机关以及法律、法规授权的具有管理公共事务职能的组织认定失信行为，应当遵循合法、客观、审慎、关联的原则，
多项原则分项复核
-/
def check_e5e4a3629762_33 : Rule :=
  ⟨"国家机关以及法律、法规授权的具有管理公共事务职能的组织认定失信行为，应当", "遵循", "合法", "客观", ["审慎", "关联"]⟩
theorem rule_e5e4a3629762_33 (e : Evidence) :
    review check_e5e4a3629762_33 e = .met ↔ confirmed check_e5e4a3629762_33 e :=
  met_iff check_e5e4a3629762_33 e
example : tests check_e5e4a3629762_33 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第二十八条（节选）　科技成果转化活动应当尊重科技创新规律和市场规律，体现知识价值分配导向，遵循自愿、互利、公平、诚实信用原则，
多项原则分项复核
-/
def check_455e1f8db19a_28 : Rule :=
  ⟨"科技成果转化活动应当尊重科技创新规律和市场规律，体现知识价值分配导向，", "遵循", "自愿", "互利", ["公平", "诚实信用"]⟩
theorem rule_455e1f8db19a_28 (e : Evidence) :
    review check_455e1f8db19a_28 e = .met ↔ confirmed check_455e1f8db19a_28 e :=
  met_iff check_455e1f8db19a_28 e
example : tests check_455e1f8db19a_28 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第二十条（节选）　维护公共安全应当坚持以人为本、安全第一、预防为主、综合治理、社会共治的原则，
多项原则分项复核
-/
def check_18b607b76238_20 : Rule :=
  ⟨"维护公共安全应当", "坚持", "以人为本", "安全第一", ["预防为主", "综合治理", "社会共治"]⟩
theorem rule_18b607b76238_20 (e : Evidence) :
    review check_18b607b76238_20 e = .met ↔ confirmed check_18b607b76238_20 e :=
  met_iff check_18b607b76238_20 e
example : tests check_18b607b76238_20 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第三十条（节选）　加强社会治理应当坚持以人民为中心的发展思想，按照系统治理、依法治理、综合治理、源头治理的原则，
多项原则分项复核
-/
def check_18b607b76238_30 : Rule :=
  ⟨"加强社会治理应当坚持以人民为中心的发展思想，", "按照", "系统治理", "依法治理", ["综合治理", "源头治理"]⟩
theorem rule_18b607b76238_30 (e : Evidence) :
    review check_18b607b76238_30 e = .met ↔ confirmed check_18b607b76238_30 e :=
  met_iff check_18b607b76238_30 e
example : tests check_18b607b76238_30 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c210322f29
原文节选
第三条（节选）　节水工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持和落实节水优先方针，遵循统筹规划、综合施策、因地制宜、分类指导的原则，
多项原则分项复核
-/
def check_ca4ab8dafed7_3 : Rule :=
  ⟨"节水工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持和落实节水优先方针，", "遵循", "统筹规划", "综合施策", ["因地制宜", "分类指导"]⟩
theorem rule_ca4ab8dafed7_3 (e : Evidence) :
    review check_ca4ab8dafed7_3 e = .met ↔ confirmed check_ca4ab8dafed7_3 e :=
  met_iff check_ca4ab8dafed7_3 e
example : tests check_ca4ab8dafed7_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第三条（节选）　草原保护和管理工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，树立和践行绿水青山就是金山银山的理念，坚持山水林田湖草沙一体化保护和系统治理，遵循生态优先、绿色发展、科学规划、全面保护、重点建设、合理利用的原则，
多项原则分项复核
-/
def check_0a9b6a3c3d84_3 : Rule :=
  ⟨"草原保护和管理工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，树立和践行绿水青山就是金山银山的理念，坚持山水林田湖草沙一体化保护和系统治理，", "遵循", "生态优先", "绿色发展", ["科学规划", "全面保护", "重点建设", "合理利用"]⟩
theorem rule_0a9b6a3c3d84_3 (e : Evidence) :
    review check_0a9b6a3c3d84_3 e = .met ↔ confirmed check_0a9b6a3c3d84_3 e :=
  met_iff check_0a9b6a3c3d84_3 e
example : tests check_0a9b6a3c3d84_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93
原文节选
第六条（节选）　行政执法监督工作坚持有法必依、执法必严、违法必究、法制统一、公开公正的原则。
多项原则分项复核
-/
def check_b978bc9677f3_6 : Rule :=
  ⟨"行政执法监督工作", "坚持", "有法必依", "执法必严", ["违法必究", "法制统一", "公开公正"]⟩
theorem rule_b978bc9677f3_6 (e : Evidence) :
    review check_b978bc9677f3_6 e = .met ↔ confirmed check_b978bc9677f3_6 e :=
  met_iff check_b978bc9677f3_6 e
example : tests check_b978bc9677f3_6 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9
原文节选
第三条（节选）　边境管理工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循严守国界、合力固边、依法管理、维护稳定、服务开放、便民利民的原则。
多项原则分项复核
-/
def check_bb974b80623e_3 : Rule :=
  ⟨"边境管理工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，", "遵循", "严守国界", "合力固边", ["依法管理", "维护稳定", "服务开放", "便民利民"]⟩
theorem rule_bb974b80623e_3 (e : Evidence) :
    review check_bb974b80623e_3 e = .met ↔ confirmed check_bb974b80623e_3 e :=
  met_iff check_bb974b80623e_3 e
example : tests check_bb974b80623e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第四条（节选）　非物质文化遗产保护贯彻保护为主、抢救第一、合理利用、传承发展的方针，遵循真实性、整体性和传承性的原则。
并列原则分项复核
-/
def check_6aff1fe5dfaf_4 : Rule :=
  ⟨"非物质文化遗产保护贯彻保护为主、抢救第一、合理利用、传承发展的方针，", "遵循", "真实性", "整体性和传承性", []⟩
theorem rule_6aff1fe5dfaf_4 (e : Evidence) :
    review check_6aff1fe5dfaf_4 e = .met ↔ confirmed check_6aff1fe5dfaf_4 e :=
  met_iff check_6aff1fe5dfaf_4 e
example : tests check_6aff1fe5dfaf_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文节选
第二十七条（节选）　不可移动革命文物的修缮，遵循不改变原状、最小干预的原则，
并列原则分项复核
-/
def check_2076cf565ee9_27 : Rule :=
  ⟨"不可移动革命文物的修缮，", "遵循", "不改变原状", "最小干预", []⟩
theorem rule_2076cf565ee9_27 (e : Evidence) :
    review check_2076cf565ee9_27 e = .met ↔ confirmed check_2076cf565ee9_27 e :=
  met_iff check_2076cf565ee9_27 e
example : tests check_2076cf565ee9_27 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第三条（节选）　预算审查监督应当遵循依法实施、全面规范、公开透明、注重实效的原则，
多项原则分项复核
-/
def check_2d1d29bf5950_3 : Rule :=
  ⟨"预算审查监督应当", "遵循", "依法实施", "全面规范", ["公开透明", "注重实效"]⟩
theorem rule_2d1d29bf5950_3 (e : Evidence) :
    review check_2d1d29bf5950_3 e = .met ↔ confirmed check_2d1d29bf5950_3 e :=
  met_iff check_2d1d29bf5950_3 e
example : tests check_2d1d29bf5950_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区额济纳胡杨林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174d7ea589a1061
原文节选
第三条（节选）　胡杨林的保护应当尊重自然、顺应自然，坚持统筹规划、生态优先、保护为主、保育结合、合理利用、可持续发展的原则。
多项原则分项复核
-/
def check_8a02c131fe2b_3 : Rule :=
  ⟨"胡杨林的保护应当尊重自然、顺应自然，", "坚持", "统筹规划", "生态优先", ["保护为主", "保育结合", "合理利用", "可持续发展"]⟩
theorem rule_8a02c131fe2b_3 (e : Evidence) :
    review check_8a02c131fe2b_3 e = .met ↔ confirmed check_8a02c131fe2b_3 e :=
  met_iff check_8a02c131fe2b_3 e
example : tests check_8a02c131fe2b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f1ea14e241a
原文节选
第三条（节选）　黑土地保护应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持统筹规划、因地制宜、用养结合、近期目标与远期目标结合、突出重点、综合施策、生产与生态协调发展的原则，
多项原则分项复核
-/
def check_25dcaf5699e7_3 : Rule :=
  ⟨"黑土地保护应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，", "坚持", "统筹规划", "因地制宜", ["用养结合", "近期目标与远期目标结合", "突出重点", "综合施策", "生产与生态协调发展"]⟩
theorem rule_25dcaf5699e7_3 (e : Evidence) :
    review check_25dcaf5699e7_3 e = .met ↔ confirmed check_25dcaf5699e7_3 e :=
  met_iff check_25dcaf5699e7_3 e
example : tests check_25dcaf5699e7_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
