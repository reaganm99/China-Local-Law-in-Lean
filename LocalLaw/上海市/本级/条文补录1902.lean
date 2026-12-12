import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《上海市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285aa38c1a01
原文节选
第八条（节选）　鼓励和支持引进国内外的先进农业技术，进行消化、吸收和创新，促进国内外农业技术的交流和合作。
政策表述与事项
-/
def check_ddc7d9b8d56c_8 : Rule := ⟨"", [.encourage, .support], .none, "引进国内外的先进农业技术，进行消化、吸收和创新，促进国内外农业技术的交流和合作"⟩
theorem rule_ddc7d9b8d56c_8 (e : Evidence) (cs : List Claim) :
    review check_ddc7d9b8d56c_8 e cs = .matchesText ↔ applies check_ddc7d9b8d56c_8 e cs :=
  matches_iff check_ddc7d9b8d56c_8 e cs
example : tests check_ddc7d9b8d56c_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285aa38c1a01
原文节选
第九条（节选）　鼓励和支持供销合作社、其他企业事业单位、社会团体以及社会各界的科技人员，到农村开展农业技术推广服务活动。
政策表述与事项
-/
def check_ddc7d9b8d56c_9 : Rule := ⟨"", [.encourage, .support], .none, "供销合作社、其他企业事业单位、社会团体以及社会各界的科技人员，到农村开展农业技术推广服务活动"⟩
theorem rule_ddc7d9b8d56c_9 (e : Evidence) (cs : List Claim) :
    review check_ddc7d9b8d56c_9 e cs = .matchesText ↔ applies check_ddc7d9b8d56c_9 e cs :=
  matches_iff check_ddc7d9b8d56c_9 e cs
example : tests check_ddc7d9b8d56c_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第七条（节选）　鼓励农民专业合作社与国内其他地区农民专业合作社合作，推动开展国际交流。
政策表述与事项
-/
def check_e04cbaf9dbe2_7 : Rule := ⟨"", [.encourage], .none, "农民专业合作社与国内其他地区农民专业合作社合作，推动开展国际交流"⟩
theorem rule_e04cbaf9dbe2_7 (e : Evidence) (cs : List Claim) :
    review check_e04cbaf9dbe2_7 e cs = .matchesText ↔ applies check_e04cbaf9dbe2_7 e cs :=
  matches_iff check_e04cbaf9dbe2_7 e cs
example : tests check_e04cbaf9dbe2_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第三十九条（节选）　鼓励供销合作社通过引领创办、资金注入、项目扶持、人才培训、市场开拓、产供销服务等形式，做好农民专业合作社培育和服务工作。
政策表述与事项
-/
def check_e04cbaf9dbe2_39 : Rule := ⟨"", [.encourage], .none, "供销合作社通过引领创办、资金注入、项目扶持、人才培训、市场开拓、产供销服务等形式，做好农民专业合作社培育和服务工作"⟩
theorem rule_e04cbaf9dbe2_39 (e : Evidence) (cs : List Claim) :
    review check_e04cbaf9dbe2_39 e cs = .matchesText ↔ applies check_e04cbaf9dbe2_39 e cs :=
  matches_iff check_e04cbaf9dbe2_39 e cs
example : tests check_e04cbaf9dbe2_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第二十四条（节选）　鼓励乡村休闲旅游、农产品加工、乡村商贸流通等乡村重点产业和项目，以及一二三产业融合发展项目，使用集体经营性建设用地。
政策表述与事项
-/
def check_0a5e96b40015_24 : Rule := ⟨"", [.encourage], .none, "乡村休闲旅游、农产品加工、乡村商贸流通等乡村重点产业和项目，以及一二三产业融合发展项目，使用集体经营性建设用地"⟩
theorem rule_0a5e96b40015_24 (e : Evidence) (cs : List Claim) :
    review check_0a5e96b40015_24 e cs = .matchesText ↔ applies check_0a5e96b40015_24 e cs :=
  matches_iff check_0a5e96b40015_24 e cs
example : tests check_0a5e96b40015_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第五条（节选）　鼓励社会组织和个人向残疾人事业进行捐赠，为残疾人提供志愿服务。
政策表述与事项
-/
def check_017a46b6a220_5 : Rule := ⟨"", [.encourage], .none, "社会组织和个人向残疾人事业进行捐赠，为残疾人提供志愿服务"⟩
theorem rule_017a46b6a220_5 (e : Evidence) (cs : List Claim) :
    review check_017a46b6a220_5 e cs = .matchesText ↔ applies check_017a46b6a220_5 e cs :=
  matches_iff check_017a46b6a220_5 e cs
example : tests check_017a46b6a220_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第二十八条（节选）　鼓励残疾人接受成人高等教育、远程教育，参加高等教育自学考试。
政策表述与事项
-/
def check_017a46b6a220_28 : Rule := ⟨"", [.encourage], .none, "残疾人接受成人高等教育、远程教育，参加高等教育自学考试"⟩
theorem rule_017a46b6a220_28 (e : Evidence) (cs : List Claim) :
    review check_017a46b6a220_28 e cs = .matchesText ↔ applies check_017a46b6a220_28 e cs :=
  matches_iff check_017a46b6a220_28 e cs
example : tests check_017a46b6a220_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
原文节选
第七条（节选）　鼓励志愿者组织参与突发事件应对工作，组织志愿者根据其自身能力，参加科普宣传、应急演练、秩序维护、心理疏导、医疗救助等活动。
政策表述与事项
-/
def check_65cd11a7a5ee_7 : Rule := ⟨"", [.encourage], .none, "志愿者组织参与突发事件应对工作，组织志愿者根据其自身能力，参加科普宣传、应急演练、秩序维护、心理疏导、医疗救助等活动"⟩
theorem rule_65cd11a7a5ee_7 (e : Evidence) (cs : List Claim) :
    review check_65cd11a7a5ee_7 e cs = .matchesText ↔ applies check_65cd11a7a5ee_7 e cs :=
  matches_iff check_65cd11a7a5ee_7 e cs
example : tests check_65cd11a7a5ee_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
原文节选
第二十二条（节选）　鼓励保险企业根据本市实际，开展与突发事件应对相关的保险业务。
政策表述与事项
-/
def check_65cd11a7a5ee_22 : Rule := ⟨"", [.encourage], .none, "保险企业根据本市实际，开展与突发事件应对相关的保险业务"⟩
theorem rule_65cd11a7a5ee_22 (e : Evidence) (cs : List Claim) :
    review check_65cd11a7a5ee_22 e cs = .matchesText ↔ applies check_65cd11a7a5ee_22 e cs :=
  matches_iff check_65cd11a7a5ee_22 e cs
example : tests check_65cd11a7a5ee_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文节选
第十五条（节选）　鼓励家政服务人员参加政府部门、家政服务行业组织以及家政服务机构组织的各类技能培训活动，通过多种渠道提升家政服务能力和职业道德水平。
政策表述与事项
-/
def check_473182527b7b_15 : Rule := ⟨"", [.encourage], .none, "家政服务人员参加政府部门、家政服务行业组织以及家政服务机构组织的各类技能培训活动，通过多种渠道提升家政服务能力和职业道德水平"⟩
theorem rule_473182527b7b_15 (e : Evidence) (cs : List Claim) :
    review check_473182527b7b_15 e cs = .matchesText ↔ applies check_473182527b7b_15 e cs :=
  matches_iff check_473182527b7b_15 e cs
example : tests check_473182527b7b_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第四条（节选）　倡导劳动者树立正确的择业观念，提高就业创业能力。
政策表述与事项
-/
def check_cec54cbf2876_4 : Rule := ⟨"", [.advocate], .none, "劳动者树立正确的择业观念，提高就业创业能力"⟩
theorem rule_cec54cbf2876_4 (e : Evidence) (cs : List Claim) :
    review check_cec54cbf2876_4 e cs = .matchesText ↔ applies check_cec54cbf2876_4 e cs :=
  matches_iff check_cec54cbf2876_4 e cs
example : tests check_cec54cbf2876_4 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第十五条（节选）　支持浦东新区在就业创业、职业培训、人才建设等方面创新探索，将改革经验及时向全市复制推广。
政策表述与事项
-/
def check_cec54cbf2876_15 : Rule := ⟨"", [.support], .none, "浦东新区在就业创业、职业培训、人才建设等方面创新探索，将改革经验及时向全市复制推广"⟩
theorem rule_cec54cbf2876_15 (e : Evidence) (cs : List Claim) :
    review check_cec54cbf2876_15 e cs = .matchesText ↔ applies check_cec54cbf2876_15 e cs :=
  matches_iff check_cec54cbf2876_15 e cs
example : tests check_cec54cbf2876_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第二十六条（节选）　本市支持举办创新创业赛事，扶持优秀创业项目发展。
政策表述与事项
-/
def check_cec54cbf2876_26 : Rule := ⟨"本市", [.support], .none, "举办创新创业赛事，扶持优秀创业项目发展"⟩
theorem rule_cec54cbf2876_26 (e : Evidence) (cs : List Claim) :
    review check_cec54cbf2876_26 e cs = .matchesText ↔ applies check_cec54cbf2876_26 e cs :=
  matches_iff check_cec54cbf2876_26 e cs
example : tests check_cec54cbf2876_26 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第三十八条（节选）　鼓励公共就业服务机构、公共人才服务机构与经营性人力资源服务机构建立合作机制，创新公共就业服务模式。
政策表述与事项
-/
def check_cec54cbf2876_38 : Rule := ⟨"", [.encourage], .none, "公共就业服务机构、公共人才服务机构与经营性人力资源服务机构建立合作机制，创新公共就业服务模式"⟩
theorem rule_cec54cbf2876_38 (e : Evidence) (cs : List Claim) :
    review check_cec54cbf2876_38 e cs = .matchesText ↔ applies check_cec54cbf2876_38 e cs :=
  matches_iff check_cec54cbf2876_38 e cs
example : tests check_cec54cbf2876_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第五十四条（节选）　鼓励用人单位建立技能人才评价与使用、激励相结合机制，贯通技能人才与专业技术人才职业发展通道，建立健全基于岗位价值、能力素质和业绩贡献的技能人才薪酬制度，尊重和体现技能人才价值。
政策表述与事项
-/
def check_cec54cbf2876_54 : Rule := ⟨"", [.encourage], .none, "用人单位建立技能人才评价与使用、激励相结合机制，贯通技能人才与专业技术人才职业发展通道，建立健全基于岗位价值、能力素质和业绩贡献的技能人才薪酬制度，尊重和体现技能人才价值"⟩
theorem rule_cec54cbf2876_54 (e : Evidence) (cs : List Claim) :
    review check_cec54cbf2876_54 e cs = .matchesText ↔ applies check_cec54cbf2876_54 e cs :=
  matches_iff check_cec54cbf2876_54 e cs
example : tests check_cec54cbf2876_54 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第六十一条（节选）　支持具备条件的用人单位申请成为就业创业见习基地，提供见习岗位和带教服务。
政策表述与资格
-/
def check_cec54cbf2876_61 : Rule := ⟨"", [.support], .qualification "具备条件的", "用人单位申请成为就业创业见习基地，提供见习岗位和带教服务"⟩
theorem rule_cec54cbf2876_61 (e : Evidence) (cs : List Claim) :
    review check_cec54cbf2876_61 e cs = .matchesText ↔ applies check_cec54cbf2876_61 e cs :=
  matches_iff check_cec54cbf2876_61 e cs
example : tests check_cec54cbf2876_61 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市居民委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e72237ae379b
原文节选
第八条（节选）　鼓励居民委员会根据本居民区实际和居民需求，创新服务形式，拓展自治内容，不断提高居民自治能力和水平。
政策表述与事项
-/
def check_142b5a1330fc_8 : Rule := ⟨"", [.encourage], .none, "居民委员会根据本居民区实际和居民需求，创新服务形式，拓展自治内容，不断提高居民自治能力和水平"⟩
theorem rule_142b5a1330fc_8 (e : Evidence) (cs : List Claim) :
    review check_142b5a1330fc_8 e cs = .matchesText ↔ applies check_142b5a1330fc_8 e cs :=
  matches_iff check_142b5a1330fc_8 e cs
example : tests check_142b5a1330fc_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文节选
第十三条（节选）　本市鼓励、支持市容环境卫生科学技术研究，推广、运用绿色、环保、节能、低碳、高效的市容环境卫生新技术、新工艺、新装备、新材料、新能源。
政策表述与事项
-/
def check_99d08ad3a950_13 : Rule := ⟨"本市", [.encourage, .support], .none, "市容环境卫生科学技术研究，推广、运用绿色、环保、节能、低碳、高效的市容环境卫生新技术、新工艺、新装备、新材料、新能源"⟩
theorem rule_99d08ad3a950_13 (e : Evidence) (cs : List Claim) :
    review check_99d08ad3a950_13 e cs = .matchesText ↔ applies check_99d08ad3a950_13 e cs :=
  matches_iff check_99d08ad3a950_13 e cs
