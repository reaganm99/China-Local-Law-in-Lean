import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文节选
第三十六条（节选）　下列事项可以进行行业性、区域性集体协商：（一）本行业或者本区域最低工资标准；（二）本行业或者本区域工资调整的最低幅度；（三）本行业同类工种的劳动定额和计件单价；（四）本行业或者本区域劳动安全和卫生标准；（五）本行业或者本区域女职工特殊劳动保护待遇；（六）本行业或者本区域职业技能培训；（七）需要进行行业性、区域性集体协商的其他事项。
列举事项的分项归属
-/
def check_2e375e61cdda_36 : Rule :=
  ⟨"下列事项可以进行行业性、区域性集体协商：", .candidate, ["本行业或者本区域最低工资标准", "本行业或者本区域工资调整的最低幅度", "本行业同类工种的劳动定额和计件单价", "本行业或者本区域劳动安全和卫生标准", "本行业或者本区域女职工特殊劳动保护待遇", "本行业或者本区域职业技能培训", "需要进行行业性、区域性集体协商的其他事项"]⟩
theorem rule_2e375e61cdda_36 (e : Evidence) :
    confirmed check_2e375e61cdda_36 e = true ↔ e.sameCase = true ∧ e.common check_2e375e61cdda_36.head = .yes ∧
      (∃ s ∈ check_2e375e61cdda_36.items, matched check_2e375e61cdda_36 e s = true) ∧
      (requiresAll check_2e375e61cdda_36.mode = true → ∀ s ∈ check_2e375e61cdda_36.items, accounted check_2e375e61cdda_36 e s = true) :=
  confirmed_iff check_2e375e61cdda_36 e
set_option maxRecDepth 4096 in
example : tests check_2e375e61cdda_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文节选
第三十八条（节选）　下列土地承包合同或者土地承包经营权流转合同，当事人一方有权请求农村土地承包仲裁委员会或者人民法院变更或者撤销：（一）因重大误解订立的；（二）在订立合同时显失公平的。
列举事项的分项归属
-/
def check_178af47c225c_38 : Rule :=
  ⟨"下列土地承包合同或者土地承包经营权流转合同，当事人一方有权请求农村土地承包仲裁委员会或者人民法院变更或者撤销：", .candidate, ["因重大误解订立的", "在订立合同时显失公平的"]⟩
theorem rule_178af47c225c_38 (e : Evidence) :
    confirmed check_178af47c225c_38 e = true ↔ e.sameCase = true ∧ e.common check_178af47c225c_38.head = .yes ∧
      (∃ s ∈ check_178af47c225c_38.items, matched check_178af47c225c_38 e s = true) ∧
      (requiresAll check_178af47c225c_38.mode = true → ∀ s ∈ check_178af47c225c_38.items, accounted check_178af47c225c_38 e s = true) :=
  confirmed_iff check_178af47c225c_38 e
set_option maxRecDepth 4096 in
example : tests check_178af47c225c_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文节选
第四十条（节选）　农村土地承包经营发生下列纠纷的，当事人可以自行和解，也可以请求村民委员会、乡、镇人民政府以及有关调解组织予以调解解决：（一）因订立、履行、变更、解除和终止土地承包合同发生的纠纷；（二）因土地承包经营权转包、出租、互换、转让、入股等流转发生的纠纷；（三）因收回、调整承包地发生的纠纷；（四）因确认土地承包经营权发生的纠纷；（五）因侵害土地承包经营权发生的纠纷；（六）法律、行政法规规定的其他土地承包经营纠纷。
列举事项的分项归属
-/
def check_178af47c225c_40 : Rule :=
  ⟨"农村土地承包经营发生下列纠纷的，当事人可以自行和解，也可以请求村民委员会、乡、镇人民政府以及有关调解组织予以调解解决：", .candidate, ["因订立、履行、变更、解除和终止土地承包合同发生的纠纷", "因土地承包经营权转包、出租、互换、转让、入股等流转发生的纠纷", "因收回、调整承包地发生的纠纷", "因确认土地承包经营权发生的纠纷", "因侵害土地承包经营权发生的纠纷", "法律、行政法规规定的其他土地承包经营纠纷"]⟩
