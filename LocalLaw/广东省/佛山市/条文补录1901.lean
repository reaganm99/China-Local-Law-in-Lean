import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第七条（节选）　支持和鼓励犬只饲养、救助、诊疗等相关行业协会、动物保护组织等社会组织，依法参与养犬管理、养犬知识普及、犬只行为培训服务和宣传教育等工作。
政策表述与事项
-/
def check_f5c7de060190_7 : Rule := ⟨"", [.support, .encourage], .none, "犬只饲养、救助、诊疗等相关行业协会、动物保护组织等社会组织，依法参与养犬管理、养犬知识普及、犬只行为培训服务和宣传教育等工作"⟩
theorem rule_f5c7de060190_7 (e : Evidence) (cs : List Claim) :
    review check_f5c7de060190_7 e cs = .matchesText ↔ applies check_f5c7de060190_7 e cs :=
  matches_iff check_f5c7de060190_7 e cs
example : tests check_f5c7de060190_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第二十一条（节选）　倡导国家机关工作人员和企事业单位职工，以及高等学校、职业学校和普通中学的学生等参加居家养老志愿服务活动。
政策表述与事项
-/
def check_cb2e96c044b7_21 : Rule := ⟨"", [.advocate], .none, "国家机关工作人员和企事业单位职工，以及高等学校、职业学校和普通中学的学生等参加居家养老志愿服务活动"⟩
theorem rule_cb2e96c044b7_21 (e : Evidence) (cs : List Claim) :
    review check_cb2e96c044b7_21 e cs = .matchesText ↔ applies check_cb2e96c044b7_21 e cs :=
  matches_iff check_cb2e96c044b7_21 e cs
example : tests check_cb2e96c044b7_21 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第二十六条（节选）　支持养老服务组织承接政府委托的居家探访、失能老年人帮扶、老年人健康管理、技能培训等服务，提高养老服务资源利用效率。
政策表述与事项
-/
def check_cb2e96c044b7_26 : Rule := ⟨"", [.support], .none, "养老服务组织承接政府委托的居家探访、失能老年人帮扶、老年人健康管理、技能培训等服务，提高养老服务资源利用效率"⟩
theorem rule_cb2e96c044b7_26 (e : Evidence) (cs : List Claim) :
    review check_cb2e96c044b7_26 e cs = .matchesText ↔ applies check_cb2e96c044b7_26 e cs :=
  matches_iff check_cb2e96c044b7_26 e cs
example : tests check_cb2e96c044b7_26 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第三十三条（节选）　支持符合条件的养老服务组织参照机构养老服务内容和标准，在有需求的老年人家中设置家庭养老床位，通过安装必要的呼叫应答、信息传输和服务监控等设备，实现适老化和智能化改造，提供持续、稳定、专业的养老服务。
政策表述与资格
-/
def check_cb2e96c044b7_33 : Rule := ⟨"", [.support], .qualification "符合条件的", "养老服务组织参照机构养老服务内容和标准，在有需求的老年人家中设置家庭养老床位，通过安装必要的呼叫应答、信息传输和服务监控等设备，实现适老化和智能化改造，提供持续、稳定、专业的养老服务"⟩
theorem rule_cb2e96c044b7_33 (e : Evidence) (cs : List Claim) :
    review check_cb2e96c044b7_33 e cs = .matchesText ↔ applies check_cb2e96c044b7_33 e cs :=
  matches_iff check_cb2e96c044b7_33 e cs
example : tests check_cb2e96c044b7_33 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第三十六条（节选）　支持社会力量开发和推广居家社区养老服务智能终端产品和应用，充分运用互联网、物联网、云计算、大数据等技术，为老年人提供紧急呼叫、远程医疗、无线定位、安全监测、家政预约、物品代购、费用代缴、服务转介等服务。
政策表述与事项
-/
def check_cb2e96c044b7_36 : Rule := ⟨"", [.support], .none, "社会力量开发和推广居家社区养老服务智能终端产品和应用，充分运用互联网、物联网、云计算、大数据等技术，为老年人提供紧急呼叫、远程医疗、无线定位、安全监测、家政预约、物品代购、费用代缴、服务转介等服务"⟩
theorem rule_cb2e96c044b7_36 (e : Evidence) (cs : List Claim) :
    review check_cb2e96c044b7_36 e cs = .matchesText ↔ applies check_cb2e96c044b7_36 e cs :=
  matches_iff check_cb2e96c044b7_36 e cs
example : tests check_cb2e96c044b7_36 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第五十九条（节选）　支持养老服务产业与健康、养生、家政、旅游、文化、健身、休闲等产业融合发展，形成一批产业链长、覆盖领域广、品牌效益好、创新能力强的养老产业集群。
政策表述与事项
-/
def check_cb2e96c044b7_59 : Rule := ⟨"", [.support], .none, "养老服务产业与健康、养生、家政、旅游、文化、健身、休闲等产业融合发展，形成一批产业链长、覆盖领域广、品牌效益好、创新能力强的养老产业集群"⟩
theorem rule_cb2e96c044b7_59 (e : Evidence) (cs : List Claim) :
    review check_cb2e96c044b7_59 e cs = .matchesText ↔ applies check_cb2e96c044b7_59 e cs :=
  matches_iff check_cb2e96c044b7_59 e cs
