import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《金华两头乌猪产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c884ce4a70b0
原文节选
第七条（节选）　支持主流媒体和新媒体开展金华两头乌历史文化等公益宣传，提升金华两头乌的美誉度、知名度。
政策表述与事项
-/
def check_97f0a9cbc776_7 : Rule := ⟨"", [.support], .none, "主流媒体和新媒体开展金华两头乌历史文化等公益宣传，提升金华两头乌的美誉度、知名度"⟩
theorem rule_97f0a9cbc776_7 (e : Evidence) (cs : List Claim) :
    review check_97f0a9cbc776_7 e cs = .matchesText ↔ applies check_97f0a9cbc776_7 e cs :=
  matches_iff check_97f0a9cbc776_7 e cs
example : tests check_97f0a9cbc776_7 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《金华两头乌猪产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c884ce4a70b0
原文节选
第十三条（节选）　支持金华两头乌生产经营者应用智能化设施设备，建立金华两头乌全产业链精深加工生产线，提高生产质量和效率。
政策表述与事项
-/
def check_97f0a9cbc776_13 : Rule := ⟨"", [.support], .none, "金华两头乌生产经营者应用智能化设施设备，建立金华两头乌全产业链精深加工生产线，提高生产质量和效率"⟩
theorem rule_97f0a9cbc776_13 (e : Evidence) (cs : List Claim) :
    review check_97f0a9cbc776_13 e cs = .matchesText ↔ applies check_97f0a9cbc776_13 e cs :=
  matches_iff check_97f0a9cbc776_13 e cs
example : tests check_97f0a9cbc776_13 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《金华两头乌猪产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c884ce4a70b0
原文节选
第十六条（节选）　鼓励和支持生产经营者开发以金华两头乌为原料的鲜肉制品、预制菜品、休闲食品等，推动产品精深加工，提升产品附加值。
政策表述与事项
-/
def check_97f0a9cbc776_16 : Rule := ⟨"", [.encourage, .support], .none, "生产经营者开发以金华两头乌为原料的鲜肉制品、预制菜品、休闲食品等，推动产品精深加工，提升产品附加值"⟩
theorem rule_97f0a9cbc776_16 (e : Evidence) (cs : List Claim) :
    review check_97f0a9cbc776_16 e cs = .matchesText ↔ applies check_97f0a9cbc776_16 e cs :=
  matches_iff check_97f0a9cbc776_16 e cs
example : tests check_97f0a9cbc776_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《金华市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f019817312c390504
原文节选
第八条（节选）　支持企业围绕生产经营及技术创新的关键核心技术问题，编制需求清单，通过揭榜挂帅平台发布。
政策表述与事项
-/
def check_c1dca7bc2f89_8 : Rule := ⟨"", [.support], .none, "企业围绕生产经营及技术创新的关键核心技术问题，编制需求清单，通过揭榜挂帅平台发布"⟩
theorem rule_c1dca7bc2f89_8 (e : Evidence) (cs : List Claim) :
    review check_c1dca7bc2f89_8 e cs = .matchesText ↔ applies check_c1dca7bc2f89_8 e cs :=
  matches_iff check_c1dca7bc2f89_8 e cs
example : tests check_c1dca7bc2f89_8 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《金华市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f019817312c390504
原文节选
第十一条（节选）　支持企业采取转让许可、作价入股、签署认股协议等多元化成果转化模式，加快科技成果向企业转移转化。
政策表述与事项
-/
def check_c1dca7bc2f89_11 : Rule := ⟨"", [.support], .none, "企业采取转让许可、作价入股、签署认股协议等多元化成果转化模式，加快科技成果向企业转移转化"⟩
theorem rule_c1dca7bc2f89_11 (e : Evidence) (cs : List Claim) :
    review check_c1dca7bc2f89_11 e cs = .matchesText ↔ applies check_c1dca7bc2f89_11 e cs :=
  matches_iff check_c1dca7bc2f89_11 e cs
