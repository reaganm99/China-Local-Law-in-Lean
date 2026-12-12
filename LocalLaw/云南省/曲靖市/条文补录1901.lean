import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第六条（节选）　鼓励社会力量参与养老服务，采取政府和社会资本合作、公建民营等方式，推动养老服务业发展。
政策表述与事项
-/
def check_05e5cb713eb2_6 : Rule := ⟨"", [.encourage], .none, "社会力量参与养老服务，采取政府和社会资本合作、公建民营等方式，推动养老服务业发展"⟩
theorem rule_05e5cb713eb2_6 (e : Evidence) (cs : List Claim) :
    review check_05e5cb713eb2_6 e cs = .matchesText ↔ applies check_05e5cb713eb2_6 e cs :=
  matches_iff check_05e5cb713eb2_6 e cs
example : tests check_05e5cb713eb2_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第二十条（节选）　支持社会餐饮企业、商业零售企业和网络订餐平台等，为老年人提供社区（村）助餐服务。
政策表述与事项
-/
def check_05e5cb713eb2_20 : Rule := ⟨"", [.support], .none, "社会餐饮企业、商业零售企业和网络订餐平台等，为老年人提供社区（村）助餐服务"⟩
theorem rule_05e5cb713eb2_20 (e : Evidence) (cs : List Claim) :
    review check_05e5cb713eb2_20 e cs = .matchesText ↔ applies check_05e5cb713eb2_20 e cs :=
  matches_iff check_05e5cb713eb2_20 e cs
example : tests check_05e5cb713eb2_20 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第二十一条（节选）　支持运用互联网、物联网等技术手段，为老年人提供紧急救援服务，即时接收和处理老年人的紧急呼叫，协助联系救援。
政策表述与事项
-/
def check_05e5cb713eb2_21 : Rule := ⟨"", [.support], .none, "运用互联网、物联网等技术手段，为老年人提供紧急救援服务，即时接收和处理老年人的紧急呼叫，协助联系救援"⟩
theorem rule_05e5cb713eb2_21 (e : Evidence) (cs : List Claim) :
    review check_05e5cb713eb2_21 e cs = .matchesText ↔ applies check_05e5cb713eb2_21 e cs :=
  matches_iff check_05e5cb713eb2_21 e cs
example : tests check_05e5cb713eb2_21 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第三十二条（节选）　鼓励发展医疗健康养老服务联合体，整合医疗、康复、养老和护理资源，为老年人提供治疗期住院、康复期护理、稳定期生活照料以及临终关怀一体化的医疗、健康和养老服务。
政策表述与事项
-/
def check_05e5cb713eb2_32 : Rule := ⟨"", [.encourage], .none, "发展医疗健康养老服务联合体，整合医疗、康复、养老和护理资源，为老年人提供治疗期住院、康复期护理、稳定期生活照料以及临终关怀一体化的医疗、健康和养老服务"⟩
theorem rule_05e5cb713eb2_32 (e : Evidence) (cs : List Claim) :
    review check_05e5cb713eb2_32 e cs = .matchesText ↔ applies check_05e5cb713eb2_32 e cs :=
  matches_iff check_05e5cb713eb2_32 e cs
example : tests check_05e5cb713eb2_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第三十九条（节选）　鼓励和支持高等院校、职业技术学校和职业培训机构，开设养老服务相关专业或者培训项目，扩大养老服务人才培养规模。
政策表述与事项
-/
def check_05e5cb713eb2_39 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、职业技术学校和职业培训机构，开设养老服务相关专业或者培训项目，扩大养老服务人才培养规模"⟩
theorem rule_05e5cb713eb2_39 (e : Evidence) (cs : List Claim) :
    review check_05e5cb713eb2_39 e cs = .matchesText ↔ applies check_05e5cb713eb2_39 e cs :=
  matches_iff check_05e5cb713eb2_39 e cs
example : tests check_05e5cb713eb2_39 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第四十五条（节选）　支持养老服务机构及其从业人员建立养老服务行业组织，加强行业自律和诚信建设，促进行业规范有序发展，依法维护养老服务从业人员的合法权益。
政策表述与事项
-/
def check_05e5cb713eb2_45 : Rule := ⟨"", [.support], .none, "养老服务机构及其从业人员建立养老服务行业组织，加强行业自律和诚信建设，促进行业规范有序发展，依法维护养老服务从业人员的合法权益"⟩
theorem rule_05e5cb713eb2_45 (e : Evidence) (cs : List Claim) :
    review check_05e5cb713eb2_45 e cs = .matchesText ↔ applies check_05e5cb713eb2_45 e cs :=
  matches_iff check_05e5cb713eb2_45 e cs
