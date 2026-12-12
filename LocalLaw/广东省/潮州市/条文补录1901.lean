import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文节选
第八条（节选）　鼓励挖掘茶叶的生产、生活、生态和文化等价值，促进茶产业发展与非物质文化遗产、农耕文化、民间技艺、乡风民俗、美丽乡村建设深度融合。
政策表述与事项
-/
def check_11821b26a3c3_8 : Rule := ⟨"", [.encourage], .none, "挖掘茶叶的生产、生活、生态和文化等价值，促进茶产业发展与非物质文化遗产、农耕文化、民间技艺、乡风民俗、美丽乡村建设深度融合"⟩
theorem rule_11821b26a3c3_8 (e : Evidence) (cs : List Claim) :
    review check_11821b26a3c3_8 e cs = .matchesText ↔ applies check_11821b26a3c3_8 e cs :=
  matches_iff check_11821b26a3c3_8 e cs
example : tests check_11821b26a3c3_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文节选
第四十三条（节选）　鼓励和支持历史城区、历史文化名镇、历史文化名村、历史文化街区、历史地段的居民、村民从事当地特色手工产业的生产经营等相关活动，促进历史文化保护区域内原有生活形态、生活方式的延续传承。
政策表述与事项
-/
def check_c36883064121_43 : Rule := ⟨"", [.encourage, .support], .none, "历史城区、历史文化名镇、历史文化名村、历史文化街区、历史地段的居民、村民从事当地特色手工产业的生产经营等相关活动，促进历史文化保护区域内原有生活形态、生活方式的延续传承"⟩
theorem rule_c36883064121_43 (e : Evidence) (cs : List Claim) :
    review check_c36883064121_43 e cs = .matchesText ↔ applies check_c36883064121_43 e cs :=
  matches_iff check_c36883064121_43 e cs
example : tests check_c36883064121_43 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第七条（节选）　鼓励村（居）民委员会组织村（居）民制定维护市容和环境卫生的居民公约、村规民约，动员村（居）民积极参加市容和环境卫生治理和维护工作。
政策表述与事项
-/
def check_33d3ab6c70fc_7 : Rule := ⟨"", [.encourage], .none, "村（居）民委员会组织村（居）民制定维护市容和环境卫生的居民公约、村规民约，动员村（居）民积极参加市容和环境卫生治理和维护工作"⟩
theorem rule_33d3ab6c70fc_7 (e : Evidence) (cs : List Claim) :
    review check_33d3ab6c70fc_7 e cs = .matchesText ↔ applies check_33d3ab6c70fc_7 e cs :=
  matches_iff check_33d3ab6c70fc_7 e cs
example : tests check_33d3ab6c70fc_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潮州市工艺美术保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957ed8c03676
原文节选
第十四条（节选）　鼓励本市职业技术院校围绕市级重点工艺美术品种产业化发展项目设立专业和课程，聘请市级以上工艺美术大师授课。
政策表述与事项
-/
def check_bf899bf67042_14 : Rule := ⟨"", [.encourage], .none, "本市职业技术院校围绕市级重点工艺美术品种产业化发展项目设立专业和课程，聘请市级以上工艺美术大师授课"⟩
theorem rule_bf899bf67042_14 (e : Evidence) (cs : List Claim) :
    review check_bf899bf67042_14 e cs = .matchesText ↔ applies check_bf899bf67042_14 e cs :=
  matches_iff check_bf899bf67042_14 e cs