example : tests check_99d08ad3a950_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文节选
第六十六条（节选）　本市鼓励社会单位采用爱心接力站等多种方式，为环境卫生作业服务人员提供休息、饮水等服务。
政策表述与事项
-/
def check_99d08ad3a950_66 : Rule := ⟨"本市", [.encourage], .none, "社会单位采用爱心接力站等多种方式，为环境卫生作业服务人员提供休息、饮水等服务"⟩
theorem rule_99d08ad3a950_66 (e : Evidence) (cs : List Claim) :
    review check_99d08ad3a950_66 e cs = .matchesText ↔ applies check_99d08ad3a950_66 e cs :=
  matches_iff check_99d08ad3a950_66 e cs
example : tests check_99d08ad3a950_66 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01
原文节选
第三十六条（节选）　鼓励挖掘民间传统体育健身项目、创编新颖体育健身项目、研发体育健身器材，依法维护相关单位和个人的知识产权合法权益。
政策表述与事项
-/
def check_35b03af98b37_36 : Rule := ⟨"", [.encourage], .none, "挖掘民间传统体育健身项目、创编新颖体育健身项目、研发体育健身器材，依法维护相关单位和个人的知识产权合法权益"⟩
theorem rule_35b03af98b37_36 (e : Evidence) (cs : List Claim) :
    review check_35b03af98b37_36 e cs = .matchesText ↔ applies check_35b03af98b37_36 e cs :=
  matches_iff check_35b03af98b37_36 e cs
example : tests check_35b03af98b37_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第九条（节选）　本市鼓励建设单位委托项目管理单位，对建设工程全过程进行专业化的管理和服务。
政策表述与事项
-/
def check_d7062fcb715b_9 : Rule := ⟨"本市", [.encourage], .none, "建设单位委托项目管理单位，对建设工程全过程进行专业化的管理和服务"⟩
theorem rule_d7062fcb715b_9 (e : Evidence) (cs : List Claim) :
    review check_d7062fcb715b_9 e cs = .matchesText ↔ applies check_d7062fcb715b_9 e cs :=
  matches_iff check_d7062fcb715b_9 e cs
example : tests check_d7062fcb715b_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第四十二条（节选）　鼓励具备急救技能的市民，对急危重患者实施紧急现场救护。
政策表述与事项
-/
def check_28c4a859cadc_42 : Rule := ⟨"", [.encourage], .none, "具备急救技能的市民，对急危重患者实施紧急现场救护"⟩
theorem rule_28c4a859cadc_42 (e : Evidence) (cs : List Claim) :
    review check_28c4a859cadc_42 e cs = .matchesText ↔ applies check_28c4a859cadc_42 e cs :=
  matches_iff check_28c4a859cadc_42 e cs
example : tests check_28c4a859cadc_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第四十四条（节选）　鼓励志愿者组织以及其他社会组织开展急救知识和技能培训，提高市民的急救意识和自救互救技能。
政策表述与事项
-/
def check_28c4a859cadc_44 : Rule := ⟨"", [.encourage], .none, "志愿者组织以及其他社会组织开展急救知识和技能培训，提高市民的急救意识和自救互救技能"⟩
theorem rule_28c4a859cadc_44 (e : Evidence) (cs : List Claim) :
    review check_28c4a859cadc_44 e cs = .matchesText ↔ applies check_28c4a859cadc_44 e cs :=
  matches_iff check_28c4a859cadc_44 e cs
example : tests check_28c4a859cadc_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第六条（节选）　鼓励和支持自然人、法人和非法人组织践行社会主义核心价值观，弘扬中华民族传统美德，履行社会责任，依法开展慈善活动。
政策表述与事项
-/
def check_c72788648042_6 : Rule := ⟨"", [.encourage, .support], .none, "自然人、法人和非法人组织践行社会主义核心价值观，弘扬中华民族传统美德，履行社会责任，依法开展慈善活动"⟩
theorem rule_c72788648042_6 (e : Evidence) (cs : List Claim) :
    review check_c72788648042_6 e cs = .matchesText ↔ applies check_c72788648042_6 e cs :=
  matches_iff check_c72788648042_6 e cs
example : tests check_c72788648042_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第四十一条（节选）　鼓励慈善组织对城乡社区组织开展群众性互助互济活动进行指导，或者合作开展有关慈善活动。
政策表述与事项
-/
def check_c72788648042_41 : Rule := ⟨"", [.encourage], .none, "慈善组织对城乡社区组织开展群众性互助互济活动进行指导，或者合作开展有关慈善活动"⟩
theorem rule_c72788648042_41 (e : Evidence) (cs : List Claim) :
    review check_c72788648042_41 e cs = .matchesText ↔ applies check_c72788648042_41 e cs :=
  matches_iff check_c72788648042_41 e cs
example : tests check_c72788648042_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第四十四条（节选）　鼓励各区结合本行政区域的慈善工作实际，开展多种形式的慈善奖励活动。
政策表述与事项
-/
def check_c72788648042_44 : Rule := ⟨"", [.encourage], .none, "各区结合本行政区域的慈善工作实际，开展多种形式的慈善奖励活动"⟩
theorem rule_c72788648042_44 (e : Evidence) (cs : List Claim) :
    review check_c72788648042_44 e cs = .matchesText ↔ applies check_c72788648042_44 e cs :=
  matches_iff check_c72788648042_44 e cs
example : tests check_c72788648042_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第四十六条（节选）　鼓励慈善组织发挥自身优势，普及慈善知识，弘扬慈善文化。
政策表述与事项
-/
def check_c72788648042_46 : Rule := ⟨"", [.encourage], .none, "慈善组织发挥自身优势，普及慈善知识，弘扬慈善文化"⟩
theorem rule_c72788648042_46 (e : Evidence) (cs : List Claim) :
    review check_c72788648042_46 e cs = .matchesText ↔ applies check_c72788648042_46 e cs :=
  matches_iff check_c72788648042_46 e cs
example : tests check_c72788648042_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第六条（节选）　支持海绵城市建设、排水与污水处理的科学技术研究，推广应用先进适用的技术、工艺、设备和材料，促进源头减排、污水的再生利用和污泥、雨水的资源化利用，提高排水与污水处理能力。
政策表述与事项
-/
def check_efc9d9465cf8_6 : Rule := ⟨"", [.support], .none, "海绵城市建设、排水与污水处理的科学技术研究，推广应用先进适用的技术、工艺、设备和材料，促进源头减排、污水的再生利用和污泥、雨水的资源化利用，提高排水与污水处理能力"⟩
theorem rule_efc9d9465cf8_6 (e : Evidence) (cs : List Claim) :
    review check_efc9d9465cf8_6 e cs = .matchesText ↔ applies check_efc9d9465cf8_6 e cs :=
  matches_iff check_efc9d9465cf8_6 e cs
example : tests check_efc9d9465cf8_6 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebce82a75598
原文节选
第六条（节选）　本市支持建立长三角仲裁一体化发展联盟，并与国内其他地区开展仲裁协作。
政策表述与事项
-/
def check_901fbde0c448_6 : Rule := ⟨"本市", [.support], .none, "建立长三角仲裁一体化发展联盟，并与国内其他地区开展仲裁协作"⟩
theorem rule_901fbde0c448_6 (e : Evidence) (cs : List Claim) :
    review check_901fbde0c448_6 e cs = .matchesText ↔ applies check_901fbde0c448_6 e cs :=
  matches_iff check_901fbde0c448_6 e cs
example : tests check_901fbde0c448_6 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebce82a75598
原文节选
第十条（节选）　鼓励本市仲裁机构聘请境外专业人士担任决策机构组成人员、仲裁员和仲裁秘书，提高机构管理和仲裁从业人员的国际化水平。
政策表述与事项
-/
def check_901fbde0c448_10 : Rule := ⟨"", [.encourage], .none, "本市仲裁机构聘请境外专业人士担任决策机构组成人员、仲裁员和仲裁秘书，提高机构管理和仲裁从业人员的国际化水平"⟩
theorem rule_901fbde0c448_10 (e : Evidence) (cs : List Claim) :
    review check_901fbde0c448_10 e cs = .matchesText ↔ applies check_901fbde0c448_10 e cs :=
  matches_iff check_901fbde0c448_10 e cs
example : tests check_901fbde0c448_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebce82a75598
原文节选
第十三条（节选）　支持本市仲裁机构实行符合国情、接轨国际、适应发展的仲裁收费制度，建立具有国际市场竞争力的仲裁员报酬体系。
政策表述与事项
-/
def check_901fbde0c448_13 : Rule := ⟨"", [.support], .none, "本市仲裁机构实行符合国情、接轨国际、适应发展的仲裁收费制度，建立具有国际市场竞争力的仲裁员报酬体系"⟩
theorem rule_901fbde0c448_13 (e : Evidence) (cs : List Claim) :
    review check_901fbde0c448_13 e cs = .matchesText ↔ applies check_901fbde0c448_13 e cs :=
  matches_iff check_901fbde0c448_13 e cs
example : tests check_901fbde0c448_13 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebce82a75598
原文节选
第十七条（节选）　支持本市仲裁机构立足国情，研究和借鉴国际仲裁先进经验，制定实施并及时优化与国际通行规则接轨、适应仲裁业务发展的仲裁规则。
政策表述与事项
-/
def check_901fbde0c448_17 : Rule := ⟨"", [.support], .none, "本市仲裁机构立足国情，研究和借鉴国际仲裁先进经验，制定实施并及时优化与国际通行规则接轨、适应仲裁业务发展的仲裁规则"⟩
theorem rule_901fbde0c448_17 (e : Evidence) (cs : List Claim) :
    review check_901fbde0c448_17 e cs = .matchesText ↔ applies check_901fbde0c448_17 e cs :=
  matches_iff check_901fbde0c448_17 e cs
example : tests check_901fbde0c448_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebce82a75598
原文节选
第十九条（节选）　支持本市仲裁机构在海事海商、航空航运、知识产权、建设工程、生态环保、金融证券期货以及数字经济、跨境投资、跨境交易、跨境物流等领域开展专业仲裁服务品牌建设，制定专门仲裁规则，提升仲裁专业化水平。
政策表述与事项
-/
def check_901fbde0c448_19 : Rule := ⟨"", [.support], .none, "本市仲裁机构在海事海商、航空航运、知识产权、建设工程、生态环保、金融证券期货以及数字经济、跨境投资、跨境交易、跨境物流等领域开展专业仲裁服务品牌建设，制定专门仲裁规则，提升仲裁专业化水平"⟩
theorem rule_901fbde0c448_19 (e : Evidence) (cs : List Claim) :
    review check_901fbde0c448_19 e cs = .matchesText ↔ applies check_901fbde0c448_19 e cs :=
  matches_iff check_901fbde0c448_19 e cs
example : tests check_901fbde0c448_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebce82a75598
原文节选
第二十条（节选）　鼓励本市仲裁机构和境外仲裁业务机构根据当事人的约定或者请求，提供协助组庭等服务。
政策表述与事项
-/
def check_901fbde0c448_20 : Rule := ⟨"", [.encourage], .none, "本市仲裁机构和境外仲裁业务机构根据当事人的约定或者请求，提供协助组庭等服务"⟩
theorem rule_901fbde0c448_20 (e : Evidence) (cs : List Claim) :
    review check_901fbde0c448_20 e cs = .matchesText ↔ applies check_901fbde0c448_20 e cs :=
  matches_iff check_901fbde0c448_20 e cs
example : tests check_901fbde0c448_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebce82a75598
原文节选
第二十八条（节选）　支持中国（上海）自由贸易试验区及临港新片区、虹桥国际中央商务区等区域根据各自功能定位和发展需要，完善仲裁机构空间布局，发挥仲裁对本市国际经济、金融、贸易、航运和科技创新中心建设的服务保障作用。
政策表述与事项
-/
def check_901fbde0c448_28 : Rule := ⟨"", [.support], .none, "中国（上海）自由贸易试验区及临港新片区、虹桥国际中央商务区等区域根据各自功能定位和发展需要，完善仲裁机构空间布局，发挥仲裁对本市国际经济、金融、贸易、航运和科技创新中心建设的服务保障作用"⟩
theorem rule_901fbde0c448_28 (e : Evidence) (cs : List Claim) :
    review check_901fbde0c448_28 e cs = .matchesText ↔ applies check_901fbde0c448_28 e cs :=
  matches_iff check_901fbde0c448_28 e cs
example : tests check_901fbde0c448_28 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebce82a75598
原文节选
第二十九条（节选）　支持本市仲裁机构与人民法院和有关部门的信息系统进行对接，为文书送达、保全措施、调查取证等程序顺利进行提供便利。
政策表述与事项
-/
def check_901fbde0c448_29 : Rule := ⟨"", [.support], .none, "本市仲裁机构与人民法院和有关部门的信息系统进行对接，为文书送达、保全措施、调查取证等程序顺利进行提供便利"⟩
theorem rule_901fbde0c448_29 (e : Evidence) (cs : List Claim) :
    review check_901fbde0c448_29 e cs = .matchesText ↔ applies check_901fbde0c448_29 e cs :=
  matches_iff check_901fbde0c448_29 e cs
