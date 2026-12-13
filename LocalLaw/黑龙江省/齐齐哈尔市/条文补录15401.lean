import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《齐齐哈尔市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a78a5b36480
原文节选
第十五条（节选）　城镇排水与污水处理设施的保护范围，按照下列规定划定：（一）排水重力流管网边缘两侧向外各三米、压力流管网边缘两侧向外各五米；（二）排水泵站泵房等构筑物边缘向外十五米；（三）滞水池栅栏边缘向外三米；（四）检查井、排水口边缘向外二米；（五）雨水干渠背水面坝脚向外各五米；（六）其他城镇排水与污水处理设施的保护范围按照国家有关规定执行。
连续编号分项核对·列举事项的分项归属
-/
def check_e7ff7a4e0033_15 : Rule :=
  ⟨"城镇排水与污水处理设施的保护范围，按照下列规定划定：", .candidate, ["排水重力流管网边缘两侧向外各三米、压力流管网边缘两侧向外各五米", "排水泵站泵房等构筑物边缘向外十五米", "滞水池栅栏边缘向外三米", "检查井、排水口边缘向外二米", "雨水干渠背水面坝脚向外各五米", "其他城镇排水与污水处理设施的保护范围按照国家有关规定执行"]⟩
theorem rule_e7ff7a4e0033_15 (e : Evidence) :
    confirmed check_e7ff7a4e0033_15 e = true ↔ e.sameCase = true ∧ e.common check_e7ff7a4e0033_15.head = .yes ∧
      (∃ s ∈ check_e7ff7a4e0033_15.items, matched check_e7ff7a4e0033_15 e s = true) ∧
      (requiresAll check_e7ff7a4e0033_15.mode = true → ∀ s ∈ check_e7ff7a4e0033_15.items, accounted check_e7ff7a4e0033_15 e s = true) :=
  confirmed_iff check_e7ff7a4e0033_15 e
set_option maxRecDepth 4096 in
example : tests check_e7ff7a4e0033_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《齐齐哈尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f60699dc8227a
原文节选
第十条（节选）　在维护公共卫生方面，遵守下列规定：（一）爱护环境卫生，不随地吐痰、便溺，不乱扔废弃物，不乱倒污水，减少垃圾生成，参与垃圾分类；（二）参加集会、观看赛事和演出，保持现场整洁，离开时随身带走垃圾；（三）文明如厕，保持公共厕所卫生；（四）不在建筑物或者树木、电线杆、户外管线及其他户外设施上张贴、涂写、刻画及挂置物品；（五）携带宠物出户应采取必要清洁措施，及时清理宠物在公共区域排出的粪便；（六）早晚市经营者、临街商铺应自觉做好周边环境卫生清理工作；（七）不露天焚烧废弃物；（八）在公共场所咳嗽、打喷嚏应遮掩口鼻，患有流感等呼吸道疾病自觉佩戴口罩；（九）维护公共卫生的其他文明行为规定。
连续编号分项核对·列举事项的分项归属
-/
def check_5234542de907_10 : Rule :=
  ⟨"在维护公共卫生方面，遵守下列规定：", .candidate, ["爱护环境卫生，不随地吐痰、便溺，不乱扔废弃物，不乱倒污水，减少垃圾生成，参与垃圾分类", "参加集会、观看赛事和演出，保持现场整洁，离开时随身带走垃圾", "文明如厕，保持公共厕所卫生", "不在建筑物或者树木、电线杆、户外管线及其他户外设施上张贴、涂写、刻画及挂置物品", "携带宠物出户应采取必要清洁措施，及时清理宠物在公共区域排出的粪便", "早晚市经营者、临街商铺应自觉做好周边环境卫生清理工作", "不露天焚烧废弃物", "在公共场所咳嗽、打喷嚏应遮掩口鼻，患有流感等呼吸道疾病自觉佩戴口罩", "维护公共卫生的其他文明行为规定"]⟩
theorem rule_5234542de907_10 (e : Evidence) :
    confirmed check_5234542de907_10 e = true ↔ e.sameCase = true ∧ e.common check_5234542de907_10.head = .yes ∧
      (∃ s ∈ check_5234542de907_10.items, matched check_5234542de907_10 e s = true) ∧
      (requiresAll check_5234542de907_10.mode = true → ∀ s ∈ check_5234542de907_10.items, accounted check_5234542de907_10 e s = true) :=
  confirmed_iff check_5234542de907_10 e
set_option maxRecDepth 4096 in
example : tests check_5234542de907_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《齐齐哈尔市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879308a368e
原文节选
第六条（节选）　办理遗体火化手续，应当提供下列证明：（一）本市居民死亡后，应当提供国家规定的卫生医疗机构或者街道办事处、村民委员会出具的死亡证明和户口所在地公安机关出具的户口注销证明；（二）非本市居民在本市死亡后，比照本条第一项处理；（三）本市非正常死亡者和无名遗体，应当提供县级以上公安机关出具的死亡证明。
连续编号分项核对·逐项要求的履行记录
-/
def check_4c6156388635_6 : Rule :=
  ⟨"办理遗体火化手续，应当提供下列证明：", .duty, ["本市居民死亡后，应当提供国家规定的卫生医疗机构或者街道办事处、村民委员会出具的死亡证明和户口所在地公安机关出具的户口注销证明", "非本市居民在本市死亡后，比照本条第一项处理", "本市非正常死亡者和无名遗体，应当提供县级以上公安机关出具的死亡证明"]⟩
theorem rule_4c6156388635_6 (e : Evidence) :
    confirmed check_4c6156388635_6 e = true ↔ e.sameCase = true ∧ e.common check_4c6156388635_6.head = .yes ∧
      (∃ s ∈ check_4c6156388635_6.items, matched check_4c6156388635_6 e s = true) ∧
      (requiresAll check_4c6156388635_6.mode = true → ∀ s ∈ check_4c6156388635_6.items, accounted check_4c6156388635_6 e s = true) :=
  confirmed_iff check_4c6156388635_6 e
set_option maxRecDepth 4096 in
example : tests check_4c6156388635_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
