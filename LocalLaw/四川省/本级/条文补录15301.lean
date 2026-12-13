import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第三条（节选）　天府新区应当以习近平新时代中国特色社会主义思想为指导，完整准确全面贯彻新发展理念，以成渝地区双城经济圈建设为战略引领，充分发挥“一带一路”建设和长江经济带发展重要节点作用，突出公园城市特点，高标准规划、高水平建设、高质量发展、高效能治理，建设成都未来城市新中心，打造新的增长极，建设内陆开放经济高地，在以中国式现代化引领四川现代化建设中探索新路。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_58ca21d3338a_3 : Rule :=
  ⟨"天府新区", "本分句依上下文确定的适用主体", "", "以习近平新时代中国特色社会主义思想为指导，完整准确全面贯彻新发展理念，以成渝地区双城经济圈建设为战略引领，充分发挥“一带一路”建设和长江经济带发展重要节点作用，突出公园城市特点，高标准规划、高水平建设、高质量发展、高效能治理，建设成都未来城市新中心，打造新的增长极，建设内陆开放经济高地，在以中国式现代化引领四川现代化建设中探索新路", .duty⟩
theorem rule_58ca21d3338a_3 (e : Evidence) :
    review check_58ca21d3338a_3 e = outcome check_58ca21d3338a_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_58ca21d3338a_3.context = .yes ∧ e.party check_58ca21d3338a_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_58ca21d3338a_3.action = .yes ∧ qualification check_58ca21d3338a_3 e = .yes :=
  review_iff check_58ca21d3338a_3 e
example : tests check_58ca21d3338a_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第四十条（节选）　天府新区应当加强森林抚育和退化林修复，提升森林质量，加强生物多样性保护；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_58ca21d3338a_40 : Rule :=
  ⟨"天府新区", "本分句依上下文确定的适用主体", "", "加强森林抚育和退化林修复，提升森林质量，加强生物多样性保护", .duty⟩
theorem rule_58ca21d3338a_40 (e : Evidence) :
    review check_58ca21d3338a_40 e = outcome check_58ca21d3338a_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_58ca21d3338a_40.context = .yes ∧ e.party check_58ca21d3338a_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_58ca21d3338a_40.action = .yes ∧ qualification check_58ca21d3338a_40 e = .yes :=
  review_iff check_58ca21d3338a_40 e
example : tests check_58ca21d3338a_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第八条（节选）　县级以上地方各级人民政府及其发展改革、经济和信息化、市场监管等部门，以及金融监管部门、司法机关应当共同推进中小企业信用建设，建立和完善适合中小企业特点的社会化信用信息归集、查询、披露、共享机制，优化评级发布、守信激励和失信惩戒机制；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_34ba5e16deec_8 : Rule :=
  ⟨"县级以上地方各级人民政府及其发展改革、经济和信息化、市场监管等部门", "以及金融监管部门、司法机关", "共同", "推进中小企业信用建设，建立和完善适合中小企业特点的社会化信用信息归集、查询、披露、共享机制，优化评级发布、守信激励和失信惩戒机制", .duty⟩
theorem rule_34ba5e16deec_8 (e : Evidence) :
    review check_34ba5e16deec_8 e = outcome check_34ba5e16deec_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_34ba5e16deec_8.context = .yes ∧ e.party check_34ba5e16deec_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_34ba5e16deec_8.action = .yes ∧ qualification check_34ba5e16deec_8 e = .yes :=
  review_iff check_34ba5e16deec_8 e
example : tests check_34ba5e16deec_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第三十四条（节选）　经营性收费公路经营者进行公路养护大修、中修工程的，应当报公路管理机构批准，并按照批准的工期、时段进行施工作业和采取保障公路通行的措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2767d51d3de0_34 : Rule :=
  ⟨"经营性收费公路经营者进行公路养护大修、中修工程的，", "本分句依上下文确定的适用主体", "", "报公路管理机构批准，并按照批准的工期、时段进行施工作业和采取保障公路通行的措施", .duty⟩
theorem rule_2767d51d3de0_34 (e : Evidence) :
    review check_2767d51d3de0_34 e = outcome check_2767d51d3de0_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_2767d51d3de0_34.context = .yes ∧ e.party check_2767d51d3de0_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2767d51d3de0_34.action = .yes ∧ qualification check_2767d51d3de0_34 e = .yes :=
  review_iff check_2767d51d3de0_34 e
example : tests check_2767d51d3de0_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第三条（节选）　土地管理应当贯彻十分珍惜、合理利用土地和切实保护耕地的基本国策，执行土地用途管制制度，落实节约集约用地要求；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_151546df6503_3 : Rule :=
  ⟨"土地管理", "土地管理", "", "贯彻十分珍惜、合理利用土地和切实保护耕地的基本国策，执行土地用途管制制度，落实节约集约用地要求", .duty⟩
theorem rule_151546df6503_3 (e : Evidence) :
    review check_151546df6503_3 e = outcome check_151546df6503_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_151546df6503_3.context = .yes ∧ e.party check_151546df6503_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_151546df6503_3.action = .yes ∧ qualification check_151546df6503_3 e = .yes :=
  review_iff check_151546df6503_3 e
example : tests check_151546df6503_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第七十条（节选）　县级以上地方各级人民政府自然资源、农业农村主管部门应当与公安、财政、住房城乡建设、市场监管、城市管理、综合执法等部门加强协作配合，推行联合执法，提升土地执法效能；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_151546df6503_70 : Rule :=
  ⟨"县级以上地方各级人民政府自然资源、农业农村主管部门", "县级以上地方各级人民政府自然资源、农业农村主管部门", "", "与公安、财政、住房城乡建设、市场监管、城市管理、综合执法等部门加强协作配合，推行联合执法，提升土地执法效能", .duty⟩
theorem rule_151546df6503_70 (e : Evidence) :
    review check_151546df6503_70 e = outcome check_151546df6503_70.mode true ↔ e.sameEvent = true ∧
    e.applies check_151546df6503_70.context = .yes ∧ e.party check_151546df6503_70.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_151546df6503_70.action = .yes ∧ qualification check_151546df6503_70 e = .yes :=
  review_iff check_151546df6503_70 e
example : tests check_151546df6503_70 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第七十三条（节选）　市（州）、县（市、区）人民政府应当自行或者指定有关部门依法管理和处置依法没收的违法建筑物（构筑物），具体规定由市（州）、县（市、区）人民政府依照有关法律、法规制定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_151546df6503_73 : Rule :=
  ⟨"市（州）、县（市、区）人民政府", "市（州）、县（市、区）人民政府", "", "自行或者指定有关部门依法管理和处置依法没收的违法建筑物（构筑物），具体规定由市（州）、县（市、区）人民政府依照有关法律、法规制定", .duty⟩
theorem rule_151546df6503_73 (e : Evidence) :
    review check_151546df6503_73 e = outcome check_151546df6503_73.mode true ↔ e.sameEvent = true ∧
    e.applies check_151546df6503_73.context = .yes ∧ e.party check_151546df6503_73.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_151546df6503_73.action = .yes ∧ qualification check_151546df6503_73 e = .yes :=
  review_iff check_151546df6503_73 e
example : tests check_151546df6503_73 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第五十一条（节选）　属于基层工会所有的经费和财产，不得作为其所在单位行政方面的经费和财产予以冻结、查封、扣押或者作其他处理。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_77dc3832dd4d_51 : Rule :=
  ⟨"属于基层工会所有的经费和财产，", "本分句依上下文确定的适用主体", "", "作为其所在单位行政方面的经费和财产予以冻结、查封、扣押或者作其他处理", .ban⟩
theorem rule_77dc3832dd4d_51 (e : Evidence) :
    review check_77dc3832dd4d_51 e = outcome check_77dc3832dd4d_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_77dc3832dd4d_51.context = .yes ∧ e.party check_77dc3832dd4d_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77dc3832dd4d_51.action = .yes ∧ qualification check_77dc3832dd4d_51 e = .yes :=
  review_iff check_77dc3832dd4d_51 e
example : tests check_77dc3832dd4d_51 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第七条（节选）　全社会都应当尊重教师。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76e25cb8a3bc_7 : Rule :=
  ⟨"全社会都", "本分句依上下文确定的适用主体", "", "尊重教师", .duty⟩
theorem rule_76e25cb8a3bc_7 (e : Evidence) :
    review check_76e25cb8a3bc_7 e = outcome check_76e25cb8a3bc_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_76e25cb8a3bc_7.context = .yes ∧ e.party check_76e25cb8a3bc_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76e25cb8a3bc_7.action = .yes ∧ qualification check_76e25cb8a3bc_7 e = .yes :=
  review_iff check_76e25cb8a3bc_7 e
example : tests check_76e25cb8a3bc_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第十四条（节选）　人口30万以上的县（市、区）应当建设一所独立的特殊教育学校；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_37f5db8a9828_14 : Rule :=
  ⟨"人口30万以上的县（市、区）", "本分句依上下文确定的适用主体", "", "建设一所独立的特殊教育学校", .duty⟩
theorem rule_37f5db8a9828_14 (e : Evidence) :
    review check_37f5db8a9828_14 e = outcome check_37f5db8a9828_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_37f5db8a9828_14.context = .yes ∧ e.party check_37f5db8a9828_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_37f5db8a9828_14.action = .yes ∧ qualification check_37f5db8a9828_14 e = .yes :=
  review_iff check_37f5db8a9828_14 e
example : tests check_37f5db8a9828_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第二十条（节选）　高危孕妇应当在有条件的医疗保健机构住院分娩。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9d360930a176_20 : Rule :=
  ⟨"高危孕妇", "本分句依上下文确定的适用主体", "", "在有条件的医疗保健机构住院分娩", .duty⟩
theorem rule_9d360930a176_20 (e : Evidence) :
    review check_9d360930a176_20 e = outcome check_9d360930a176_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d360930a176_20.context = .yes ∧ e.party check_9d360930a176_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d360930a176_20.action = .yes ∧ qualification check_9d360930a176_20 e = .yes :=
  review_iff check_9d360930a176_20 e
example : tests check_9d360930a176_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省《中华人民共和国气象法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813163953a1
原文节选
第十八条（节选）　县级以上地方人民政府应当将人工影响天气工作列入常备计划，加强当地云水资源开发利用和防灾减灾、生态环境保护中的人工影响天气工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d23a15aa40df_18 : Rule :=
  ⟨"县级以上地方人民政府", "县级以上地方人民政府", "", "将人工影响天气工作列入常备计划，加强当地云水资源开发利用和防灾减灾、生态环境保护中的人工影响天气工作", .duty⟩
theorem rule_d23a15aa40df_18 (e : Evidence) :
    review check_d23a15aa40df_18 e = outcome check_d23a15aa40df_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_d23a15aa40df_18.context = .yes ∧ e.party check_d23a15aa40df_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d23a15aa40df_18.action = .yes ∧ qualification check_d23a15aa40df_18 e = .yes :=
  review_iff check_d23a15aa40df_18 e
