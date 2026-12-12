import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《周口市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cc1ed9334bb
原文节选
第七条（节选）　鼓励中医药学会、协会开展培训指导、评价评审、科普宣传、咨询服务、交流合作等活动，加强行业自律和管理。
政策表述与事项
-/
def check_672dc4b1f792_7 : Rule := ⟨"", [.encourage], .none, "中医药学会、协会开展培训指导、评价评审、科普宣传、咨询服务、交流合作等活动，加强行业自律和管理"⟩
theorem rule_672dc4b1f792_7 (e : Evidence) (cs : List Claim) :
    review check_672dc4b1f792_7 e cs = .matchesText ↔ applies check_672dc4b1f792_7 e cs :=
  matches_iff check_672dc4b1f792_7 e cs
example : tests check_672dc4b1f792_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《周口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919b9e51075fcd
原文节选
第八条（节选）　鼓励单位和个人通过投资、捐赠、参加志愿服务等方式，依法参与公园的建设、服务和管理。
政策表述与事项
-/
def check_e469d20e0ef2_8 : Rule := ⟨"", [.encourage], .none, "单位和个人通过投资、捐赠、参加志愿服务等方式，依法参与公园的建设、服务和管理"⟩
theorem rule_e469d20e0ef2_8 (e : Evidence) (cs : List Claim) :
    review check_e469d20e0ef2_8 e cs = .matchesText ↔ applies check_e469d20e0ef2_8 e cs :=
  matches_iff check_e469d20e0ef2_8 e cs
example : tests check_e469d20e0ef2_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《周口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919b9e51075fcd
原文节选
第二十二条（节选）　支持有条件的公园在草坪、林下空间等区域划定开放共享区域，满足公众搭建帐篷、运动健身、休闲游憩等户外活动需求。
政策表述与资格
-/
def check_e469d20e0ef2_22 : Rule := ⟨"", [.support], .qualification "有条件的", "公园在草坪、林下空间等区域划定开放共享区域，满足公众搭建帐篷、运动健身、休闲游憩等户外活动需求"⟩
theorem rule_e469d20e0ef2_22 (e : Evidence) (cs : List Claim) :
    review check_e469d20e0ef2_22 e cs = .matchesText ↔ applies check_e469d20e0ef2_22 e cs :=
  matches_iff check_e469d20e0ef2_22 e cs
example : tests check_e469d20e0ef2_22 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文节选
第七条（节选）　鼓励单位和个人以投资、捐资、认养等方式，参与城市绿化工作。
政策表述与事项
-/
def check_c638dae2c9b7_7 : Rule := ⟨"", [.encourage], .none, "单位和个人以投资、捐资、认养等方式，参与城市绿化工作"⟩
theorem rule_c638dae2c9b7_7 (e : Evidence) (cs : List Claim) :
    review check_c638dae2c9b7_7 e cs = .matchesText ↔ applies check_c638dae2c9b7_7 e cs :=
  matches_iff check_c638dae2c9b7_7 e cs
example : tests check_c638dae2c9b7_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《周口市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945ec6510749ea
原文节选
第十四条（节选）　鼓励居家养老服务机构根据老年人的需求，上门提供生活起居、卫生护理、康复辅助、环境清洁、助餐、助浴、助行等生活照料服务。
政策表述与事项
-/
def check_c46b76b7736f_14 : Rule := ⟨"", [.encourage], .none, "居家养老服务机构根据老年人的需求，上门提供生活起居、卫生护理、康复辅助、环境清洁、助餐、助浴、助行等生活照料服务"⟩
theorem rule_c46b76b7736f_14 (e : Evidence) (cs : List Claim) :
    review check_c46b76b7736f_14 e cs = .matchesText ↔ applies check_c46b76b7736f_14 e cs :=
  matches_iff check_c46b76b7736f_14 e cs
