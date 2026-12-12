import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第三十二条（节选）　鼓励青少年体育俱乐部发展，调动社会体育俱乐部积极性，构建中小学校和社会体育俱乐部后备人才训练基地的体系。
政策表述与事项
-/
def check_c7284fbcbe79_32 : Rule := ⟨"", [.encourage], .none, "青少年体育俱乐部发展，调动社会体育俱乐部积极性，构建中小学校和社会体育俱乐部后备人才训练基地的体系"⟩
theorem rule_c7284fbcbe79_32 (e : Evidence) (cs : List Claim) :
    review check_c7284fbcbe79_32 e cs = .matchesText ↔ applies check_c7284fbcbe79_32 e cs :=
  matches_iff check_c7284fbcbe79_32 e cs
example : tests check_c7284fbcbe79_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第三十七条（节选）　鼓励和支持企业事业单位、体育组织组建运动队，开展体育训练。
政策表述与事项
-/
def check_c7284fbcbe79_37 : Rule := ⟨"", [.encourage, .support], .none, "企业事业单位、体育组织组建运动队，开展体育训练"⟩
theorem rule_c7284fbcbe79_37 (e : Evidence) (cs : List Claim) :
    review check_c7284fbcbe79_37 e cs = .matchesText ↔ applies check_c7284fbcbe79_37 e cs :=
  matches_iff check_c7284fbcbe79_37 e cs
example : tests check_c7284fbcbe79_37 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第四十一条（节选）　鼓励和支持组建由体能、康复、科研、心理、营养等要素构成的青少年运动训练复合型保障团队，为竞技体育发展提供服务。
政策表述与事项
-/
def check_c7284fbcbe79_41 : Rule := ⟨"", [.encourage, .support], .none, "组建由体能、康复、科研、心理、营养等要素构成的青少年运动训练复合型保障团队，为竞技体育发展提供服务"⟩
theorem rule_c7284fbcbe79_41 (e : Evidence) (cs : List Claim) :
    review check_c7284fbcbe79_41 e cs = .matchesText ↔ applies check_c7284fbcbe79_41 e cs :=
  matches_iff check_c7284fbcbe79_41 e cs
example : tests check_c7284fbcbe79_41 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市促进专利转化办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150fe855bd
原文节选
第十六条（节选）　鼓励和支持企业引进、转化符合本市产业结构调整要求的国内外专利技术，实现产业化。
政策表述与事项
-/
def check_1a7ec86dc159_16 : Rule := ⟨"", [.encourage, .support], .none, "企业引进、转化符合本市产业结构调整要求的国内外专利技术，实现产业化"⟩
theorem rule_1a7ec86dc159_16 (e : Evidence) (cs : List Claim) :
    review check_1a7ec86dc159_16 e cs = .matchesText ↔ applies check_1a7ec86dc159_16 e cs :=
  matches_iff check_1a7ec86dc159_16 e cs
example : tests check_1a7ec86dc159_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第四条（节选）　鼓励自主创新，保护知识产权。
政策表述与事项
-/
def check_d51a232df57c_4 : Rule := ⟨"", [.encourage], .none, "自主创新，保护知识产权"⟩
theorem rule_d51a232df57c_4 (e : Evidence) (cs : List Claim) :
    review check_d51a232df57c_4 e cs = .matchesText ↔ applies check_d51a232df57c_4 e cs :=
  matches_iff check_d51a232df57c_4 e cs
example : tests check_d51a232df57c_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第九条（节选）　鼓励依法开发和利用本市各类文化遗产，形成产业化。
政策表述与事项
-/
def check_d51a232df57c_9 : Rule := ⟨"", [.encourage], .none, "依法开发和利用本市各类文化遗产，形成产业化"⟩
theorem rule_d51a232df57c_9 (e : Evidence) (cs : List Claim) :
    review check_d51a232df57c_9 e cs = .matchesText ↔ applies check_d51a232df57c_9 e cs :=
  matches_iff check_d51a232df57c_9 e cs