theorem rule_178af47c225c_40 (e : Evidence) :
    confirmed check_178af47c225c_40 e = true ↔ e.sameCase = true ∧ e.common check_178af47c225c_40.head = .yes ∧
      (∃ s ∈ check_178af47c225c_40.items, matched check_178af47c225c_40 e s = true) ∧
      (requiresAll check_178af47c225c_40.mode = true → ∀ s ∈ check_178af47c225c_40.items, accounted check_178af47c225c_40 e s = true) :=
  confirmed_iff check_178af47c225c_40 e
set_option maxRecDepth 4096 in
example : tests check_178af47c225c_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第十九条（节选）　经营者不得以排挤竞争对手为目的，实施下列不正当价格行为：（一）相互串通，操纵市场价格，损害其他经营者或者消费者的合法权益；（二）利用虚假的或者使人误解的价格手段，通过谎称降价、最低价销售、打折销售、让利销售、厂价直销、清仓销售、搬迁销售、歇业销售等名义或者在明示的价格之外增加收费等手段进行价格欺骗，诱骗消费者或者其他经营者与其进行交易。
列举禁令的行为命中
-/
def check_6cd6b81ec9d7_19 : Rule :=
  ⟨"经营者不得以排挤竞争对手为目的，实施下列不正当价格行为：", .prohibited, ["相互串通，操纵市场价格，损害其他经营者或者消费者的合法权益", "利用虚假的或者使人误解的价格手段，通过谎称降价、最低价销售、打折销售、让利销售、厂价直销、清仓销售、搬迁销售、歇业销售等名义或者在明示的价格之外增加收费等手段进行价格欺骗，诱骗消费者或者其他经营者与其进行交易"]⟩
theorem rule_6cd6b81ec9d7_19 (e : Evidence) :
    confirmed check_6cd6b81ec9d7_19 e = true ↔ e.sameCase = true ∧ e.common check_6cd6b81ec9d7_19.head = .yes ∧
      (∃ s ∈ check_6cd6b81ec9d7_19.items, matched check_6cd6b81ec9d7_19 e s = true) ∧
      (requiresAll check_6cd6b81ec9d7_19.mode = true → ∀ s ∈ check_6cd6b81ec9d7_19.items, accounted check_6cd6b81ec9d7_19 e s = true) :=
  confirmed_iff check_6cd6b81ec9d7_19 e
set_option maxRecDepth 4096 in
example : tests check_6cd6b81ec9d7_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第二十二条（节选）　经营者不得从事下列有奖销售：（一）对所设奖的种类、中奖概率、最高奖金额、总金额及其奖品种类、数量、质量、兑奖时间、地点、方式不予明示或者擅自变更已经明示的事项；（二）谎称有奖、故意让内定人员中奖或者对中奖者不予兑奖；（三）将设有中奖标志的商品、奖券不投放市场或者不与商品、奖券同时投放市场；（四）将带有不同奖金金额或者奖品标志的商品、奖券按不同时间投放市场；（五）利用有奖销售手段推销质次价高商品；（六）抽奖式的有奖销售，最高奖金额超过五千元；同一次有奖销售活动设定两次以上获奖机会的，最高奖金数额之和超过五千元；（七）以就业机会作为有奖销售；（八）其他不正当有奖销售行为。
列举禁令的行为命中
-/
def check_6cd6b81ec9d7_22 : Rule :=
  ⟨"经营者不得从事下列有奖销售：", .prohibited, ["对所设奖的种类、中奖概率、最高奖金额、总金额及其奖品种类、数量、质量、兑奖时间、地点、方式不予明示或者擅自变更已经明示的事项", "谎称有奖、故意让内定人员中奖或者对中奖者不予兑奖", "将设有中奖标志的商品、奖券不投放市场或者不与商品、奖券同时投放市场", "将带有不同奖金金额或者奖品标志的商品、奖券按不同时间投放市场", "利用有奖销售手段推销质次价高商品", "抽奖式的有奖销售，最高奖金额超过五千元；同一次有奖销售活动设定两次以上获奖机会的，最高奖金数额之和超过五千元", "以就业机会作为有奖销售", "其他不正当有奖销售行为"]⟩
theorem rule_6cd6b81ec9d7_22 (e : Evidence) :
    confirmed check_6cd6b81ec9d7_22 e = true ↔ e.sameCase = true ∧ e.common check_6cd6b81ec9d7_22.head = .yes ∧
      (∃ s ∈ check_6cd6b81ec9d7_22.items, matched check_6cd6b81ec9d7_22 e s = true) ∧
      (requiresAll check_6cd6b81ec9d7_22.mode = true → ∀ s ∈ check_6cd6b81ec9d7_22.items, accounted check_6cd6b81ec9d7_22 e s = true) :=
  confirmed_iff check_6cd6b81ec9d7_22 e
