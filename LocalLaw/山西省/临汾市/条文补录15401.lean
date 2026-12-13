import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第三十九条（节选）　任何单位和个人不得从事影响农业面源污染治理的下列行为：（一）乱堆乱放和露天焚烧秸秆；（二）随意丢弃农药包装物、化肥包装袋、农膜等废弃物以及各种不可降解的塑料制品、废电池等有害物质；（三）其他影响农业面源污染治理的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_d2161f2e7789_39 : Rule :=
  ⟨"任何单位和个人不得从事影响农业面源污染治理的下列行为：", .prohibited, ["乱堆乱放和露天焚烧秸秆", "随意丢弃农药包装物、化肥包装袋、农膜等废弃物以及各种不可降解的塑料制品、废电池等有害物质", "其他影响农业面源污染治理的行为"]⟩
theorem rule_d2161f2e7789_39 (e : Evidence) :
    confirmed check_d2161f2e7789_39 e = true ↔ e.sameCase = true ∧ e.common check_d2161f2e7789_39.head = .yes ∧
      (∃ s ∈ check_d2161f2e7789_39.items, matched check_d2161f2e7789_39 e s = true) ∧
      (requiresAll check_d2161f2e7789_39.mode = true → ∀ s ∈ check_d2161f2e7789_39.items, accounted check_d2161f2e7789_39 e s = true) :=
  confirmed_iff check_d2161f2e7789_39 e
set_option maxRecDepth 4096 in
example : tests check_d2161f2e7789_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《临汾市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9
原文节选
第十七条（节选）　城市生活垃圾应当按照下列规定进行分类处理与资源化利用：（一）可回收物由可回收物分拣中心或者再生资源回收利用单位进行资源化利用；（二）厨余垃圾采用生化处理等方式进行资源化利用、无害化处理；（三）有害垃圾按照国家和山西省有关规定进行无害化处理，属于危险废物的，按照危险废物处理；（四）其他垃圾采用焚烧发电等方式进行无害化处理。
连续编号分项核对·列举事项的分项归属
-/
def check_fd6de7a768f1_17 : Rule :=
  ⟨"城市生活垃圾应当按照下列规定进行分类处理与资源化利用：", .candidate, ["可回收物由可回收物分拣中心或者再生资源回收利用单位进行资源化利用", "厨余垃圾采用生化处理等方式进行资源化利用、无害化处理", "有害垃圾按照国家和山西省有关规定进行无害化处理，属于危险废物的，按照危险废物处理", "其他垃圾采用焚烧发电等方式进行无害化处理"]⟩
theorem rule_fd6de7a768f1_17 (e : Evidence) :
    confirmed check_fd6de7a768f1_17 e = true ↔ e.sameCase = true ∧ e.common check_fd6de7a768f1_17.head = .yes ∧
      (∃ s ∈ check_fd6de7a768f1_17.items, matched check_fd6de7a768f1_17 e s = true) ∧
      (requiresAll check_fd6de7a768f1_17.mode = true → ∀ s ∈ check_fd6de7a768f1_17.items, accounted check_fd6de7a768f1_17 e s = true) :=
  confirmed_iff check_fd6de7a768f1_17 e
set_option maxRecDepth 4096 in
example : tests check_fd6de7a768f1_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文节选
第二十四条（节选）　在道路上驾驶电动自行车，驾驶人应当熟悉车辆性能，掌握驾驶技术，并遵守下列规定：（一）应当在非机动车道内行驶，在没有非机动车道的道路上，应当靠车行道的右侧行驶；（二）驾驶人和乘车人应当佩戴符合安全质量标准的头盔；（三）在非机动车道内行驶时速不得超过十五公里，在没有非机动车道的道路上，时速不得超过二十五公里；（四）按照交通信号指示通行，服从交通警察指挥或者交通协管员引导；（五）遇红灯时，在车行道停止线或者待驶（转）区内依次等候；（六）转弯前注意观察、减速慢行，转弯时让直行车辆、行人优先通行；（七）行经人行横道时减速慢行，遇行人正在通过人行横道的，停车让行；（八）在夜间或者遇有雨、雾、霾、沙尘等低能见度情况下行驶时，开启照明灯光，减速慢行；（九）法律、法规关于电动自行车道路通行的其他规定。
连续编号分项核对·逐项要求的履行记录
-/
def check_b2dfcd624314_24 : Rule :=
  ⟨"在道路上驾驶电动自行车，驾驶人应当熟悉车辆性能，掌握驾驶技术，并遵守下列规定：", .duty, ["应当在非机动车道内行驶，在没有非机动车道的道路上，应当靠车行道的右侧行驶", "驾驶人和乘车人应当佩戴符合安全质量标准的头盔", "在非机动车道内行驶时速不得超过十五公里，在没有非机动车道的道路上，时速不得超过二十五公里", "按照交通信号指示通行，服从交通警察指挥或者交通协管员引导", "遇红灯时，在车行道停止线或者待驶（转）区内依次等候", "转弯前注意观察、减速慢行，转弯时让直行车辆、行人优先通行", "行经人行横道时减速慢行，遇行人正在通过人行横道的，停车让行", "在夜间或者遇有雨、雾、霾、沙尘等低能见度情况下行驶时，开启照明灯光，减速慢行", "法律、法规关于电动自行车道路通行的其他规定"]⟩