example : tests check_d23a15aa40df_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第二十八条（节选）　量水设施应当经有关检验机构鉴定合格。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_86573cdf3649_28 : Rule :=
  ⟨"量水设施", "量水设施", "", "经有关检验机构鉴定合格", .duty⟩
theorem rule_86573cdf3649_28 (e : Evidence) :
    review check_86573cdf3649_28 e = outcome check_86573cdf3649_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_86573cdf3649_28.context = .yes ∧ e.party check_86573cdf3649_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_86573cdf3649_28.action = .yes ∧ qualification check_86573cdf3649_28 e = .yes :=
  review_iff check_86573cdf3649_28 e
example : tests check_86573cdf3649_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第三十条（节选）　任何单位和个人不得向渔业水域排放、倾倒、弃置超过国家规定标准的污染物和废弃物。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9fa4ccb2e777_30 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "向渔业水域排放、倾倒、弃置超过国家规定标准的污染物和废弃物", .ban⟩
theorem rule_9fa4ccb2e777_30 (e : Evidence) :
    review check_9fa4ccb2e777_30 e = outcome check_9fa4ccb2e777_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fa4ccb2e777_30.context = .yes ∧ e.party check_9fa4ccb2e777_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fa4ccb2e777_30.action = .yes ∧ qualification check_9fa4ccb2e777_30 e = .yes :=
  review_iff check_9fa4ccb2e777_30 e
example : tests check_9fa4ccb2e777_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省《中华人民共和国节约能源法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c94f03d30e1c
原文节选
第二十五条（节选）　公共机构应当优先采购列入节能产品、设备政府采购清单中的产品、设备。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_085d916a94dc_25 : Rule :=
  ⟨"公共机构", "公共机构", "优先", "采购列入节能产品、设备政府采购清单中的产品、设备", .duty⟩
theorem rule_085d916a94dc_25 (e : Evidence) :
    review check_085d916a94dc_25 e = outcome check_085d916a94dc_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_085d916a94dc_25.context = .yes ∧ e.party check_085d916a94dc_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_085d916a94dc_25.action = .yes ∧ qualification check_085d916a94dc_25 e = .yes :=
  review_iff check_085d916a94dc_25 e
example : tests check_085d916a94dc_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《四川省《中华人民共和国草原法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7ae7ec4866
原文节选
第十九条（节选）　县级以上地方人民政府应当加强草原防灭火基础设施建设，所需经费由同级人民政府予以保障。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ab01a316147c_19 : Rule :=
  ⟨"县级以上地方人民政府", "县级以上地方人民政府", "", "加强草原防灭火基础设施建设，所需经费由同级人民政府予以保障", .duty⟩
theorem rule_ab01a316147c_19 (e : Evidence) :
    review check_ab01a316147c_19 e = outcome check_ab01a316147c_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab01a316147c_19.context = .yes ∧ e.party check_ab01a316147c_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab01a316147c_19.action = .yes ∧ qualification check_ab01a316147c_19 e = .yes :=
  review_iff check_ab01a316147c_19 e
example : tests check_ab01a316147c_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第十一条（节选）　教练车由公安机关交通管理部门审核并颁发教练车号牌，由交通运输主管部门审核并颁发道路运输证，并按照营运车辆进行管理，达到报废标准的，应当及时办理注销登记。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_89eb25c392be_11 : Rule :=
  ⟨"教练车由公安机关交通管理部门审核并颁发教练车号牌，由交通运输主管部门审核并颁发道路运输证，并按照营运车辆进行管理，达到报废标准的，", "本分句依上下文确定的适用主体", "及时", "办理注销登记", .duty⟩
theorem rule_89eb25c392be_11 (e : Evidence) :
    review check_89eb25c392be_11 e = outcome check_89eb25c392be_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_89eb25c392be_11.context = .yes ∧ e.party check_89eb25c392be_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89eb25c392be_11.action = .yes ∧ qualification check_89eb25c392be_11 e = .yes :=
  review_iff check_89eb25c392be_11 e
example : tests check_89eb25c392be_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第十五条（节选）　重型、中型载货汽车及其挂车，应当在车身侧面、尾部安装符合国家相关标准的防护装置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_89eb25c392be_15 : Rule :=
  ⟨"重型、中型载货汽车及其挂车，", "本分句依上下文确定的适用主体", "", "在车身侧面、尾部安装符合国家相关标准的防护装置", .duty⟩
theorem rule_89eb25c392be_15 (e : Evidence) :
    review check_89eb25c392be_15 e = outcome check_89eb25c392be_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_89eb25c392be_15.context = .yes ∧ e.party check_89eb25c392be_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89eb25c392be_15.action = .yes ∧ qualification check_89eb25c392be_15 e = .yes :=
  review_iff check_89eb25c392be_15 e
example : tests check_89eb25c392be_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第二十六条（节选）　规划、设计、建设和验收应当征求公安机关交通管理部门的意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_89eb25c392be_26 : Rule :=
  ⟨"规划、设计、建设和验收", "规划、设计、建设和验收", "", "征求公安机关交通管理部门的意见", .duty⟩
theorem rule_89eb25c392be_26 (e : Evidence) :
    review check_89eb25c392be_26 e = outcome check_89eb25c392be_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_89eb25c392be_26.context = .yes ∧ e.party check_89eb25c392be_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89eb25c392be_26.action = .yes ∧ qualification check_89eb25c392be_26 e = .yes :=
  review_iff check_89eb25c392be_26 e
example : tests check_89eb25c392be_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第三十二条（节选）　公安机关交通管理部门依法拖移机动车，应当在拖车现场设置明显标识，留下联系方式，并以其他方式同时告知车辆所有人或者管理人。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_89eb25c392be_32 : Rule :=
  ⟨"公安机关交通管理部门依法拖移机动车，", "本分句依上下文确定的适用主体", "", "在拖车现场设置明显标识，留下联系方式，并以其他方式同时告知车辆所有人或者管理人", .duty⟩
theorem rule_89eb25c392be_32 (e : Evidence) :
    review check_89eb25c392be_32 e = outcome check_89eb25c392be_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_89eb25c392be_32.context = .yes ∧ e.party check_89eb25c392be_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89eb25c392be_32.action = .yes ∧ qualification check_89eb25c392be_32 e = .yes :=
  review_iff check_89eb25c392be_32 e
example : tests check_89eb25c392be_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第四十四条（节选）　过往车辆驾驶人和乘车人、过往行人应当协助施救。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_89eb25c392be_44 : Rule :=
  ⟨"过往车辆驾驶人和乘车人、过往行人", "本分句依上下文确定的适用主体", "", "协助施救", .duty⟩
theorem rule_89eb25c392be_44 (e : Evidence) :
    review check_89eb25c392be_44 e = outcome check_89eb25c392be_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_89eb25c392be_44.context = .yes ∧ e.party check_89eb25c392be_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89eb25c392be_44.action = .yes ∧ qualification check_89eb25c392be_44 e = .yes :=
  review_iff check_89eb25c392be_44 e
example : tests check_89eb25c392be_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第四十九条（节选）　交通事故当事人各方应当在公安机关交通管理部门及其交通警察的主持下就受伤人员的抢救费、医疗费的预付及时进行协商。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_89eb25c392be_49 : Rule :=
  ⟨"交通事故当事人各方", "本分句依上下文确定的适用主体", "", "在公安机关交通管理部门及其交通警察的主持下就受伤人员的抢救费、医疗费的预付及时进行协商", .duty⟩
theorem rule_89eb25c392be_49 (e : Evidence) :
    review check_89eb25c392be_49 e = outcome check_89eb25c392be_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_89eb25c392be_49.context = .yes ∧ e.party check_89eb25c392be_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89eb25c392be_49.action = .yes ∧ qualification check_89eb25c392be_49 e = .yes :=
  review_iff check_89eb25c392be_49 e
example : tests check_89eb25c392be_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第五十六条（节选）　机动车交通事故责任强制保险全部赔偿限额以及分项赔偿限额，应当根据国家相关规定和保险合同条款依法审查确定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_89eb25c392be_56 : Rule :=
  ⟨"机动车交通事故责任强制保险全部赔偿限额以及分项赔偿限额，", "本分句依上下文确定的适用主体", "", "根据国家相关规定和保险合同条款依法审查确定", .duty⟩
theorem rule_89eb25c392be_56 (e : Evidence) :
    review check_89eb25c392be_56 e = outcome check_89eb25c392be_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_89eb25c392be_56.context = .yes ∧ e.party check_89eb25c392be_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89eb25c392be_56.action = .yes ∧ qualification check_89eb25c392be_56 e = .yes :=
  review_iff check_89eb25c392be_56 e
example : tests check_89eb25c392be_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
原文节选
第七条（节选）　任何组织和个人有权依法举报违反野生动物保护相关法律法规的行为。
前件合读与行使权利
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_03e2e02345c9_7 : Rule :=
  ⟨"任何组织和个人", "任何组织和个人", "依法", "举报违反野生动物保护相关法律法规的行为", .right⟩
theorem rule_03e2e02345c9_7 (e : Evidence) :
    review check_03e2e02345c9_7 e = outcome check_03e2e02345c9_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_03e2e02345c9_7.context = .yes ∧ e.party check_03e2e02345c9_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03e2e02345c9_7.action = .yes ∧ qualification check_03e2e02345c9_7 e = .yes :=
  review_iff check_03e2e02345c9_7 e
example : tests check_03e2e02345c9_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .unusedRight, .pending] := by rfl

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
原文节选
第十四条（节选）　野外观察、拍摄野生动物不得擅自投食、驱赶等，惊扰野生动物正常栖息。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_03e2e02345c9_14 : Rule :=
  ⟨"野外观察、拍摄野生动物", "本分句依上下文确定的适用主体", "擅自", "投食、驱赶等，惊扰野生动物正常栖息", .ban⟩
theorem rule_03e2e02345c9_14 (e : Evidence) :
    review check_03e2e02345c9_14 e = outcome check_03e2e02345c9_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_03e2e02345c9_14.context = .yes ∧ e.party check_03e2e02345c9_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03e2e02345c9_14.action = .yes ∧ qualification check_03e2e02345c9_14 e = .yes :=
  review_iff check_03e2e02345c9_14 e
example : tests check_03e2e02345c9_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
原文节选
第二十三条（节选）　省人民政府野生动物保护主管部门应当根据有重要生态、科学、社会价值的陆生野生动物和省重点保护野生动物的资源现状，确定猎捕野生动物种类、区域、数量，并实行年度猎捕量限额管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_03e2e02345c9_23 : Rule :=
  ⟨"省人民政府野生动物保护主管部门", "省人民政府野生动物保护主管部门", "", "根据有重要生态、科学、社会价值的陆生野生动物和省重点保护野生动物的资源现状，确定猎捕野生动物种类、区域、数量，并实行年度猎捕量限额管理", .duty⟩
