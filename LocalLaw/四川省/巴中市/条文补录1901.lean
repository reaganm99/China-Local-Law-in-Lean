import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《巴中市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
原文节选
第七条（节选）　鼓励推广先进实用的乡村生活垃圾处理、其他废弃物综合利用或者处理等乡村清洁技术，促进清洁技术水平的提高。
政策表述与事项
-/
def check_d3b3ec594ca7_7 : Rule := ⟨"", [.encourage], .none, "推广先进实用的乡村生活垃圾处理、其他废弃物综合利用或者处理等乡村清洁技术，促进清洁技术水平的提高"⟩
theorem rule_d3b3ec594ca7_7 (e : Evidence) (cs : List Claim) :
    review check_d3b3ec594ca7_7 e cs = .matchesText ↔ applies check_d3b3ec594ca7_7 e cs :=
  matches_iff check_d3b3ec594ca7_7 e cs
example : tests check_d3b3ec594ca7_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《巴中市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
原文节选
第八条（节选）　鼓励社会资本参与建设和运营乡村清洁设施，提供乡村清洁服务。
政策表述与事项
-/
def check_d3b3ec594ca7_8 : Rule := ⟨"", [.encourage], .none, "社会资本参与建设和运营乡村清洁设施，提供乡村清洁服务"⟩
theorem rule_d3b3ec594ca7_8 (e : Evidence) (cs : List Claim) :
    review check_d3b3ec594ca7_8 e cs = .matchesText ↔ applies check_d3b3ec594ca7_8 e cs :=
  matches_iff check_d3b3ec594ca7_8 e cs
example : tests check_d3b3ec594ca7_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《巴中市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
原文节选
第三十二条（节选）　倡导村（居）民委员会将乡村清洁纳入乡风文明建设内容，开展乡村清洁户评选活动。
政策表述与事项
-/
def check_d3b3ec594ca7_32 : Rule := ⟨"", [.advocate], .none, "村（居）民委员会将乡村清洁纳入乡风文明建设内容，开展乡村清洁户评选活动"⟩
theorem rule_d3b3ec594ca7_32 (e : Evidence) (cs : List Claim) :
    review check_d3b3ec594ca7_32 e cs = .matchesText ↔ applies check_d3b3ec594ca7_32 e cs :=
  matches_iff check_d3b3ec594ca7_32 e cs
example : tests check_d3b3ec594ca7_32 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《巴中市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245872d27402
原文节选
第二十四条（节选）　鼓励新闻媒体广泛宣传企业家精神以及优秀企业经营者的创业故事和先进事迹，营造全社会尊重企业家的良好氛围。
政策表述与事项
-/
def check_d43d648e1cc1_24 : Rule := ⟨"", [.encourage], .none, "新闻媒体广泛宣传企业家精神以及优秀企业经营者的创业故事和先进事迹，营造全社会尊重企业家的良好氛围"⟩
theorem rule_d43d648e1cc1_24 (e : Evidence) (cs : List Claim) :
    review check_d43d648e1cc1_24 e cs = .matchesText ↔ applies check_d43d648e1cc1_24 e cs :=
  matches_iff check_d43d648e1cc1_24 e cs
example : tests check_d43d648e1cc1_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第四十六条（节选）　鼓励单位和个人开展道路交通安全志愿服务活动，宣传道路交通法律法规，在公安机关交通管理部门指导下，督促车辆驾驶人、乘车人和行人改正不文明交通行为。
政策表述与事项
-/
def check_489506208185_46 : Rule := ⟨"", [.encourage], .none, "单位和个人开展道路交通安全志愿服务活动，宣传道路交通法律法规，在公安机关交通管理部门指导下，督促车辆驾驶人、乘车人和行人改正不文明交通行为"⟩
theorem rule_489506208185_46 (e : Evidence) (cs : List Claim) :
    review check_489506208185_46 e cs = .matchesText ↔ applies check_489506208185_46 e cs :=
  matches_iff check_489506208185_46 e cs
example : tests check_489506208185_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《巴中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173506a50a01db8
原文节选
第二十三条（节选）　鼓励居住小区安装电子门禁、视频监控等设施设备，加强小区人员、车辆管理服务，对高空抛物、乱扔垃圾、张贴小广告等不文明行为进行实时监控。
政策表述与事项
-/
def check_fcefaa2f431f_23 : Rule := ⟨"", [.encourage], .none, "居住小区安装电子门禁、视频监控等设施设备，加强小区人员、车辆管理服务，对高空抛物、乱扔垃圾、张贴小广告等不文明行为进行实时监控"⟩
theorem rule_fcefaa2f431f_23 (e : Evidence) (cs : List Claim) :
    review check_fcefaa2f431f_23 e cs = .matchesText ↔ applies check_fcefaa2f431f_23 e cs :=
  matches_iff check_fcefaa2f431f_23 e cs
example : tests check_fcefaa2f431f_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文节选
第二十九条（节选）　鼓励和支持学校将石窟文化和石窟保护知识列入乡土教学内容，组织学生开展学习实践活动。
政策表述与事项
-/
def check_8a715ae5fc2c_29 : Rule := ⟨"", [.encourage, .support], .none, "学校将石窟文化和石窟保护知识列入乡土教学内容，组织学生开展学习实践活动"⟩
theorem rule_8a715ae5fc2c_29 (e : Evidence) (cs : List Claim) :
    review check_8a715ae5fc2c_29 e cs = .matchesText ↔ applies check_8a715ae5fc2c_29 e cs :=
  matches_iff check_8a715ae5fc2c_29 e cs
example : tests check_8a715ae5fc2c_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第四十一条（节选）　支持文化馆、博物馆、图书馆依托红军文物资源，进行文化创意产品开发；
政策表述与事项
-/
def check_05d6aa0fa83f_41 : Rule := ⟨"", [.support], .none, "文化馆、博物馆、图书馆依托红军文物资源，进行文化创意产品开发"⟩
theorem rule_05d6aa0fa83f_41 (e : Evidence) (cs : List Claim) :
    review check_05d6aa0fa83f_41 e cs = .matchesText ↔ applies check_05d6aa0fa83f_41 e cs :=
  matches_iff check_05d6aa0fa83f_41 e cs
example : tests check_05d6aa0fa83f_41 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
