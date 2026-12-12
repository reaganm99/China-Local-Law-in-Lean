import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《海南省院前医疗急救管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a30788e9028e8
原文
第七条　院前医疗急救机构履行下列职责：
（一）服从指挥调度，承担指定的院前医疗急救任务；
（二）按照相关规定做好院前医疗急救资料和信息的登记、保管、上报工作；
（三）定期开展急救人员的急救知识、技能培训和演练；
（四）宣传普及医疗急救知识，推广急救新技术；
（五）法律、法规规定的其他职责。
分项义务 · 「院前医疗急救机构履行下列职责：」
-/
def check_8e86b1c274aa_7 := review .obligation 5
theorem rule_8e86b1c274aa_7 (xs : List Item) :
    check_8e86b1c274aa_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_8e86b1c274aa_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_8e86b1c274aa_7 (List.replicate 5 .yes) = .clear := by decide
example : check_8e86b1c274aa_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_8e86b1c274aa_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文
第十四条　协商代表应当履行下列义务：
（一）协助维护本单位正常的生产、工作秩序；
（二）保守在协商过程中知悉的国家秘密和用人单位的商业秘密；
（三）遵守协商双方约定的纪律，不得散布或者传播协商过程中不宜外传的信息。
分项义务 · 「协商代表应当履行下列义务：」
-/
def check_c4ae13643224_14 := review .obligation 3
theorem rule_c4ae13643224_14 (xs : List Item) :
    check_c4ae13643224_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_c4ae13643224_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_c4ae13643224_14 (List.replicate 3 .yes) = .clear := by decide
example : check_c4ae13643224_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_c4ae13643224_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文
第二条　本条例适用于本省行政区域内饮用水水源保护及相关管理工作。
本条例所称饮用水水源，是指用于城乡集中式供水的江河、湖泊、水库、山塘、山泉、水井等地表水水源和地下水水源。
前款所称的集中式供水是指通过输水管网送到用户的和具有一定供水规模的供水方式。
地域和事项 · 「本条例适用于本省行政区域内饮用水水源保护及相关管理工作。」
-/
def domain_b5843ebd5bd0_2 : Domain := ⟨"海南省", "", "饮用水水源保护及相关管理工作", false⟩
def check_b5843ebd5bd0_2 := route domain_b5843ebd5bd0_2
theorem rule_b5843ebd5bd0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b5843ebd5bd0_2 p c fact other = .included ↔ territory domain_b5843ebd5bd0_2 p c ∧
    fact domain_b5843ebd5bd0_2.subject = .yes ∧ (domain_b5843ebd5bd0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b5843ebd5bd0_2 p c fact other
example : check_b5843ebd5bd0_2 "海南省" "" (fun _ => .yes) .no = .included := by decide
example : check_b5843ebd5bd0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b5843ebd5bd0_2 "海南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文
第二十条　在饮用水水源准保护区内，禁止下列行为：
（一）新建、扩建对水体污染严重的建设项目，改建增加排污量的建设项目；
（二）非更新性、非抚育性砍伐和其他破坏饮用水水源涵养林、护岸林及其他植被的行为；
（三）使用剧毒、高毒农药或者国家和本省禁止使用的其他有毒有害物质；
（四）进行毒鱼、炸鱼、电鱼等捕捞活动；
（五）取土、采石、采砂或者其他采矿行为；
（六）向水体排放、倾倒垃圾及其他废弃物；
（七）法律、法规规定的其他可能污染饮用水水源的行为。
直接或者间接向饮用水水源准保护区排放废水、污水的，必须符合国家及本省规定的排放标准，禁止超标排放；当排放总量可能造成水质超标时，应当暂停排放，并削减排污负荷。
分项禁止 · 「在饮用水水源准保护区内，禁止下列行为：」
-/
def check_b5843ebd5bd0_20 := review .prohibition 7
theorem rule_b5843ebd5bd0_20 (xs : List Item) :
    check_b5843ebd5bd0_20 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_b5843ebd5bd0_20 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_b5843ebd5bd0_20 (List.replicate 7 .no) = .clear := by decide
example : check_b5843ebd5bd0_20 (List.replicate 7 .unknown) = .pending := by decide
example : check_b5843ebd5bd0_20 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文
第二十一条　在饮用水水源二级保护区内，除本条例第二十条规定的禁止行为外，还禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建规模化养殖场、高尔夫球场、制胶、制糖、化工以及其他排放污染物的建设项目或者设施；
（三）使用农药；
（四）船舶向水体排放残油、废油、垃圾或者违反规定排放含油污水、生活污水等污染物；
（五）丢弃或者掩埋动物尸体；
（六）法律、法规规定的其他可能污染饮用水水源的行为。
在饮用水水源二级保护区内禁止建造坟墓；对现有的坟墓，除受国家保护的具有历史、艺术、科学价值的墓地予以保留外，应当限期迁移。县级以上人民政府应当加强殡葬管理，推进殡葬改革。
在饮用水水源二级保护区内的居民点、道路、桥梁、码头和可能威胁饮用水水源安全的设施或者装置，应当设置独立的污染物收集、排放和处理系统及隔离设施。
在饮用水水源二级保护区内已建成的排放污染物的建设项目，县级以上人民政府应当责令限期拆除或者关闭。
分项禁止 · 「在饮用水水源二级保护区内，除本条例第二十条规定的禁止行为外，还禁止下列行为：」
-/
def check_b5843ebd5bd0_21 := review .prohibition 6
theorem rule_b5843ebd5bd0_21 (xs : List Item) :
    check_b5843ebd5bd0_21 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_b5843ebd5bd0_21 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_b5843ebd5bd0_21 (List.replicate 6 .no) = .clear := by decide
example : check_b5843ebd5bd0_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_b5843ebd5bd0_21 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文
第二十二条　在饮用水水源一级保护区内，除本条例第二十条、第二十一条禁止的行为外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）使用化肥以及其他可能污染饮用水水体的化学物品；
（三）放养畜禽、网箱养殖、旅游、游泳、洗涤、垂钓；
（四）法律、法规规定的其他可能污染饮用水水源的行为。
在饮用水水源一级保护区内已建成的与供水设施和保护水源无关的建设项目，县级以上人民政府应当责令限期拆除或者关闭。
分项禁止 · 「在饮用水水源一级保护区内，除本条例第二十条、第二十一条禁止的行为外，还禁止下列行为：」
-/
def check_b5843ebd5bd0_22 := review .prohibition 4
theorem rule_b5843ebd5bd0_22 (xs : List Item) :
    check_b5843ebd5bd0_22 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_b5843ebd5bd0_22 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_b5843ebd5bd0_22 (List.replicate 4 .no) = .clear := by decide
example : check_b5843ebd5bd0_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_b5843ebd5bd0_22 (List.replicate 3 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
