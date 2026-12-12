import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第四十二条（节选）　鼓励红色文化资源丰富的县（市、区）利用红色文化遗址举办陈列、展览，开展形式多样的革命传统教育和服务活动。
政策表述与事项
-/
def check_44cd8f29d895_42 : Rule := ⟨"", [.encourage], .none, "红色文化资源丰富的县（市、区）利用红色文化遗址举办陈列、展览，开展形式多样的革命传统教育和服务活动"⟩
theorem rule_44cd8f29d895_42 (e : Evidence) (cs : List Claim) :
    review check_44cd8f29d895_42 e cs = .matchesText ↔ applies check_44cd8f29d895_42 e cs :=
  matches_iff check_44cd8f29d895_42 e cs
example : tests check_44cd8f29d895_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《遵义市农村公路管理养护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199099586962ce0
原文节选
第二十九条（节选）　鼓励、倡导单位和个人以自愿捐资、筹资、投劳等方式参与农村公路的养护工作。
政策表述与事项
-/
def check_be816bd445be_29 : Rule := ⟨"", [.encourage, .advocate], .none, "单位和个人以自愿捐资、筹资、投劳等方式参与农村公路的养护工作"⟩
theorem rule_be816bd445be_29 (e : Evidence) (cs : List Claim) :
    review check_be816bd445be_29 e cs = .matchesText ↔ applies check_be816bd445be_29 e cs :=
  matches_iff check_be816bd445be_29 e cs
example : tests check_be816bd445be_29 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《遵义市制止餐饮浪费行为办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a914bf88b2f84
原文节选
第十三条（节选）　鼓励旅游餐饮服务经营者根据游客需要，提供量少样多的分餐服务，满足游客体验本地特色餐饮需求。
政策表述与事项
-/
def check_ae4a7c487d4c_13 : Rule := ⟨"", [.encourage], .none, "旅游餐饮服务经营者根据游客需要，提供量少样多的分餐服务，满足游客体验本地特色餐饮需求"⟩
theorem rule_ae4a7c487d4c_13 (e : Evidence) (cs : List Claim) :
    review check_ae4a7c487d4c_13 e cs = .matchesText ↔ applies check_ae4a7c487d4c_13 e cs :=
  matches_iff check_ae4a7c487d4c_13 e cs
example : tests check_ae4a7c487d4c_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《遵义市制止餐饮浪费行为办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a914bf88b2f84
原文节选
第十七条（节选）　鼓励饮食民俗活动守正创新，结合绿色餐饮要求，优化饮食份量，避免造成浪费。
政策表述与事项
-/
def check_ae4a7c487d4c_17 : Rule := ⟨"", [.encourage], .none, "饮食民俗活动守正创新，结合绿色餐饮要求，优化饮食份量，避免造成浪费"⟩
theorem rule_ae4a7c487d4c_17 (e : Evidence) (cs : List Claim) :
    review check_ae4a7c487d4c_17 e cs = .matchesText ↔ applies check_ae4a7c487d4c_17 e cs :=
  matches_iff check_ae4a7c487d4c_17 e cs
example : tests check_ae4a7c487d4c_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《遵义市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862ee6cb092b52
原文节选
第七条（节选）　鼓励开展园林城市、园林居住小区（单位）和优质园林工程创建活动，推动城市绿化事业发展。
政策表述与事项
-/
def check_1ee5a8e4eebe_7 : Rule := ⟨"", [.encourage], .none, "开展园林城市、园林居住小区（单位）和优质园林工程创建活动，推动城市绿化事业发展"⟩
theorem rule_1ee5a8e4eebe_7 (e : Evidence) (cs : List Claim) :
    review check_1ee5a8e4eebe_7 e cs = .matchesText ↔ applies check_1ee5a8e4eebe_7 e cs :=
  matches_iff check_1ee5a8e4eebe_7 e cs
example : tests check_1ee5a8e4eebe_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《遵义市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c7e10180260
原文节选
第八条（节选）　鼓励和支持老年人组织、慈善组织、社会工作服务机构、志愿服务组织等社会组织，在居家养老服务工作中发挥积极作用。
政策表述与事项
-/
def check_512b1c21eed5_8 : Rule := ⟨"", [.encourage, .support], .none, "老年人组织、慈善组织、社会工作服务机构、志愿服务组织等社会组织，在居家养老服务工作中发挥积极作用"⟩
theorem rule_512b1c21eed5_8 (e : Evidence) (cs : List Claim) :
    review check_512b1c21eed5_8 e cs = .matchesText ↔ applies check_512b1c21eed5_8 e cs :=
  matches_iff check_512b1c21eed5_8 e cs
