import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《德宏傣族景颇族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a0f71217ce
原文节选
第二十四条（节选）　单位和个人应当自觉维护乡村清洁，禁止下列行为：（一）在公共场所、公路、乡村道路、田间地头、森林、草地、水域堆放、弃置、倾倒垃圾或者渣土等废弃物；（二）在公共场所、公路、乡村道路打场晒粮、晾晒物品，堆放农家肥、秸秆、木柴、建筑材料、杂物等；
按引导语核对前两项的归属
-/
def check_15fd050bfd24_24 : Rule :=
  ⟨"单位和个人应当自觉维护乡村清洁，禁止下列行为", .member, "在公共场所、公路、乡村道路、田间地头、森林、草地、水域堆放、弃置、倾倒垃圾或者渣土等废弃物", "在公共场所、公路、乡村道路打场晒粮、晾晒物品，堆放农家肥、秸秆、木柴、建筑材料、杂物等"⟩
theorem rule_15fd050bfd24_24 (e : Evidence) (i : Position) :
    review check_15fd050bfd24_24 e i = .listed ↔
    e.applies check_15fd050bfd24_24 i (words check_15fd050bfd24_24 i) = .yes ∧
    e.fact check_15fd050bfd24_24 i (words check_15fd050bfd24_24 i) = .yes :=
  positive_iff check_15fd050bfd24_24 e i
example : tests check_15fd050bfd24_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《德宏傣族景颇族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192700706c536d9
原文节选
第十六条（节选）　养犬人应当遵守下列规定：（一）不得虐待、遗弃犬只；（二）不得驱使、放任犬只恐吓、伤害他人；
按引导语核对前两项的归属
-/
def check_a0f84fdbd3e2_16 : Rule :=
  ⟨"养犬人应当遵守下列规定", .member, "不得虐待、遗弃犬只", "不得驱使、放任犬只恐吓、伤害他人"⟩
theorem rule_a0f84fdbd3e2_16 (e : Evidence) (i : Position) :
    review check_a0f84fdbd3e2_16 e i = .listed ↔
    e.applies check_a0f84fdbd3e2_16 i (words check_a0f84fdbd3e2_16 i) = .yes ∧
    e.fact check_a0f84fdbd3e2_16 i (words check_a0f84fdbd3e2_16 i) = .yes :=
  positive_iff check_a0f84fdbd3e2_16 e i
example : tests check_a0f84fdbd3e2_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《德宏傣族景颇族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192700706c536d9
原文节选
第二十条（节选）　违反本条例规定，养犬人有下列情形之一的，由县（市）人民政府公安机关予以处罚：（一）未按照规定办理养犬登记的，处警告，责令限期改正；逾期不改正的，对养犬个人处200元以上500元以下罚款，对养犬单位处1000元以上3000元以下罚款。（二）未及时办理养犬登记补办、变更、注销手续的，处警告，责令限期改正；逾期不改正的，处100元以上500元以下罚款，并注销养犬登记。
按引导语核对前两项的归属
-/
def check_a0f84fdbd3e2_20 : Rule :=
  ⟨"违反本条例规定，养犬人有下列情形之一的，由县（市）人民政府公安机关予以处罚", .member, "未按照规定办理养犬登记的，处警告，责令限期改正；逾期不改正的，对养犬个人处200元以上500元以下罚款，对养犬单位处1000元以上3000元以下罚款", "未及时办理养犬登记补办、变更、注销手续的，处警告，责令限期改正；逾期不改正的，处100元以上500元以下罚款，并注销养犬登记"⟩
theorem rule_a0f84fdbd3e2_20 (e : Evidence) (i : Position) :
    review check_a0f84fdbd3e2_20 e i = .listed ↔
    e.applies check_a0f84fdbd3e2_20 i (words check_a0f84fdbd3e2_20 i) = .yes ∧
    e.fact check_a0f84fdbd3e2_20 i (words check_a0f84fdbd3e2_20 i) = .yes :=
  positive_iff check_a0f84fdbd3e2_20 e i
