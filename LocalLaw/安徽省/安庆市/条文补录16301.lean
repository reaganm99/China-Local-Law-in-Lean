import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文节选
第七条（节选）　市、县（市）、区人民政府相关部门和机构应当按照各自职责，做好下列工作：（一）发展改革部门负责住宅小区前期物业公共服务收费政府指导价标准的制定、调整、发布工作；（二）市场监督管理部门负责对住宅小区电梯等特种设备安全的监督检查工作，以及查处违反市场监督管理法律法规的违法行为；
按引导语核对前两项的归属
-/
def check_469875f9e9c1_7 : Rule :=
  ⟨"市、县（市）、区人民政府相关部门和机构应当按照各自职责，做好下列工作", .member, "发展改革部门负责住宅小区前期物业公共服务收费政府指导价标准的制定、调整、发布工作", "市场监督管理部门负责对住宅小区电梯等特种设备安全的监督检查工作，以及查处违反市场监督管理法律法规的违法行为"⟩
theorem rule_469875f9e9c1_7 (e : Evidence) (i : Position) :
    review check_469875f9e9c1_7 e i = .listed ↔
    e.applies check_469875f9e9c1_7 i (words check_469875f9e9c1_7 i) = .yes ∧
    e.fact check_469875f9e9c1_7 i (words check_469875f9e9c1_7 i) = .yes :=
  positive_iff check_469875f9e9c1_7 e i
example : tests check_469875f9e9c1_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文节选
第二十九条（节选）　公共收益可以用于下列支出：（一）补充住宅专项维修资金；（二）共用部分、共用设施设备的维修养护费用和公众责任保险，但是物业服务合同另有约定的除外；
按引导语核对前两项的归属
-/
def check_469875f9e9c1_29 : Rule :=
  ⟨"公共收益可以用于下列支出", .member, "补充住宅专项维修资金", "共用部分、共用设施设备的维修养护费用和公众责任保险，但是物业服务合同另有约定的除外"⟩
theorem rule_469875f9e9c1_29 (e : Evidence) (i : Position) :
    review check_469875f9e9c1_29 e i = .listed ↔
    e.applies check_469875f9e9c1_29 i (words check_469875f9e9c1_29 i) = .yes ∧
    e.fact check_469875f9e9c1_29 i (words check_469875f9e9c1_29 i) = .yes :=
  positive_iff check_469875f9e9c1_29 e i
example : tests check_469875f9e9c1_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7016ae657205
原文节选
第十五条（节选）　除盲人携带导盲犬外，禁止携带犬只进入下列场所：（一）机关、团体、事业单位办公区域；（二）学校、医院、养老院、幼儿园及其他少年儿童活动场所；
按引导语核对前两项的归属
-/
def check_0c9fa7fb8606_15 : Rule :=
  ⟨"除盲人携带导盲犬外，禁止携带犬只进入下列场所", .member, "机关、团体、事业单位办公区域", "学校、医院、养老院、幼儿园及其他少年儿童活动场所"⟩
theorem rule_0c9fa7fb8606_15 (e : Evidence) (i : Position) :
    review check_0c9fa7fb8606_15 e i = .listed ↔
    e.applies check_0c9fa7fb8606_15 i (words check_0c9fa7fb8606_15 i) = .yes ∧
    e.fact check_0c9fa7fb8606_15 i (words check_0c9fa7fb8606_15 i) = .yes :=
  positive_iff check_0c9fa7fb8606_15 e i
example : tests check_0c9fa7fb8606_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294
原文节选
第十七条（节选）　公民应当遵守下列公共环境文明行为规范：（一）不在未成年人集中活动的场所、室内公共场所、公共交通工具、电梯轿厢内以及法律、法规、规章规定禁止吸烟的其他场所吸烟（含电子烟）；（二）分类投放生活垃圾，在公共场所不随地吐痰、便溺，打喷嚏掩口鼻；不乱扔烟头、果皮、纸屑等废弃物；
按引导语核对前两项的归属
-/
def check_85609d084b91_17 : Rule :=
  ⟨"公民应当遵守下列公共环境文明行为规范", .member, "不在未成年人集中活动的场所、室内公共场所、公共交通工具、电梯轿厢内以及法律、法规、规章规定禁止吸烟的其他场所吸烟（含电子烟）", "分类投放生活垃圾，在公共场所不随地吐痰、便溺，打喷嚏掩口鼻；不乱扔烟头、果皮、纸屑等废弃物"⟩
theorem rule_85609d084b91_17 (e : Evidence) (i : Position) :
    review check_85609d084b91_17 e i = .listed ↔
    e.applies check_85609d084b91_17 i (words check_85609d084b91_17 i) = .yes ∧
    e.fact check_85609d084b91_17 i (words check_85609d084b91_17 i) = .yes :=
  positive_iff check_85609d084b91_17 e i
example : tests check_85609d084b91_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294
原文节选
第十八条（节选）　公民应当遵守下列公共秩序文明行为规范：（一）衣着整洁得体，除抢险救灾等特殊情形外，不袒胸赤膊；（二）使用文明礼貌用语，不争吵谩骂，不大声喧哗，在医院、学校、图书馆、博物馆、展览馆、影剧院等公共场所保持安静，在英雄烈士纪念设施保护范围内保持庄严、肃穆；
按引导语核对前两项义务
-/
def check_85609d084b91_18 : Rule :=
  ⟨"公民应当遵守下列公共秩序文明行为规范", .must, "衣着整洁得体，除抢险救灾等特殊情形外，不袒胸赤膊", "使用文明礼貌用语，不争吵谩骂，不大声喧哗，在医院、学校、图书馆、博物馆、展览馆、影剧院等公共场所保持安静，在英雄烈士纪念设施保护范围内保持庄严、肃穆"⟩
theorem rule_85609d084b91_18 (e : Evidence) (i : Position) :
    review check_85609d084b91_18 e i = .fulfilled ↔
    e.applies check_85609d084b91_18 i (words check_85609d084b91_18 i) = .yes ∧
    e.fact check_85609d084b91_18 i (words check_85609d084b91_18 i) = .yes :=
  positive_iff check_85609d084b91_18 e i
example : tests check_85609d084b91_18 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