example : tests check_901fbde0c448_29 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebce82a75598
原文节选
第三十条（节选）　鼓励本市仲裁机构和境外仲裁业务机构入驻本市建立的国际商事争议解决平台，提供一站式、国际化、便利化争议解决服务。
政策表述与事项
-/
def check_901fbde0c448_30 : Rule := ⟨"", [.encourage], .none, "本市仲裁机构和境外仲裁业务机构入驻本市建立的国际商事争议解决平台，提供一站式、国际化、便利化争议解决服务"⟩
theorem rule_901fbde0c448_30 (e : Evidence) (cs : List Claim) :
    review check_901fbde0c448_30 e cs = .matchesText ↔ applies check_901fbde0c448_30 e cs :=
  matches_iff check_901fbde0c448_30 e cs
example : tests check_901fbde0c448_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebce82a75598
原文节选
第三十一条（节选）　本市支持金融机构为本市仲裁机构和境外仲裁业务机构、仲裁员及其他仲裁从业人员开展国际仲裁活动，提供方便快捷的购付汇服务。
政策表述与事项
-/
def check_901fbde0c448_31 : Rule := ⟨"本市", [.support], .none, "金融机构为本市仲裁机构和境外仲裁业务机构、仲裁员及其他仲裁从业人员开展国际仲裁活动，提供方便快捷的购付汇服务"⟩
theorem rule_901fbde0c448_31 (e : Evidence) (cs : List Claim) :
    review check_901fbde0c448_31 e cs = .matchesText ↔ applies check_901fbde0c448_31 e cs :=
  matches_iff check_901fbde0c448_31 e cs
example : tests check_901fbde0c448_31 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第十八条（节选）　本市支持港口、机场等企业加强与其他省市相关企业间的互动合作，完善联运通道。
政策表述与事项
-/
def check_508530a13f21_18 : Rule := ⟨"本市", [.support], .none, "港口、机场等企业加强与其他省市相关企业间的互动合作，完善联运通道"⟩
theorem rule_508530a13f21_18 (e : Evidence) (cs : List Claim) :
    review check_508530a13f21_18 e cs = .matchesText ↔ applies check_508530a13f21_18 e cs :=
  matches_iff check_508530a13f21_18 e cs
example : tests check_508530a13f21_18 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第十九条（节选）　本市支持海运企业开辟覆盖全球的海运航线，建设具有国际竞争力的智能化、绿色化、专业化船队。
政策表述与事项
-/
def check_508530a13f21_19 : Rule := ⟨"本市", [.support], .none, "海运企业开辟覆盖全球的海运航线，建设具有国际竞争力的智能化、绿色化、专业化船队"⟩
theorem rule_508530a13f21_19 (e : Evidence) (cs : List Claim) :
    review check_508530a13f21_19 e cs = .matchesText ↔ applies check_508530a13f21_19 e cs :=
  matches_iff check_508530a13f21_19 e cs
example : tests check_508530a13f21_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第二十二条（节选）　鼓励航空运输企业结合电子商务行业的发展特点，优化运力结构，加强与海外仓的物流服务网络对接，提高服务跨境电商的能力。
政策表述与事项
-/
def check_508530a13f21_22 : Rule := ⟨"", [.encourage], .none, "航空运输企业结合电子商务行业的发展特点，优化运力结构，加强与海外仓的物流服务网络对接，提高服务跨境电商的能力"⟩
theorem rule_508530a13f21_22 (e : Evidence) (cs : List Claim) :
    review check_508530a13f21_22 e cs = .matchesText ↔ applies check_508530a13f21_22 e cs :=
  matches_iff check_508530a13f21_22 e cs
example : tests check_508530a13f21_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第二十四条（节选）　本市支持各类专业交易机构按照国家有关规定，开展船舶、航空器以及与航运相关的运价、数据、碳排放权和绿色燃料等交易业务，提升资源配置能力。
政策表述与事项
-/
def check_508530a13f21_24 : Rule := ⟨"本市", [.support], .none, "各类专业交易机构按照国家有关规定，开展船舶、航空器以及与航运相关的运价、数据、碳排放权和绿色燃料等交易业务，提升资源配置能力"⟩
theorem rule_508530a13f21_24 (e : Evidence) (cs : List Claim) :
    review check_508530a13f21_24 e cs = .matchesText ↔ applies check_508530a13f21_24 e cs :=
  matches_iff check_508530a13f21_24 e cs
example : tests check_508530a13f21_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第二十五条（节选）　鼓励各类金融机构为航运相关企业提供融资、结算、保险等金融服务，开发航运特色金融产品，提高航运金融服务的专业化和便利度。
政策表述与事项
-/
def check_508530a13f21_25 : Rule := ⟨"", [.encourage], .none, "各类金融机构为航运相关企业提供融资、结算、保险等金融服务，开发航运特色金融产品，提高航运金融服务的专业化和便利度"⟩
theorem rule_508530a13f21_25 (e : Evidence) (cs : List Claim) :
    review check_508530a13f21_25 e cs = .matchesText ↔ applies check_508530a13f21_25 e cs :=
  matches_iff check_508530a13f21_25 e cs
example : tests check_508530a13f21_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第二十六条（节选）　鼓励航运企业通过投保商业保险、船东互保、自保等方式，提高风险管理能力。
政策表述与事项
-/
def check_508530a13f21_26 : Rule := ⟨"", [.encourage], .none, "航运企业通过投保商业保险、船东互保、自保等方式，提高风险管理能力"⟩
theorem rule_508530a13f21_26 (e : Evidence) (cs : List Claim) :
    review check_508530a13f21_26 e cs = .matchesText ↔ applies check_508530a13f21_26 e cs :=
  matches_iff check_508530a13f21_26 e cs
example : tests check_508530a13f21_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第二十七条（节选）　鼓励仲裁机构、公证机构、商事调解组织、律师事务所提升法律服务能力，为上海国际航运中心建设提供高质量法律服务。
政策表述与事项
-/
def check_508530a13f21_27 : Rule := ⟨"", [.encourage], .none, "仲裁机构、公证机构、商事调解组织、律师事务所提升法律服务能力，为上海国际航运中心建设提供高质量法律服务"⟩
theorem rule_508530a13f21_27 (e : Evidence) (cs : List Claim) :
    review check_508530a13f21_27 e cs = .matchesText ↔ applies check_508530a13f21_27 e cs :=
  matches_iff check_508530a13f21_27 e cs
example : tests check_508530a13f21_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第三十条（节选）　支持适航审定和航空器运行评审能力建设，推动健全适航审定组织体系。
政策表述与事项
-/
def check_508530a13f21_30 : Rule := ⟨"", [.support], .none, "适航审定和航空器运行评审能力建设，推动健全适航审定组织体系"⟩
theorem rule_508530a13f21_30 (e : Evidence) (cs : List Claim) :
    review check_508530a13f21_30 e cs = .matchesText ↔ applies check_508530a13f21_30 e cs :=
  matches_iff check_508530a13f21_30 e cs
example : tests check_508530a13f21_30 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第三十七条（节选）　本市支持高等院校加强航运相关学科建设，强化产学研深度融合，推进复合型航运人才培养。
政策表述与事项
-/
def check_508530a13f21_37 : Rule := ⟨"本市", [.support], .none, "高等院校加强航运相关学科建设，强化产学研深度融合，推进复合型航运人才培养"⟩
theorem rule_508530a13f21_37 (e : Evidence) (cs : List Claim) :
    review check_508530a13f21_37 e cs = .matchesText ↔ applies check_508530a13f21_37 e cs :=
  matches_iff check_508530a13f21_37 e cs
example : tests check_508530a13f21_37 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第十六条（节选）　鼓励企业依托海外仓，布局集商品展示、仓储物流、售后服务等为一体的国际营销网络和公共服务仓；
政策表述与事项
-/
def check_3fad0a1087d9_16 : Rule := ⟨"", [.encourage], .none, "企业依托海外仓，布局集商品展示、仓储物流、售后服务等为一体的国际营销网络和公共服务仓"⟩
theorem rule_3fad0a1087d9_16 (e : Evidence) (cs : List Claim) :
    review check_3fad0a1087d9_16 e cs = .matchesText ↔ applies check_3fad0a1087d9_16 e cs :=
  matches_iff check_3fad0a1087d9_16 e cs
example : tests check_3fad0a1087d9_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第二十四条（节选）　支持有条件的专业服务机构设立境外分支机构、办事机构和服务网络，扩大跨境服务，加强品牌建设，为企业海外贸易、投资提供专业服务。
政策表述与资格
-/
def check_3fad0a1087d9_24 : Rule := ⟨"", [.support], .qualification "有条件的", "专业服务机构设立境外分支机构、办事机构和服务网络，扩大跨境服务，加强品牌建设，为企业海外贸易、投资提供专业服务"⟩
theorem rule_3fad0a1087d9_24 (e : Evidence) (cs : List Claim) :
    review check_3fad0a1087d9_24 e cs = .matchesText ↔ applies check_3fad0a1087d9_24 e cs :=
  matches_iff check_3fad0a1087d9_24 e cs
example : tests check_3fad0a1087d9_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第三十四条（节选）　鼓励企业承接对外承包工程，扩大设备、服务、技术和标准等出口。
政策表述与事项
-/
def check_3fad0a1087d9_34 : Rule := ⟨"", [.encourage], .none, "企业承接对外承包工程，扩大设备、服务、技术和标准等出口"⟩
theorem rule_3fad0a1087d9_34 (e : Evidence) (cs : List Claim) :
    review check_3fad0a1087d9_34 e cs = .matchesText ↔ applies check_3fad0a1087d9_34 e cs :=
  matches_iff check_3fad0a1087d9_34 e cs
example : tests check_3fad0a1087d9_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第四十八条（节选）　本市支持跨境电子发票相关基础设施建设，促进电子发票国际合作，增强电子发票跨境交互性，推动电子发票在国际贸易中的应用。
政策表述与事项
-/
def check_3fad0a1087d9_48 : Rule := ⟨"本市", [.support], .none, "跨境电子发票相关基础设施建设，促进电子发票国际合作，增强电子发票跨境交互性，推动电子发票在国际贸易中的应用"⟩
theorem rule_3fad0a1087d9_48 (e : Evidence) (cs : List Claim) :
    review check_3fad0a1087d9_48 e cs = .matchesText ↔ applies check_3fad0a1087d9_48 e cs :=
  matches_iff check_3fad0a1087d9_48 e cs
example : tests check_3fad0a1087d9_48 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第十七条（节选）　支持交易、支付、清算、结算、登记、存管、征信等在沪金融基础设施运营机构加强核心技术开发、提升功能，提供定价、风险管理和金融担保品管理等服务，参与国际金融标准和规则制定。
政策表述与事项
-/
def check_7d11432b70f0_17 : Rule := ⟨"", [.support], .none, "交易、支付、清算、结算、登记、存管、征信等在沪金融基础设施运营机构加强核心技术开发、提升功能，提供定价、风险管理和金融担保品管理等服务，参与国际金融标准和规则制定"⟩
theorem rule_7d11432b70f0_17 (e : Evidence) (cs : List Claim) :
    review check_7d11432b70f0_17 e cs = .matchesText ↔ applies check_7d11432b70f0_17 e cs :=
  matches_iff check_7d11432b70f0_17 e cs
example : tests check_7d11432b70f0_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第二十六条（节选）　本市支持区域性股权市场发展，深化挂牌转让和登记托管业务，建设专精特新专板，开展私募股权和创业投资份额转让、认股权综合服务等业务。
政策表述与事项
-/
def check_7d11432b70f0_26 : Rule := ⟨"本市", [.support], .none, "区域性股权市场发展，深化挂牌转让和登记托管业务，建设专精特新专板，开展私募股权和创业投资份额转让、认股权综合服务等业务"⟩
theorem rule_7d11432b70f0_26 (e : Evidence) (cs : List Claim) :
    review check_7d11432b70f0_26 e cs = .matchesText ↔ applies check_7d11432b70f0_26 e cs :=
  matches_iff check_7d11432b70f0_26 e cs
example : tests check_7d11432b70f0_26 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第三十二条（节选）　鼓励产业并购基金推动上市公司吸收合并，提高产业整合效率。
政策表述与事项
-/
def check_7d11432b70f0_32 : Rule := ⟨"", [.encourage], .none, "产业并购基金推动上市公司吸收合并，提高产业整合效率"⟩
theorem rule_7d11432b70f0_32 (e : Evidence) (cs : List Claim) :
    review check_7d11432b70f0_32 e cs = .matchesText ↔ applies check_7d11432b70f0_32 e cs :=
  matches_iff check_7d11432b70f0_32 e cs
