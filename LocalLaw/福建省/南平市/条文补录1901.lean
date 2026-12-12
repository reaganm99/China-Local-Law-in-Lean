import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第二十六条（节选）　支持有关单位和个人举办科技特派员产品推介会、交易会、科技创新创业大赛等，扩大科技特派员制度的影响力，促进科技成果推广和转化。
政策表述与事项
-/
def check_1337f75b0e61_26 : Rule := ⟨"", [.support], .none, "有关单位和个人举办科技特派员产品推介会、交易会、科技创新创业大赛等，扩大科技特派员制度的影响力，促进科技成果推广和转化"⟩
theorem rule_1337f75b0e61_26 (e : Evidence) (cs : List Claim) :
    review check_1337f75b0e61_26 e cs = .matchesText ↔ applies check_1337f75b0e61_26 e cs :=
  matches_iff check_1337f75b0e61_26 e cs
example : tests check_1337f75b0e61_26 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第二十八条（节选）　鼓励中介服务机构发挥市场化、社会化、专业化等优势，促进科技特派员技术服务供给与需求的精准对接，促进科技成果转化。
政策表述与事项
-/
def check_1337f75b0e61_28 : Rule := ⟨"", [.encourage], .none, "中介服务机构发挥市场化、社会化、专业化等优势，促进科技特派员技术服务供给与需求的精准对接，促进科技成果转化"⟩
theorem rule_1337f75b0e61_28 (e : Evidence) (cs : List Claim) :
    review check_1337f75b0e61_28 e cs = .matchesText ↔ applies check_1337f75b0e61_28 e cs :=
  matches_iff check_1337f75b0e61_28 e cs
example : tests check_1337f75b0e61_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文节选
第十六条（节选）　鼓励利用待建土地、空闲厂区、边角空地等闲置场所以及单位和居住区的空置土地，依法设置临时停车场。
政策表述与事项
-/
def check_c885bab9d078_16 : Rule := ⟨"", [.encourage], .none, "利用待建土地、空闲厂区、边角空地等闲置场所以及单位和居住区的空置土地，依法设置临时停车场"⟩
theorem rule_c885bab9d078_16 (e : Evidence) (cs : List Claim) :
    review check_c885bab9d078_16 e cs = .matchesText ↔ applies check_c885bab9d078_16 e cs :=
  matches_iff check_c885bab9d078_16 e cs
example : tests check_c885bab9d078_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南平市城市防洪排涝管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69
原文节选
第八条（节选）　鼓励和引导社会资金参与城市防洪排涝工程设施投资、建设和专业化运营管理。
政策表述与事项
-/
def check_1d6a08926a99_8 : Rule := ⟨"", [.encourage, .guide], .none, "社会资金参与城市防洪排涝工程设施投资、建设和专业化运营管理"⟩
theorem rule_1d6a08926a99_8 (e : Evidence) (cs : List Claim) :
    review check_1d6a08926a99_8 e cs = .matchesText ↔ applies check_1d6a08926a99_8 e cs :=
  matches_iff check_1d6a08926a99_8 e cs
example : tests check_1d6a08926a99_8 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第二十三条（节选）　倡导和鼓励充分利用闽北朱子文化遗存优势资源，开展朱子文化研究，打造朱子文化品牌，推动朱子文化传承、弘扬和发展。
政策表述与事项
-/
def check_f5323bec3bc2_23 : Rule := ⟨"", [.advocate, .encourage], .none, "充分利用闽北朱子文化遗存优势资源，开展朱子文化研究，打造朱子文化品牌，推动朱子文化传承、弘扬和发展"⟩
theorem rule_f5323bec3bc2_23 (e : Evidence) (cs : List Claim) :
    review check_f5323bec3bc2_23 e cs = .matchesText ↔ applies check_f5323bec3bc2_23 e cs :=
  matches_iff check_f5323bec3bc2_23 e cs
example : tests check_f5323bec3bc2_23 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第二十九条（节选）　鼓励和支持建立社会心理服务机构，完善社会心理服务体系、疏导机制和危机干预机制，培育自尊自信、理性平和、积极向上的社会心态。
政策表述与事项
-/
def check_f5323bec3bc2_29 : Rule := ⟨"", [.encourage, .support], .none, "建立社会心理服务机构，完善社会心理服务体系、疏导机制和危机干预机制，培育自尊自信、理性平和、积极向上的社会心态"⟩
theorem rule_f5323bec3bc2_29 (e : Evidence) (cs : List Claim) :
    review check_f5323bec3bc2_29 e cs = .matchesText ↔ applies check_f5323bec3bc2_29 e cs :=
  matches_iff check_f5323bec3bc2_29 e cs
