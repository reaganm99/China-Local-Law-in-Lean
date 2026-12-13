import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文节选
第十五条（节选）　农村牧区生活垃圾可以分为下列五类：（一）堆肥垃圾，包括餐厨垃圾、蔬菜瓜果垃圾、新鲜植物茎叶等；（二）燃料垃圾，包括玉米芯、干植物茎叶、废木材等；
按引导语核对前两项的归属
-/
def check_8447f03c27c9_15 : Rule :=
  ⟨"农村牧区生活垃圾可以分为下列五类", .member, "堆肥垃圾，包括餐厨垃圾、蔬菜瓜果垃圾、新鲜植物茎叶等", "燃料垃圾，包括玉米芯、干植物茎叶、废木材等"⟩
theorem rule_8447f03c27c9_15 (e : Evidence) (i : Position) :
    review check_8447f03c27c9_15 e i = .listed ↔
    e.applies check_8447f03c27c9_15 i (words check_8447f03c27c9_15 i) = .yes ∧
    e.fact check_8447f03c27c9_15 i (words check_8447f03c27c9_15 i) = .yes :=
  positive_iff check_8447f03c27c9_15 e i
example : tests check_8447f03c27c9_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文节选
第十四条（节选）　维护公共秩序，遵守下列行为规范：（一）升国旗、唱国歌、祭奠烈士、参观英雄烈士纪念设施时，保持庄严肃穆；（二）参观博物馆、纪念馆和观看电影、文艺演出、体育比赛等遵守相关管理规定，有序进出，不喧哗吵闹，不乱扔垃圾；
按引导语核对前两项的归属
-/
def check_ca1911cce052_14 : Rule :=
  ⟨"维护公共秩序，遵守下列行为规范", .member, "升国旗、唱国歌、祭奠烈士、参观英雄烈士纪念设施时，保持庄严肃穆", "参观博物馆、纪念馆和观看电影、文艺演出、体育比赛等遵守相关管理规定，有序进出，不喧哗吵闹，不乱扔垃圾"⟩
theorem rule_ca1911cce052_14 (e : Evidence) (i : Position) :
    review check_ca1911cce052_14 e i = .listed ↔
    e.applies check_ca1911cce052_14 i (words check_ca1911cce052_14 i) = .yes ∧
    e.fact check_ca1911cce052_14 i (words check_ca1911cce052_14 i) = .yes :=
  positive_iff check_ca1911cce052_14 e i
example : tests check_ca1911cce052_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文节选
第十七条（节选）　文明就医行医，遵守下列行为规范：（一）遵守诊疗制度和医疗卫生服务秩序，尊重和配合医疗卫生人员开展诊疗活动；（二）通过合法途径妥善处理医患矛盾和医疗纠纷，不以任何理由扰乱医疗卫生机构正常工作秩序；
按引导语核对前两项的归属
-/
def check_ca1911cce052_17 : Rule :=
  ⟨"文明就医行医，遵守下列行为规范", .member, "遵守诊疗制度和医疗卫生服务秩序，尊重和配合医疗卫生人员开展诊疗活动", "通过合法途径妥善处理医患矛盾和医疗纠纷，不以任何理由扰乱医疗卫生机构正常工作秩序"⟩
theorem rule_ca1911cce052_17 (e : Evidence) (i : Position) :
    review check_ca1911cce052_17 e i = .listed ↔
    e.applies check_ca1911cce052_17 i (words check_ca1911cce052_17 i) = .yes ∧
    e.fact check_ca1911cce052_17 i (words check_ca1911cce052_17 i) = .yes :=
  positive_iff check_ca1911cce052_17 e i
