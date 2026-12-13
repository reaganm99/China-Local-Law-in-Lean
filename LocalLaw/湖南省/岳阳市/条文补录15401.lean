import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《岳阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
原文节选
第十八条（节选）　房屋建筑及其附属设施建设工程施工除符合本条例第十七条规定外，还应当符合下列扬尘污染防治要求：（一）土石方作业阶段应当采取覆盖、喷淋洒水等防尘措施，达到作业区扬尘不扩散到界外，施工现场非作业区目测无扬尘的要求；（二）建筑施工脚手架外侧应当设置符合标准的密目防尘网或者防尘布，拆除时应当采取喷淋洒水等防尘措施；（三）对楼层、高处平台等进行建筑垃圾清理时，应当采取喷淋洒水等防尘措施；楼层内清扫出的建筑垃圾，应当密封清运，禁止高空抛掷、扬撒。
连续编号分项核对·逐项要求的履行记录
-/
def check_0aa6eda68f80_18 : Rule :=
  ⟨"房屋建筑及其附属设施建设工程施工除符合本条例第十七条规定外，还应当符合下列扬尘污染防治要求：", .duty, ["土石方作业阶段应当采取覆盖、喷淋洒水等防尘措施，达到作业区扬尘不扩散到界外，施工现场非作业区目测无扬尘的要求", "建筑施工脚手架外侧应当设置符合标准的密目防尘网或者防尘布，拆除时应当采取喷淋洒水等防尘措施", "对楼层、高处平台等进行建筑垃圾清理时，应当采取喷淋洒水等防尘措施；楼层内清扫出的建筑垃圾，应当密封清运，禁止高空抛掷、扬撒"]⟩
theorem rule_0aa6eda68f80_18 (e : Evidence) :
    confirmed check_0aa6eda68f80_18 e = true ↔ e.sameCase = true ∧ e.common check_0aa6eda68f80_18.head = .yes ∧
      (∃ s ∈ check_0aa6eda68f80_18.items, matched check_0aa6eda68f80_18 e s = true) ∧
      (requiresAll check_0aa6eda68f80_18.mode = true → ∀ s ∈ check_0aa6eda68f80_18.items, accounted check_0aa6eda68f80_18 e s = true) :=
  confirmed_iff check_0aa6eda68f80_18 e
set_option maxRecDepth 4096 in
example : tests check_0aa6eda68f80_18 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《岳阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
原文节选
第二十七条（节选）　其责任主体按照下列规定确定：（一）单位范围内的，由所在单位负责；（二）居住区内的，实行物业管理的由物业服务企业负责；没有物业服务企业的，由其管理单位负责；没有管理单位的，由所在地乡镇人民政府、街道办事处负责；（三）市政道路以及河道沿线、公共用地范围内的，由管理单位负责；（四）储备土地由土地储备管理机构负责；（五）空闲土地由土地使用权人负责；（六）其他区域由所在地乡镇人民政府、街道办事处负责。
连续编号分项核对·列举事项的分项归属
-/
def check_0aa6eda68f80_27 : Rule :=
  ⟨"其责任主体按照下列规定确定：", .candidate, ["单位范围内的，由所在单位负责", "居住区内的，实行物业管理的由物业服务企业负责；没有物业服务企业的，由其管理单位负责；没有管理单位的，由所在地乡镇人民政府、街道办事处负责", "市政道路以及河道沿线、公共用地范围内的，由管理单位负责", "储备土地由土地储备管理机构负责", "空闲土地由土地使用权人负责", "其他区域由所在地乡镇人民政府、街道办事处负责"]⟩
theorem rule_0aa6eda68f80_27 (e : Evidence) :
    confirmed check_0aa6eda68f80_27 e = true ↔ e.sameCase = true ∧ e.common check_0aa6eda68f80_27.head = .yes ∧
      (∃ s ∈ check_0aa6eda68f80_27.items, matched check_0aa6eda68f80_27 e s = true) ∧
      (requiresAll check_0aa6eda68f80_27.mode = true → ∀ s ∈ check_0aa6eda68f80_27.items, accounted check_0aa6eda68f80_27 e s = true) :=
  confirmed_iff check_0aa6eda68f80_27 e
set_option maxRecDepth 4096 in
example : tests check_0aa6eda68f80_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《岳阳市政府投资建设领域反铺张浪费规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa56f183931
原文节选
第十一条（节选）　市、县（市、区）人民政府和负有政府投资建设项目监督管理职责的单位及其工作人员，违反本规定，有下列行为之一的可以对直接负责的主管人员和其他直接责任人员给予记大过、降级或者撤职处分：(一)审批没有列入年度投资计划项目的；(二)未按规定进行概算调整，造成较大浪费的；(三)擅自实施工程变更，造成较大浪费的；(四)其他玩忽职守、滥用职权、徇私舞弊等行为造成重大损失的。
连续编号分项核对·择一事由的触发
-/
def check_6c7936260416_11 : Rule :=
  ⟨"市、县（市、区）人民政府和负有政府投资建设项目监督管理职责的单位及其工作人员，违反本规定，有下列行为之一的可以对直接负责的主管人员和其他直接责任人员给予记大过、降级或者撤职处分：", .reason, ["审批没有列入年度投资计划项目的", "未按规定进行概算调整，造成较大浪费的", "擅自实施工程变更，造成较大浪费的", "其他玩忽职守、滥用职权、徇私舞弊等行为造成重大损失的"]⟩
