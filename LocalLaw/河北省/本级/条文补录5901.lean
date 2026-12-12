import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第十八条（节选）　自贸试验区应当建立健全外商投资企业投诉工作机制，坚持公平公正合法、分级负责原则，
并列原则分项复核
-/
def check_655c23a0381a_18 : Rule :=
  ⟨"自贸试验区应当建立健全外商投资企业投诉工作机制，", "坚持", "公平公正合法", "分级负责", []⟩
theorem rule_655c23a0381a_18 (e : Evidence) :
    review check_655c23a0381a_18 e = .met ↔ confirmed check_655c23a0381a_18 e :=
  met_iff check_655c23a0381a_18 e
example : tests check_655c23a0381a_18 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_3fa898fd068d_3 : Rule :=
  ⟨"优化营商环境应当", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_3fa898fd068d_3 (e : Evidence) :
    review check_3fa898fd068d_3 e = .met ↔ confirmed check_3fa898fd068d_3 e :=
  met_iff check_3fa898fd068d_3 e
example : tests check_3fa898fd068d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第二十四条（节选）　对历史遗留损毁土地和自然灾害损毁土地，县级以上人民政府应当投入资金进行复垦，也可以按照谁复垦、谁受益的原则，
并列原则分项复核
-/
def check_ee9f3207d4c1_24 : Rule :=
  ⟨"对历史遗留损毁土地和自然灾害损毁土地，县级以上人民政府应当投入资金进行复垦，也可以", "按照", "谁复垦", "谁受益", []⟩
theorem rule_ee9f3207d4c1_24 (e : Evidence) :
    review check_ee9f3207d4c1_24 e = .met ↔ confirmed check_ee9f3207d4c1_24 e :=
  met_iff check_ee9f3207d4c1_24 e
example : tests check_ee9f3207d4c1_24 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第七十二条（节选）　省人民代表大会及其常务委员会与北京市、天津市人民代表大会及其常务委员会开展协同立法，坚持协同发展、互利共赢、求同存异、优势互补、重点突破、成果共享的原则，
多项原则分项复核
-/
def check_acb76ce5812d_72 : Rule :=
  ⟨"省人民代表大会及其常务委员会与北京市、天津市人民代表大会及其常务委员会开展协同立法，", "坚持", "协同发展", "互利共赢", ["求同存异", "优势互补", "重点突破", "成果共享"]⟩
theorem rule_acb76ce5812d_72 (e : Evidence) :
    review check_acb76ce5812d_72 e = .met ↔ confirmed check_acb76ce5812d_72 e :=
  met_iff check_acb76ce5812d_72 e
example : tests check_acb76ce5812d_72 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河北省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190
原文节选
第四条（节选）　地方金融监督管理工作应当坚持促进发展与防范风险相结合，遵循积极稳妥、安全审慎的原则，
并列原则分项复核
-/
def check_62e00ae2e86d_4 : Rule :=
  ⟨"地方金融监督管理工作应当坚持促进发展与防范风险相结合，", "遵循", "积极稳妥", "安全审慎", []⟩
theorem rule_62e00ae2e86d_4 (e : Evidence) :
    review check_62e00ae2e86d_4 e = .met ↔ confirmed check_62e00ae2e86d_4 e :=
  met_iff check_62e00ae2e86d_4 e
example : tests check_62e00ae2e86d_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河北省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cde65178b
原文节选
第四条（节选）　地震安全性评价工作的管理，应当遵循公开、公平、公正、便民原则，
多项原则分项复核
-/
def check_55fbc00c655a_4 : Rule :=
  ⟨"地震安全性评价工作的管理，应当", "遵循", "公开", "公平", ["公正", "便民"]⟩
theorem rule_55fbc00c655a_4 (e : Evidence) :
    review check_55fbc00c655a_4 e = .met ↔ confirmed check_55fbc00c655a_4 e :=
  met_iff check_55fbc00c655a_4 e
example : tests check_55fbc00c655a_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第十四条（节选）　设区的市、县（市）人民政府按照公开、公平、公正的原则，
多项原则分项复核
-/
def check_72943cdb3206_14 : Rule :=
  ⟨"设区的市、县（市）人民政府", "按照", "公开", "公平", ["公正"]⟩
theorem rule_72943cdb3206_14 (e : Evidence) :
    review check_72943cdb3206_14 e = .met ↔ confirmed check_72943cdb3206_14 e :=
  met_iff check_72943cdb3206_14 e
example : tests check_72943cdb3206_14 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第三条（节选）　学校安全工作应当坚持以人为本、预防为主的方针，遵循政府负责、社会协同、属地管理、综合治理的原则。
多项原则分项复核
-/
def check_e731cc5329d4_3 : Rule :=
  ⟨"学校安全工作应当坚持以人为本、预防为主的方针，", "遵循", "政府负责", "社会协同", ["属地管理", "综合治理"]⟩