example : tests check_d51a232df57c_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第二十八条（节选）　鼓励公民以知识产权作为出资，依法创办中小文化企业。
政策表述与事项
-/
def check_d51a232df57c_28 : Rule := ⟨"", [.encourage], .none, "公民以知识产权作为出资，依法创办中小文化企业"⟩
theorem rule_d51a232df57c_28 (e : Evidence) (cs : List Claim) :
    review check_d51a232df57c_28 e cs = .matchesText ↔ applies check_d51a232df57c_28 e cs :=
  matches_iff check_d51a232df57c_28 e cs
example : tests check_d51a232df57c_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第二十九条（节选）　鼓励发展文化相关产业，推动文化用品、设备及相关文化产品的生产和销售。
政策表述与事项
-/
def check_d51a232df57c_29 : Rule := ⟨"", [.encourage], .none, "发展文化相关产业，推动文化用品、设备及相关文化产品的生产和销售"⟩
theorem rule_d51a232df57c_29 (e : Evidence) (cs : List Claim) :
    review check_d51a232df57c_29 e cs = .matchesText ↔ applies check_d51a232df57c_29 e cs :=
  matches_iff check_d51a232df57c_29 e cs
example : tests check_d51a232df57c_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第三十二条（节选）　鼓励和支持发展独立公正、规范运作的文化产业中介机构，增强服务功能。
政策表述与事项
-/
def check_d51a232df57c_32 : Rule := ⟨"", [.encourage, .support], .none, "发展独立公正、规范运作的文化产业中介机构，增强服务功能"⟩
theorem rule_d51a232df57c_32 (e : Evidence) (cs : List Claim) :
    review check_d51a232df57c_32 e cs = .matchesText ↔ applies check_d51a232df57c_32 e cs :=
  matches_iff check_d51a232df57c_32 e cs
example : tests check_d51a232df57c_32 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第三十七条（节选）　鼓励开发民间演艺项目和资源，发展民俗文化、民间艺术、历史文化产业。
政策表述与事项
-/
def check_d51a232df57c_37 : Rule := ⟨"", [.encourage], .none, "开发民间演艺项目和资源，发展民俗文化、民间艺术、历史文化产业"⟩
theorem rule_d51a232df57c_37 (e : Evidence) (cs : List Claim) :
    review check_d51a232df57c_37 e cs = .matchesText ↔ applies check_d51a232df57c_37 e cs :=
  matches_iff check_d51a232df57c_37 e cs
example : tests check_d51a232df57c_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第四十四条（节选）　鼓励和支持文化企业依法从事与国内外的交流合作业务，开展生产、经营、展销和商业演出等活动。
政策表述与事项
-/
def check_d51a232df57c_44 : Rule := ⟨"", [.encourage, .support], .none, "文化企业依法从事与国内外的交流合作业务，开展生产、经营、展销和商业演出等活动"⟩
theorem rule_d51a232df57c_44 (e : Evidence) (cs : List Claim) :
    review check_d51a232df57c_44 e cs = .matchesText ↔ applies check_d51a232df57c_44 e cs :=
  matches_iff check_d51a232df57c_44 e cs
example : tests check_d51a232df57c_44 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第四十六条（节选）　鼓励居（村）民委员会、业主委员会、物业服务企业以及个人，对流浪犬、脱离饲养人监管的有证犬只进行收管并上报公安机关。
政策表述与事项
-/
def check_8d9d6755b5dc_46 : Rule := ⟨"", [.encourage], .none, "居（村）民委员会、业主委员会、物业服务企业以及个人，对流浪犬、脱离饲养人监管的有证犬只进行收管并上报公安机关"⟩
theorem rule_8d9d6755b5dc_46 (e : Evidence) (cs : List Claim) :
    review check_8d9d6755b5dc_46 e cs = .matchesText ↔ applies check_8d9d6755b5dc_46 e cs :=
  matches_iff check_8d9d6755b5dc_46 e cs
