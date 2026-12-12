import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《淮北市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071
原文节选
第九条（节选）　支持符合条件的市场主体通过依法发行股票、债券，或者其他融资工具，扩大直接融资规模。
政策表述与资格
-/
def check_10063d1d9c6d_9 : Rule := ⟨"", [.support], .qualification "符合条件的", "市场主体通过依法发行股票、债券，或者其他融资工具，扩大直接融资规模"⟩
theorem rule_10063d1d9c6d_9 (e : Evidence) (cs : List Claim) :
    review check_10063d1d9c6d_9 e cs = .matchesText ↔ applies check_10063d1d9c6d_9 e cs :=
  matches_iff check_10063d1d9c6d_9 e cs
example : tests check_10063d1d9c6d_9 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《淮北市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071
原文节选
第十四条（节选）　鼓励和支持各类行业协会商会参与长三角等区域行业协会商会联盟或者产业联盟，积极开展招商推介、调研交流等招商引资、招才引智工作。
政策表述与事项
-/
def check_10063d1d9c6d_14 : Rule := ⟨"", [.encourage, .support], .none, "各类行业协会商会参与长三角等区域行业协会商会联盟或者产业联盟，积极开展招商推介、调研交流等招商引资、招才引智工作"⟩
theorem rule_10063d1d9c6d_14 (e : Evidence) (cs : List Claim) :
    review check_10063d1d9c6d_14 e cs = .matchesText ↔ applies check_10063d1d9c6d_14 e cs :=
  matches_iff check_10063d1d9c6d_14 e cs
example : tests check_10063d1d9c6d_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮北市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071
原文节选
第三十条（节选）　鼓励市场主体通过主动履行义务、纠正失信行为、消除不利影响等方式，修复自身信用。
政策表述与事项
-/
def check_10063d1d9c6d_30 : Rule := ⟨"", [.encourage], .none, "市场主体通过主动履行义务、纠正失信行为、消除不利影响等方式，修复自身信用"⟩
theorem rule_10063d1d9c6d_30 (e : Evidence) (cs : List Claim) :
    review check_10063d1d9c6d_30 e cs = .matchesText ↔ applies check_10063d1d9c6d_30 e cs :=
  matches_iff check_10063d1d9c6d_30 e cs
example : tests check_10063d1d9c6d_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮北市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071
原文节选
第三十一条（节选）　支持司法机关全面依法平等保护市场主体合法权益，依法慎用羁押性强制措施，尽量减少对市场主体生产经营的不当影响。
政策表述与事项
-/
def check_10063d1d9c6d_31 : Rule := ⟨"", [.support], .none, "司法机关全面依法平等保护市场主体合法权益，依法慎用羁押性强制措施，尽量减少对市场主体生产经营的不当影响"⟩
theorem rule_10063d1d9c6d_31 (e : Evidence) (cs : List Claim) :
    review check_10063d1d9c6d_31 e cs = .matchesText ↔ applies check_10063d1d9c6d_31 e cs :=
  matches_iff check_10063d1d9c6d_31 e cs
example : tests check_10063d1d9c6d_31 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文节选
第五条（节选）　鼓励采取特许经营、政府购买服务等形式，吸引社会资金参与投资、建设和运营排水设施。
政策表述与事项
-/
def check_2a9b5e9f7e0f_5 : Rule := ⟨"", [.encourage], .none, "采取特许经营、政府购买服务等形式，吸引社会资金参与投资、建设和运营排水设施"⟩
theorem rule_2a9b5e9f7e0f_5 (e : Evidence) (cs : List Claim) :
    review check_2a9b5e9f7e0f_5 e cs = .matchesText ↔ applies check_2a9b5e9f7e0f_5 e cs :=
  matches_iff check_2a9b5e9f7e0f_5 e cs
example : tests check_2a9b5e9f7e0f_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮北市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd
原文节选
第二十条（节选）　鼓励、支持养老机构中的护理人员为居家失能老年人提供上门护理服务，对其家庭成员进行护理指导。
政策表述与事项
-/
def check_3ac151d1dd43_20 : Rule := ⟨"", [.encourage, .support], .none, "养老机构中的护理人员为居家失能老年人提供上门护理服务，对其家庭成员进行护理指导"⟩
theorem rule_3ac151d1dd43_20 (e : Evidence) (cs : List Claim) :
    review check_3ac151d1dd43_20 e cs = .matchesText ↔ applies check_3ac151d1dd43_20 e cs :=
  matches_iff check_3ac151d1dd43_20 e cs
