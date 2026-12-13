import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《宣城市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef
原文节选
第七条（节选）　传统村落所在地村民委员会应当做好下列工作:（一）参与编制和实施传统村落保护发展规划，宣传传统村落保护的相关法律、法规；（二）依法将传统村落保护事项纳入村规民约，引导村民按照传统村落保护要求，保护文物古迹，合理使用传统建筑；
按引导语核对前两项义务
-/
def check_e9ff96859dd0_7 : Rule :=
  ⟨"传统村落所在地村民委员会应当做好下列工作", .must, "参与编制和实施传统村落保护发展规划，宣传传统村落保护的相关法律、法规", "依法将传统村落保护事项纳入村规民约，引导村民按照传统村落保护要求，保护文物古迹，合理使用传统建筑"⟩
theorem rule_e9ff96859dd0_7 (e : Evidence) (i : Position) :
    review check_e9ff96859dd0_7 e i = .fulfilled ↔
    e.applies check_e9ff96859dd0_7 i (words check_e9ff96859dd0_7 i) = .yes ∧
    e.fact check_e9ff96859dd0_7 i (words check_e9ff96859dd0_7 i) = .yes :=
  positive_iff check_e9ff96859dd0_7 e i
example : tests check_e9ff96859dd0_7 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第三十一条（节选）　餐饮油烟污染防治应当符合下列要求：（一）排放油烟污染物的餐饮服务业经营者应当按照规定安装油烟净化等污染防治设施并保持正常使用。禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目；（二）排放油烟污染物的餐饮服务业经营者应当采取有效措施，使污染物达标排放，并防止对附近居民的正常生活环境造成污染；
按引导语核对前两项的归属
-/
def check_48202f8019e7_31 : Rule :=
  ⟨"餐饮油烟污染防治应当符合下列要求", .member, "排放油烟污染物的餐饮服务业经营者应当按照规定安装油烟净化等污染防治设施并保持正常使用。禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目", "排放油烟污染物的餐饮服务业经营者应当采取有效措施，使污染物达标排放，并防止对附近居民的正常生活环境造成污染"⟩
theorem rule_48202f8019e7_31 (e : Evidence) (i : Position) :
    review check_48202f8019e7_31 e i = .listed ↔
    e.applies check_48202f8019e7_31 i (words check_48202f8019e7_31 i) = .yes ∧
    e.fact check_48202f8019e7_31 i (words check_48202f8019e7_31 i) = .yes :=
  positive_iff check_48202f8019e7_31 e i
example : tests check_48202f8019e7_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第七条（节选）　公民应当遵守公共秩序文明行为规范：（一）在公共场所衣着整洁，举止得体，语言文明；（二）在图书馆、纪念馆、博物馆、烈士陵园等公共场所场馆内保持安静，接打电话应当轻声；
按引导语核对前两项的归属
-/
def check_ee2f43aacf4d_7 : Rule :=
  ⟨"公民应当遵守公共秩序文明行为规范", .member, "在公共场所衣着整洁，举止得体，语言文明", "在图书馆、纪念馆、博物馆、烈士陵园等公共场所场馆内保持安静，接打电话应当轻声"⟩
theorem rule_ee2f43aacf4d_7 (e : Evidence) (i : Position) :
    review check_ee2f43aacf4d_7 e i = .listed ↔
    e.applies check_ee2f43aacf4d_7 i (words check_ee2f43aacf4d_7 i) = .yes ∧
    e.fact check_ee2f43aacf4d_7 i (words check_ee2f43aacf4d_7 i) = .yes :=
  positive_iff check_ee2f43aacf4d_7 e i
example : tests check_ee2f43aacf4d_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第八条（节选）　公民应当遵守公共环境文明行为规范：（一）不随地吐痰、便溺，不乱扔果皮、纸屑、烟蒂、饮料罐、口香糖等废弃物，不乱倒污水；（二）不在禁止吸烟的公共场所和区域内吸烟；
按引导语核对前两项的归属
-/
def check_ee2f43aacf4d_8 : Rule :=
  ⟨"公民应当遵守公共环境文明行为规范", .member, "不随地吐痰、便溺，不乱扔果皮、纸屑、烟蒂、饮料罐、口香糖等废弃物，不乱倒污水", "不在禁止吸烟的公共场所和区域内吸烟"⟩
theorem rule_ee2f43aacf4d_8 (e : Evidence) (i : Position) :
    review check_ee2f43aacf4d_8 e i = .listed ↔
    e.applies check_ee2f43aacf4d_8 i (words check_ee2f43aacf4d_8 i) = .yes ∧
    e.fact check_ee2f43aacf4d_8 i (words check_ee2f43aacf4d_8 i) = .yes :=
  positive_iff check_ee2f43aacf4d_8 e i
example : tests check_ee2f43aacf4d_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