example : tests check_8d9d6755b5dc_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第二十九条（节选）　鼓励医疗机构和养老机构之间建立业务协作机制，开通预约就诊绿色通道，为养老机构入住的老年人提供慢性病管理和康复护理服务。
政策表述与事项
-/
def check_b05487710c02_29 : Rule := ⟨"", [.encourage], .none, "医疗机构和养老机构之间建立业务协作机制，开通预约就诊绿色通道，为养老机构入住的老年人提供慢性病管理和康复护理服务"⟩
theorem rule_b05487710c02_29 (e : Evidence) (cs : List Claim) :
    review check_b05487710c02_29 e cs = .matchesText ↔ applies check_b05487710c02_29 e cs :=
  matches_iff check_b05487710c02_29 e cs
example : tests check_b05487710c02_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第三十一条（节选）　鼓励金融机构创新养老服务金融产品和服务方式，对养老机构合理安排信贷资金，给予利率优惠，拓宽信贷抵押担保物范围。
政策表述与事项
-/
def check_b05487710c02_31 : Rule := ⟨"", [.encourage], .none, "金融机构创新养老服务金融产品和服务方式，对养老机构合理安排信贷资金，给予利率优惠，拓宽信贷抵押担保物范围"⟩
theorem rule_b05487710c02_31 (e : Evidence) (cs : List Claim) :
    review check_b05487710c02_31 e cs = .matchesText ↔ applies check_b05487710c02_31 e cs :=
  matches_iff check_b05487710c02_31 e cs
example : tests check_b05487710c02_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第三十四条（节选）　鼓励农村自建房采用绿色建筑技术、使用绿色建材，因地制宜解决保温采暖、通风采光问题，促进节能减排。
政策表述与事项
-/
def check_76cfd516c917_34 : Rule := ⟨"", [.encourage], .none, "农村自建房采用绿色建筑技术、使用绿色建材，因地制宜解决保温采暖、通风采光问题，促进节能减排"⟩
theorem rule_76cfd516c917_34 (e : Evidence) (cs : List Claim) :
    review check_76cfd516c917_34 e cs = .matchesText ↔ applies check_76cfd516c917_34 e cs :=
  matches_iff check_76cfd516c917_34 e cs
example : tests check_76cfd516c917_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第三十九条（节选）　鼓励利用闲置宅基地和闲置住宅，发展符合乡村特点的休闲农业、乡村旅游、餐饮民俗等新产业新业态，依法依规从事经营活动。
政策表述与事项
-/
def check_76cfd516c917_39 : Rule := ⟨"", [.encourage], .none, "利用闲置宅基地和闲置住宅，发展符合乡村特点的休闲农业、乡村旅游、餐饮民俗等新产业新业态，依法依规从事经营活动"⟩
theorem rule_76cfd516c917_39 (e : Evidence) (cs : List Claim) :
    review check_76cfd516c917_39 e cs = .matchesText ↔ applies check_76cfd516c917_39 e cs :=
  matches_iff check_76cfd516c917_39 e cs
example : tests check_76cfd516c917_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第四十九条（节选）　鼓励大专院校、规划设计单位为乡村建设培育、输送实用型人才，推荐规划、设计、建筑工程等专业人员为农村自建房建设提供服务、参与乡村建设。
政策表述与事项
-/
def check_76cfd516c917_49 : Rule := ⟨"", [.encourage], .none, "大专院校、规划设计单位为乡村建设培育、输送实用型人才，推荐规划、设计、建筑工程等专业人员为农村自建房建设提供服务、参与乡村建设"⟩
theorem rule_76cfd516c917_49 (e : Evidence) (cs : List Claim) :
    review check_76cfd516c917_49 e cs = .matchesText ↔ applies check_76cfd516c917_49 e cs :=
  matches_iff check_76cfd516c917_49 e cs
