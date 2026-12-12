import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《毕节市乡村环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fffee402f2
原文节选
第二十五条（节选）　鼓励开展乡村环境治理科学技术研究，推广、应用先进技术，提高乡村环境治理智能化水平。
政策表述与事项
-/
def check_a2992bc77491_25 : Rule := ⟨"", [.encourage], .none, "开展乡村环境治理科学技术研究，推广、应用先进技术，提高乡村环境治理智能化水平"⟩
theorem rule_a2992bc77491_25 (e : Evidence) (cs : List Claim) :
    review check_a2992bc77491_25 e cs = .matchesText ↔ applies check_a2992bc77491_25 e cs :=
  matches_iff check_a2992bc77491_25 e cs
example : tests check_a2992bc77491_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《毕节市体育设施建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf44313c16ec
原文节选
第十八条（节选）　鼓励民办学校创造条件，向社会开放体育设施。
政策表述与事项
-/
def check_00e1b4ab477f_18 : Rule := ⟨"", [.encourage], .none, "民办学校创造条件，向社会开放体育设施"⟩
theorem rule_00e1b4ab477f_18 (e : Evidence) (cs : List Claim) :
    review check_00e1b4ab477f_18 e cs = .matchesText ↔ applies check_00e1b4ab477f_18 e cs :=
  matches_iff check_00e1b4ab477f_18 e cs
example : tests check_00e1b4ab477f_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文节选
第十条（节选）　鼓励研究、推广和应用城乡规划先进技术，推进城乡规划标准化、信息化建设，提高城乡规划的科技水平和管理效能。
政策表述与事项
-/
def check_2022ca70e534_10 : Rule := ⟨"", [.encourage], .none, "研究、推广和应用城乡规划先进技术，推进城乡规划标准化、信息化建设，提高城乡规划的科技水平和管理效能"⟩
theorem rule_2022ca70e534_10 (e : Evidence) (cs : List Claim) :
    review check_2022ca70e534_10 e cs = .matchesText ↔ applies check_2022ca70e534_10 e cs :=
  matches_iff check_2022ca70e534_10 e cs
example : tests check_2022ca70e534_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《毕节市城市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a33285cea38e1
原文节选
第八条（节选）　鼓励公民、法人和其他组织以捐赠、资助、志愿服务等方式，依法参与城市公园和广场的建设、服务等活动。
政策表述与事项
-/
def check_04dc8b47d38f_8 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织以捐赠、资助、志愿服务等方式，依法参与城市公园和广场的建设、服务等活动"⟩
theorem rule_04dc8b47d38f_8 (e : Evidence) (cs : List Claim) :
    review check_04dc8b47d38f_8 e cs = .matchesText ↔ applies check_04dc8b47d38f_8 e cs :=
  matches_iff check_04dc8b47d38f_8 e cs
example : tests check_04dc8b47d38f_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《毕节市城市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a33285cea38e1
原文节选
第二十条（节选）　鼓励和支持有条件的城市公园和广场设置自动噪声监测设备和公共电子显示屏，实时监测噪声值。
政策表述与资格
-/
def check_04dc8b47d38f_20 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "城市公园和广场设置自动噪声监测设备和公共电子显示屏，实时监测噪声值"⟩
theorem rule_04dc8b47d38f_20 (e : Evidence) (cs : List Claim) :
    review check_04dc8b47d38f_20 e cs = .matchesText ↔ applies check_04dc8b47d38f_20 e cs :=
  matches_iff check_04dc8b47d38f_20 e cs
example : tests check_04dc8b47d38f_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《毕节市多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf12d25cf03c4
原文节选
第九条（节选）　鼓励新闻媒体发挥媒体融合发展优势和作用，开展纠纷多元化解法律知识和典型案例的公益宣传。
政策表述与事项
-/
def check_8818c79ee13a_9 : Rule := ⟨"", [.encourage], .none, "新闻媒体发挥媒体融合发展优势和作用，开展纠纷多元化解法律知识和典型案例的公益宣传"⟩
theorem rule_8818c79ee13a_9 (e : Evidence) (cs : List Claim) :
    review check_8818c79ee13a_9 e cs = .matchesText ↔ applies check_8818c79ee13a_9 e cs :=
  matches_iff check_8818c79ee13a_9 e cs