example : tests check_f5323bec3bc2_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第三十二条（节选）　鼓励用人单位在同等条件下，优先录用或者聘用道德模范、身边好人、优秀志愿者等先进人物。
政策表述与事项
-/
def check_f5323bec3bc2_32 : Rule := ⟨"", [.encourage], .none, "用人单位在同等条件下，优先录用或者聘用道德模范、身边好人、优秀志愿者等先进人物"⟩
theorem rule_f5323bec3bc2_32 (e : Evidence) (cs : List Claim) :
    review check_f5323bec3bc2_32 e cs = .matchesText ↔ applies check_f5323bec3bc2_32 e cs :=
  matches_iff check_f5323bec3bc2_32 e cs
example : tests check_f5323bec3bc2_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南平市朱子文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc
原文节选
第二十九条（节选）　鼓励利用朱子文化遗存举办陈列、展览，开展形式多样的社会教育和服务活动，对朱子文化遗存所体现的优秀传统文化进行宣传教育。
政策表述与事项
-/
def check_e2baa7a7ae66_29 : Rule := ⟨"", [.encourage], .none, "利用朱子文化遗存举办陈列、展览，开展形式多样的社会教育和服务活动，对朱子文化遗存所体现的优秀传统文化进行宣传教育"⟩
theorem rule_e2baa7a7ae66_29 (e : Evidence) (cs : List Claim) :
    review check_e2baa7a7ae66_29 e cs = .matchesText ↔ applies check_e2baa7a7ae66_29 e cs :=
  matches_iff check_e2baa7a7ae66_29 e cs
example : tests check_e2baa7a7ae66_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南平市河岸生态地保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c583698f30c7
原文节选
第十六条（节选）　支持公安机关、人民检察院、人民法院在办理破坏资源环境的刑事、民事案件中探索建立生态恢复性司法机制，依法责令破坏河岸生态地资源环境行为人通过消除污染、补植复绿、替代修复等方式，促进受损河岸的生态恢复。
政策表述与事项
-/
def check_bbaf48241c89_16 : Rule := ⟨"", [.support], .none, "公安机关、人民检察院、人民法院在办理破坏资源环境的刑事、民事案件中探索建立生态恢复性司法机制，依法责令破坏河岸生态地资源环境行为人通过消除污染、补植复绿、替代修复等方式，促进受损河岸的生态恢复"⟩
theorem rule_bbaf48241c89_16 (e : Evidence) (cs : List Claim) :
    review check_bbaf48241c89_16 e cs = .matchesText ↔ applies check_bbaf48241c89_16 e cs :=
  matches_iff check_bbaf48241c89_16 e cs
example : tests check_bbaf48241c89_16 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南平市革命旧址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e85f19c674c
原文节选
第二十五条（节选）　鼓励将革命旧址与当地其他文物史迹、自然景观和非物质文化遗产等文化和自然资源相整合，拓展展示路线和内容，形成联合展示体系。
政策表述与事项
-/
def check_d39b0398f916_25 : Rule := ⟨"", [.encourage], .none, "将革命旧址与当地其他文物史迹、自然景观和非物质文化遗产等文化和自然资源相整合，拓展展示路线和内容，形成联合展示体系"⟩
theorem rule_d39b0398f916_25 (e : Evidence) (cs : List Claim) :
    review check_d39b0398f916_25 e cs = .matchesText ↔ applies check_d39b0398f916_25 e cs :=
  matches_iff check_d39b0398f916_25 e cs
example : tests check_d39b0398f916_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南平市革命旧址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e85f19c674c
原文节选
第二十六条（节选）　鼓励文化文物单位、学术研究机构及社会民间组织和个人开展革命旧址和革命文化的研究与交流活动，进行文艺创作和文化传播。
政策表述与事项
-/
def check_d39b0398f916_26 : Rule := ⟨"", [.encourage], .none, "文化文物单位、学术研究机构及社会民间组织和个人开展革命旧址和革命文化的研究与交流活动，进行文艺创作和文化传播"⟩
theorem rule_d39b0398f916_26 (e : Evidence) (cs : List Claim) :
    review check_d39b0398f916_26 e cs = .matchesText ↔ applies check_d39b0398f916_26 e cs :=
  matches_iff check_d39b0398f916_26 e cs
example : tests check_d39b0398f916_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南平市革命旧址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e85f19c674c
原文节选
第二十七条（节选）　鼓励开设地方革命史校本课程，开展研学实践教育活动。
政策表述与事项
-/
def check_d39b0398f916_27 : Rule := ⟨"", [.encourage], .none, "开设地方革命史校本课程，开展研学实践教育活动"⟩
theorem rule_d39b0398f916_27 (e : Evidence) (cs : List Claim) :
    review check_d39b0398f916_27 e cs = .matchesText ↔ applies check_d39b0398f916_27 e cs :=
  matches_iff check_d39b0398f916_27 e cs
example : tests check_d39b0398f916_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
