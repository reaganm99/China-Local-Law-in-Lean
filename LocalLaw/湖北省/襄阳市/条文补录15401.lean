import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《襄阳古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a39a0df5ad3
原文节选
第二十八条（节选）　市人民政府、襄城区人民政府采取以下措施，合理利用襄阳古城：（一）通过政策引导、资金扶持、简化手续等方式支持合理利用活动；（二）通过收购、产权置换等方式对古城内的历史建筑、传统民居进行保护利用；（三）通过公开招标等方式，选择符合保护利用要求的市场主体，对古城内具备开发利用条件的历史街巷、历史建筑和传统民居等进行合理的开发利用，发展文化旅游业及相关产业。
连续编号分项核对·列举事项的分项归属
-/
def check_afa446c5bbe6_28 : Rule :=
  ⟨"市人民政府、襄城区人民政府采取以下措施，合理利用襄阳古城：", .candidate, ["通过政策引导、资金扶持、简化手续等方式支持合理利用活动", "通过收购、产权置换等方式对古城内的历史建筑、传统民居进行保护利用", "通过公开招标等方式，选择符合保护利用要求的市场主体，对古城内具备开发利用条件的历史街巷、历史建筑和传统民居等进行合理的开发利用，发展文化旅游业及相关产业"]⟩
theorem rule_afa446c5bbe6_28 (e : Evidence) :
    confirmed check_afa446c5bbe6_28 e = true ↔ e.sameCase = true ∧ e.common check_afa446c5bbe6_28.head = .yes ∧
      (∃ s ∈ check_afa446c5bbe6_28.items, matched check_afa446c5bbe6_28 e s = true) ∧
      (requiresAll check_afa446c5bbe6_28.mode = true → ∀ s ∈ check_afa446c5bbe6_28.items, accounted check_afa446c5bbe6_28 e s = true) :=
  confirmed_iff check_afa446c5bbe6_28 e
set_option maxRecDepth 4096 in
example : tests check_afa446c5bbe6_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文节选
第二十条（节选）　设置建筑垃圾消纳场所应当符合以下条件，并向市城市管理部门进行备案：（一）符合土地利用、环境保护相关规定；（二）有符合消纳技术标准的机械设备和照明、降尘、排水、消防等设施；（三）有符合规定的围挡和经过硬化的出入口道路；（四）有与消纳规模相适应的堆放、作业场地；（五）有符合规定标准的离场车辆冲洗专用场地和冲洗保洁设施；（六）有符合市城市管理部门规定要求的电子信息装置；（七）法律、法规规定的其他条件。
连续编号分项核对·逐项要求的履行记录
-/
def check_98cb4917326c_20 : Rule :=
  ⟨"设置建筑垃圾消纳场所应当符合以下条件，并向市城市管理部门进行备案：", .duty, ["符合土地利用、环境保护相关规定", "有符合消纳技术标准的机械设备和照明、降尘、排水、消防等设施", "有符合规定的围挡和经过硬化的出入口道路", "有与消纳规模相适应的堆放、作业场地", "有符合规定标准的离场车辆冲洗专用场地和冲洗保洁设施", "有符合市城市管理部门规定要求的电子信息装置", "法律、法规规定的其他条件"]⟩
theorem rule_98cb4917326c_20 (e : Evidence) :
    confirmed check_98cb4917326c_20 e = true ↔ e.sameCase = true ∧ e.common check_98cb4917326c_20.head = .yes ∧
      (∃ s ∈ check_98cb4917326c_20.items, matched check_98cb4917326c_20 e s = true) ∧
      (requiresAll check_98cb4917326c_20.mode = true → ∀ s ∈ check_98cb4917326c_20.items, accounted check_98cb4917326c_20 e s = true) :=
  confirmed_iff check_98cb4917326c_20 e
