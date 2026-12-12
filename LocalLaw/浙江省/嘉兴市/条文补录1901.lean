import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《嘉兴市全民健身服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881e4f3ff04ff8
原文节选
第九条（节选）　鼓励依法利用旧厂房、仓库、老旧商业设施和空闲地等闲置资源，配置相应的全民健身设施。
政策表述与事项
-/
def check_fa5b38d0eb39_9 : Rule := ⟨"", [.encourage], .none, "依法利用旧厂房、仓库、老旧商业设施和空闲地等闲置资源，配置相应的全民健身设施"⟩
theorem rule_fa5b38d0eb39_9 (e : Evidence) (cs : List Claim) :
    review check_fa5b38d0eb39_9 e cs = .matchesText ↔ applies check_fa5b38d0eb39_9 e cs :=
  matches_iff check_fa5b38d0eb39_9 e cs
example : tests check_fa5b38d0eb39_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《嘉兴市公共文化服务均衡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449be89040717
原文节选
第十条（节选）　鼓励公共文化设施管理单位投保财产责任险和意外伤害公众责任保险，保障公共文化设施安全和公众活动安全。
政策表述与事项
-/
def check_261dd8764af0_10 : Rule := ⟨"", [.encourage], .none, "公共文化设施管理单位投保财产责任险和意外伤害公众责任保险，保障公共文化设施安全和公众活动安全"⟩
theorem rule_261dd8764af0_10 (e : Evidence) (cs : List Claim) :
    review check_261dd8764af0_10 e cs = .matchesText ↔ applies check_261dd8764af0_10 e cs :=
  matches_iff check_261dd8764af0_10 e cs
example : tests check_261dd8764af0_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《嘉兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e910bc80b6855
原文节选
第七条（节选）　鼓励具备急救专业资格的公民对急危重患者按照操作规范实施紧急现场救护，其紧急现场救护行为受法律保护。
政策表述与事项
-/
def check_93a09c89a283_7 : Rule := ⟨"", [.encourage], .none, "具备急救专业资格的公民对急危重患者按照操作规范实施紧急现场救护，其紧急现场救护行为受法律保护"⟩
theorem rule_93a09c89a283_7 (e : Evidence) (cs : List Claim) :
    review check_93a09c89a283_7 e cs = .matchesText ↔ applies check_93a09c89a283_7 e cs :=
  matches_iff check_93a09c89a283_7 e cs
example : tests check_93a09c89a283_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《嘉兴市智能网联车辆道路测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce0118552f83
原文节选
第十一条（节选）　支持智能网联车辆在道路测试和示范应用充分验证基础上，开展物流、巡检、零售、环卫以及其他场景的示范运营。
政策表述与事项
-/
def check_2a059e1b9798_11 : Rule := ⟨"", [.support], .none, "智能网联车辆在道路测试和示范应用充分验证基础上，开展物流、巡检、零售、环卫以及其他场景的示范运营"⟩
theorem rule_2a059e1b9798_11 (e : Evidence) (cs : List Claim) :
    review check_2a059e1b9798_11 e cs = .matchesText ↔ applies check_2a059e1b9798_11 e cs :=
  matches_iff check_2a059e1b9798_11 e cs
example : tests check_2a059e1b9798_11 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《嘉兴市智能网联车辆道路测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce0118552f83
原文节选
第十二条（节选）　支持桐乡市在多场景、多领域开展智能网联车辆道路测试、示范应用、示范运营，推动规模化应用，探索开展商业化运营。
政策表述与事项
-/
def check_2a059e1b9798_12 : Rule := ⟨"", [.support], .none, "桐乡市在多场景、多领域开展智能网联车辆道路测试、示范应用、示范运营，推动规模化应用，探索开展商业化运营"⟩
theorem rule_2a059e1b9798_12 (e : Evidence) (cs : List Claim) :
    review check_2a059e1b9798_12 e cs = .matchesText ↔ applies check_2a059e1b9798_12 e cs :=
  matches_iff check_2a059e1b9798_12 e cs