example : tests check_cb2e96c044b7_59 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第六十九条（节选）　鼓励律师事务所、公证机构、司法鉴定机构、基层法律服务所等法律服务机构为老年人免费提供咨询服务，减免法律服务费用，为行动不便的老年人提供上门服务。
政策表述与事项
-/
def check_cb2e96c044b7_69 : Rule := ⟨"", [.encourage], .none, "律师事务所、公证机构、司法鉴定机构、基层法律服务所等法律服务机构为老年人免费提供咨询服务，减免法律服务费用，为行动不便的老年人提供上门服务"⟩
theorem rule_cb2e96c044b7_69 (e : Evidence) (cs : List Claim) :
    review check_cb2e96c044b7_69 e cs = .matchesText ↔ applies check_cb2e96c044b7_69 e cs :=
  matches_iff check_cb2e96c044b7_69 e cs
example : tests check_cb2e96c044b7_69 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《佛山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210420189334a
原文节选
第十三条（节选）　支持产生工业固体废物的单位和其他生产经营者、工业固体废物综合利用企业，采用先进、成熟的工业固体废物资源综合利用新技术、新工艺、新设备和新材料，并提供相应的政策扶持措施。
政策表述与事项
-/
def check_db5909ecc6ec_13 : Rule := ⟨"", [.support], .none, "产生工业固体废物的单位和其他生产经营者、工业固体废物综合利用企业，采用先进、成熟的工业固体废物资源综合利用新技术、新工艺、新设备和新材料，并提供相应的政策扶持措施"⟩
theorem rule_db5909ecc6ec_13 (e : Evidence) (cs : List Claim) :
    review check_db5909ecc6ec_13 e cs = .matchesText ↔ applies check_db5909ecc6ec_13 e cs :=
  matches_iff check_db5909ecc6ec_13 e cs
example : tests check_db5909ecc6ec_13 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《佛山市市场主体服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a4efb20c352d
原文节选
第十六条（节选）　市人民政府鼓励金融机构创新知识产权领域的投融资产品，建立多样化的知识产权融资模式；
政策表述与事项
-/
def check_72e00d8bb50e_16 : Rule := ⟨"市人民政府", [.encourage], .none, "金融机构创新知识产权领域的投融资产品，建立多样化的知识产权融资模式"⟩
theorem rule_72e00d8bb50e_16 (e : Evidence) (cs : List Claim) :
    review check_72e00d8bb50e_16 e cs = .matchesText ↔ applies check_72e00d8bb50e_16 e cs :=
  matches_iff check_72e00d8bb50e_16 e cs
example : tests check_72e00d8bb50e_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《佛山市市场主体服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a4efb20c352d
原文节选
第二十九条（节选）　本市支持人民法院依法促进困境市场主体重整再生，探索建立个人债务集中清理机制。
政策表述与事项
-/
def check_72e00d8bb50e_29 : Rule := ⟨"本市", [.support], .none, "人民法院依法促进困境市场主体重整再生，探索建立个人债务集中清理机制"⟩
theorem rule_72e00d8bb50e_29 (e : Evidence) (cs : List Claim) :
    review check_72e00d8bb50e_29 e cs = .matchesText ↔ applies check_72e00d8bb50e_29 e cs :=
  matches_iff check_72e00d8bb50e_29 e cs
example : tests check_72e00d8bb50e_29 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《佛山市广府菜传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f90972df02f4
原文节选
第十一条（节选）　鼓励行业协会和餐饮企业加强广府菜产业品牌建设和餐饮企业评级工作，提升本市广府菜餐饮企业品牌知名度。
政策表述与事项
-/
def check_f4ce1ba99966_11 : Rule := ⟨"", [.encourage], .none, "行业协会和餐饮企业加强广府菜产业品牌建设和餐饮企业评级工作，提升本市广府菜餐饮企业品牌知名度"⟩
theorem rule_f4ce1ba99966_11 (e : Evidence) (cs : List Claim) :
    review check_f4ce1ba99966_11 e cs = .matchesText ↔ applies check_f4ce1ba99966_11 e cs :=
  matches_iff check_f4ce1ba99966_11 e cs
example : tests check_f4ce1ba99966_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《佛山市广府菜传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f90972df02f4
原文节选
第十三条（节选）　鼓励和支持餐饮企业在广府菜菜品创新研发中采用新技术、新工艺，推动广府菜与国内外各菜系的融合创新发展。
政策表述与事项
-/
def check_f4ce1ba99966_13 : Rule := ⟨"", [.encourage, .support], .none, "餐饮企业在广府菜菜品创新研发中采用新技术、新工艺，推动广府菜与国内外各菜系的融合创新发展"⟩
theorem rule_f4ce1ba99966_13 (e : Evidence) (cs : List Claim) :
    review check_f4ce1ba99966_13 e cs = .matchesText ↔ applies check_f4ce1ba99966_13 e cs :=
  matches_iff check_f4ce1ba99966_13 e cs
