import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第二十二条（节选）　鼓励市场主体参与绿色开放空间营运，依法以商业收益反哺运营维护。
政策表述与事项
-/
def check_4e77e667146b_22 : Rule := ⟨"", [.encourage], .none, "市场主体参与绿色开放空间营运，依法以商业收益反哺运营维护"⟩
theorem rule_4e77e667146b_22 (e : Evidence) (cs : List Claim) :
    review check_4e77e667146b_22 e cs = .matchesText ↔ applies check_4e77e667146b_22 e cs :=
  matches_iff check_4e77e667146b_22 e cs
example : tests check_4e77e667146b_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第九条（节选）　倡导家庭成员与老年人共同生活或者就近居住。
政策表述与事项
-/
def check_027ede070cb1_9 : Rule := ⟨"", [.advocate], .none, "家庭成员与老年人共同生活或者就近居住"⟩
theorem rule_027ede070cb1_9 (e : Evidence) (cs : List Claim) :
    review check_027ede070cb1_9 e cs = .matchesText ↔ applies check_027ede070cb1_9 e cs :=
  matches_iff check_027ede070cb1_9 e cs
example : tests check_027ede070cb1_9 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第三十五条（节选）　鼓励、支持商业保险机构提供适合老年人实际需求的健康保险、意外伤害保险和护理保险等产品，满足个人和家庭个性化、差异化养老保障需求。
政策表述与事项
-/
def check_027ede070cb1_35 : Rule := ⟨"", [.encourage, .support], .none, "商业保险机构提供适合老年人实际需求的健康保险、意外伤害保险和护理保险等产品，满足个人和家庭个性化、差异化养老保障需求"⟩
theorem rule_027ede070cb1_35 (e : Evidence) (cs : List Claim) :
    review check_027ede070cb1_35 e cs = .matchesText ↔ applies check_027ede070cb1_35 e cs :=
  matches_iff check_027ede070cb1_35 e cs
example : tests check_027ede070cb1_35 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第三十六条（节选）　引导社会力量利用互联网、物联网、云计算、大数据等技术，开发和应用智能化养老服务产品，为老年人提供多样化的居家养老服务。
政策表述与事项
-/
def check_027ede070cb1_36 : Rule := ⟨"", [.guide], .none, "社会力量利用互联网、物联网、云计算、大数据等技术，开发和应用智能化养老服务产品，为老年人提供多样化的居家养老服务"⟩
theorem rule_027ede070cb1_36 (e : Evidence) (cs : List Claim) :
    review check_027ede070cb1_36 e cs = .matchesText ↔ applies check_027ede070cb1_36 e cs :=
  matches_iff check_027ede070cb1_36 e cs
example : tests check_027ede070cb1_36 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第三十七条（节选）　引导企业、非营利组织等多元经营主体参与银发经济发展，推进银发经济市场主体向专业化、产业化发展，培育银发经济领域龙头企业。
政策表述与事项
-/
def check_027ede070cb1_37 : Rule := ⟨"", [.guide], .none, "企业、非营利组织等多元经营主体参与银发经济发展，推进银发经济市场主体向专业化、产业化发展，培育银发经济领域龙头企业"⟩
theorem rule_027ede070cb1_37 (e : Evidence) (cs : List Claim) :
    review check_027ede070cb1_37 e cs = .matchesText ↔ applies check_027ede070cb1_37 e cs :=
  matches_iff check_027ede070cb1_37 e cs
example : tests check_027ede070cb1_37 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文节选
第二十九条（节选）　鼓励和支持有关部门组织净菜、净砂、净石进城和回收废旧物资，实现垃圾减量化。
政策表述与事项
-/
def check_a8d377d02356_29 : Rule := ⟨"", [.encourage, .support], .none, "有关部门组织净菜、净砂、净石进城和回收废旧物资，实现垃圾减量化"⟩
theorem rule_a8d377d02356_29 (e : Evidence) (cs : List Claim) :
    review check_a8d377d02356_29 e cs = .matchesText ↔ applies check_a8d377d02356_29 e cs :=
  matches_iff check_a8d377d02356_29 e cs
example : tests check_a8d377d02356_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文节选
第四十五条（节选）　鼓励和引导燃气经营企业、燃气用户投保燃气安全责任险。
政策表述与事项
-/
def check_01e3bef050d1_45 : Rule := ⟨"", [.encourage, .guide], .none, "燃气经营企业、燃气用户投保燃气安全责任险"⟩
theorem rule_01e3bef050d1_45 (e : Evidence) (cs : List Claim) :
    review check_01e3bef050d1_45 e cs = .matchesText ↔ applies check_01e3bef050d1_45 e cs :=
  matches_iff check_01e3bef050d1_45 e cs
example : tests check_01e3bef050d1_45 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第七条（节选）　鼓励采用新技术、新方法，促进互联网与物业管理深度融合，提高物业管理质量、效率和服务水平，推动物业服务向绿色、智慧方向发展。
政策表述与事项
-/
def check_a19fcb1ab656_7 : Rule := ⟨"", [.encourage], .none, "采用新技术、新方法，促进互联网与物业管理深度融合，提高物业管理质量、效率和服务水平，推动物业服务向绿色、智慧方向发展"⟩
theorem rule_a19fcb1ab656_7 (e : Evidence) (cs : List Claim) :
    review check_a19fcb1ab656_7 e cs = .matchesText ↔ applies check_a19fcb1ab656_7 e cs :=
  matches_iff check_a19fcb1ab656_7 e cs