set_option maxRecDepth 4096 in
example : tests check_6cd6b81ec9d7_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第二十五条（节选）　投标者和招标者不得相互串通，采取下列手段排挤竞争对手：（一）招标者在公开开标之前，私下开启标书，并将有关情况告知其他投标者，或者协助投标者撤换标书，更改报价；（二）招标者在要求投标者就其标书澄清有关事项时，作暗示或者引导性提问，促使该投标者中标或者不中标；（三）投标者与招标者商定，在公开投标时压低或者抬高标价，中标后再给投标者或者招标者额外补偿；（四）招标者向投标者泄漏招标底价；（五）招标者预先内定中标者，在确定中标者时以此决定取舍；（六）招标过程中的其他妨碍公平竞争的行为。
列举禁令的行为命中
-/
def check_6cd6b81ec9d7_25 : Rule :=
  ⟨"投标者和招标者不得相互串通，采取下列手段排挤竞争对手：", .prohibited, ["招标者在公开开标之前，私下开启标书，并将有关情况告知其他投标者，或者协助投标者撤换标书，更改报价", "招标者在要求投标者就其标书澄清有关事项时，作暗示或者引导性提问，促使该投标者中标或者不中标", "投标者与招标者商定，在公开投标时压低或者抬高标价，中标后再给投标者或者招标者额外补偿", "招标者向投标者泄漏招标底价", "招标者预先内定中标者，在确定中标者时以此决定取舍", "招标过程中的其他妨碍公平竞争的行为"]⟩
theorem rule_6cd6b81ec9d7_25 (e : Evidence) :
    confirmed check_6cd6b81ec9d7_25 e = true ↔ e.sameCase = true ∧ e.common check_6cd6b81ec9d7_25.head = .yes ∧
      (∃ s ∈ check_6cd6b81ec9d7_25.items, matched check_6cd6b81ec9d7_25 e s = true) ∧
      (requiresAll check_6cd6b81ec9d7_25.mode = true → ∀ s ∈ check_6cd6b81ec9d7_25.items, accounted check_6cd6b81ec9d7_25 e s = true) :=
  confirmed_iff check_6cd6b81ec9d7_25 e
set_option maxRecDepth 4096 in
example : tests check_6cd6b81ec9d7_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文节选
第四十条（节选）　公众参与国土保护和治理的范围：（一）向当地人民政府及其有关部门提出有关国土保护和治理状况的建议；（二）受聘担任国土保护和治理社会监督员；（三）开展国土保护和治理志愿服务；（四）依法参与国土保护和治理的其他相关活动。
列举事项的分项归属
-/
def check_205d0eab00a0_40 : Rule :=
  ⟨"公众参与国土保护和治理的范围：", .candidate, ["向当地人民政府及其有关部门提出有关国土保护和治理状况的建议", "受聘担任国土保护和治理社会监督员", "开展国土保护和治理志愿服务", "依法参与国土保护和治理的其他相关活动"]⟩
theorem rule_205d0eab00a0_40 (e : Evidence) :
    confirmed check_205d0eab00a0_40 e = true ↔ e.sameCase = true ∧ e.common check_205d0eab00a0_40.head = .yes ∧
      (∃ s ∈ check_205d0eab00a0_40.items, matched check_205d0eab00a0_40 e s = true) ∧
      (requiresAll check_205d0eab00a0_40.mode = true → ∀ s ∈ check_205d0eab00a0_40.items, accounted check_205d0eab00a0_40 e s = true) :=
  confirmed_iff check_205d0eab00a0_40 e
