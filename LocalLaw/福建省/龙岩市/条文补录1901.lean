import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《龙岩市实施河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7a087a4e03
原文节选
第六条（节选）　鼓励村（居）民委员会通过制定村规民约、居民公约，对河湖管理保护作出约定。
政策表述与事项
-/
def check_7a4ff55686e5_6 : Rule := ⟨"", [.encourage], .none, "村（居）民委员会通过制定村规民约、居民公约，对河湖管理保护作出约定"⟩
theorem rule_7a4ff55686e5_6 (e : Evidence) (cs : List Claim) :
    review check_7a4ff55686e5_6 e cs = .matchesText ↔ applies check_7a4ff55686e5_6 e cs :=
  matches_iff check_7a4ff55686e5_6 e cs
example : tests check_7a4ff55686e5_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《龙岩市实施河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7a087a4e03
原文节选
第二十四条（节选）　支持公安机关、人民检察院、人民法院在办理破坏河湖水环境的刑事、民事案件中探索建立河湖生态恢复性司法机制，综合运用刑事处罚与民事赔偿等责任承担方式，依法责令破坏河湖水环境行为人履行河湖生态恢复责任，实现办案的法律效果、社会效果和生态效果的有机统一。
政策表述与事项
-/
def check_7a4ff55686e5_24 : Rule := ⟨"", [.support], .none, "公安机关、人民检察院、人民法院在办理破坏河湖水环境的刑事、民事案件中探索建立河湖生态恢复性司法机制，综合运用刑事处罚与民事赔偿等责任承担方式，依法责令破坏河湖水环境行为人履行河湖生态恢复责任，实现办案的法律效果、社会效果和生态效果的有机统一"⟩
theorem rule_7a4ff55686e5_24 (e : Evidence) (cs : List Claim) :
    review check_7a4ff55686e5_24 e cs = .matchesText ↔ applies check_7a4ff55686e5_24 e cs :=
  matches_iff check_7a4ff55686e5_24 e cs
example : tests check_7a4ff55686e5_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文节选
第八条（节选）　鼓励、支持单位和个人通过研究、收藏、展示、传承、捐赠、志愿服务等方式，参与客家文化保护工作。
政策表述与事项
-/
def check_c731c0733e39_8 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人通过研究、收藏、展示、传承、捐赠、志愿服务等方式，参与客家文化保护工作"⟩
theorem rule_c731c0733e39_8 (e : Evidence) (cs : List Claim) :
    review check_c731c0733e39_8 e cs = .matchesText ↔ applies check_c731c0733e39_8 e cs :=
  matches_iff check_c731c0733e39_8 e cs
example : tests check_c731c0733e39_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文节选
第二十六条（节选）　鼓励媒体开设专栏，开展客家文化宣传，普及客家文化知识，提高公众客家文化保护传承意识。
政策表述与事项
-/
def check_c731c0733e39_26 : Rule := ⟨"", [.encourage], .none, "媒体开设专栏，开展客家文化宣传，普及客家文化知识，提高公众客家文化保护传承意识"⟩
theorem rule_c731c0733e39_26 (e : Evidence) (cs : List Claim) :
    review check_c731c0733e39_26 e cs = .matchesText ↔ applies check_c731c0733e39_26 e cs :=
  matches_iff check_c731c0733e39_26 e cs
example : tests check_c731c0733e39_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文节选
第三十三条（节选）　鼓励和支持举办保护、传承客家文化的重大文化活动，加强与梅州、赣南等其他客家地区、港澳台以及海外客家群体和组织的文化交流合作，开展联谊活动，促进客家文化的传播、交流与合作。
政策表述与事项
-/
def check_c731c0733e39_33 : Rule := ⟨"", [.encourage, .support], .none, "举办保护、传承客家文化的重大文化活动，加强与梅州、赣南等其他客家地区、港澳台以及海外客家群体和组织的文化交流合作，开展联谊活动，促进客家文化的传播、交流与合作"⟩
theorem rule_c731c0733e39_33 (e : Evidence) (cs : List Claim) :
    review check_c731c0733e39_33 e cs = .matchesText ↔ applies check_c731c0733e39_33 e cs :=
  matches_iff check_c731c0733e39_33 e cs
example : tests check_c731c0733e39_33 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文节选
第二十三条（节选）　鼓励单位和个人履行社会责任，开展扶老、助残、济困、助学、赈灾、医疗救助等慈善公益活动，依法保护慈善组织和从事慈善活动人员的合法权益。
政策表述与事项
-/
def check_6e514d429798_23 : Rule := ⟨"", [.encourage], .none, "单位和个人履行社会责任，开展扶老、助残、济困、助学、赈灾、医疗救助等慈善公益活动，依法保护慈善组织和从事慈善活动人员的合法权益"⟩
theorem rule_6e514d429798_23 (e : Evidence) (cs : List Claim) :
    review check_6e514d429798_23 e cs = .matchesText ↔ applies check_6e514d429798_23 e cs :=
  matches_iff check_6e514d429798_23 e cs
example : tests check_6e514d429798_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文节选
第二十六条（节选）　鼓励小区业主通过共同制定管理规约等形式，约定本物业管理区域内文明行为准则。
政策表述与事项
-/
def check_6e514d429798_26 : Rule := ⟨"", [.encourage], .none, "小区业主通过共同制定管理规约等形式，约定本物业管理区域内文明行为准则"⟩
theorem rule_6e514d429798_26 (e : Evidence) (cs : List Claim) :
    review check_6e514d429798_26 e cs = .matchesText ↔ applies check_6e514d429798_26 e cs :=
  matches_iff check_6e514d429798_26 e cs