example : tests check_7d11432b70f0_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第三十六条（节选）　支持深化供应链票据产品服务功能，扩大供应链票据应用，便利票据贴现。
政策表述与事项
-/
def check_7d11432b70f0_36 : Rule := ⟨"", [.support], .none, "深化供应链票据产品服务功能，扩大供应链票据应用，便利票据贴现"⟩
theorem rule_7d11432b70f0_36 (e : Evidence) (cs : List Claim) :
    review check_7d11432b70f0_36 e cs = .matchesText ↔ applies check_7d11432b70f0_36 e cs :=
  matches_iff check_7d11432b70f0_36 e cs
example : tests check_7d11432b70f0_36 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第五十三条（节选）　本市支持高等院校深化金融相关学科建设，强化产学研用深度融合，完善校企联合培养机制，加快绿色金融、数字金融、资产管理、风险管理等领域的复合型金融人才培养。
政策表述与事项
-/
def check_7d11432b70f0_53 : Rule := ⟨"本市", [.support], .none, "高等院校深化金融相关学科建设，强化产学研用深度融合，完善校企联合培养机制，加快绿色金融、数字金融、资产管理、风险管理等领域的复合型金融人才培养"⟩
theorem rule_7d11432b70f0_53 (e : Evidence) (cs : List Claim) :
    review check_7d11432b70f0_53 e cs = .matchesText ↔ applies check_7d11432b70f0_53 e cs :=
  matches_iff check_7d11432b70f0_53 e cs
example : tests check_7d11432b70f0_53 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第六十一条（节选）　本市支持发展金融信息服务行业，培育和引进具有全球竞争力的金融信息服务机构，提高金融信息服务能力，打造金融信息服务产业链，建设国际金融资讯中心。
政策表述与事项
-/
def check_7d11432b70f0_61 : Rule := ⟨"本市", [.support], .none, "发展金融信息服务行业，培育和引进具有全球竞争力的金融信息服务机构，提高金融信息服务能力，打造金融信息服务产业链，建设国际金融资讯中心"⟩
theorem rule_7d11432b70f0_61 (e : Evidence) (cs : List Claim) :
    review check_7d11432b70f0_61 e cs = .matchesText ↔ applies check_7d11432b70f0_61 e cs :=
  matches_iff check_7d11432b70f0_61 e cs
example : tests check_7d11432b70f0_61 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第十一条（节选）　鼓励企业事业单位、社会组织、个人等各类创新主体积极参与科技创新中心建设，开展创新创业活动。
政策表述与事项
-/
def check_4201e9beaee2_11 : Rule := ⟨"", [.encourage], .none, "企业事业单位、社会组织、个人等各类创新主体积极参与科技创新中心建设，开展创新创业活动"⟩
theorem rule_4201e9beaee2_11 (e : Evidence) (cs : List Claim) :
    review check_4201e9beaee2_11 e cs = .matchesText ↔ applies check_4201e9beaee2_11 e cs :=
  matches_iff check_4201e9beaee2_11 e cs
example : tests check_4201e9beaee2_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第十六条（节选）　鼓励各类科技服务机构创新服务模式，延伸服务链，为科技创新和产业发展提供研究开发、技术转移、检验检测、认证认可、知识产权、科技咨询等专业化服务。
政策表述与事项
-/
def check_4201e9beaee2_16 : Rule := ⟨"", [.encourage], .none, "各类科技服务机构创新服务模式，延伸服务链，为科技创新和产业发展提供研究开发、技术转移、检验检测、认证认可、知识产权、科技咨询等专业化服务"⟩
theorem rule_4201e9beaee2_16 (e : Evidence) (cs : List Claim) :
    review check_4201e9beaee2_16 e cs = .matchesText ↔ applies check_4201e9beaee2_16 e cs :=
  matches_iff check_4201e9beaee2_16 e cs
example : tests check_4201e9beaee2_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第十八条（节选）　鼓励各类创新主体加强协同创新，在前沿科技、重大共性关键技术研究等方面开展联合攻关，推动形成优势互补、成果共享、风险共担的合作机制。
政策表述与事项
-/
def check_4201e9beaee2_18 : Rule := ⟨"", [.encourage], .none, "各类创新主体加强协同创新，在前沿科技、重大共性关键技术研究等方面开展联合攻关，推动形成优势互补、成果共享、风险共担的合作机制"⟩
theorem rule_4201e9beaee2_18 (e : Evidence) (cs : List Claim) :
    review check_4201e9beaee2_18 e cs = .matchesText ↔ applies check_4201e9beaee2_18 e cs :=
  matches_iff check_4201e9beaee2_18 e cs
example : tests check_4201e9beaee2_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第二十条（节选）　支持企业根据市场需求制定创新发展规划，自主开展技术、装备和标准的研发应用。
政策表述与事项
-/
def check_4201e9beaee2_20 : Rule := ⟨"", [.support], .none, "企业根据市场需求制定创新发展规划，自主开展技术、装备和标准的研发应用"⟩
theorem rule_4201e9beaee2_20 (e : Evidence) (cs : List Claim) :
    review check_4201e9beaee2_20 e cs = .matchesText ↔ applies check_4201e9beaee2_20 e cs :=
  matches_iff check_4201e9beaee2_20 e cs
example : tests check_4201e9beaee2_20 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第三十五条（节选）　鼓励科研事业单位和企业以创新创业为导向，加强人才创新意识和创新能力培养，完善产学研用结合的协同育人机制。
政策表述与事项
-/
def check_4201e9beaee2_35 : Rule := ⟨"", [.encourage], .none, "科研事业单位和企业以创新创业为导向，加强人才创新意识和创新能力培养，完善产学研用结合的协同育人机制"⟩
theorem rule_4201e9beaee2_35 (e : Evidence) (cs : List Claim) :
    review check_4201e9beaee2_35 e cs = .matchesText ↔ applies check_4201e9beaee2_35 e cs :=
  matches_iff check_4201e9beaee2_35 e cs
example : tests check_4201e9beaee2_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第三十七条（节选）　鼓励用人单位按照国家和本市有关规定和自身实际，体现品德、能力、业绩导向的要求，完善人才评价要素和评价标准，推行代表性成果评价。
政策表述与事项
-/
def check_4201e9beaee2_37 : Rule := ⟨"", [.encourage], .none, "用人单位按照国家和本市有关规定和自身实际，体现品德、能力、业绩导向的要求，完善人才评价要素和评价标准，推行代表性成果评价"⟩
theorem rule_4201e9beaee2_37 (e : Evidence) (cs : List Claim) :
    review check_4201e9beaee2_37 e cs = .matchesText ↔ applies check_4201e9beaee2_37 e cs :=
  matches_iff check_4201e9beaee2_37 e cs
example : tests check_4201e9beaee2_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第五十四条（节选）　鼓励各类创新主体面向公众开放研发机构、生产设施或者展览场所，开展科学普及活动；
政策表述与事项
-/
def check_4201e9beaee2_54 : Rule := ⟨"", [.encourage], .none, "各类创新主体面向公众开放研发机构、生产设施或者展览场所，开展科学普及活动"⟩
theorem rule_4201e9beaee2_54 (e : Evidence) (cs : List Claim) :
    review check_4201e9beaee2_54 e cs = .matchesText ↔ applies check_4201e9beaee2_54 e cs :=
  matches_iff check_4201e9beaee2_54 e cs
example : tests check_4201e9beaee2_54 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第五十三条（节选）　本市支持数据交易服务机构有序发展，为数据交易提供数据资产、数据合规性、数据质量等第三方评估以及交易撮合、交易代理、专业咨询、数据经纪、数据交付等专业服务。
政策表述与事项
-/
def check_73ae098bb7c2_53 : Rule := ⟨"本市", [.support], .none, "数据交易服务机构有序发展，为数据交易提供数据资产、数据合规性、数据质量等第三方评估以及交易撮合、交易代理、专业咨询、数据经纪、数据交付等专业服务"⟩
theorem rule_73ae098bb7c2_53 (e : Evidence) (cs : List Claim) :
    review check_73ae098bb7c2_53 e cs = .matchesText ↔ applies check_73ae098bb7c2_53 e cs :=
  matches_iff check_73ae098bb7c2_53 e cs
example : tests check_73ae098bb7c2_53 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第六十条（节选）　本市鼓励各类企业开展数据融合应用，加快生产制造、科技研发、金融服务、商贸流通、航运物流、农业等领域的数据赋能，推动产业互联网和消费互联网贯通发展。
政策表述与事项
-/
def check_73ae098bb7c2_60 : Rule := ⟨"本市", [.encourage], .none, "各类企业开展数据融合应用，加快生产制造、科技研发、金融服务、商贸流通、航运物流、农业等领域的数据赋能，推动产业互联网和消费互联网贯通发展"⟩
theorem rule_73ae098bb7c2_60 (e : Evidence) (cs : List Claim) :
    review check_73ae098bb7c2_60 e cs = .matchesText ↔ applies check_73ae098bb7c2_60 e cs :=
  matches_iff check_73ae098bb7c2_60 e cs
example : tests check_73ae098bb7c2_60 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第六十五条（节选）　本市支持浦东新区高水平改革开放、打造社会主义现代化建设引领区，推进数据权属界定、开放共享、交易流通、监督管理等标准制定和系统建设。
政策表述与事项
-/
def check_73ae098bb7c2_65 : Rule := ⟨"本市", [.support], .none, "浦东新区高水平改革开放、打造社会主义现代化建设引领区，推进数据权属界定、开放共享、交易流通、监督管理等标准制定和系统建设"⟩
theorem rule_73ae098bb7c2_65 (e : Evidence) (cs : List Claim) :
    review check_73ae098bb7c2_65 e cs = .matchesText ↔ applies check_73ae098bb7c2_65 e cs :=
  matches_iff check_73ae098bb7c2_65 e cs
example : tests check_73ae098bb7c2_65 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第七十条（节选）　本市支持浦东新区建立算法评价标准体系，推动算法知识产权保护。
政策表述与事项
-/
def check_73ae098bb7c2_70 : Rule := ⟨"本市", [.support], .none, "浦东新区建立算法评价标准体系，推动算法知识产权保护"⟩
theorem rule_73ae098bb7c2_70 (e : Evidence) (cs : List Claim) :
    review check_73ae098bb7c2_70 e cs = .matchesText ↔ applies check_73ae098bb7c2_70 e cs :=
  matches_iff check_73ae098bb7c2_70 e cs
example : tests check_73ae098bb7c2_70 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第七十一条（节选）　本市支持浦东新区加强数据交易相关的数字信任体系建设，创新融合大数据、区块链、零信任等技术，构建数字信任基础设施，保障可信数据交易服务。
政策表述与事项
-/
def check_73ae098bb7c2_71 : Rule := ⟨"本市", [.support], .none, "浦东新区加强数据交易相关的数字信任体系建设，创新融合大数据、区块链、零信任等技术，构建数字信任基础设施，保障可信数据交易服务"⟩
theorem rule_73ae098bb7c2_71 (e : Evidence) (cs : List Claim) :
    review check_73ae098bb7c2_71 e cs = .matchesText ↔ applies check_73ae098bb7c2_71 e cs :=
  matches_iff check_73ae098bb7c2_71 e cs
example : tests check_73ae098bb7c2_71 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第三十条（节选）　本市鼓励公民、法人和其他组织利用其依法收藏的文物设立博物馆，开展社会教育和服务活动。
政策表述与事项
-/
def check_016c7267f7f9_30 : Rule := ⟨"本市", [.encourage], .none, "公民、法人和其他组织利用其依法收藏的文物设立博物馆，开展社会教育和服务活动"⟩
theorem rule_016c7267f7f9_30 (e : Evidence) (cs : List Claim) :
    review check_016c7267f7f9_30 e cs = .matchesText ↔ applies check_016c7267f7f9_30 e cs :=
  matches_iff check_016c7267f7f9_30 e cs
example : tests check_016c7267f7f9_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第三十九条（节选）　鼓励革命史迹、工业遗产、名人故居、近现代代表性建筑等不可移动文物的所有人、使用人，利用文物资源向公众提供公共文化服务。
政策表述与事项
-/
def check_016c7267f7f9_39 : Rule := ⟨"", [.encourage], .none, "革命史迹、工业遗产、名人故居、近现代代表性建筑等不可移动文物的所有人、使用人，利用文物资源向公众提供公共文化服务"⟩
theorem rule_016c7267f7f9_39 (e : Evidence) (cs : List Claim) :
    review check_016c7267f7f9_39 e cs = .matchesText ↔ applies check_016c7267f7f9_39 e cs :=
  matches_iff check_016c7267f7f9_39 e cs
example : tests check_016c7267f7f9_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第二十三条（节选）　鼓励企业制定和实施绿色采购方案，明确绿色采购目标、标准、流程、绿色供应商筛选条件和程序等内容，带动产业链上下游共同实现固体废物等源头减量。
政策表述与事项
-/
def check_041a6a6c507b_23 : Rule := ⟨"", [.encourage], .none, "企业制定和实施绿色采购方案，明确绿色采购目标、标准、流程、绿色供应商筛选条件和程序等内容，带动产业链上下游共同实现固体废物等源头减量"⟩
theorem rule_041a6a6c507b_23 (e : Evidence) (cs : List Claim) :
    review check_041a6a6c507b_23 e cs = .matchesText ↔ applies check_041a6a6c507b_23 e cs :=
  matches_iff check_041a6a6c507b_23 e cs
