import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第十一条（节选）　公共广场、文物古迹、纪念地、公园、风景名胜区、旅游度假区、自然保护区名称，由有关主管部门征求所在地地名主管部门意见后，报市、县（市）人民政府审批。
指定事件之后的办理记录
-/
def check_de0b118bafec_11 : Rule :=
  ⟨"公共广场、文物古迹、纪念地、公园、风景名胜区、旅游度假区、自然保护区名称，由有关主管部门征求所在地地名主管部门意见", "报市、县（市）人民政府审批", .after⟩
theorem rule_de0b118bafec_11 (e : Evidence) :
    recordedInPhase check_de0b118bafec_11 e = true ↔ e.sameCase = true ∧
    e.context check_de0b118bafec_11.anchor = .yes ∧ e.occurrence check_de0b118bafec_11.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_de0b118bafec_11.mode e = true :=
  timing_iff check_de0b118bafec_11 e
example : tests check_de0b118bafec_11 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第十四条（节选）　跨省、市公路名称，由市交通行政主管部门征求市地名主管部门意见后向市人民政府申报，市人民政府审核同意后，按国家和省人民政府有关规定上报审批。
指定事件之后的办理记录
-/
def check_de0b118bafec_14 : Rule :=
  ⟨"跨省、市公路名称，由市交通行政主管部门征求市地名主管部门意见后向市人民政府申报，市人民政府审核同意", "按国家和省人民政府有关规定上报审批", .after⟩
theorem rule_de0b118bafec_14 (e : Evidence) :
    recordedInPhase check_de0b118bafec_14 e = true ↔ e.sameCase = true ∧
    e.context check_de0b118bafec_14.anchor = .yes ∧ e.occurrence check_de0b118bafec_14.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_de0b118bafec_14.mode e = true :=
  timing_iff check_de0b118bafec_14 e
example : tests check_de0b118bafec_14 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第三十四条（节选）　风景区内的建设项目立项后，其建设用地和建设工程的审批，按有关法律、法规的规定执行。
指定事件之后的办理记录
-/
def check_c7039608f55f_34 : Rule :=
  ⟨"风景区内的建设项目立项", "其建设用地和建设工程的审批，按有关法律、法规的规定执行", .after⟩
theorem rule_c7039608f55f_34 (e : Evidence) :
    recordedInPhase check_c7039608f55f_34 e = true ↔ e.sameCase = true ∧
    e.context check_c7039608f55f_34.anchor = .yes ∧ e.occurrence check_c7039608f55f_34.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_c7039608f55f_34.mode e = true :=
  timing_iff check_c7039608f55f_34 e
example : tests check_c7039608f55f_34 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第四十六条（节选）　任何单位或个人在风景区内举办大型群众性活动，应当经风景区管委会同意，办理相关手续后，方可举行。
指定事件之后的办理记录
-/
def check_c7039608f55f_46 : Rule :=
  ⟨"任何单位或个人在风景区内举办大型群众性活动，应当经风景区管委会同意，办理相关手续", "方可举行", .after⟩
theorem rule_c7039608f55f_46 (e : Evidence) :
    recordedInPhase check_c7039608f55f_46 e = true ↔ e.sameCase = true ∧
    e.context check_c7039608f55f_46.anchor = .yes ∧ e.occurrence check_c7039608f55f_46.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_c7039608f55f_46.mode e = true :=
  timing_iff check_c7039608f55f_46 e
example : tests check_c7039608f55f_46 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