theorem rule_03e2e02345c9_23 (e : Evidence) :
    review check_03e2e02345c9_23 e = outcome check_03e2e02345c9_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_03e2e02345c9_23.context = .yes ∧ e.party check_03e2e02345c9_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03e2e02345c9_23.action = .yes ∧ qualification check_03e2e02345c9_23 e = .yes :=
  review_iff check_03e2e02345c9_23 e
example : tests check_03e2e02345c9_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
原文节选
第三十七条（节选）　对野生动物及其栖息地保护管理工作不力、问题突出、公众反映强烈的地区，省人民政府野生动物保护主管部门可以约谈所在地的市、县级人民政府及其野生动物保护主管部门有关负责人，要求其采取措施限期整改。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_03e2e02345c9_37 : Rule :=
  ⟨"对野生动物及其栖息地保护管理工作不力、问题突出、公众反映强烈的地区", "省人民政府野生动物保护主管部门", "", "约谈所在地的市、县级人民政府及其野生动物保护主管部门有关负责人，要求其采取措施限期整改", .choice⟩
theorem rule_03e2e02345c9_37 (e : Evidence) :
    review check_03e2e02345c9_37 e = outcome check_03e2e02345c9_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_03e2e02345c9_37.context = .yes ∧ e.party check_03e2e02345c9_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03e2e02345c9_37.action = .yes ∧ qualification check_03e2e02345c9_37 e = .yes :=
  review_iff check_03e2e02345c9_37 e
example : tests check_03e2e02345c9_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152fd1e802f6c
原文节选
第十三条（节选）　依法举行的集会、游行、示威，主管机关应当派出人民警察维持交通秩序和社会秩序，以保障其顺利进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0e2e798f30d7_13 : Rule :=
  ⟨"依法举行的集会、游行、示威", "主管机关", "", "派出人民警察维持交通秩序和社会秩序，以保障其顺利进行", .duty⟩
theorem rule_0e2e798f30d7_13 (e : Evidence) :
    review check_0e2e798f30d7_13 e = outcome check_0e2e798f30d7_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e2e798f30d7_13.context = .yes ∧ e.party check_0e2e798f30d7_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e2e798f30d7_13.action = .yes ∧ qualification check_0e2e798f30d7_13 e = .yes :=
  review_iff check_0e2e798f30d7_13 e
example : tests check_0e2e798f30d7_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152fd1e802f6c
原文节选
第二十条（节选）　集会、游行、示威的负责人必须负责维持集会、游行、示威的秩序，指定参加集会、游行、示威人数五分之一以上的人员协助人民警察维持秩序，并严格防止非集会、游行、示威人员加入集会、游行、示威队伍。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0e2e798f30d7_20 : Rule :=
  ⟨"集会、游行、示威的负责人", "集会、游行、示威的负责人", "", "负责维持集会、游行、示威的秩序，指定参加集会、游行、示威人数五分之一以上的人员协助人民警察维持秩序，并严格防止非集会、游行、示威人员加入集会、游行、示威队伍", .duty⟩
theorem rule_0e2e798f30d7_20 (e : Evidence) :
    review check_0e2e798f30d7_20 e = outcome check_0e2e798f30d7_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e2e798f30d7_20.context = .yes ∧ e.party check_0e2e798f30d7_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e2e798f30d7_20.action = .yes ∧ qualification check_0e2e798f30d7_20 e = .yes :=
  review_iff check_0e2e798f30d7_20 e
example : tests check_0e2e798f30d7_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文节选
第三条（节选）　三星堆遗址的保护管理，应当坚持保护为主、抢救第一、合理利用、加强管理的方针，坚持文物本体保护与周边环境保护并重，统筹协调遗址保护与当地经济社会发展、民生改善的关系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_510d09dfe268_3 : Rule :=
  ⟨"三星堆遗址的保护管理，", "本分句依上下文确定的适用主体", "", "坚持保护为主、抢救第一、合理利用、加强管理的方针，坚持文物本体保护与周边环境保护并重，统筹协调遗址保护与当地经济社会发展、民生改善的关系", .duty⟩
theorem rule_510d09dfe268_3 (e : Evidence) :
    review check_510d09dfe268_3 e = outcome check_510d09dfe268_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_510d09dfe268_3.context = .yes ∧ e.party check_510d09dfe268_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_510d09dfe268_3.action = .yes ∧ qualification check_510d09dfe268_3 e = .yes :=
  review_iff check_510d09dfe268_3 e
example : tests check_510d09dfe268_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第三十四条（节选）　在世界遗产地内任何单位和个人不得非法引进、释放或者丢弃外来物种。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bd567fc22f64_34 : Rule :=
  ⟨"在世界遗产地内任何单位和个人", "在世界遗产地内任何单位和个人", "", "非法引进、释放或者丢弃外来物种", .ban⟩
theorem rule_bd567fc22f64_34 (e : Evidence) :
    review check_bd567fc22f64_34 e = outcome check_bd567fc22f64_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd567fc22f64_34.context = .yes ∧ e.party check_bd567fc22f64_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd567fc22f64_34.action = .yes ∧ qualification check_bd567fc22f64_34 e = .yes :=
  review_iff check_bd567fc22f64_34 e
example : tests check_bd567fc22f64_34 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第三十五条（节选）　世界遗产地应当使用环保车船和清洁能源。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bd567fc22f64_35 : Rule :=
  ⟨"世界遗产地", "本分句依上下文确定的适用主体", "", "使用环保车船和清洁能源", .duty⟩
theorem rule_bd567fc22f64_35 (e : Evidence) :
    review check_bd567fc22f64_35 e = outcome check_bd567fc22f64_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd567fc22f64_35.context = .yes ∧ e.party check_bd567fc22f64_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd567fc22f64_35.action = .yes ∧ qualification check_bd567fc22f64_35 e = .yes :=
  review_iff check_bd567fc22f64_35 e
example : tests check_bd567fc22f64_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第十六条（节选）　实行分级诊疗制度应当遵循中医药特点。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_269e820c5cf3_16 : Rule :=
  ⟨"实行分级诊疗制度", "实行分级诊疗制度", "", "遵循中医药特点", .duty⟩
theorem rule_269e820c5cf3_16 (e : Evidence) :
    review check_269e820c5cf3_16 e = outcome check_269e820c5cf3_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_269e820c5cf3_16.context = .yes ∧ e.party check_269e820c5cf3_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_269e820c5cf3_16.action = .yes ∧ qualification check_269e820c5cf3_16 e = .yes :=
  review_iff check_269e820c5cf3_16 e
example : tests check_269e820c5cf3_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第二条（节选）　凡在四川省行政区域内从事产品生产、销售活动的，必须遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cbb4cd943c9c_2 : Rule :=
  ⟨"凡在四川省行政区域内从事产品生产、销售活动的，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_cbb4cd943c9c_2 (e : Evidence) :
    review check_cbb4cd943c9c_2 e = outcome check_cbb4cd943c9c_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_cbb4cd943c9c_2.context = .yes ∧ e.party check_cbb4cd943c9c_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cbb4cd943c9c_2.action = .yes ∧ qualification check_cbb4cd943c9c_2 e = .yes :=
  review_iff check_cbb4cd943c9c_2 e
example : tests check_cbb4cd943c9c_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第十六条（节选）　行政执法人员对受检者合法的技术秘密、商业秘密应当保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cbb4cd943c9c_16 : Rule :=
  ⟨"行政执法人员对受检者合法的技术秘密、商业秘密", "本分句依上下文确定的适用主体", "", "保密", .duty⟩
theorem rule_cbb4cd943c9c_16 (e : Evidence) :
    review check_cbb4cd943c9c_16 e = outcome check_cbb4cd943c9c_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_cbb4cd943c9c_16.context = .yes ∧ e.party check_cbb4cd943c9c_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cbb4cd943c9c_16.action = .yes ∧ qualification check_cbb4cd943c9c_16 e = .yes :=
  review_iff check_cbb4cd943c9c_16 e
example : tests check_cbb4cd943c9c_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第十八条（节选）　行政执法部门查封或者扣押产品、物品，不得超过30日。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cbb4cd943c9c_18 : Rule :=
  ⟨"行政执法部门查封或者扣押产品、物品，", "本分句依上下文确定的适用主体", "", "超过30日", .ban⟩
theorem rule_cbb4cd943c9c_18 (e : Evidence) :
    review check_cbb4cd943c9c_18 e = outcome check_cbb4cd943c9c_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_cbb4cd943c9c_18.context = .yes ∧ e.party check_cbb4cd943c9c_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cbb4cd943c9c_18.action = .yes ∧ qualification check_cbb4cd943c9c_18 e = .yes :=
  review_iff check_cbb4cd943c9c_18 e
example : tests check_cbb4cd943c9c_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第二十一条（节选）　其他任何单位和个人均不得擅自制定行政性、事业性收费项目、标准和扩大收费范围、提高收费标准。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b18bf3acba7a_21 : Rule :=
  ⟨"其他任何单位和个人均", "本分句依上下文确定的适用主体", "擅自", "制定行政性、事业性收费项目、标准和扩大收费范围、提高收费标准", .ban⟩
theorem rule_b18bf3acba7a_21 (e : Evidence) :
    review check_b18bf3acba7a_21 e = outcome check_b18bf3acba7a_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_b18bf3acba7a_21.context = .yes ∧ e.party check_b18bf3acba7a_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b18bf3acba7a_21.action = .yes ∧ qualification check_b18bf3acba7a_21 e = .yes :=
  review_iff check_b18bf3acba7a_21 e
example : tests check_b18bf3acba7a_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《四川省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601734c16c8eb1b45
原文节选
第十六条（节选）　有关国家机关处理涉嫌违法犯罪的企业经营者，采取限制人身自由强制措施的，在不影响案件查办的前提下，应当允许涉案经营者依照法律、法规或者企业章程的相关规定，临时委托他人代为行使经营权。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_858059421c4d_16 : Rule :=
  ⟨"有关国家机关处理涉嫌违法犯罪的企业经营者，采取限制人身自由强制措施的，在不影响案件查办的前提下，", "本分句依上下文确定的适用主体", "", "允许涉案经营者依照法律、法规或者企业章程的相关规定，临时委托他人代为行使经营权", .duty⟩
theorem rule_858059421c4d_16 (e : Evidence) :
    review check_858059421c4d_16 e = outcome check_858059421c4d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_858059421c4d_16.context = .yes ∧ e.party check_858059421c4d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_858059421c4d_16.action = .yes ∧ qualification check_858059421c4d_16 e = .yes :=
  review_iff check_858059421c4d_16 e