example : tests check_ca1911cce052_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文节选
第二十一条（节选）　建设文明社区，遵守下列行为规范：（一）邻里之间和睦相处，团结互助；爱护和合理使用公共空间、设施设备，楼道等公共区域不堆放用品、杂物、垃圾，不停放自行车、电动车；不私拉电线、飞线充电；（二）不从建筑物中抛掷物品，不在建筑物的阳台外、窗外、屋顶、平台、外走廊等空间堆放、吊挂危害公共安全或者有碍市容的物品，不私搭乱建；
按引导语核对前两项的归属
-/
def check_ca1911cce052_21 : Rule :=
  ⟨"建设文明社区，遵守下列行为规范", .member, "邻里之间和睦相处，团结互助；爱护和合理使用公共空间、设施设备，楼道等公共区域不堆放用品、杂物、垃圾，不停放自行车、电动车；不私拉电线、飞线充电", "不从建筑物中抛掷物品，不在建筑物的阳台外、窗外、屋顶、平台、外走廊等空间堆放、吊挂危害公共安全或者有碍市容的物品，不私搭乱建"⟩
theorem rule_ca1911cce052_21 (e : Evidence) (i : Position) :
    review check_ca1911cce052_21 e i = .listed ↔
    e.applies check_ca1911cce052_21 i (words check_ca1911cce052_21 i) = .yes ∧
    e.fact check_ca1911cce052_21 i (words check_ca1911cce052_21 i) = .yes :=
  positive_iff check_ca1911cce052_21 e i
example : tests check_ca1911cce052_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文节选
第二十四条（节选）　建设文明校园，遵守下列行为规范：（一）坚持立德树人，培养优良校风、教风、学风，促进文明行为习惯养成；（二）教师恪守师德，爱岗敬业，关心爱护学生，不歧视、侮辱、体罚学生，不有偿补课；
按引导语核对前两项的归属
-/
def check_ca1911cce052_24 : Rule :=
  ⟨"建设文明校园，遵守下列行为规范", .member, "坚持立德树人，培养优良校风、教风、学风，促进文明行为习惯养成", "教师恪守师德，爱岗敬业，关心爱护学生，不歧视、侮辱、体罚学生，不有偿补课"⟩
theorem rule_ca1911cce052_24 (e : Evidence) (i : Position) :
    review check_ca1911cce052_24 e i = .listed ↔
    e.applies check_ca1911cce052_24 i (words check_ca1911cce052_24 i) = .yes ∧
    e.fact check_ca1911cce052_24 i (words check_ca1911cce052_24 i) = .yes :=
  positive_iff check_ca1911cce052_24 e i
example : tests check_ca1911cce052_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文节选
第二十七条（节选）　弘扬社会正气，鼓励和支持下列行为：（一）采取合法、适当的方式，在力所能及的范围内实施见义勇为行为；（二）助人为乐、拾金不昧；
按引导语核对前两项的归属
-/
def check_ca1911cce052_27 : Rule :=
  ⟨"弘扬社会正气，鼓励和支持下列行为", .member, "采取合法、适当的方式，在力所能及的范围内实施见义勇为行为", "助人为乐、拾金不昧"⟩
theorem rule_ca1911cce052_27 (e : Evidence) (i : Position) :
    review check_ca1911cce052_27 e i = .listed ↔
    e.applies check_ca1911cce052_27 i (words check_ca1911cce052_27 i) = .yes ∧
    e.fact check_ca1911cce052_27 i (words check_ca1911cce052_27 i) = .yes :=
  positive_iff check_ca1911cce052_27 e i
example : tests check_ca1911cce052_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《赤峰市红山文化遗址群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f3818c40bdd
原文节选
第八条（节选）　红山文化遗址群保护管理机构的主要职责是：（一）编制实施涉及红山文化遗址群的各类文物保护规划；（二）实施涉及红山文化遗址群的各类文物保护项目；
按引导语核对前两项义务
-/
def check_5bf3dd6a2f04_8 : Rule :=
  ⟨"红山文化遗址群保护管理机构的主要职责是", .must, "编制实施涉及红山文化遗址群的各类文物保护规划", "实施涉及红山文化遗址群的各类文物保护项目"⟩
theorem rule_5bf3dd6a2f04_8 (e : Evidence) (i : Position) :
    review check_5bf3dd6a2f04_8 e i = .fulfilled ↔
    e.applies check_5bf3dd6a2f04_8 i (words check_5bf3dd6a2f04_8 i) = .yes ∧
    e.fact check_5bf3dd6a2f04_8 i (words check_5bf3dd6a2f04_8 i) = .yes :=
  positive_iff check_5bf3dd6a2f04_8 e i
example : tests check_5bf3dd6a2f04_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
