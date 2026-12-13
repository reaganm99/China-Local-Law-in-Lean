import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《鄂尔多斯市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
原文节选
第二十四条（节选）　下列机动车停放服务收费实行政府定价：（一）机场、车站、海关监管区、利用公共资源建设的旅游景区（点）等具有自然垄断性质的配套停车设施；（二）医院、学校等公益二类事业单位利用公共资源建设并向社会开放的停车设施；（三）政府机关、博物馆、图书馆、体育场馆、展览馆、文体（艺术）活动中心、疾控中心等行政单位或者公益一类事业单位以及其他全额保障类事业单位利用公共资源建设并向社会开放的停车设施；（四）政府投资建设的公共停车设施和市政工程附属停车设施；（五）公安机关交通管理部门依法施划的道路临时停车泊位。
连续编号分项核对·列举事项的分项归属
-/
def check_445459cded0a_24 : Rule :=
  ⟨"下列机动车停放服务收费实行政府定价：", .candidate, ["机场、车站、海关监管区、利用公共资源建设的旅游景区（点）等具有自然垄断性质的配套停车设施", "医院、学校等公益二类事业单位利用公共资源建设并向社会开放的停车设施", "政府机关、博物馆、图书馆、体育场馆、展览馆、文体（艺术）活动中心、疾控中心等行政单位或者公益一类事业单位以及其他全额保障类事业单位利用公共资源建设并向社会开放的停车设施", "政府投资建设的公共停车设施和市政工程附属停车设施", "公安机关交通管理部门依法施划的道路临时停车泊位"]⟩
theorem rule_445459cded0a_24 (e : Evidence) :
    confirmed check_445459cded0a_24 e = true ↔ e.sameCase = true ∧ e.common check_445459cded0a_24.head = .yes ∧
      (∃ s ∈ check_445459cded0a_24.items, matched check_445459cded0a_24 e s = true) ∧
      (requiresAll check_445459cded0a_24.mode = true → ∀ s ∈ check_445459cded0a_24.items, accounted check_445459cded0a_24 e s = true) :=
  confirmed_iff check_445459cded0a_24 e
set_option maxRecDepth 4096 in
example : tests check_445459cded0a_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文节选
第三十六条（节选）　任何组织和个人不得有影响农业面源污染治理的下列行为：（一）随意堆放畜禽粪便；（二）随意丢弃农药包装物、化肥包装袋、农膜等生产废弃物；（三）随意丢弃、掩埋、焚烧病死畜禽；（四）其他影响农业面源污染治理的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_1a31f5ffe9b1_36 : Rule :=
  ⟨"任何组织和个人不得有影响农业面源污染治理的下列行为：", .prohibited, ["随意堆放畜禽粪便", "随意丢弃农药包装物、化肥包装袋、农膜等生产废弃物", "随意丢弃、掩埋、焚烧病死畜禽", "其他影响农业面源污染治理的行为"]⟩
theorem rule_1a31f5ffe9b1_36 (e : Evidence) :
    confirmed check_1a31f5ffe9b1_36 e = true ↔ e.sameCase = true ∧ e.common check_1a31f5ffe9b1_36.head = .yes ∧
      (∃ s ∈ check_1a31f5ffe9b1_36.items, matched check_1a31f5ffe9b1_36 e s = true) ∧
      (requiresAll check_1a31f5ffe9b1_36.mode = true → ∀ s ∈ check_1a31f5ffe9b1_36.items, accounted check_1a31f5ffe9b1_36 e s = true) :=
  confirmed_iff check_1a31f5ffe9b1_36 e
set_option maxRecDepth 4096 in
example : tests check_1a31f5ffe9b1_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文节选
第二十六条（节选）　城市园林绿地的保护和管理，按照下列规定分工负责：（一）政府投资的公园绿地、道路附属绿地、广场绿地、防护绿地等，由城市园林绿化主管部门负责；（二）单位附属绿地和单位自建的公园、防护绿地由该单位负责；（三）居住区内依法属于业主共同所有的绿地，实行物业管理的，可以由业主委托物业服务企业负责；未实行物业管理的，由其所在地的乡镇人民政府或者街道办事处负责；（四）铁路、公路、机场、河道、水库等用地范围内的防护绿地，由有关主管部门负责；（五）建设工程范围内保留的树木，在建设期间由建设单位负责；（六）苗圃、花圃、草圃等由其经营者负责。
连续编号分项核对·列举事项的分项归属
-/
def check_0e45be31b32d_26 : Rule :=
  ⟨"城市园林绿地的保护和管理，按照下列规定分工负责：", .candidate, ["政府投资的公园绿地、道路附属绿地、广场绿地、防护绿地等，由城市园林绿化主管部门负责", "单位附属绿地和单位自建的公园、防护绿地由该单位负责", "居住区内依法属于业主共同所有的绿地，实行物业管理的，可以由业主委托物业服务企业负责；未实行物业管理的，由其所在地的乡镇人民政府或者街道办事处负责", "铁路、公路、机场、河道、水库等用地范围内的防护绿地，由有关主管部门负责", "建设工程范围内保留的树木，在建设期间由建设单位负责", "苗圃、花圃、草圃等由其经营者负责"]⟩