example : tests check_8818c79ee13a_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《毕节市多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf12d25cf03c4
原文节选
第二十七条（节选）　鼓励设立心理工作室，引入心理咨询师参与纠纷化解工作，为当事人提供专业的心理辅导、情绪疏解、家庭关系调适等心理疏导服务，防范化解因心理问题引发的纠纷。
政策表述与事项
-/
def check_8818c79ee13a_27 : Rule := ⟨"", [.encourage], .none, "设立心理工作室，引入心理咨询师参与纠纷化解工作，为当事人提供专业的心理辅导、情绪疏解、家庭关系调适等心理疏导服务，防范化解因心理问题引发的纠纷"⟩
theorem rule_8818c79ee13a_27 (e : Evidence) (cs : List Claim) :
    review check_8818c79ee13a_27 e cs = .matchesText ↔ applies check_8818c79ee13a_27 e cs :=
  matches_iff check_8818c79ee13a_27 e cs
example : tests check_8818c79ee13a_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《毕节市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
原文节选
第三十八条（节选）　鼓励支持广播、电视、报刊、网络平台和手机客户端等媒体积极开展文明行为宣传工作，宣传褒扬文明行为，批评不文明行为。
政策表述与事项
-/
def check_4000e221409e_38 : Rule := ⟨"", [.encourage, .support], .none, "广播、电视、报刊、网络平台和手机客户端等媒体积极开展文明行为宣传工作，宣传褒扬文明行为，批评不文明行为"⟩
theorem rule_4000e221409e_38 (e : Evidence) (cs : List Claim) :
    review check_4000e221409e_38 e cs = .matchesText ↔ applies check_4000e221409e_38 e cs :=
  matches_iff check_4000e221409e_38 e cs
example : tests check_4000e221409e_38 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《毕节市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7a708e10c74
原文节选
第八条（节选）　鼓励、支持海绵城市建设科学研究和技术创新，推广应用海绵城市建设的新材料、新技术、新产品。
政策表述与事项
-/
def check_fa3347508eea_8 : Rule := ⟨"", [.encourage, .support], .none, "海绵城市建设科学研究和技术创新，推广应用海绵城市建设的新材料、新技术、新产品"⟩
theorem rule_fa3347508eea_8 (e : Evidence) (cs : List Claim) :
    review check_fa3347508eea_8 e cs = .matchesText ↔ applies check_fa3347508eea_8 e cs :=
  matches_iff check_fa3347508eea_8 e cs
example : tests check_fa3347508eea_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文节选
第三十一条（节选）　鼓励和引导物业服务人运用新技术、新方法，促进互联网、物联网和人工智能等技术与物业服务的融合，提供定制化产品和个性化服务。
政策表述与事项
-/
def check_b1a783e046e3_31 : Rule := ⟨"", [.encourage, .guide], .none, "物业服务人运用新技术、新方法，促进互联网、物联网和人工智能等技术与物业服务的融合，提供定制化产品和个性化服务"⟩
theorem rule_b1a783e046e3_31 (e : Evidence) (cs : List Claim) :
    review check_b1a783e046e3_31 e cs = .matchesText ↔ applies check_b1a783e046e3_31 e cs :=
  matches_iff check_b1a783e046e3_31 e cs
example : tests check_b1a783e046e3_31 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《毕节市织金古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fd55042830
原文节选
第二十六条（节选）　鼓励织金古城内的居民依法从事与织金古城保护相适应的经营活动，展示当地传统生产生活方式，开展民俗文化活动，参与织金古城保护利用。
政策表述与事项
-/
def check_3ce9f09745cc_26 : Rule := ⟨"", [.encourage], .none, "织金古城内的居民依法从事与织金古城保护相适应的经营活动，展示当地传统生产生活方式，开展民俗文化活动，参与织金古城保护利用"⟩
theorem rule_3ce9f09745cc_26 (e : Evidence) (cs : List Claim) :
    review check_3ce9f09745cc_26 e cs = .matchesText ↔ applies check_3ce9f09745cc_26 e cs :=
  matches_iff check_3ce9f09745cc_26 e cs
example : tests check_3ce9f09745cc_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《毕节市织金古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fd55042830
原文节选
第三十五条（节选）　鼓励运用大数据、云计算、互联网、物联网等现代信息技术，提高织金古城保护、管理和利用水平，推动织金古城保护与现代科技融合发展。
政策表述与事项
-/
def check_3ce9f09745cc_35 : Rule := ⟨"", [.encourage], .none, "运用大数据、云计算、互联网、物联网等现代信息技术，提高织金古城保护、管理和利用水平，推动织金古城保护与现代科技融合发展"⟩
theorem rule_3ce9f09745cc_35 (e : Evidence) (cs : List Claim) :
    review check_3ce9f09745cc_35 e cs = .matchesText ↔ applies check_3ce9f09745cc_35 e cs :=
  matches_iff check_3ce9f09745cc_35 e cs
example : tests check_3ce9f09745cc_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