example : tests check_bf899bf67042_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潮州市工艺美术保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957ed8c03676
原文节选
第十六条（节选）　鼓励本市工艺美术大师、工艺行业组织、企业或相关单位在条件成熟的乡村设立工艺美术工作站，开展技术交流、技能培训，帮助乡村工艺美术企业和从业者解决工艺难题，提升当地工艺美术传承发展水平。
政策表述与事项
-/
def check_bf899bf67042_16 : Rule := ⟨"", [.encourage], .none, "本市工艺美术大师、工艺行业组织、企业或相关单位在条件成熟的乡村设立工艺美术工作站，开展技术交流、技能培训，帮助乡村工艺美术企业和从业者解决工艺难题，提升当地工艺美术传承发展水平"⟩
theorem rule_bf899bf67042_16 (e : Evidence) (cs : List Claim) :
    review check_bf899bf67042_16 e cs = .matchesText ↔ applies check_bf899bf67042_16 e cs :=
  matches_iff check_bf899bf67042_16 e cs
example : tests check_bf899bf67042_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潮州市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde4a8dbb6618
原文节选
第九条（节选）　鼓励交通场站、文化体育场馆、医疗机构、旅游景区、商业街区等公共场所以及公共交通工具的管理单位，通过其设置或者管理的广告牌、宣传栏、公共视听载体等设施，开展志愿服务公益宣传活动。
政策表述与事项
-/
def check_5a4520f509c9_9 : Rule := ⟨"", [.encourage], .none, "交通场站、文化体育场馆、医疗机构、旅游景区、商业街区等公共场所以及公共交通工具的管理单位，通过其设置或者管理的广告牌、宣传栏、公共视听载体等设施，开展志愿服务公益宣传活动"⟩
theorem rule_5a4520f509c9_9 (e : Evidence) (cs : List Claim) :
    review check_5a4520f509c9_9 e cs = .matchesText ↔ applies check_5a4520f509c9_9 e cs :=
  matches_iff check_5a4520f509c9_9 e cs
example : tests check_5a4520f509c9_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潮州市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde4a8dbb6618
原文节选
第十条（节选）　鼓励和支持国家机关、企业事业单位、人民团体、基层群众性自治组织结合本单位职能和工作需要成立志愿服务组织，依法组织本单位、本系统、本行业、本社区的志愿者开展志愿服务活动。
政策表述与事项
-/
def check_5a4520f509c9_10 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、企业事业单位、人民团体、基层群众性自治组织结合本单位职能和工作需要成立志愿服务组织，依法组织本单位、本系统、本行业、本社区的志愿者开展志愿服务活动"⟩
theorem rule_5a4520f509c9_10 (e : Evidence) (cs : List Claim) :
    review check_5a4520f509c9_10 e cs = .matchesText ↔ applies check_5a4520f509c9_10 e cs :=
  matches_iff check_5a4520f509c9_10 e cs
example : tests check_5a4520f509c9_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潮州市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde4a8dbb6618
原文节选
第十一条（节选）　鼓励依托高等学校、职业学校等建立志愿服务人才培训基地，培养志愿者骨干和志愿服务组织管理人才。
政策表述与事项
-/
def check_5a4520f509c9_11 : Rule := ⟨"", [.encourage], .none, "依托高等学校、职业学校等建立志愿服务人才培训基地，培养志愿者骨干和志愿服务组织管理人才"⟩
theorem rule_5a4520f509c9_11 (e : Evidence) (cs : List Claim) :
    review check_5a4520f509c9_11 e cs = .matchesText ↔ applies check_5a4520f509c9_11 e cs :=
  matches_iff check_5a4520f509c9_11 e cs
example : tests check_5a4520f509c9_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第十七条（节选）　鼓励和支持依托潮州历史文化名城优势，提升历史文化街区的旅游功能，加强各级文物保护单位、历史建筑、传统风貌建筑等物质文化遗产的活化利用，推出具有潮州历史文化名城特色的旅游产品。
政策表述与事项
-/
def check_2b4f352f131a_17 : Rule := ⟨"", [.encourage, .support], .none, "依托潮州历史文化名城优势，提升历史文化街区的旅游功能，加强各级文物保护单位、历史建筑、传统风貌建筑等物质文化遗产的活化利用，推出具有潮州历史文化名城特色的旅游产品"⟩
theorem rule_2b4f352f131a_17 (e : Evidence) (cs : List Claim) :
    review check_2b4f352f131a_17 e cs = .matchesText ↔ applies check_2b4f352f131a_17 e cs :=
  matches_iff check_2b4f352f131a_17 e cs