set_option maxRecDepth 4096 in
example : tests check_98cb4917326c_20 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文节选
第九条（节选）　公民应当自觉维护公共秩序，遵守下列规定：（一）在公共场所和公共交通工具衣着得体，不袒胸赤膊，言行举止文明，不大声喧哗，控制手机等电子设备外放音量；（二）等候服务时依次排队，不随意插队；（三）参加、观看文艺演出、体育赛事等大型文体活动，应当遵守活动现场秩序，维护活动场所环境卫生；（四）文明休闲，在公共场所开展文体休闲活动，不影响他人正常工作和生活；（五）文明就医，自觉维护医疗场所秩序，不在医疗场所滋事；（六）文明旅游，遵守旅游管理规范，尊重当地风俗习惯，不损害文物古迹、风景名胜、旅游设施等旅游资源；（七）文明经营，不违反规定摆摊设点、占道经营、出店经营，不在商业经营活动中使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传；（八）法律、法规的其他规定。
连续编号分项核对·逐项要求的履行记录
-/
def check_67eb48eeb82e_9 : Rule :=
  ⟨"公民应当自觉维护公共秩序，遵守下列规定：", .duty, ["在公共场所和公共交通工具衣着得体，不袒胸赤膊，言行举止文明，不大声喧哗，控制手机等电子设备外放音量", "等候服务时依次排队，不随意插队", "参加、观看文艺演出、体育赛事等大型文体活动，应当遵守活动现场秩序，维护活动场所环境卫生", "文明休闲，在公共场所开展文体休闲活动，不影响他人正常工作和生活", "文明就医，自觉维护医疗场所秩序，不在医疗场所滋事", "文明旅游，遵守旅游管理规范，尊重当地风俗习惯，不损害文物古迹、风景名胜、旅游设施等旅游资源", "文明经营，不违反规定摆摊设点、占道经营、出店经营，不在商业经营活动中使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传", "法律、法规的其他规定"]⟩
theorem rule_67eb48eeb82e_9 (e : Evidence) :
    confirmed check_67eb48eeb82e_9 e = true ↔ e.sameCase = true ∧ e.common check_67eb48eeb82e_9.head = .yes ∧
      (∃ s ∈ check_67eb48eeb82e_9.items, matched check_67eb48eeb82e_9 e s = true) ∧
      (requiresAll check_67eb48eeb82e_9.mode = true → ∀ s ∈ check_67eb48eeb82e_9.items, accounted check_67eb48eeb82e_9 e s = true) :=
  confirmed_iff check_67eb48eeb82e_9 e
set_option maxRecDepth 4096 in
example : tests check_67eb48eeb82e_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文节选
第七条（节选）　市人民政府环境保护主管部门对汉江流域水环境保护实施统一监督管理，履行以下职责：（一）组织编制汉江流域水环境保护规划和饮用水水源保护区划定方案；（二）依法拟定水环境功能区划和地方水污染物总量控制、削减方案及排放标准；（三）编制水污染突发事件应急预案，调查处理水污染事件；（四）定期开展水环境监测和评估，每月在市级公共媒体公布汉江流域水环境质量信息；（五）监管对饮用水水源的污染行为；（六）监管污水集中处理经营单位的尾水排放、工业企业以及医疗机构的废水处理和排放；（七）监管畜禽养殖、水产养殖污染水体的活动；（八）法律、法规规定的其他职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_2abe3c5e78cf_7 : Rule :=
  ⟨"市人民政府环境保护主管部门对汉江流域水环境保护实施统一监督管理，履行以下职责：", .role, ["组织编制汉江流域水环境保护规划和饮用水水源保护区划定方案", "依法拟定水环境功能区划和地方水污染物总量控制、削减方案及排放标准", "编制水污染突发事件应急预案，调查处理水污染事件", "定期开展水环境监测和评估，每月在市级公共媒体公布汉江流域水环境质量信息", "监管对饮用水水源的污染行为", "监管污水集中处理经营单位的尾水排放、工业企业以及医疗机构的废水处理和排放", "监管畜禽养殖、水产养殖污染水体的活动", "法律、法规规定的其他职责"]⟩
theorem rule_2abe3c5e78cf_7 (e : Evidence) :
    confirmed check_2abe3c5e78cf_7 e = true ↔ e.sameCase = true ∧ e.common check_2abe3c5e78cf_7.head = .yes ∧
      (∃ s ∈ check_2abe3c5e78cf_7.items, matched check_2abe3c5e78cf_7 e s = true) ∧
      (requiresAll check_2abe3c5e78cf_7.mode = true → ∀ s ∈ check_2abe3c5e78cf_7.items, accounted check_2abe3c5e78cf_7 e s = true) :=
  confirmed_iff check_2abe3c5e78cf_7 e
set_option maxRecDepth 4096 in
example : tests check_2abe3c5e78cf_7 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
