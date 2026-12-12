import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《景德镇市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176adbf4e382c37
原文节选
第二十条（节选）　鼓励单位在招考、招聘时，同等条件下优先录用、聘用道德模范、见义勇为人员、文明市民、优秀志愿者、无偿献血奉献奖获得者等先进人物。
政策表述与事项
-/
def check_1a007cf594d0_20 : Rule := ⟨"", [.encourage], .none, "单位在招考、招聘时，同等条件下优先录用、聘用道德模范、见义勇为人员、文明市民、优秀志愿者、无偿献血奉献奖获得者等先进人物"⟩
theorem rule_1a007cf594d0_20 (e : Evidence) (cs : List Claim) :
    review check_1a007cf594d0_20 e cs = .matchesText ↔ applies check_1a007cf594d0_20 e cs :=
  matches_iff check_1a007cf594d0_20 e cs
example : tests check_1a007cf594d0_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《景德镇市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176adbf4e382c37
原文节选
第二十三条（节选）　鼓励乡（镇）人民政府、街道办事处和村（居）民委员会将文明行为纳入乡（村）规民约和社区居民公约，推动移风易俗，治理陈规陋习，推进基层文明建设。
政策表述与事项
-/
def check_1a007cf594d0_23 : Rule := ⟨"", [.encourage], .none, "乡（镇）人民政府、街道办事处和村（居）民委员会将文明行为纳入乡（村）规民约和社区居民公约，推动移风易俗，治理陈规陋习，推进基层文明建设"⟩
theorem rule_1a007cf594d0_23 (e : Evidence) (cs : List Claim) :
    review check_1a007cf594d0_23 e cs = .matchesText ↔ applies check_1a007cf594d0_23 e cs :=
  matches_iff check_1a007cf594d0_23 e cs
example : tests check_1a007cf594d0_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《景德镇市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded
原文节选
第六条（节选）　鼓励单位和个人参与道路交通安全志愿服务，在公安机关交通管理部门的组织指导下，协助维护道路交通秩序。
政策表述与事项
-/
def check_25e421d70eb8_6 : Rule := ⟨"", [.encourage], .none, "单位和个人参与道路交通安全志愿服务，在公安机关交通管理部门的组织指导下，协助维护道路交通秩序"⟩
theorem rule_25e421d70eb8_6 (e : Evidence) (cs : List Claim) :
    review check_25e421d70eb8_6 e cs = .matchesText ↔ applies check_25e421d70eb8_6 e cs :=
  matches_iff check_25e421d70eb8_6 e cs
example : tests check_25e421d70eb8_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第三十条（节选）　鼓励在城乡规划和建设中体现陶瓷文化特色，将具有陶瓷文化特色的经典性元素、标志性符号以及列入名录的陶瓷文化资源应用于公共建筑、公共场所、交通设施等的设计、装饰或者命名。
政策表述与事项
-/
def check_1b8a3df69929_30 : Rule := ⟨"", [.encourage], .none, "在城乡规划和建设中体现陶瓷文化特色，将具有陶瓷文化特色的经典性元素、标志性符号以及列入名录的陶瓷文化资源应用于公共建筑、公共场所、交通设施等的设计、装饰或者命名"⟩
theorem rule_1b8a3df69929_30 (e : Evidence) (cs : List Claim) :
    review check_1b8a3df69929_30 e cs = .matchesText ↔ applies check_1b8a3df69929_30 e cs :=
  matches_iff check_1b8a3df69929_30 e cs
example : tests check_1b8a3df69929_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第三十二条（节选）　鼓励陶瓷文化研究机构、民间陶瓷文化团体、代表性传承人和技艺代表人通过艺术理论研究、艺术创作、优秀作品展演等方式，对外开展陶瓷文化传播、交流与合作。
政策表述与事项
-/
def check_1b8a3df69929_32 : Rule := ⟨"", [.encourage], .none, "陶瓷文化研究机构、民间陶瓷文化团体、代表性传承人和技艺代表人通过艺术理论研究、艺术创作、优秀作品展演等方式，对外开展陶瓷文化传播、交流与合作"⟩
theorem rule_1b8a3df69929_32 (e : Evidence) (cs : List Claim) :
    review check_1b8a3df69929_32 e cs = .matchesText ↔ applies check_1b8a3df69929_32 e cs :=
  matches_iff check_1b8a3df69929_32 e cs
example : tests check_1b8a3df69929_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第三十三条（节选）　鼓励和支持中小学通过陶瓷文化进校园、组织学生参观陶瓷展览等活动，开展陶瓷文化教育。
政策表述与事项
-/
def check_1b8a3df69929_33 : Rule := ⟨"", [.encourage, .support], .none, "中小学通过陶瓷文化进校园、组织学生参观陶瓷展览等活动，开展陶瓷文化教育"⟩
theorem rule_1b8a3df69929_33 (e : Evidence) (cs : List Claim) :
    review check_1b8a3df69929_33 e cs = .matchesText ↔ applies check_1b8a3df69929_33 e cs :=
  matches_iff check_1b8a3df69929_33 e cs
example : tests check_1b8a3df69929_33 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第四十条（节选）　鼓励和引导生产者使用绿色包装和减量包装。
政策表述与事项
-/
def check_1b8a3df69929_40 : Rule := ⟨"", [.encourage, .guide], .none, "生产者使用绿色包装和减量包装"⟩
theorem rule_1b8a3df69929_40 (e : Evidence) (cs : List Claim) :
    review check_1b8a3df69929_40 e cs = .matchesText ↔ applies check_1b8a3df69929_40 e cs :=
  matches_iff check_1b8a3df69929_40 e cs
example : tests check_1b8a3df69929_40 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
