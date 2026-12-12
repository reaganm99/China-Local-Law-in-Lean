import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第八条（节选）　鼓励老年人在自愿和量力的情况下，发挥知识、技能、经验、品德等方面的专长和作用，参与社会经济和文化建设、社会公益事业等社会活动，营造老有所为的社会环境。
政策表述与事项
-/
def check_76b65bc62918_8 : Rule := ⟨"", [.encourage], .none, "老年人在自愿和量力的情况下，发挥知识、技能、经验、品德等方面的专长和作用，参与社会经济和文化建设、社会公益事业等社会活动，营造老有所为的社会环境"⟩
theorem rule_76b65bc62918_8 (e : Evidence) (cs : List Claim) :
    review check_76b65bc62918_8 e cs = .matchesText ↔ applies check_76b65bc62918_8 e cs :=
  matches_iff check_76b65bc62918_8 e cs
example : tests check_76b65bc62918_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第二十二条（节选）　鼓励养老服务机构按照养老机构服务内容和标准，在失能老年人家中设置家庭照护床位，提供规范化、专业化养老服务。
政策表述与事项
-/
def check_76b65bc62918_22 : Rule := ⟨"", [.encourage], .none, "养老服务机构按照养老机构服务内容和标准，在失能老年人家中设置家庭照护床位，提供规范化、专业化养老服务"⟩
theorem rule_76b65bc62918_22 (e : Evidence) (cs : List Claim) :
    review check_76b65bc62918_22 e cs = .matchesText ↔ applies check_76b65bc62918_22 e cs :=
  matches_iff check_76b65bc62918_22 e cs
example : tests check_76b65bc62918_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第二十三条（节选）　支持为老年人提供家庭适老化改造、适老化产品安装、康复辅助器具配备和使用指导等服务，以及安装必要的一键呼叫、信息传输和安全监控等智慧养老设备。
政策表述与事项
-/
def check_76b65bc62918_23 : Rule := ⟨"", [.support], .none, "为老年人提供家庭适老化改造、适老化产品安装、康复辅助器具配备和使用指导等服务，以及安装必要的一键呼叫、信息传输和安全监控等智慧养老设备"⟩
theorem rule_76b65bc62918_23 (e : Evidence) (cs : List Claim) :
    review check_76b65bc62918_23 e cs = .matchesText ↔ applies check_76b65bc62918_23 e cs :=
  matches_iff check_76b65bc62918_23 e cs
example : tests check_76b65bc62918_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第二十九条（节选）　鼓励社会力量兴办多层次、多类型养老机构，为老年人提供多样化服务。
政策表述与事项
-/
def check_76b65bc62918_29 : Rule := ⟨"", [.encourage], .none, "社会力量兴办多层次、多类型养老机构，为老年人提供多样化服务"⟩
theorem rule_76b65bc62918_29 (e : Evidence) (cs : List Claim) :
    review check_76b65bc62918_29 e cs = .matchesText ↔ applies check_76b65bc62918_29 e cs :=
  matches_iff check_76b65bc62918_29 e cs
example : tests check_76b65bc62918_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第三十九条（节选）　支持养老机构设立老年医院、康复医疗中心、护理中心等医疗机构或者在其内部设置卫生室、医务室、护理站等医疗卫生服务场所，为入住老年人提供医疗卫生服务。
政策表述与事项
-/
def check_76b65bc62918_39 : Rule := ⟨"", [.support], .none, "养老机构设立老年医院、康复医疗中心、护理中心等医疗机构或者在其内部设置卫生室、医务室、护理站等医疗卫生服务场所，为入住老年人提供医疗卫生服务"⟩
theorem rule_76b65bc62918_39 (e : Evidence) (cs : List Claim) :
    review check_76b65bc62918_39 e cs = .matchesText ↔ applies check_76b65bc62918_39 e cs :=
  matches_iff check_76b65bc62918_39 e cs
example : tests check_76b65bc62918_39 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第四十四条（节选）　支持中医医疗和预防保健延伸到社区，为居家老年人服务。
政策表述与事项
-/
def check_76b65bc62918_44 : Rule := ⟨"", [.support], .none, "中医医疗和预防保健延伸到社区，为居家老年人服务"⟩
theorem rule_76b65bc62918_44 (e : Evidence) (cs : List Claim) :
    review check_76b65bc62918_44 e cs = .matchesText ↔ applies check_76b65bc62918_44 e cs :=
  matches_iff check_76b65bc62918_44 e cs
example : tests check_76b65bc62918_44 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第五十条（节选）　鼓励保险机构积极参与有关养老保障体系建设，大力推广适老商业保险产品。
政策表述与事项
-/
def check_76b65bc62918_50 : Rule := ⟨"", [.encourage], .none, "保险机构积极参与有关养老保障体系建设，大力推广适老商业保险产品"⟩
theorem rule_76b65bc62918_50 (e : Evidence) (cs : List Claim) :
    review check_76b65bc62918_50 e cs = .matchesText ↔ applies check_76b65bc62918_50 e cs :=
  matches_iff check_76b65bc62918_50 e cs