example : tests check_512b1c21eed5_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《遵义市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c7e10180260
原文节选
第十八条（节选）　支持乡镇卫生院、社区卫生服务中心等基层医疗卫生服务机构和具备医疗服务能力的养老机构，与居家养老服务组织建立签约服务关系，为居家老年人提供医疗护理、健康管理等整合式的医养结合服务。
政策表述与事项
-/
def check_512b1c21eed5_18 : Rule := ⟨"", [.support], .none, "乡镇卫生院、社区卫生服务中心等基层医疗卫生服务机构和具备医疗服务能力的养老机构，与居家养老服务组织建立签约服务关系，为居家老年人提供医疗护理、健康管理等整合式的医养结合服务"⟩
theorem rule_512b1c21eed5_18 (e : Evidence) (cs : List Claim) :
    review check_512b1c21eed5_18 e cs = .matchesText ↔ applies check_512b1c21eed5_18 e cs :=
  matches_iff check_512b1c21eed5_18 e cs
example : tests check_512b1c21eed5_18 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《遵义市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c7e10180260
原文节选
第二十五条（节选）　鼓励用人单位在老年人失能或者患病住院治疗期间，给予其子女以及其他依法负有赡养、扶养义务的人工作时间内一定的护理照料时间，或者采取弹性工时、线上工作等方式为照料老年人提供便利。
政策表述与事项
-/
def check_512b1c21eed5_25 : Rule := ⟨"", [.encourage], .none, "用人单位在老年人失能或者患病住院治疗期间，给予其子女以及其他依法负有赡养、扶养义务的人工作时间内一定的护理照料时间，或者采取弹性工时、线上工作等方式为照料老年人提供便利"⟩
theorem rule_512b1c21eed5_25 (e : Evidence) (cs : List Claim) :
    review check_512b1c21eed5_25 e cs = .matchesText ↔ applies check_512b1c21eed5_25 e cs :=
  matches_iff check_512b1c21eed5_25 e cs
example : tests check_512b1c21eed5_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第四十一条（节选）　鼓励和引导现有工业项目入驻工业园区等区域。
政策表述与事项
-/
def check_1c72648fcff6_41 : Rule := ⟨"", [.encourage, .guide], .none, "现有工业项目入驻工业园区等区域"⟩
theorem rule_1c72648fcff6_41 (e : Evidence) (cs : List Claim) :
    review check_1c72648fcff6_41 e cs = .matchesText ↔ applies check_1c72648fcff6_41 e cs :=
  matches_iff check_1c72648fcff6_41 e cs
example : tests check_1c72648fcff6_41 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第四十四条（节选）　鼓励实行排污许可管理的企业事业单位和其他生产经营者通过开展清洁生产审核、技术改造等措施减少重点水污染物排放，对减少的重点水污染物排放总量控制指标依法实行有偿使用和转让制度。
政策表述与事项
-/
def check_1c72648fcff6_44 : Rule := ⟨"", [.encourage], .none, "实行排污许可管理的企业事业单位和其他生产经营者通过开展清洁生产审核、技术改造等措施减少重点水污染物排放，对减少的重点水污染物排放总量控制指标依法实行有偿使用和转让制度"⟩
theorem rule_1c72648fcff6_44 (e : Evidence) (cs : List Claim) :
    review check_1c72648fcff6_44 e cs = .matchesText ↔ applies check_1c72648fcff6_44 e cs :=
  matches_iff check_1c72648fcff6_44 e cs
example : tests check_1c72648fcff6_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《遵义市现代山地特色高效农业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcbc8e7b3841
原文节选
第十四条（节选）　鼓励和支持各类经营主体与文旅创意机构、旅游企业、高等院校、科研机构等合作，开发融入遵义红色文化与山地特色农业元素的文旅产品；
政策表述与事项
-/
def check_6e353f3c5383_14 : Rule := ⟨"", [.encourage, .support], .none, "各类经营主体与文旅创意机构、旅游企业、高等院校、科研机构等合作，开发融入遵义红色文化与山地特色农业元素的文旅产品"⟩
theorem rule_6e353f3c5383_14 (e : Evidence) (cs : List Claim) :
    review check_6e353f3c5383_14 e cs = .matchesText ↔ applies check_6e353f3c5383_14 e cs :=
  matches_iff check_6e353f3c5383_14 e cs
example : tests check_6e353f3c5383_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《遵义市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87b46b1a6730
原文节选
第二十三条（节选）　鼓励博物馆、纪念馆、档案馆、图书馆、美术馆等单位结合公众需求，灵活设置开放时间，打造多元传播平台，宣传展示红色文化。
政策表述与事项
-/
def check_450d4ff73c7e_23 : Rule := ⟨"", [.encourage], .none, "博物馆、纪念馆、档案馆、图书馆、美术馆等单位结合公众需求，灵活设置开放时间，打造多元传播平台，宣传展示红色文化"⟩
theorem rule_450d4ff73c7e_23 (e : Evidence) (cs : List Claim) :
    review check_450d4ff73c7e_23 e cs = .matchesText ↔ applies check_450d4ff73c7e_23 e cs :=
  matches_iff check_450d4ff73c7e_23 e cs
example : tests check_450d4ff73c7e_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