example : tests check_041a6a6c507b_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第二十四条（节选）　鼓励电子商务、寄递企业与商品生产企业加强上下游协同，设计并应用满足快递物流配送需求的商品包装，推广电子商务快件原装直发，推进产品与快递包装一体化。
政策表述与事项
-/
def check_041a6a6c507b_24 : Rule := ⟨"", [.encourage], .none, "电子商务、寄递企业与商品生产企业加强上下游协同，设计并应用满足快递物流配送需求的商品包装，推广电子商务快件原装直发，推进产品与快递包装一体化"⟩
theorem rule_041a6a6c507b_24 (e : Evidence) (cs : List Claim) :
    review check_041a6a6c507b_24 e cs = .matchesText ↔ applies check_041a6a6c507b_24 e cs :=
  matches_iff check_041a6a6c507b_24 e cs
example : tests check_041a6a6c507b_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第二十六条（节选）　倡导办公场所设立办公设备共享区，实现打印机、复印机、投影仪等设备共享。
政策表述与事项
-/
def check_041a6a6c507b_26 : Rule := ⟨"", [.advocate], .none, "办公场所设立办公设备共享区，实现打印机、复印机、投影仪等设备共享"⟩
theorem rule_041a6a6c507b_26 (e : Evidence) (cs : List Claim) :
    review check_041a6a6c507b_26 e cs = .matchesText ↔ applies check_041a6a6c507b_26 e cs :=
  matches_iff check_041a6a6c507b_26 e cs
example : tests check_041a6a6c507b_26 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第三十一条（节选）　本市引导电子商务、寄递、外卖等行业、企业制定本行业、本企业包装物回收计划，采取有效措施履行包装物回收责任。
政策表述与事项
-/
def check_041a6a6c507b_31 : Rule := ⟨"本市", [.guide], .none, "电子商务、寄递、外卖等行业、企业制定本行业、本企业包装物回收计划，采取有效措施履行包装物回收责任"⟩
theorem rule_041a6a6c507b_31 (e : Evidence) (cs : List Claim) :
    review check_041a6a6c507b_31 e cs = .matchesText ↔ applies check_041a6a6c507b_31 e cs :=
  matches_iff check_041a6a6c507b_31 e cs
example : tests check_041a6a6c507b_31 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第三十六条（节选）　本市支持企业和科研机构加强技术、装备研发和应用，推动工业固体废物高水平利用，推动废旧产品设备精细拆解、复合材料高效解离、有机溶剂再生利用、有价金属清洁提取等固体废物高值化利用。
政策表述与事项
-/
def check_041a6a6c507b_36 : Rule := ⟨"本市", [.support], .none, "企业和科研机构加强技术、装备研发和应用，推动工业固体废物高水平利用，推动废旧产品设备精细拆解、复合材料高效解离、有机溶剂再生利用、有价金属清洁提取等固体废物高值化利用"⟩
theorem rule_041a6a6c507b_36 (e : Evidence) (cs : List Claim) :
    review check_041a6a6c507b_36 e cs = .matchesText ↔ applies check_041a6a6c507b_36 e cs :=
  matches_iff check_041a6a6c507b_36 e cs
example : tests check_041a6a6c507b_36 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第三十八条（节选）　鼓励采取肥料化、饲料化、基料化、燃料化等多种方式，对秸秆、蔬菜废弃物、绿林废弃物进行多元化利用；
政策表述与事项
-/
def check_041a6a6c507b_38 : Rule := ⟨"", [.encourage], .none, "采取肥料化、饲料化、基料化、燃料化等多种方式，对秸秆、蔬菜废弃物、绿林废弃物进行多元化利用"⟩
theorem rule_041a6a6c507b_38 (e : Evidence) (cs : List Claim) :
    review check_041a6a6c507b_38 e cs = .matchesText ↔ applies check_041a6a6c507b_38 e cs :=
  matches_iff check_041a6a6c507b_38 e cs
example : tests check_041a6a6c507b_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第四十条（节选）　支持产业园区建立资源循环利用服务平台，发布园区各企业固体废物相关信息，为产业链上下游企业提供供需撮合等服务。
政策表述与事项
-/
def check_041a6a6c507b_40 : Rule := ⟨"", [.support], .none, "产业园区建立资源循环利用服务平台，发布园区各企业固体废物相关信息，为产业链上下游企业提供供需撮合等服务"⟩
theorem rule_041a6a6c507b_40 (e : Evidence) (cs : List Claim) :
    review check_041a6a6c507b_40 e cs = .matchesText ↔ applies check_041a6a6c507b_40 e cs :=
  matches_iff check_041a6a6c507b_40 e cs
example : tests check_041a6a6c507b_40 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第四十一条（节选）　本市支持固体废物焚烧炉渣和飞灰的资源化利用技术研究和应用，不断降低填埋量。
政策表述与事项
-/
def check_041a6a6c507b_41 : Rule := ⟨"本市", [.support], .none, "固体废物焚烧炉渣和飞灰的资源化利用技术研究和应用，不断降低填埋量"⟩
theorem rule_041a6a6c507b_41 (e : Evidence) (cs : List Claim) :
    review check_041a6a6c507b_41 e cs = .matchesText ↔ applies check_041a6a6c507b_41 e cs :=
  matches_iff check_041a6a6c507b_41 e cs
example : tests check_041a6a6c507b_41 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第十条（节选）　本市支持和鼓励高等学校、科研机构、企业事业单位、社会组织和个人研发无障碍环境建设的技术、产品，加强专利权、著作权、商标权等知识产权的保护，加快成果转化和推广应用。
政策表述与事项
-/
def check_8ffd735b1987_10 : Rule := ⟨"本市", [.support, .encourage], .none, "高等学校、科研机构、企业事业单位、社会组织和个人研发无障碍环境建设的技术、产品，加强专利权、著作权、商标权等知识产权的保护，加快成果转化和推广应用"⟩
theorem rule_8ffd735b1987_10 (e : Evidence) (cs : List Claim) :
    review check_8ffd735b1987_10 e cs = .matchesText ↔ applies check_8ffd735b1987_10 e cs :=
  matches_iff check_8ffd735b1987_10 e cs
example : tests check_8ffd735b1987_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第十一条（节选）　本市鼓励在无障碍环境建设中推广运用绿色低碳技术、产品和服务，促进无障碍环境建设绿色发展。
政策表述与事项
-/
def check_8ffd735b1987_11 : Rule := ⟨"本市", [.encourage], .none, "在无障碍环境建设中推广运用绿色低碳技术、产品和服务，促进无障碍环境建设绿色发展"⟩
theorem rule_8ffd735b1987_11 (e : Evidence) (cs : List Claim) :
    review check_8ffd735b1987_11 e cs = .matchesText ↔ applies check_8ffd735b1987_11 e cs :=
  matches_iff check_8ffd735b1987_11 e cs
example : tests check_8ffd735b1987_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第二十九条（节选）　本市鼓励和支持用人单位开展就业场所无障碍设施建设和改造，为有无障碍需求的员工提供必要的劳动条件和便利。
政策表述与事项
-/
def check_8ffd735b1987_29 : Rule := ⟨"本市", [.encourage, .support], .none, "用人单位开展就业场所无障碍设施建设和改造，为有无障碍需求的员工提供必要的劳动条件和便利"⟩
theorem rule_8ffd735b1987_29 (e : Evidence) (cs : List Claim) :
    review check_8ffd735b1987_29 e cs = .matchesText ↔ applies check_8ffd735b1987_29 e cs :=
  matches_iff check_8ffd735b1987_29 e cs
example : tests check_8ffd735b1987_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第三十四条（节选）　鼓励企业、社会组织自筹资金，完成大中型商场和餐饮、旅馆、旅游等商业服务场所的无障碍设施维修、更新和改造。
政策表述与事项
-/
def check_8ffd735b1987_34 : Rule := ⟨"", [.encourage], .none, "企业、社会组织自筹资金，完成大中型商场和餐饮、旅馆、旅游等商业服务场所的无障碍设施维修、更新和改造"⟩
theorem rule_8ffd735b1987_34 (e : Evidence) (cs : List Claim) :
    review check_8ffd735b1987_34 e cs = .matchesText ↔ applies check_8ffd735b1987_34 e cs :=
  matches_iff check_8ffd735b1987_34 e cs
example : tests check_8ffd735b1987_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第三十九条（节选）　本市鼓励公开出版发行的图书、报刊配备有声、电子、大字、盲文等版本，方便有无障碍需求的社会成员阅读。
政策表述与事项
-/
def check_8ffd735b1987_39 : Rule := ⟨"本市", [.encourage], .none, "公开出版发行的图书、报刊配备有声、电子、大字、盲文等版本，方便有无障碍需求的社会成员阅读"⟩
theorem rule_8ffd735b1987_39 (e : Evidence) (cs : List Claim) :
    review check_8ffd735b1987_39 e cs = .matchesText ↔ applies check_8ffd735b1987_39 e cs :=
  matches_iff check_8ffd735b1987_39 e cs
example : tests check_8ffd735b1987_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第四十二条（节选）　本市鼓励音视频以及多媒体设备、智能移动终端设备、电信终端设备制造者，开展相关设备研发和改造，推动技术和产品具备语音、大字等无障碍功能。
政策表述与事项
-/
def check_8ffd735b1987_42 : Rule := ⟨"本市", [.encourage], .none, "音视频以及多媒体设备、智能移动终端设备、电信终端设备制造者，开展相关设备研发和改造，推动技术和产品具备语音、大字等无障碍功能"⟩
theorem rule_8ffd735b1987_42 (e : Evidence) (cs : List Claim) :
    review check_8ffd735b1987_42 e cs = .matchesText ↔ applies check_8ffd735b1987_42 e cs :=
  matches_iff check_8ffd735b1987_42 e cs
example : tests check_8ffd735b1987_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第五十四条（节选）　本市鼓励和支持服务于残疾人、老年人等听力、言语、视力障碍人群的无障碍信息服务平台建设，为有无障碍需求的社会成员提供远程实时无障碍信息服务。
政策表述与事项
-/
def check_8ffd735b1987_54 : Rule := ⟨"本市", [.encourage, .support], .none, "服务于残疾人、老年人等听力、言语、视力障碍人群的无障碍信息服务平台建设，为有无障碍需求的社会成员提供远程实时无障碍信息服务"⟩
theorem rule_8ffd735b1987_54 (e : Evidence) (cs : List Claim) :
    review check_8ffd735b1987_54 e cs = .matchesText ↔ applies check_8ffd735b1987_54 e cs :=
  matches_iff check_8ffd735b1987_54 e cs
example : tests check_8ffd735b1987_54 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第六十四条（节选）　鼓励保险业金融机构提供产品责任保险、公众责任保险等险种，为无障碍环境建设相关主体提供保障。
政策表述与事项
-/
def check_8ffd735b1987_64 : Rule := ⟨"", [.encourage], .none, "保险业金融机构提供产品责任保险、公众责任保险等险种，为无障碍环境建设相关主体提供保障"⟩
theorem rule_8ffd735b1987_64 (e : Evidence) (cs : List Claim) :
    review check_8ffd735b1987_64 e cs = .matchesText ↔ applies check_8ffd735b1987_64 e cs :=
  matches_iff check_8ffd735b1987_64 e cs
example : tests check_8ffd735b1987_64 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市服务办好中国国际进口博览会条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979ed34d6c9f
原文节选
第十四条（节选）　鼓励进口博览会参展单位、服务单位使用节能降耗器材设备、绿色原材料和低碳环保技术等，促进会展设备、设施循环利用。
政策表述与事项
-/
def check_ef47906d77e0_14 : Rule := ⟨"", [.encourage], .none, "进口博览会参展单位、服务单位使用节能降耗器材设备、绿色原材料和低碳环保技术等，促进会展设备、设施循环利用"⟩
theorem rule_ef47906d77e0_14 (e : Evidence) (cs : List Claim) :
    review check_ef47906d77e0_14 e cs = .matchesText ↔ applies check_ef47906d77e0_14 e cs :=
  matches_iff check_ef47906d77e0_14 e cs
example : tests check_ef47906d77e0_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市服务办好中国国际进口博览会条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979ed34d6c9f
原文节选
第三十四条（节选）　本市支持参加进口博览会的具有国际影响力的品牌和在进口博览会进行全球首发、首展的新品进入国内市场，发展智慧零售、跨界零售、绿色零售等新业态，助力上海国际消费中心城市建设。
政策表述与事项
-/
def check_ef47906d77e0_34 : Rule := ⟨"本市", [.support], .none, "参加进口博览会的具有国际影响力的品牌和在进口博览会进行全球首发、首展的新品进入国内市场，发展智慧零售、跨界零售、绿色零售等新业态，助力上海国际消费中心城市建设"⟩
theorem rule_ef47906d77e0_34 (e : Evidence) (cs : List Claim) :
    review check_ef47906d77e0_34 e cs = .matchesText ↔ applies check_ef47906d77e0_34 e cs :=
  matches_iff check_ef47906d77e0_34 e cs