example : tests check_2b4f352f131a_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第二十一条（节选）　支持将当地特色农副产品、工艺品向旅游商品转化，培育乡村文化旅游商品知名品牌。
政策表述与事项
-/
def check_2b4f352f131a_21 : Rule := ⟨"", [.support], .none, "将当地特色农副产品、工艺品向旅游商品转化，培育乡村文化旅游商品知名品牌"⟩
theorem rule_2b4f352f131a_21 (e : Evidence) (cs : List Claim) :
    review check_2b4f352f131a_21 e cs = .matchesText ↔ applies check_2b4f352f131a_21 e cs :=
  matches_iff check_2b4f352f131a_21 e cs
example : tests check_2b4f352f131a_21 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第四十条（节选）　鼓励全民阅读设施管理单位向公民提供阅读指导、阅读交流、阅读能力培训等服务，培养公民阅读习惯，促进公民文明素养的提升。
政策表述与事项
-/
def check_16a035487d98_40 : Rule := ⟨"", [.encourage], .none, "全民阅读设施管理单位向公民提供阅读指导、阅读交流、阅读能力培训等服务，培养公民阅读习惯，促进公民文明素养的提升"⟩
theorem rule_16a035487d98_40 (e : Evidence) (cs : List Claim) :
    review check_16a035487d98_40 e cs = .matchesText ↔ applies check_16a035487d98_40 e cs :=
  matches_iff check_16a035487d98_40 e cs
example : tests check_16a035487d98_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潮州市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9569dd383537
原文节选
第二十二条（节选）　鼓励和支持公民、法人或其他组织依法成立潮剧艺术表演、学术研究团体，或通过资助项目、赞助活动、提供设施、捐赠史料、捐赠实物等形式参与、扶持潮剧的传承发展。
政策表述与事项
-/
def check_6261a15caed8_22 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人或其他组织依法成立潮剧艺术表演、学术研究团体，或通过资助项目、赞助活动、提供设施、捐赠史料、捐赠实物等形式参与、扶持潮剧的传承发展"⟩
theorem rule_6261a15caed8_22 (e : Evidence) (cs : List Claim) :
    review check_6261a15caed8_22 e cs = .matchesText ↔ applies check_6261a15caed8_22 e cs :=
  matches_iff check_6261a15caed8_22 e cs
example : tests check_6261a15caed8_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潮州市潮州菜传承与产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f95b17e60695
原文节选
第十三条（节选）　鼓励和支持潮州菜预制菜企业与行业协会、高等院校、科研院所合作开展预制菜全产业链研究，加大预制菜研发力度，研制潮州特色预制菜品。
政策表述与事项
-/
def check_1958b54b07d0_13 : Rule := ⟨"", [.encourage, .support], .none, "潮州菜预制菜企业与行业协会、高等院校、科研院所合作开展预制菜全产业链研究，加大预制菜研发力度，研制潮州特色预制菜品"⟩
theorem rule_1958b54b07d0_13 (e : Evidence) (cs : List Claim) :
    review check_1958b54b07d0_13 e cs = .matchesText ↔ applies check_1958b54b07d0_13 e cs :=
  matches_iff check_1958b54b07d0_13 e cs
example : tests check_1958b54b07d0_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潮州市潮州菜传承与产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f95b17e60695
原文节选
第十六条（节选）　鼓励和支持有条件的老字号潮州菜餐饮企业参与组织大众化技能培训、烹饪技艺传承，开展潮州菜文化研究，研究开发潮州菜新菜品、小吃。
政策表述与资格
-/
def check_1958b54b07d0_16 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "老字号潮州菜餐饮企业参与组织大众化技能培训、烹饪技艺传承，开展潮州菜文化研究，研究开发潮州菜新菜品、小吃"⟩
theorem rule_1958b54b07d0_16 (e : Evidence) (cs : List Claim) :
    review check_1958b54b07d0_16 e cs = .matchesText ↔ applies check_1958b54b07d0_16 e cs :=
  matches_iff check_1958b54b07d0_16 e cs