set_option maxRecDepth 4096 in
example : tests check_205d0eab00a0_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文节选
第十五条（节选）　对年度计划初步审查的重点是：（一）上一年度计划完成情况，特别是主要目标和指标、重点任务的完成情况，重点建设项目总体实施情况；（二）本年度计划编制的指导思想应当符合党中央决策部署和省委要求；（三）本年度计划主要目标和指标、重点任务、重点建设项目安排应当科学合理，符合经济社会发展条件特别是资源、财力、环境实际支撑能力，有利于经济社会长期健康发展；（四）本年度计划主要政策取向和措施安排应当符合完善体制机制和依法行政的要求，坚持目标导向和问题导向，针对性强且切实可行；（五）本年度计划应当与发展规划保持衔接，贯彻发展规划提出的发展目标和重大战略任务，设置的年度目标、工作重点，有利于发展规划整体目标稳步推进。
列举事项的分项归属
-/
def check_d0deee9a156b_15 : Rule :=
  ⟨"对年度计划初步审查的重点是：", .candidate, ["上一年度计划完成情况，特别是主要目标和指标、重点任务的完成情况，重点建设项目总体实施情况", "本年度计划编制的指导思想应当符合党中央决策部署和省委要求", "本年度计划主要目标和指标、重点任务、重点建设项目安排应当科学合理，符合经济社会发展条件特别是资源、财力、环境实际支撑能力，有利于经济社会长期健康发展", "本年度计划主要政策取向和措施安排应当符合完善体制机制和依法行政的要求，坚持目标导向和问题导向，针对性强且切实可行", "本年度计划应当与发展规划保持衔接，贯彻发展规划提出的发展目标和重大战略任务，设置的年度目标、工作重点，有利于发展规划整体目标稳步推进"]⟩
theorem rule_d0deee9a156b_15 (e : Evidence) :
    confirmed check_d0deee9a156b_15 e = true ↔ e.sameCase = true ∧ e.common check_d0deee9a156b_15.head = .yes ∧
      (∃ s ∈ check_d0deee9a156b_15.items, matched check_d0deee9a156b_15 e s = true) ∧
      (requiresAll check_d0deee9a156b_15.mode = true → ∀ s ∈ check_d0deee9a156b_15.items, accounted check_d0deee9a156b_15 e s = true) :=
  confirmed_iff check_d0deee9a156b_15 e
set_option maxRecDepth 4096 in
example : tests check_d0deee9a156b_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文节选
第十八条（节选）　对发展规划草案初步审查的重点是：（一）上一个规划期发展规划实施情况；（二）本期发展规划编制的指导思想应当符合党中央和省委关于发展规划的建议精神；（三）本期发展规划的主要目标和指标、重大战略任务、重大工程项目应当符合经济社会发展的客观规律，符合京津冀协同发展等国家战略，符合本省实际和中长期发展目标，兼顾必要性与可行性；（四）本期发展规划主要政策取向和措施安排应当符合党的基本理论、基本路线、基本方略，国家宏观政策和省委工作要求，针对性强且切实可行。
列举事项的分项归属
-/
def check_d0deee9a156b_18 : Rule :=
  ⟨"对发展规划草案初步审查的重点是：", .candidate, ["上一个规划期发展规划实施情况", "本期发展规划编制的指导思想应当符合党中央和省委关于发展规划的建议精神", "本期发展规划的主要目标和指标、重大战略任务、重大工程项目应当符合经济社会发展的客观规律，符合京津冀协同发展等国家战略，符合本省实际和中长期发展目标，兼顾必要性与可行性", "本期发展规划主要政策取向和措施安排应当符合党的基本理论、基本路线、基本方略，国家宏观政策和省委工作要求，针对性强且切实可行"]⟩
theorem rule_d0deee9a156b_18 (e : Evidence) :
    confirmed check_d0deee9a156b_18 e = true ↔ e.sameCase = true ∧ e.common check_d0deee9a156b_18.head = .yes ∧
      (∃ s ∈ check_d0deee9a156b_18.items, matched check_d0deee9a156b_18 e s = true) ∧
      (requiresAll check_d0deee9a156b_18.mode = true → ∀ s ∈ check_d0deee9a156b_18.items, accounted check_d0deee9a156b_18 e s = true) :=
  confirmed_iff check_d0deee9a156b_18 e