example : tests check_76cfd516c917_49 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第五十条（节选）　鼓励探索推进农村自建房保险工作，提升建房人应对自然灾害和抗风险能力。
政策表述与事项
-/
def check_76cfd516c917_50 : Rule := ⟨"", [.encourage], .none, "探索推进农村自建房保险工作，提升建房人应对自然灾害和抗风险能力"⟩
theorem rule_76cfd516c917_50 (e : Evidence) (cs : List Claim) :
    review check_76cfd516c917_50 e cs = .matchesText ↔ applies check_76cfd516c917_50 e cs :=
  matches_iff check_76cfd516c917_50 e cs
example : tests check_76cfd516c917_50 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第八条（节选）　鼓励科研机构、高等院校和医疗机构开展医疗急救和急诊医学相关研究，提高医疗急救和急诊医学科学技术水平。
政策表述与事项
-/
def check_02613bc8e383_8 : Rule := ⟨"", [.encourage], .none, "科研机构、高等院校和医疗机构开展医疗急救和急诊医学相关研究，提高医疗急救和急诊医学科学技术水平"⟩
theorem rule_02613bc8e383_8 (e : Evidence) (cs : List Claim) :
    review check_02613bc8e383_8 e cs = .matchesText ↔ applies check_02613bc8e383_8 e cs :=
  matches_iff check_02613bc8e383_8 e cs
example : tests check_02613bc8e383_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第十六条（节选）　鼓励具备医疗急救专业技能的个人在急救人员到达前，对急、危、重症患者实施紧急现场救护，其紧急现场救护行为受法律保护。
政策表述与事项
-/
def check_02613bc8e383_16 : Rule := ⟨"", [.encourage], .none, "具备医疗急救专业技能的个人在急救人员到达前，对急、危、重症患者实施紧急现场救护，其紧急现场救护行为受法律保护"⟩
theorem rule_02613bc8e383_16 (e : Evidence) (cs : List Claim) :
    review check_02613bc8e383_16 e cs = .matchesText ↔ applies check_02613bc8e383_16 e cs :=
  matches_iff check_02613bc8e383_16 e cs
example : tests check_02613bc8e383_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文节选
第九条（节选）　鼓励企业事业单位、社会团体和个人通过捐赠、资助、投资、提供技术服务、志愿服务等方式，依法参与历史文化名城保护工作。
政策表述与事项
-/
def check_0484d56bea63_9 : Rule := ⟨"", [.encourage], .none, "企业事业单位、社会团体和个人通过捐赠、资助、投资、提供技术服务、志愿服务等方式，依法参与历史文化名城保护工作"⟩
theorem rule_0484d56bea63_9 (e : Evidence) (cs : List Claim) :
    review check_0484d56bea63_9 e cs = .matchesText ↔ applies check_0484d56bea63_9 e cs :=
  matches_iff check_0484d56bea63_9 e cs
example : tests check_0484d56bea63_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文节选
第三十六条（节选）　鼓励和支持历史文化名镇、名村、传统村落、历史文化街区、历史文化风貌区和历史建筑等保护对象的合理利用、有序开放，展示太原文化特色。
政策表述与事项
-/
def check_0484d56bea63_36 : Rule := ⟨"", [.encourage, .support], .none, "历史文化名镇、名村、传统村落、历史文化街区、历史文化风貌区和历史建筑等保护对象的合理利用、有序开放，展示太原文化特色"⟩
theorem rule_0484d56bea63_36 (e : Evidence) (cs : List Claim) :
    review check_0484d56bea63_36 e cs = .matchesText ↔ applies check_0484d56bea63_36 e cs :=
  matches_iff check_0484d56bea63_36 e cs
