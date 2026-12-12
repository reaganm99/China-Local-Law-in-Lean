import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
原文节选
第三十四条（节选）　城市饮用水供水单位应当对供水水质负责，并履行下列义务：（一）在城市饮用水水源保护区内进行日常巡查，建立水质监测体系，实时监测和定期检测取水口和出水口的水质，与当地生态环境、住房和城乡建设、卫生健康等部门共享监测数据，保证供水水质符合国家有关标准；（二）根据所在地饮用水安全突发事件应急预案，制定相应的突发事件应急方案，报所在地市、县级人民政府备案，储备应急物资、建立应急处置机构，并定期进行演练；
列举前两项归类核对
-/
def check_c5f5dd99b720_34 : Rule :=
  ⟨"城市饮用水供水单位应当对供水水质负责，并履行下列义务", .member, "在城市饮用水水源保护区内进行日常巡查，建立水质监测体系，实时监测和定期检测取水口和出水口的水质，与当地生态环境、住房和城乡建设、卫生健康等部门共享监测数据，保证供水水质符合国家有关标准", "根据所在地饮用水安全突发事件应急预案，制定相应的突发事件应急方案，报所在地市、县级人民政府备案，储备应急物资、建立应急处置机构，并定期进行演练"⟩
theorem rule_c5f5dd99b720_34 (e : Evidence) (i : Position) :
    review check_c5f5dd99b720_34 e i = .listed ↔
    e.applies check_c5f5dd99b720_34 i (words check_c5f5dd99b720_34 i) = .yes ∧
    e.fact check_c5f5dd99b720_34 i (words check_c5f5dd99b720_34 i) = .yes :=
  positive_iff check_c5f5dd99b720_34 e i
example : tests check_c5f5dd99b720_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
