import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《株洲市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118
原文节选
第二十七条（节选）　对非物质工业遗产采取以下保护措施：（一）采用文字、绘图、拍照、录音、录像等方式进行真实完整地记录；（二）征集、收购相关资料、实物，保存、保护相关建（构）筑物、场所等；（三）其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_3914d4ff0e53_27 : Rule :=
  ⟨"对非物质工业遗产采取以下保护措施：", .candidate, ["采用文字、绘图、拍照、录音、录像等方式进行真实完整地记录", "征集、收购相关资料、实物，保存、保护相关建（构）筑物、场所等", "其他措施"]⟩
theorem rule_3914d4ff0e53_27 (e : Evidence) :
    confirmed check_3914d4ff0e53_27 e = true ↔ e.sameCase = true ∧ e.common check_3914d4ff0e53_27.head = .yes ∧
      (∃ s ∈ check_3914d4ff0e53_27.items, matched check_3914d4ff0e53_27 e s = true) ∧
      (requiresAll check_3914d4ff0e53_27.mode = true → ∀ s ∈ check_3914d4ff0e53_27.items, accounted check_3914d4ff0e53_27 e s = true) :=
  confirmed_iff check_3914d4ff0e53_27 e
set_option maxRecDepth 4096 in
example : tests check_3914d4ff0e53_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《株洲市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f92734d1678
原文节选
第九条（节选）　建设项目应当因地制宜采取下列措施，实现海绵城市建设目标要求：（一）公共建筑、商业楼宇、住宅小区、工业厂区等建筑区域应当采取透水铺装、雨水调蓄与收集利用等措施，提高雨水积存和滞蓄能力；（二）人行道路、广场、停车场、运动场等地面公共服务设施建设，应当减少硬质铺装面积，采用生物滞留、雨水调蓄、透水铺装、生态树池等设施，改变雨水快排、直排方式，增强雨水消纳功能；（三）公园与绿地应当采取建设雨水花园、下沉式绿地、人工湿地、植草沟、雨水塘等措施，消纳自身雨水，并为周边区域雨水提供滞蓄空间；（四）城市排水防涝设施应当与河流防洪排涝工程有效衔接，科学布局排水系统、雨水调蓄空间，提高内涝防治水平；（五）城市河湖、湿地、坑塘、沟渠等水体应当合理连通，增强水体流动性和自我恢复功能，提高雨水径流的调蓄调配能力；（六）其他符合海绵城市建设技术规范的措施。
连续编号分项核对·逐项要求的履行记录
-/
def check_7d8ce92a3769_9 : Rule :=
  ⟨"建设项目应当因地制宜采取下列措施，实现海绵城市建设目标要求：", .duty, ["公共建筑、商业楼宇、住宅小区、工业厂区等建筑区域应当采取透水铺装、雨水调蓄与收集利用等措施，提高雨水积存和滞蓄能力", "人行道路、广场、停车场、运动场等地面公共服务设施建设，应当减少硬质铺装面积，采用生物滞留、雨水调蓄、透水铺装、生态树池等设施，改变雨水快排、直排方式，增强雨水消纳功能", "公园与绿地应当采取建设雨水花园、下沉式绿地、人工湿地、植草沟、雨水塘等措施，消纳自身雨水，并为周边区域雨水提供滞蓄空间", "城市排水防涝设施应当与河流防洪排涝工程有效衔接，科学布局排水系统、雨水调蓄空间，提高内涝防治水平", "城市河湖、湿地、坑塘、沟渠等水体应当合理连通，增强水体流动性和自我恢复功能，提高雨水径流的调蓄调配能力", "其他符合海绵城市建设技术规范的措施"]⟩
theorem rule_7d8ce92a3769_9 (e : Evidence) :
    confirmed check_7d8ce92a3769_9 e = true ↔ e.sameCase = true ∧ e.common check_7d8ce92a3769_9.head = .yes ∧
      (∃ s ∈ check_7d8ce92a3769_9.items, matched check_7d8ce92a3769_9 e s = true) ∧
      (requiresAll check_7d8ce92a3769_9.mode = true → ∀ s ∈ check_7d8ce92a3769_9.items, accounted check_7d8ce92a3769_9 e s = true) :=
  confirmed_iff check_7d8ce92a3769_9 e
set_option maxRecDepth 4096 in
example : tests check_7d8ce92a3769_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《株洲市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18aa8127a0c17
原文节选
第二十一条（节选）　市、县（市、区）人民政府可以通过资金奖补等方式对下列行为或者对象予以鼓励：（一）建设、改造畜禽养殖污染防治设施并达到排放标准的；（二）利用畜禽养殖废弃物进行有机肥生产、制取沼气、制造动物蛋白饲料的；（三）从事畜禽养殖污染防治社会化服务的第三方；（四）在污染严重区域实行综合治理，自愿削减污染物排放量的；（五）从事畜禽养殖污染防治新技术和新工艺研发、示范、推广的。
连续编号分项核对·列举事项的分项归属
-/
def check_824367abfa9d_21 : Rule :=
  ⟨"市、县（市、区）人民政府可以通过资金奖补等方式对下列行为或者对象予以鼓励：", .candidate, ["建设、改造畜禽养殖污染防治设施并达到排放标准的", "利用畜禽养殖废弃物进行有机肥生产、制取沼气、制造动物蛋白饲料的", "从事畜禽养殖污染防治社会化服务的第三方", "在污染严重区域实行综合治理，自愿削减污染物排放量的", "从事畜禽养殖污染防治新技术和新工艺研发、示范、推广的"]⟩
theorem rule_824367abfa9d_21 (e : Evidence) :
    confirmed check_824367abfa9d_21 e = true ↔ e.sameCase = true ∧ e.common check_824367abfa9d_21.head = .yes ∧
      (∃ s ∈ check_824367abfa9d_21.items, matched check_824367abfa9d_21 e s = true) ∧
      (requiresAll check_824367abfa9d_21.mode = true → ∀ s ∈ check_824367abfa9d_21.items, accounted check_824367abfa9d_21 e s = true) :=
  confirmed_iff check_824367abfa9d_21 e
set_option maxRecDepth 4096 in
example : tests check_824367abfa9d_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
