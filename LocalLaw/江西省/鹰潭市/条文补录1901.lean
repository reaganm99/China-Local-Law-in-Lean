import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《鹰潭市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7310636510b3
原文节选
第十六条（节选）　支持人民法院建立重整识别、预重整等破产拯救机制，促进具有营运价值的困境企业及时获得重整救济。
政策表述与事项
-/
def check_cb71a0211777_16 : Rule := ⟨"", [.support], .none, "人民法院建立重整识别、预重整等破产拯救机制，促进具有营运价值的困境企业及时获得重整救济"⟩
theorem rule_cb71a0211777_16 (e : Evidence) (cs : List Claim) :
    review check_cb71a0211777_16 e cs = .matchesText ↔ applies check_cb71a0211777_16 e cs :=
  matches_iff check_cb71a0211777_16 e cs
example : tests check_cb71a0211777_16 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鹰潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e094030dc205a
原文节选
第二十六条（节选）　鼓励相关行业协会制定文明服务规范，提升行业服务水平。
政策表述与事项
-/
def check_5847a1d72e0f_26 : Rule := ⟨"", [.encourage], .none, "相关行业协会制定文明服务规范，提升行业服务水平"⟩
theorem rule_5847a1d72e0f_26 (e : Evidence) (cs : List Claim) :
    review check_5847a1d72e0f_26 e cs = .matchesText ↔ applies check_5847a1d72e0f_26 e cs :=
  matches_iff check_5847a1d72e0f_26 e cs
example : tests check_5847a1d72e0f_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第二十五条（节选）　引导、支持数字化企业加强技术研发和成果转化，提升竞争力。
政策表述与事项
-/
def check_bc6261e59dc5_25 : Rule := ⟨"", [.guide, .support], .none, "数字化企业加强技术研发和成果转化，提升竞争力"⟩
theorem rule_bc6261e59dc5_25 (e : Evidence) (cs : List Claim) :
    review check_bc6261e59dc5_25 e cs = .matchesText ↔ applies check_bc6261e59dc5_25 e cs :=
  matches_iff check_bc6261e59dc5_25 e cs
example : tests check_bc6261e59dc5_25 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第二十七条（节选）　引导、支持旅游、金融、物流等服务行业建立和完善全市统一的公共服务平台，构建现代服务业体系，推进管理模式和服务方式创新，提升服务业整体实力和竞争力。
政策表述与事项
-/
def check_bc6261e59dc5_27 : Rule := ⟨"", [.guide, .support], .none, "旅游、金融、物流等服务行业建立和完善全市统一的公共服务平台，构建现代服务业体系，推进管理模式和服务方式创新，提升服务业整体实力和竞争力"⟩
theorem rule_bc6261e59dc5_27 (e : Evidence) (cs : List Claim) :
    review check_bc6261e59dc5_27 e cs = .matchesText ↔ applies check_bc6261e59dc5_27 e cs :=
  matches_iff check_bc6261e59dc5_27 e cs
example : tests check_bc6261e59dc5_27 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鹰潭市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b388ba51e297e
原文节选
第十四条（节选）　引导和支持市政、环卫、园林等单位以及有关企业等生产经营主体，利用经过生态净化后收集、积蓄的雨水进行道路浇洒、园林绿地灌溉和工业生产。
政策表述与事项
-/
def check_d0f5bd8db979_14 : Rule := ⟨"", [.guide, .support], .none, "市政、环卫、园林等单位以及有关企业等生产经营主体，利用经过生态净化后收集、积蓄的雨水进行道路浇洒、园林绿地灌溉和工业生产"⟩
theorem rule_d0f5bd8db979_14 (e : Evidence) (cs : List Claim) :
    review check_d0f5bd8db979_14 e cs = .matchesText ↔ applies check_d0f5bd8db979_14 e cs :=
  matches_iff check_d0f5bd8db979_14 e cs
example : tests check_d0f5bd8db979_14 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