example : tests check_a19fcb1ab656_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文节选
第三十五条（节选）　鼓励建立节能交易平台，发挥市场调节机制作用，推进用能单位节能量交易。
政策表述与事项
-/
def check_95c5e029e881_35 : Rule := ⟨"", [.encourage], .none, "建立节能交易平台，发挥市场调节机制作用，推进用能单位节能量交易"⟩
theorem rule_95c5e029e881_35 (e : Evidence) (cs : List Claim) :
    review check_95c5e029e881_35 e cs = .matchesText ↔ applies check_95c5e029e881_35 e cs :=
  matches_iff check_95c5e029e881_35 e cs
example : tests check_95c5e029e881_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文节选
第三十六条（节选）　鼓励、支持单位和个人研究开发新能源、可再生能源和清洁能源，多渠道开展国际、国内节能信息和技术交流。
政策表述与事项
-/
def check_95c5e029e881_36 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人研究开发新能源、可再生能源和清洁能源，多渠道开展国际、国内节能信息和技术交流"⟩
theorem rule_95c5e029e881_36 (e : Evidence) (cs : List Claim) :
    review check_95c5e029e881_36 e cs = .matchesText ↔ applies check_95c5e029e881_36 e cs :=
  matches_iff check_95c5e029e881_36 e cs
example : tests check_95c5e029e881_36 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文节选
第四十一条（节选）　鼓励用能单位以行业能耗先进水平的量化指标为基准，调整用能结构、加快节能技术改造、强化节能管理，提高能源利用效率。
政策表述与事项
-/
def check_95c5e029e881_41 : Rule := ⟨"", [.encourage], .none, "用能单位以行业能耗先进水平的量化指标为基准，调整用能结构、加快节能技术改造、强化节能管理，提高能源利用效率"⟩
theorem rule_95c5e029e881_41 (e : Evidence) (cs : List Claim) :
    review check_95c5e029e881_41 e cs = .matchesText ↔ applies check_95c5e029e881_41 e cs :=
  matches_iff check_95c5e029e881_41 e cs
example : tests check_95c5e029e881_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淄博市萌山水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0236c838b763d
原文节选
第十七条（节选）　市人民政府鼓励引进资金、技术，调整库区产业结构，优先发展生态示范项目和低碳环保产业。
政策表述与事项
-/
def check_8036a5a74981_17 : Rule := ⟨"市人民政府", [.encourage], .none, "引进资金、技术，调整库区产业结构，优先发展生态示范项目和低碳环保产业"⟩
theorem rule_8036a5a74981_17 (e : Evidence) (cs : List Claim) :
    review check_8036a5a74981_17 e cs = .matchesText ↔ applies check_8036a5a74981_17 e cs :=
  matches_iff check_8036a5a74981_17 e cs
example : tests check_8036a5a74981_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淄博市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730
原文节选
第三十二条（节选）　鼓励经过急救技能培训或者具备急救专业技能的公民在急救人员到达前，对急危重症患者按照操作规范实施紧急现场救护。
政策表述与事项
-/
def check_a3808cc90842_32 : Rule := ⟨"", [.encourage], .none, "经过急救技能培训或者具备急救专业技能的公民在急救人员到达前，对急危重症患者按照操作规范实施紧急现场救护"⟩
theorem rule_a3808cc90842_32 (e : Evidence) (cs : List Claim) :
    review check_a3808cc90842_32 e cs = .matchesText ↔ applies check_a3808cc90842_32 e cs :=
  matches_iff check_a3808cc90842_32 e cs
example : tests check_a3808cc90842_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淄博市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730
原文节选
第三十九条（节选）　鼓励志愿者组织以及其他社会组织开展急救知识和技能培训，参与院前医疗急救志愿服务活动。
政策表述与事项
-/
def check_a3808cc90842_39 : Rule := ⟨"", [.encourage], .none, "志愿者组织以及其他社会组织开展急救知识和技能培训，参与院前医疗急救志愿服务活动"⟩
theorem rule_a3808cc90842_39 (e : Evidence) (cs : List Claim) :
    review check_a3808cc90842_39 e cs = .matchesText ↔ applies check_a3808cc90842_39 e cs :=
  matches_iff check_a3808cc90842_39 e cs
example : tests check_a3808cc90842_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淄博市陶瓷琉璃产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f57e61327e64
原文节选
第二十条（节选）　支持各类陶瓷琉璃文化创意新项目、新业态、新场景集聚发展，促进陶瓷琉璃文化创意产业集群建设。
政策表述与事项
-/
def check_d51f1da6bd51_20 : Rule := ⟨"", [.support], .none, "各类陶瓷琉璃文化创意新项目、新业态、新场景集聚发展，促进陶瓷琉璃文化创意产业集群建设"⟩
theorem rule_d51f1da6bd51_20 (e : Evidence) (cs : List Claim) :
    review check_d51f1da6bd51_20 e cs = .matchesText ↔ applies check_d51f1da6bd51_20 e cs :=
  matches_iff check_d51f1da6bd51_20 e cs
example : tests check_d51f1da6bd51_20 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