example : tests check_c1dca7bc2f89_11 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《金华市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f019817312c390504
原文节选
第十二条（节选）　鼓励投资建设概念验证、中试验证、应用验证平台，聚焦重点产业链，强化成果识别、技术熟化、可靠性验证等成果转化服务供给。
政策表述与事项
-/
def check_c1dca7bc2f89_12 : Rule := ⟨"", [.encourage], .none, "投资建设概念验证、中试验证、应用验证平台，聚焦重点产业链，强化成果识别、技术熟化、可靠性验证等成果转化服务供给"⟩
theorem rule_c1dca7bc2f89_12 (e : Evidence) (cs : List Claim) :
    review check_c1dca7bc2f89_12 e cs = .matchesText ↔ applies check_c1dca7bc2f89_12 e cs :=
  matches_iff check_c1dca7bc2f89_12 e cs
example : tests check_c1dca7bc2f89_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《金华市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f019817312c390504
原文节选
第十三条（节选）　鼓励社会力量创办科技服务机构，培育技术经理人队伍；
政策表述与事项
-/
def check_c1dca7bc2f89_13 : Rule := ⟨"", [.encourage], .none, "社会力量创办科技服务机构，培育技术经理人队伍"⟩
theorem rule_c1dca7bc2f89_13 (e : Evidence) (cs : List Claim) :
    review check_c1dca7bc2f89_13 e cs = .matchesText ↔ applies check_c1dca7bc2f89_13 e cs :=
  matches_iff check_c1dca7bc2f89_13 e cs
example : tests check_c1dca7bc2f89_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《金华市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f019817312c390504
原文节选
第十五条（节选）　支持多元投资主体建设众创空间、孵化器、加速器、大学科技园等科技企业孵化机构，为初创期科技企业以及科学技术人员、大学生群体创业创新提供全链条孵化育成服务。
政策表述与事项
-/
def check_c1dca7bc2f89_15 : Rule := ⟨"", [.support], .none, "多元投资主体建设众创空间、孵化器、加速器、大学科技园等科技企业孵化机构，为初创期科技企业以及科学技术人员、大学生群体创业创新提供全链条孵化育成服务"⟩
theorem rule_c1dca7bc2f89_15 (e : Evidence) (cs : List Claim) :
    review check_c1dca7bc2f89_15 e cs = .matchesText ↔ applies check_c1dca7bc2f89_15 e cs :=
  matches_iff check_c1dca7bc2f89_15 e cs
example : tests check_c1dca7bc2f89_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《金华市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f019817312c390504
原文节选
第十六条（节选）　支持企业开展数字化、智能化、绿色化改造，推进业务流程、应用场景和商业模式融合，壮大优质企业，培育新兴产业，布局未来产业。
政策表述与事项
-/
def check_c1dca7bc2f89_16 : Rule := ⟨"", [.support], .none, "企业开展数字化、智能化、绿色化改造，推进业务流程、应用场景和商业模式融合，壮大优质企业，培育新兴产业，布局未来产业"⟩
theorem rule_c1dca7bc2f89_16 (e : Evidence) (cs : List Claim) :
    review check_c1dca7bc2f89_16 e cs = .matchesText ↔ applies check_c1dca7bc2f89_16 e cs :=
  matches_iff check_c1dca7bc2f89_16 e cs
example : tests check_c1dca7bc2f89_16 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《金华市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f019817312c390504
原文节选
第二十一条（节选）　鼓励企业利用原有工业用地进行技术改造，在符合规划、不改变用途的前提下，提高利用率和容积率的，不再增收土地价款。
政策表述与事项
-/
def check_c1dca7bc2f89_21 : Rule := ⟨"", [.encourage], .none, "企业利用原有工业用地进行技术改造，在符合规划、不改变用途的前提下，提高利用率和容积率的，不再增收土地价款"⟩
theorem rule_c1dca7bc2f89_21 (e : Evidence) (cs : List Claim) :
    review check_c1dca7bc2f89_21 e cs = .matchesText ↔ applies check_c1dca7bc2f89_21 e cs :=
  matches_iff check_c1dca7bc2f89_21 e cs
example : tests check_c1dca7bc2f89_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文节选
第十八条（节选）　鼓励、支持单位和个人以捐赠、投资、入股、租赁、提供技术服务等方式，参与传统村落保护和利用。
政策表述与事项
-/
def check_caf39de3900f_18 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人以捐赠、投资、入股、租赁、提供技术服务等方式，参与传统村落保护和利用"⟩
theorem rule_caf39de3900f_18 (e : Evidence) (cs : List Claim) :
    review check_caf39de3900f_18 e cs = .matchesText ↔ applies check_caf39de3900f_18 e cs :=
  matches_iff check_caf39de3900f_18 e cs