set_option maxRecDepth 4096 in
example : tests check_d0deee9a156b_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文节选
第二十八条（节选）　对年度计划执行监督的重点是：（一）年度计划执行应当贯彻党中央决策部署和省委工作要求，落实省人民代表大会决议要求，符合省人民政府工作报告中提出的各项目标和任务要求；（二）主要目标和指标完成情况、重点任务进展情况应当符合年度计划进度安排，重点建设项目总体实施情况；（三）年度计划执行情况的报告应当深入分析存在的主要困难和问题及其原因，对未达到预期进度的指标和任务应当作出说明和解释，提出切实可行的政策措施，推动年度计划顺利完成。
列举事项的分项归属
-/
def check_d0deee9a156b_28 : Rule :=
  ⟨"对年度计划执行监督的重点是：", .candidate, ["年度计划执行应当贯彻党中央决策部署和省委工作要求，落实省人民代表大会决议要求，符合省人民政府工作报告中提出的各项目标和任务要求", "主要目标和指标完成情况、重点任务进展情况应当符合年度计划进度安排，重点建设项目总体实施情况", "年度计划执行情况的报告应当深入分析存在的主要困难和问题及其原因，对未达到预期进度的指标和任务应当作出说明和解释，提出切实可行的政策措施，推动年度计划顺利完成"]⟩
theorem rule_d0deee9a156b_28 (e : Evidence) :
    confirmed check_d0deee9a156b_28 e = true ↔ e.sameCase = true ∧ e.common check_d0deee9a156b_28.head = .yes ∧
      (∃ s ∈ check_d0deee9a156b_28.items, matched check_d0deee9a156b_28 e s = true) ∧
      (requiresAll check_d0deee9a156b_28.mode = true → ∀ s ∈ check_d0deee9a156b_28.items, accounted check_d0deee9a156b_28 e s = true) :=
  confirmed_iff check_d0deee9a156b_28 e
set_option maxRecDepth 4096 in
example : tests check_d0deee9a156b_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文节选
第四十六条（节选）　对计划调整方案初步审查的重点是：（一）调整的依据；（二）调整的指标和任务及其必要性与可行性；（三）完成调整后的指标和任务所采取措施的可行性。
列举事项的分项归属
-/
def check_d0deee9a156b_46 : Rule :=
  ⟨"对计划调整方案初步审查的重点是：", .candidate, ["调整的依据", "调整的指标和任务及其必要性与可行性", "完成调整后的指标和任务所采取措施的可行性"]⟩
theorem rule_d0deee9a156b_46 (e : Evidence) :
    confirmed check_d0deee9a156b_46 e = true ↔ e.sameCase = true ∧ e.common check_d0deee9a156b_46.head = .yes ∧
      (∃ s ∈ check_d0deee9a156b_46.items, matched check_d0deee9a156b_46 e s = true) ∧
      (requiresAll check_d0deee9a156b_46.mode = true → ∀ s ∈ check_d0deee9a156b_46.items, accounted check_d0deee9a156b_46 e s = true) :=
  confirmed_iff check_d0deee9a156b_46 e
set_option maxRecDepth 4096 in
example : tests check_d0deee9a156b_46 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第四十九条（节选）　列入常务委员会会议议程的法规案，在下列重要立法事项上有较大争议的，可以由利益利害关系方以外的机构，进行专项研究和综合评估，并提交评估报告，为立法决策提供参考：（一）地方性法规草案的调整范围；（二）地方性法规草案提出的主要制度和重要规范的必要性、可行性；（三）地方性法规草案对公民、法人和其他组织权利义务关系的重大调整；（四）重要概念的含义；（五）地方性法规草案中的其他重要问题。
列举事项的分项归属
-/
def check_acb76ce5812d_49 : Rule :=
  ⟨"列入常务委员会会议议程的法规案，在下列重要立法事项上有较大争议的，可以由利益利害关系方以外的机构，进行专项研究和综合评估，并提交评估报告，为立法决策提供参考：", .candidate, ["地方性法规草案的调整范围", "地方性法规草案提出的主要制度和重要规范的必要性、可行性", "地方性法规草案对公民、法人和其他组织权利义务关系的重大调整", "重要概念的含义", "地方性法规草案中的其他重要问题"]⟩
theorem rule_acb76ce5812d_49 (e : Evidence) :
    confirmed check_acb76ce5812d_49 e = true ↔ e.sameCase = true ∧ e.common check_acb76ce5812d_49.head = .yes ∧
      (∃ s ∈ check_acb76ce5812d_49.items, matched check_acb76ce5812d_49 e s = true) ∧
      (requiresAll check_acb76ce5812d_49.mode = true → ∀ s ∈ check_acb76ce5812d_49.items, accounted check_acb76ce5812d_49 e s = true) :=
  confirmed_iff check_acb76ce5812d_49 e
