import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《三门峡市仰韶文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1ba7b314ae5
原文节选
第二十四条（节选）　鼓励和支持高等院校、科研机构和专家学者开展仰韶文化遗址相关研究，加强国内外仰韶文化和考古学科研交流，挖掘阐释仰韶文化遗址的内涵和价值，服务中华文明探源工程、中原地区文明化进程研究。
政策表述与事项
-/
def check_249386732b22_24 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、科研机构和专家学者开展仰韶文化遗址相关研究，加强国内外仰韶文化和考古学科研交流，挖掘阐释仰韶文化遗址的内涵和价值，服务中华文明探源工程、中原地区文明化进程研究"⟩
theorem rule_249386732b22_24 (e : Evidence) (cs : List Claim) :
    review check_249386732b22_24 e cs = .matchesText ↔ applies check_249386732b22_24 e cs :=
  matches_iff check_249386732b22_24 e cs
example : tests check_249386732b22_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《三门峡市仰韶文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1ba7b314ae5
原文节选
第二十五条（节选）　鼓励和支持利用仰韶文化遗址出土文物及相关研究成果，活化彩陶符号、花瓣纹饰、小口尖底瓶等元素，开发特色文化创意产品和衍生产品，促进文旅文创融合发展。
政策表述与事项
-/
def check_249386732b22_25 : Rule := ⟨"", [.encourage, .support], .none, "利用仰韶文化遗址出土文物及相关研究成果，活化彩陶符号、花瓣纹饰、小口尖底瓶等元素，开发特色文化创意产品和衍生产品，促进文旅文创融合发展"⟩
theorem rule_249386732b22_25 (e : Evidence) (cs : List Claim) :
    review check_249386732b22_25 e cs = .matchesText ↔ applies check_249386732b22_25 e cs :=
  matches_iff check_249386732b22_25 e cs
example : tests check_249386732b22_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《三门峡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b52ea8762fa
原文节选
第八条（节选）　鼓励广播、电视、报刊、网络等媒体开展对传统建筑、传统风貌、非物质文化遗产等的宣传活动，展示传统村落的魅力。
政策表述与事项
-/
def check_f9f1e2a64f0d_8 : Rule := ⟨"", [.encourage], .none, "广播、电视、报刊、网络等媒体开展对传统建筑、传统风貌、非物质文化遗产等的宣传活动，展示传统村落的魅力"⟩
theorem rule_f9f1e2a64f0d_8 (e : Evidence) (cs : List Claim) :
    review check_f9f1e2a64f0d_8 e cs = .matchesText ↔ applies check_f9f1e2a64f0d_8 e cs :=
  matches_iff check_f9f1e2a64f0d_8 e cs
example : tests check_f9f1e2a64f0d_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《三门峡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b52ea8762fa
原文节选
第二十条（节选）　鼓励传统村落结合自身实际利用传统建筑开设村史馆、公共文化空间、非物质文化遗产传习基地、传统工艺作坊、传统商铺等，展示历史文化遗产，促进优秀传统文化创造性传承、创新性利用。
政策表述与事项
-/
def check_f9f1e2a64f0d_20 : Rule := ⟨"", [.encourage], .none, "传统村落结合自身实际利用传统建筑开设村史馆、公共文化空间、非物质文化遗产传习基地、传统工艺作坊、传统商铺等，展示历史文化遗产，促进优秀传统文化创造性传承、创新性利用"⟩
theorem rule_f9f1e2a64f0d_20 (e : Evidence) (cs : List Claim) :
    review check_f9f1e2a64f0d_20 e cs = .matchesText ↔ applies check_f9f1e2a64f0d_20 e cs :=
  matches_iff check_f9f1e2a64f0d_20 e cs
example : tests check_f9f1e2a64f0d_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《三门峡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb118c21b4197
原文节选
第二十三条（节选）　鼓励结合历史文化名镇名村、传统村落、地坑院的保护利用，挖掘古树名木的历史和文化价值，开展自然、历史体验活动。
政策表述与事项
-/
def check_14725648f1b8_23 : Rule := ⟨"", [.encourage], .none, "结合历史文化名镇名村、传统村落、地坑院的保护利用，挖掘古树名木的历史和文化价值，开展自然、历史体验活动"⟩
theorem rule_14725648f1b8_23 (e : Evidence) (cs : List Claim) :
    review check_14725648f1b8_23 e cs = .matchesText ↔ applies check_14725648f1b8_23 e cs :=
  matches_iff check_14725648f1b8_23 e cs
example : tests check_14725648f1b8_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文节选
第七条（节选）　鼓励、支持环境卫生的科学技术研究，推广、运用先进技术，提高城市环境卫生水平。
政策表述与事项
-/
def check_82213b7c4ea9_7 : Rule := ⟨"", [.encourage, .support], .none, "环境卫生的科学技术研究，推广、运用先进技术，提高城市环境卫生水平"⟩
theorem rule_82213b7c4ea9_7 (e : Evidence) (cs : List Claim) :
    review check_82213b7c4ea9_7 e cs = .matchesText ↔ applies check_82213b7c4ea9_7 e cs :=
  matches_iff check_82213b7c4ea9_7 e cs
example : tests check_82213b7c4ea9_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《三门峡市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
原文节选
第六条（节选）　倡导家庭成员与老年人共同生活或者就近居住。
政策表述与事项
-/
def check_5af196fa6a08_6 : Rule := ⟨"", [.advocate], .none, "家庭成员与老年人共同生活或者就近居住"⟩
theorem rule_5af196fa6a08_6 (e : Evidence) (cs : List Claim) :
    review check_5af196fa6a08_6 e cs = .matchesText ↔ applies check_5af196fa6a08_6 e cs :=
  matches_iff check_5af196fa6a08_6 e cs