theorem rule_e731cc5329d4_3 (e : Evidence) :
    review check_e731cc5329d4_3 e = .met ↔ confirmed check_e731cc5329d4_3 e :=
  met_iff check_e731cc5329d4_3 e
example : tests check_e731cc5329d4_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第四条（节选）　宗教事务管理坚持保护合法、制止非法、遏制极端、抵御渗透、打击犯罪的原则。
多项原则分项复核
-/
def check_111af4b3a8ea_4 : Rule :=
  ⟨"宗教事务管理", "坚持", "保护合法", "制止非法", ["遏制极端", "抵御渗透", "打击犯罪"]⟩
theorem rule_111af4b3a8ea_4 (e : Evidence) :
    review check_111af4b3a8ea_4 e = .met ↔ confirmed check_111af4b3a8ea_4 e :=
  met_iff check_111af4b3a8ea_4 e
example : tests check_111af4b3a8ea_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第四条（节选）　防洪工作坚持全面规划、综合治理、预防为主、蓄泄结合、顾全大局、确保重点的原则。
多项原则分项复核
-/
def check_b1dc87ef592f_4 : Rule :=
  ⟨"防洪工作", "坚持", "全面规划", "综合治理", ["预防为主", "蓄泄结合", "顾全大局", "确保重点"]⟩
theorem rule_b1dc87ef592f_4 (e : Evidence) :
    review check_b1dc87ef592f_4 e = .met ↔ confirmed check_b1dc87ef592f_4 e :=
  met_iff check_b1dc87ef592f_4 e
example : tests check_b1dc87ef592f_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d
原文节选
第三条（节选）　工会劳动法律监督遵循依法监督、依靠群众、客观公正、密切协作的原则。
多项原则分项复核
-/
def check_2d720dfe8d41_3 : Rule :=
  ⟨"工会劳动法律监督", "遵循", "依法监督", "依靠群众", ["客观公正", "密切协作"]⟩
theorem rule_2d720dfe8d41_3 (e : Evidence) :
    review check_2d720dfe8d41_3 e = .met ↔ confirmed check_2d720dfe8d41_3 e :=
  met_iff check_2d720dfe8d41_3 e
example : tests check_2d720dfe8d41_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河北省推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ada367b5042b
原文节选
第三条（节选）　京津冀一卡通服务管理遵循统一组织、协作共享、便民利民、安全高效的基本原则。
多项原则分项复核
-/
def check_e02e09e1c7c2_3 : Rule :=
  ⟨"京津冀一卡通服务管理", "遵循", "统一组织", "协作共享", ["便民利民", "安全高效的基本"]⟩
theorem rule_e02e09e1c7c2_3 (e : Evidence) :
    review check_e02e09e1c7c2_3 e = .met ↔ confirmed check_e02e09e1c7c2_3 e :=
  met_iff check_e02e09e1c7c2_3 e
example : tests check_e02e09e1c7c2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第十六条（节选）　数据资源开发利用应当遵循依法规范、促进流通、合理使用、保障安全的原则，
多项原则分项复核
-/
def check_85c95cf21135_16 : Rule :=
  ⟨"数据资源开发利用应当", "遵循", "依法规范", "促进流通", ["合理使用", "保障安全"]⟩
theorem rule_85c95cf21135_16 (e : Evidence) :
    review check_85c95cf21135_16 e = .met ↔ confirmed check_85c95cf21135_16 e :=
  met_iff check_85c95cf21135_16 e
example : tests check_85c95cf21135_16 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河北省新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45e287c171db
原文节选
第三条（节选）　新能源发展应当以习近平生态文明思想为指导，坚持绿色发展理念，遵循统筹规划、系统衔接、因地制宜、综合利用的原则，
多项原则分项复核
-/
def check_d5f07b27a876_3 : Rule :=
  ⟨"新能源发展应当以习近平生态文明思想为指导，坚持绿色发展理念，", "遵循", "统筹规划", "系统衔接", ["因地制宜", "综合利用"]⟩
theorem rule_d5f07b27a876_3 (e : Evidence) :
    review check_d5f07b27a876_3 e = .met ↔ confirmed check_d5f07b27a876_3 e :=
  met_iff check_d5f07b27a876_3 e
example : tests check_d5f07b27a876_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文节选
第三条（节选）　机动车和非道路移动机械排放污染防治坚持源头防范、标本兼治、综合治理、突出重点、区域协同、共同防治的原则。
多项原则分项复核
-/
def check_a72f1bb9e6b2_3 : Rule :=
  ⟨"机动车和非道路移动机械排放污染防治", "坚持", "源头防范", "标本兼治", ["综合治理", "突出重点", "区域协同", "共同防治"]⟩
