import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第二十六条（节选）　历史文化街区的保护规划应当达到控制性详细规划的深度，并遵守下列规定：（一）保护历史遗存的真实性，保护历史信息的真实载体；（二）保护历史风貌的完整性，保护街区的空间环境；（三）维持社会生活的延续性，继承文化传统，改善基础设施和居住环境，保持街区活力。
逐项履行和适用性核对
-/
def check_826390397154_26 : Rule :=
  ⟨"历史文化街区的保护规划应当达到控制性详细规划的深度，并遵守下列规定：", .joint, "保护历史遗存的真实性，保护历史信息的真实载体", "保护历史风貌的完整性，保护街区的空间环境", ["维持社会生活的延续性，继承文化传统，改善基础设施和居住环境，保持街区活力"]⟩
theorem rule_826390397154_26 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_826390397154_26 s xs = hit check_826390397154_26.mode ↔
      s = .yes ∧ xs.length = count check_826390397154_26 ∧ witness check_826390397154_26.mode ∈ xs :=
  hit_iff check_826390397154_26 s xs
example : tests check_826390397154_26 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文节选
第二十条（节选）　公共汽车、电车驾驶员应当具备下列条件：（一）具有符合准驾车型的《机动车驾驶证》；（二）近3年无重大以上交通责任事故记录；（三）男性在60周岁以下，女性在55周岁以下；（四）无职业禁忌症；（五）经市交通运输行政主管部门培训合格；（六）法律、法规规定的其他条件。
逐项履行和适用性核对
-/
def check_b5fb1aad4ce3_20 : Rule :=
  ⟨"公共汽车、电车驾驶员应当具备下列条件：", .joint, "具有符合准驾车型的《机动车驾驶证》", "近3年无重大以上交通责任事故记录", ["男性在60周岁以下，女性在55周岁以下",
   "无职业禁忌症",
   "经市交通运输行政主管部门培训合格",
   "法律、法规规定的其他条件"]⟩
theorem rule_b5fb1aad4ce3_20 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b5fb1aad4ce3_20 s xs = hit check_b5fb1aad4ce3_20.mode ↔
      s = .yes ∧ xs.length = count check_b5fb1aad4ce3_20 ∧ witness check_b5fb1aad4ce3_20.mode ∈ xs :=
  hit_iff check_b5fb1aad4ce3_20 s xs
example : tests check_b5fb1aad4ce3_20 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《哈尔滨市城市环卫作业人员安全保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c98715dc5
原文节选
第二十一条（节选）　环卫作业人员应当遵守环卫作业安全规范和相关规定，不得有下列行为:（一）不按照规定参加作业安全培训；（二）随意翻越护栏、乱穿道路；（三）作业车辆逆向行驶、随意变更车道或者随意停放；（四）作业车辆擅自改变作业路线、时间；（五）人工清扫作业行为粗放、不文明，妨碍他人；（六）事业单位环卫职工将自己承担的工作委托给他人；（七）其他违反作业安全要求的行为。
逐项禁止与行为发生核对
-/
def check_9f4c47e96ee3_21 : Rule :=
  ⟨"环卫作业人员应当遵守环卫作业安全规范和相关规定，不得有下列行为:", .ban, "不按照规定参加作业安全培训", "随意翻越护栏、乱穿道路", ["作业车辆逆向行驶、随意变更车道或者随意停放",
   "作业车辆擅自改变作业路线、时间",
   "人工清扫作业行为粗放、不文明，妨碍他人",
   "事业单位环卫职工将自己承担的工作委托给他人",
   "其他违反作业安全要求的行为"]⟩
theorem rule_9f4c47e96ee3_21 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_9f4c47e96ee3_21 s xs = hit check_9f4c47e96ee3_21.mode ↔
      s = .yes ∧ xs.length = count check_9f4c47e96ee3_21 ∧ witness check_9f4c47e96ee3_21.mode ∈ xs :=
  hit_iff check_9f4c47e96ee3_21 s xs
example : tests check_9f4c47e96ee3_21 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文节选
第二十九条（节选）　巡游车经营企业和网约车平台公司应当依法履行管理主体责任，规范经营行为，落实行业管理要求，遵守下列规定：（一）建立健全安全、服务管理制度，履行管理责任；（二）对经营管理人员、技术人员、驾驶员进行日常管理，并对驾驶员定期开展继续教育，提高服务水平；（三）向交通运输部门实时准确传输车辆营运信息；（四）保证车辆技术状况良好；（五）按照规定定期对车辆进行维护、检测；（六）为驾驶员办理从业资格注册；（七）不得使用未取得车辆道路运输证的车辆进行营运；（八）不得将车辆交给未取得从业资格的人员进行营运。
逐项履行和适用性核对
-/
def check_cde91cab2cd8_29 : Rule :=
  ⟨"巡游车经营企业和网约车平台公司应当依法履行管理主体责任，规范经营行为，落实行业管理要求，遵守下列规定：", .joint, "建立健全安全、服务管理制度，履行管理责任", "对经营管理人员、技术人员、驾驶员进行日常管理，并对驾驶员定期开展继续教育，提高服务水平", ["向交通运输部门实时准确传输车辆营运信息",
   "保证车辆技术状况良好",
   "按照规定定期对车辆进行维护、检测",
   "为驾驶员办理从业资格注册",
   "不得使用未取得车辆道路运输证的车辆进行营运",
   "不得将车辆交给未取得从业资格的人员进行营运"]⟩
theorem rule_cde91cab2cd8_29 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_cde91cab2cd8_29 s xs = hit check_cde91cab2cd8_29.mode ↔
      s = .yes ∧ xs.length = count check_cde91cab2cd8_29 ∧ witness check_cde91cab2cd8_29.mode ∈ xs :=
  hit_iff check_cde91cab2cd8_29 s xs
example : tests check_cde91cab2cd8_29 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