example : tests check_c46b76b7736f_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《周口市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945ec6510749ea
原文节选
第十五条（节选）　支持运用信息技术手段，为老年人提供紧急救援服务，即时接收和处理老年人的紧急呼叫，协助联系救援。
政策表述与事项
-/
def check_c46b76b7736f_15 : Rule := ⟨"", [.support], .none, "运用信息技术手段，为老年人提供紧急救援服务，即时接收和处理老年人的紧急呼叫，协助联系救援"⟩
theorem rule_c46b76b7736f_15 (e : Evidence) (cs : List Claim) :
    review check_c46b76b7736f_15 e cs = .matchesText ↔ applies check_c46b76b7736f_15 e cs :=
  matches_iff check_c46b76b7736f_15 e cs
example : tests check_c46b76b7736f_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《周口市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945ec6510749ea
原文节选
第十六条（节选）　鼓励居家养老服务机构中的护理人员为农村居家失能老年人提供上门护理服务，对其家庭成员进行护理指导。
政策表述与事项
-/
def check_c46b76b7736f_16 : Rule := ⟨"", [.encourage], .none, "居家养老服务机构中的护理人员为农村居家失能老年人提供上门护理服务，对其家庭成员进行护理指导"⟩
theorem rule_c46b76b7736f_16 (e : Evidence) (cs : List Claim) :
    review check_c46b76b7736f_16 e cs = .matchesText ↔ applies check_c46b76b7736f_16 e cs :=
  matches_iff check_c46b76b7736f_16 e cs
example : tests check_c46b76b7736f_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《周口市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945ec6510749ea
原文节选
第二十条（节选）　鼓励社区养老服务机构开展社区短期托养服务，为失能、认知障碍、术后康复等老年人，提供阶段性的全日集中住宿和照料护理、精神慰藉、文化娱乐等服务。
政策表述与事项
-/
def check_c46b76b7736f_20 : Rule := ⟨"", [.encourage], .none, "社区养老服务机构开展社区短期托养服务，为失能、认知障碍、术后康复等老年人，提供阶段性的全日集中住宿和照料护理、精神慰藉、文化娱乐等服务"⟩
theorem rule_c46b76b7736f_20 (e : Evidence) (cs : List Claim) :
    review check_c46b76b7736f_20 e cs = .matchesText ↔ applies check_c46b76b7736f_20 e cs :=
  matches_iff check_c46b76b7736f_20 e cs
example : tests check_c46b76b7736f_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《周口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520
原文节选
第二十五条（节选）　倡导村民委员会、居民委员会建立健全村民议事会、居民议事会、红白理事会等群众组织，开展乡风家风评议，褒扬乡村新风，改变乡村陋习。
政策表述与事项
-/
def check_eb4b1286092b_25 : Rule := ⟨"", [.advocate], .none, "村民委员会、居民委员会建立健全村民议事会、居民议事会、红白理事会等群众组织，开展乡风家风评议，褒扬乡村新风，改变乡村陋习"⟩
theorem rule_eb4b1286092b_25 (e : Evidence) (cs : List Claim) :
    review check_eb4b1286092b_25 e cs = .matchesText ↔ applies check_eb4b1286092b_25 e cs :=
  matches_iff check_eb4b1286092b_25 e cs
example : tests check_eb4b1286092b_25 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《周口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520
原文节选
第二十九条（节选）　鼓励单位在招考招聘人员、职务晋升时，同等条件下优先录用聘用、晋升道德模范、见义勇为人员、周口好人、文明市民、优秀志愿者等先进人物。
政策表述与事项
-/
def check_eb4b1286092b_29 : Rule := ⟨"", [.encourage], .none, "单位在招考招聘人员、职务晋升时，同等条件下优先录用聘用、晋升道德模范、见义勇为人员、周口好人、文明市民、优秀志愿者等先进人物"⟩
theorem rule_eb4b1286092b_29 (e : Evidence) (cs : List Claim) :
    review check_eb4b1286092b_29 e cs = .matchesText ↔ applies check_eb4b1286092b_29 e cs :=
  matches_iff check_eb4b1286092b_29 e cs