example : tests check_ef47906d77e0_34 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第十四条（节选）　鼓励和支持未成年人参加家庭劳动以及各类积极健康的文体活动、社会交往活动，共同参与社会公益活动。
政策表述与事项
-/
def check_c997d5bb5253_14 : Rule := ⟨"", [.encourage, .support], .none, "未成年人参加家庭劳动以及各类积极健康的文体活动、社会交往活动，共同参与社会公益活动"⟩
theorem rule_c997d5bb5253_14 (e : Evidence) (cs : List Claim) :
    review check_c997d5bb5253_14 e cs = .matchesText ↔ applies check_c997d5bb5253_14 e cs :=
  matches_iff check_c997d5bb5253_14 e cs
example : tests check_c997d5bb5253_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第三十四条（节选）　鼓励学校设置社会工作专门技术岗位或者引入专业社会工作者，参与家庭教育指导、学生心理或者行为干预和教育转化等工作，为未成年学生提供专业化、个性化指导和服务。
政策表述与事项
-/
def check_c997d5bb5253_34 : Rule := ⟨"", [.encourage], .none, "学校设置社会工作专门技术岗位或者引入专业社会工作者，参与家庭教育指导、学生心理或者行为干预和教育转化等工作，为未成年学生提供专业化、个性化指导和服务"⟩
theorem rule_c997d5bb5253_34 (e : Evidence) (cs : List Claim) :
    review check_c997d5bb5253_34 e cs = .matchesText ↔ applies check_c997d5bb5253_34 e cs :=
  matches_iff check_c997d5bb5253_34 e cs
example : tests check_c997d5bb5253_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第三十六条（节选）　本市鼓励、支持和引导人民团体、企业事业单位、社会组织以及其他组织和个人，开展有利于未成年人健康成长的社会活动和服务。
政策表述与事项
-/
def check_c997d5bb5253_36 : Rule := ⟨"本市", [.encourage, .support, .guide], .none, "人民团体、企业事业单位、社会组织以及其他组织和个人，开展有利于未成年人健康成长的社会活动和服务"⟩
theorem rule_c997d5bb5253_36 (e : Evidence) (cs : List Claim) :
    review check_c997d5bb5253_36 e cs = .matchesText ↔ applies check_c997d5bb5253_36 e cs :=
  matches_iff check_c997d5bb5253_36 e cs
example : tests check_c997d5bb5253_36 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第三十九条（节选）　鼓励公共文化体育设施根据自身功能、特点，开设未成年人专场，为未成年人主题教育、社会实践、体育锻炼等提供有针对性的服务。
政策表述与事项
-/
def check_c997d5bb5253_39 : Rule := ⟨"", [.encourage], .none, "公共文化体育设施根据自身功能、特点，开设未成年人专场，为未成年人主题教育、社会实践、体育锻炼等提供有针对性的服务"⟩
theorem rule_c997d5bb5253_39 (e : Evidence) (cs : List Claim) :
    review check_c997d5bb5253_39 e cs = .matchesText ↔ applies check_c997d5bb5253_39 e cs :=
  matches_iff check_c997d5bb5253_39 e cs
example : tests check_c997d5bb5253_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第四十条（节选）　本市鼓励创作、出版、发行、展出、演出、播放适合未成年人特点，有利于未成年人身心健康的图书、报刊、影视节目、文艺节目、音像制品、电子出版物和其他精神文化产品。
政策表述与事项
-/
def check_c997d5bb5253_40 : Rule := ⟨"本市", [.encourage], .none, "创作、出版、发行、展出、演出、播放适合未成年人特点，有利于未成年人身心健康的图书、报刊、影视节目、文艺节目、音像制品、电子出版物和其他精神文化产品"⟩
theorem rule_c997d5bb5253_40 (e : Evidence) (cs : List Claim) :
    review check_c997d5bb5253_40 e cs = .matchesText ↔ applies check_c997d5bb5253_40 e cs :=
  matches_iff check_c997d5bb5253_40 e cs
example : tests check_c997d5bb5253_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第七十四条（节选）　鼓励和支持有关社会组织、社会工作者、志愿者参与国家机关的未成年人保护工作，为未成年人心理干预、法律服务、法律援助、个案帮扶、社会调查、社会观护、教育矫治、社区矫正、家庭教育指导、家庭监护能力评估及收养评估等提供专业服务。
政策表述与事项
-/
def check_c997d5bb5253_74 : Rule := ⟨"", [.encourage, .support], .none, "有关社会组织、社会工作者、志愿者参与国家机关的未成年人保护工作，为未成年人心理干预、法律服务、法律援助、个案帮扶、社会调查、社会观护、教育矫治、社区矫正、家庭教育指导、家庭监护能力评估及收养评估等提供专业服务"⟩
theorem rule_c997d5bb5253_74 (e : Evidence) (cs : List Claim) :
    review check_c997d5bb5253_74 e cs = .matchesText ↔ applies check_c997d5bb5253_74 e cs :=
  matches_iff check_c997d5bb5253_74 e cs
example : tests check_c997d5bb5253_74 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市标准化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
原文节选
第六条（节选）　鼓励企业、社会团体和教育、科研机构等根据本单位实际，将参与标准制定情况纳入个人职称评价指标，作为申报专业技术资格的业绩成果。
政策表述与事项
-/
def check_d4b3f4024383_6 : Rule := ⟨"", [.encourage], .none, "企业、社会团体和教育、科研机构等根据本单位实际，将参与标准制定情况纳入个人职称评价指标，作为申报专业技术资格的业绩成果"⟩
theorem rule_d4b3f4024383_6 (e : Evidence) (cs : List Claim) :
    review check_d4b3f4024383_6 e cs = .matchesText ↔ applies check_d4b3f4024383_6 e cs :=
  matches_iff check_d4b3f4024383_6 e cs
example : tests check_d4b3f4024383_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市标准化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
原文节选
第二十二条（节选）　鼓励企业主动接受社会监督，向社会公开其企业标准的实施情况以及相关检测报告、认证证书等验证信息。
政策表述与事项
-/
def check_d4b3f4024383_22 : Rule := ⟨"", [.encourage], .none, "企业主动接受社会监督，向社会公开其企业标准的实施情况以及相关检测报告、认证证书等验证信息"⟩
theorem rule_d4b3f4024383_22 (e : Evidence) (cs : List Claim) :
    review check_d4b3f4024383_22 e cs = .matchesText ↔ applies check_d4b3f4024383_22 e cs :=
  matches_iff check_d4b3f4024383_22 e cs
example : tests check_d4b3f4024383_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第五条（节选）　本市鼓励和支持档案科学研究和技术创新，促进科技成果和区块链、大数据、人工智能等信息技术在档案收集、整理、保护、利用、信息化建设等方面的转化和应用，推动档案科技进步。
政策表述与事项
-/
def check_d5645e67f5b6_5 : Rule := ⟨"本市", [.encourage, .support], .none, "档案科学研究和技术创新，促进科技成果和区块链、大数据、人工智能等信息技术在档案收集、整理、保护、利用、信息化建设等方面的转化和应用，推动档案科技进步"⟩
theorem rule_d5645e67f5b6_5 (e : Evidence) (cs : List Claim) :
    review check_d5645e67f5b6_5 e cs = .matchesText ↔ applies check_d5645e67f5b6_5 e cs :=
  matches_iff check_d5645e67f5b6_5 e cs
example : tests check_d5645e67f5b6_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第七条（节选）　鼓励和支持参与国际档案专业组织和友好交流活动，加强档案领域国际合作。
政策表述与事项
-/
def check_d5645e67f5b6_7 : Rule := ⟨"", [.encourage, .support], .none, "参与国际档案专业组织和友好交流活动，加强档案领域国际合作"⟩
theorem rule_d5645e67f5b6_7 (e : Evidence) (cs : List Claim) :
    review check_d5645e67f5b6_7 e cs = .matchesText ↔ applies check_d5645e67f5b6_7 e cs :=
  matches_iff check_d5645e67f5b6_7 e cs
example : tests check_d5645e67f5b6_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第十九条（节选）　鼓励和支持档案馆征集、收购重要、珍贵的档案，通过口述历史等方式采录档案资料。
政策表述与事项
-/
def check_d5645e67f5b6_19 : Rule := ⟨"", [.encourage, .support], .none, "档案馆征集、收购重要、珍贵的档案，通过口述历史等方式采录档案资料"⟩
theorem rule_d5645e67f5b6_19 (e : Evidence) (cs : List Claim) :
    review check_d5645e67f5b6_19 e cs = .matchesText ↔ applies check_d5645e67f5b6_19 e cs :=
  matches_iff check_d5645e67f5b6_19 e cs
example : tests check_d5645e67f5b6_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第三十条（节选）　鼓励档案形成单位或者保管单位为社会利用档案创造条件，提供服务。
政策表述与事项
-/
def check_d5645e67f5b6_30 : Rule := ⟨"", [.encourage], .none, "档案形成单位或者保管单位为社会利用档案创造条件，提供服务"⟩
theorem rule_d5645e67f5b6_30 (e : Evidence) (cs : List Claim) :
    review check_d5645e67f5b6_30 e cs = .matchesText ↔ applies check_d5645e67f5b6_30 e cs :=
  matches_iff check_d5645e67f5b6_30 e cs
example : tests check_d5645e67f5b6_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第四十七条（节选）　鼓励和支持档案馆以及机关、团体、企业事业单位和其他组织推进传统载体档案数字化工作，逐步提高传统载体档案数字化比重。
政策表述与事项
-/
def check_d5645e67f5b6_47 : Rule := ⟨"", [.encourage, .support], .none, "档案馆以及机关、团体、企业事业单位和其他组织推进传统载体档案数字化工作，逐步提高传统载体档案数字化比重"⟩
theorem rule_d5645e67f5b6_47 (e : Evidence) (cs : List Claim) :
    review check_d5645e67f5b6_47 e cs = .matchesText ↔ applies check_d5645e67f5b6_47 e cs :=
  matches_iff check_d5645e67f5b6_47 e cs
example : tests check_d5645e67f5b6_47 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
原文节选
第十四条（节选）　鼓励检验检测机构投保机构责任保险和人员职业责任保险，提高检验检测机构的赔付能力和风险抵御水平。
政策表述与事项
-/
def check_7efc45a17005_14 : Rule := ⟨"", [.encourage], .none, "检验检测机构投保机构责任保险和人员职业责任保险，提高检验检测机构的赔付能力和风险抵御水平"⟩
theorem rule_7efc45a17005_14 (e : Evidence) (cs : List Claim) :
    review check_7efc45a17005_14 e cs = .matchesText ↔ applies check_7efc45a17005_14 e cs :=
  matches_iff check_7efc45a17005_14 e cs
example : tests check_7efc45a17005_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第七条（节选）　本市鼓励和支持母婴保健领域的宣传、教育、科研工作，普及母婴保健科学知识，推广先进、实用的母婴保健技术。
政策表述与事项
-/
def check_014077948906_7 : Rule := ⟨"本市", [.encourage, .support], .none, "母婴保健领域的宣传、教育、科研工作，普及母婴保健科学知识，推广先进、实用的母婴保健技术"⟩
theorem rule_014077948906_7 (e : Evidence) (cs : List Claim) :
    review check_014077948906_7 e cs = .matchesText ↔ applies check_014077948906_7 e cs :=
  matches_iff check_014077948906_7 e cs
example : tests check_014077948906_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第十七条（节选）　支持民营经济组织在战略性新兴产业、未来产业等领域投资和创业，培育壮大专精特新企业、独角兽企业、瞪羚企业等高成长企业和领军企业；
政策表述与事项
-/
def check_c452535b2b0c_17 : Rule := ⟨"", [.support], .none, "民营经济组织在战略性新兴产业、未来产业等领域投资和创业，培育壮大专精特新企业、独角兽企业、瞪羚企业等高成长企业和领军企业"⟩
theorem rule_c452535b2b0c_17 (e : Evidence) (cs : List Claim) :
    review check_c452535b2b0c_17 e cs = .matchesText ↔ applies check_c452535b2b0c_17 e cs :=
  matches_iff check_c452535b2b0c_17 e cs
example : tests check_c452535b2b0c_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第二十七条（节选）　鼓励供应链核心企业充分利用区块链技术完善供应链管理，提升供应链链上民营经济组织融资的可获得性，防范金融风险。
政策表述与事项
-/
def check_c452535b2b0c_27 : Rule := ⟨"", [.encourage], .none, "供应链核心企业充分利用区块链技术完善供应链管理，提升供应链链上民营经济组织融资的可获得性，防范金融风险"⟩
theorem rule_c452535b2b0c_27 (e : Evidence) (cs : List Claim) :
    review check_c452535b2b0c_27 e cs = .matchesText ↔ applies check_c452535b2b0c_27 e cs :=
  matches_iff check_c452535b2b0c_27 e cs
