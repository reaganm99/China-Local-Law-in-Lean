import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《果洛藏族自治州全域无垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee
原文节选
第十七条（节选）　施工单位应当遵守下列规定：（一）临街工地及高层建筑物、构筑物设置护栏或者围蔽遮挡；（二）经批准占用道路堆放建筑材料的，按照批准范围堆放整齐，占用期满立即清场；（三）现场的材料、机具堆放整齐，停工场地要及时整理并作必要的覆盖，竣工后要及时清理产生的废弃物和平整场地；（四）土方开挖湿法作业，回填或者排放渣土及时清运，并符合污泥渣土排放管理规定；（五）施工工地出口至道路之间采取地面硬化措施，施工工地车辆的车身、车轮经清洗干净后，方可驶离工地；（六）经依法批准挖掘城镇道路的，应当按照规定设置围栏和警示标志，渣土车辆密闭运输；（七）建设项目中的污染防治设施，必须与主体工程同时施工。
连续编号分项核对·逐项要求的履行记录
-/
def check_1710a407b6c0_17 : Rule :=
  ⟨"施工单位应当遵守下列规定：", .duty, ["临街工地及高层建筑物、构筑物设置护栏或者围蔽遮挡", "经批准占用道路堆放建筑材料的，按照批准范围堆放整齐，占用期满立即清场", "现场的材料、机具堆放整齐，停工场地要及时整理并作必要的覆盖，竣工后要及时清理产生的废弃物和平整场地", "土方开挖湿法作业，回填或者排放渣土及时清运，并符合污泥渣土排放管理规定", "施工工地出口至道路之间采取地面硬化措施，施工工地车辆的车身、车轮经清洗干净后，方可驶离工地", "经依法批准挖掘城镇道路的，应当按照规定设置围栏和警示标志，渣土车辆密闭运输", "建设项目中的污染防治设施，必须与主体工程同时施工"]⟩
theorem rule_1710a407b6c0_17 (e : Evidence) :
    confirmed check_1710a407b6c0_17 e = true ↔ e.sameCase = true ∧ e.common check_1710a407b6c0_17.head = .yes ∧
      (∃ s ∈ check_1710a407b6c0_17.items, matched check_1710a407b6c0_17 e s = true) ∧
      (requiresAll check_1710a407b6c0_17.mode = true → ∀ s ∈ check_1710a407b6c0_17.items, accounted check_1710a407b6c0_17 e s = true) :=
  confirmed_iff check_1710a407b6c0_17 e
set_option maxRecDepth 4096 in
example : tests check_1710a407b6c0_17 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《果洛藏族自治州全域无垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee
原文节选
第二十一条（节选）　农村和牧区生活垃圾依法按照以下方式处理：（一）可回收垃圾交由再生资源回收企业回收；（二）有机易腐垃圾要按照农业废弃物资源化的要求，采用生化处理等技术就地处理；（三）低价值可回收物、有害垃圾要建立收集点，专项回收，集中处理；（四）混凝土、灰渣、碎石砖瓦及废渣土等应倾倒在县人民政府环境卫生主管部门指定或者核定的处置场地；（五）其他类型的垃圾由县人民政府统筹处理。
连续编号分项核对·列举事项的分项归属
-/
def check_1710a407b6c0_21 : Rule :=
  ⟨"农村和牧区生活垃圾依法按照以下方式处理：", .candidate, ["可回收垃圾交由再生资源回收企业回收", "有机易腐垃圾要按照农业废弃物资源化的要求，采用生化处理等技术就地处理", "低价值可回收物、有害垃圾要建立收集点，专项回收，集中处理", "混凝土、灰渣、碎石砖瓦及废渣土等应倾倒在县人民政府环境卫生主管部门指定或者核定的处置场地", "其他类型的垃圾由县人民政府统筹处理"]⟩
theorem rule_1710a407b6c0_21 (e : Evidence) :
    confirmed check_1710a407b6c0_21 e = true ↔ e.sameCase = true ∧ e.common check_1710a407b6c0_21.head = .yes ∧
      (∃ s ∈ check_1710a407b6c0_21.items, matched check_1710a407b6c0_21 e s = true) ∧
      (requiresAll check_1710a407b6c0_21.mode = true → ∀ s ∈ check_1710a407b6c0_21.items, accounted check_1710a407b6c0_21 e s = true) :=
  confirmed_iff check_1710a407b6c0_21 e
set_option maxRecDepth 4096 in
example : tests check_1710a407b6c0_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《果洛藏族自治州全域无垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee
原文节选
第二十九条（节选）　县人民政府环境卫生主管部门未依法履行职责，有下列情形之一的，由本级人民政府、上级主管部门或者监察机关依法予以处理：（一）垃圾处理设施建设项目未纳入专项规划即开展项目建设的；（二）违反规定批准关闭、闲置或者拆除垃圾处理设施的；（三）未按规定使用或者挪用垃圾处理专项经费的；（四）因监管不力造成影响公众健康和重大环境安全事故发生的。
连续编号分项核对·择一事由的触发
-/
def check_1710a407b6c0_29 : Rule :=
  ⟨"县人民政府环境卫生主管部门未依法履行职责，有下列情形之一的，由本级人民政府、上级主管部门或者监察机关依法予以处理：", .reason, ["垃圾处理设施建设项目未纳入专项规划即开展项目建设的", "违反规定批准关闭、闲置或者拆除垃圾处理设施的", "未按规定使用或者挪用垃圾处理专项经费的", "因监管不力造成影响公众健康和重大环境安全事故发生的"]⟩
theorem rule_1710a407b6c0_29 (e : Evidence) :
    confirmed check_1710a407b6c0_29 e = true ↔ e.sameCase = true ∧ e.common check_1710a407b6c0_29.head = .yes ∧
      (∃ s ∈ check_1710a407b6c0_29.items, matched check_1710a407b6c0_29 e s = true) ∧
      (requiresAll check_1710a407b6c0_29.mode = true → ∀ s ∈ check_1710a407b6c0_29.items, accounted check_1710a407b6c0_29 e s = true) :=
  confirmed_iff check_1710a407b6c0_29 e
set_option maxRecDepth 4096 in
example : tests check_1710a407b6c0_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