theorem rule_0e45be31b32d_26 (e : Evidence) :
    confirmed check_0e45be31b32d_26 e = true ↔ e.sameCase = true ∧ e.common check_0e45be31b32d_26.head = .yes ∧
      (∃ s ∈ check_0e45be31b32d_26.items, matched check_0e45be31b32d_26 e s = true) ∧
      (requiresAll check_0e45be31b32d_26.mode = true → ∀ s ∈ check_0e45be31b32d_26.items, accounted check_0e45be31b32d_26 e s = true) :=
  confirmed_iff check_0e45be31b32d_26 e
set_option maxRecDepth 4096 in
example : tests check_0e45be31b32d_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文节选
第十三条（节选）　保护旅游资源，文明旅游观光，遵守下列规定：（一）尊重当地历史文化风貌、风俗习惯、文化传统和宗教信仰；（二）保护英雄烈士纪念设施，不得在英雄烈士纪念设施保护范围内从事有损纪念英雄烈士环境和氛围的活动；（三）爱护文物古迹，不在文物古迹上刻划、涂画、张贴，不攀爬、触摸文物，拍照摄像遵守规定；（四）服从景区景点管理规定，爱护景区景点公共设施；（五）排队购票，有序观光，不逃票；（六）不惊吓景区景点的动物，不违反规定向动物投喂食物。
连续编号分项核对·列举事项的分项归属
-/
def check_23258f84f155_13 : Rule :=
  ⟨"保护旅游资源，文明旅游观光，遵守下列规定：", .candidate, ["尊重当地历史文化风貌、风俗习惯、文化传统和宗教信仰", "保护英雄烈士纪念设施，不得在英雄烈士纪念设施保护范围内从事有损纪念英雄烈士环境和氛围的活动", "爱护文物古迹，不在文物古迹上刻划、涂画、张贴，不攀爬、触摸文物，拍照摄像遵守规定", "服从景区景点管理规定，爱护景区景点公共设施", "排队购票，有序观光，不逃票", "不惊吓景区景点的动物，不违反规定向动物投喂食物"]⟩
theorem rule_23258f84f155_13 (e : Evidence) :
    confirmed check_23258f84f155_13 e = true ↔ e.sameCase = true ∧ e.common check_23258f84f155_13.head = .yes ∧
      (∃ s ∈ check_23258f84f155_13.items, matched check_23258f84f155_13 e s = true) ∧
      (requiresAll check_23258f84f155_13.mode = true → ∀ s ∈ check_23258f84f155_13.items, accounted check_23258f84f155_13 e s = true) :=
  confirmed_iff check_23258f84f155_13 e
set_option maxRecDepth 4096 in
example : tests check_23258f84f155_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第五十条（节选）　智能网联汽车以及功能型无人车的应用主体有以下情形之一的，由工业和信息化主管部门责令终止应用活动，相关号牌、标牌失效：（一）应用活动被责令暂停后，拒不整改或者经整改仍不符合要求的；（二）隐瞒有关情况或者提供虚假材料取得安全性自我声明确认的；（三）发生造成人员重伤、死亡或者车辆毁损等严重情形的交通事故，并承担主要或者全部责任的；（四）对国家安全、公共安全造成危害，或者存在重大安全风险的；（五）法律、法规规定的其他情形。
连续编号分项核对·择一事由的触发
-/
def check_f34818534d4b_50 : Rule :=
  ⟨"智能网联汽车以及功能型无人车的应用主体有以下情形之一的，由工业和信息化主管部门责令终止应用活动，相关号牌、标牌失效：", .reason, ["应用活动被责令暂停后，拒不整改或者经整改仍不符合要求的", "隐瞒有关情况或者提供虚假材料取得安全性自我声明确认的", "发生造成人员重伤、死亡或者车辆毁损等严重情形的交通事故，并承担主要或者全部责任的", "对国家安全、公共安全造成危害，或者存在重大安全风险的", "法律、法规规定的其他情形"]⟩
theorem rule_f34818534d4b_50 (e : Evidence) :
    confirmed check_f34818534d4b_50 e = true ↔ e.sameCase = true ∧ e.common check_f34818534d4b_50.head = .yes ∧
      (∃ s ∈ check_f34818534d4b_50.items, matched check_f34818534d4b_50 e s = true) ∧
      (requiresAll check_f34818534d4b_50.mode = true → ∀ s ∈ check_f34818534d4b_50.items, accounted check_f34818534d4b_50 e s = true) :=
  confirmed_iff check_f34818534d4b_50 e
set_option maxRecDepth 4096 in
example : tests check_f34818534d4b_50 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