example : tests check_0484d56bea63_36 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文节选
第三十八条（节选）　鼓励、支持单位和个人在符合结构、消防等相关国家规范规定和保护规划要求的前提下，通过开办博物馆、陈列馆，开展传统文化研究等方式保护性利用历史建筑。
政策表述与事项
-/
def check_0484d56bea63_38 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人在符合结构、消防等相关国家规范规定和保护规划要求的前提下，通过开办博物馆、陈列馆，开展传统文化研究等方式保护性利用历史建筑"⟩
theorem rule_0484d56bea63_38 (e : Evidence) (cs : List Claim) :
    review check_0484d56bea63_38 e cs = .matchesText ↔ applies check_0484d56bea63_38 e cs :=
  matches_iff check_0484d56bea63_38 e cs
example : tests check_0484d56bea63_38 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文节选
第四十一条（节选）　支持历史文化名镇、名村、传统村落的原住户从事地方特色手工产业的生产经营等相关活动，促进历史文化名镇、名村和传统村落原有形态、生活方式的延续传承。
政策表述与事项
-/
def check_0484d56bea63_41 : Rule := ⟨"", [.support], .none, "历史文化名镇、名村、传统村落的原住户从事地方特色手工产业的生产经营等相关活动，促进历史文化名镇、名村和传统村落原有形态、生活方式的延续传承"⟩
theorem rule_0484d56bea63_41 (e : Evidence) (cs : List Claim) :
    review check_0484d56bea63_41 e cs = .matchesText ↔ applies check_0484d56bea63_41 e cs :=
  matches_iff check_0484d56bea63_41 e cs
example : tests check_0484d56bea63_41 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第六条（节选）　鼓励开展城市供水科学技术研究，推广应用新技术、新材料、新工艺，建设管道直饮水设施，提高供水品质，促进节约用水。
政策表述与事项
-/
def check_ab59f7882512_6 : Rule := ⟨"", [.encourage], .none, "开展城市供水科学技术研究，推广应用新技术、新材料、新工艺，建设管道直饮水设施，提高供水品质，促进节约用水"⟩
theorem rule_ab59f7882512_6 (e : Evidence) (cs : List Claim) :
    review check_ab59f7882512_6 e cs = .matchesText ↔ applies check_ab59f7882512_6 e cs :=
  matches_iff check_ab59f7882512_6 e cs
example : tests check_ab59f7882512_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第八条（节选）　鼓励和支持地下管网科学技术研究和创新，推广新技术、新材料和新工艺，提高地下管网的规划、建设、维护和管理水平。
政策表述与事项
-/
def check_95e8e9156565_8 : Rule := ⟨"", [.encourage, .support], .none, "地下管网科学技术研究和创新，推广新技术、新材料和新工艺，提高地下管网的规划、建设、维护和管理水平"⟩
theorem rule_95e8e9156565_8 (e : Evidence) (cs : List Claim) :
    review check_95e8e9156565_8 e cs = .matchesText ↔ applies check_95e8e9156565_8 e cs :=
  matches_iff check_95e8e9156565_8 e cs
example : tests check_95e8e9156565_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文节选
第七条（节选）　鼓励和支持城市桥梁科学技术应用，积极推广新技术、新工艺、新材料和新设备，提高城市桥梁的管理水平。
政策表述与事项
-/
def check_51625aff058f_7 : Rule := ⟨"", [.encourage, .support], .none, "城市桥梁科学技术应用，积极推广新技术、新工艺、新材料和新设备，提高城市桥梁的管理水平"⟩
theorem rule_51625aff058f_7 (e : Evidence) (cs : List Claim) :
    review check_51625aff058f_7 e cs = .matchesText ↔ applies check_51625aff058f_7 e cs :=
  matches_iff check_51625aff058f_7 e cs