example : tests check_6e514d429798_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《龙岩市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
原文节选
第三十条（节选）　鼓励利用红色文化遗存举办陈列、展览，开展形式多样的社会教育和服务活动。
政策表述与事项
-/
def check_099bab24fe28_30 : Rule := ⟨"", [.encourage], .none, "利用红色文化遗存举办陈列、展览，开展形式多样的社会教育和服务活动"⟩
theorem rule_099bab24fe28_30 (e : Evidence) (cs : List Claim) :
    review check_099bab24fe28_30 e cs = .matchesText ↔ applies check_099bab24fe28_30 e cs :=
  matches_iff check_099bab24fe28_30 e cs
example : tests check_099bab24fe28_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《龙岩市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
原文节选
第三十三条（节选）　鼓励和支持社会资本参与红色文化遗存的保护与利用，投资建设红色文化遗存保护设施，打造红色文化多元传播平台，培育、设计和推出红色文化旅游景区、线路和产品，推进红色文化与旅游融合发展。
政策表述与事项
-/
def check_099bab24fe28_33 : Rule := ⟨"", [.encourage, .support], .none, "社会资本参与红色文化遗存的保护与利用，投资建设红色文化遗存保护设施，打造红色文化多元传播平台，培育、设计和推出红色文化旅游景区、线路和产品，推进红色文化与旅游融合发展"⟩
theorem rule_099bab24fe28_33 (e : Evidence) (cs : List Claim) :
    review check_099bab24fe28_33 e cs = .matchesText ↔ applies check_099bab24fe28_33 e cs :=
  matches_iff check_099bab24fe28_33 e cs
example : tests check_099bab24fe28_33 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文节选
第九条（节选）　鼓励社会各界、各级组织和个人，以投资、捐赠、志愿服务等形式，参与历史文化名城的保护和利用。
政策表述与事项
-/
def check_2a2e8e301f15_9 : Rule := ⟨"", [.encourage], .none, "社会各界、各级组织和个人，以投资、捐赠、志愿服务等形式，参与历史文化名城的保护和利用"⟩
theorem rule_2a2e8e301f15_9 (e : Evidence) (cs : List Claim) :
    review check_2a2e8e301f15_9 e cs = .matchesText ↔ applies check_2a2e8e301f15_9 e cs :=
  matches_iff check_2a2e8e301f15_9 e cs
example : tests check_2a2e8e301f15_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第七条（节选）　鼓励和支持水土流失区生态文明建设的科学技术研究，提高水土流失区生态文明建设的科学技术水平，推广先进的水土保持技术，培养水土保持科学技术人才。
政策表述与事项
-/
def check_02ca895d971c_7 : Rule := ⟨"", [.encourage, .support], .none, "水土流失区生态文明建设的科学技术研究，提高水土流失区生态文明建设的科学技术水平，推广先进的水土保持技术，培养水土保持科学技术人才"⟩
theorem rule_02ca895d971c_7 (e : Evidence) (cs : List Claim) :
    review check_02ca895d971c_7 e cs = .matchesText ↔ applies check_02ca895d971c_7 e cs :=
  matches_iff check_02ca895d971c_7 e cs
example : tests check_02ca895d971c_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第三十四条（节选）　鼓励国家机关、企业事业单位和社会团体编制具有地方特色的生态文明和水土保持读本、宣传材料，定期组织生态文明和水土保持学习培训。
政策表述与事项
-/
def check_02ca895d971c_34 : Rule := ⟨"", [.encourage], .none, "国家机关、企业事业单位和社会团体编制具有地方特色的生态文明和水土保持读本、宣传材料，定期组织生态文明和水土保持学习培训"⟩
theorem rule_02ca895d971c_34 (e : Evidence) (cs : List Claim) :
    review check_02ca895d971c_34 e cs = .matchesText ↔ applies check_02ca895d971c_34 e cs :=
  matches_iff check_02ca895d971c_34 e cs
example : tests check_02ca895d971c_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第三十八条（节选）　支持公安机关、人民检察院、人民法院在办理破坏环境资源的刑事、民事案件中探索建立水土保持生态恢复性司法机制，综合运用刑事处罚与民事赔偿等责任承担方式，依法责令破坏环境资源行为人履行水土保持生态恢复责任，实现办案的法律效果、社会效果和生态效果的有机统一。
政策表述与事项
-/
def check_02ca895d971c_38 : Rule := ⟨"", [.support], .none, "公安机关、人民检察院、人民法院在办理破坏环境资源的刑事、民事案件中探索建立水土保持生态恢复性司法机制，综合运用刑事处罚与民事赔偿等责任承担方式，依法责令破坏环境资源行为人履行水土保持生态恢复责任，实现办案的法律效果、社会效果和生态效果的有机统一"⟩
theorem rule_02ca895d971c_38 (e : Evidence) (cs : List Claim) :
    review check_02ca895d971c_38 e cs = .matchesText ↔ applies check_02ca895d971c_38 e cs :=
  matches_iff check_02ca895d971c_38 e cs
example : tests check_02ca895d971c_38 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