example : tests check_eb4b1286092b_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第八条（节选）　鼓励多渠道筹集港口公用基础设施和航道设施建设、养护资金，以政府投入为主，允许社会资本依法投资港口与航道、沿线船闸、水上服务区、文化旅游区等相关产业开发建设，谁投资谁受益，谁使用谁负责。
政策表述与事项
-/
def check_d8893af754f2_8 : Rule := ⟨"", [.encourage], .none, "多渠道筹集港口公用基础设施和航道设施建设、养护资金，以政府投入为主，允许社会资本依法投资港口与航道、沿线船闸、水上服务区、文化旅游区等相关产业开发建设，谁投资谁受益，谁使用谁负责"⟩
theorem rule_d8893af754f2_8 (e : Evidence) (cs : List Claim) :
    review check_d8893af754f2_8 e cs = .matchesText ↔ applies check_d8893af754f2_8 e cs :=
  matches_iff check_d8893af754f2_8 e cs
example : tests check_d8893af754f2_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《周口市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018383649d460764
原文节选
第九条（节选）　鼓励电梯使用、维护保养、检验、检测等单位或者机构投保电梯安全责任保险，提高电梯安全事故赔付能力。
政策表述与事项
-/
def check_088736a29cc9_9 : Rule := ⟨"", [.encourage], .none, "电梯使用、维护保养、检验、检测等单位或者机构投保电梯安全责任保险，提高电梯安全事故赔付能力"⟩
theorem rule_088736a29cc9_9 (e : Evidence) (cs : List Claim) :
    review check_088736a29cc9_9 e cs = .matchesText ↔ applies check_088736a29cc9_9 e cs :=
  matches_iff check_088736a29cc9_9 e cs
example : tests check_088736a29cc9_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第四十六条（节选）　鼓励农村集体经济组织、农民用水合作组织、农民和其他社会力量，在贾鲁河流域兴建农田水利工程，保障粮食生产。
政策表述与事项
-/
def check_d6b620e80e3c_46 : Rule := ⟨"", [.encourage], .none, "农村集体经济组织、农民用水合作组织、农民和其他社会力量，在贾鲁河流域兴建农田水利工程，保障粮食生产"⟩
theorem rule_d6b620e80e3c_46 (e : Evidence) (cs : List Claim) :
    review check_d6b620e80e3c_46 e cs = .matchesText ↔ applies check_d6b620e80e3c_46 e cs :=
  matches_iff check_d6b620e80e3c_46 e cs
example : tests check_d6b620e80e3c_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《周口市高标准农田建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a771c88e722e8
原文节选
第十八条（节选）　鼓励和支持具有服务能力的农村集体经济组织、新型农业经营主体等面向农户提供农业生产托管服务，建立以农民家庭经营为基础、合作与联合为纽带、社会化服务为支撑的现代农业生产经营体系。
政策表述与事项
-/
def check_04415d1bb956_18 : Rule := ⟨"", [.encourage, .support], .none, "具有服务能力的农村集体经济组织、新型农业经营主体等面向农户提供农业生产托管服务，建立以农民家庭经营为基础、合作与联合为纽带、社会化服务为支撑的现代农业生产经营体系"⟩
theorem rule_04415d1bb956_18 (e : Evidence) (cs : List Claim) :
    review check_04415d1bb956_18 e cs = .matchesText ↔ applies check_04415d1bb956_18 e cs :=
  matches_iff check_04415d1bb956_18 e cs
