import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《中卫市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072813342617
原文节选
第八条（节选）　倡导本地车辆在节假日、双休日不占或者少占用公共停车资源，缓解机动车停放压力。
政策表述与事项
-/
def check_be880f346a46_8 : Rule := ⟨"", [.advocate], .none, "本地车辆在节假日、双休日不占或者少占用公共停车资源，缓解机动车停放压力"⟩
theorem rule_be880f346a46_8 (e : Evidence) (cs : List Claim) :
    review check_be880f346a46_8 e cs = .matchesText ↔ applies check_be880f346a46_8 e cs :=
  matches_iff check_be880f346a46_8 e cs
example : tests check_be880f346a46_8 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中卫市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a93479a93d07
原文节选
第七条（节选）　鼓励相关行业协会、动物保护组织、志愿者组织和个人参与养犬管理和服务，开展宣传教育活动。
政策表述与事项
-/
def check_b8e19ce71264_7 : Rule := ⟨"", [.encourage], .none, "相关行业协会、动物保护组织、志愿者组织和个人参与养犬管理和服务，开展宣传教育活动"⟩
theorem rule_b8e19ce71264_7 (e : Evidence) (cs : List Claim) :
    review check_b8e19ce71264_7 e cs = .matchesText ↔ applies check_b8e19ce71264_7 e cs :=
  matches_iff check_b8e19ce71264_7 e cs
example : tests check_b8e19ce71264_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中卫市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a2afb6a00bd
原文节选
第二十二条（节选）　鼓励并支持清水河流域协同保护的科学技术研究，积极推广先进技术应用，提升流域协同保护的科技水平。
政策表述与事项
-/
def check_0c516cd0c8c6_22 : Rule := ⟨"", [.encourage, .support], .none, "清水河流域协同保护的科学技术研究，积极推广先进技术应用，提升流域协同保护的科技水平"⟩
theorem rule_0c516cd0c8c6_22 (e : Evidence) (cs : List Claim) :
    review check_0c516cd0c8c6_22 e cs = .matchesText ↔ applies check_0c516cd0c8c6_22 e cs :=
  matches_iff check_0c516cd0c8c6_22 e cs
example : tests check_0c516cd0c8c6_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中卫市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c81516d4330aa
原文节选
第二十一条（节选）　鼓励单位和个人开展符合湿地保护要求的生态旅游、生态农业、生态教育、自然体验等活动，适度控制种植养殖等湿地利用规模。
政策表述与事项
-/
def check_cbccb66906a4_21 : Rule := ⟨"", [.encourage], .none, "单位和个人开展符合湿地保护要求的生态旅游、生态农业、生态教育、自然体验等活动，适度控制种植养殖等湿地利用规模"⟩
theorem rule_cbccb66906a4_21 (e : Evidence) (cs : List Claim) :
    review check_cbccb66906a4_21 e cs = .matchesText ↔ applies check_cbccb66906a4_21 e cs :=
  matches_iff check_cbccb66906a4_21 e cs
example : tests check_cbccb66906a4_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