theorem rule_6c7936260416_11 (e : Evidence) :
    confirmed check_6c7936260416_11 e = true ↔ e.sameCase = true ∧ e.common check_6c7936260416_11.head = .yes ∧
      (∃ s ∈ check_6c7936260416_11.items, matched check_6c7936260416_11 e s = true) ∧
      (requiresAll check_6c7936260416_11.mode = true → ∀ s ∈ check_6c7936260416_11.items, accounted check_6c7936260416_11 e s = true) :=
  confirmed_iff check_6c7936260416_11 e
set_option maxRecDepth 4096 in
example : tests check_6c7936260416_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文节选
第十七条（节选）　弘扬文明乡风，遵守下列文明行为规范：（一）保持房前屋后、庭院内部干净整洁，有效管控生活污水，就地分类生活垃圾并及时清理，消除旱厕，使用卫生厕所；（二）依法科学处置农用薄膜、农药容器、农作物秸秆等农业废弃物，防止农业面源污染；（三）不占用道路打谷晒粮、摆摊设点、堆放生产生活物品和操办婚丧及其他事宜；（四）开展健康有益的文化娱乐活动，传承、弘扬优秀传统文化，不参与赌博、封建迷信、低俗娱乐活动；（五）爱护村容村貌，保护古建筑、古树木，不私搭乱建；（六）其他维护文明乡风的行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_b11a3c6d4e53_17 : Rule :=
  ⟨"弘扬文明乡风，遵守下列文明行为规范：", .candidate, ["保持房前屋后、庭院内部干净整洁，有效管控生活污水，就地分类生活垃圾并及时清理，消除旱厕，使用卫生厕所", "依法科学处置农用薄膜、农药容器、农作物秸秆等农业废弃物，防止农业面源污染", "不占用道路打谷晒粮、摆摊设点、堆放生产生活物品和操办婚丧及其他事宜", "开展健康有益的文化娱乐活动，传承、弘扬优秀传统文化，不参与赌博、封建迷信、低俗娱乐活动", "爱护村容村貌，保护古建筑、古树木，不私搭乱建", "其他维护文明乡风的行为规范"]⟩
theorem rule_b11a3c6d4e53_17 (e : Evidence) :
    confirmed check_b11a3c6d4e53_17 e = true ↔ e.sameCase = true ∧ e.common check_b11a3c6d4e53_17.head = .yes ∧
      (∃ s ∈ check_b11a3c6d4e53_17.items, matched check_b11a3c6d4e53_17 e s = true) ∧
      (requiresAll check_b11a3c6d4e53_17.mode = true → ∀ s ∈ check_b11a3c6d4e53_17.items, accounted check_b11a3c6d4e53_17 e s = true) :=
  confirmed_iff check_b11a3c6d4e53_17 e
set_option maxRecDepth 4096 in
example : tests check_b11a3c6d4e53_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文节选
第二十五条（节选）　市、县（市、区）人民政府有关部门和单位应当按照下列规定加强文明行为促进工作：（一）各有关部门和单位应当健全并落实普法责任制，加强文明行为宣传教育，推进法治教育和道德教育相结合，促进法治和德治相辅相成；（二）文化、广播电视等部门应当加强公共文化服务，规划、引导与文明行为促进工作相关的公共文化产品创作、推广、宣传，依法查处文化市场生产经营违法行为，规范文化市场秩序；（三）教育部门和学校应当将法治宣传教育和文明行为培养纳入教育教学，制定文明行为守则，加强师德师风建设，开展文明行为教育和实践活动，防止校园欺凌，建设安全校园，提升师生文明素养。
连续编号分项核对·列举事项的分项归属
-/
def check_b11a3c6d4e53_25 : Rule :=
  ⟨"市、县（市、区）人民政府有关部门和单位应当按照下列规定加强文明行为促进工作：", .candidate, ["各有关部门和单位应当健全并落实普法责任制，加强文明行为宣传教育，推进法治教育和道德教育相结合，促进法治和德治相辅相成", "文化、广播电视等部门应当加强公共文化服务，规划、引导与文明行为促进工作相关的公共文化产品创作、推广、宣传，依法查处文化市场生产经营违法行为，规范文化市场秩序", "教育部门和学校应当将法治宣传教育和文明行为培养纳入教育教学，制定文明行为守则，加强师德师风建设，开展文明行为教育和实践活动，防止校园欺凌，建设安全校园，提升师生文明素养"]⟩
theorem rule_b11a3c6d4e53_25 (e : Evidence) :
    confirmed check_b11a3c6d4e53_25 e = true ↔ e.sameCase = true ∧ e.common check_b11a3c6d4e53_25.head = .yes ∧
      (∃ s ∈ check_b11a3c6d4e53_25.items, matched check_b11a3c6d4e53_25 e s = true) ∧
      (requiresAll check_b11a3c6d4e53_25.mode = true → ∀ s ∈ check_b11a3c6d4e53_25.items, accounted check_b11a3c6d4e53_25 e s = true) :=
  confirmed_iff check_b11a3c6d4e53_25 e
set_option maxRecDepth 4096 in
example : tests check_b11a3c6d4e53_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