example : tests check_caf39de3900f_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文节选
第三十一条（节选）　鼓励建立传统村落保护志愿者队伍，参与传统村落保护的宣传、服务和监督工作。
政策表述与事项
-/
def check_caf39de3900f_31 : Rule := ⟨"", [.encourage], .none, "建立传统村落保护志愿者队伍，参与传统村落保护的宣传、服务和监督工作"⟩
theorem rule_caf39de3900f_31 (e : Evidence) (cs : List Claim) :
    review check_caf39de3900f_31 e cs = .matchesText ↔ applies check_caf39de3900f_31 e cs :=
  matches_iff check_caf39de3900f_31 e cs
example : tests check_caf39de3900f_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文节选
第三十三条（节选）　鼓励村民开展传统民俗文化活动，推动传统村落文化遗产活态传承、保护和合理开发利用。
政策表述与事项
-/
def check_caf39de3900f_33 : Rule := ⟨"", [.encourage], .none, "村民开展传统民俗文化活动，推动传统村落文化遗产活态传承、保护和合理开发利用"⟩
theorem rule_caf39de3900f_33 (e : Evidence) (cs : List Claim) :
    review check_caf39de3900f_33 e cs = .matchesText ↔ applies check_caf39de3900f_33 e cs :=
  matches_iff check_caf39de3900f_33 e cs
example : tests check_caf39de3900f_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《金华市农村生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b4189ca3421
原文节选
第二十一条（节选）　鼓励和引导社会资本投资农村生活垃圾回收利用、收集、运输、处置领域。
政策表述与事项
-/
def check_d597e9f794cd_21 : Rule := ⟨"", [.encourage, .guide], .none, "社会资本投资农村生活垃圾回收利用、收集、运输、处置领域"⟩
theorem rule_d597e9f794cd_21 (e : Evidence) (cs : List Claim) :
    review check_d597e9f794cd_21 e cs = .matchesText ↔ applies check_d597e9f794cd_21 e cs :=
  matches_iff check_d597e9f794cd_21 e cs
example : tests check_d597e9f794cd_21 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《金华市婺剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2ccec35a5167
原文节选
第八条（节选）　鼓励和支持自然人、法人和非法人组织设立婺剧院团、戏迷票友组织，开展婺剧理论研究、学术交流、项目资助、史料捐赠、志愿服务等活动。
政策表述与事项
-/
def check_cf9ac6fcf076_8 : Rule := ⟨"", [.encourage, .support], .none, "自然人、法人和非法人组织设立婺剧院团、戏迷票友组织，开展婺剧理论研究、学术交流、项目资助、史料捐赠、志愿服务等活动"⟩
theorem rule_cf9ac6fcf076_8 (e : Evidence) (cs : List Claim) :
    review check_cf9ac6fcf076_8 e cs = .matchesText ↔ applies check_cf9ac6fcf076_8 e cs :=
  matches_iff check_cf9ac6fcf076_8 e cs
example : tests check_cf9ac6fcf076_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《金华市婺剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2ccec35a5167
原文节选
第十九条（节选）　鼓励和支持婺剧代表性传承人、名家设立婺剧工作室（传习所），带徒授艺培养婺剧传承人。
政策表述与事项
-/
def check_cf9ac6fcf076_19 : Rule := ⟨"", [.encourage, .support], .none, "婺剧代表性传承人、名家设立婺剧工作室（传习所），带徒授艺培养婺剧传承人"⟩
theorem rule_cf9ac6fcf076_19 (e : Evidence) (cs : List Claim) :
    review check_cf9ac6fcf076_19 e cs = .matchesText ↔ applies check_cf9ac6fcf076_19 e cs :=
  matches_iff check_cf9ac6fcf076_19 e cs
