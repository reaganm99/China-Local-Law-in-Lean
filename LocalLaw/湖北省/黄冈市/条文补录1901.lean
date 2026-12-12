import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文节选
第二十九条（节选）　鼓励通过采取连片接管、物业城市等模式引入物业服务人，为老旧住宅小区提供专业化物业服务。
政策表述与事项
-/
def check_f1658a0f6288_29 : Rule := ⟨"", [.encourage], .none, "通过采取连片接管、物业城市等模式引入物业服务人，为老旧住宅小区提供专业化物业服务"⟩
theorem rule_f1658a0f6288_29 (e : Evidence) (cs : List Claim) :
    review check_f1658a0f6288_29 e cs = .matchesText ↔ applies check_f1658a0f6288_29 e cs :=
  matches_iff check_f1658a0f6288_29 e cs
example : tests check_f1658a0f6288_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第六条（节选）　鼓励互助性养老、结对帮扶，提倡健康老年人为患病、残疾、独居老年人提供帮助。
政策表述与事项
-/
def check_2fd93f15a258_6 : Rule := ⟨"", [.encourage], .none, "互助性养老、结对帮扶，提倡健康老年人为患病、残疾、独居老年人提供帮助"⟩
theorem rule_2fd93f15a258_6 (e : Evidence) (cs : List Claim) :
    review check_2fd93f15a258_6 e cs = .matchesText ↔ applies check_2fd93f15a258_6 e cs :=
  matches_iff check_2fd93f15a258_6 e cs
example : tests check_2fd93f15a258_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第十八条（节选）　鼓励机关、团体、企业事业单位和其他社会组织开放相关场所，为老年人提供就餐、文化、健身、娱乐等服务。
政策表述与事项
-/
def check_2fd93f15a258_18 : Rule := ⟨"", [.encourage], .none, "机关、团体、企业事业单位和其他社会组织开放相关场所，为老年人提供就餐、文化、健身、娱乐等服务"⟩
theorem rule_2fd93f15a258_18 (e : Evidence) (cs : List Claim) :
    review check_2fd93f15a258_18 e cs = .matchesText ↔ applies check_2fd93f15a258_18 e cs :=
  matches_iff check_2fd93f15a258_18 e cs
example : tests check_2fd93f15a258_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第十九条（节选）　鼓励和支持自然人、法人、非法人组织兴办养老机构，并逐步向品牌化、连锁化、标准化发展；
政策表述与事项
-/
def check_2fd93f15a258_19 : Rule := ⟨"", [.encourage, .support], .none, "自然人、法人、非法人组织兴办养老机构，并逐步向品牌化、连锁化、标准化发展"⟩
theorem rule_2fd93f15a258_19 (e : Evidence) (cs : List Claim) :
    review check_2fd93f15a258_19 e cs = .matchesText ↔ applies check_2fd93f15a258_19 e cs :=
  matches_iff check_2fd93f15a258_19 e cs
example : tests check_2fd93f15a258_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第二十九条（节选）　鼓励和支持乡村医生、农村养老机构中的护理人员发挥专业特长，为农村居家失能老年人提供上门护理服务，或者对其家庭成员进行护理指导。
政策表述与事项
-/
def check_2fd93f15a258_29 : Rule := ⟨"", [.encourage, .support], .none, "乡村医生、农村养老机构中的护理人员发挥专业特长，为农村居家失能老年人提供上门护理服务，或者对其家庭成员进行护理指导"⟩
theorem rule_2fd93f15a258_29 (e : Evidence) (cs : List Claim) :
    review check_2fd93f15a258_29 e cs = .matchesText ↔ applies check_2fd93f15a258_29 e cs :=
  matches_iff check_2fd93f15a258_29 e cs
example : tests check_2fd93f15a258_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第三十条（节选）　鼓励村民委员会将关爱老年人纳入村规民约，推动形成孝敬父母、尊重老人、互帮互助、邻里相亲的良好社会风尚。
政策表述与事项
-/
def check_2fd93f15a258_30 : Rule := ⟨"", [.encourage], .none, "村民委员会将关爱老年人纳入村规民约，推动形成孝敬父母、尊重老人、互帮互助、邻里相亲的良好社会风尚"⟩
theorem rule_2fd93f15a258_30 (e : Evidence) (cs : List Claim) :
    review check_2fd93f15a258_30 e cs = .matchesText ↔ applies check_2fd93f15a258_30 e cs :=
  matches_iff check_2fd93f15a258_30 e cs
example : tests check_2fd93f15a258_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第四十二条（节选）　鼓励和支持在养老服务组织中开发设置社会工作者岗位或者购买社会工作服务，吸引专业社会工作者和高等院校社会工作专业毕业生从事养老服务工作。
政策表述与事项
-/
def check_2fd93f15a258_42 : Rule := ⟨"", [.encourage, .support], .none, "在养老服务组织中开发设置社会工作者岗位或者购买社会工作服务，吸引专业社会工作者和高等院校社会工作专业毕业生从事养老服务工作"⟩
theorem rule_2fd93f15a258_42 (e : Evidence) (cs : List Claim) :
    review check_2fd93f15a258_42 e cs = .matchesText ↔ applies check_2fd93f15a258_42 e cs :=
  matches_iff check_2fd93f15a258_42 e cs