example : tests check_c452535b2b0c_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第二十八条（节选）　支持金融机构开发优质科技金融产品，扩大知识产权质押融资规模，通过科技贷款、科技债券、科技保险等多种渠道，为科技型民营经济组织提供全生命周期金融服务。
政策表述与事项
-/
def check_c452535b2b0c_28 : Rule := ⟨"", [.support], .none, "金融机构开发优质科技金融产品，扩大知识产权质押融资规模，通过科技贷款、科技债券、科技保险等多种渠道，为科技型民营经济组织提供全生命周期金融服务"⟩
theorem rule_c452535b2b0c_28 (e : Evidence) (cs : List Claim) :
    review check_c452535b2b0c_28 e cs = .matchesText ↔ applies check_c452535b2b0c_28 e cs :=
  matches_iff check_c452535b2b0c_28 e cs
example : tests check_c452535b2b0c_28 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第三十一条（节选）　本市支持征信机构为民营经济组织融资提供多元化征信产品和服务，满足更多场景的应用需求。
政策表述与事项
-/
def check_c452535b2b0c_31 : Rule := ⟨"本市", [.support], .none, "征信机构为民营经济组织融资提供多元化征信产品和服务，满足更多场景的应用需求"⟩
theorem rule_c452535b2b0c_31 (e : Evidence) (cs : List Claim) :
    review check_c452535b2b0c_31 e cs = .matchesText ↔ applies check_c452535b2b0c_31 e cs :=
  matches_iff check_c452535b2b0c_31 e cs
example : tests check_c452535b2b0c_31 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第三十二条（节选）　本市鼓励、支持民营经济组织提升科技创新能力，在推进国际科技创新中心建设、培育发展新质生产力、建设现代化产业体系中积极发挥作用。
政策表述与事项
-/
def check_c452535b2b0c_32 : Rule := ⟨"本市", [.encourage, .support], .none, "民营经济组织提升科技创新能力，在推进国际科技创新中心建设、培育发展新质生产力、建设现代化产业体系中积极发挥作用"⟩
theorem rule_c452535b2b0c_32 (e : Evidence) (cs : List Claim) :
    review check_c452535b2b0c_32 e cs = .matchesText ↔ applies check_c452535b2b0c_32 e cs :=
  matches_iff check_c452535b2b0c_32 e cs
example : tests check_c452535b2b0c_32 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第三十六条（节选）　本市支持民营经济组织依法参与数字化、智能化共性技术研发和数据要素市场建设，依法合理使用数据。
政策表述与事项
-/
def check_c452535b2b0c_36 : Rule := ⟨"本市", [.support], .none, "民营经济组织依法参与数字化、智能化共性技术研发和数据要素市场建设，依法合理使用数据"⟩
theorem rule_c452535b2b0c_36 (e : Evidence) (cs : List Claim) :
    review check_c452535b2b0c_36 e cs = .matchesText ↔ applies check_c452535b2b0c_36 e cs :=
  matches_iff check_c452535b2b0c_36 e cs
example : tests check_c452535b2b0c_36 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第三十七条（节选）　本市支持民营经济组织加强新技术应用，在重大工程、重大活动、重大项目等方面开展新技术、新产品、新服务、新模式的应用试验，推动应用场景创新成果的产业孵化和推广应用。
政策表述与事项
-/
def check_c452535b2b0c_37 : Rule := ⟨"本市", [.support], .none, "民营经济组织加强新技术应用，在重大工程、重大活动、重大项目等方面开展新技术、新产品、新服务、新模式的应用试验，推动应用场景创新成果的产业孵化和推广应用"⟩
theorem rule_c452535b2b0c_37 (e : Evidence) (cs : List Claim) :
    review check_c452535b2b0c_37 e cs = .matchesText ↔ applies check_c452535b2b0c_37 e cs :=
  matches_iff check_c452535b2b0c_37 e cs
example : tests check_c452535b2b0c_37 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第三十九条（节选）　本市支持民营经济组织加强知识产权合规管理标准建设，开展知识产权共享保护，遵循市场规则建设运营重点产业专利池，探索知识产权开源共享新模式。
政策表述与事项
-/
def check_c452535b2b0c_39 : Rule := ⟨"本市", [.support], .none, "民营经济组织加强知识产权合规管理标准建设，开展知识产权共享保护，遵循市场规则建设运营重点产业专利池，探索知识产权开源共享新模式"⟩
theorem rule_c452535b2b0c_39 (e : Evidence) (cs : List Claim) :
    review check_c452535b2b0c_39 e cs = .matchesText ↔ applies check_c452535b2b0c_39 e cs :=
  matches_iff check_c452535b2b0c_39 e cs
example : tests check_c452535b2b0c_39 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第四十条（节选）　引导民营经济组织将科技创新成果转化为企业标准；
政策表述与事项
-/
def check_c452535b2b0c_40 : Rule := ⟨"", [.guide], .none, "民营经济组织将科技创新成果转化为企业标准"⟩
theorem rule_c452535b2b0c_40 (e : Evidence) (cs : List Claim) :
    review check_c452535b2b0c_40 e cs = .matchesText ↔ applies check_c452535b2b0c_40 e cs :=
  matches_iff check_c452535b2b0c_40 e cs
example : tests check_c452535b2b0c_40 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第四十九条（节选）　鼓励金融、法律、会计、税务、咨询、知识产权等专业服务机构开展全球化布局，拓展跨境服务功能，为民营经济组织提供市场化、专业化、国际化服务。
政策表述与事项
-/
def check_c452535b2b0c_49 : Rule := ⟨"", [.encourage], .none, "金融、法律、会计、税务、咨询、知识产权等专业服务机构开展全球化布局，拓展跨境服务功能，为民营经济组织提供市场化、专业化、国际化服务"⟩
theorem rule_c452535b2b0c_49 (e : Evidence) (cs : List Claim) :
    review check_c452535b2b0c_49 e cs = .matchesText ↔ applies check_c452535b2b0c_49 e cs :=
  matches_iff check_c452535b2b0c_49 e cs
example : tests check_c452535b2b0c_49 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第六十条（节选）　本市支持高等学校、职业院校、科研院所以及各类职业技能培训机构等与民营经济组织合作，培育符合产业高质量发展需求的专业人才和产业工人。
政策表述与事项
-/
def check_c452535b2b0c_60 : Rule := ⟨"本市", [.support], .none, "高等学校、职业院校、科研院所以及各类职业技能培训机构等与民营经济组织合作，培育符合产业高质量发展需求的专业人才和产业工人"⟩
theorem rule_c452535b2b0c_60 (e : Evidence) (cs : List Claim) :
    review check_c452535b2b0c_60 e cs = .matchesText ↔ applies check_c452535b2b0c_60 e cs :=
  matches_iff check_c452535b2b0c_60 e cs
example : tests check_c452535b2b0c_60 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第八条（节选）　本市鼓励学校开展气象科普教育，组织相关实践活动，与相关科研院所、科普场馆、科学技术社团合作开展气象科普活动。
政策表述与事项
-/
def check_3d1bc764b829_8 : Rule := ⟨"本市", [.encourage], .none, "学校开展气象科普教育，组织相关实践活动，与相关科研院所、科普场馆、科学技术社团合作开展气象科普活动"⟩
theorem rule_3d1bc764b829_8 (e : Evidence) (cs : List Claim) :
    review check_3d1bc764b829_8 e cs = .matchesText ↔ applies check_3d1bc764b829_8 e cs :=
  matches_iff check_3d1bc764b829_8 e cs
example : tests check_3d1bc764b829_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9
原文节选
第八条（节选）　本市鼓励和支持用于水上搜救的新技术、新装备的研发和应用，提高水上搜救能力和水平。
政策表述与事项
-/
def check_c2f81e80b2e6_8 : Rule := ⟨"本市", [.encourage, .support], .none, "用于水上搜救的新技术、新装备的研发和应用，提高水上搜救能力和水平"⟩
theorem rule_c2f81e80b2e6_8 (e : Evidence) (cs : List Claim) :
    review check_c2f81e80b2e6_8 e cs = .matchesText ↔ applies check_c2f81e80b2e6_8 e cs :=
  matches_iff check_c2f81e80b2e6_8 e cs
example : tests check_c2f81e80b2e6_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9
原文节选
第二十一条（节选）　鼓励海事管理机构和其他有关部门开展与相关国际救援组织、周边国家水上搜救机构的交流合作，学习借鉴国际先进理念、技术和经验。
政策表述与事项
-/
def check_c2f81e80b2e6_21 : Rule := ⟨"", [.encourage], .none, "海事管理机构和其他有关部门开展与相关国际救援组织、周边国家水上搜救机构的交流合作，学习借鉴国际先进理念、技术和经验"⟩
theorem rule_c2f81e80b2e6_21 (e : Evidence) (cs : List Claim) :
    review check_c2f81e80b2e6_21 e cs = .matchesText ↔ applies check_c2f81e80b2e6_21 e cs :=
  matches_iff check_c2f81e80b2e6_21 e cs
example : tests check_c2f81e80b2e6_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第四条（节选）　本市倡导节约适度、绿色低碳、文明健康的消费模式，反对浪费，推进可持续消费。
政策表述与事项
-/
def check_f4f5dee5a30b_4 : Rule := ⟨"本市", [.advocate], .none, "节约适度、绿色低碳、文明健康的消费模式，反对浪费，推进可持续消费"⟩
theorem rule_f4f5dee5a30b_4 (e : Evidence) (cs : List Claim) :
    review check_f4f5dee5a30b_4 e cs = .matchesText ↔ applies check_f4f5dee5a30b_4 e cs :=
  matches_iff check_f4f5dee5a30b_4 e cs
example : tests check_f4f5dee5a30b_4 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第五十四条（节选）　鼓励依法成立的其他消费者组织开展或者资助消费者权益保护公益项目和研究交流活动，资助或者救助权益受到侵害的消费者等。
政策表述与事项
-/
def check_f4f5dee5a30b_54 : Rule := ⟨"", [.encourage], .none, "依法成立的其他消费者组织开展或者资助消费者权益保护公益项目和研究交流活动，资助或者救助权益受到侵害的消费者等"⟩
theorem rule_f4f5dee5a30b_54 (e : Evidence) (cs : List Claim) :
    review check_f4f5dee5a30b_54 e cs = .matchesText ↔ applies check_f4f5dee5a30b_54 e cs :=
  matches_iff check_f4f5dee5a30b_54 e cs
example : tests check_f4f5dee5a30b_54 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市漕河泾新兴技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc907042cc9
原文节选
第十一条（节选）　鼓励在开发区内投资举办旨在推广应用新兴技术及其产品项目的设计、开发、中试、制造服务的企业事业单位，新兴技术创新发明中心，以及与发展新兴技术工业相关的加工装配出口、进口替代企业。
政策表述与事项
-/
def check_572b20767c6d_11 : Rule := ⟨"", [.encourage], .none, "在开发区内投资举办旨在推广应用新兴技术及其产品项目的设计、开发、中试、制造服务的企业事业单位，新兴技术创新发明中心，以及与发展新兴技术工业相关的加工装配出口、进口替代企业"⟩
theorem rule_572b20767c6d_11 (e : Evidence) (cs : List Claim) :
    review check_572b20767c6d_11 e cs = .matchesText ↔ applies check_572b20767c6d_11 e cs :=
  matches_iff check_572b20767c6d_11 e cs
example : tests check_572b20767c6d_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第八条（节选）　鼓励和支持燃气企业运用大数据、物联网、人工智能等现代信息技术，推进智慧燃气建设，提升燃气供应、服务和安全管理的智能化水平。
政策表述与事项
-/
def check_177d5a71248a_8 : Rule := ⟨"", [.encourage, .support], .none, "燃气企业运用大数据、物联网、人工智能等现代信息技术，推进智慧燃气建设，提升燃气供应、服务和安全管理的智能化水平"⟩
theorem rule_177d5a71248a_8 (e : Evidence) (cs : List Claim) :
    review check_177d5a71248a_8 e cs = .matchesText ↔ applies check_177d5a71248a_8 e cs :=
  matches_iff check_177d5a71248a_8 e cs
example : tests check_177d5a71248a_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第九条（节选）　鼓励和支持相关企业、科研机构、高等院校等开展燃气安全、节能环保、智能化管理等方面的科学技术研究，推广使用安全、智能、低碳、高效的燃气新技术、新工艺、新设备和新产品，推进产学研用深度融合。
政策表述与事项
-/
def check_177d5a71248a_9 : Rule := ⟨"", [.encourage, .support], .none, "相关企业、科研机构、高等院校等开展燃气安全、节能环保、智能化管理等方面的科学技术研究，推广使用安全、智能、低碳、高效的燃气新技术、新工艺、新设备和新产品，推进产学研用深度融合"⟩
theorem rule_177d5a71248a_9 (e : Evidence) (cs : List Claim) :
    review check_177d5a71248a_9 e cs = .matchesText ↔ applies check_177d5a71248a_9 e cs :=
  matches_iff check_177d5a71248a_9 e cs