example : tests check_858059421c4d_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省企业技术创新条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823f8fe6624
原文节选
第十条（节选）　企业与知悉技术秘密的员工可以依法在劳动合同中约定保密条款或者单独签订保密合同，明确相互的权利、义务。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6672fb9fa0a5_10 : Rule :=
  ⟨"企业与知悉技术秘密的员工", "本分句依上下文确定的适用主体", "依法", "在劳动合同中约定保密条款或者单独签订保密合同，明确相互的权利、义务", .choice⟩
theorem rule_6672fb9fa0a5_10 (e : Evidence) :
    review check_6672fb9fa0a5_10 e = outcome check_6672fb9fa0a5_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_6672fb9fa0a5_10.context = .yes ∧ e.party check_6672fb9fa0a5_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6672fb9fa0a5_10.action = .yes ∧ qualification check_6672fb9fa0a5_10 e = .yes :=
  review_iff check_6672fb9fa0a5_10 e
example : tests check_6672fb9fa0a5_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文节选
第二十九条（节选）　县（市、区）人民政府及其有关部门应当开展传统村落灾害的隐患排查、监测预警、预防治理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2faf9ab3acd2_29 : Rule :=
  ⟨"县（市、区）人民政府及其有关部门", "县（市、区）人民政府及其有关部门", "", "开展传统村落灾害的隐患排查、监测预警、预防治理工作", .duty⟩
theorem rule_2faf9ab3acd2_29 (e : Evidence) :
    review check_2faf9ab3acd2_29 e = outcome check_2faf9ab3acd2_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_2faf9ab3acd2_29.context = .yes ∧ e.party check_2faf9ab3acd2_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2faf9ab3acd2_29.action = .yes ∧ qualification check_2faf9ab3acd2_29 e = .yes :=
  review_iff check_2faf9ab3acd2_29 e
example : tests check_2faf9ab3acd2_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第四十二条（节选）　公共体育场馆应当配备自动体外除颤器；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f25451725166_42 : Rule :=
  ⟨"公共体育场馆", "本分句依上下文确定的适用主体", "", "配备自动体外除颤器", .duty⟩
theorem rule_f25451725166_42 (e : Evidence) :
    review check_f25451725166_42 e = outcome check_f25451725166_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_f25451725166_42.context = .yes ∧ e.party check_f25451725166_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f25451725166_42.action = .yes ∧ qualification check_f25451725166_42 e = .yes :=
  review_iff check_f25451725166_42 e
example : tests check_f25451725166_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第二十一条（节选）　基层供销合作社可以从当年盈余中提取公积金，用于弥补亏损、扩大生产经营或者转为社员出资等，具体办法由章程规定或者社员大会决定。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cb02cc99a150_21 : Rule :=
  ⟨"基层供销合作社", "本分句依上下文确定的适用主体", "", "从当年盈余中提取公积金，用于弥补亏损、扩大生产经营或者转为社员出资等，具体办法由章程规定或者社员大会决定", .choice⟩
theorem rule_cb02cc99a150_21 (e : Evidence) :
    review check_cb02cc99a150_21 e = outcome check_cb02cc99a150_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb02cc99a150_21.context = .yes ∧ e.party check_cb02cc99a150_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb02cc99a150_21.action = .yes ∧ qualification check_cb02cc99a150_21 e = .yes :=
  review_iff check_cb02cc99a150_21 e
example : tests check_cb02cc99a150_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省保护和奖励见义勇为条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74bd177105e6
原文节选
第十九条（节选）　对见义勇为人员及其家属，公安机关等部门应当采取有效措施予以保护，防止打击报复。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4596a561c399_19 : Rule :=
  ⟨"对见义勇为人员及其家属", "公安机关等部门", "", "采取有效措施予以保护，防止打击报复", .duty⟩
theorem rule_4596a561c399_19 (e : Evidence) :
    review check_4596a561c399_19 e = outcome check_4596a561c399_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_4596a561c399_19.context = .yes ∧ e.party check_4596a561c399_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4596a561c399_19.action = .yes ∧ qualification check_4596a561c399_19 e = .yes :=
  review_iff check_4596a561c399_19 e
example : tests check_4596a561c399_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第三十五条（节选）　经营国家确认的具有危险性的体育项目应当实行并达到国家、行业、地方强制性标准的要求，配备具有国家规定的从业资格的人员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b9927828a38e_35 : Rule :=
  ⟨"经营国家确认的具有危险性的体育项目", "经营国家确认的具有危险性的体育项目", "", "实行并达到国家、行业、地方强制性标准的要求，配备具有国家规定的从业资格的人员", .duty⟩
theorem rule_b9927828a38e_35 (e : Evidence) :
    review check_b9927828a38e_35 e = outcome check_b9927828a38e_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9927828a38e_35.context = .yes ∧ e.party check_b9927828a38e_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9927828a38e_35.action = .yes ∧ qualification check_b9927828a38e_35 e = .yes :=
  review_iff check_b9927828a38e_35 e
example : tests check_b9927828a38e_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省公民献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288228a73b41
原文节选
第十二条（节选）　设立血站必须经省以上卫生行政部门按国家有关规定审批，符合条件的发给采供血许可证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ca6aba71fa52_12 : Rule :=
  ⟨"设立血站", "本分句依上下文确定的适用主体", "", "经省以上卫生行政部门按国家有关规定审批，符合条件的发给采供血许可证", .duty⟩
theorem rule_ca6aba71fa52_12 (e : Evidence) :
    review check_ca6aba71fa52_12 e = outcome check_ca6aba71fa52_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca6aba71fa52_12.context = .yes ∧ e.party check_ca6aba71fa52_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca6aba71fa52_12.action = .yes ∧ qualification check_ca6aba71fa52_12 e = .yes :=
  review_iff check_ca6aba71fa52_12 e
example : tests check_ca6aba71fa52_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24e44aaf72c2
原文节选
第三十条（节选）　单位对内部审计发现的重大违纪违法问题线索，应当按照管辖权限依法依规及时移送纪检监察机关、司法机关。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d6cd9254226c_30 : Rule :=
  ⟨"单位对内部审计发现的重大违纪违法问题线索，", "本分句依上下文确定的适用主体", "", "按照管辖权限依法依规及时移送纪检监察机关、司法机关", .duty⟩
theorem rule_d6cd9254226c_30 (e : Evidence) :
    review check_d6cd9254226c_30 e = outcome check_d6cd9254226c_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_d6cd9254226c_30.context = .yes ∧ e.party check_d6cd9254226c_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d6cd9254226c_30.action = .yes ∧ qualification check_d6cd9254226c_30 e = .yes :=
  review_iff check_d6cd9254226c_30 e
example : tests check_d6cd9254226c_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861
原文节选
第九条（节选）　省人民政府经济和信息化、教育、科技、财政、农业农村等部门应当支持建立完善产、学、研、推、用深度融合的农业机械化技术创新体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bd4995be051a_9 : Rule :=
  ⟨"省人民政府经济和信息化、教育、科技、财政、农业农村等部门", "省人民政府经济和信息化、教育、科技、财政、农业农村等部门", "", "支持建立完善产、学、研、推、用深度融合的农业机械化技术创新体系", .duty⟩
theorem rule_bd4995be051a_9 (e : Evidence) :
    review check_bd4995be051a_9 e = outcome check_bd4995be051a_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd4995be051a_9.context = .yes ∧ e.party check_bd4995be051a_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd4995be051a_9.action = .yes ∧ qualification check_bd4995be051a_9 e = .yes :=
  review_iff check_bd4995be051a_9 e
example : tests check_bd4995be051a_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861
原文节选
第四十五条（节选）　农业机械操作人员在作业前，应当对农业机械进行安全查验；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bd4995be051a_45 : Rule :=
  ⟨"农业机械操作人员在作业前，", "本分句依上下文确定的适用主体", "", "对农业机械进行安全查验", .duty⟩
theorem rule_bd4995be051a_45 (e : Evidence) :
    review check_bd4995be051a_45 e = outcome check_bd4995be051a_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd4995be051a_45.context = .yes ∧ e.party check_bd4995be051a_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd4995be051a_45.action = .yes ∧ qualification check_bd4995be051a_45 e = .yes :=
  review_iff check_bd4995be051a_45 e
example : tests check_bd4995be051a_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164361906ef75bd
原文节选
第十二条（节选）　属于同一适宜生态区的其他省、自治区、直辖市审定的主要农作物品种，引种到本省的，引种者应当报省人民政府农业主管部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8eec834cef52_12 : Rule :=
  ⟨"属于同一适宜生态区的其他省、自治区、直辖市审定的主要农作物品种，引种到本省的，引种者", "本分句依上下文确定的适用主体", "", "报省人民政府农业主管部门备案", .duty⟩
theorem rule_8eec834cef52_12 (e : Evidence) :
    review check_8eec834cef52_12 e = outcome check_8eec834cef52_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_8eec834cef52_12.context = .yes ∧ e.party check_8eec834cef52_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8eec834cef52_12.action = .yes ∧ qualification check_8eec834cef52_12 e = .yes :=
  review_iff check_8eec834cef52_12 e
example : tests check_8eec834cef52_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第二十一条（节选）　新建、改建农村公路应当将交通安全、防护、排水等附属设施与主体工程同步设计、同步建设、同步使用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a98e25c936a4_21 : Rule :=
  ⟨"新建、改建农村公路", "本分句依上下文确定的适用主体", "", "将交通安全、防护、排水等附属设施与主体工程同步设计、同步建设、同步使用", .duty⟩
theorem rule_a98e25c936a4_21 (e : Evidence) :
    review check_a98e25c936a4_21 e = outcome check_a98e25c936a4_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_a98e25c936a4_21.context = .yes ∧ e.party check_a98e25c936a4_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a98e25c936a4_21.action = .yes ∧ qualification check_a98e25c936a4_21 e = .yes :=
  review_iff check_a98e25c936a4_21 e
example : tests check_a98e25c936a4_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第四十条（节选）　农村公路养护应当遵循预防为主、防治结合、全面养护、保障畅通的原则，坚持专业养护与群众养护、日常养护与集中养护相结合，推进农村公路养护规范化、专业化、机械化、市场化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a98e25c936a4_40 : Rule :=
  ⟨"农村公路养护", "本分句依上下文确定的适用主体", "", "遵循预防为主、防治结合、全面养护、保障畅通的原则，坚持专业养护与群众养护、日常养护与集中养护相结合，推进农村公路养护规范化、专业化、机械化、市场化", .duty⟩
theorem rule_a98e25c936a4_40 (e : Evidence) :
    review check_a98e25c936a4_40 e = outcome check_a98e25c936a4_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_a98e25c936a4_40.context = .yes ∧ e.party check_a98e25c936a4_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a98e25c936a4_40.action = .yes ∧ qualification check_a98e25c936a4_40 e = .yes :=
  review_iff check_a98e25c936a4_40 e