example : tests check_cf9ac6fcf076_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《金华市婺剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2ccec35a5167
原文节选
第二十四条（节选）　鼓励和支持婺剧院团创作适合线上观演的婺剧动漫和影视作品，建设在线剧院、数字剧场，发展婺剧演播新业态。
政策表述与事项
-/
def check_cf9ac6fcf076_24 : Rule := ⟨"", [.encourage, .support], .none, "婺剧院团创作适合线上观演的婺剧动漫和影视作品，建设在线剧院、数字剧场，发展婺剧演播新业态"⟩
theorem rule_cf9ac6fcf076_24 (e : Evidence) (cs : List Claim) :
    review check_cf9ac6fcf076_24 e cs = .matchesText ↔ applies check_cf9ac6fcf076_24 e cs :=
  matches_iff check_cf9ac6fcf076_24 e cs
example : tests check_cf9ac6fcf076_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《金华市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
原文节选
第九条（节选）　鼓励和支持公民、法人和其他组织开办养老机构或者以投资、捐赠、捐助等方式，提供或者参与居家养老服务。
政策表述与事项
-/
def check_1c4d12b4644d_9 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织开办养老机构或者以投资、捐赠、捐助等方式，提供或者参与居家养老服务"⟩
theorem rule_1c4d12b4644d_9 (e : Evidence) (cs : List Claim) :
    review check_1c4d12b4644d_9 e cs = .matchesText ↔ applies check_1c4d12b4644d_9 e cs :=
  matches_iff check_1c4d12b4644d_9 e cs
example : tests check_1c4d12b4644d_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《金华市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
原文节选
第二十一条（节选）　鼓励社会力量参与智慧养老服务工作，推动人工智能、物联网、大数据等信息技术在养老领域的应用。
政策表述与事项
-/
def check_1c4d12b4644d_21 : Rule := ⟨"", [.encourage], .none, "社会力量参与智慧养老服务工作，推动人工智能、物联网、大数据等信息技术在养老领域的应用"⟩
theorem rule_1c4d12b4644d_21 (e : Evidence) (cs : List Claim) :
    review check_1c4d12b4644d_21 e cs = .matchesText ↔ applies check_1c4d12b4644d_21 e cs :=
  matches_iff check_1c4d12b4644d_21 e cs
example : tests check_1c4d12b4644d_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
原文节选
第十九条（节选）　倡导尊老爱幼、夫妻和睦、勤俭持家、与人为善的家庭美德，培育并传承优良家风家训。
政策表述与事项
-/
def check_801df106f9dd_19 : Rule := ⟨"", [.advocate], .none, "尊老爱幼、夫妻和睦、勤俭持家、与人为善的家庭美德，培育并传承优良家风家训"⟩
theorem rule_801df106f9dd_19 (e : Evidence) (cs : List Claim) :
    review check_801df106f9dd_19 e cs = .matchesText ↔ applies check_801df106f9dd_19 e cs :=
  matches_iff check_801df106f9dd_19 e cs
example : tests check_801df106f9dd_19 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《金华市火腿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215a24d82245a
原文节选
第十三条（节选）　支持火腿行业协会制定严于国家标准、行业标准的团体标准，以标准升级引领工艺改进和产品迭代。
政策表述与事项
-/
def check_35b2ebe6b803_13 : Rule := ⟨"", [.support], .none, "火腿行业协会制定严于国家标准、行业标准的团体标准，以标准升级引领工艺改进和产品迭代"⟩
theorem rule_35b2ebe6b803_13 (e : Evidence) (cs : List Claim) :
    review check_35b2ebe6b803_13 e cs = .matchesText ↔ applies check_35b2ebe6b803_13 e cs :=
  matches_iff check_35b2ebe6b803_13 e cs
example : tests check_35b2ebe6b803_13 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《金华市火腿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215a24d82245a
原文节选
第十四条（节选）　鼓励高等学校、科研机构开展火腿风味机理、精准发酵、智能装备等研究，推动技术成果转化。
政策表述与事项
-/
def check_35b2ebe6b803_14 : Rule := ⟨"", [.encourage], .none, "高等学校、科研机构开展火腿风味机理、精准发酵、智能装备等研究，推动技术成果转化"⟩
theorem rule_35b2ebe6b803_14 (e : Evidence) (cs : List Claim) :
    review check_35b2ebe6b803_14 e cs = .matchesText ↔ applies check_35b2ebe6b803_14 e cs :=
  matches_iff check_35b2ebe6b803_14 e cs