example : tests check_177d5a71248a_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文节选
第二十四条（节选）　倡导市民科学合理使用电子产品，减少过度使用电子产品对健康的影响。
政策表述与事项
-/
def check_998b11a0c8b4_24 : Rule := ⟨"", [.advocate], .none, "市民科学合理使用电子产品，减少过度使用电子产品对健康的影响"⟩
theorem rule_998b11a0c8b4_24 (e : Evidence) (cs : List Claim) :
    review check_998b11a0c8b4_24 e cs = .matchesText ↔ applies check_998b11a0c8b4_24 e cs :=
  matches_iff check_998b11a0c8b4_24 e cs
example : tests check_998b11a0c8b4_24 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f541bbcdc55fc
原文节选
第十四条（节选）　本市鼓励国家工作人员、现役军人和高等学校在校学生率先献血，为树立社会新风尚作表率。
政策表述与事项
-/
def check_467b73f31d73_14 : Rule := ⟨"本市", [.encourage], .none, "国家工作人员、现役军人和高等学校在校学生率先献血，为树立社会新风尚作表率"⟩
theorem rule_467b73f31d73_14 (e : Evidence) (cs : List Claim) :
    review check_467b73f31d73_14 e cs = .matchesText ↔ applies check_467b73f31d73_14 e cs :=
  matches_iff check_467b73f31d73_14 e cs
example : tests check_467b73f31d73_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第二十六条（节选）　本市鼓励企业对产品设计、原料采购、制造、销售、物流、回收和再利用等各个环节实施绿色改造，提升全产业链的污染预防和控制水平。
政策表述与事项
-/
def check_5065a928fc91_26 : Rule := ⟨"本市", [.encourage], .none, "企业对产品设计、原料采购、制造、销售、物流、回收和再利用等各个环节实施绿色改造，提升全产业链的污染预防和控制水平"⟩
theorem rule_5065a928fc91_26 (e : Evidence) (cs : List Claim) :
    review check_5065a928fc91_26 e cs = .matchesText ↔ applies check_5065a928fc91_26 e cs :=
  matches_iff check_5065a928fc91_26 e cs
example : tests check_5065a928fc91_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第三十二条（节选）　本市鼓励和引导塑料制品绿色设计，推广应用可循环、易回收、可再生利用的替代产品，减少使用一次性塑料制品。
政策表述与事项
-/
def check_5065a928fc91_32 : Rule := ⟨"本市", [.encourage, .guide], .none, "塑料制品绿色设计，推广应用可循环、易回收、可再生利用的替代产品，减少使用一次性塑料制品"⟩
theorem rule_5065a928fc91_32 (e : Evidence) (cs : List Claim) :
    review check_5065a928fc91_32 e cs = .matchesText ↔ applies check_5065a928fc91_32 e cs :=
  matches_iff check_5065a928fc91_32 e cs
example : tests check_5065a928fc91_32 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第三十七条（节选）　鼓励生产者、销售者通过自主回收、联合回收或者委托回收等模式，提高废弃产品和包装物的回收再利用率。
政策表述与事项
-/
def check_247de5fb2342_37 : Rule := ⟨"", [.encourage], .none, "生产者、销售者通过自主回收、联合回收或者委托回收等模式，提高废弃产品和包装物的回收再利用率"⟩
theorem rule_247de5fb2342_37 (e : Evidence) (cs : List Claim) :
    review check_247de5fb2342_37 e cs = .matchesText ↔ applies check_247de5fb2342_37 e cs :=
  matches_iff check_247de5fb2342_37 e cs
example : tests check_247de5fb2342_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第四十四条（节选）　鼓励和引导各类市场主体参与生活垃圾源头减量和分类投放、收集、运输、处置以及资源化利用等活动。
政策表述与事项
-/
def check_247de5fb2342_44 : Rule := ⟨"", [.encourage, .guide], .none, "各类市场主体参与生活垃圾源头减量和分类投放、收集、运输、处置以及资源化利用等活动"⟩
theorem rule_247de5fb2342_44 (e : Evidence) (cs : List Claim) :
    review check_247de5fb2342_44 e cs = .matchesText ↔ applies check_247de5fb2342_44 e cs :=
  matches_iff check_247de5fb2342_44 e cs
example : tests check_247de5fb2342_44 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第四十三条（节选）　鼓励公证机构创新公证证明和公证服务方式，依托电子签名、数据加密、区块链等技术，提供原创作品保护、知识产权维权取证等公证服务。
政策表述与事项
-/
def check_e20ebd3c05f8_43 : Rule := ⟨"", [.encourage], .none, "公证机构创新公证证明和公证服务方式，依托电子签名、数据加密、区块链等技术，提供原创作品保护、知识产权维权取证等公证服务"⟩
theorem rule_e20ebd3c05f8_43 (e : Evidence) (cs : List Claim) :
    review check_e20ebd3c05f8_43 e cs = .matchesText ↔ applies check_e20ebd3c05f8_43 e cs :=
  matches_iff check_e20ebd3c05f8_43 e cs
example : tests check_e20ebd3c05f8_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第四十四条（节选）　支持重点行业、企业建立知识产权海外维权联盟，促进联盟成员在知识产权保护领域的交流与合作。
政策表述与事项
-/
def check_e20ebd3c05f8_44 : Rule := ⟨"", [.support], .none, "重点行业、企业建立知识产权海外维权联盟，促进联盟成员在知识产权保护领域的交流与合作"⟩
theorem rule_e20ebd3c05f8_44 (e : Evidence) (cs : List Claim) :
    review check_e20ebd3c05f8_44 e cs = .matchesText ↔ applies check_e20ebd3c05f8_44 e cs :=
  matches_iff check_e20ebd3c05f8_44 e cs
example : tests check_e20ebd3c05f8_44 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第五条（节选）　本市鼓励社会各方共同参与社会信用建设，提高诚实守信意识，加强合作，共同推动信用联合奖惩，弘扬守信光荣、失信可耻的社会风气。
政策表述与事项
-/
def check_a75a1106ebe2_5 : Rule := ⟨"本市", [.encourage], .none, "社会各方共同参与社会信用建设，提高诚实守信意识，加强合作，共同推动信用联合奖惩，弘扬守信光荣、失信可耻的社会风气"⟩
theorem rule_a75a1106ebe2_5 (e : Evidence) (cs : List Claim) :
    review check_a75a1106ebe2_5 e cs = .matchesText ↔ applies check_a75a1106ebe2_5 e cs :=
  matches_iff check_a75a1106ebe2_5 e cs
example : tests check_a75a1106ebe2_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第十三条（节选）　鼓励信息主体以声明、自主申报、社会承诺等形式，向市公共信用信息服务平台、信用服务机构、行业协会等提供自身社会信用信息，并保证社会信用信息的合法、真实、完整。
政策表述与事项
-/
def check_a75a1106ebe2_13 : Rule := ⟨"", [.encourage], .none, "信息主体以声明、自主申报、社会承诺等形式，向市公共信用信息服务平台、信用服务机构、行业协会等提供自身社会信用信息，并保证社会信用信息的合法、真实、完整"⟩
theorem rule_a75a1106ebe2_13 (e : Evidence) (cs : List Claim) :
    review check_a75a1106ebe2_13 e cs = .matchesText ↔ applies check_a75a1106ebe2_13 e cs :=
  matches_iff check_a75a1106ebe2_13 e cs
example : tests check_a75a1106ebe2_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第二十三条（节选）　本市鼓励各级行政机关、企业事业单位等，通过查询社会信用信息或者购买信用服务，识别、分析、判断信息主体信用状况，开展信用分类管理。
政策表述与事项
-/
def check_a75a1106ebe2_23 : Rule := ⟨"本市", [.encourage], .none, "各级行政机关、企业事业单位等，通过查询社会信用信息或者购买信用服务，识别、分析、判断信息主体信用状况，开展信用分类管理"⟩
theorem rule_a75a1106ebe2_23 (e : Evidence) (cs : List Claim) :
    review check_a75a1106ebe2_23 e cs = .matchesText ↔ applies check_a75a1106ebe2_23 e cs :=
  matches_iff check_a75a1106ebe2_23 e cs
example : tests check_a75a1106ebe2_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第四十一条（节选）　本市鼓励在重点行业管理中引入信用服务机构参与信用监管，为行业信用档案建设、备案、资质准入提供基础社会信用信息查询和核查服务，提供行业信用状况监测报告。
政策表述与事项
-/
def check_a75a1106ebe2_41 : Rule := ⟨"本市", [.encourage], .none, "在重点行业管理中引入信用服务机构参与信用监管，为行业信用档案建设、备案、资质准入提供基础社会信用信息查询和核查服务，提供行业信用状况监测报告"⟩
theorem rule_a75a1106ebe2_41 (e : Evidence) (cs : List Claim) :
    review check_a75a1106ebe2_41 e cs = .matchesText ↔ applies check_a75a1106ebe2_41 e cs :=
  matches_iff check_a75a1106ebe2_41 e cs
example : tests check_a75a1106ebe2_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第四十二条（节选）　本市支持信用服务机构利用大数据等技术开发具有自主知识产权的信用产品，开拓用信领域，满足社会应用和行政应用需求。
政策表述与事项
-/
def check_a75a1106ebe2_42 : Rule := ⟨"本市", [.support], .none, "信用服务机构利用大数据等技术开发具有自主知识产权的信用产品，开拓用信领域，满足社会应用和行政应用需求"⟩
theorem rule_a75a1106ebe2_42 (e : Evidence) (cs : List Claim) :
    review check_a75a1106ebe2_42 e cs = .matchesText ↔ applies check_a75a1106ebe2_42 e cs :=
  matches_iff check_a75a1106ebe2_42 e cs
example : tests check_a75a1106ebe2_42 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第四十条（节选）　鼓励和支持企业、事业单位、社会组织以及志愿者等社会力量，结合自身优势和服务对象需求，配合政府有关部门开展社会救助工作。
政策表述与事项
-/
def check_f63336d1b683_40 : Rule := ⟨"", [.encourage, .support], .none, "企业、事业单位、社会组织以及志愿者等社会力量，结合自身优势和服务对象需求，配合政府有关部门开展社会救助工作"⟩
theorem rule_f63336d1b683_40 (e : Evidence) (cs : List Claim) :
    review check_f63336d1b683_40 e cs = .matchesText ↔ applies check_f63336d1b683_40 e cs :=
  matches_iff check_f63336d1b683_40 e cs
example : tests check_f63336d1b683_40 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第四十二条（节选）　鼓励企业、事业单位、社会组织和个人通过捐赠、设立帮扶项目、创办服务机构、提供志愿服务、开展社区综合帮扶、资助参加商业保险等方式，参与社会救助。
政策表述与事项
-/
def check_f63336d1b683_42 : Rule := ⟨"", [.encourage], .none, "企业、事业单位、社会组织和个人通过捐赠、设立帮扶项目、创办服务机构、提供志愿服务、开展社区综合帮扶、资助参加商业保险等方式，参与社会救助"⟩
theorem rule_f63336d1b683_42 (e : Evidence) (cs : List Claim) :
    review check_f63336d1b683_42 e cs = .matchesText ↔ applies check_f63336d1b683_42 e cs :=
  matches_iff check_f63336d1b683_42 e cs
example : tests check_f63336d1b683_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市社区公共文化服务规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f789cc3811
原文节选
第十三条（节选）　鼓励和支持本市文联、社联等群众团体发挥优势，参与社区公共文化服务。
政策表述与事项
-/
def check_4634fbdddd88_13 : Rule := ⟨"", [.encourage, .support], .none, "本市文联、社联等群众团体发挥优势，参与社区公共文化服务"⟩
theorem rule_4634fbdddd88_13 (e : Evidence) (cs : List Claim) :
    review check_4634fbdddd88_13 e cs = .matchesText ↔ applies check_4634fbdddd88_13 e cs :=
  matches_iff check_4634fbdddd88_13 e cs
example : tests check_4634fbdddd88_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第三十八条（节选）　本市鼓励社会资本与政府投资基金合作，对种业科技示范应用、产业化项目等进行投资。
政策表述与事项
-/
def check_9e25e61ea8fc_38 : Rule := ⟨"本市", [.encourage], .none, "社会资本与政府投资基金合作，对种业科技示范应用、产业化项目等进行投资"⟩
theorem rule_9e25e61ea8fc_38 (e : Evidence) (cs : List Claim) :
    review check_9e25e61ea8fc_38 e cs = .matchesText ↔ applies check_9e25e61ea8fc_38 e cs :=
  matches_iff check_9e25e61ea8fc_38 e cs
example : tests check_9e25e61ea8fc_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