example : tests check_3ac151d1dd43_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮北市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d
原文节选
第十六条（节选）　鼓励国家机关、群团组织、企事业单位和其他社会组织利用本单位场所、设施设立学雷锋志愿服务站、幸福驿站、公益阅读点，为户外工作者和其他需要帮助的人员提供饮用茶水、遮风避雨、读书看报等便利服务。
政策表述与事项
-/
def check_b46706248e9c_16 : Rule := ⟨"", [.encourage], .none, "国家机关、群团组织、企事业单位和其他社会组织利用本单位场所、设施设立学雷锋志愿服务站、幸福驿站、公益阅读点，为户外工作者和其他需要帮助的人员提供饮用茶水、遮风避雨、读书看报等便利服务"⟩
theorem rule_b46706248e9c_16 (e : Evidence) (cs : List Claim) :
    review check_b46706248e9c_16 e cs = .matchesText ↔ applies check_b46706248e9c_16 e cs :=
  matches_iff check_b46706248e9c_16 e cs
example : tests check_b46706248e9c_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮北市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d
原文节选
第十七条（节选）　鼓励、支持、引导单位和个人以提供资金、技术、劳动力、智力成果、媒介资源等方式参与文明行为宣传。
政策表述与事项
-/
def check_b46706248e9c_17 : Rule := ⟨"", [.encourage, .support, .guide], .none, "单位和个人以提供资金、技术、劳动力、智力成果、媒介资源等方式参与文明行为宣传"⟩
theorem rule_b46706248e9c_17 (e : Evidence) (cs : List Claim) :
    review check_b46706248e9c_17 e cs = .matchesText ↔ applies check_b46706248e9c_17 e cs :=
  matches_iff check_b46706248e9c_17 e cs
example : tests check_b46706248e9c_17 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第三十八条（节选）　鼓励有关部门和单位利用区域淮海战役红色资源组建淮海战役红色教育联盟，开展党史学习教育、爱国主义教育、理想信念教育，进行现场教学、红色寻访、社会实践等活动。
政策表述与事项
-/
def check_d47625cdd606_38 : Rule := ⟨"", [.encourage], .none, "有关部门和单位利用区域淮海战役红色资源组建淮海战役红色教育联盟，开展党史学习教育、爱国主义教育、理想信念教育，进行现场教学、红色寻访、社会实践等活动"⟩
theorem rule_d47625cdd606_38 (e : Evidence) (cs : List Claim) :
    review check_d47625cdd606_38 e cs = .matchesText ↔ applies check_d47625cdd606_38 e cs :=
  matches_iff check_d47625cdd606_38 e cs
example : tests check_d47625cdd606_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮北市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c453d3d844ec9
原文节选
第十五条（节选）　支持淮北职业技术学院、安徽矿业职业技术学院等职业院校围绕本市重点产业培养高技能人才，建设技能大师工作室等人才培训平台。
政策表述与事项
-/
def check_d14acd4ec34f_15 : Rule := ⟨"", [.support], .none, "淮北职业技术学院、安徽矿业职业技术学院等职业院校围绕本市重点产业培养高技能人才，建设技能大师工作室等人才培训平台"⟩
theorem rule_d14acd4ec34f_15 (e : Evidence) (cs : List Claim) :
    review check_d14acd4ec34f_15 e cs = .matchesText ↔ applies check_d14acd4ec34f_15 e cs :=
  matches_iff check_d14acd4ec34f_15 e cs
example : tests check_d14acd4ec34f_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮北市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c453d3d844ec9
原文节选
第二十条（节选）　支持高等院校、科研机构、企业、科技创新服务机构以及其他组织设立投入主体多元化、管理制度现代化、运行机制市场化、用人机制灵活化，与地方产业相匹配的新型研发机构。
政策表述与事项
-/
def check_d14acd4ec34f_20 : Rule := ⟨"", [.support], .none, "高等院校、科研机构、企业、科技创新服务机构以及其他组织设立投入主体多元化、管理制度现代化、运行机制市场化、用人机制灵活化，与地方产业相匹配的新型研发机构"⟩
theorem rule_d14acd4ec34f_20 (e : Evidence) (cs : List Claim) :
    review check_d14acd4ec34f_20 e cs = .matchesText ↔ applies check_d14acd4ec34f_20 e cs :=
  matches_iff check_d14acd4ec34f_20 e cs
example : tests check_d14acd4ec34f_20 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
