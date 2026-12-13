import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第五十二条（节选）　自贸试验区应当建设生物医药公共技术服务平台和开放性专业实验室，为生物医药相关技术研究提供服务和技术支撑。
地方机构职责与政策事项的具体对应
-/
-- 仅列应当建设的两类服务设施。第一项取「自贸试验区」这类主体或条件，第二项取「生物医药公共技术服务平台」这类对应事项。
def listedPair_908c937e56f6_52 (scope item : String) : Bool :=
  (["自贸试验区"] : List String).contains scope && (["生物医药公共技术服务平台", "开放性专业实验室"] : List String).contains item
theorem rule_908c937e56f6_52 (s i : String) :
    listedPair_908c937e56f6_52 s i = true ↔ s ∈ (["自贸试验区"] : List String) ∧ i ∈ (["生物医药公共技术服务平台", "开放性专业实验室"] : List String) := by
  simp only [listedPair_908c937e56f6_52, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_908c937e56f6_52 "自贸试验区" "生物医药公共技术服务平台" = true := by decide
example : listedPair_908c937e56f6_52 "自贸试验区" "开放性专业实验室" = true := by decide
example : listedPair_908c937e56f6_52 "自贸试验区" "未列事项" = false := by decide
example : listedPair_908c937e56f6_52 "未列对象" "开放性专业实验室" = false := by decide

/- 《浙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752eef14be0634
原文节选
第十六条（节选）　学校组织学生军事训练活动，应当根据学生的生理、心理特点，合理安排军事训练的时间、科目和强度，制定安全预案，采取安全防护措施，保障学生的人身安全。
地方机构职责与政策事项的具体对应
-/
-- 只译学校对学生的保护义务。第一项取「学校组织学生军事训练活动」这类主体或条件，第二项取「制定安全预案」这类对应事项。
def listedPair_f85d4123949c_16 (scope item : String) : Bool :=
  (["学校组织学生军事训练活动"] : List String).contains scope && (["制定安全预案", "采取安全防护措施", "保障学生的人身安全"] : List String).contains item
theorem rule_f85d4123949c_16 (s i : String) :
    listedPair_f85d4123949c_16 s i = true ↔ s ∈ (["学校组织学生军事训练活动"] : List String) ∧ i ∈ (["制定安全预案", "采取安全防护措施", "保障学生的人身安全"] : List String) := by
  simp only [listedPair_f85d4123949c_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f85d4123949c_16 "学校组织学生军事训练活动" "制定安全预案" = true := by decide
example : listedPair_f85d4123949c_16 "学校组织学生军事训练活动" "保障学生的人身安全" = true := by decide
example : listedPair_f85d4123949c_16 "学校组织学生军事训练活动" "未列事项" = false := by decide
example : listedPair_f85d4123949c_16 "未列对象" "保障学生的人身安全" = false := by decide

end LocalLaw.Supplement