theorem rule_b2dfcd624314_24 (e : Evidence) :
    confirmed check_b2dfcd624314_24 e = true ↔ e.sameCase = true ∧ e.common check_b2dfcd624314_24.head = .yes ∧
      (∃ s ∈ check_b2dfcd624314_24.items, matched check_b2dfcd624314_24 e s = true) ∧
      (requiresAll check_b2dfcd624314_24.mode = true → ∀ s ∈ check_b2dfcd624314_24.items, accounted check_b2dfcd624314_24 e s = true) :=
  confirmed_iff check_b2dfcd624314_24 e
set_option maxRecDepth 4096 in
example : tests check_b2dfcd624314_24 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文节选
第四十条（节选）　违反本条例规定，电动自行车驾驶人有下列行为之一的，由公安机关交通管理部门处二十元罚款：（一）驾驶时未佩戴安全头盔；（二）不按照交通信号指示通行，不听从交通警察指挥或者交通协管员引导；（三）驾驶时接听浏览电子通讯工具或者手离车把、手中持物；（四）违反规定载人、载物；（五）驾驶拼装、改装、加装影响安全驾驶的装置的电动自行车上道路行驶；（六）不按规定停放。
连续编号分项核对·择一事由的触发
-/
def check_b2dfcd624314_40 : Rule :=
  ⟨"违反本条例规定，电动自行车驾驶人有下列行为之一的，由公安机关交通管理部门处二十元罚款：", .reason, ["驾驶时未佩戴安全头盔", "不按照交通信号指示通行，不听从交通警察指挥或者交通协管员引导", "驾驶时接听浏览电子通讯工具或者手离车把、手中持物", "违反规定载人、载物", "驾驶拼装、改装、加装影响安全驾驶的装置的电动自行车上道路行驶", "不按规定停放"]⟩
theorem rule_b2dfcd624314_40 (e : Evidence) :
    confirmed check_b2dfcd624314_40 e = true ↔ e.sameCase = true ∧ e.common check_b2dfcd624314_40.head = .yes ∧
      (∃ s ∈ check_b2dfcd624314_40.items, matched check_b2dfcd624314_40 e s = true) ∧
      (requiresAll check_b2dfcd624314_40.mode = true → ∀ s ∈ check_b2dfcd624314_40.items, accounted check_b2dfcd624314_40 e s = true) :=
  confirmed_iff check_b2dfcd624314_40 e
set_option maxRecDepth 4096 in
example : tests check_b2dfcd624314_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《临汾市非物质文化遗产保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d06e37032
原文节选
第十一条（节选）　市、县(市、区)人民政府有关部门应当按照下列职责做好非物质文化遗产保护工作：（一）教育部门应当支持将非物质文化遗产纳入教育内容，开展普及非物质文化遗产知识的活动，培养非物质文化遗产传承人才；（二）财政部门负责非物质文化遗产代表性项目、代表性传承人、相关设施建设的资金保障，并管理、监督资金的使用；（三）规划部门负责与非物质文化遗产相关的建筑遗存、历史名城、名镇、名村和街区规划，以及非物质文化遗产代表性项目建设用地的规划工作；（四）住建部门负责历史名城、历史文化街区的保护整治工作；（五）卫生部门负责组织专家对传统医药类非物质文化遗产项目进行评审；（六）旅游部门负责宣传、推介与旅游相关的非物质文化遗产代表性项目；（七）公安部门负责查处侵占、破坏、损毁非物质文化遗产的违法犯罪行为；（八）水利部门负责协调水利建设中的非物质文化遗产保护工作；（九）民族宗教部门负责协调与民族宗教相关的非物质文化遗产保护工作；（十）其他有关部门在各自职责范围内，负责有关非物质文化遗产的保护工作。
连续编号分项核对·列举事项的分项归属
-/
def check_b15b918371c3_11 : Rule :=
  ⟨"市、县(市、区)人民政府有关部门应当按照下列职责做好非物质文化遗产保护工作：", .candidate, ["教育部门应当支持将非物质文化遗产纳入教育内容，开展普及非物质文化遗产知识的活动，培养非物质文化遗产传承人才", "财政部门负责非物质文化遗产代表性项目、代表性传承人、相关设施建设的资金保障，并管理、监督资金的使用", "规划部门负责与非物质文化遗产相关的建筑遗存、历史名城、名镇、名村和街区规划，以及非物质文化遗产代表性项目建设用地的规划工作", "住建部门负责历史名城、历史文化街区的保护整治工作", "卫生部门负责组织专家对传统医药类非物质文化遗产项目进行评审", "旅游部门负责宣传、推介与旅游相关的非物质文化遗产代表性项目", "公安部门负责查处侵占、破坏、损毁非物质文化遗产的违法犯罪行为", "水利部门负责协调水利建设中的非物质文化遗产保护工作", "民族宗教部门负责协调与民族宗教相关的非物质文化遗产保护工作", "其他有关部门在各自职责范围内，负责有关非物质文化遗产的保护工作"]⟩
theorem rule_b15b918371c3_11 (e : Evidence) :
    confirmed check_b15b918371c3_11 e = true ↔ e.sameCase = true ∧ e.common check_b15b918371c3_11.head = .yes ∧
      (∃ s ∈ check_b15b918371c3_11.items, matched check_b15b918371c3_11 e s = true) ∧
      (requiresAll check_b15b918371c3_11.mode = true → ∀ s ∈ check_b15b918371c3_11.items, accounted check_b15b918371c3_11 e s = true) :=
  confirmed_iff check_b15b918371c3_11 e
set_option maxRecDepth 4096 in
example : tests check_b15b918371c3_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