set_option maxRecDepth 4096 in
example : tests check_acb76ce5812d_49 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280578ce471b
原文节选
第九条（节选）　乡、镇人民政府和街道办事处负责具体组织实施下列居家养老服务工作：（一）按照养老服务规划，建设居家养老服务设施；（二）具体落实政府购买服务、经费补贴等扶持政策措施；（三）组织、指导居（村）民委员会、企业事业单位、社会组织和个人参与居家养老服务，并做好监督管理工作；（四）在社区推行为老年人服务志愿者登记制度，建立为老年人志愿服务时间储蓄和激励机制。
列举事项的分项归属
-/
def check_4a5cec0e75f6_9 : Rule :=
  ⟨"乡、镇人民政府和街道办事处负责具体组织实施下列居家养老服务工作：", .candidate, ["按照养老服务规划，建设居家养老服务设施", "具体落实政府购买服务、经费补贴等扶持政策措施", "组织、指导居（村）民委员会、企业事业单位、社会组织和个人参与居家养老服务，并做好监督管理工作", "在社区推行为老年人服务志愿者登记制度，建立为老年人志愿服务时间储蓄和激励机制"]⟩
theorem rule_4a5cec0e75f6_9 (e : Evidence) :
    confirmed check_4a5cec0e75f6_9 e = true ↔ e.sameCase = true ∧ e.common check_4a5cec0e75f6_9.head = .yes ∧
      (∃ s ∈ check_4a5cec0e75f6_9.items, matched check_4a5cec0e75f6_9 e s = true) ∧
      (requiresAll check_4a5cec0e75f6_9.mode = true → ∀ s ∈ check_4a5cec0e75f6_9.items, accounted check_4a5cec0e75f6_9 e s = true) :=
  confirmed_iff check_4a5cec0e75f6_9 e
set_option maxRecDepth 4096 in
example : tests check_4a5cec0e75f6_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45e287c171db
原文节选
第四十五条（节选）　县级以上人民政府可以根据当地财力状况，安排资金支持下列新能源发展事项：（一）新能源开发利用的科学研究、技术开发和标准制定；（二）新能源科技创新平台建设；（三）新能源的资源勘查调查和相关信息系统建设；（四）新能源开发利用示范工程建设或者设施设备购置补贴；（五）新能源开发利用的其他事项。
列举事项的分项归属
-/
def check_d5f07b27a876_45 : Rule :=
  ⟨"县级以上人民政府可以根据当地财力状况，安排资金支持下列新能源发展事项：", .candidate, ["新能源开发利用的科学研究、技术开发和标准制定", "新能源科技创新平台建设", "新能源的资源勘查调查和相关信息系统建设", "新能源开发利用示范工程建设或者设施设备购置补贴", "新能源开发利用的其他事项"]⟩
theorem rule_d5f07b27a876_45 (e : Evidence) :
    confirmed check_d5f07b27a876_45 e = true ↔ e.sameCase = true ∧ e.common check_d5f07b27a876_45.head = .yes ∧
      (∃ s ∈ check_d5f07b27a876_45.items, matched check_d5f07b27a876_45 e s = true) ∧
      (requiresAll check_d5f07b27a876_45.mode = true → ∀ s ∈ check_d5f07b27a876_45.items, accounted check_d5f07b27a876_45 e s = true) :=
  confirmed_iff check_d5f07b27a876_45 e
set_option maxRecDepth 4096 in
example : tests check_d5f07b27a876_45 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第八条（节选）　村民选举委员会的职责：（一）制定选举工作方案；（二）确定和培训选举工作人员；（三）负责选民登记，审查选民资格，公布选民名单；（四）组织选民学习有关选举的法律、法规；（五）组织选民酝酿、提名、确定候选人，并对候选人的履行职责设想审核把关；（六）公布候选人名单；（七）确定并公布选举日期、地点；（八）解答选民询问，受理选民申诉和意见；（九）主持召开选举大会，组织投票选举，公布选举结果；（十）主持上一届村民委员会向新一届村民委员会移交工作；（十一）总结换届选举工作，向乡级村民委员会换届选举领导机构报告选举情况，整理并移交选举工作档案；（十二）承办选举工作中的其他事项。
职责清单中适用项目的记录
-/
def check_861609c9625e_8 : Rule :=
  ⟨"村民选举委员会的职责：", .role, ["制定选举工作方案", "确定和培训选举工作人员", "负责选民登记，审查选民资格，公布选民名单", "组织选民学习有关选举的法律、法规", "组织选民酝酿、提名、确定候选人，并对候选人的履行职责设想审核把关", "公布候选人名单", "确定并公布选举日期、地点", "解答选民询问，受理选民申诉和意见", "主持召开选举大会，组织投票选举，公布选举结果", "主持上一届村民委员会向新一届村民委员会移交工作", "总结换届选举工作，向乡级村民委员会换届选举领导机构报告选举情况，整理并移交选举工作档案", "承办选举工作中的其他事项"]⟩
