import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《四平市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a387a6f32fdf
原文节选
第十五条（节选）　鼓励热生产企业、热经营企业利用清洁能源和可再生能源，推广使用新技术、新工艺、新材料和新设备，提高热源生产效率，安全稳定提供热量，在供热期优先保障供热需求。
政策表述与事项
-/
def check_efd72403a056_15 : Rule := ⟨"", [.encourage], .none, "热生产企业、热经营企业利用清洁能源和可再生能源，推广使用新技术、新工艺、新材料和新设备，提高热源生产效率，安全稳定提供热量，在供热期优先保障供热需求"⟩
theorem rule_efd72403a056_15 (e : Evidence) (cs : List Claim) :
    review check_efd72403a056_15 e cs = .matchesText ↔ applies check_efd72403a056_15 e cs :=
  matches_iff check_efd72403a056_15 e cs
example : tests check_efd72403a056_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四平市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401684b439bf50a6f
原文节选
第七条（节选）　鼓励单位和个人通过投资、捐资、认建、认养等形式，参与绿地、树木的建设和养护，并享有绿地、树木一定期限的冠名权。
政策表述与事项
-/
def check_3161adc50523_7 : Rule := ⟨"", [.encourage], .none, "单位和个人通过投资、捐资、认建、认养等形式，参与绿地、树木的建设和养护，并享有绿地、树木一定期限的冠名权"⟩
theorem rule_3161adc50523_7 (e : Evidence) (cs : List Claim) :
    review check_3161adc50523_7 e cs = .matchesText ↔ applies check_3161adc50523_7 e cs :=
  matches_iff check_3161adc50523_7 e cs
example : tests check_3161adc50523_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四平市物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b712ead29a1
原文节选
第十五条（节选）　鼓励和支持社会资本参与物质文化遗产的开发和利用，投资建设物质文化遗产保护设施，培育、设计和推出各类文化旅游景区、线路和产品，推进物质文化遗产与旅游融合发展。
政策表述与事项
-/
def check_acbcc32b65b7_15 : Rule := ⟨"", [.encourage, .support], .none, "社会资本参与物质文化遗产的开发和利用，投资建设物质文化遗产保护设施，培育、设计和推出各类文化旅游景区、线路和产品，推进物质文化遗产与旅游融合发展"⟩
theorem rule_acbcc32b65b7_15 (e : Evidence) (cs : List Claim) :
    review check_acbcc32b65b7_15 e cs = .matchesText ↔ applies check_acbcc32b65b7_15 e cs :=
  matches_iff check_acbcc32b65b7_15 e cs
example : tests check_acbcc32b65b7_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四平市物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b712ead29a1
原文节选
第十六条（节选）　鼓励和支持市、县（市）区人民政府依托物质文化遗产建立文化公园、考古遗址公园和遗址博物馆等，打造考古研学产品，形成具有保护、收藏、科研、参观、教育、交流和服务等功能的公共空间。
政策表述与事项
-/
def check_acbcc32b65b7_16 : Rule := ⟨"", [.encourage, .support], .none, "市、县（市）区人民政府依托物质文化遗产建立文化公园、考古遗址公园和遗址博物馆等，打造考古研学产品，形成具有保护、收藏、科研、参观、教育、交流和服务等功能的公共空间"⟩
theorem rule_acbcc32b65b7_16 (e : Evidence) (cs : List Claim) :
    review check_acbcc32b65b7_16 e cs = .matchesText ↔ applies check_acbcc32b65b7_16 e cs :=
  matches_iff check_acbcc32b65b7_16 e cs
example : tests check_acbcc32b65b7_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四平市黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666f2aff80354
原文节选
第十二条（节选）　鼓励、支持黑土地向农民合作社、家庭农场和种粮大户等新型农业经营主体集中，开展土地平整，实行规模化经营、机械化耕种。
政策表述与事项
-/
def check_fb7463be5e37_12 : Rule := ⟨"", [.encourage, .support], .none, "黑土地向农民合作社、家庭农场和种粮大户等新型农业经营主体集中，开展土地平整，实行规模化经营、机械化耕种"⟩
theorem rule_fb7463be5e37_12 (e : Evidence) (cs : List Claim) :
    review check_fb7463be5e37_12 e cs = .matchesText ↔ applies check_fb7463be5e37_12 e cs :=
  matches_iff check_fb7463be5e37_12 e cs
example : tests check_fb7463be5e37_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四平玉米主食化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0468f1185b3e
原文节选
第六条（节选）　鼓励、引导农民专业合作社、家庭农场等新型农业经营主体发展订单农业，种植绿色、有机和功能化四平玉米。
政策表述与事项
-/
def check_6c291a16b780_6 : Rule := ⟨"", [.encourage, .guide], .none, "农民专业合作社、家庭农场等新型农业经营主体发展订单农业，种植绿色、有机和功能化四平玉米"⟩
theorem rule_6c291a16b780_6 (e : Evidence) (cs : List Claim) :
    review check_6c291a16b780_6 e cs = .matchesText ↔ applies check_6c291a16b780_6 e cs :=
  matches_iff check_6c291a16b780_6 e cs
example : tests check_6c291a16b780_6 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四平玉米主食化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0468f1185b3e
原文节选
第十一条（节选）　鼓励企业通过零售、直销、连锁经营、参加展销、网络直播、与商超及电商平台合作等线上线下相结合的方式，销售四平玉米食品。
政策表述与事项
-/
def check_6c291a16b780_11 : Rule := ⟨"", [.encourage], .none, "企业通过零售、直销、连锁经营、参加展销、网络直播、与商超及电商平台合作等线上线下相结合的方式，销售四平玉米食品"⟩
theorem rule_6c291a16b780_11 (e : Evidence) (cs : List Claim) :
    review check_6c291a16b780_11 e cs = .matchesText ↔ applies check_6c291a16b780_11 e cs :=
  matches_iff check_6c291a16b780_11 e cs
example : tests check_6c291a16b780_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四平玉米主食化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0468f1185b3e
原文节选
第十八条（节选）　鼓励公民、法人和其他组织将非物质文化遗产以及历史文化、节庆文化、民俗文化等与四平玉米主食化产业相融合，提升四平玉米主食化产业文化价值。
政策表述与事项
-/
def check_6c291a16b780_18 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织将非物质文化遗产以及历史文化、节庆文化、民俗文化等与四平玉米主食化产业相融合，提升四平玉米主食化产业文化价值"⟩
theorem rule_6c291a16b780_18 (e : Evidence) (cs : List Claim) :
    review check_6c291a16b780_18 e cs = .matchesText ↔ applies check_6c291a16b780_18 e cs :=
  matches_iff check_6c291a16b780_18 e cs
example : tests check_6c291a16b780_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
