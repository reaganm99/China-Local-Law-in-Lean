import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第四十四条（节选）　物业服务人应当建立服务信息公示制度，在物业管理区域内定期公开并及时更新下列信息：（一）物业服务人负责人的基本信息、联系方式等；（二）物业服务事项、质量要求、履行情况；
按引导语核对前两项的归属
-/
def check_038f39fadb8d_44 : Rule :=
  ⟨"物业服务人应当建立服务信息公示制度，在物业管理区域内定期公开并及时更新下列信息", .member, "物业服务人负责人的基本信息、联系方式等", "物业服务事项、质量要求、履行情况"⟩
theorem rule_038f39fadb8d_44 (e : Evidence) (i : Position) :
    review check_038f39fadb8d_44 e i = .listed ↔
    e.applies check_038f39fadb8d_44 i (words check_038f39fadb8d_44 i) = .yes ∧
    e.fact check_038f39fadb8d_44 i (words check_038f39fadb8d_44 i) = .yes :=
  positive_iff check_038f39fadb8d_44 e i
example : tests check_038f39fadb8d_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《朔州市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625018046207c743594
原文节选
第九条（节选）　市、县（市、区）人民政府应当加大对固体废物污染环境防治工作的投入，按照事权划分的原则安排资金用于下列事项：（一）煤矸石、粉煤灰、脱硫石膏等大宗工业固体废物污染环境防治的科学研究、技术开发；（二）生活垃圾分类；
按引导语核对前两项的归属
-/
def check_ed87aab0dcb2_9 : Rule :=
  ⟨"市、县（市、区）人民政府应当加大对固体废物污染环境防治工作的投入，按照事权划分的原则安排资金用于下列事项", .member, "煤矸石、粉煤灰、脱硫石膏等大宗工业固体废物污染环境防治的科学研究、技术开发", "生活垃圾分类"⟩
theorem rule_ed87aab0dcb2_9 (e : Evidence) (i : Position) :
    review check_ed87aab0dcb2_9 e i = .listed ↔
    e.applies check_ed87aab0dcb2_9 i (words check_ed87aab0dcb2_9 i) = .yes ∧
    e.fact check_ed87aab0dcb2_9 i (words check_ed87aab0dcb2_9 i) = .yes :=
  positive_iff check_ed87aab0dcb2_9 e i
example : tests check_ed87aab0dcb2_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《朔州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e821f3e022115
原文节选
第七条（节选）　市人民政府有关部门在各自职责范围内，按照下列规定对扬尘污染防治工作进行监督管理：（一）住房和城乡建设主管部门负责房屋建筑和市政基础设施建设、建（构）筑物拆除、已办理施工许可的建设用地、新建道路的附属园林绿化等扬尘污染防治的监督管理；（二）城市管理主管部门负责城市道路和露天公共场所范围内物料堆放、园林绿化施工和养护（新建道路的附属园林除外）、市政基础设施保洁和养护、建筑垃圾、散装易起尘物料的运输等扬尘污染防治的监督管理；
按引导语核对前两项的归属
-/
def check_3aa44e4adc25_7 : Rule :=
  ⟨"市人民政府有关部门在各自职责范围内，按照下列规定对扬尘污染防治工作进行监督管理", .member, "住房和城乡建设主管部门负责房屋建筑和市政基础设施建设、建（构）筑物拆除、已办理施工许可的建设用地、新建道路的附属园林绿化等扬尘污染防治的监督管理", "城市管理主管部门负责城市道路和露天公共场所范围内物料堆放、园林绿化施工和养护（新建道路的附属园林除外）、市政基础设施保洁和养护、建筑垃圾、散装易起尘物料的运输等扬尘污染防治的监督管理"⟩
theorem rule_3aa44e4adc25_7 (e : Evidence) (i : Position) :
    review check_3aa44e4adc25_7 e i = .listed ↔
    e.applies check_3aa44e4adc25_7 i (words check_3aa44e4adc25_7 i) = .yes ∧
    e.fact check_3aa44e4adc25_7 i (words check_3aa44e4adc25_7 i) = .yes :=
  positive_iff check_3aa44e4adc25_7 e i
example : tests check_3aa44e4adc25_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《朔州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50
原文节选
第八条（节选）　倡导、鼓励下列文明行为：（一）文明节俭操办婚丧祭贺等事宜；（二）文明就餐，实行分餐制，使用公筷公勺；
按引导语核对前两项的归属
-/
def check_6584c37034c1_8 : Rule :=
  ⟨"倡导、鼓励下列文明行为", .member, "文明节俭操办婚丧祭贺等事宜", "文明就餐，实行分餐制，使用公筷公勺"⟩
theorem rule_6584c37034c1_8 (e : Evidence) (i : Position) :
    review check_6584c37034c1_8 e i = .listed ↔
    e.applies check_6584c37034c1_8 i (words check_6584c37034c1_8 i) = .yes ∧
    e.fact check_6584c37034c1_8 i (words check_6584c37034c1_8 i) = .yes :=
  positive_iff check_6584c37034c1_8 e i
example : tests check_6584c37034c1_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