example : tests check_2fd93f15a258_42 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文节选
第二十条（节选）　鼓励和支持建立社会心理服务机构，完善社会心理服务体系、疏导机制和危机干预机制，开展人文关怀活动，培育自尊自信、理性平和、积极向上的社会心态。
政策表述与事项
-/
def check_32969c8180e7_20 : Rule := ⟨"", [.encourage, .support], .none, "建立社会心理服务机构，完善社会心理服务体系、疏导机制和危机干预机制，开展人文关怀活动，培育自尊自信、理性平和、积极向上的社会心态"⟩
theorem rule_32969c8180e7_20 (e : Evidence) (cs : List Claim) :
    review check_32969c8180e7_20 e cs = .matchesText ↔ applies check_32969c8180e7_20 e cs :=
  matches_iff check_32969c8180e7_20 e cs
example : tests check_32969c8180e7_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文节选
第二十一条（节选）　鼓励和支持国家机关、企业事业单位、社会团体和其他组织利用本单位场所设施设立爱心服务点，为环卫工人和其他需要帮助的人员提供饮用茶水、加热饭菜、遮风避雨、休憩如厕等便利服务。
政策表述与事项
-/
def check_32969c8180e7_21 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、企业事业单位、社会团体和其他组织利用本单位场所设施设立爱心服务点，为环卫工人和其他需要帮助的人员提供饮用茶水、加热饭菜、遮风避雨、休憩如厕等便利服务"⟩
theorem rule_32969c8180e7_21 (e : Evidence) (cs : List Claim) :
    review check_32969c8180e7_21 e cs = .matchesText ↔ applies check_32969c8180e7_21 e cs :=
  matches_iff check_32969c8180e7_21 e cs
example : tests check_32969c8180e7_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黄冈市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767e8c536da0
原文节选
第十三条（节选）　鼓励有条件的既有住宅单元采用平层入户的方式加装电梯，实现无障碍通行。
政策表述与资格
-/
def check_9b64ef0f7cd7_13 : Rule := ⟨"", [.encourage], .qualification "有条件的", "既有住宅单元采用平层入户的方式加装电梯，实现无障碍通行"⟩
theorem rule_9b64ef0f7cd7_13 (e : Evidence) (cs : List Claim) :
    review check_9b64ef0f7cd7_13 e cs = .matchesText ↔ applies check_9b64ef0f7cd7_13 e cs :=
  matches_iff check_9b64ef0f7cd7_13 e cs
example : tests check_9b64ef0f7cd7_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《黄冈市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767e8c536da0
原文节选
第二十六条（节选）　鼓励社会资本参与既有住宅加装电梯项目，建立投资主体多元的加装电梯工作模式。
政策表述与事项
-/
def check_9b64ef0f7cd7_26 : Rule := ⟨"", [.encourage], .none, "社会资本参与既有住宅加装电梯项目，建立投资主体多元的加装电梯工作模式"⟩
theorem rule_9b64ef0f7cd7_26 (e : Evidence) (cs : List Claim) :
    review check_9b64ef0f7cd7_26 e cs = .matchesText ↔ applies check_9b64ef0f7cd7_26 e cs :=
  matches_iff check_9b64ef0f7cd7_26 e cs
example : tests check_9b64ef0f7cd7_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文节选
第二十四条（节选）　鼓励村（居）民委员会选择合适的地址建设畜禽集中圈养栏舍，对村（居）民居家自养或者本村（社区）散养户的畜禽进行集中养殖，实现人畜分离和畜禽养殖废弃物集中处置。
政策表述与事项
-/
def check_6d3924ce6023_24 : Rule := ⟨"", [.encourage], .none, "村（居）民委员会选择合适的地址建设畜禽集中圈养栏舍，对村（居）民居家自养或者本村（社区）散养户的畜禽进行集中养殖，实现人畜分离和畜禽养殖废弃物集中处置"⟩
theorem rule_6d3924ce6023_24 (e : Evidence) (cs : List Claim) :
    review check_6d3924ce6023_24 e cs = .matchesText ↔ applies check_6d3924ce6023_24 e cs :=
  matches_iff check_6d3924ce6023_24 e cs
example : tests check_6d3924ce6023_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黄冈市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f836f32709
原文节选
第二十三条（节选）　鼓励社会力量采用出资、捐资、捐赠、认领等方式，参与革命遗址遗迹的保护工作。
政策表述与事项
-/
def check_4b8fcd4debff_23 : Rule := ⟨"", [.encourage], .none, "社会力量采用出资、捐资、捐赠、认领等方式，参与革命遗址遗迹的保护工作"⟩
theorem rule_4b8fcd4debff_23 (e : Evidence) (cs : List Claim) :
    review check_4b8fcd4debff_23 e cs = .matchesText ↔ applies check_4b8fcd4debff_23 e cs :=
  matches_iff check_4b8fcd4debff_23 e cs
example : tests check_4b8fcd4debff_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