example : tests check_a98e25c936a4_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省农药管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe0bd062551b
原文节选
第九条（节选）　农药生产企业、新农药研制者应当依照规定申请农药登记，提交相应的登记申请资料。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_feb8921bf9fd_9 : Rule :=
  ⟨"农药生产企业、新农药研制者", "本分句依上下文确定的适用主体", "", "依照规定申请农药登记，提交相应的登记申请资料", .duty⟩
theorem rule_feb8921bf9fd_9 (e : Evidence) :
    review check_feb8921bf9fd_9 e = outcome check_feb8921bf9fd_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_feb8921bf9fd_9.context = .yes ∧ e.party check_feb8921bf9fd_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_feb8921bf9fd_9.action = .yes ∧ qualification check_feb8921bf9fd_9 e = .yes :=
  review_iff check_feb8921bf9fd_9 e
example : tests check_feb8921bf9fd_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省农药管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe0bd062551b
原文节选
第十三条（节选）　农药生产应当符合国家、省有关产业政策。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_feb8921bf9fd_13 : Rule :=
  ⟨"农药生产", "本分句依上下文确定的适用主体", "", "符合国家、省有关产业政策", .duty⟩
theorem rule_feb8921bf9fd_13 (e : Evidence) :
    review check_feb8921bf9fd_13 e = outcome check_feb8921bf9fd_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_feb8921bf9fd_13.context = .yes ∧ e.party check_feb8921bf9fd_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_feb8921bf9fd_13.action = .yes ∧ qualification check_feb8921bf9fd_13 e = .yes :=
  review_iff check_feb8921bf9fd_13 e
example : tests check_feb8921bf9fd_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省农药管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe0bd062551b
原文节选
第十四条（节选）　从事农药生产，应当具备国家规定的条件，并向省农业农村主管部门申请取得农药生产许可证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_feb8921bf9fd_14 : Rule :=
  ⟨"从事农药生产，", "本分句依上下文确定的适用主体", "", "具备国家规定的条件，并向省农业农村主管部门申请取得农药生产许可证", .duty⟩
theorem rule_feb8921bf9fd_14 (e : Evidence) :
    review check_feb8921bf9fd_14 e = outcome check_feb8921bf9fd_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_feb8921bf9fd_14.context = .yes ∧ e.party check_feb8921bf9fd_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_feb8921bf9fd_14.action = .yes ∧ qualification check_feb8921bf9fd_14 e = .yes :=
  review_iff check_feb8921bf9fd_14 e
example : tests check_feb8921bf9fd_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省农药管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe0bd062551b
原文节选
第二十一条（节选）　农药经营者采购农药应当查验产品包装、标签、质量检验合格证以及有关许可证明；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_feb8921bf9fd_21 : Rule :=
  ⟨"农药经营者采购农药", "本分句依上下文确定的适用主体", "", "查验产品包装、标签、质量检验合格证以及有关许可证明", .duty⟩
theorem rule_feb8921bf9fd_21 (e : Evidence) :
    review check_feb8921bf9fd_21 e = outcome check_feb8921bf9fd_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_feb8921bf9fd_21.context = .yes ∧ e.party check_feb8921bf9fd_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_feb8921bf9fd_21.action = .yes ∧ qualification check_feb8921bf9fd_21 e = .yes :=
  review_iff check_feb8921bf9fd_21 e
example : tests check_feb8921bf9fd_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省农药管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe0bd062551b
原文节选
第二十九条（节选）　标签标注安全间隔期的农药，在农产品收获前应当按照安全间隔期的要求停止使用；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_feb8921bf9fd_29 : Rule :=
  ⟨"标签标注安全间隔期的农药，在农产品收获前", "本分句依上下文确定的适用主体", "", "按照安全间隔期的要求停止使用", .duty⟩
theorem rule_feb8921bf9fd_29 (e : Evidence) :
    review check_feb8921bf9fd_29 e = outcome check_feb8921bf9fd_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_feb8921bf9fd_29.context = .yes ∧ e.party check_feb8921bf9fd_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_feb8921bf9fd_29.action = .yes ∧ qualification check_feb8921bf9fd_29 e = .yes :=
  review_iff check_feb8921bf9fd_29 e
example : tests check_feb8921bf9fd_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省农药管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe0bd062551b
原文节选
第三十六条（节选）　县级以上地方人民政府农业农村主管部门、市场监督管理部门应当按照各自职责开展食用农产品农药残留的监督抽查，加强信息共享，对列入农产品质量安全追溯目录的实施追溯管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_feb8921bf9fd_36 : Rule :=
  ⟨"县级以上地方人民政府农业农村主管部门、市场监督管理部门", "县级以上地方人民政府农业农村主管部门、市场监督管理部门", "", "按照各自职责开展食用农产品农药残留的监督抽查，加强信息共享，对列入农产品质量安全追溯目录的实施追溯管理", .duty⟩
theorem rule_feb8921bf9fd_36 (e : Evidence) :
    review check_feb8921bf9fd_36 e = outcome check_feb8921bf9fd_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_feb8921bf9fd_36.context = .yes ∧ e.party check_feb8921bf9fd_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_feb8921bf9fd_36.action = .yes ∧ qualification check_feb8921bf9fd_36 e = .yes :=
  review_iff check_feb8921bf9fd_36 e
example : tests check_feb8921bf9fd_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第二十一条（节选）　变更设置医疗机构批准书中核准的医疗机构类别、级别、规模、选址和诊疗科目，应当重新申请办理设置审批手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c250768a7f1e_21 : Rule :=
  ⟨"变更设置医疗机构批准书中核准的医疗机构类别、级别、规模、选址和诊疗科目，", "本分句依上下文确定的适用主体", "", "重新申请办理设置审批手续", .duty⟩
theorem rule_c250768a7f1e_21 (e : Evidence) :
    review check_c250768a7f1e_21 e = outcome check_c250768a7f1e_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_c250768a7f1e_21.context = .yes ∧ e.party check_c250768a7f1e_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c250768a7f1e_21.action = .yes ∧ qualification check_c250768a7f1e_21 e = .yes :=
  review_iff check_c250768a7f1e_21 e
example : tests check_c250768a7f1e_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第二十二条（节选）　医疗机构执业，应当向县级以上地方人民政府卫生健康主管部门进行登记，领取医疗机构执业许可证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c250768a7f1e_22 : Rule :=
  ⟨"医疗机构执业，", "本分句依上下文确定的适用主体", "", "向县级以上地方人民政府卫生健康主管部门进行登记，领取医疗机构执业许可证", .duty⟩
theorem rule_c250768a7f1e_22 (e : Evidence) :
    review check_c250768a7f1e_22 e = outcome check_c250768a7f1e_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_c250768a7f1e_22.context = .yes ∧ e.party check_c250768a7f1e_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c250768a7f1e_22.action = .yes ∧ qualification check_c250768a7f1e_22 e = .yes :=
  review_iff check_c250768a7f1e_22 e
example : tests check_c250768a7f1e_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第二十四条（节选）　医疗机构改变名称、场所、主要负责人、诊疗科目、床位，应当向原登记机关办理变更登记或者向原备案机关备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c250768a7f1e_24 : Rule :=
  ⟨"医疗机构改变名称、场所、主要负责人、诊疗科目、床位，", "本分句依上下文确定的适用主体", "", "向原登记机关办理变更登记或者向原备案机关备案", .duty⟩
theorem rule_c250768a7f1e_24 (e : Evidence) :
    review check_c250768a7f1e_24 e = outcome check_c250768a7f1e_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_c250768a7f1e_24.context = .yes ∧ e.party check_c250768a7f1e_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c250768a7f1e_24.action = .yes ∧ qualification check_c250768a7f1e_24 e = .yes :=
  review_iff check_c250768a7f1e_24 e
example : tests check_c250768a7f1e_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第三十四条（节选）　医疗机构开展智能化服务，应当充分兼顾老年人、残疾人等特殊人群需求，简化服务流程，通过语音引导、人工咨询等方式为特殊人群享用智能化服务提供便利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c250768a7f1e_34 : Rule :=
  ⟨"医疗机构开展智能化服务，", "本分句依上下文确定的适用主体", "", "充分兼顾老年人、残疾人等特殊人群需求，简化服务流程，通过语音引导、人工咨询等方式为特殊人群享用智能化服务提供便利", .duty⟩
theorem rule_c250768a7f1e_34 (e : Evidence) :
    review check_c250768a7f1e_34 e = outcome check_c250768a7f1e_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_c250768a7f1e_34.context = .yes ∧ e.party check_c250768a7f1e_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c250768a7f1e_34.action = .yes ∧ qualification check_c250768a7f1e_34 e = .yes :=
  review_iff check_c250768a7f1e_34 e
example : tests check_c250768a7f1e_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第四十一条（节选）　医疗机构附设药柜、药房的，应当按照审批登记机关核准的范围、品种和数量配备。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c250768a7f1e_41 : Rule :=
  ⟨"医疗机构附设药柜、药房的，", "本分句依上下文确定的适用主体", "", "按照审批登记机关核准的范围、品种和数量配备", .duty⟩
theorem rule_c250768a7f1e_41 (e : Evidence) :
    review check_c250768a7f1e_41 e = outcome check_c250768a7f1e_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_c250768a7f1e_41.context = .yes ∧ e.party check_c250768a7f1e_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c250768a7f1e_41.action = .yes ∧ qualification check_c250768a7f1e_41 e = .yes :=
  review_iff check_c250768a7f1e_41 e
example : tests check_c250768a7f1e_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第四十六条（节选）　医疗机构发布医疗广告，应当在发布前申请医疗广告审查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c250768a7f1e_46 : Rule :=
  ⟨"医疗机构发布医疗广告，", "本分句依上下文确定的适用主体", "", "在发布前申请医疗广告审查", .duty⟩
theorem rule_c250768a7f1e_46 (e : Evidence) :
    review check_c250768a7f1e_46 e = outcome check_c250768a7f1e_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_c250768a7f1e_46.context = .yes ∧ e.party check_c250768a7f1e_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c250768a7f1e_46.action = .yes ∧ qualification check_c250768a7f1e_46 e = .yes :=
  review_iff check_c250768a7f1e_46 e
example : tests check_c250768a7f1e_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省古籍保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24d140007c4d
原文节选
第三条（节选）　古籍的保护利用应当以社会主义核心价值观为引领，贯彻保护为主、抢救第一、合理利用、加强管理的方针，坚持守正创新、古为今用、推陈出新、服务当代、面向未来。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6e8a1f28d88d_3 : Rule :=
  ⟨"古籍的保护利用", "本分句依上下文确定的适用主体", "", "以社会主义核心价值观为引领，贯彻保护为主、抢救第一、合理利用、加强管理的方针，坚持守正创新、古为今用、推陈出新、服务当代、面向未来", .duty⟩
