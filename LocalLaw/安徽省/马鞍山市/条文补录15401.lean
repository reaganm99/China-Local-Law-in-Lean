import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《马鞍山市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd823883652cd
原文节选
第十一条（节选）　市、县（区）人民政府应当推进乡村旅游与文化、农业、科技、教育、体育、健康等领域深度融合，科学、合理利用地方资源，培育新产业、新业态，发展下列乡村旅游项目：（一）鼓励利用自然生态、历史文化、民俗风貌、特色物产、传统村落等资源，培育乡村旅游重点村镇，打造具有运动、休闲、娱乐、研学、住宿、餐饮等复合功能的乡村旅游集聚区；（二）依法利用农村集体经营性建设用地、闲置宅基地、闲置住宅，通过自主经营、合作经营、委托经营、出租入股等方式，推动乡村民宿产业发展；（三）推动乡村传统文化、节庆民俗与现代旅游融合，通过丰收节、美食节、旅游节等形式，开发农业观光、实景演出、创意市集等文旅体验项目；（四）弘扬地方饮食文化，传承地方传统美食技艺，发展农家乐、名优土特产品等经营项目，培育具有地方特色的乡村旅游美食品牌；（五）鼓励利用地方历史文化、非物质文化遗产、传统手工技艺、特色物产等资源，开发具有地方特色的乡村旅游文化产品和服务；（六）支持学校、研学机构与乡村旅游经营者合作，保护利用长江文化、凌家滩文化、诗歌文化、工业文化等资源，培育具有地方特色的研学旅游项目；（七）鼓励利用温泉地热、中医药材、森林生态等资源培育乡村健康旅游品牌，开发旅游营地、休闲运动康养项目，推动毗邻地区文旅合作，建设长三角生态文化康养地；（八）国家和省支持培育开发的其他乡村旅游项目。
连续编号分项核对·列举事项的分项归属
-/
def check_d7957285c5c0_11 : Rule :=
  ⟨"市、县（区）人民政府应当推进乡村旅游与文化、农业、科技、教育、体育、健康等领域深度融合，科学、合理利用地方资源，培育新产业、新业态，发展下列乡村旅游项目：", .candidate, ["鼓励利用自然生态、历史文化、民俗风貌、特色物产、传统村落等资源，培育乡村旅游重点村镇，打造具有运动、休闲、娱乐、研学、住宿、餐饮等复合功能的乡村旅游集聚区", "依法利用农村集体经营性建设用地、闲置宅基地、闲置住宅，通过自主经营、合作经营、委托经营、出租入股等方式，推动乡村民宿产业发展", "推动乡村传统文化、节庆民俗与现代旅游融合，通过丰收节、美食节、旅游节等形式，开发农业观光、实景演出、创意市集等文旅体验项目", "弘扬地方饮食文化，传承地方传统美食技艺，发展农家乐、名优土特产品等经营项目，培育具有地方特色的乡村旅游美食品牌", "鼓励利用地方历史文化、非物质文化遗产、传统手工技艺、特色物产等资源，开发具有地方特色的乡村旅游文化产品和服务", "支持学校、研学机构与乡村旅游经营者合作，保护利用长江文化、凌家滩文化、诗歌文化、工业文化等资源，培育具有地方特色的研学旅游项目", "鼓励利用温泉地热、中医药材、森林生态等资源培育乡村健康旅游品牌，开发旅游营地、休闲运动康养项目，推动毗邻地区文旅合作，建设长三角生态文化康养地", "国家和省支持培育开发的其他乡村旅游项目"]⟩
theorem rule_d7957285c5c0_11 (e : Evidence) :
    confirmed check_d7957285c5c0_11 e = true ↔ e.sameCase = true ∧ e.common check_d7957285c5c0_11.head = .yes ∧
      (∃ s ∈ check_d7957285c5c0_11.items, matched check_d7957285c5c0_11 e s = true) ∧
      (requiresAll check_d7957285c5c0_11.mode = true → ∀ s ∈ check_d7957285c5c0_11.items, accounted check_d7957285c5c0_11 e s = true) :=
  confirmed_iff check_d7957285c5c0_11 e