example : tests check_04415d1bb956_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《周口市高标准农田建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a771c88e722e8
原文节选
第二十六条（节选）　鼓励农村集体经济组织、新型农业经营主体、农户，采取深耕深松、测土配方施肥、秸秆还田、施用有机肥、生态保育等技术，改良土壤结构，提高土壤肥力，提升耕地质量。
政策表述与事项
-/
def check_04415d1bb956_26 : Rule := ⟨"", [.encourage], .none, "农村集体经济组织、新型农业经营主体、农户，采取深耕深松、测土配方施肥、秸秆还田、施用有机肥、生态保育等技术，改良土壤结构，提高土壤肥力，提升耕地质量"⟩
theorem rule_04415d1bb956_26 (e : Evidence) (cs : List Claim) :
    review check_04415d1bb956_26 e cs = .matchesText ↔ applies check_04415d1bb956_26 e cs :=
  matches_iff check_04415d1bb956_26 e cs
example : tests check_04415d1bb956_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第二十一条（节选）　支持农高区利用移动互联网、大数据、云计算、物联网等技术，打造智慧农业信息平台，推进智慧农业建设，提升农业生产保障能力。
政策表述与事项
-/
def check_35dabc10bc83_21 : Rule := ⟨"", [.support], .none, "农高区利用移动互联网、大数据、云计算、物联网等技术，打造智慧农业信息平台，推进智慧农业建设，提升农业生产保障能力"⟩
theorem rule_35dabc10bc83_21 (e : Evidence) (cs : List Claim) :
    review check_35dabc10bc83_21 e cs = .matchesText ↔ applies check_35dabc10bc83_21 e cs :=
  matches_iff check_35dabc10bc83_21 e cs
example : tests check_35dabc10bc83_21 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第二十六条（节选）　支持发展种子交易市场，建立种子可追溯交易系统，打造黄淮平原种业基地。
政策表述与事项
-/
def check_35dabc10bc83_26 : Rule := ⟨"", [.support], .none, "发展种子交易市场，建立种子可追溯交易系统，打造黄淮平原种业基地"⟩
theorem rule_35dabc10bc83_26 (e : Evidence) (cs : List Claim) :
    review check_35dabc10bc83_26 e cs = .matchesText ↔ applies check_35dabc10bc83_26 e cs :=
  matches_iff check_35dabc10bc83_26 e cs
example : tests check_35dabc10bc83_26 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第二十八条（节选）　支持小麦产业发展，开发高附加值产品，加快发展功能性食品；
政策表述与事项
-/
def check_35dabc10bc83_28 : Rule := ⟨"", [.support], .none, "小麦产业发展，开发高附加值产品，加快发展功能性食品"⟩
theorem rule_35dabc10bc83_28 (e : Evidence) (cs : List Claim) :
    review check_35dabc10bc83_28 e cs = .matchesText ↔ applies check_35dabc10bc83_28 e cs :=
  matches_iff check_35dabc10bc83_28 e cs
example : tests check_35dabc10bc83_28 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第二十九条（节选）　支持农高区引进培育关联度大、带动力强的龙头企业，构建龙头企业牵头、高校院所支撑、各类创新主体相互协同的体系化、组织化、任务型的创新联合体，提高龙头企业创新发展和产业带动能力。
政策表述与事项
-/
def check_35dabc10bc83_29 : Rule := ⟨"", [.support], .none, "农高区引进培育关联度大、带动力强的龙头企业，构建龙头企业牵头、高校院所支撑、各类创新主体相互协同的体系化、组织化、任务型的创新联合体，提高龙头企业创新发展和产业带动能力"⟩
theorem rule_35dabc10bc83_29 (e : Evidence) (cs : List Claim) :
    review check_35dabc10bc83_29 e cs = .matchesText ↔ applies check_35dabc10bc83_29 e cs :=
  matches_iff check_35dabc10bc83_29 e cs
