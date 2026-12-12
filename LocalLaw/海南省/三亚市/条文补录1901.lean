import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《三亚市乡村民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f36df20344f
原文节选
第二十八条（节选）　鼓励乡村民宿经营者投保公众责任险、火灾事故险、人身意外伤害险等商业保险，防范经营风险。
政策表述与事项
-/
def check_c97512fdbe0e_28 : Rule := ⟨"", [.encourage], .none, "乡村民宿经营者投保公众责任险、火灾事故险、人身意外伤害险等商业保险，防范经营风险"⟩
theorem rule_c97512fdbe0e_28 (e : Evidence) (cs : List Claim) :
    review check_c97512fdbe0e_28 e cs = .matchesText ↔ applies check_c97512fdbe0e_28 e cs :=
  matches_iff check_c97512fdbe0e_28 e cs
example : tests check_c97512fdbe0e_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文节选
第二十五条（节选）　支持行业协会制定扬尘污染防治规范，加强行业自律管理。
政策表述与事项
-/
def check_b054d8ec9ad5_25 : Rule := ⟨"", [.support], .none, "行业协会制定扬尘污染防治规范，加强行业自律管理"⟩
theorem rule_b054d8ec9ad5_25 (e : Evidence) (cs : List Claim) :
    review check_b054d8ec9ad5_25 e cs = .matchesText ↔ applies check_b054d8ec9ad5_25 e cs :=
  matches_iff check_b054d8ec9ad5_25 e cs
example : tests check_b054d8ec9ad5_25 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《三亚市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bfbd76cf2340
原文节选
第九条（节选）　鼓励国家机关、企业事业单位、人民团体和其他社会组织，向社会开放专用停车场以及文化、体育、科教等内部设施。
政策表述与事项
-/
def check_0dba877a5a9f_9 : Rule := ⟨"", [.encourage], .none, "国家机关、企业事业单位、人民团体和其他社会组织，向社会开放专用停车场以及文化、体育、科教等内部设施"⟩
theorem rule_0dba877a5a9f_9 (e : Evidence) (cs : List Claim) :
    review check_0dba877a5a9f_9 e cs = .matchesText ↔ applies check_0dba877a5a9f_9 e cs :=
  matches_iff check_0dba877a5a9f_9 e cs
example : tests check_0dba877a5a9f_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《三亚市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bfbd76cf2340
原文节选
第十一条（节选）　鼓励行业协会、企业事业单位、公共场所和公共设施经营管理单位以及其他社会组织，根据本行业、本单位特点，依法制定文明行为公约、守则。
政策表述与事项
-/
def check_0dba877a5a9f_11 : Rule := ⟨"", [.encourage], .none, "行业协会、企业事业单位、公共场所和公共设施经营管理单位以及其他社会组织，根据本行业、本单位特点，依法制定文明行为公约、守则"⟩
theorem rule_0dba877a5a9f_11 (e : Evidence) (cs : List Claim) :
    review check_0dba877a5a9f_11 e cs = .matchesText ↔ applies check_0dba877a5a9f_11 e cs :=
  matches_iff check_0dba877a5a9f_11 e cs
example : tests check_0dba877a5a9f_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《三亚市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e965f2a304ac3
原文节选
第三十七条（节选）　支持机关、企事业单位在加强安全管理的前提下，在非工作时间段向社会开放专用停车场。
政策表述与事项
-/
def check_1c2267857186_37 : Rule := ⟨"", [.support], .none, "机关、企事业单位在加强安全管理的前提下，在非工作时间段向社会开放专用停车场"⟩
theorem rule_1c2267857186_37 (e : Evidence) (cs : List Claim) :
    review check_1c2267857186_37 e cs = .matchesText ↔ applies check_1c2267857186_37 e cs :=
  matches_iff check_1c2267857186_37 e cs
example : tests check_1c2267857186_37 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《三亚市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf8f80c55187
原文节选
第七条（节选）　鼓励、支持社会力量通过投资、捐赠、志愿服务等方式，参与河道的整治、保护和利用。
政策表述与事项
-/
def check_6dc159cc91c3_7 : Rule := ⟨"", [.encourage, .support], .none, "社会力量通过投资、捐赠、志愿服务等方式，参与河道的整治、保护和利用"⟩
theorem rule_6dc159cc91c3_7 (e : Evidence) (cs : List Claim) :
    review check_6dc159cc91c3_7 e cs = .matchesText ↔ applies check_6dc159cc91c3_7 e cs :=
  matches_iff check_6dc159cc91c3_7 e cs
example : tests check_6dc159cc91c3_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《三亚市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eeed0c8aa43e2
原文节选
第七条（节选）　鼓励电梯制造、使用、维护保养等单位单独或者联合投保电梯安全责任保险，推进对学校、医院、车站、客运码头、机场、商场、体育场馆、展览馆、公园、旅游景区等公众聚集场所的电梯投保电梯安全责任保险。
政策表述与事项
-/
def check_c81e1785719e_7 : Rule := ⟨"", [.encourage], .none, "电梯制造、使用、维护保养等单位单独或者联合投保电梯安全责任保险，推进对学校、医院、车站、客运码头、机场、商场、体育场馆、展览馆、公园、旅游景区等公众聚集场所的电梯投保电梯安全责任保险"⟩
theorem rule_c81e1785719e_7 (e : Evidence) (cs : List Claim) :
    review check_c81e1785719e_7 e cs = .matchesText ↔ applies check_c81e1785719e_7 e cs :=
  matches_iff check_c81e1785719e_7 e cs
example : tests check_c81e1785719e_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《三亚市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b1e7932018b2373d36f141c
原文节选
第四条（节选）　鼓励、支持开展对餐厨垃圾处理的科学研究和工艺改良，促进餐厨垃圾的资源化利用和无害化处理。
政策表述与事项
-/
def check_fcd175a53953_4 : Rule := ⟨"", [.encourage, .support], .none, "开展对餐厨垃圾处理的科学研究和工艺改良，促进餐厨垃圾的资源化利用和无害化处理"⟩
theorem rule_fcd175a53953_4 (e : Evidence) (cs : List Claim) :
    review check_fcd175a53953_4 e cs = .matchesText ↔ applies check_fcd175a53953_4 e cs :=
  matches_iff check_fcd175a53953_4 e cs
example : tests check_fcd175a53953_4 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