theorem rule_a72f1bb9e6b2_3 (e : Evidence) :
    review check_a72f1bb9e6b2_3 e = .met ↔ confirmed check_a72f1bb9e6b2_3 e :=
  met_iff check_a72f1bb9e6b2_3 e
example : tests check_a72f1bb9e6b2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第三条（节选）　村集体财务管理应当遵守有关法律、法规，坚持民主管理、勤俭办事的原则，
并列原则分项复核
-/
def check_59bcded3f42a_3 : Rule :=
  ⟨"村集体财务管理应当遵守有关法律、法规，", "坚持", "民主管理", "勤俭办事", []⟩
theorem rule_59bcded3f42a_3 (e : Evidence) :
    review check_59bcded3f42a_3 e = .met ↔ confirmed check_59bcded3f42a_3 e :=
  met_iff check_59bcded3f42a_3 e
example : tests check_59bcded3f42a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第十条（节选）　村集体经济组织或者村民委员会编制财务计划，应当执行国家有关规定，坚持因地制宜、统筹安排、量入为出、留有余地的原则。
多项原则分项复核
-/
def check_59bcded3f42a_10 : Rule :=
  ⟨"村集体经济组织或者村民委员会编制财务计划，应当执行国家有关规定，", "坚持", "因地制宜", "统筹安排", ["量入为出", "留有余地"]⟩
theorem rule_59bcded3f42a_10 (e : Evidence) :
    review check_59bcded3f42a_10 e = .met ↔ confirmed check_59bcded3f42a_10 e :=
  met_iff check_59bcded3f42a_10 e
example : tests check_59bcded3f42a_10 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第四条（节选）　档案工作实行统一领导、分级管理的原则，
并列原则分项复核
-/
def check_eba6ccc7c2d7_4 : Rule :=
  ⟨"档案工作", "实行", "统一领导", "分级管理", []⟩
theorem rule_eba6ccc7c2d7_4 (e : Evidence) :
    review check_eba6ccc7c2d7_4 e = .met ↔ confirmed check_eba6ccc7c2d7_4 e :=
  met_iff check_eba6ccc7c2d7_4 e
example : tests check_eba6ccc7c2d7_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文节选
第三条（节选）　促进民营经济发展工作坚持中国共产党的领导，坚持依法鼓励、支持、引导民营经济发展，坚持平等对待、公平竞争、同等保护、共同发展的原则，
多项原则分项复核
-/
def check_f6a8a87281b7_3 : Rule :=
  ⟨"促进民营经济发展工作坚持中国共产党的领导，坚持依法鼓励、支持、引导民营经济发展，", "坚持", "平等对待", "公平竞争", ["同等保护", "共同发展"]⟩
theorem rule_f6a8a87281b7_3 (e : Evidence) :
    review check_f6a8a87281b7_3 e = .met ↔ confirmed check_f6a8a87281b7_3 e :=
  met_iff check_f6a8a87281b7_3 e
example : tests check_f6a8a87281b7_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河北省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f86c7b5130
原文节选
第三条（节选）　气候资源的保护和开发利用应当遵循自然生态规律，坚持保护优先、统筹规划、趋利避害、科学利用的原则。
多项原则分项复核
-/
def check_bae668b900a5_3 : Rule :=
  ⟨"气候资源的保护和开发利用应当遵循自然生态规律，", "坚持", "保护优先", "统筹规划", ["趋利避害", "科学利用"]⟩
theorem rule_bae668b900a5_3 (e : Evidence) :
    review check_bae668b900a5_3 e = .met ↔ confirmed check_bae668b900a5_3 e :=
  met_iff check_bae668b900a5_3 e
example : tests check_bae668b900a5_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第三十五条（节选）　永定河流域坚持山水林田湖草沙一体化保护和系统治理，按照保护优先、自然恢复为主的原则，
并列原则分项复核
-/
def check_6f3c9167d9fc_35 : Rule :=
  ⟨"永定河流域坚持山水林田湖草沙一体化保护和系统治理，", "按照", "保护优先", "自然恢复为主", []⟩
theorem rule_6f3c9167d9fc_35 (e : Evidence) :
    review check_6f3c9167d9fc_35 e = .met ↔ confirmed check_6f3c9167d9fc_35 e :=
  met_iff check_6f3c9167d9fc_35 e
example : tests check_6f3c9167d9fc_35 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第五十一条（节选）　本省在国家有关部门和海河流域管理机构的统筹指导下，遵循上蓄、中疏、下排、有效治洪的原则，
多项原则分项复核
-/
def check_6f3c9167d9fc_51 : Rule :=
  ⟨"本省在国家有关部门和海河流域管理机构的统筹指导下，", "遵循", "上蓄", "中疏", ["下排", "有效治洪"]⟩