theorem rule_6e8a1f28d88d_3 (e : Evidence) :
    review check_6e8a1f28d88d_3 e = outcome check_6e8a1f28d88d_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_6e8a1f28d88d_3.context = .yes ∧ e.party check_6e8a1f28d88d_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6e8a1f28d88d_3.action = .yes ∧ qualification check_6e8a1f28d88d_3 e = .yes :=
  review_iff check_6e8a1f28d88d_3 e
example : tests check_6e8a1f28d88d_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第九条（节选）　个人不得申请登记司法鉴定机构。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7268988f6dfc_9 : Rule :=
  ⟨"个人", "个人", "", "申请登记司法鉴定机构", .ban⟩
theorem rule_7268988f6dfc_9 (e : Evidence) :
    review check_7268988f6dfc_9 e = outcome check_7268988f6dfc_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_7268988f6dfc_9.context = .yes ∧ e.party check_7268988f6dfc_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7268988f6dfc_9.action = .yes ∧ qualification check_7268988f6dfc_9 e = .yes :=
  review_iff check_7268988f6dfc_9 e
example : tests check_7268988f6dfc_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第三十条（节选）　需要耗损鉴定材料的，应当征得委托人同意；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7268988f6dfc_30 : Rule :=
  ⟨"需要耗损鉴定材料的，", "本分句依上下文确定的适用主体", "", "征得委托人同意", .duty⟩
theorem rule_7268988f6dfc_30 (e : Evidence) :
    review check_7268988f6dfc_30 e = outcome check_7268988f6dfc_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_7268988f6dfc_30.context = .yes ∧ e.party check_7268988f6dfc_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7268988f6dfc_30.action = .yes ∧ qualification check_7268988f6dfc_30 e = .yes :=
  review_iff check_7268988f6dfc_30 e
example : tests check_7268988f6dfc_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第四十六条（节选）　司法鉴定许可证、司法鉴定人执业证不得涂改、出借、出租、转让。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7268988f6dfc_46 : Rule :=
  ⟨"司法鉴定许可证、司法鉴定人执业证", "本分句依上下文确定的适用主体", "", "涂改、出借、出租、转让", .ban⟩
theorem rule_7268988f6dfc_46 (e : Evidence) :
    review check_7268988f6dfc_46 e = outcome check_7268988f6dfc_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_7268988f6dfc_46.context = .yes ∧ e.party check_7268988f6dfc_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7268988f6dfc_46.action = .yes ∧ qualification check_7268988f6dfc_46 e = .yes :=
  review_iff check_7268988f6dfc_46 e
example : tests check_7268988f6dfc_46 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第八十九条（节选）　嘉陵江流域县级以上地方人民政府及其有关部门在编制涉及嘉陵江流域相关专项规划时，应当严格落实国家有关规划和管控要求，加强与相邻省、直辖市同级人民政府的沟通和协商，做好相关规划目标的协调统一和规划措施的相互衔接。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2776517efd7d_89 : Rule :=
  ⟨"嘉陵江流域县级以上地方人民政府及其有关部门在编制涉及嘉陵江流域相关专项规划时，", "本分句依上下文确定的适用主体", "", "严格落实国家有关规划和管控要求，加强与相邻省、直辖市同级人民政府的沟通和协商，做好相关规划目标的协调统一和规划措施的相互衔接", .duty⟩
theorem rule_2776517efd7d_89 (e : Evidence) :
    review check_2776517efd7d_89 e = outcome check_2776517efd7d_89.mode true ↔ e.sameEvent = true ∧
    e.applies check_2776517efd7d_89.context = .yes ∧ e.party check_2776517efd7d_89.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2776517efd7d_89.action = .yes ∧ qualification check_2776517efd7d_89 e = .yes :=
  review_iff check_2776517efd7d_89 e
example : tests check_2776517efd7d_89 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第三十三条（节选）　产生农业固体废物的单位和其他生产经营者，应当对秸秆、废弃农用薄膜和灌溉器材、化肥和农药包装废弃物等农业固体废物进行分类收集、综合利用，或者交由具备处置能力的单位进行无害化处置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4c3f3d7c25e8_33 : Rule :=
  ⟨"产生农业固体废物的单位和其他生产经营者，", "本分句依上下文确定的适用主体", "", "对秸秆、废弃农用薄膜和灌溉器材、化肥和农药包装废弃物等农业固体废物进行分类收集、综合利用，或者交由具备处置能力的单位进行无害化处置", .duty⟩
theorem rule_4c3f3d7c25e8_33 (e : Evidence) :
    review check_4c3f3d7c25e8_33 e = outcome check_4c3f3d7c25e8_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c3f3d7c25e8_33.context = .yes ∧ e.party check_4c3f3d7c25e8_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c3f3d7c25e8_33.action = .yes ∧ qualification check_4c3f3d7c25e8_33 e = .yes :=
  review_iff check_4c3f3d7c25e8_33 e
example : tests check_4c3f3d7c25e8_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第四十四条（节选）　鼓励石油、化工、金属冶炼行业等工业企业建设危险废物自行利用、处置设施，其设施设备、技术工艺及污染防治应当达到国家和省危险废物利用、处置技术要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4c3f3d7c25e8_44 : Rule :=
  ⟨"鼓励石油、化工、金属冶炼行业等工业企业建设危险废物自行利用、处置设施，其设施设备、技术工艺及污染防治", "本分句依上下文确定的适用主体", "", "达到国家和省危险废物利用、处置技术要求", .duty⟩
theorem rule_4c3f3d7c25e8_44 (e : Evidence) :
    review check_4c3f3d7c25e8_44 e = outcome check_4c3f3d7c25e8_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c3f3d7c25e8_44.context = .yes ∧ e.party check_4c3f3d7c25e8_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c3f3d7c25e8_44.action = .yes ∧ qualification check_4c3f3d7c25e8_44 e = .yes :=
  review_iff check_4c3f3d7c25e8_44 e
example : tests check_4c3f3d7c25e8_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第四十九条（节选）　产生、收集、贮存、运输、利用、处置危险废物的单位，应当依法制定意外事故的防范措施和应急预案，向所在地生态环境主管部门和其他负有固体废物污染防治监督管理职责的部门备案，并按照规定开展应急演练。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4c3f3d7c25e8_49 : Rule :=
  ⟨"产生、收集、贮存、运输、利用、处置危险废物的单位，", "本分句依上下文确定的适用主体", "依法", "制定意外事故的防范措施和应急预案，向所在地生态环境主管部门和其他负有固体废物污染防治监督管理职责的部门备案，并按照规定开展应急演练", .duty⟩
theorem rule_4c3f3d7c25e8_49 (e : Evidence) :
    review check_4c3f3d7c25e8_49 e = outcome check_4c3f3d7c25e8_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c3f3d7c25e8_49.context = .yes ∧ e.party check_4c3f3d7c25e8_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c3f3d7c25e8_49.action = .yes ∧ qualification check_4c3f3d7c25e8_49 e = .yes :=
  review_iff check_4c3f3d7c25e8_49 e
example : tests check_4c3f3d7c25e8_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第十七条（节选）　对潜在投标人的资格审查条件和评审标准应当公开。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_14484e8f536d_17 : Rule :=
  ⟨"对潜在投标人的资格审查条件和评审标准", "对潜在投标人的资格审查条件和评审标准", "", "公开", .duty⟩
theorem rule_14484e8f536d_17 (e : Evidence) :
    review check_14484e8f536d_17 e = outcome check_14484e8f536d_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_14484e8f536d_17.context = .yes ∧ e.party check_14484e8f536d_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14484e8f536d_17.action = .yes ∧ qualification check_14484e8f536d_17 e = .yes :=
  review_iff check_14484e8f536d_17 e
example : tests check_14484e8f536d_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第二十九条（节选）　县级以上地方人民政府农业农村、林业草原主管部门应当开展农用地土壤污染防治宣传和技术培训活动，扶持农业生产专业化服务，指导农业生产者合理使用农药、兽药、肥料、饲料、饲料添加剂、农用薄膜等农业投入品，控制使用量和使用范围。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bc2c28dcaf05_29 : Rule :=
  ⟨"县级以上地方人民政府农业农村、林业草原主管部门", "县级以上地方人民政府农业农村、林业草原主管部门", "", "开展农用地土壤污染防治宣传和技术培训活动，扶持农业生产专业化服务，指导农业生产者合理使用农药、兽药、肥料、饲料、饲料添加剂、农用薄膜等农业投入品，控制使用量和使用范围", .duty⟩
theorem rule_bc2c28dcaf05_29 (e : Evidence) :
    review check_bc2c28dcaf05_29 e = outcome check_bc2c28dcaf05_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc2c28dcaf05_29.context = .yes ∧ e.party check_bc2c28dcaf05_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc2c28dcaf05_29.action = .yes ∧ qualification check_bc2c28dcaf05_29 e = .yes :=
  review_iff check_bc2c28dcaf05_29 e
example : tests check_bc2c28dcaf05_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第二十八条（节选）　县（市、区）人民政府应当组织有关部门及时采取工程治理或者搬迁避让措施，保障地质灾害危险区内居民的生命和财产安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8e7ec063d542_28 : Rule :=
  ⟨"县（市、区）人民政府", "县（市、区）人民政府", "", "组织有关部门及时采取工程治理或者搬迁避让措施，保障地质灾害危险区内居民的生命和财产安全", .duty⟩
theorem rule_8e7ec063d542_28 (e : Evidence) :
    review check_8e7ec063d542_28 e = outcome check_8e7ec063d542_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_8e7ec063d542_28.context = .yes ∧ e.party check_8e7ec063d542_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8e7ec063d542_28.action = .yes ∧ qualification check_8e7ec063d542_28 e = .yes :=
  review_iff check_8e7ec063d542_28 e
example : tests check_8e7ec063d542_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第三十六条（节选）　政府投资的地质灾害治理工程项目，除抢险救灾应急治理工程外，应当通过招标投标、政府采购等方式依法确定勘查、设计、施工、监理单位。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8e7ec063d542_36 : Rule :=
  ⟨"政府投资的地质灾害治理工程项目，除抢险救灾应急治理工程外，", "本分句依上下文确定的适用主体", "", "通过招标投标、政府采购等方式依法确定勘查、设计、施工、监理单位", .duty⟩
theorem rule_8e7ec063d542_36 (e : Evidence) :
    review check_8e7ec063d542_36 e = outcome check_8e7ec063d542_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_8e7ec063d542_36.context = .yes ∧ e.party check_8e7ec063d542_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8e7ec063d542_36.action = .yes ∧ qualification check_8e7ec063d542_36 e = .yes :=
  review_iff check_8e7ec063d542_36 e
example : tests check_8e7ec063d542_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第二十七条（节选）　城乡规划批准前，审批机关应当组织专家和有关部门或者委托具有相应资质的技术机构进行审查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8797dac80494_27 : Rule :=
  ⟨"城乡规划批准前", "审批机关", "", "组织专家和有关部门或者委托具有相应资质的技术机构进行审查", .duty⟩