example : tests check_f4ce1ba99966_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《佛山市广府菜传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f90972df02f4
原文节选
第十四条（节选）　鼓励和支持餐饮企业、农业企业、仓储冷链企业和科研机构联合研发广府菜特色预制菜菜品，推动预制菜全产业链研发成果及技术转化，推动广府菜预制菜行业发展，培育广府菜预制菜知名品牌。
政策表述与事项
-/
def check_f4ce1ba99966_14 : Rule := ⟨"", [.encourage, .support], .none, "餐饮企业、农业企业、仓储冷链企业和科研机构联合研发广府菜特色预制菜菜品，推动预制菜全产业链研发成果及技术转化，推动广府菜预制菜行业发展，培育广府菜预制菜知名品牌"⟩
theorem rule_f4ce1ba99966_14 (e : Evidence) (cs : List Claim) :
    review check_f4ce1ba99966_14 e cs = .matchesText ↔ applies check_f4ce1ba99966_14 e cs :=
  matches_iff check_f4ce1ba99966_14 e cs
example : tests check_f4ce1ba99966_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《佛山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210507317055d
原文节选
第六条（节选）　市人民政府鼓励防治扬尘污染新技术的研发应用，推广建设项目装配化施工等新工艺。
政策表述与事项
-/
def check_c1a3000fc9b2_6 : Rule := ⟨"市人民政府", [.encourage], .none, "防治扬尘污染新技术的研发应用，推广建设项目装配化施工等新工艺"⟩
theorem rule_c1a3000fc9b2_6 (e : Evidence) (cs : List Claim) :
    review check_c1a3000fc9b2_6 e cs = .matchesText ↔ applies check_c1a3000fc9b2_6 e cs :=
  matches_iff check_c1a3000fc9b2_6 e cs
example : tests check_c1a3000fc9b2_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第二十九条（节选）　鼓励用人单位根据本单位实际情况，按照相关标准科学设置厕位比例和厕位数量。
政策表述与事项
-/
def check_8449a2a20fc1_29 : Rule := ⟨"", [.encourage], .none, "用人单位根据本单位实际情况，按照相关标准科学设置厕位比例和厕位数量"⟩
theorem rule_8449a2a20fc1_29 (e : Evidence) (cs : List Claim) :
    review check_8449a2a20fc1_29 e cs = .matchesText ↔ applies check_8449a2a20fc1_29 e cs :=
  matches_iff check_8449a2a20fc1_29 e cs
example : tests check_8449a2a20fc1_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《佛山市河涌水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e947bb5c72a31
原文节选
第十一条（节选）　鼓励和引导社会资金投入河涌水污染防治及相关产业。
政策表述与事项
-/
def check_a0cb29cc9591_11 : Rule := ⟨"", [.encourage, .guide], .none, "社会资金投入河涌水污染防治及相关产业"⟩
theorem rule_a0cb29cc9591_11 (e : Evidence) (cs : List Claim) :
    review check_a0cb29cc9591_11 e cs = .matchesText ↔ applies check_a0cb29cc9591_11 e cs :=
  matches_iff check_a0cb29cc9591_11 e cs
example : tests check_a0cb29cc9591_11 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《佛山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd56c1132f9
原文节选
第十九条（节选）　鼓励、引导企业事业单位、科研机构、公益组织和个人积极参与海绵城市建设、运行维护和管理。
政策表述与事项
-/
def check_8bd2d2edc5cc_19 : Rule := ⟨"", [.encourage, .guide], .none, "企业事业单位、科研机构、公益组织和个人积极参与海绵城市建设、运行维护和管理"⟩
theorem rule_8bd2d2edc5cc_19 (e : Evidence) (cs : List Claim) :
    review check_8bd2d2edc5cc_19 e cs = .matchesText ↔ applies check_8bd2d2edc5cc_19 e cs :=
  matches_iff check_8bd2d2edc5cc_19 e cs
example : tests check_8bd2d2edc5cc_19 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《佛山市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0184177489
原文节选
第十四条（节选）　鼓励律师协会成立的律师调解中心、律师事务所设立的律师调解工作室，依法以市场化方式开展调解业务。
政策表述与事项
-/
def check_2c8d2bc94a76_14 : Rule := ⟨"", [.encourage], .none, "律师协会成立的律师调解中心、律师事务所设立的律师调解工作室，依法以市场化方式开展调解业务"⟩
theorem rule_2c8d2bc94a76_14 (e : Evidence) (cs : List Claim) :
    review check_2c8d2bc94a76_14 e cs = .matchesText ↔ applies check_2c8d2bc94a76_14 e cs :=
  matches_iff check_2c8d2bc94a76_14 e cs
example : tests check_2c8d2bc94a76_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