example : tests check_1958b54b07d0_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《潮州市潮州菜传承与产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f95b17e60695
原文节选
第二十条（节选）　鼓励和支持有条件的县（区）人民政府、潮州菜餐饮企业或其他社会组织结合潮州菜美食城（街）、酒店和景区建设，配套建设潮州菜文化展示场所、潮州菜主题博物馆或虚拟博物馆等展示体验平台。
政策表述与资格
-/
def check_1958b54b07d0_20 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "县（区）人民政府、潮州菜餐饮企业或其他社会组织结合潮州菜美食城（街）、酒店和景区建设，配套建设潮州菜文化展示场所、潮州菜主题博物馆或虚拟博物馆等展示体验平台"⟩
theorem rule_1958b54b07d0_20 (e : Evidence) (cs : List Claim) :
    review check_1958b54b07d0_20 e cs = .matchesText ↔ applies check_1958b54b07d0_20 e cs :=
  matches_iff check_1958b54b07d0_20 e cs
example : tests check_1958b54b07d0_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《潮州市潮州菜传承与产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f95b17e60695
原文节选
第二十二条（节选）　鼓励潮州菜餐饮企业利用潮商和海外华侨华人的商业网络资源，采取合作经营、特许经营、培训餐饮人才等方式，对外输出潮州菜品牌、人才和技术服务。
政策表述与事项
-/
def check_1958b54b07d0_22 : Rule := ⟨"", [.encourage], .none, "潮州菜餐饮企业利用潮商和海外华侨华人的商业网络资源，采取合作经营、特许经营、培训餐饮人才等方式，对外输出潮州菜品牌、人才和技术服务"⟩
theorem rule_1958b54b07d0_22 (e : Evidence) (cs : List Claim) :
    review check_1958b54b07d0_22 e cs = .matchesText ↔ applies check_1958b54b07d0_22 e cs :=
  matches_iff check_1958b54b07d0_22 e cs
example : tests check_1958b54b07d0_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潮州市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017979e0bd823b02
原文节选
第八条（节选）　鼓励、支持公民、法人和其他组织依法成立畲族文化保护社会组织，广泛开展畲族文化保护工作。
政策表述与事项
-/
def check_87f4c2b0d161_8 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织依法成立畲族文化保护社会组织，广泛开展畲族文化保护工作"⟩
theorem rule_87f4c2b0d161_8 (e : Evidence) (cs : List Claim) :
    review check_87f4c2b0d161_8 e cs = .matchesText ↔ applies check_87f4c2b0d161_8 e cs :=
  matches_iff check_87f4c2b0d161_8 e cs
example : tests check_87f4c2b0d161_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文节选
第三十五条（节选）　鼓励和支持社会力量挖掘、利用红色文化资源，借助工艺美术产业，创作、设计和推广红色文化特色的工艺品、纪念品，推进红色文化资源与工艺美术产业融合发展。
政策表述与事项
-/
def check_c27a8ab3f674_35 : Rule := ⟨"", [.encourage, .support], .none, "社会力量挖掘、利用红色文化资源，借助工艺美术产业，创作、设计和推广红色文化特色的工艺品、纪念品，推进红色文化资源与工艺美术产业融合发展"⟩
theorem rule_c27a8ab3f674_35 (e : Evidence) (cs : List Claim) :
    review check_c27a8ab3f674_35 e cs = .matchesText ↔ applies check_c27a8ab3f674_35 e cs :=
  matches_iff check_c27a8ab3f674_35 e cs
example : tests check_c27a8ab3f674_35 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