theorem rule_8797dac80494_27 (e : Evidence) :
    review check_8797dac80494_27 e = outcome check_8797dac80494_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_8797dac80494_27.context = .yes ∧ e.party check_8797dac80494_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8797dac80494_27.action = .yes ∧ qualification check_8797dac80494_27 e = .yes :=
  review_iff check_8797dac80494_27 e
example : tests check_8797dac80494_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第八条（节选）　各机关、团体、部队、企业、事业单位应当因地制宜制定本单位的园林绿化规划，积极发展屋顶绿化和垂直绿化，创建园林式单位。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_69c6da57150c_8 : Rule :=
  ⟨"各机关、团体、部队、企业、事业单位", "各机关、团体、部队、企业、事业单位", "", "因地制宜制定本单位的园林绿化规划，积极发展屋顶绿化和垂直绿化，创建园林式单位", .duty⟩
theorem rule_69c6da57150c_8 (e : Evidence) :
    review check_69c6da57150c_8 e = outcome check_69c6da57150c_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_69c6da57150c_8.context = .yes ∧ e.party check_69c6da57150c_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_69c6da57150c_8.action = .yes ∧ qualification check_69c6da57150c_8 e = .yes :=
  review_iff check_69c6da57150c_8 e
example : tests check_69c6da57150c_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第五十条（节选）　省人民政府和所在地人民政府及其有关部门应当支持大熊猫保护科学技术研究，建立完善专业技术人才培养机制，加强专业人员培训，为大熊猫保护提供科研和人才支撑。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a918762fe453_50 : Rule :=
  ⟨"省人民政府和所在地人民政府及其有关部门", "省人民政府和所在地人民政府及其有关部门", "", "支持大熊猫保护科学技术研究，建立完善专业技术人才培养机制，加强专业人员培训，为大熊猫保护提供科研和人才支撑", .duty⟩
theorem rule_a918762fe453_50 (e : Evidence) :
    review check_a918762fe453_50 e = outcome check_a918762fe453_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_a918762fe453_50.context = .yes ∧ e.party check_a918762fe453_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a918762fe453_50.action = .yes ∧ qualification check_a918762fe453_50 e = .yes :=
  review_iff check_a918762fe453_50 e
example : tests check_a918762fe453_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第十八条（节选）　居民区、学校及其他公众聚集场所的安全距离范围内不得新建危险物品的生产、经营、储存场所及设施。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_57de30009e03_18 : Rule :=
  ⟨"居民区、学校及其他公众聚集场所的安全距离范围内", "本分句依上下文确定的适用主体", "", "新建危险物品的生产、经营、储存场所及设施", .ban⟩
theorem rule_57de30009e03_18 (e : Evidence) :
    review check_57de30009e03_18 e = outcome check_57de30009e03_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_57de30009e03_18.context = .yes ∧ e.party check_57de30009e03_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57de30009e03_18.action = .yes ∧ qualification check_57de30009e03_18 e = .yes :=
  review_iff check_57de30009e03_18 e
example : tests check_57de30009e03_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第三十条（节选）　生产经营场所内可能引起人身伤害的坑、洞、井、沟、池应当设置盖板或者围栏；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_57de30009e03_30 : Rule :=
  ⟨"生产经营场所内可能引起人身伤害的坑、洞、井、沟、池", "本分句依上下文确定的适用主体", "", "设置盖板或者围栏", .duty⟩
theorem rule_57de30009e03_30 (e : Evidence) :
    review check_57de30009e03_30 e = outcome check_57de30009e03_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_57de30009e03_30.context = .yes ∧ e.party check_57de30009e03_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57de30009e03_30.action = .yes ∧ qualification check_57de30009e03_30 e = .yes :=
  review_iff check_57de30009e03_30 e
example : tests check_57de30009e03_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第四十五条（节选）　以燃气作燃料的生产经营单位，应当建立防护站或者配备防护人员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_57de30009e03_45 : Rule :=
  ⟨"以燃气作燃料的生产经营单位，", "本分句依上下文确定的适用主体", "", "建立防护站或者配备防护人员", .duty⟩
theorem rule_57de30009e03_45 (e : Evidence) :
    review check_57de30009e03_45 e = outcome check_57de30009e03_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_57de30009e03_45.context = .yes ∧ e.party check_57de30009e03_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57de30009e03_45.action = .yes ∧ qualification check_57de30009e03_45 e = .yes :=
  review_iff check_57de30009e03_45 e
example : tests check_57de30009e03_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第八十一条（节选）　因生产安全事故受到伤害的从业人员和其他人员的民事权利应当依法优先予以保障。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_57de30009e03_81 : Rule :=
  ⟨"因生产安全事故受到伤害的从业人员和其他人员的民事权利", "因生产安全事故受到伤害的从业人员和其他人员的民事权利", "依法", "优先予以保障", .duty⟩
theorem rule_57de30009e03_81 (e : Evidence) :
    review check_57de30009e03_81 e = outcome check_57de30009e03_81.mode true ↔ e.sameEvent = true ∧
    e.applies check_57de30009e03_81.context = .yes ∧ e.party check_57de30009e03_81.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57de30009e03_81.action = .yes ∧ qualification check_57de30009e03_81 e = .yes :=
  review_iff check_57de30009e03_81 e
example : tests check_57de30009e03_81 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第十条（节选）　宗教团体、宗教院校、宗教活动场所及宗教临时活动地点应当建立应急机制，防范重大事故或者发生违犯宗教禁忌等伤害信教公民宗教感情、破坏民族团结、影响社会安全稳定等事件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_41b71eea06fb_10 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所及宗教临时活动地点", "本分句依上下文确定的适用主体", "", "建立应急机制，防范重大事故或者发生违犯宗教禁忌等伤害信教公民宗教感情、破坏民族团结、影响社会安全稳定等事件", .duty⟩
theorem rule_41b71eea06fb_10 (e : Evidence) :
    review check_41b71eea06fb_10 e = outcome check_41b71eea06fb_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_41b71eea06fb_10.context = .yes ∧ e.party check_41b71eea06fb_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41b71eea06fb_10.action = .yes ∧ qualification check_41b71eea06fb_10 e = .yes :=
  review_iff check_41b71eea06fb_10 e
example : tests check_41b71eea06fb_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def67a441d29
原文节选
第三条（节选）　川剧的保护传承，应当坚持中国共产党的领导，坚持以人民为中心，坚持以社会主义核心价值观为引领，坚持守正创新，坚持政府主导、部门负责、社会参与的原则，贯彻保护为主、抢救第一、合理利用、传承发展的方针。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4f733ee067d6_3 : Rule :=
  ⟨"川剧的保护传承，", "本分句依上下文确定的适用主体", "", "坚持中国共产党的领导，坚持以人民为中心，坚持以社会主义核心价值观为引领，坚持守正创新，坚持政府主导、部门负责、社会参与的原则，贯彻保护为主、抢救第一、合理利用、传承发展的方针", .duty⟩
theorem rule_4f733ee067d6_3 (e : Evidence) :
    review check_4f733ee067d6_3 e = outcome check_4f733ee067d6_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f733ee067d6_3.context = .yes ∧ e.party check_4f733ee067d6_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f733ee067d6_3.action = .yes ∧ qualification check_4f733ee067d6_3 e = .yes :=
  review_iff check_4f733ee067d6_3 e
example : tests check_4f733ee067d6_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9b90b3c502b
原文节选
第二十条（节选）　县级以上地方人民政府应当支持开发区建设服务于产业发展的共性技术平台、公共实验设施、科技成果转化平台、开放型区域产教融合实践中心等，并向企业等开放共享。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5a1f24bec953_20 : Rule :=
  ⟨"县级以上地方人民政府", "县级以上地方人民政府", "", "支持开发区建设服务于产业发展的共性技术平台、公共实验设施、科技成果转化平台、开放型区域产教融合实践中心等，并向企业等开放共享", .duty⟩
theorem rule_5a1f24bec953_20 (e : Evidence) :
    review check_5a1f24bec953_20 e = outcome check_5a1f24bec953_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a1f24bec953_20.context = .yes ∧ e.party check_5a1f24bec953_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a1f24bec953_20.action = .yes ∧ qualification check_5a1f24bec953_20 e = .yes :=
  review_iff check_5a1f24bec953_20 e
example : tests check_5a1f24bec953_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文节选
第四条（节选）　军人及其家庭应当受到全社会尊重，军人及其家属按照规定享受优待。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_426e0aff018a_4 : Rule :=
  ⟨"军人及其家庭", "本分句依上下文确定的适用主体", "", "受到全社会尊重，军人及其家属按照规定享受优待", .duty⟩
theorem rule_426e0aff018a_4 (e : Evidence) :
    review check_426e0aff018a_4 e = outcome check_426e0aff018a_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_426e0aff018a_4.context = .yes ∧ e.party check_426e0aff018a_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_426e0aff018a_4.action = .yes ∧ qualification check_426e0aff018a_4 e = .yes :=
  review_iff check_426e0aff018a_4 e
example : tests check_426e0aff018a_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文节选
第七条（节选）　机关、团体、企业事业组织和乡（镇）人民政府以及街道办事处，应当根据县（市、区）人民政府的安排和要求，办理本单位和本行政区域的征兵工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_426e0aff018a_7 : Rule :=
  ⟨"机关、团体、企业事业组织和乡（镇）人民政府以及街道办事处，", "本分句依上下文确定的适用主体", "", "根据县（市、区）人民政府的安排和要求，办理本单位和本行政区域的征兵工作", .duty⟩
theorem rule_426e0aff018a_7 (e : Evidence) :
    review check_426e0aff018a_7 e = outcome check_426e0aff018a_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_426e0aff018a_7.context = .yes ∧ e.party check_426e0aff018a_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_426e0aff018a_7.action = .yes ∧ qualification check_426e0aff018a_7 e = .yes :=
  review_iff check_426e0aff018a_7 e
example : tests check_426e0aff018a_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文节选
第十条（节选）　报刊、广播、电视、互联网等媒体应当开展公益性征兵宣传。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_426e0aff018a_10 : Rule :=
  ⟨"报刊、广播、电视、互联网等媒体", "本分句依上下文确定的适用主体", "", "开展公益性征兵宣传", .duty⟩
theorem rule_426e0aff018a_10 (e : Evidence) :
    review check_426e0aff018a_10 e = outcome check_426e0aff018a_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_426e0aff018a_10.context = .yes ∧ e.party check_426e0aff018a_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_426e0aff018a_10.action = .yes ∧ qualification check_426e0aff018a_10 e = .yes :=
  review_iff check_426e0aff018a_10 e