example : tests check_35dabc10bc83_29 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第三十三条（节选）　鼓励农高区内相关主体设立科技企业孵化器、众创空间等创新创业服务平台，为企业和创新创业者提供研究开发、成果转化、技术转移、检验检测认证、创业孵化、财税会计、法律政策、教育培训、知识产权、科技咨询等专业服务。
政策表述与事项
-/
def check_35dabc10bc83_33 : Rule := ⟨"", [.encourage], .none, "农高区内相关主体设立科技企业孵化器、众创空间等创新创业服务平台，为企业和创新创业者提供研究开发、成果转化、技术转移、检验检测认证、创业孵化、财税会计、法律政策、教育培训、知识产权、科技咨询等专业服务"⟩
theorem rule_35dabc10bc83_33 (e : Evidence) (cs : List Claim) :
    review check_35dabc10bc83_33 e cs = .matchesText ↔ applies check_35dabc10bc83_33 e cs :=
  matches_iff check_35dabc10bc83_33 e cs
example : tests check_35dabc10bc83_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第三十八条（节选）　鼓励保险机构创新开发适合农高区的农业保险产品，扩大保险种类和规模。
政策表述与事项
-/
def check_35dabc10bc83_38 : Rule := ⟨"", [.encourage], .none, "保险机构创新开发适合农高区的农业保险产品，扩大保险种类和规模"⟩
theorem rule_35dabc10bc83_38 (e : Evidence) (cs : List Claim) :
    review check_35dabc10bc83_38 e cs = .matchesText ↔ applies check_35dabc10bc83_38 e cs :=
  matches_iff check_35dabc10bc83_38 e cs
example : tests check_35dabc10bc83_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第四十条（节选）　支持按照依法、自愿、有偿原则，通过出租（转包）、入股或者其他符合有关法律和国家政策规定的方式，向家庭农场、农民合作社、涉农企业等经营主体流转、托管土地。
政策表述与事项
-/
def check_35dabc10bc83_40 : Rule := ⟨"", [.support], .none, "按照依法、自愿、有偿原则，通过出租（转包）、入股或者其他符合有关法律和国家政策规定的方式，向家庭农场、农民合作社、涉农企业等经营主体流转、托管土地"⟩
theorem rule_35dabc10bc83_40 (e : Evidence) (cs : List Claim) :
    review check_35dabc10bc83_40 e cs = .matchesText ↔ applies check_35dabc10bc83_40 e cs :=
  matches_iff check_35dabc10bc83_40 e cs
example : tests check_35dabc10bc83_40 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第四十六条（节选）　鼓励农高区内的组织或者个人进行专利等知识产权申请、登记，对农高区的组织或者个人申请的专利，实行专项扶助。
政策表述与事项
-/
def check_35dabc10bc83_46 : Rule := ⟨"", [.encourage], .none, "农高区内的组织或者个人进行专利等知识产权申请、登记，对农高区的组织或者个人申请的专利，实行专项扶助"⟩
theorem rule_35dabc10bc83_46 (e : Evidence) (cs : List Claim) :
    review check_35dabc10bc83_46 e cs = .matchesText ↔ applies check_35dabc10bc83_46 e cs :=
  matches_iff check_35dabc10bc83_46 e cs
example : tests check_35dabc10bc83_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第四十七条（节选）　支持农高区建立创新容错机制，对改革创新、先行先试未取得预期效果，但符合决策程序、勤勉尽责、未谋取私利的单位或者个人，依法免除责任。
政策表述与事项
-/
def check_35dabc10bc83_47 : Rule := ⟨"", [.support], .none, "农高区建立创新容错机制，对改革创新、先行先试未取得预期效果，但符合决策程序、勤勉尽责、未谋取私利的单位或者个人，依法免除责任"⟩
theorem rule_35dabc10bc83_47 (e : Evidence) (cs : List Claim) :
    review check_35dabc10bc83_47 e cs = .matchesText ↔ applies check_35dabc10bc83_47 e cs :=
  matches_iff check_35dabc10bc83_47 e cs
example : tests check_35dabc10bc83_47 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
