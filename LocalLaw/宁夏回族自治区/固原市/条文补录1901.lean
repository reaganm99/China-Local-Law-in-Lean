import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《固原市北朝隋唐墓地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167975f005e1ddb
原文节选
第二十四条（节选）　鼓励利用出土文物及其研究成果，宣传固原北朝隋唐墓地独特的历史文化价值，开发文博创意产品及衍生产品。
政策表述与事项
-/
def check_0562b9d3673a_24 : Rule := ⟨"", [.encourage], .none, "利用出土文物及其研究成果，宣传固原北朝隋唐墓地独特的历史文化价值，开发文博创意产品及衍生产品"⟩
theorem rule_0562b9d3673a_24 (e : Evidence) (cs : List Claim) :
    review check_0562b9d3673a_24 e cs = .matchesText ↔ applies check_0562b9d3673a_24 e cs :=
  matches_iff check_0562b9d3673a_24 e cs
example : tests check_0562b9d3673a_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《固原市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f6d288108bc
原文节选
第四条（节选）　鼓励、支持环境卫生的科学技术研究，推广运用先进技术和智能系统，逐步建立垃圾收集、运输、处置信息平台，提高城市环境卫生管理水平。
政策表述与事项
-/
def check_e7fe43f9acce_4 : Rule := ⟨"", [.encourage, .support], .none, "环境卫生的科学技术研究，推广运用先进技术和智能系统，逐步建立垃圾收集、运输、处置信息平台，提高城市环境卫生管理水平"⟩
theorem rule_e7fe43f9acce_4 (e : Evidence) (cs : List Claim) :
    review check_e7fe43f9acce_4 e cs = .matchesText ↔ applies check_e7fe43f9acce_4 e cs :=
  matches_iff check_e7fe43f9acce_4 e cs
example : tests check_e7fe43f9acce_4 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《固原市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3c471886c81
原文节选
第十一条（节选）　倡导厚养薄葬，提倡在公墓集中安葬、节地生态安葬，采取网上祭奠、鲜花祭扫等绿色祭祀方式。
政策表述与事项
-/
def check_52b903b3ab1c_11 : Rule := ⟨"", [.advocate], .none, "厚养薄葬，提倡在公墓集中安葬、节地生态安葬，采取网上祭奠、鲜花祭扫等绿色祭祀方式"⟩
theorem rule_52b903b3ab1c_11 (e : Evidence) (cs : List Claim) :
    review check_52b903b3ab1c_11 e cs = .matchesText ↔ applies check_52b903b3ab1c_11 e cs :=
  matches_iff check_52b903b3ab1c_11 e cs
example : tests check_52b903b3ab1c_11 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《固原市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3c471886c81
原文节选
第十三条（节选）　倡导健康文明的人际交往，提倡满月、庆生、祝寿、乔迁、升学等喜事以家宴庆贺为主俭办，反对大操大办、铺张浪费、人情攀附、随礼攀比等行为。
政策表述与事项
-/
def check_52b903b3ab1c_13 : Rule := ⟨"", [.advocate], .none, "健康文明的人际交往，提倡满月、庆生、祝寿、乔迁、升学等喜事以家宴庆贺为主俭办，反对大操大办、铺张浪费、人情攀附、随礼攀比等行为"⟩
theorem rule_52b903b3ab1c_13 (e : Evidence) (cs : List Claim) :
    review check_52b903b3ab1c_13 e cs = .matchesText ↔ applies check_52b903b3ab1c_13 e cs :=
  matches_iff check_52b903b3ab1c_13 e cs
example : tests check_52b903b3ab1c_13 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文节选
第三十四条（节选）　鼓励高等院校、科研院所、其他社会组织和个人开展红色文化学术研究，创作文学、影视、音乐、美术及其他艺术作品，传播红色文化精神。
政策表述与事项
-/
def check_131dc940e8c6_34 : Rule := ⟨"", [.encourage], .none, "高等院校、科研院所、其他社会组织和个人开展红色文化学术研究，创作文学、影视、音乐、美术及其他艺术作品，传播红色文化精神"⟩
theorem rule_131dc940e8c6_34 (e : Evidence) (cs : List Claim) :
    review check_131dc940e8c6_34 e cs = .matchesText ↔ applies check_131dc940e8c6_34 e cs :=
  matches_iff check_131dc940e8c6_34 e cs
example : tests check_131dc940e8c6_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
