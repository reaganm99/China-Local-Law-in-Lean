import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
原文节选
第八条（节选）　倡导本地车辆在节假日、双休日不占或者少占用餐饮集聚街区停车位，便利外来消费者停车。
政策表述与事项
-/
def check_566527715ce2_8 : Rule := ⟨"", [.advocate], .none, "本地车辆在节假日、双休日不占或者少占用餐饮集聚街区停车位，便利外来消费者停车"⟩
theorem rule_566527715ce2_8 (e : Evidence) (cs : List Claim) :
    review check_566527715ce2_8 e cs = .matchesText ↔ applies check_566527715ce2_8 e cs :=
  matches_iff check_566527715ce2_8 e cs
example : tests check_566527715ce2_8 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吴忠市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a26b2801187
原文节选
第二十二条（节选）　鼓励并支持清水河流域协同保护的科学技术研究，积极推广先进技术应用，提升流域协同保护的科技水平。
政策表述与事项
-/
def check_53c37b4b4f46_22 : Rule := ⟨"", [.encourage, .support], .none, "清水河流域协同保护的科学技术研究，积极推广先进技术应用，提升流域协同保护的科技水平"⟩
theorem rule_53c37b4b4f46_22 (e : Evidence) (cs : List Claim) :
    review check_53c37b4b4f46_22 e cs = .matchesText ↔ applies check_53c37b4b4f46_22 e cs :=
  matches_iff check_53c37b4b4f46_22 e cs
example : tests check_53c37b4b4f46_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吴忠市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1
原文节选
第三十四条（节选）　鼓励高等院校、科研院所、其他社会组织和个人开展红色文化遗址学术研究，创作文学、影视、音乐、美术及其他艺术作品，促进红色文化宣传和传播。
政策表述与事项
-/
def check_7dbe70dc532a_34 : Rule := ⟨"", [.encourage], .none, "高等院校、科研院所、其他社会组织和个人开展红色文化遗址学术研究，创作文学、影视、音乐、美术及其他艺术作品，促进红色文化宣传和传播"⟩
theorem rule_7dbe70dc532a_34 (e : Evidence) (cs : List Claim) :
    review check_7dbe70dc532a_34 e cs = .matchesText ↔ applies check_7dbe70dc532a_34 e cs :=
  matches_iff check_7dbe70dc532a_34 e cs
example : tests check_7dbe70dc532a_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