theorem rule_861609c9625e_8 (e : Evidence) :
    confirmed check_861609c9625e_8 e = true ↔ e.sameCase = true ∧ e.common check_861609c9625e_8.head = .yes ∧
      (∃ s ∈ check_861609c9625e_8.items, matched check_861609c9625e_8 e s = true) ∧
      (requiresAll check_861609c9625e_8.mode = true → ∀ s ∈ check_861609c9625e_8.items, accounted check_861609c9625e_8 e s = true) :=
  confirmed_iff check_861609c9625e_8 e
set_option maxRecDepth 4096 in
example : tests check_861609c9625e_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第三条（节选）　各级人民政府领导本行政区域内的母婴保健工作：（一）将母婴保健事业纳入国民经济和社会发展计划，制定本地区母婴保健工作发展规划，为母婴保健事业提供必要条件和物质帮助，按国家规定设立母婴保健专项资金；（二）组织、协调有关部门共同做好母婴保健工作；（三）推行母婴保健保偿责任制，建立、健全母婴保健服务网络；（四）采取有力措施，对贫困地区的母婴保健事业给予扶持；（五）鼓励、支持母婴保健领域的教育和科学研究，推广先进、实用的母婴保健及其他生殖健康适宜技术，普及母婴保健科学知识。
列举事项的分项归属
-/
def check_78aeaaba71f9_3 : Rule :=
  ⟨"各级人民政府领导本行政区域内的母婴保健工作：", .candidate, ["将母婴保健事业纳入国民经济和社会发展计划，制定本地区母婴保健工作发展规划，为母婴保健事业提供必要条件和物质帮助，按国家规定设立母婴保健专项资金", "组织、协调有关部门共同做好母婴保健工作", "推行母婴保健保偿责任制，建立、健全母婴保健服务网络", "采取有力措施，对贫困地区的母婴保健事业给予扶持", "鼓励、支持母婴保健领域的教育和科学研究，推广先进、实用的母婴保健及其他生殖健康适宜技术，普及母婴保健科学知识"]⟩
theorem rule_78aeaaba71f9_3 (e : Evidence) :
    confirmed check_78aeaaba71f9_3 e = true ↔ e.sameCase = true ∧ e.common check_78aeaaba71f9_3.head = .yes ∧
      (∃ s ∈ check_78aeaaba71f9_3.items, matched check_78aeaaba71f9_3 e s = true) ∧
      (requiresAll check_78aeaaba71f9_3.mode = true → ∀ s ∈ check_78aeaaba71f9_3.items, accounted check_78aeaaba71f9_3 e s = true) :=
  confirmed_iff check_78aeaaba71f9_3 e
set_option maxRecDepth 4096 in
example : tests check_78aeaaba71f9_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第十一条（节选）　水利工程管理单位和管理人员的基本职责：（一）宣传贯彻执行国家有关法律、法规，宣传节约用水，普及水科技知识；（二）依法保护水利工程，维护工程设施安全；（三）负责水利工程设施管理，保障正常运行；（四）执行工程调度运用计划和防汛抗洪调度命令；（五）发展多种经营，充分发挥水利工程综合功能。
职责清单中适用项目的记录
-/
def check_7c2b09fcee1e_11 : Rule :=
  ⟨"水利工程管理单位和管理人员的基本职责：", .role, ["宣传贯彻执行国家有关法律、法规，宣传节约用水，普及水科技知识", "依法保护水利工程，维护工程设施安全", "负责水利工程设施管理，保障正常运行", "执行工程调度运用计划和防汛抗洪调度命令", "发展多种经营，充分发挥水利工程综合功能"]⟩
