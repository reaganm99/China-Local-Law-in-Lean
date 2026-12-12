import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《阜新市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b4ab87395ef1
原文节选
第十六条（节选）　鼓励和支持有条件的产业园区建立研发资源共享服务平台，降低企业研发成本。
政策表述与资格
-/
def check_be9b4bb2d1ff_16 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "产业园区建立研发资源共享服务平台，降低企业研发成本"⟩
theorem rule_be9b4bb2d1ff_16 (e : Evidence) (cs : List Claim) :
    review check_be9b4bb2d1ff_16 e cs = .matchesText ↔ applies check_be9b4bb2d1ff_16 e cs :=
  matches_iff check_be9b4bb2d1ff_16 e cs
example : tests check_be9b4bb2d1ff_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《阜新市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb250499
原文节选
第二十一条（节选）　鼓励和支持企业采用先进或者适用技术，利用畜禽粪便生产有机肥。
政策表述与事项
-/
def check_d37c537ce573_21 : Rule := ⟨"", [.encourage, .support], .none, "企业采用先进或者适用技术，利用畜禽粪便生产有机肥"⟩
theorem rule_d37c537ce573_21 (e : Evidence) (cs : List Claim) :
    review check_d37c537ce573_21 e cs = .matchesText ↔ applies check_d37c537ce573_21 e cs :=
  matches_iff check_d37c537ce573_21 e cs
example : tests check_d37c537ce573_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《阜新市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d850eb9411b3
原文节选
第九条（节选）　鼓励、支持单位和个人通过志愿服务等方式，为环卫工人提供休息、饮水等便利。
政策表述与事项
-/
def check_7e4537d1923e_9 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人通过志愿服务等方式，为环卫工人提供休息、饮水等便利"⟩
theorem rule_7e4537d1923e_9 (e : Evidence) (cs : List Claim) :
    review check_7e4537d1923e_9 e cs = .matchesText ↔ applies check_7e4537d1923e_9 e cs :=
  matches_iff check_7e4537d1923e_9 e cs
example : tests check_7e4537d1923e_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《阜新市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701847a169adb7aa5
原文节选
第二十三条（节选）　鼓励和支持利用工业遗产资源，综合运用互联网、大数据、云计算等信息技术手段，开展工业文艺作品创作、展览、科普和爱国主义教育等活动，弘扬工匠精神、劳模精神和企业家精神，促进阜新工业文化繁荣发展。
政策表述与事项
-/
def check_4ce0517cf3b1_23 : Rule := ⟨"", [.encourage, .support], .none, "利用工业遗产资源，综合运用互联网、大数据、云计算等信息技术手段，开展工业文艺作品创作、展览、科普和爱国主义教育等活动，弘扬工匠精神、劳模精神和企业家精神，促进阜新工业文化繁荣发展"⟩
theorem rule_4ce0517cf3b1_23 (e : Evidence) (cs : List Claim) :
    review check_4ce0517cf3b1_23 e cs = .matchesText ↔ applies check_4ce0517cf3b1_23 e cs :=
  matches_iff check_4ce0517cf3b1_23 e cs
example : tests check_4ce0517cf3b1_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《阜新市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701847a169adb7aa5
原文节选
第二十六条（节选）　鼓励和支持利用工业遗产资源，开发具有生产流程体验、历史人文与科普教育、特色产品推广等功能的工业旅游项目，完善基础设施和配套服务，打造具有地域和行业特色的工业旅游精品线路。
政策表述与事项
-/
def check_4ce0517cf3b1_26 : Rule := ⟨"", [.encourage, .support], .none, "利用工业遗产资源，开发具有生产流程体验、历史人文与科普教育、特色产品推广等功能的工业旅游项目，完善基础设施和配套服务，打造具有地域和行业特色的工业旅游精品线路"⟩
theorem rule_4ce0517cf3b1_26 (e : Evidence) (cs : List Claim) :
    review check_4ce0517cf3b1_26 e cs = .matchesText ↔ applies check_4ce0517cf3b1_26 e cs :=
  matches_iff check_4ce0517cf3b1_26 e cs