example : tests check_5af196fa6a08_6 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《三门峡市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
原文节选
第十条（节选）　鼓励社会力量将闲置的医院、学校、企业厂房、商业设施、农村集体房屋以及其他可利用的社会资源，依法改造后用于居家社区养老服务。
政策表述与事项
-/
def check_5af196fa6a08_10 : Rule := ⟨"", [.encourage], .none, "社会力量将闲置的医院、学校、企业厂房、商业设施、农村集体房屋以及其他可利用的社会资源，依法改造后用于居家社区养老服务"⟩
theorem rule_5af196fa6a08_10 (e : Evidence) (cs : List Claim) :
    review check_5af196fa6a08_10 e cs = .matchesText ↔ applies check_5af196fa6a08_10 e cs :=
  matches_iff check_5af196fa6a08_10 e cs
example : tests check_5af196fa6a08_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《三门峡市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
原文节选
第十二条（节选）　鼓励和支持有条件的村设置老年人日间照料中心、农村幸福院等，为老年人提供健康指导、日间照料、助餐助浴、文化娱乐等服务。
政策表述与资格
-/
def check_5af196fa6a08_12 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "村设置老年人日间照料中心、农村幸福院等，为老年人提供健康指导、日间照料、助餐助浴、文化娱乐等服务"⟩
theorem rule_5af196fa6a08_12 (e : Evidence) (cs : List Claim) :
    review check_5af196fa6a08_12 e cs = .matchesText ↔ applies check_5af196fa6a08_12 e cs :=
  matches_iff check_5af196fa6a08_12 e cs
example : tests check_5af196fa6a08_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《三门峡市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
原文节选
第三十条（节选）　鼓励和支持有条件的高等学校、职业学校、老年大学开展云课堂、网上老年人大学等老年教育，为老年人提供教育服务。
政策表述与资格
-/
def check_5af196fa6a08_30 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "高等学校、职业学校、老年大学开展云课堂、网上老年人大学等老年教育，为老年人提供教育服务"⟩
theorem rule_5af196fa6a08_30 (e : Evidence) (cs : List Claim) :
    review check_5af196fa6a08_30 e cs = .matchesText ↔ applies check_5af196fa6a08_30 e cs :=
  matches_iff check_5af196fa6a08_30 e cs
example : tests check_5af196fa6a08_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《三门峡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
原文节选
第二十三条（节选）　鼓励车站、商场、景区、医疗卫生机构等公共场所配备母婴室，为老年人、儿童、残疾人等特殊群体配建安全便利的通行、卫生设施。
政策表述与事项
-/
def check_dfe6c882ef56_23 : Rule := ⟨"", [.encourage], .none, "车站、商场、景区、医疗卫生机构等公共场所配备母婴室，为老年人、儿童、残疾人等特殊群体配建安全便利的通行、卫生设施"⟩
theorem rule_dfe6c882ef56_23 (e : Evidence) (cs : List Claim) :
    review check_dfe6c882ef56_23 e cs = .matchesText ↔ applies check_dfe6c882ef56_23 e cs :=
  matches_iff check_dfe6c882ef56_23 e cs
example : tests check_dfe6c882ef56_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《三门峡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
原文节选
第二十四条（节选）　鼓励相关部门进乡村、进社区，组织开展法律政策宣讲与文明行为宣传教育。
政策表述与事项
-/
def check_dfe6c882ef56_24 : Rule := ⟨"", [.encourage], .none, "相关部门进乡村、进社区，组织开展法律政策宣讲与文明行为宣传教育"⟩
theorem rule_dfe6c882ef56_24 (e : Evidence) (cs : List Claim) :
    review check_dfe6c882ef56_24 e cs = .matchesText ↔ applies check_dfe6c882ef56_24 e cs :=
  matches_iff check_dfe6c882ef56_24 e cs
example : tests check_dfe6c882ef56_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《三门峡市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec4d1d3f5a5f
原文节选
第二十二条（节选）　鼓励单位和个人对红二十五军军部旧址、刘少奇旧居、八路军渑池兵站、中共陕州地委旧址、周总理视察大营纪念馆、黄河三门峡大坝等本地红色资源所蕴含的精神内涵和时代价值进行挖掘、研究和弘扬，打造红色文化品牌。
政策表述与事项
-/
def check_481235dcac19_22 : Rule := ⟨"", [.encourage], .none, "单位和个人对红二十五军军部旧址、刘少奇旧居、八路军渑池兵站、中共陕州地委旧址、周总理视察大营纪念馆、黄河三门峡大坝等本地红色资源所蕴含的精神内涵和时代价值进行挖掘、研究和弘扬，打造红色文化品牌"⟩
theorem rule_481235dcac19_22 (e : Evidence) (cs : List Claim) :
    review check_481235dcac19_22 e cs = .matchesText ↔ applies check_481235dcac19_22 e cs :=
  matches_iff check_481235dcac19_22 e cs
example : tests check_481235dcac19_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《三门峡市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec4d1d3f5a5f
原文节选
第二十六条（节选）　鼓励运用现代科技手段展览展示红色资源，增强生动性、互动性、体验性和时代性。
政策表述与事项
-/
def check_481235dcac19_26 : Rule := ⟨"", [.encourage], .none, "运用现代科技手段展览展示红色资源，增强生动性、互动性、体验性和时代性"⟩
theorem rule_481235dcac19_26 (e : Evidence) (cs : List Claim) :
    review check_481235dcac19_26 e cs = .matchesText ↔ applies check_481235dcac19_26 e cs :=
  matches_iff check_481235dcac19_26 e cs
example : tests check_481235dcac19_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
