import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文节选
第三十七条（节选）　城镇排水设施运营维护单位应当履行下列维护管理责任：（一）建立健全安全生产管理制度，开展日常巡查、养护、维修等工作，保障设施正常、安全运行；增加对易涝区域城镇排水设施的清疏频次，在汛前和汛期加强对易涝区域城镇排水设施的巡查，及时排除隐患；（二）按照有关技术标准和规范对管网、泵站、井盖、污水处理等设施设置清晰、统一的标识；（三）发现污水冒溢、管道堵塞破裂、井盖破损丢失等安全隐患的，立即采取措施予以排除，造成严重影响的，及时向城镇排水主管部门报告；（四）制作并定期更新城镇排水设施运行图，对城镇排水管道进行周期性检测评估，发现安全隐患的，立即组织维修；（五）发现危及城镇排水设施行为或者违法接驳、违法排水的，应当予以劝阻并向城镇排水主管部门报告，协助城镇排水主管部门督促整改；（六）发生紧急情况或者突发事件后，立即启动应急预案，采取防护措施，组织抢修，排除隐患；（七）在暴雨预警信号发布时，落实相关部门的调度要求，开展内涝应急抢险工作；（八）依法应当履行的其他维护管理责任。
连续编号分项核对·逐项要求的履行记录
-/
def check_81ad4ce469b3_37 : Rule :=
  ⟨"城镇排水设施运营维护单位应当履行下列维护管理责任：", .duty, ["建立健全安全生产管理制度，开展日常巡查、养护、维修等工作，保障设施正常、安全运行；增加对易涝区域城镇排水设施的清疏频次，在汛前和汛期加强对易涝区域城镇排水设施的巡查，及时排除隐患", "按照有关技术标准和规范对管网、泵站、井盖、污水处理等设施设置清晰、统一的标识", "发现污水冒溢、管道堵塞破裂、井盖破损丢失等安全隐患的，立即采取措施予以排除，造成严重影响的，及时向城镇排水主管部门报告", "制作并定期更新城镇排水设施运行图，对城镇排水管道进行周期性检测评估，发现安全隐患的，立即组织维修", "发现危及城镇排水设施行为或者违法接驳、违法排水的，应当予以劝阻并向城镇排水主管部门报告，协助城镇排水主管部门督促整改", "发生紧急情况或者突发事件后，立即启动应急预案，采取防护措施，组织抢修，排除隐患", "在暴雨预警信号发布时，落实相关部门的调度要求，开展内涝应急抢险工作", "依法应当履行的其他维护管理责任"]⟩
theorem rule_81ad4ce469b3_37 (e : Evidence) :
    confirmed check_81ad4ce469b3_37 e = true ↔ e.sameCase = true ∧ e.common check_81ad4ce469b3_37.head = .yes ∧
      (∃ s ∈ check_81ad4ce469b3_37.items, matched check_81ad4ce469b3_37 e s = true) ∧
      (requiresAll check_81ad4ce469b3_37.mode = true → ∀ s ∈ check_81ad4ce469b3_37.items, accounted check_81ad4ce469b3_37 e s = true) :=
  confirmed_iff check_81ad4ce469b3_37 e
set_option maxRecDepth 4096 in
example : tests check_81ad4ce469b3_37 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第十一条（节选）　房屋安全责任人承担下列房屋安全责任：（一）按照房屋设计结构、功能和用途使用房屋；（二）采取检查、维修、养护以及防治白蚁等必要措施保障房屋安全，及时消除房屋安全隐患；（三）按照法律、法规等规定装饰装修房屋；（四）委托房屋安全鉴定；（五）按照法律、法规等规定治理危险房屋；（六）法律、法规等规定的其他房屋安全责任。
连续编号分项核对·列举事项的分项归属
-/
def check_706422380809_11 : Rule :=
  ⟨"房屋安全责任人承担下列房屋安全责任：", .candidate, ["按照房屋设计结构、功能和用途使用房屋", "采取检查、维修、养护以及防治白蚁等必要措施保障房屋安全，及时消除房屋安全隐患", "按照法律、法规等规定装饰装修房屋", "委托房屋安全鉴定", "按照法律、法规等规定治理危险房屋", "法律、法规等规定的其他房屋安全责任"]⟩
theorem rule_706422380809_11 (e : Evidence) :
    confirmed check_706422380809_11 e = true ↔ e.sameCase = true ∧ e.common check_706422380809_11.head = .yes ∧
      (∃ s ∈ check_706422380809_11.items, matched check_706422380809_11 e s = true) ∧
      (requiresAll check_706422380809_11.mode = true → ∀ s ∈ check_706422380809_11.items, accounted check_706422380809_11 e s = true) :=
  confirmed_iff check_706422380809_11 e
set_option maxRecDepth 4096 in
example : tests check_706422380809_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第五十二条（节选）　本条例中下列用语的含义：（一）建筑幕墙，是指采用金属型材、金属连接材、粘结材料、特种玻璃、金属板材以及天然石板材等材料构成的玻璃幕墙、金属板幕墙、石材幕墙以及组合幕墙；（二）危险房屋，是指结构已严重损坏或承重构件已属危险构件，随时有可能丧失结构稳定和承载能力，不能保证居住和使用安全的房屋。
连续编号分项核对·列举事项的分项归属
-/
def check_706422380809_52 : Rule :=
  ⟨"本条例中下列用语的含义：", .candidate, ["建筑幕墙，是指采用金属型材、金属连接材、粘结材料、特种玻璃、金属板材以及天然石板材等材料构成的玻璃幕墙、金属板幕墙、石材幕墙以及组合幕墙", "危险房屋，是指结构已严重损坏或承重构件已属危险构件，随时有可能丧失结构稳定和承载能力，不能保证居住和使用安全的房屋"]⟩
theorem rule_706422380809_52 (e : Evidence) :
    confirmed check_706422380809_52 e = true ↔ e.sameCase = true ∧ e.common check_706422380809_52.head = .yes ∧
      (∃ s ∈ check_706422380809_52.items, matched check_706422380809_52 e s = true) ∧
      (requiresAll check_706422380809_52.mode = true → ∀ s ∈ check_706422380809_52.items, accounted check_706422380809_52 e s = true) :=
  confirmed_iff check_706422380809_52 e
set_option maxRecDepth 4096 in
example : tests check_706422380809_52 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
