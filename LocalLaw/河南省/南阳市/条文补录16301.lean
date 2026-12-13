import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《南阳市中心城区工业用地控制线管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930957cc3c2078
原文节选
第九条（节选）　除以下情形外，一级控制线不得调整：（一）市国土空间总体规划发生变更的；（二）市级以上重大基础设施建设需要的；
按引导语核对前两项的归属
-/
def check_e2f170ec8502_9 : Rule :=
  ⟨"除以下情形外，一级控制线不得调整", .member, "市国土空间总体规划发生变更的", "市级以上重大基础设施建设需要的"⟩
theorem rule_e2f170ec8502_9 (e : Evidence) (i : Position) :
    review check_e2f170ec8502_9 e i = .listed ↔
    e.applies check_e2f170ec8502_9 i (words check_e2f170ec8502_9 i) = .yes ∧
    e.fact check_e2f170ec8502_9 i (words check_e2f170ec8502_9 i) = .yes :=
  positive_iff check_e2f170ec8502_9 e i
example : tests check_e2f170ec8502_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南阳市中心城区工业用地控制线管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930957cc3c2078
原文节选
第十条（节选）　除以下情形外，二级控制线不得调整：（一）市国土空间总体规划发生变更的；（二）市级以上重大基础设施建设需要的；
按引导语核对前两项的归属
-/
def check_e2f170ec8502_10 : Rule :=
  ⟨"除以下情形外，二级控制线不得调整", .member, "市国土空间总体规划发生变更的", "市级以上重大基础设施建设需要的"⟩
theorem rule_e2f170ec8502_10 (e : Evidence) (i : Position) :
    review check_e2f170ec8502_10 e i = .listed ↔
    e.applies check_e2f170ec8502_10 i (words check_e2f170ec8502_10 i) = .yes ∧
    e.fact check_e2f170ec8502_10 i (words check_e2f170ec8502_10 i) = .yes :=
  positive_iff check_e2f170ec8502_10 e i
example : tests check_e2f170ec8502_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南阳市公共停车场建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13b5fd8f3185
原文节选
第十一条（节选）　公共停车场建设应当符合以下规定：（一）设置交通标志，施划交通标线，安装车轮定位装置，对停车泊位实施编号管理；（二）设置停车场出入口，对进出通道、停车场地进行地面硬化和防滑处理，保持地面坚实、平整；
按引导语核对前两项义务
-/
def check_076b07001083_11 : Rule :=
  ⟨"公共停车场建设应当符合以下规定", .must, "设置交通标志，施划交通标线，安装车轮定位装置，对停车泊位实施编号管理", "设置停车场出入口，对进出通道、停车场地进行地面硬化和防滑处理，保持地面坚实、平整"⟩
theorem rule_076b07001083_11 (e : Evidence) (i : Position) :
    review check_076b07001083_11 e i = .fulfilled ↔
    e.applies check_076b07001083_11 i (words check_076b07001083_11 i) = .yes ∧
    e.fact check_076b07001083_11 i (words check_076b07001083_11 i) = .yes :=
  positive_iff check_076b07001083_11 e i
example : tests check_076b07001083_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《南阳市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f35c00d564c0
原文节选
第十五条（节选）　学校供餐单位禁止采购、使用下列食品、食品添加剂、食品相关产品：（一）用非食品原料生产的食品或者添加食品添加剂以外的化学物质和其他可能危害人体健康物质的食品，或者用回收食品作为原料生产的食品；（二）超过保质期的食品、食品添加剂；
按引导语核对前两项禁止事项
-/
def check_8770546c87ce_15 : Rule :=
  ⟨"学校供餐单位禁止采购、使用下列食品、食品添加剂、食品相关产品", .ban, "用非食品原料生产的食品或者添加食品添加剂以外的化学物质和其他可能危害人体健康物质的食品，或者用回收食品作为原料生产的食品", "超过保质期的食品、食品添加剂"⟩
theorem rule_8770546c87ce_15 (e : Evidence) (i : Position) :
    review check_8770546c87ce_15 e i = .prohibited ↔
    e.applies check_8770546c87ce_15 i (words check_8770546c87ce_15 i) = .yes ∧
    e.fact check_8770546c87ce_15 i (words check_8770546c87ce_15 i) = .yes :=
  positive_iff check_8770546c87ce_15 e i
example : tests check_8770546c87ce_15 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《南阳市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f35c00d564c0
原文节选
第十七条（节选）　市、县（市）、区人民政府应当建设、完善全市统一的校园餐饮管理服务平台，提供以下服务，实现全链条、全过程的可视、可控、可追溯管理：（一）食品供应商进行线上报价，供学校供餐单位自主采购；（二）学校供餐单位可以通过智能终端设备进货验收，办理收货手续，生成并保存收货视频；
按引导语核对前两项义务
-/
def check_8770546c87ce_17 : Rule :=
  ⟨"市、县（市）、区人民政府应当建设、完善全市统一的校园餐饮管理服务平台，提供以下服务，实现全链条、全过程的可视、可控、可追溯管理", .must, "食品供应商进行线上报价，供学校供餐单位自主采购", "学校供餐单位可以通过智能终端设备进货验收，办理收货手续，生成并保存收货视频"⟩
theorem rule_8770546c87ce_17 (e : Evidence) (i : Position) :
    review check_8770546c87ce_17 e i = .fulfilled ↔
    e.applies check_8770546c87ce_17 i (words check_8770546c87ce_17 i) = .yes ∧
    e.fact check_8770546c87ce_17 i (words check_8770546c87ce_17 i) = .yes :=
  positive_iff check_8770546c87ce_17 e i
example : tests check_8770546c87ce_17 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《南阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a
原文节选
第十一条（节选）　公民应当文明生活，自觉遵守下列规定：（一）节约使用水、电、油、气、暖等资源；（二）节约食物，适量点餐，按需取餐，合理消费，遵守用餐礼仪，使用公筷公勺；
按引导语核对前两项义务
-/
def check_8f3d0a0a6e65_11 : Rule :=
  ⟨"公民应当文明生活，自觉遵守下列规定", .must, "节约使用水、电、油、气、暖等资源", "节约食物，适量点餐，按需取餐，合理消费，遵守用餐礼仪，使用公筷公勺"⟩
theorem rule_8f3d0a0a6e65_11 (e : Evidence) (i : Position) :
    review check_8f3d0a0a6e65_11 e i = .fulfilled ↔
    e.applies check_8f3d0a0a6e65_11 i (words check_8f3d0a0a6e65_11 i) = .yes ∧
    e.fact check_8f3d0a0a6e65_11 i (words check_8f3d0a0a6e65_11 i) = .yes :=
  positive_iff check_8f3d0a0a6e65_11 e i
example : tests check_8f3d0a0a6e65_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