example : tests check_35b2ebe6b803_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《金华市火腿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215a24d82245a
原文节选
第十五条（节选）　支持火腿生产经营者开发火腿调味品、火腿休闲食品、火腿菜肴等衍生品，以及小份量、切片、切丁等便利化产品，满足多样化消费需求。
政策表述与事项
-/
def check_35b2ebe6b803_15 : Rule := ⟨"", [.support], .none, "火腿生产经营者开发火腿调味品、火腿休闲食品、火腿菜肴等衍生品，以及小份量、切片、切丁等便利化产品，满足多样化消费需求"⟩
theorem rule_35b2ebe6b803_15 (e : Evidence) (cs : List Claim) :
    review check_35b2ebe6b803_15 e cs = .matchesText ↔ applies check_35b2ebe6b803_15 e cs :=
  matches_iff check_35b2ebe6b803_15 e cs
example : tests check_35b2ebe6b803_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《金华市火腿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215a24d82245a
原文节选
第十六条（节选）　支持火腿生产经营者联合餐饮企业，研发低盐火腿菜、融合菜、创意菜等适应现代口味和健康需求的火腿菜品，丰富火腿菜系。
政策表述与事项
-/
def check_35b2ebe6b803_16 : Rule := ⟨"", [.support], .none, "火腿生产经营者联合餐饮企业，研发低盐火腿菜、融合菜、创意菜等适应现代口味和健康需求的火腿菜品，丰富火腿菜系"⟩
theorem rule_35b2ebe6b803_16 (e : Evidence) (cs : List Claim) :
    review check_35b2ebe6b803_16 e cs = .matchesText ↔ applies check_35b2ebe6b803_16 e cs :=
  matches_iff check_35b2ebe6b803_16 e cs
example : tests check_35b2ebe6b803_16 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《金华市火腿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215a24d82245a
原文节选
第二十条（节选）　支持保险机构开发覆盖自然灾害、市场波动、食品安全责任等风险的综合保险产品，构建政策性保险与商业保险相结合的多元化风险保障体系。
政策表述与事项
-/
def check_35b2ebe6b803_20 : Rule := ⟨"", [.support], .none, "保险机构开发覆盖自然灾害、市场波动、食品安全责任等风险的综合保险产品，构建政策性保险与商业保险相结合的多元化风险保障体系"⟩
theorem rule_35b2ebe6b803_20 (e : Evidence) (cs : List Claim) :
    review check_35b2ebe6b803_20 e cs = .matchesText ↔ applies check_35b2ebe6b803_20 e cs :=
  matches_iff check_35b2ebe6b803_20 e cs
example : tests check_35b2ebe6b803_20 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《金华市火腿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215a24d82245a
原文节选
第二十三条（节选）　支持火腿生产经营者拓展国内销售渠道，设立品牌连锁店、专柜或者直营体验店，开展线上线下融合营销。
政策表述与事项
-/
def check_35b2ebe6b803_23 : Rule := ⟨"", [.support], .none, "火腿生产经营者拓展国内销售渠道，设立品牌连锁店、专柜或者直营体验店，开展线上线下融合营销"⟩
theorem rule_35b2ebe6b803_23 (e : Evidence) (cs : List Claim) :
    review check_35b2ebe6b803_23 e cs = .matchesText ↔ applies check_35b2ebe6b803_23 e cs :=
  matches_iff check_35b2ebe6b803_23 e cs
example : tests check_35b2ebe6b803_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《金华市电梯安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128299dbe6c79
原文节选
第六条（节选）　鼓励电梯管理责任人、维护保养单位以及相关人员等按照国家、省有关规定投保电梯安全责任保险，提高事故赔付能力。
政策表述与事项
-/
def check_d935fa7b2b65_6 : Rule := ⟨"", [.encourage], .none, "电梯管理责任人、维护保养单位以及相关人员等按照国家、省有关规定投保电梯安全责任保险，提高事故赔付能力"⟩
theorem rule_d935fa7b2b65_6 (e : Evidence) (cs : List Claim) :
    review check_d935fa7b2b65_6 e cs = .matchesText ↔ applies check_d935fa7b2b65_6 e cs :=
  matches_iff check_d935fa7b2b65_6 e cs
example : tests check_d935fa7b2b65_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
