import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《吕梁市乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f7b573c0f73eb
原文节选
第十六条（节选）　鼓励和支持有条件的村庄，开展一村一公园建设。
政策表述与资格
-/
def check_9fe9c63433b4_16 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "村庄，开展一村一公园建设"⟩
theorem rule_9fe9c63433b4_16 (e : Evidence) (cs : List Claim) :
    review check_9fe9c63433b4_16 e cs = .matchesText ↔ applies check_9fe9c63433b4_16 e cs :=
  matches_iff check_9fe9c63433b4_16 e cs
example : tests check_9fe9c63433b4_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文节选
第三十一条（节选）　鼓励结合古镇古村落、古民居和文物单位保护，充分挖掘古树名木的历史、文化、生态、科研价值，通过建设古树名木公园、保护小区、科普和生态文明教育基地等，对古树名木进行适度开发利用。
政策表述与事项
-/
def check_b1187f136563_31 : Rule := ⟨"", [.encourage], .none, "结合古镇古村落、古民居和文物单位保护，充分挖掘古树名木的历史、文化、生态、科研价值，通过建设古树名木公园、保护小区、科普和生态文明教育基地等，对古树名木进行适度开发利用"⟩
theorem rule_b1187f136563_31 (e : Evidence) (cs : List Claim) :
    review check_b1187f136563_31 e cs = .matchesText ↔ applies check_b1187f136563_31 e cs :=
  matches_iff check_b1187f136563_31 e cs
example : tests check_b1187f136563_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吕梁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e05201995a6097dc2f77
原文节选
第七条（节选）　鼓励创作反映志愿精神的优秀文化作品、文创产品，多角度展示志愿服务事业发展成果。
政策表述与事项
-/
def check_7909668449e0_7 : Rule := ⟨"", [.encourage], .none, "创作反映志愿精神的优秀文化作品、文创产品，多角度展示志愿服务事业发展成果"⟩
theorem rule_7909668449e0_7 (e : Evidence) (cs : List Claim) :
    review check_7909668449e0_7 e cs = .matchesText ↔ applies check_7909668449e0_7 e cs :=
  matches_iff check_7909668449e0_7 e cs
example : tests check_7909668449e0_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吕梁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e05201995a6097dc2f77
原文节选
第八条（节选）　鼓励交通场站、文化体育场馆、医疗机构、旅游景区、商业街区等公共场所以及公共交通工具的管理单位、运营单位，通过广告牌、宣传栏、公共视听载体等设施，开展志愿服务宣传活动。
政策表述与事项
-/
def check_7909668449e0_8 : Rule := ⟨"", [.encourage], .none, "交通场站、文化体育场馆、医疗机构、旅游景区、商业街区等公共场所以及公共交通工具的管理单位、运营单位，通过广告牌、宣传栏、公共视听载体等设施，开展志愿服务宣传活动"⟩
theorem rule_7909668449e0_8 (e : Evidence) (cs : List Claim) :
    review check_7909668449e0_8 e cs = .matchesText ↔ applies check_7909668449e0_8 e cs :=
  matches_iff check_7909668449e0_8 e cs
example : tests check_7909668449e0_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第三十二条（节选）　倡导村（居）民委员会建立健全村（居）民议事会、红白理事会等群众组织，开展乡风家风评议，褒扬乡村新风，改变乡村陋习。
政策表述与事项
-/
def check_bc072e6bf9dd_32 : Rule := ⟨"", [.advocate], .none, "村（居）民委员会建立健全村（居）民议事会、红白理事会等群众组织，开展乡风家风评议，褒扬乡村新风，改变乡村陋习"⟩
theorem rule_bc072e6bf9dd_32 (e : Evidence) (cs : List Claim) :
    review check_bc072e6bf9dd_32 e cs = .matchesText ↔ applies check_bc072e6bf9dd_32 e cs :=
  matches_iff check_bc072e6bf9dd_32 e cs
example : tests check_bc072e6bf9dd_32 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吕梁市碛口古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e0338a5016bc
原文节选
第五条（节选）　鼓励单位和个人通过捐赠、投资和提供技术服务等方式，参与古镇的保护、管理和利用。
政策表述与事项
-/
def check_f835dac31e6c_5 : Rule := ⟨"", [.encourage], .none, "单位和个人通过捐赠、投资和提供技术服务等方式，参与古镇的保护、管理和利用"⟩
theorem rule_f835dac31e6c_5 (e : Evidence) (cs : List Claim) :
    review check_f835dac31e6c_5 e cs = .matchesText ↔ applies check_f835dac31e6c_5 e cs :=
  matches_iff check_f835dac31e6c_5 e cs
example : tests check_f835dac31e6c_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吕梁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828dd786bab
原文节选
第二十六条（节选）　鼓励和支持公民、法人和其他组织通过研究、收藏、展示、传承、捐赠、志愿服务等方式，参与非物质文化遗产项目保护工作。
政策表述与事项
-/
def check_ee9e0fdf7f8b_26 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织通过研究、收藏、展示、传承、捐赠、志愿服务等方式，参与非物质文化遗产项目保护工作"⟩
theorem rule_ee9e0fdf7f8b_26 (e : Evidence) (cs : List Claim) :
    review check_ee9e0fdf7f8b_26 e cs = .matchesText ↔ applies check_ee9e0fdf7f8b_26 e cs :=
  matches_iff check_ee9e0fdf7f8b_26 e cs
example : tests check_ee9e0fdf7f8b_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