example : tests check_51625aff058f_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd620e6d07b8
原文节选
第九条（节选）　鼓励行业协会、商会、联合会、学会等社会组织，医疗、教育、养老等领域的社会服务机构，供水、供电、供气、通信、民航、铁路、道路客运等公共服务企业以及大数据生产经营单位将依法采集的相关数据，按照有关规定向太原市大数据应用服务平台提供。
政策表述与事项
-/
def check_6f42d9794473_9 : Rule := ⟨"", [.encourage], .none, "行业协会、商会、联合会、学会等社会组织，医疗、教育、养老等领域的社会服务机构，供水、供电、供气、通信、民航、铁路、道路客运等公共服务企业以及大数据生产经营单位将依法采集的相关数据，按照有关规定向太原市大数据应用服务平台提供"⟩
theorem rule_6f42d9794473_9 (e : Evidence) (cs : List Claim) :
    review check_6f42d9794473_9 e cs = .matchesText ↔ applies check_6f42d9794473_9 e cs :=
  matches_iff check_6f42d9794473_9 e cs
example : tests check_6f42d9794473_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd620e6d07b8
原文节选
第十四条（节选）　鼓励数字经济龙头企业创建开源开放创新平台，带动中小微企业发展。
政策表述与事项
-/
def check_6f42d9794473_14 : Rule := ⟨"", [.encourage], .none, "数字经济龙头企业创建开源开放创新平台，带动中小微企业发展"⟩
theorem rule_6f42d9794473_14 (e : Evidence) (cs : List Claim) :
    review check_6f42d9794473_14 e cs = .matchesText ↔ applies check_6f42d9794473_14 e cs :=
  matches_iff check_6f42d9794473_14 e cs
example : tests check_6f42d9794473_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd620e6d07b8
原文节选
第十五条（节选）　鼓励数字经济领域社会组织加强行业服务，依法开展信息交流、企业合作、产业研究、人才培训、咨询评估等活动。
政策表述与事项
-/
def check_6f42d9794473_15 : Rule := ⟨"", [.encourage], .none, "数字经济领域社会组织加强行业服务，依法开展信息交流、企业合作、产业研究、人才培训、咨询评估等活动"⟩
theorem rule_6f42d9794473_15 (e : Evidence) (cs : List Claim) :
    review check_6f42d9794473_15 e cs = .matchesText ↔ applies check_6f42d9794473_15 e cs :=
  matches_iff check_6f42d9794473_15 e cs
example : tests check_6f42d9794473_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd620e6d07b8
原文节选
第二十三条（节选）　鼓励自然人、法人和非法人组织围绕大数据分析、挖掘、可视化等领域，探索大数据关键技术、解决方案、配套服务、商业模式和产品应用创新，促进大数据发展应用。
政策表述与事项
-/
def check_6f42d9794473_23 : Rule := ⟨"", [.encourage], .none, "自然人、法人和非法人组织围绕大数据分析、挖掘、可视化等领域，探索大数据关键技术、解决方案、配套服务、商业模式和产品应用创新，促进大数据发展应用"⟩
theorem rule_6f42d9794473_23 (e : Evidence) (cs : List Claim) :
    review check_6f42d9794473_23 e cs = .matchesText ↔ applies check_6f42d9794473_23 e cs :=
  matches_iff check_6f42d9794473_23 e cs
example : tests check_6f42d9794473_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文节选
第八条（节选）　倡导公众和社会团体参与大气污染防治工作和公益活动。
政策表述与事项
-/
def check_a835eea91058_8 : Rule := ⟨"", [.advocate], .none, "公众和社会团体参与大气污染防治工作和公益活动"⟩
theorem rule_a835eea91058_8 (e : Evidence) (cs : List Claim) :
    review check_a835eea91058_8 e cs = .matchesText ↔ applies check_a835eea91058_8 e cs :=
  matches_iff check_a835eea91058_8 e cs