theorem rule_6f3c9167d9fc_51 (e : Evidence) :
    review check_6f3c9167d9fc_51 e = .met ↔ confirmed check_6f3c9167d9fc_51 e :=
  met_iff check_6f3c9167d9fc_51 e
example : tests check_6f3c9167d9fc_51 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文节选
第三条（节选）　法律援助工作坚持中国共产党领导，坚持以人民为中心，尊重和保障人权，遵循公开、公平、公正的原则，
多项原则分项复核
-/
def check_78fa0e06bc4f_3 : Rule :=
  ⟨"法律援助工作坚持中国共产党领导，坚持以人民为中心，尊重和保障人权，", "遵循", "公开", "公平", ["公正"]⟩
theorem rule_78fa0e06bc4f_3 (e : Evidence) :
    review check_78fa0e06bc4f_3 e = .met ↔ confirmed check_78fa0e06bc4f_3 e :=
  met_iff check_78fa0e06bc4f_3 e
example : tests check_78fa0e06bc4f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文节选
第三条（节选）　电力事业发展应当适应经济和社会发展需要，坚持统筹规划、安全高效、绿色低碳、适度超前的原则，
多项原则分项复核
-/
def check_7cba8fe9d43a_3 : Rule :=
  ⟨"电力事业发展应当适应经济和社会发展需要，", "坚持", "统筹规划", "安全高效", ["绿色低碳", "适度超前"]⟩
theorem rule_7cba8fe9d43a_3 (e : Evidence) :
    review check_7cba8fe9d43a_3 e = .met ↔ confirmed check_7cba8fe9d43a_3 e :=
  met_iff check_7cba8fe9d43a_3 e
example : tests check_7cba8fe9d43a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河北省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e
原文节选
第四十八条（节选）　本省推行用能权、用煤权等交易制度，逐步建立健全用能权、用煤权核定和交易机制，坚持总量严控、减量出售、超量购买、企业自愿的原则，
多项原则分项复核
-/
def check_4c37fd95da13_48 : Rule :=
  ⟨"本省推行用能权、用煤权等交易制度，逐步建立健全用能权、用煤权核定和交易机制，", "坚持", "总量严控", "减量出售", ["超量购买", "企业自愿"]⟩
theorem rule_4c37fd95da13_48 (e : Evidence) :
    review check_4c37fd95da13_48 e = .met ↔ confirmed check_4c37fd95da13_48 e :=
  met_iff check_4c37fd95da13_48 e
example : tests check_4c37fd95da13_48 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第三条（节选）　长城保护应当贯彻保护为主、抢救第一、合理利用、加强管理的方针，坚持科学规划、原状保护的原则，
并列原则分项复核
-/
def check_ef59704e481b_3 : Rule :=
  ⟨"长城保护应当贯彻保护为主、抢救第一、合理利用、加强管理的方针，", "坚持", "科学规划", "原状保护", []⟩
theorem rule_ef59704e481b_3 (e : Evidence) :
    review check_ef59704e481b_3 e = .met ↔ confirmed check_ef59704e481b_3 e :=
  met_iff check_ef59704e481b_3 e
example : tests check_ef59704e481b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河北省非煤矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3
原文节选
第三条（节选）　非煤矿山综合治理应当坚持节约资源和保护环境的基本国策，遵循科学规划、源头控制、重点治理、分类施策、防治结合和全程监管的原则。
多项原则分项复核
-/
def check_7508e01623e8_3 : Rule :=
  ⟨"非煤矿山综合治理应当坚持节约资源和保护环境的基本国策，", "遵循", "科学规划", "源头控制", ["重点治理", "分类施策", "防治结合和全程监管"]⟩
theorem rule_7508e01623e8_3 (e : Evidence) :
    review check_7508e01623e8_3 e = .met ↔ confirmed check_7508e01623e8_3 e :=
  met_iff check_7508e01623e8_3 e
example : tests check_7508e01623e8_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河北雄安新区轨道快线运营安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa
原文节选
第三条（节选）　轨道快线运营安全工作坚持以人民为中心，遵循安全第一、预防为主、综合治理、协同联动的原则。
多项原则分项复核
-/
def check_0c61d0d66c1f_3 : Rule :=
  ⟨"轨道快线运营安全工作坚持以人民为中心，", "遵循", "安全第一", "预防为主", ["综合治理", "协同联动"]⟩
theorem rule_0c61d0d66c1f_3 (e : Evidence) :
    review check_0c61d0d66c1f_3 e = .met ↔ confirmed check_0c61d0d66c1f_3 e :=
  met_iff check_0c61d0d66c1f_3 e
example : tests check_0c61d0d66c1f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