example : tests check_76b65bc62918_50 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第五十三条（节选）　引导相关行业、企业在健康促进、健康监测、康复护理、辅助器具、智能看护、紧急救援等领域，推进适老化产品用品的研发和应用，提高适老化产品用品的供给质量和水平。
政策表述与事项
-/
def check_76b65bc62918_53 : Rule := ⟨"", [.guide], .none, "相关行业、企业在健康促进、健康监测、康复护理、辅助器具、智能看护、紧急救援等领域，推进适老化产品用品的研发和应用，提高适老化产品用品的供给质量和水平"⟩
theorem rule_76b65bc62918_53 (e : Evidence) (cs : List Claim) :
    review check_76b65bc62918_53 e cs = .matchesText ↔ applies check_76b65bc62918_53 e cs :=
  matches_iff check_76b65bc62918_53 e cs
example : tests check_76b65bc62918_53 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第五十五条（节选）　支持高等学校和职业技术学校（含技工院校）开设老年服务与管理相关专业或者课程，培养专业的养老服务人员。
政策表述与事项
-/
def check_76b65bc62918_55 : Rule := ⟨"", [.support], .none, "高等学校和职业技术学校（含技工院校）开设老年服务与管理相关专业或者课程，培养专业的养老服务人员"⟩
theorem rule_76b65bc62918_55 (e : Evidence) (cs : List Claim) :
    review check_76b65bc62918_55 e cs = .matchesText ↔ applies check_76b65bc62918_55 e cs :=
  matches_iff check_76b65bc62918_55 e cs
example : tests check_76b65bc62918_55 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第五十七条（节选）　鼓励在养老服务机构中设置社会工作者岗位或者购买社会工作服务，吸引专业社会工作者和高等院校社会工作专业毕业生从事养老服务工作。
政策表述与事项
-/
def check_76b65bc62918_57 : Rule := ⟨"", [.encourage], .none, "在养老服务机构中设置社会工作者岗位或者购买社会工作服务，吸引专业社会工作者和高等院校社会工作专业毕业生从事养老服务工作"⟩
theorem rule_76b65bc62918_57 (e : Evidence) (cs : List Claim) :
    review check_76b65bc62918_57 e cs = .matchesText ↔ applies check_76b65bc62918_57 e cs :=
  matches_iff check_76b65bc62918_57 e cs
example : tests check_76b65bc62918_57 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文节选
第十七条（节选）　鼓励公民采取合法、适当的方式实施见义勇为行为。
政策表述与事项
-/
def check_2de90f02b8fc_17 : Rule := ⟨"", [.encourage], .none, "公民采取合法、适当的方式实施见义勇为行为"⟩
theorem rule_2de90f02b8fc_17 (e : Evidence) (cs : List Claim) :
    review check_2de90f02b8fc_17 e cs = .matchesText ↔ applies check_2de90f02b8fc_17 e cs :=
  matches_iff check_2de90f02b8fc_17 e cs
example : tests check_2de90f02b8fc_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文节选
第二十一条（节选）　鼓励单位、组织和个人依法依规安全有序参加自然灾害、事故灾难或者公共卫生事件发生后的应急救援和处置工作，为需要救助的人员提供必要的帮助。
政策表述与事项
-/
def check_2de90f02b8fc_21 : Rule := ⟨"", [.encourage], .none, "单位、组织和个人依法依规安全有序参加自然灾害、事故灾难或者公共卫生事件发生后的应急救援和处置工作，为需要救助的人员提供必要的帮助"⟩
theorem rule_2de90f02b8fc_21 (e : Evidence) (cs : List Claim) :
    review check_2de90f02b8fc_21 e cs = .matchesText ↔ applies check_2de90f02b8fc_21 e cs :=
  matches_iff check_2de90f02b8fc_21 e cs
example : tests check_2de90f02b8fc_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文节选
第二十二条（节选）　鼓励和支持单位、组织和个人利用自有场所、设施设立公益服务点，为需要帮助的人员提供便利服务。
政策表述与事项
-/
def check_2de90f02b8fc_22 : Rule := ⟨"", [.encourage, .support], .none, "单位、组织和个人利用自有场所、设施设立公益服务点，为需要帮助的人员提供便利服务"⟩
theorem rule_2de90f02b8fc_22 (e : Evidence) (cs : List Claim) :
    review check_2de90f02b8fc_22 e cs = .matchesText ↔ applies check_2de90f02b8fc_22 e cs :=
  matches_iff check_2de90f02b8fc_22 e cs