example : tests check_a835eea91058_8 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f
原文节选
第三条（节选）　本市倡导和支持开展3周岁以下婴幼儿的早期教育，重视并扶持学龄前残疾儿童的教育。
政策表述与事项
-/
def check_b700a3725558_3 : Rule := ⟨"本市", [.advocate, .support], .none, "开展3周岁以下婴幼儿的早期教育，重视并扶持学龄前残疾儿童的教育"⟩
theorem rule_b700a3725558_3 (e : Evidence) (cs : List Claim) :
    review check_b700a3725558_3 e cs = .matchesText ↔ applies check_b700a3725558_3 e cs :=
  matches_iff check_b700a3725558_3 e cs
example : tests check_b700a3725558_3 =
    [.notStated, .matchesText, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第六条（节选）　鼓励和支持社会组织、志愿者和个人参与学校安全工作，维护学校安全。
政策表述与事项
-/
def check_be0e44880a10_6 : Rule := ⟨"", [.encourage, .support], .none, "社会组织、志愿者和个人参与学校安全工作，维护学校安全"⟩
theorem rule_be0e44880a10_6 (e : Evidence) (cs : List Claim) :
    review check_be0e44880a10_6 e cs = .matchesText ↔ applies check_be0e44880a10_6 e cs :=
  matches_iff check_be0e44880a10_6 e cs
example : tests check_be0e44880a10_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第四十八条（节选）　鼓励市、县（市、区）人民政府有关部门设立学校安全事故人民调解委员会，对当事人难以自行协商或者协商不成的安全事故纠纷进行调解。
政策表述与事项
-/
def check_be0e44880a10_48 : Rule := ⟨"", [.encourage], .none, "市、县（市、区）人民政府有关部门设立学校安全事故人民调解委员会，对当事人难以自行协商或者协商不成的安全事故纠纷进行调解"⟩
theorem rule_be0e44880a10_48 (e : Evidence) (cs : List Claim) :
    review check_be0e44880a10_48 e cs = .matchesText ↔ applies check_be0e44880a10_48 e cs :=
  matches_iff check_be0e44880a10_48 e cs
example : tests check_be0e44880a10_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文节选
第八条（节选）　鼓励高等院校和其他社会组织中具有法律专业知识的公民，参与法律援助志愿者活动。
政策表述与事项
-/
def check_7b021c09fea8_8 : Rule := ⟨"", [.encourage], .none, "高等院校和其他社会组织中具有法律专业知识的公民，参与法律援助志愿者活动"⟩
theorem rule_7b021c09fea8_8 (e : Evidence) (cs : List Claim) :
    review check_7b021c09fea8_8 e cs = .matchesText ↔ applies check_7b021c09fea8_8 e cs :=
  matches_iff check_7b021c09fea8_8 e cs
example : tests check_7b021c09fea8_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文节选
第八条（节选）　鼓励和支持生活垃圾减量与分类的科技创新，利用互联网技术和信息化等手段推动生活垃圾分类以及再生资源利用，提高生活垃圾再利用和资源化水平。
政策表述与事项
-/
def check_785c70d9d9af_8 : Rule := ⟨"", [.encourage, .support], .none, "生活垃圾减量与分类的科技创新，利用互联网技术和信息化等手段推动生活垃圾分类以及再生资源利用，提高生活垃圾再利用和资源化水平"⟩
theorem rule_785c70d9d9af_8 (e : Evidence) (cs : List Claim) :
    review check_785c70d9d9af_8 e cs = .matchesText ↔ applies check_785c70d9d9af_8 e cs :=
  matches_iff check_785c70d9d9af_8 e cs
example : tests check_785c70d9d9af_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文节选
第十九条（节选）　鼓励商场、超市、便利店等经营者或者管理者就地设立便民回收点，采用以旧换新、网购送货回收包装物、押金返还等方式回收再生资源。
政策表述与事项
-/
def check_785c70d9d9af_19 : Rule := ⟨"", [.encourage], .none, "商场、超市、便利店等经营者或者管理者就地设立便民回收点，采用以旧换新、网购送货回收包装物、押金返还等方式回收再生资源"⟩
theorem rule_785c70d9d9af_19 (e : Evidence) (cs : List Claim) :
    review check_785c70d9d9af_19 e cs = .matchesText ↔ applies check_785c70d9d9af_19 e cs :=
  matches_iff check_785c70d9d9af_19 e cs
example : tests check_785c70d9d9af_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文节选
第二十条（节选）　鼓励单位和个人购买、使用再利用产品、再生产品以及其他有利于生活垃圾减量化、资源化的产品，减少使用或者不使用一次性用品。
政策表述与事项
-/
def check_785c70d9d9af_20 : Rule := ⟨"", [.encourage], .none, "单位和个人购买、使用再利用产品、再生产品以及其他有利于生活垃圾减量化、资源化的产品，减少使用或者不使用一次性用品"⟩
theorem rule_785c70d9d9af_20 (e : Evidence) (cs : List Claim) :
    review check_785c70d9d9af_20 e cs = .matchesText ↔ applies check_785c70d9d9af_20 e cs :=
  matches_iff check_785c70d9d9af_20 e cs
example : tests check_785c70d9d9af_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文节选
第十二条（节选）　鼓励电梯使用单位和维护保养单位运用远程监测装置，对电梯运行情况实施远程监测。
政策表述与事项
-/
def check_efcbc5125ba5_12 : Rule := ⟨"", [.encourage], .none, "电梯使用单位和维护保养单位运用远程监测装置，对电梯运行情况实施远程监测"⟩
theorem rule_efcbc5125ba5_12 (e : Evidence) (cs : List Claim) :
    review check_efcbc5125ba5_12 e cs = .matchesText ↔ applies check_efcbc5125ba5_12 e cs :=
  matches_iff check_efcbc5125ba5_12 e cs
example : tests check_efcbc5125ba5_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文节选
第三十条（节选）　鼓励电梯维护保养单位采用二维码、电子标签等信息化管理手段，对电梯维护保养过程和质量进行记录。
政策表述与事项
-/
def check_efcbc5125ba5_30 : Rule := ⟨"", [.encourage], .none, "电梯维护保养单位采用二维码、电子标签等信息化管理手段，对电梯维护保养过程和质量进行记录"⟩
theorem rule_efcbc5125ba5_30 (e : Evidence) (cs : List Claim) :
    review check_efcbc5125ba5_30 e cs = .matchesText ↔ applies check_efcbc5125ba5_30 e cs :=
  matches_iff check_efcbc5125ba5_30 e cs
example : tests check_efcbc5125ba5_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第四十六条（节选）　鼓励公民、法人和其他组织通过科学研究、技术开发和科学技术应用，促进绿色转型。
政策表述与事项
-/
def check_85861e3d6f3a_46 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织通过科学研究、技术开发和科学技术应用，促进绿色转型"⟩
theorem rule_85861e3d6f3a_46 (e : Evidence) (cs : List Claim) :
    review check_85861e3d6f3a_46 e cs = .matchesText ↔ applies check_85861e3d6f3a_46 e cs :=
  matches_iff check_85861e3d6f3a_46 e cs
example : tests check_85861e3d6f3a_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第四十五条（节选）　鼓励利用移动终端应用软件等多种媒介，方便社会公众出行前查询停车泊位信息和预订车位，实现自动计费支付等功能。
政策表述与事项
-/
def check_58a46af76686_45 : Rule := ⟨"", [.encourage], .none, "利用移动终端应用软件等多种媒介，方便社会公众出行前查询停车泊位信息和预订车位，实现自动计费支付等功能"⟩
theorem rule_58a46af76686_45 (e : Evidence) (cs : List Claim) :
    review check_58a46af76686_45 e cs = .matchesText ↔ applies check_58a46af76686_45 e cs :=
  matches_iff check_58a46af76686_45 e cs
example : tests check_58a46af76686_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
