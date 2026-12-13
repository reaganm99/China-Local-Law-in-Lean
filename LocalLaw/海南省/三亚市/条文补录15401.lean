import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文节选
第五条（节选）　市、区人民政府应当履行下列扬尘污染防治工作职责：（一）制定扬尘污染防治目标和年度计划；（二）建立资金投入和保障机制，将扬尘污染防治经费纳入本级财政预算；（三）建立生态环境、住房和城乡建设、公安、交通运输、自然资源和规划、水行政、综合行政执法等部门参加的联席会议制度，及时协调、解决扬尘污染防治工作中的重大事项；（四）协调跨区域扬尘污染防治工作；（五）将扬尘污染防治工作纳入环境保护目标责任制考核，并向社会公开考核结果。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_b054d8ec9ad5_5 : Rule :=
  ⟨"市、区人民政府应当履行下列扬尘污染防治工作职责：", .role, ["制定扬尘污染防治目标和年度计划", "建立资金投入和保障机制，将扬尘污染防治经费纳入本级财政预算", "建立生态环境、住房和城乡建设、公安、交通运输、自然资源和规划、水行政、综合行政执法等部门参加的联席会议制度，及时协调、解决扬尘污染防治工作中的重大事项", "协调跨区域扬尘污染防治工作", "将扬尘污染防治工作纳入环境保护目标责任制考核，并向社会公开考核结果"]⟩
theorem rule_b054d8ec9ad5_5 (e : Evidence) :
    confirmed check_b054d8ec9ad5_5 e = true ↔ e.sameCase = true ∧ e.common check_b054d8ec9ad5_5.head = .yes ∧
      (∃ s ∈ check_b054d8ec9ad5_5.items, matched check_b054d8ec9ad5_5 e s = true) ∧
      (requiresAll check_b054d8ec9ad5_5.mode = true → ∀ s ∈ check_b054d8ec9ad5_5.items, accounted check_b054d8ec9ad5_5 e s = true) :=
  confirmed_iff check_b054d8ec9ad5_5 e
set_option maxRecDepth 4096 in
example : tests check_b054d8ec9ad5_5 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文节选
第十三条（节选）　城市道路保洁作业，应当符合下列扬尘污染防治要求：（一）城市道路保洁应当达到本市市容环境卫生作业质量标准；在干燥等容易产生扬尘的气象条件下应当增加城市建成区主要道路的洒水、喷雾次数；（二）城市主干道路应当实行机械化吸尘式等低尘作业方式清扫，其他道路应当逐步推广；（三）采用人工方式清扫的，应当采取洒水等有效的抑尘措施。
连续编号分项核对·逐项要求的履行记录
-/
def check_b054d8ec9ad5_13 : Rule :=
  ⟨"城市道路保洁作业，应当符合下列扬尘污染防治要求：", .duty, ["城市道路保洁应当达到本市市容环境卫生作业质量标准；在干燥等容易产生扬尘的气象条件下应当增加城市建成区主要道路的洒水、喷雾次数", "城市主干道路应当实行机械化吸尘式等低尘作业方式清扫，其他道路应当逐步推广", "采用人工方式清扫的，应当采取洒水等有效的抑尘措施"]⟩
theorem rule_b054d8ec9ad5_13 (e : Evidence) :
    confirmed check_b054d8ec9ad5_13 e = true ↔ e.sameCase = true ∧ e.common check_b054d8ec9ad5_13.head = .yes ∧
      (∃ s ∈ check_b054d8ec9ad5_13.items, matched check_b054d8ec9ad5_13 e s = true) ∧
      (requiresAll check_b054d8ec9ad5_13.mode = true → ∀ s ∈ check_b054d8ec9ad5_13.items, accounted check_b054d8ec9ad5_13 e s = true) :=
  confirmed_iff check_b054d8ec9ad5_13 e
set_option maxRecDepth 4096 in
example : tests check_b054d8ec9ad5_13 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《三亚市旅游市场严重失信联合惩戒若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e444a81e71156
原文节选
第四条（节选）　将旅游经营者及其从业人员列入旅游市场严重失信主体名单，应当以下列具有法律效力的文书为依据：（一）生效的司法裁判文书；（二）行政处罚决定书；（三）法律、法规和国家有关规定中规定的可以作为失信行为认定依据的其他文书。
连续编号分项核对·列举事项的分项归属
-/
def check_d585718991e0_4 : Rule :=
  ⟨"将旅游经营者及其从业人员列入旅游市场严重失信主体名单，应当以下列具有法律效力的文书为依据：", .candidate, ["生效的司法裁判文书", "行政处罚决定书", "法律、法规和国家有关规定中规定的可以作为失信行为认定依据的其他文书"]⟩
theorem rule_d585718991e0_4 (e : Evidence) :
    confirmed check_d585718991e0_4 e = true ↔ e.sameCase = true ∧ e.common check_d585718991e0_4.head = .yes ∧
      (∃ s ∈ check_d585718991e0_4.items, matched check_d585718991e0_4 e s = true) ∧
      (requiresAll check_d585718991e0_4.mode = true → ∀ s ∈ check_d585718991e0_4.items, accounted check_d585718991e0_4 e s = true) :=
  confirmed_iff check_d585718991e0_4 e
set_option maxRecDepth 4096 in
example : tests check_d585718991e0_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《三亚市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eeed0c8aa43e2
原文节选
第二十八条（节选）　市场监督管理部门应当对下列电梯实施重点安全监督检查，加大抽查比例，并及时公布抽查结果：（一）学校、医院、车站、客运码头、机场、商场、体育场馆、展览馆、公园、旅游景区等公众聚集场所的电梯；（二）超高层建筑的电梯；（三）使用期限超过十五年的高层建筑电梯；（四）整机或者重要零部件使用年限即将届满的电梯；（五）困人故障率高且发生过安全事故的电梯；（六）市场监督管理部门认为应当实施重点安全监督检查的其他电梯。
连续编号分项核对·列举事项的分项归属
-/
def check_c81e1785719e_28 : Rule :=
  ⟨"市场监督管理部门应当对下列电梯实施重点安全监督检查，加大抽查比例，并及时公布抽查结果：", .candidate, ["学校、医院、车站、客运码头、机场、商场、体育场馆、展览馆、公园、旅游景区等公众聚集场所的电梯", "超高层建筑的电梯", "使用期限超过十五年的高层建筑电梯", "整机或者重要零部件使用年限即将届满的电梯", "困人故障率高且发生过安全事故的电梯", "市场监督管理部门认为应当实施重点安全监督检查的其他电梯"]⟩
theorem rule_c81e1785719e_28 (e : Evidence) :
    confirmed check_c81e1785719e_28 e = true ↔ e.sameCase = true ∧ e.common check_c81e1785719e_28.head = .yes ∧
      (∃ s ∈ check_c81e1785719e_28.items, matched check_c81e1785719e_28 e s = true) ∧
      (requiresAll check_c81e1785719e_28.mode = true → ∀ s ∈ check_c81e1785719e_28.items, accounted check_c81e1785719e_28 e s = true) :=
  confirmed_iff check_c81e1785719e_28 e
set_option maxRecDepth 4096 in
example : tests check_c81e1785719e_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