example : tests check_2de90f02b8fc_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丹东市气象灾害防御与气候资源保护开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c
原文节选
第二十二条（节选）　鼓励、支持保险机构开发巨灾保险、政策性农业保险、气象指数保险等气象保险相关产品和服务，提升社会灾害救助能力。
政策表述与事项
-/
def check_a57559c58517_22 : Rule := ⟨"", [.encourage, .support], .none, "保险机构开发巨灾保险、政策性农业保险、气象指数保险等气象保险相关产品和服务，提升社会灾害救助能力"⟩
theorem rule_a57559c58517_22 (e : Evidence) (cs : List Claim) :
    review check_a57559c58517_22 e cs = .matchesText ↔ applies check_a57559c58517_22 e cs :=
  matches_iff check_a57559c58517_22 e cs
example : tests check_a57559c58517_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丹东市气象灾害防御与气候资源保护开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c
原文节选
第二十八条（节选）　鼓励、支持草莓、蓝莓、软枣猕猴桃（奇异莓）、板栗、柞蚕、稻米等地标性农产品生产经营者或者协会申请农产品气候品质评价，打造中国气候好产品。
政策表述与事项
-/
def check_a57559c58517_28 : Rule := ⟨"", [.encourage, .support], .none, "草莓、蓝莓、软枣猕猴桃（奇异莓）、板栗、柞蚕、稻米等地标性农产品生产经营者或者协会申请农产品气候品质评价，打造中国气候好产品"⟩
theorem rule_a57559c58517_28 (e : Evidence) (cs : List Claim) :
    review check_a57559c58517_28 e cs = .matchesText ↔ applies check_a57559c58517_28 e cs :=
  matches_iff check_a57559c58517_28 e cs
example : tests check_a57559c58517_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丹东市草莓产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005
原文节选
第十二条（节选）　鼓励和支持建设草莓专业交易市场、集散中心和电子交易平台等流通平台，完善仓储、运输、质量检测和信息管理等配套服务。
政策表述与事项
-/
def check_b7136f5f1f43_12 : Rule := ⟨"", [.encourage, .support], .none, "建设草莓专业交易市场、集散中心和电子交易平台等流通平台，完善仓储、运输、质量检测和信息管理等配套服务"⟩
theorem rule_b7136f5f1f43_12 (e : Evidence) (cs : List Claim) :
    review check_b7136f5f1f43_12 e cs = .matchesText ↔ applies check_b7136f5f1f43_12 e cs :=
  matches_iff check_b7136f5f1f43_12 e cs
example : tests check_b7136f5f1f43_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丹东市草莓产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005
原文节选
第十六条（节选）　鼓励和支持草莓品种选育单位和个人对符合新颖性、特异性、一致性、稳定性要求的草莓品种申请认定，并依法申请植物新品种权。
政策表述与事项
-/
def check_b7136f5f1f43_16 : Rule := ⟨"", [.encourage, .support], .none, "草莓品种选育单位和个人对符合新颖性、特异性、一致性、稳定性要求的草莓品种申请认定，并依法申请植物新品种权"⟩
theorem rule_b7136f5f1f43_16 (e : Evidence) (cs : List Claim) :
    review check_b7136f5f1f43_16 e cs = .matchesText ↔ applies check_b7136f5f1f43_16 e cs :=
  matches_iff check_b7136f5f1f43_16 e cs
example : tests check_b7136f5f1f43_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丹东市草莓产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005
原文节选
第二十三条（节选）　鼓励企业开展草莓产品研发和创新，延长产业链，改进生产工艺。
政策表述与事项
-/
def check_b7136f5f1f43_23 : Rule := ⟨"", [.encourage], .none, "企业开展草莓产品研发和创新，延长产业链，改进生产工艺"⟩
theorem rule_b7136f5f1f43_23 (e : Evidence) (cs : List Claim) :
    review check_b7136f5f1f43_23 e cs = .matchesText ↔ applies check_b7136f5f1f43_23 e cs :=
  matches_iff check_b7136f5f1f43_23 e cs
example : tests check_b7136f5f1f43_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丹东市草莓产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005
原文节选
第三十八条（节选）　鼓励和支持建设丹东草莓文化场所，开展丹东草莓文化主题活动，挖掘、整理、传播丹东草莓文化，推广丹东草莓文化旅游，加强丹东草莓文化对外宣传与交流。
政策表述与事项
-/
def check_b7136f5f1f43_38 : Rule := ⟨"", [.encourage, .support], .none, "建设丹东草莓文化场所，开展丹东草莓文化主题活动，挖掘、整理、传播丹东草莓文化，推广丹东草莓文化旅游，加强丹东草莓文化对外宣传与交流"⟩
theorem rule_b7136f5f1f43_38 (e : Evidence) (cs : List Claim) :
    review check_b7136f5f1f43_38 e cs = .matchesText ↔ applies check_b7136f5f1f43_38 e cs :=
  matches_iff check_b7136f5f1f43_38 e cs
example : tests check_b7136f5f1f43_38 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