example : tests check_2a059e1b9798_12 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《嘉兴市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b32a02d3348
原文节选
第八条（节选）　鼓励依法利用待建土地、空闲厂区、桥下空间、边角空地等闲置场地，设置临时公共停车场。
政策表述与事项
-/
def check_b6589fee1801_8 : Rule := ⟨"", [.encourage], .none, "依法利用待建土地、空闲厂区、桥下空间、边角空地等闲置场地，设置临时公共停车场"⟩
theorem rule_b6589fee1801_8 (e : Evidence) (cs : List Claim) :
    review check_b6589fee1801_8 e cs = .matchesText ↔ applies check_b6589fee1801_8 e cs :=
  matches_iff check_b6589fee1801_8 e cs
example : tests check_b6589fee1801_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《嘉兴市科创金融促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1f0240776b
原文节选
第九条（节选）　支持银行业金融机构在风险可控的前提下，与投资机构、保险机构、政府性融资担保机构等开展业务合作，在科创企业生命周期中前移金融服务。
政策表述与事项
-/
def check_5af9795e48ed_9 : Rule := ⟨"", [.support], .none, "银行业金融机构在风险可控的前提下，与投资机构、保险机构、政府性融资担保机构等开展业务合作，在科创企业生命周期中前移金融服务"⟩
theorem rule_5af9795e48ed_9 (e : Evidence) (cs : List Claim) :
    review check_5af9795e48ed_9 e cs = .matchesText ↔ applies check_5af9795e48ed_9 e cs :=
  matches_iff check_5af9795e48ed_9 e cs
example : tests check_5af9795e48ed_9 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《嘉兴市科创金融促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1f0240776b
原文节选
第十条（节选）　支持保险机构围绕科技项目研发、知识产权、科技转让服务、科技成果应用转化等领域提供保险产品，形成覆盖科创企业研发、生产、销售等各环节的保险保障。
政策表述与事项
-/
def check_5af9795e48ed_10 : Rule := ⟨"", [.support], .none, "保险机构围绕科技项目研发、知识产权、科技转让服务、科技成果应用转化等领域提供保险产品，形成覆盖科创企业研发、生产、销售等各环节的保险保障"⟩
theorem rule_5af9795e48ed_10 (e : Evidence) (cs : List Claim) :
    review check_5af9795e48ed_10 e cs = .matchesText ↔ applies check_5af9795e48ed_10 e cs :=
  matches_iff check_5af9795e48ed_10 e cs
example : tests check_5af9795e48ed_10 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《嘉兴市西塘古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a5f29f7f74787
原文节选
第十四条（节选）　鼓励和支持西塘古镇推行长三角区域社会保障卡居民服务一卡通，为持卡人在旅游观光、文化体验等领域提供便利服务。
政策表述与事项
-/
def check_91d68ef1e1d6_14 : Rule := ⟨"", [.encourage, .support], .none, "西塘古镇推行长三角区域社会保障卡居民服务一卡通，为持卡人在旅游观光、文化体验等领域提供便利服务"⟩
theorem rule_91d68ef1e1d6_14 (e : Evidence) (cs : List Claim) :
    review check_91d68ef1e1d6_14 e cs = .matchesText ↔ applies check_91d68ef1e1d6_14 e cs :=
  matches_iff check_91d68ef1e1d6_14 e cs
example : tests check_91d68ef1e1d6_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《嘉兴市西塘古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a5f29f7f74787
原文节选
第十五条（节选）　鼓励和支持西塘古镇参与长三角生态绿色一体化发展示范区江南水乡古镇生态文旅圈建设，促进古镇文化和旅游融合发展。
政策表述与事项
-/
def check_91d68ef1e1d6_15 : Rule := ⟨"", [.encourage, .support], .none, "西塘古镇参与长三角生态绿色一体化发展示范区江南水乡古镇生态文旅圈建设，促进古镇文化和旅游融合发展"⟩
theorem rule_91d68ef1e1d6_15 (e : Evidence) (cs : List Claim) :
    review check_91d68ef1e1d6_15 e cs = .matchesText ↔ applies check_91d68ef1e1d6_15 e cs :=
  matches_iff check_91d68ef1e1d6_15 e cs
example : tests check_91d68ef1e1d6_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
