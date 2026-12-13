import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文节选
第二十二条（节选）　因下列情形导致用户室内温度不达标或者达不到合同约定的，供热企业不承担责任：（一）室内供热设施不能正常使用的；（二）室内装修或者其他设施严重遮挡散热器的；（三）房屋围护结构、门窗等不符合保温技术规范的；（四）擅自增加供热面积或者改变用热方式的；（五）未按照规定交纳热费的。
连续编号分项核对·列举事项的分项归属
-/
def check_68e3f826fcbd_22 : Rule :=
  ⟨"因下列情形导致用户室内温度不达标或者达不到合同约定的，供热企业不承担责任：", .candidate, ["室内供热设施不能正常使用的", "室内装修或者其他设施严重遮挡散热器的", "房屋围护结构、门窗等不符合保温技术规范的", "擅自增加供热面积或者改变用热方式的", "未按照规定交纳热费的"]⟩
theorem rule_68e3f826fcbd_22 (e : Evidence) :
    confirmed check_68e3f826fcbd_22 e = true ↔ e.sameCase = true ∧ e.common check_68e3f826fcbd_22.head = .yes ∧
      (∃ s ∈ check_68e3f826fcbd_22.items, matched check_68e3f826fcbd_22 e s = true) ∧
      (requiresAll check_68e3f826fcbd_22.mode = true → ∀ s ∈ check_68e3f826fcbd_22.items, accounted check_68e3f826fcbd_22 e s = true) :=
  confirmed_iff check_68e3f826fcbd_22 e
set_option maxRecDepth 4096 in
example : tests check_68e3f826fcbd_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文节选
第九条（节选）　倡导下列文明行为：（一）倡导崇德向善，向英雄人物、道德模范、行业楷模学习，传承中华优秀传统文化、弘扬时代精神；（二）倡导移风易俗，破除陈规陋习，树立文明新风，文明节俭操办婚丧喜庆事宜；（三）倡导家庭文明，注重家风家教家训，树立孝老爱亲、夫妻和睦、勤俭持家的良好风尚；（四）倡导邻里和谐，互帮互助；（五）倡导慈善公益，鼓励扶贫、济困、扶老、救孤、助残、赈灾、助学、医疗救助等慈善公益活动；（六）倡导志愿服务，鼓励和支持志愿服务活动；（七）倡导和鼓励个人无偿献血、自愿捐献人体组织和器官；（八）倡导低碳生活，绿色出行，节约水、电、气等公共资源；（九）倡导垃圾分类，自觉养成分类投放习惯；（十）倡导其他有益于社会文明进步的行为。
连续编号分项核对·列举事项的分项归属
-/
def check_57b87593fd10_9 : Rule :=
  ⟨"倡导下列文明行为：", .candidate, ["倡导崇德向善，向英雄人物、道德模范、行业楷模学习，传承中华优秀传统文化、弘扬时代精神", "倡导移风易俗，破除陈规陋习，树立文明新风，文明节俭操办婚丧喜庆事宜", "倡导家庭文明，注重家风家教家训，树立孝老爱亲、夫妻和睦、勤俭持家的良好风尚", "倡导邻里和谐，互帮互助", "倡导慈善公益，鼓励扶贫、济困、扶老、救孤、助残、赈灾、助学、医疗救助等慈善公益活动", "倡导志愿服务，鼓励和支持志愿服务活动", "倡导和鼓励个人无偿献血、自愿捐献人体组织和器官", "倡导低碳生活，绿色出行，节约水、电、气等公共资源", "倡导垃圾分类，自觉养成分类投放习惯", "倡导其他有益于社会文明进步的行为"]⟩
theorem rule_57b87593fd10_9 (e : Evidence) :
    confirmed check_57b87593fd10_9 e = true ↔ e.sameCase = true ∧ e.common check_57b87593fd10_9.head = .yes ∧
      (∃ s ∈ check_57b87593fd10_9.items, matched check_57b87593fd10_9 e s = true) ∧
      (requiresAll check_57b87593fd10_9.mode = true → ∀ s ∈ check_57b87593fd10_9.items, accounted check_57b87593fd10_9 e s = true) :=
  confirmed_iff check_57b87593fd10_9 e
set_option maxRecDepth 4096 in
example : tests check_57b87593fd10_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文节选
第十条（节选）　公民应当遵守公共场所礼仪和管理规范，自觉遵守下列规定：（一）遵守公共礼仪，在公共场所衣着整洁得体、言行举止文明；（二）遵守公共秩序，等候公共服务、使用公共设施、乘坐公共交通工具和参加公共活动时，相互礼让、依次排队；（三）遵守场馆秩序，服从现场管理，文明观看电影、体育比赛、文艺演出等；（四）文明旅游，尊重当地习俗、文化传统和宗教信仰，爱护文物古迹、公共设施；（五）文明就医，尊重医务人员，维护正常医疗秩序；（六）文明使用网络，诚信友好交流，传播健康信息；（七）在校学生应当遵守学生守则和日常行为规范，和睦相处、尊敬师长。
连续编号分项核对·逐项要求的履行记录
-/
def check_57b87593fd10_10 : Rule :=
  ⟨"公民应当遵守公共场所礼仪和管理规范，自觉遵守下列规定：", .duty, ["遵守公共礼仪，在公共场所衣着整洁得体、言行举止文明", "遵守公共秩序，等候公共服务、使用公共设施、乘坐公共交通工具和参加公共活动时，相互礼让、依次排队", "遵守场馆秩序，服从现场管理，文明观看电影、体育比赛、文艺演出等", "文明旅游，尊重当地习俗、文化传统和宗教信仰，爱护文物古迹、公共设施", "文明就医，尊重医务人员，维护正常医疗秩序", "文明使用网络，诚信友好交流，传播健康信息", "在校学生应当遵守学生守则和日常行为规范，和睦相处、尊敬师长"]⟩
theorem rule_57b87593fd10_10 (e : Evidence) :
    confirmed check_57b87593fd10_10 e = true ↔ e.sameCase = true ∧ e.common check_57b87593fd10_10.head = .yes ∧
      (∃ s ∈ check_57b87593fd10_10.items, matched check_57b87593fd10_10 e s = true) ∧
      (requiresAll check_57b87593fd10_10.mode = true → ∀ s ∈ check_57b87593fd10_10.items, accounted check_57b87593fd10_10 e s = true) :=
  confirmed_iff check_57b87593fd10_10 e
set_option maxRecDepth 4096 in
example : tests check_57b87593fd10_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
