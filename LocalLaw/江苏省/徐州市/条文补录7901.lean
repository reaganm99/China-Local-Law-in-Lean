import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《徐州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc2e3f3234d1
原文节选
第十一条（节选）　网格员不得有下列行为:（一）泄露国家秘密、商业秘密或者个人隐私；（二）利用工作之便为自己或者他人谋取私利；（三）在工作中弄虚作假、推过诿责；（四）态度蛮横、行为粗暴或者故意刁难服务管理对象；（五）其他违法违纪行为。
逐项禁止与行为发生核对
-/
def check_82a0736ffbda_11 : Rule :=
  ⟨"网格员不得有下列行为:", .ban, "泄露国家秘密、商业秘密或者个人隐私", "利用工作之便为自己或者他人谋取私利", ["在工作中弄虚作假、推过诿责",
   "态度蛮横、行为粗暴或者故意刁难服务管理对象",
   "其他违法违纪行为"]⟩
theorem rule_82a0736ffbda_11 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_82a0736ffbda_11 s xs = hit check_82a0736ffbda_11.mode ↔
      s = .yes ∧ xs.length = count check_82a0736ffbda_11 ∧ witness check_82a0736ffbda_11.mode ∈ xs :=
  hit_iff check_82a0736ffbda_11 s xs
example : tests check_82a0736ffbda_11 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第三十条（节选）　生活垃圾收集、运输单位应当按照技术规范进行收集、运输，并遵守下列作业要求：（一）配备符合要求的收集、运输设备，并保持功能完好、标识规范明显、外观整洁；（二）按照规定的时间、路线和要求分类收集、运输生活垃圾，避免或者减少噪声扰民和交通拥堵；（三）收集作业后应当将收集容器复位、保洁，并清扫、清洗作业场地，保持场地环境整洁；（四）实行密闭运输，将生活垃圾运送至符合规定的转运、处理设施、场所，在运输过程中不得沿途丢弃、遗撒；（五）设置车载在线监测系统，并保持正常运行；（六）将生活垃圾来源、种类、数量、去向、车辆行驶信息等数据录入生活垃圾管理信息系统；（七）有关生活垃圾分类收集、运输的其他作业要求。
逐项履行和适用性核对
-/
def check_ccf36245318f_30 : Rule :=
  ⟨"生活垃圾收集、运输单位应当按照技术规范进行收集、运输，并遵守下列作业要求：", .joint, "配备符合要求的收集、运输设备，并保持功能完好、标识规范明显、外观整洁", "按照规定的时间、路线和要求分类收集、运输生活垃圾，避免或者减少噪声扰民和交通拥堵", ["收集作业后应当将收集容器复位、保洁，并清扫、清洗作业场地，保持场地环境整洁",
   "实行密闭运输，将生活垃圾运送至符合规定的转运、处理设施、场所，在运输过程中不得沿途丢弃、遗撒",
   "设置车载在线监测系统，并保持正常运行",
   "将生活垃圾来源、种类、数量、去向、车辆行驶信息等数据录入生活垃圾管理信息系统",
   "有关生活垃圾分类收集、运输的其他作业要求"]⟩
theorem rule_ccf36245318f_30 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_ccf36245318f_30 s xs = hit check_ccf36245318f_30.mode ↔
      s = .yes ∧ xs.length = count check_ccf36245318f_30 ∧ witness check_ccf36245318f_30.mode ∈ xs :=
  hit_iff check_ccf36245318f_30 s xs
example : tests check_ccf36245318f_30 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
