import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文节选
第十四条（节选）　市、县（市、区）人民政府自然资源主管部门应当将下列基础设施和配套公共服务设施的建设要求，列入住宅区建设项目的规划条件：（一）停放汽车的车位、车库；（二）摩托车、自行车、电动自行车停车场，以及新能源汽车、电动自行车充电设施；（三）社区居家养老服务设施和社区管理服务设施；（四）全民健身设施；（五）物业管理用房；（六）其他应当列入规划的设施设备。
按项核对办理要求
-/
def check_a7d2d527fada_14 : Rule :=
  ⟨"市、县（市、区）人民政府自然资源主管部门应当将下列基础设施和配套公共服务设施的建设要求，列入住宅区建设项目的规划条件：", .duty, ["停放汽车的车位、车库", "摩托车、自行车、电动自行车停车场，以及新能源汽车、电动自行车充电设施", "社区居家养老服务设施和社区管理服务设施", "全民健身设施", "物业管理用房", "其他应当列入规划的设施设备"]⟩
theorem rule_a7d2d527fada_14 (i : Nat) (e : Evidence) :
    review check_a7d2d527fada_14 i e = positive check_a7d2d527fada_14.mode ↔
    e.scope check_a7d2d527fada_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a7d2d527fada_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a7d2d527fada_14 i e
example : tests check_a7d2d527fada_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文节选
第二十三条（节选）　业主在物业管理活动中，享有下列权利：（一）依法自行管理物业；（二）接受物业服务人按照物业服务合同约定提供的服务；（三）提议召开业主大会，并就物业管理的有关事项提出建议；（四）提出制定和修改临时管理规约、管理规约、业主大会议事规则的建议；（五）参加业主大会会议，行使投票权；（六）选举业主委员会成员，并享有被选举权；（七）监督业主大会筹备组、业主委员会或者物业管理委员会的工作；（八）监督物业服务人履行物业服务合同；（九）对共用部位、共用设施设备和相关场地使用享有知情权、监督权和收益权；（十）监督建筑物及其附属设施的维修资金的管理和使用；（十一）法律、法规规定的其他权利。
按项核对权利行使
-/
def check_a7d2d527fada_23 : Rule :=
  ⟨"业主在物业管理活动中，享有下列权利：", .right, ["依法自行管理物业", "接受物业服务人按照物业服务合同约定提供的服务", "提议召开业主大会，并就物业管理的有关事项提出建议", "提出制定和修改临时管理规约、管理规约、业主大会议事规则的建议", "参加业主大会会议，行使投票权", "选举业主委员会成员，并享有被选举权", "监督业主大会筹备组、业主委员会或者物业管理委员会的工作", "监督物业服务人履行物业服务合同", "对共用部位、共用设施设备和相关场地使用享有知情权、监督权和收益权", "监督建筑物及其附属设施的维修资金的管理和使用", "法律、法规规定的其他权利"]⟩
theorem rule_a7d2d527fada_23 (i : Nat) (e : Evidence) :
    review check_a7d2d527fada_23 i e = positive check_a7d2d527fada_23.mode ↔
    e.scope check_a7d2d527fada_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a7d2d527fada_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a7d2d527fada_23 i e
example : tests check_a7d2d527fada_23 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .notMatched, .notMatched, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宜春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c
原文节选
第二十五条（节选）　市、县（市、区）人民政府及有关部门应当科学规划、合理布局下列公共服务设施，保障文明行为促进工作的实施:（一）道路、桥梁、交通标志标线、人行横道、过街天桥、地下通道、地下管网、公交站台（牌）、停车泊位等市政、交通设施；（二）行政区划、自然地理、公园、广场、居住小区、街道、楼宇、门牌等地名标识；（三）盲道、坡道、电梯、无障碍卫生间等无障碍设施；（四）公共厕所、生活垃圾分类投放及分类处置设施、垃圾中转站、污水处理厂等环卫设施；（五）科技馆、博物馆、美术馆、文化宫、图书馆、文化服务中心、社区家长学校、体育场（馆）等公共文化体育设施；（六）广告栏、宣传栏等公益广告宣传设施；（七）其他与文明行为促进有关的设施。
按项核对办理要求
-/
def check_380079c54302_25 : Rule :=
  ⟨"市、县（市、区）人民政府及有关部门应当科学规划、合理布局下列公共服务设施，保障文明行为促进工作的实施:", .duty, ["道路、桥梁、交通标志标线、人行横道、过街天桥、地下通道、地下管网、公交站台（牌）、停车泊位等市政、交通设施", "行政区划、自然地理、公园、广场、居住小区、街道、楼宇、门牌等地名标识", "盲道、坡道、电梯、无障碍卫生间等无障碍设施", "公共厕所、生活垃圾分类投放及分类处置设施、垃圾中转站、污水处理厂等环卫设施", "科技馆、博物馆、美术馆、文化宫、图书馆、文化服务中心、社区家长学校、体育场（馆）等公共文化体育设施", "广告栏、宣传栏等公益广告宣传设施", "其他与文明行为促进有关的设施"]⟩
theorem rule_380079c54302_25 (i : Nat) (e : Evidence) :
    review check_380079c54302_25 i e = positive check_380079c54302_25.mode ↔
    e.scope check_380079c54302_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_380079c54302_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_380079c54302_25 i e
example : tests check_380079c54302_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
原文节选
第五条（节选）　下列事项由市人民代表大会制定地方性法规：（一）涉及市城乡建设与管理、环境保护、历史文化保护等方面特别重大的事项；（二）涉及市人民代表大会及其常务委员会立法程序等方面的事项；（三）法律规定应当由设区的市人民代表大会制定地方性法规的其他事项。
按项核对地方立法事项
-/
def check_c51bdda93d44_5 : Rule :=
  ⟨"下列事项由市人民代表大会制定地方性法规：", .legislation, ["涉及市城乡建设与管理、环境保护、历史文化保护等方面特别重大的事项", "涉及市人民代表大会及其常务委员会立法程序等方面的事项", "法律规定应当由设区的市人民代表大会制定地方性法规的其他事项"]⟩
theorem rule_c51bdda93d44_5 (i : Nat) (e : Evidence) :
    review check_c51bdda93d44_5 i e = positive check_c51bdda93d44_5.mode ↔
    e.scope check_c51bdda93d44_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c51bdda93d44_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c51bdda93d44_5 i e
example : tests check_c51bdda93d44_5 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