example : tests check_426e0aff018a_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文节选
第二十条（节选）　预定征集的应征公民所在的机关、团体、企业事业组织应当督促其按时应征，并提供便利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_426e0aff018a_20 : Rule :=
  ⟨"预定征集的应征公民所在的机关、团体、企业事业组织", "预定征集的应征公民所在的机关、团体、企业事业组织", "", "督促其按时应征，并提供便利", .duty⟩
theorem rule_426e0aff018a_20 (e : Evidence) :
    review check_426e0aff018a_20 e = outcome check_426e0aff018a_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_426e0aff018a_20.context = .yes ∧ e.party check_426e0aff018a_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_426e0aff018a_20.action = .yes ∧ qualification check_426e0aff018a_20 e = .yes :=
  review_iff check_426e0aff018a_20 e
example : tests check_426e0aff018a_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第二十七条（节选）　志愿服务活动的组织者应当为志愿者从事志愿服务活动提供必要的生活、安全、卫生、医疗等条件和保障，帮助解决与志愿服务活动相关的实际困难。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1daca8618902_27 : Rule :=
  ⟨"志愿服务活动的组织者", "本分句依上下文确定的适用主体", "", "为志愿者从事志愿服务活动提供必要的生活、安全、卫生、医疗等条件和保障，帮助解决与志愿服务活动相关的实际困难", .duty⟩
theorem rule_1daca8618902_27 (e : Evidence) :
    review check_1daca8618902_27 e = outcome check_1daca8618902_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_1daca8618902_27.context = .yes ∧ e.party check_1daca8618902_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1daca8618902_27.action = .yes ∧ qualification check_1daca8618902_27 e = .yes :=
  review_iff check_1daca8618902_27 e
example : tests check_1daca8618902_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281665c95722
原文节选
第六条（节选）　市场交易的技术应当有利于开发新产品、新工艺、新设备；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fa9f1e9728de_6 : Rule :=
  ⟨"市场交易的技术", "本分句依上下文确定的适用主体", "", "有利于开发新产品、新工艺、新设备", .duty⟩
theorem rule_fa9f1e9728de_6 (e : Evidence) :
    review check_fa9f1e9728de_6 e = outcome check_fa9f1e9728de_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa9f1e9728de_6.context = .yes ∧ e.party check_fa9f1e9728de_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa9f1e9728de_6.action = .yes ∧ qualification check_fa9f1e9728de_6 e = .yes :=
  review_iff check_fa9f1e9728de_6 e
example : tests check_fa9f1e9728de_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03ce439e2428d
原文节选
第七条（节选）　省人民政府应当统筹各类科技创新平台和重大科技基础设施规划布局，完善建设、发展支持机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9d06f69eb09e_7 : Rule :=
  ⟨"省人民政府", "省人民政府", "", "统筹各类科技创新平台和重大科技基础设施规划布局，完善建设、发展支持机制", .duty⟩
theorem rule_9d06f69eb09e_7 (e : Evidence) :
    review check_9d06f69eb09e_7 e = outcome check_9d06f69eb09e_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d06f69eb09e_7.context = .yes ∧ e.party check_9d06f69eb09e_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d06f69eb09e_7.action = .yes ∧ qualification check_9d06f69eb09e_7 e = .yes :=
  review_iff check_9d06f69eb09e_7 e
example : tests check_9d06f69eb09e_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914b8047f4
原文节选
第十九条（节选）　审计人员取得被审计单位和有关单位建设管理、工程决（结）算、财政财务收支等审计事项证据材料，应当由提供证据的有关人员、单位签名或者盖章；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf9894ad5548_19 : Rule :=
  ⟨"审计人员取得被审计单位和有关单位建设管理、工程决（结）算、财政财务收支等审计事项证据材料，", "本分句依上下文确定的适用主体", "", "由提供证据的有关人员、单位签名或者盖章", .duty⟩
theorem rule_cf9894ad5548_19 (e : Evidence) :
    review check_cf9894ad5548_19 e = outcome check_cf9894ad5548_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf9894ad5548_19.context = .yes ∧ e.party check_cf9894ad5548_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf9894ad5548_19.action = .yes ∧ qualification check_cf9894ad5548_19 e = .yes :=
  review_iff check_cf9894ad5548_19 e
example : tests check_cf9894ad5548_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第十五条（节选）　政务部门和公共服务组织收集数据时，已经通过有效身份证件验明身份的，不得强制通过收集指纹、虹膜、人脸等生物识别信息重复验证。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_183c35c39f87_15 : Rule :=
  ⟨"政务部门和公共服务组织收集数据时，已经通过有效身份证件验明身份的，", "本分句依上下文确定的适用主体", "", "强制通过收集指纹、虹膜、人脸等生物识别信息重复验证", .ban⟩
theorem rule_183c35c39f87_15 (e : Evidence) :
    review check_183c35c39f87_15 e = outcome check_183c35c39f87_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_183c35c39f87_15.context = .yes ∧ e.party check_183c35c39f87_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_183c35c39f87_15.action = .yes ∧ qualification check_183c35c39f87_15 e = .yes :=
  review_iff check_183c35c39f87_15 e
example : tests check_183c35c39f87_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第四条（节选）　政府、社会、学校和家庭应当树立正确的成才观，优化完善评价理念，培养未成年人健康体格、人格、性格，营造人人皆可成才、人人尽展其才的良好环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fc14fff78fca_4 : Rule :=
  ⟨"政府、社会、学校和家庭", "本分句依上下文确定的适用主体", "", "树立正确的成才观，优化完善评价理念，培养未成年人健康体格、人格、性格，营造人人皆可成才、人人尽展其才的良好环境", .duty⟩
theorem rule_fc14fff78fca_4 (e : Evidence) :
    review check_fc14fff78fca_4 e = outcome check_fc14fff78fca_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc14fff78fca_4.context = .yes ∧ e.party check_fc14fff78fca_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc14fff78fca_4.action = .yes ∧ qualification check_fc14fff78fca_4 e = .yes :=
  review_iff check_fc14fff78fca_4 e
example : tests check_fc14fff78fca_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第三十七条（节选）　学校、幼儿园应当建立健全食品安全管理制度，严格执行国家和本省有关食品安全规定，保证未成年人的饮食安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fc14fff78fca_37 : Rule :=
  ⟨"学校、幼儿园", "本分句依上下文确定的适用主体", "", "建立健全食品安全管理制度，严格执行国家和本省有关食品安全规定，保证未成年人的饮食安全", .duty⟩
theorem rule_fc14fff78fca_37 (e : Evidence) :
    review check_fc14fff78fca_37 e = outcome check_fc14fff78fca_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc14fff78fca_37.context = .yes ∧ e.party check_fc14fff78fca_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc14fff78fca_37.action = .yes ∧ qualification check_fc14fff78fca_37 e = .yes :=
  review_iff check_fc14fff78fca_37 e
example : tests check_fc14fff78fca_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第五十四条（节选）　旅馆、宾馆、酒店、民宿等住宿经营者接待未成年人入住，或者接待未成年人和成年人共同入住时，应当查验入住未成年人身份，询问其父母或者其他监护人的联系方式、同行人员的身份关系等有关情况，并记录备查；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fc14fff78fca_54 : Rule :=
  ⟨"旅馆、宾馆、酒店、民宿等住宿经营者接待未成年人入住，或者接待未成年人和成年人共同入住时，", "本分句依上下文确定的适用主体", "", "查验入住未成年人身份，询问其父母或者其他监护人的联系方式、同行人员的身份关系等有关情况，并记录备查", .duty⟩
theorem rule_fc14fff78fca_54 (e : Evidence) :
    review check_fc14fff78fca_54 e = outcome check_fc14fff78fca_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc14fff78fca_54.context = .yes ∧ e.party check_fc14fff78fca_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc14fff78fca_54.action = .yes ∧ qualification check_fc14fff78fca_54 e = .yes :=
  review_iff check_fc14fff78fca_54 e
example : tests check_fc14fff78fca_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第七十三条（节选）　地方各级人民政府及卫生健康、医疗保障部门应当完善医疗卫生和医疗保障制度，确保未成年人享有基本医疗、康复训练、卫生保健服务，对未成年人进行卫生保健、健康教育和营养指导，做好疾病预防工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fc14fff78fca_73 : Rule :=
  ⟨"地方各级人民政府及卫生健康、医疗保障部门", "地方各级人民政府及卫生健康、医疗保障部门", "", "完善医疗卫生和医疗保障制度，确保未成年人享有基本医疗、康复训练、卫生保健服务，对未成年人进行卫生保健、健康教育和营养指导，做好疾病预防工作", .duty⟩
theorem rule_fc14fff78fca_73 (e : Evidence) :
    review check_fc14fff78fca_73 e = outcome check_fc14fff78fca_73.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc14fff78fca_73.context = .yes ∧ e.party check_fc14fff78fca_73.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc14fff78fca_73.action = .yes ∧ qualification check_fc14fff78fca_73 e = .yes :=
  review_iff check_fc14fff78fca_73 e
example : tests check_fc14fff78fca_73 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第八十七条（节选）　对存在监护缺失或者监护不当情形的家庭，民政部门、公安机关、人民检察院、人民法院等应当根据需要，按照有关标准和规范对未成年人的父母或者其他监护人开展家庭监护能力评估。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fc14fff78fca_87 : Rule :=
  ⟨"对存在监护缺失或者监护不当情形的家庭，民政部门、公安机关、人民检察院、人民法院等", "本分句依上下文确定的适用主体", "", "根据需要，按照有关标准和规范对未成年人的父母或者其他监护人开展家庭监护能力评估", .duty⟩
theorem rule_fc14fff78fca_87 (e : Evidence) :
    review check_fc14fff78fca_87 e = outcome check_fc14fff78fca_87.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc14fff78fca_87.context = .yes ∧ e.party check_fc14fff78fca_87.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc14fff78fca_87.action = .yes ∧ qualification check_fc14fff78fca_87 e = .yes :=
  review_iff check_fc14fff78fca_87 e
example : tests check_fc14fff78fca_87 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第九十四条（节选）　对存在监护不当情形的家庭，公安机关、人民检察院、人民法院以及妇女联合会和民政、教育部门可以参考家庭监护能力评估结果，为未成年人及其家庭提供家庭教育指导服务，开展家庭监护干预。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fc14fff78fca_94 : Rule :=
  ⟨"对存在监护不当情形的家庭", "公安机关、人民检察院、人民法院以及妇女联合会和民政、教育部门", "", "参考家庭监护能力评估结果，为未成年人及其家庭提供家庭教育指导服务，开展家庭监护干预", .choice⟩
theorem rule_fc14fff78fca_94 (e : Evidence) :
    review check_fc14fff78fca_94 e = outcome check_fc14fff78fca_94.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc14fff78fca_94.context = .yes ∧ e.party check_fc14fff78fca_94.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc14fff78fca_94.action = .yes ∧ qualification check_fc14fff78fca_94 e = .yes :=
  review_iff check_fc14fff78fca_94 e
example : tests check_fc14fff78fca_94 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
