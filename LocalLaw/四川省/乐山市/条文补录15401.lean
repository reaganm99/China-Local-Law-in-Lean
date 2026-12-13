import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《乐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13eb1db2e3eab
原文节选
第十七条（节选）　在校园文明方面，遵守下列行为规范：（一）积极践行社会主义核心价值观，弘扬中华优秀传统文化，培养良好的校风、教风、学风；（二）培养良好的师德师风，关爱学生，不歧视、侮辱、体罚学生；（三）尊师重教，互爱互助，杜绝校园欺凌；（四）培育积极健康心态，避免过激行为；（五）遵守学校教学秩序，维护学校校园安宁，注重礼仪行为规范，不滋事惹事；（六）不在校园周边设置营业性娱乐场所、酒吧、互联网上网服务营业场所等不适宜未成年人活动的场所和烟、酒、彩票销售网点；（七）维护校园周边治安和交通秩序，预防和制止侵害未成年人的违法犯罪行为；（八）其他维护校园文明的行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_c7e8ba34d264_17 : Rule :=
  ⟨"在校园文明方面，遵守下列行为规范：", .candidate, ["积极践行社会主义核心价值观，弘扬中华优秀传统文化，培养良好的校风、教风、学风", "培养良好的师德师风，关爱学生，不歧视、侮辱、体罚学生", "尊师重教，互爱互助，杜绝校园欺凌", "培育积极健康心态，避免过激行为", "遵守学校教学秩序，维护学校校园安宁，注重礼仪行为规范，不滋事惹事", "不在校园周边设置营业性娱乐场所、酒吧、互联网上网服务营业场所等不适宜未成年人活动的场所和烟、酒、彩票销售网点", "维护校园周边治安和交通秩序，预防和制止侵害未成年人的违法犯罪行为", "其他维护校园文明的行为规范"]⟩
theorem rule_c7e8ba34d264_17 (e : Evidence) :
    confirmed check_c7e8ba34d264_17 e = true ↔ e.sameCase = true ∧ e.common check_c7e8ba34d264_17.head = .yes ∧
      (∃ s ∈ check_c7e8ba34d264_17.items, matched check_c7e8ba34d264_17 e s = true) ∧
      (requiresAll check_c7e8ba34d264_17.mode = true → ∀ s ∈ check_c7e8ba34d264_17.items, accounted check_c7e8ba34d264_17 e s = true) :=
  confirmed_iff check_c7e8ba34d264_17 e
set_option maxRecDepth 4096 in
example : tests check_c7e8ba34d264_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《乐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13eb1db2e3eab
原文节选
第二十条（节选）　在乡村文明方面，遵守下列行为规范：（一）传承弘扬乡村优秀传统文化，倡导勤劳致富、孝老爱亲、邻里和睦、勤俭节约的文明乡风；（二）养成好习惯，保持房前屋后、村庄、沟渠、塘堰卫生整洁，有序堆放土石、农具、柴草等；（三）讲究家庭和个人卫生，推进改厨、改灶、改水、改厕，规范处理生活垃圾、动物尸体和粪便；（四）其他维护乡村文明的行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_c7e8ba34d264_20 : Rule :=
  ⟨"在乡村文明方面，遵守下列行为规范：", .candidate, ["传承弘扬乡村优秀传统文化，倡导勤劳致富、孝老爱亲、邻里和睦、勤俭节约的文明乡风", "养成好习惯，保持房前屋后、村庄、沟渠、塘堰卫生整洁，有序堆放土石、农具、柴草等", "讲究家庭和个人卫生，推进改厨、改灶、改水、改厕，规范处理生活垃圾、动物尸体和粪便", "其他维护乡村文明的行为规范"]⟩
theorem rule_c7e8ba34d264_20 (e : Evidence) :
    confirmed check_c7e8ba34d264_20 e = true ↔ e.sameCase = true ∧ e.common check_c7e8ba34d264_20.head = .yes ∧
      (∃ s ∈ check_c7e8ba34d264_20.items, matched check_c7e8ba34d264_20 e s = true) ∧
      (requiresAll check_c7e8ba34d264_20.mode = true → ∀ s ∈ check_c7e8ba34d264_20.items, accounted check_c7e8ba34d264_20 e s = true) :=
  confirmed_iff check_c7e8ba34d264_20 e
set_option maxRecDepth 4096 in
example : tests check_c7e8ba34d264_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《乐山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c007dbaf0212
原文节选
第十一条（节选）　建设项目应当按照下列要求建设海绵城市设施：（一）建筑与小区建设应当因地制宜采取屋顶绿化、雨水调蓄与收集利用等措施，提高积存、滞蓄和利用雨水能力；（二）道路与广场建设应当增强绿化对雨水的消纳功能，减少硬质铺装面积，在非机动车道、人行道、露天停车场、广场等采用透水铺装，实现对雨水的收集、净化和利用；（三）公园与绿地建设应当统筹考虑周边雨水消纳，因地制宜采用雨水花园、下沉式绿地、人工湿地、植被缓冲带等低影响开发措施，增强公园、绿地的城市海绵体功能；（四）城市排水防涝设施建设应当与河流防洪排涝工程有效衔接，改造和消除城市易涝点；实施雨污分流，控制初期雨水污染，排入自然水体的雨水应当经过岸线净化，沿岸截流干管建设和改造应当控制渗漏和污水溢流；（五）城市湿地、河湖等水体整治应当注重水体自然形态的保护和恢复，有序开展水系连通和生态修复，因势利导改造渠化河道，重塑自然河湖岸线，恢复河流的自我净化、自我修复功能，提高雨洪径流的调蓄调配能力；（六）其他建设海绵城市设施的要求。
连续编号分项核对·列举事项的分项归属
-/
def check_0388459e1c40_11 : Rule :=
  ⟨"建设项目应当按照下列要求建设海绵城市设施：", .candidate, ["建筑与小区建设应当因地制宜采取屋顶绿化、雨水调蓄与收集利用等措施，提高积存、滞蓄和利用雨水能力", "道路与广场建设应当增强绿化对雨水的消纳功能，减少硬质铺装面积，在非机动车道、人行道、露天停车场、广场等采用透水铺装，实现对雨水的收集、净化和利用", "公园与绿地建设应当统筹考虑周边雨水消纳，因地制宜采用雨水花园、下沉式绿地、人工湿地、植被缓冲带等低影响开发措施，增强公园、绿地的城市海绵体功能", "城市排水防涝设施建设应当与河流防洪排涝工程有效衔接，改造和消除城市易涝点；实施雨污分流，控制初期雨水污染，排入自然水体的雨水应当经过岸线净化，沿岸截流干管建设和改造应当控制渗漏和污水溢流", "城市湿地、河湖等水体整治应当注重水体自然形态的保护和恢复，有序开展水系连通和生态修复，因势利导改造渠化河道，重塑自然河湖岸线，恢复河流的自我净化、自我修复功能，提高雨洪径流的调蓄调配能力", "其他建设海绵城市设施的要求"]⟩
theorem rule_0388459e1c40_11 (e : Evidence) :
    confirmed check_0388459e1c40_11 e = true ↔ e.sameCase = true ∧ e.common check_0388459e1c40_11.head = .yes ∧
      (∃ s ∈ check_0388459e1c40_11.items, matched check_0388459e1c40_11 e s = true) ∧
      (requiresAll check_0388459e1c40_11.mode = true → ∀ s ∈ check_0388459e1c40_11.items, accounted check_0388459e1c40_11 e s = true) :=
  confirmed_iff check_0388459e1c40_11 e
set_option maxRecDepth 4096 in
example : tests check_0388459e1c40_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
