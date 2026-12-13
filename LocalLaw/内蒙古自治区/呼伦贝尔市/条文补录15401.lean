import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第五十条（节选）　任何组织和个人不得有下列影响农业面源污染治理的行为：（一）随意丢弃农药包装物、化肥包装袋、农膜等生产废弃物；（二）乱堆乱放和露天焚烧秸秆；（三）随意堆放畜禽粪便；（四）随意丢弃、掩埋、焚烧病死畜禽；（五）其他影响农业面源污染治理的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_23f7c63f326b_50 : Rule :=
  ⟨"任何组织和个人不得有下列影响农业面源污染治理的行为：", .prohibited, ["随意丢弃农药包装物、化肥包装袋、农膜等生产废弃物", "乱堆乱放和露天焚烧秸秆", "随意堆放畜禽粪便", "随意丢弃、掩埋、焚烧病死畜禽", "其他影响农业面源污染治理的行为"]⟩
theorem rule_23f7c63f326b_50 (e : Evidence) :
    confirmed check_23f7c63f326b_50 e = true ↔ e.sameCase = true ∧ e.common check_23f7c63f326b_50.head = .yes ∧
      (∃ s ∈ check_23f7c63f326b_50.items, matched check_23f7c63f326b_50 e s = true) ∧
      (requiresAll check_23f7c63f326b_50.mode = true → ∀ s ∈ check_23f7c63f326b_50.items, accounted check_23f7c63f326b_50 e s = true) :=
  confirmed_iff check_23f7c63f326b_50 e
set_option maxRecDepth 4096 in
example : tests check_23f7c63f326b_50 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《呼伦贝尔市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4946fe5211ed
原文节选
第十五条（节选）　城镇绿地建设按照下列规定分工负责：（一）政府投资的公园绿地、防护绿地、广场绿地、道路附属绿地等，由城镇绿化主管部门组织建设；（二）单位自建的公园和附属绿地，由该单位建设；（三）居住区绿地，由建设单位建设；（四）铁路、公路、机场、河道、水库等用地范围内的防护绿地，由有关主管部门组织建设；（五）建设工程的附属绿地，由建设单位组织建设；（六）生产绿地，由生产经营者组织建设。
连续编号分项核对·列举事项的分项归属
-/
def check_716b915a4f5e_15 : Rule :=
  ⟨"城镇绿地建设按照下列规定分工负责：", .candidate, ["政府投资的公园绿地、防护绿地、广场绿地、道路附属绿地等，由城镇绿化主管部门组织建设", "单位自建的公园和附属绿地，由该单位建设", "居住区绿地，由建设单位建设", "铁路、公路、机场、河道、水库等用地范围内的防护绿地，由有关主管部门组织建设", "建设工程的附属绿地，由建设单位组织建设", "生产绿地，由生产经营者组织建设"]⟩
theorem rule_716b915a4f5e_15 (e : Evidence) :
    confirmed check_716b915a4f5e_15 e = true ↔ e.sameCase = true ∧ e.common check_716b915a4f5e_15.head = .yes ∧
      (∃ s ∈ check_716b915a4f5e_15.items, matched check_716b915a4f5e_15 e s = true) ∧
      (requiresAll check_716b915a4f5e_15.mode = true → ∀ s ∈ check_716b915a4f5e_15.items, accounted check_716b915a4f5e_15 e s = true) :=
  confirmed_iff check_716b915a4f5e_15 e
set_option maxRecDepth 4096 in
example : tests check_716b915a4f5e_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第十四条（节选）　维护社区环境，共建社区文明，自觉遵守下列规定：（一）邻里之间团结友爱，互相帮助，文明处理矛盾纠纷；（二）不私接管线，不乱搭乱建，不损坏共用设施设备；不在住宅小区楼道等业主共有区域堆放物品，不占用公共绿地种菜；装修装饰作业，使用电器、乐器或者进行其他娱乐、体育锻炼等活动时，应当符合环境噪音管理等有关规定，合理使用场地、设施、设备，避免干扰周边居民正常生活；其他维护社区环境、共建社区文明的规定。
连续编号分项核对·列举事项的分项归属
-/
def check_f609c299a580_14 : Rule :=
  ⟨"维护社区环境，共建社区文明，自觉遵守下列规定：", .candidate, ["邻里之间团结友爱，互相帮助，文明处理矛盾纠纷", "不私接管线，不乱搭乱建，不损坏共用设施设备；不在住宅小区楼道等业主共有区域堆放物品，不占用公共绿地种菜；装修装饰作业，使用电器、乐器或者进行其他娱乐、体育锻炼等活动时，应当符合环境噪音管理等有关规定，合理使用场地、设施、设备，避免干扰周边居民正常生活；其他维护社区环境、共建社区文明的规定"]⟩
theorem rule_f609c299a580_14 (e : Evidence) :
    confirmed check_f609c299a580_14 e = true ↔ e.sameCase = true ∧ e.common check_f609c299a580_14.head = .yes ∧
      (∃ s ∈ check_f609c299a580_14.items, matched check_f609c299a580_14 e s = true) ∧
      (requiresAll check_f609c299a580_14.mode = true → ∀ s ∈ check_f609c299a580_14.items, accounted check_f609c299a580_14 e s = true) :=
  confirmed_iff check_f609c299a580_14 e
set_option maxRecDepth 4096 in
example : tests check_f609c299a580_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文节选
第二十一条（节选）　住宅电梯需要修理、改造、更新的，所需费用按照下列规定承担：（一）在电梯保修期内的，由电梯制造单位和电梯销售单位依法承担；（二）已设立住宅专项维修资金的，依法从住宅专项维修资金中列支；（三）未设立住宅专项维修资金或者住宅专项维修资金不足，相关业主对费用承担有约定的，按照约定承担；没有约定或者约定不明确的，按照业主专有部分面积所占比例确定；（四）物业服务合同另有约定的，按照合同约定承担；（五）属于人为损坏的，由责任人依法承担。
连续编号分项核对·列举事项的分项归属
-/
def check_cfd7fc1dd184_21 : Rule :=
  ⟨"住宅电梯需要修理、改造、更新的，所需费用按照下列规定承担：", .candidate, ["在电梯保修期内的，由电梯制造单位和电梯销售单位依法承担", "已设立住宅专项维修资金的，依法从住宅专项维修资金中列支", "未设立住宅专项维修资金或者住宅专项维修资金不足，相关业主对费用承担有约定的，按照约定承担；没有约定或者约定不明确的，按照业主专有部分面积所占比例确定", "物业服务合同另有约定的，按照合同约定承担", "属于人为损坏的，由责任人依法承担"]⟩
theorem rule_cfd7fc1dd184_21 (e : Evidence) :
    confirmed check_cfd7fc1dd184_21 e = true ↔ e.sameCase = true ∧ e.common check_cfd7fc1dd184_21.head = .yes ∧
      (∃ s ∈ check_cfd7fc1dd184_21.items, matched check_cfd7fc1dd184_21 e s = true) ∧
      (requiresAll check_cfd7fc1dd184_21.mode = true → ∀ s ∈ check_cfd7fc1dd184_21.items, accounted check_cfd7fc1dd184_21 e s = true) :=
  confirmed_iff check_cfd7fc1dd184_21 e
set_option maxRecDepth 4096 in
example : tests check_cfd7fc1dd184_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