example : tests check_05e5cb713eb2_45 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第十二条（节选）　鼓励当事人在法律法规规定的范围内，通过协商、谈判等方式自行达成和解协议。
政策表述与事项
-/
def check_4a84919ae7a7_12 : Rule := ⟨"", [.encourage], .none, "当事人在法律法规规定的范围内，通过协商、谈判等方式自行达成和解协议"⟩
theorem rule_4a84919ae7a7_12 (e : Evidence) (cs : List Claim) :
    review check_4a84919ae7a7_12 e cs = .matchesText ↔ applies check_4a84919ae7a7_12 e cs :=
  matches_iff check_4a84919ae7a7_12 e cs
example : tests check_4a84919ae7a7_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第十五条（节选）　鼓励登记为社会服务机构的调解组织发展，探索设立市场化运行的调解组织。
政策表述与事项
-/
def check_4a84919ae7a7_15 : Rule := ⟨"", [.encourage], .none, "登记为社会服务机构的调解组织发展，探索设立市场化运行的调解组织"⟩
theorem rule_4a84919ae7a7_15 (e : Evidence) (cs : List Claim) :
    review check_4a84919ae7a7_15 e cs = .matchesText ↔ applies check_4a84919ae7a7_15 e cs :=
  matches_iff check_4a84919ae7a7_15 e cs
example : tests check_4a84919ae7a7_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第四十四条（节选）　鼓励通过互联网办理案件在线受理、开庭、司法确认等活动，推进多元化解纠纷工作。
政策表述与事项
-/
def check_4a84919ae7a7_44 : Rule := ⟨"", [.encourage], .none, "通过互联网办理案件在线受理、开庭、司法确认等活动，推进多元化解纠纷工作"⟩
theorem rule_4a84919ae7a7_44 (e : Evidence) (cs : List Claim) :
    review check_4a84919ae7a7_44 e cs = .matchesText ↔ applies check_4a84919ae7a7_44 e cs :=
  matches_iff check_4a84919ae7a7_44 e cs
example : tests check_4a84919ae7a7_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《曲靖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448
原文节选
第十三条（节选）　鼓励支持各类志愿服务组织，开展志愿服务活动。
政策表述与事项
-/
def check_d9f392250866_13 : Rule := ⟨"", [.encourage, .support], .none, "各类志愿服务组织，开展志愿服务活动"⟩
theorem rule_d9f392250866_13 (e : Evidence) (cs : List Claim) :
    review check_d9f392250866_13 e cs = .matchesText ↔ applies check_d9f392250866_13 e cs :=
  matches_iff check_d9f392250866_13 e cs
example : tests check_d9f392250866_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《曲靖市河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f113196329e2
原文节选
第二十五条（节选）　鼓励和支持依法依规建设滨河公园、文体广场、绿地、步行道、骑游道、无障碍通道等公共服务设施，打造旅居生活、体育康养等文化旅游产业集聚区。
政策表述与事项
-/
def check_619024c77c1d_25 : Rule := ⟨"", [.encourage, .support], .none, "依法依规建设滨河公园、文体广场、绿地、步行道、骑游道、无障碍通道等公共服务设施，打造旅居生活、体育康养等文化旅游产业集聚区"⟩
theorem rule_619024c77c1d_25 (e : Evidence) (cs : List Claim) :
    review check_619024c77c1d_25 e cs = .matchesText ↔ applies check_619024c77c1d_25 e cs :=
  matches_iff check_619024c77c1d_25 e cs
example : tests check_619024c77c1d_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《曲靖市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f
原文节选
第二十七条（节选）　鼓励和支持公民、法人和其他组织利用红色资源开发旅游创意产品，促进红色资源的传承利用。
政策表述与事项
-/
def check_aa0101900a5b_27 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织利用红色资源开发旅游创意产品，促进红色资源的传承利用"⟩
theorem rule_aa0101900a5b_27 (e : Evidence) (cs : List Claim) :
    review check_aa0101900a5b_27 e cs = .matchesText ↔ applies check_aa0101900a5b_27 e cs :=
  matches_iff check_aa0101900a5b_27 e cs
example : tests check_aa0101900a5b_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