example : tests check_a0f84fdbd3e2_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《德宏傣族景颇族自治州城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0720aa9a4143
原文节选
第十七条（节选）　城乡网格化服务管理工作主要包括下列事项：（一）宣传党的路线方针政策以及法律、法规，弘扬社会主义核心价值观，铸牢中华民族共同体意识；（二）依法采集、登记、核实、更新网格内的基础信息；
按引导语核对前两项的归属
-/
def check_689f1197be44_17 : Rule :=
  ⟨"城乡网格化服务管理工作主要包括下列事项", .member, "宣传党的路线方针政策以及法律、法规，弘扬社会主义核心价值观，铸牢中华民族共同体意识", "依法采集、登记、核实、更新网格内的基础信息"⟩
theorem rule_689f1197be44_17 (e : Evidence) (i : Position) :
    review check_689f1197be44_17 e i = .listed ↔
    e.applies check_689f1197be44_17 i (words check_689f1197be44_17 i) = .yes ∧
    e.fact check_689f1197be44_17 i (words check_689f1197be44_17 i) = .yes :=
  positive_iff check_689f1197be44_17 e i
example : tests check_689f1197be44_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《德宏傣族景颇族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195f98085096510
原文节选
第九条（节选）　倡导下列文明行为：（一）爱护公共环境、公共设施，自觉维护公共卫生，积极参与楼院、社区、村庄的绿化、美化活动；（二）遵守公共秩序，公共场所着装整洁，言行举止文明，等候服务时依次排队，使用手机和其他电子设备时控制音量，不影响他人；
按引导语核对前两项的归属
-/
def check_26adc26992a1_9 : Rule :=
  ⟨"倡导下列文明行为", .member, "爱护公共环境、公共设施，自觉维护公共卫生，积极参与楼院、社区、村庄的绿化、美化活动", "遵守公共秩序，公共场所着装整洁，言行举止文明，等候服务时依次排队，使用手机和其他电子设备时控制音量，不影响他人"⟩
theorem rule_26adc26992a1_9 (e : Evidence) (i : Position) :
    review check_26adc26992a1_9 e i = .listed ↔
    e.applies check_26adc26992a1_9 i (words check_26adc26992a1_9 i) = .yes ∧
    e.fact check_26adc26992a1_9 i (words check_26adc26992a1_9 i) = .yes :=
  positive_iff check_26adc26992a1_9 e i
example : tests check_26adc26992a1_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《德宏傣族景颇族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195f98085096510
原文节选
第二十六条（节选）　在交通出行方面，重点治理下列不文明行为：（一）机动车、非机动车行经人行横道、学校路段不减速或者不停车礼让行人；（二）驾驶、乘坐机动车、非机动车时向外吐痰或者抛物；
按引导语核对前两项的归属
-/
def check_26adc26992a1_26 : Rule :=
  ⟨"在交通出行方面，重点治理下列不文明行为", .member, "机动车、非机动车行经人行横道、学校路段不减速或者不停车礼让行人", "驾驶、乘坐机动车、非机动车时向外吐痰或者抛物"⟩
theorem rule_26adc26992a1_26 (e : Evidence) (i : Position) :
    review check_26adc26992a1_26 e i = .listed ↔
    e.applies check_26adc26992a1_26 i (words check_26adc26992a1_26 i) = .yes ∧
    e.fact check_26adc26992a1_26 i (words check_26adc26992a1_26 i) = .yes :=
  positive_iff check_26adc26992a1_26 e i
example : tests check_26adc26992a1_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《德宏傣族景颇族自治州芒市城中田园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180274f5ae17c86
原文节选
第十九条（节选）　保护区内禁止下列行为：（一）损坏、移动界桩标志标识等公共设施；（二）擅自砍伐树木，损毁竹丛竹林；
按引导语核对前两项禁止事项
-/
def check_75ff19f9805e_19 : Rule :=
  ⟨"保护区内禁止下列行为", .ban, "损坏、移动界桩标志标识等公共设施", "擅自砍伐树木，损毁竹丛竹林"⟩
theorem rule_75ff19f9805e_19 (e : Evidence) (i : Position) :
    review check_75ff19f9805e_19 e i = .prohibited ↔
    e.applies check_75ff19f9805e_19 i (words check_75ff19f9805e_19 i) = .yes ∧
    e.fact check_75ff19f9805e_19 i (words check_75ff19f9805e_19 i) = .yes :=
  positive_iff check_75ff19f9805e_19 e i
example : tests check_75ff19f9805e_19 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