set_option maxRecDepth 4096 in
example : tests check_d7957285c5c0_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《马鞍山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fb4bb4b31f6
原文节选
第二十一条（节选）　犬只留检所应当收留下列犬只：（一）走失犬只；（二）无主犬只；（三）养犬人送交的犬只；（四）没收的犬只。
连续编号分项核对·列举事项的分项归属
-/
def check_816d71ce1a18_21 : Rule :=
  ⟨"犬只留检所应当收留下列犬只：", .candidate, ["走失犬只", "无主犬只", "养犬人送交的犬只", "没收的犬只"]⟩
theorem rule_816d71ce1a18_21 (e : Evidence) :
    confirmed check_816d71ce1a18_21 e = true ↔ e.sameCase = true ∧ e.common check_816d71ce1a18_21.head = .yes ∧
      (∃ s ∈ check_816d71ce1a18_21.items, matched check_816d71ce1a18_21 e s = true) ∧
      (requiresAll check_816d71ce1a18_21.mode = true → ∀ s ∈ check_816d71ce1a18_21.items, accounted check_816d71ce1a18_21 e s = true) :=
  confirmed_iff check_816d71ce1a18_21 e
set_option maxRecDepth 4096 in
example : tests check_816d71ce1a18_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第三十七条（节选）　卫生健康部门应当支持各类医疗机构为老年人提供下列服务：（一）建立老年人健康档案，提供相关健康服务；（二）建立和完善家庭医生签约制度；（三）为符合家庭病床建床标准的老年人提供家庭病床巡诊、上门护理等延伸性医疗服务和康复保健服务。
连续编号分项核对·列举事项的分项归属
-/
def check_9fdd23174186_37 : Rule :=
  ⟨"卫生健康部门应当支持各类医疗机构为老年人提供下列服务：", .candidate, ["建立老年人健康档案，提供相关健康服务", "建立和完善家庭医生签约制度", "为符合家庭病床建床标准的老年人提供家庭病床巡诊、上门护理等延伸性医疗服务和康复保健服务"]⟩
theorem rule_9fdd23174186_37 (e : Evidence) :
    confirmed check_9fdd23174186_37 e = true ↔ e.sameCase = true ∧ e.common check_9fdd23174186_37.head = .yes ∧
      (∃ s ∈ check_9fdd23174186_37.items, matched check_9fdd23174186_37 e s = true) ∧
      (requiresAll check_9fdd23174186_37.mode = true → ∀ s ∈ check_9fdd23174186_37.items, accounted check_9fdd23174186_37 e s = true) :=
  confirmed_iff check_9fdd23174186_37 e
set_option maxRecDepth 4096 in
example : tests check_9fdd23174186_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《马鞍山市采石风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a66e9b5c6063d
原文节选
第十九条（节选）　在风景名胜区进行下列活动，应当经风景区管委会审核后，依照有关法律、法规的规定办理审批手续：（一）设置、张贴商业广告；（二）举办体育赛事、大型游乐等活动；（三）核心景区内使用无人机；（四）拍摄影视作品；（五）拓印碑刻、石刻；（六）砍伐、移植林木；（七）引进外来生物物种；（八）改变水资源、水环境自然状态的活动；（九）其他影响生态和景观、安全的活动。
连续编号分项核对·列举事项的分项归属
-/
def check_0d0b2a2ed124_19 : Rule :=
  ⟨"在风景名胜区进行下列活动，应当经风景区管委会审核后，依照有关法律、法规的规定办理审批手续：", .candidate, ["设置、张贴商业广告", "举办体育赛事、大型游乐等活动", "核心景区内使用无人机", "拍摄影视作品", "拓印碑刻、石刻", "砍伐、移植林木", "引进外来生物物种", "改变水资源、水环境自然状态的活动", "其他影响生态和景观、安全的活动"]⟩
theorem rule_0d0b2a2ed124_19 (e : Evidence) :
    confirmed check_0d0b2a2ed124_19 e = true ↔ e.sameCase = true ∧ e.common check_0d0b2a2ed124_19.head = .yes ∧
      (∃ s ∈ check_0d0b2a2ed124_19.items, matched check_0d0b2a2ed124_19 e s = true) ∧
      (requiresAll check_0d0b2a2ed124_19.mode = true → ∀ s ∈ check_0d0b2a2ed124_19.items, accounted check_0d0b2a2ed124_19 e s = true) :=
  confirmed_iff check_0d0b2a2ed124_19 e
set_option maxRecDepth 4096 in
example : tests check_0d0b2a2ed124_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