example : tests check_4ce0517cf3b1_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《阜新市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d84a6b8e7f47
原文节选
第十九条（节选）　鼓励和倡导公民文明祭祀，摒弃祭祀陋习，采取绿色节俭祭祀方式，维护公共安全和环境卫生。
政策表述与事项
-/
def check_a14bdb803209_19 : Rule := ⟨"", [.encourage, .advocate], .none, "公民文明祭祀，摒弃祭祀陋习，采取绿色节俭祭祀方式，维护公共安全和环境卫生"⟩
theorem rule_a14bdb803209_19 (e : Evidence) (cs : List Claim) :
    review check_a14bdb803209_19 e cs = .matchesText ↔ applies check_a14bdb803209_19 e cs :=
  matches_iff check_a14bdb803209_19 e cs
example : tests check_a14bdb803209_19 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《阜新市气象灾害防御与气候资源利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193524121326241
原文节选
第十九条（节选）　鼓励和支持保险机构开发巨灾保险、政策性农业保险、气象指数保险等气象保险相关产品和服务，提升社会灾害救助能力。
政策表述与事项
-/
def check_8191661c3847_19 : Rule := ⟨"", [.encourage, .support], .none, "保险机构开发巨灾保险、政策性农业保险、气象指数保险等气象保险相关产品和服务，提升社会灾害救助能力"⟩
theorem rule_8191661c3847_19 (e : Evidence) (cs : List Claim) :
    review check_8191661c3847_19 e cs = .matchesText ↔ applies check_8191661c3847_19 e cs :=
  matches_iff check_8191661c3847_19 e cs
example : tests check_8191661c3847_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《阜新市辽代城址塔墓葬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb5f83742439
原文节选
第七条（节选）　鼓励和支持通过政府与社会资本合作、社会捐资等形式筹集资金，用于辽代城址、塔、墓葬的保护和利用。
政策表述与事项
-/
def check_4552e5af0e39_7 : Rule := ⟨"", [.encourage, .support], .none, "通过政府与社会资本合作、社会捐资等形式筹集资金，用于辽代城址、塔、墓葬的保护和利用"⟩
theorem rule_4552e5af0e39_7 (e : Evidence) (cs : List Claim) :
    review check_4552e5af0e39_7 e cs = .matchesText ↔ applies check_4552e5af0e39_7 e cs :=
  matches_iff check_4552e5af0e39_7 e cs
example : tests check_4552e5af0e39_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《阜新市辽代城址塔墓葬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb5f83742439
原文节选
第十九条（节选）　鼓励和支持依托辽代文化资源，建设特色旅游景区、特色旅游目的地，发展文旅融合新业态。
政策表述与事项
-/
def check_4552e5af0e39_19 : Rule := ⟨"", [.encourage, .support], .none, "依托辽代文化资源，建设特色旅游景区、特色旅游目的地，发展文旅融合新业态"⟩
theorem rule_4552e5af0e39_19 (e : Evidence) (cs : List Claim) :
    review check_4552e5af0e39_19 e cs = .matchesText ↔ applies check_4552e5af0e39_19 e cs :=
  matches_iff check_4552e5af0e39_19 e cs
example : tests check_4552e5af0e39_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《阜新市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984819d913c0
原文节选
第二十四条（节选）　鼓励和支持在适宜开发的沙化土地上依法适度开发土地资源，发展沙区林果业、设施农业、沙区养殖业、农林产品加工业、生态旅游业、新能源产业和其他绿色产业。
政策表述与事项
-/
def check_b8d03d69c54a_24 : Rule := ⟨"", [.encourage, .support], .none, "在适宜开发的沙化土地上依法适度开发土地资源，发展沙区林果业、设施农业、沙区养殖业、农林产品加工业、生态旅游业、新能源产业和其他绿色产业"⟩
theorem rule_b8d03d69c54a_24 (e : Evidence) (cs : List Claim) :
    review check_b8d03d69c54a_24 e cs = .matchesText ↔ applies check_b8d03d69c54a_24 e cs :=
  matches_iff check_b8d03d69c54a_24 e cs
example : tests check_b8d03d69c54a_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
