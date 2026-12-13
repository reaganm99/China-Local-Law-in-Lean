import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第四十一条（节选）　各类贸易市场管理应当符合下列要求：（一）各类贸易市场的设置应当符合城镇规划；（二）保持市场周边环境整洁，无场外经营、堆放货物、车辆乱停现象；（三）商品交易划行归市，摆放整齐，保持场内环境整洁、设施完好、通道畅通。
连续编号分项核对·逐项要求的履行记录
-/
def check_0a398d4df8c8_41 : Rule :=
  ⟨"各类贸易市场管理应当符合下列要求：", .duty, ["各类贸易市场的设置应当符合城镇规划", "保持市场周边环境整洁，无场外经营、堆放货物、车辆乱停现象", "商品交易划行归市，摆放整齐，保持场内环境整洁、设施完好、通道畅通"]⟩
theorem rule_0a398d4df8c8_41 (e : Evidence) :
    confirmed check_0a398d4df8c8_41 e = true ↔ e.sameCase = true ∧ e.common check_0a398d4df8c8_41.head = .yes ∧
      (∃ s ∈ check_0a398d4df8c8_41.items, matched check_0a398d4df8c8_41 e s = true) ∧
      (requiresAll check_0a398d4df8c8_41.mode = true → ∀ s ∈ check_0a398d4df8c8_41.items, accounted check_0a398d4df8c8_41 e s = true) :=
  confirmed_iff check_0a398d4df8c8_41 e
set_option maxRecDepth 4096 in
example : tests check_0a398d4df8c8_41 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《海西蒙古族藏族自治州木里矿区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8329a5556dde
原文节选
第十一条（节选）　在木里矿区范围内，公民、法人或者其他组织有下列情形之一的，由自治州人民政府按规定予以奖励：（一）长期从事野生动植物保护工作，作出显著成绩的；（二）举报、制止破坏生态环境的违法行为，避免造成重大损失的；（三）在查处野生动植物资源案件、扑救草原火情、预防其他灾害工作中有突出贡献的；（四）保护生态环境有其他突出贡献的。
连续编号分项核对·择一事由的触发
-/
def check_7316a843c8e0_11 : Rule :=
  ⟨"在木里矿区范围内，公民、法人或者其他组织有下列情形之一的，由自治州人民政府按规定予以奖励：", .reason, ["长期从事野生动植物保护工作，作出显著成绩的", "举报、制止破坏生态环境的违法行为，避免造成重大损失的", "在查处野生动植物资源案件、扑救草原火情、预防其他灾害工作中有突出贡献的", "保护生态环境有其他突出贡献的"]⟩
theorem rule_7316a843c8e0_11 (e : Evidence) :
    confirmed check_7316a843c8e0_11 e = true ↔ e.sameCase = true ∧ e.common check_7316a843c8e0_11.head = .yes ∧
      (∃ s ∈ check_7316a843c8e0_11.items, matched check_7316a843c8e0_11 e s = true) ∧
      (requiresAll check_7316a843c8e0_11.mode = true → ∀ s ∈ check_7316a843c8e0_11.items, accounted check_7316a843c8e0_11 e s = true) :=
  confirmed_iff check_7316a843c8e0_11 e
set_option maxRecDepth 4096 in
example : tests check_7316a843c8e0_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海西蒙古族藏族自治州餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f12305192b43
原文节选
第十一条（节选）　餐厨垃圾产生者应当遵守下列规定：（一）设置符合标准的餐厨垃圾收集容器；（二）使用餐厨垃圾收集容器单独、密闭存放餐厨垃圾；（三）将餐厨垃圾收集容器摆放在适当位置，不得影响食品卫生安全和公共环境卫生，发生扬散、渗漏等污染环境的情形，应当及时采取措施处理；（四）按照有关规定，设置油水分离器或者隔油池等污染防治设施；（五）不得将餐厨垃圾直接或者粉碎后随意倾倒、抛洒、堆放至河道、雨水管道、污水排水管道、公共厕所和绿化带等；（六）不得利用未经无害化处理的餐厨垃圾饲喂畜禽；（七）将餐厨垃圾交由符合本条例规定的餐厨垃圾收集、运输单位收运、处置；（八）法律、法规的其他规定。
连续编号分项核对·逐项要求的履行记录
-/
def check_bbb4d94bbf9f_11 : Rule :=
  ⟨"餐厨垃圾产生者应当遵守下列规定：", .duty, ["设置符合标准的餐厨垃圾收集容器", "使用餐厨垃圾收集容器单独、密闭存放餐厨垃圾", "将餐厨垃圾收集容器摆放在适当位置，不得影响食品卫生安全和公共环境卫生，发生扬散、渗漏等污染环境的情形，应当及时采取措施处理", "按照有关规定，设置油水分离器或者隔油池等污染防治设施", "不得将餐厨垃圾直接或者粉碎后随意倾倒、抛洒、堆放至河道、雨水管道、污水排水管道、公共厕所和绿化带等", "不得利用未经无害化处理的餐厨垃圾饲喂畜禽", "将餐厨垃圾交由符合本条例规定的餐厨垃圾收集、运输单位收运、处置", "法律、法规的其他规定"]⟩
theorem rule_bbb4d94bbf9f_11 (e : Evidence) :
    confirmed check_bbb4d94bbf9f_11 e = true ↔ e.sameCase = true ∧ e.common check_bbb4d94bbf9f_11.head = .yes ∧
      (∃ s ∈ check_bbb4d94bbf9f_11.items, matched check_bbb4d94bbf9f_11 e s = true) ∧
      (requiresAll check_bbb4d94bbf9f_11.mode = true → ∀ s ∈ check_bbb4d94bbf9f_11.items, accounted check_bbb4d94bbf9f_11 e s = true) :=
  confirmed_iff check_bbb4d94bbf9f_11 e
set_option maxRecDepth 4096 in
example : tests check_bbb4d94bbf9f_11 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