theorem rule_7c2b09fcee1e_11 (e : Evidence) :
    confirmed check_7c2b09fcee1e_11 e = true ↔ e.sameCase = true ∧ e.common check_7c2b09fcee1e_11.head = .yes ∧
      (∃ s ∈ check_7c2b09fcee1e_11.items, matched check_7c2b09fcee1e_11 e s = true) ∧
      (requiresAll check_7c2b09fcee1e_11.mode = true → ∀ s ∈ check_7c2b09fcee1e_11.items, accounted check_7c2b09fcee1e_11 e s = true) :=
  confirmed_iff check_7c2b09fcee1e_11 e
set_option maxRecDepth 4096 in
example : tests check_7c2b09fcee1e_11 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文节选
第十条（节选）　下列基础测绘项目由省人民政府自然资源主管部门负责组织实施：（一）与国家测绘系统相统一的省级平面控制网、高程控制网等空间定位网的建立与复测；（二）全省1∶5000、1∶10000基本比例尺地图、影像图和数字化产品的测制与更新；（三）全省地形级实景三维数据的建设与更新；（四）全省基础地理信息时空数据库、地理信息公共服务平台等的建设、维护与更新；（五）全省基础航空摄影和遥感影像资料的统筹获取与分发；（六）全省基础地理信息底图和公益性地图的编制与更新；（七）国务院自然资源主管部门和省人民政府规定的其他基础测绘项目。
列举事项的分项归属
-/
def check_cd176c1254da_10 : Rule :=
  ⟨"下列基础测绘项目由省人民政府自然资源主管部门负责组织实施：", .candidate, ["与国家测绘系统相统一的省级平面控制网、高程控制网等空间定位网的建立与复测", "全省1∶5000、1∶10000基本比例尺地图、影像图和数字化产品的测制与更新", "全省地形级实景三维数据的建设与更新", "全省基础地理信息时空数据库、地理信息公共服务平台等的建设、维护与更新", "全省基础航空摄影和遥感影像资料的统筹获取与分发", "全省基础地理信息底图和公益性地图的编制与更新", "国务院自然资源主管部门和省人民政府规定的其他基础测绘项目"]⟩
theorem rule_cd176c1254da_10 (e : Evidence) :
    confirmed check_cd176c1254da_10 e = true ↔ e.sameCase = true ∧ e.common check_cd176c1254da_10.head = .yes ∧
      (∃ s ∈ check_cd176c1254da_10.items, matched check_cd176c1254da_10 e s = true) ∧
      (requiresAll check_cd176c1254da_10.mode = true → ∀ s ∈ check_cd176c1254da_10.items, accounted check_cd176c1254da_10 e s = true) :=
  confirmed_iff check_cd176c1254da_10 e
set_option maxRecDepth 4096 in
example : tests check_cd176c1254da_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第十六条（节选）　需要使用港口岸线的建设项目，向港口所在地设区的市人民政府港口行政管理部门提出使用申请，并提交下列材料：（一）港口岸线使用申请表，内容包括岸线长度、使用用途、泊位吨级、通过能力等；（二）申请人情况及相关材料；（三）建设项目工程可行性研究报告或者项目申请报告；（四）海事管理机构有关建设项目的意见；（五）法律、法规规定的其他材料。
列举事项的分项归属
-/
def check_eec7fa385f1c_16 : Rule :=
  ⟨"需要使用港口岸线的建设项目，向港口所在地设区的市人民政府港口行政管理部门提出使用申请，并提交下列材料：", .candidate, ["港口岸线使用申请表，内容包括岸线长度、使用用途、泊位吨级、通过能力等", "申请人情况及相关材料", "建设项目工程可行性研究报告或者项目申请报告", "海事管理机构有关建设项目的意见", "法律、法规规定的其他材料"]⟩
theorem rule_eec7fa385f1c_16 (e : Evidence) :
    confirmed check_eec7fa385f1c_16 e = true ↔ e.sameCase = true ∧ e.common check_eec7fa385f1c_16.head = .yes ∧
      (∃ s ∈ check_eec7fa385f1c_16.items, matched check_eec7fa385f1c_16 e s = true) ∧
      (requiresAll check_eec7fa385f1c_16.mode = true → ∀ s ∈ check_eec7fa385f1c_16.items, accounted check_eec7fa385f1c_16 e s = true) :=
  confirmed_iff check_eec7fa385f1c_16 e
set_option maxRecDepth 4096 in
example : tests check_eec7fa385f1c_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
