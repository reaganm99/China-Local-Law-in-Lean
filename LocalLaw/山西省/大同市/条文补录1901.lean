import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《大同市促进博物馆发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5b563d63379e
原文节选
第十五条（节选）　鼓励博物馆建立健全资源共享机制，通过对口帮扶、总分馆制等方式，促进博物馆共同发展。
政策表述与事项
-/
def check_40e50f5f2d1b_15 : Rule := ⟨"", [.encourage], .none, "博物馆建立健全资源共享机制，通过对口帮扶、总分馆制等方式，促进博物馆共同发展"⟩
theorem rule_40e50f5f2d1b_15 (e : Evidence) (cs : List Claim) :
    review check_40e50f5f2d1b_15 e cs = .matchesText ↔ applies check_40e50f5f2d1b_15 e cs :=
  matches_iff check_40e50f5f2d1b_15 e cs
example : tests check_40e50f5f2d1b_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大同市促进博物馆发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5b563d63379e
原文节选
第二十三条（节选）　鼓励博物馆通过举办联合展览、互换展览、流动展览等形式，参与机关、部队、学校、企业、社区、农村等文化建设。
政策表述与事项
-/
def check_40e50f5f2d1b_23 : Rule := ⟨"", [.encourage], .none, "博物馆通过举办联合展览、互换展览、流动展览等形式，参与机关、部队、学校、企业、社区、农村等文化建设"⟩
theorem rule_40e50f5f2d1b_23 (e : Evidence) (cs : List Claim) :
    review check_40e50f5f2d1b_23 e cs = .matchesText ↔ applies check_40e50f5f2d1b_23 e cs :=
  matches_iff check_40e50f5f2d1b_23 e cs
example : tests check_40e50f5f2d1b_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大同市促进博物馆发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5b563d63379e
原文节选
第二十五条（节选）　鼓励博物馆探索创新文化创意产业发展模式，通过合作、授权、独立开发等途径开发文化创意产品。
政策表述与事项
-/
def check_40e50f5f2d1b_25 : Rule := ⟨"", [.encourage], .none, "博物馆探索创新文化创意产业发展模式，通过合作、授权、独立开发等途径开发文化创意产品"⟩
theorem rule_40e50f5f2d1b_25 (e : Evidence) (cs : List Claim) :
    review check_40e50f5f2d1b_25 e cs = .matchesText ↔ applies check_40e50f5f2d1b_25 e cs :=
  matches_iff check_40e50f5f2d1b_25 e cs
example : tests check_40e50f5f2d1b_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大同市促进博物馆发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5b563d63379e
原文节选
第二十六条（节选）　鼓励博物馆与学校合作，利用博物馆资源开展教学、社会实践活动，为高校毕业生提供实习岗位。
政策表述与事项
-/
def check_40e50f5f2d1b_26 : Rule := ⟨"", [.encourage], .none, "博物馆与学校合作，利用博物馆资源开展教学、社会实践活动，为高校毕业生提供实习岗位"⟩
theorem rule_40e50f5f2d1b_26 (e : Evidence) (cs : List Claim) :
    review check_40e50f5f2d1b_26 e cs = .matchesText ↔ applies check_40e50f5f2d1b_26 e cs :=
  matches_iff check_40e50f5f2d1b_26 e cs
example : tests check_40e50f5f2d1b_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文节选
第六条（节选）　鼓励城市供水、用水科学技术研究，推广先进技术，提高城市供水、用水的现代化水平。
政策表述与事项
-/
def check_5134dad0058b_6 : Rule := ⟨"", [.encourage], .none, "城市供水、用水科学技术研究，推广先进技术，提高城市供水、用水的现代化水平"⟩
theorem rule_5134dad0058b_6 (e : Evidence) (cs : List Claim) :
    review check_5134dad0058b_6 e cs = .matchesText ↔ applies check_5134dad0058b_6 e cs :=
  matches_iff check_5134dad0058b_6 e cs
example : tests check_5134dad0058b_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文节选
第七条（节选）　鼓励国内外投资者在本市投资建设城市供水设施，从事城市供水经营活动。
政策表述与事项
-/
def check_5134dad0058b_7 : Rule := ⟨"", [.encourage], .none, "国内外投资者在本市投资建设城市供水设施，从事城市供水经营活动"⟩
theorem rule_5134dad0058b_7 (e : Evidence) (cs : List Claim) :
    review check_5134dad0058b_7 e cs = .matchesText ↔ applies check_5134dad0058b_7 e cs :=
  matches_iff check_5134dad0058b_7 e cs
example : tests check_5134dad0058b_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大同市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
原文节选
第七条（节选）　鼓励单位和个人以投资、捐资、认养、认建、共建等形式，参与城市绿化。
政策表述与事项
-/
def check_5b060620975d_7 : Rule := ⟨"", [.encourage], .none, "单位和个人以投资、捐资、认养、认建、共建等形式，参与城市绿化"⟩
theorem rule_5b060620975d_7 (e : Evidence) (cs : List Claim) :
    review check_5b060620975d_7 e cs = .matchesText ↔ applies check_5b060620975d_7 e cs :=
  matches_iff check_5b060620975d_7 e cs
example : tests check_5b060620975d_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大同市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444
原文节选
第六条（节选）　各级人民政府鼓励和支持对城市节约用水技术、设施、设备、器具的研究、开发和推广使用，提高城市节约用水的科学技术水平。
政策表述与事项
-/
def check_f0669015943f_6 : Rule := ⟨"各级人民政府", [.encourage, .support], .none, "对城市节约用水技术、设施、设备、器具的研究、开发和推广使用，提高城市节约用水的科学技术水平"⟩
theorem rule_f0669015943f_6 (e : Evidence) (cs : List Claim) :
    review check_f0669015943f_6 e cs = .matchesText ↔ applies check_f0669015943f_6 e cs :=
  matches_iff check_f0669015943f_6 e cs
example : tests check_f0669015943f_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大同市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019407389e4b272b
原文节选
第二十六条（节选）　鼓励单位和个人对污泥的综合利用，积极推广先进的经济节能的科研成果与技术。
政策表述与事项
-/
def check_81893798a640_26 : Rule := ⟨"", [.encourage], .none, "单位和个人对污泥的综合利用，积极推广先进的经济节能的科研成果与技术"⟩
theorem rule_81893798a640_26 (e : Evidence) (cs : List Claim) :
    review check_81893798a640_26 e cs = .matchesText ↔ applies check_81893798a640_26 e cs :=
  matches_iff check_81893798a640_26 e cs
example : tests check_81893798a640_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第三条（节选）　倡导健康、文明、环保、诚信、安全的旅游方式。
政策表述与事项
-/
def check_6749ea80942f_3 : Rule := ⟨"", [.advocate], .none, "健康、文明、环保、诚信、安全的旅游方式"⟩
theorem rule_6749ea80942f_3 (e : Evidence) (cs : List Claim) :
    review check_6749ea80942f_3 e cs = .matchesText ↔ applies check_6749ea80942f_3 e cs :=
  matches_iff check_6749ea80942f_3 e cs
example : tests check_6749ea80942f_3 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第八条（节选）　鼓励和支持旅游企业依法申报上市、发行债券，面向资本市场融资。
政策表述与事项
-/
def check_6749ea80942f_8 : Rule := ⟨"", [.encourage, .support], .none, "旅游企业依法申报上市、发行债券，面向资本市场融资"⟩
theorem rule_6749ea80942f_8 (e : Evidence) (cs : List Claim) :
    review check_6749ea80942f_8 e cs = .matchesText ↔ applies check_6749ea80942f_8 e cs :=
  matches_iff check_6749ea80942f_8 e cs
example : tests check_6749ea80942f_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第十一条（节选）　鼓励旅游经营者利用大同历史传说、名人轶事以及非物质文化遗产等人文资源，开发特色旅游产品，促进文化旅游融合发展。
政策表述与事项
-/
def check_6749ea80942f_11 : Rule := ⟨"", [.encourage], .none, "旅游经营者利用大同历史传说、名人轶事以及非物质文化遗产等人文资源，开发特色旅游产品，促进文化旅游融合发展"⟩
theorem rule_6749ea80942f_11 (e : Evidence) (cs : List Claim) :
    review check_6749ea80942f_11 e cs = .matchesText ↔ applies check_6749ea80942f_11 e cs :=
  matches_iff check_6749ea80942f_11 e cs
example : tests check_6749ea80942f_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第十九条（节选）　引导和支持医疗、就业、养老等机构加快智慧化建设，向社会提供远程服务；
政策表述与事项
-/
def check_e5835f755be7_19 : Rule := ⟨"", [.guide, .support], .none, "医疗、就业、养老等机构加快智慧化建设，向社会提供远程服务"⟩
theorem rule_e5835f755be7_19 (e : Evidence) (cs : List Claim) :
    review check_e5835f755be7_19 e cs = .matchesText ↔ applies check_e5835f755be7_19 e cs :=
  matches_iff check_e5835f755be7_19 e cs
example : tests check_e5835f755be7_19 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第四十条（节选）　鼓励中小微企业利用第三方电子商务平台开展电子商务活动，推动电子商务发展。
政策表述与事项
-/
def check_e5835f755be7_40 : Rule := ⟨"", [.encourage], .none, "中小微企业利用第三方电子商务平台开展电子商务活动，推动电子商务发展"⟩
theorem rule_e5835f755be7_40 (e : Evidence) (cs : List Claim) :
    review check_e5835f755be7_40 e cs = .matchesText ↔ applies check_e5835f755be7_40 e cs :=
  matches_iff check_e5835f755be7_40 e cs
example : tests check_e5835f755be7_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大同市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b680a006bf8
原文节选
第二十条（节选）　鼓励、支持档案馆之间及档案馆与各类档案保管机构之间建立档案利用联动机制，并逐步推进档案查询利用线上线下有机结合、融合发展。
政策表述与事项
-/
def check_ce4ce292a7cb_20 : Rule := ⟨"", [.encourage, .support], .none, "档案馆之间及档案馆与各类档案保管机构之间建立档案利用联动机制，并逐步推进档案查询利用线上线下有机结合、融合发展"⟩
theorem rule_ce4ce292a7cb_20 (e : Evidence) (cs : List Claim) :
    review check_ce4ce292a7cb_20 e cs = .matchesText ↔ applies check_ce4ce292a7cb_20 e cs :=
  matches_iff check_ce4ce292a7cb_20 e cs
example : tests check_ce4ce292a7cb_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大同市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b680a006bf8
原文节选
第二十三条（节选）　鼓励、支持档案馆利用馆藏档案资源开展专题展览、公益讲座、媒体宣传等活动，进行爱国主义、集体主义、中国特色社会主义教育，增强文化自信，培育和践行社会主义核心价值观。
政策表述与事项
-/
def check_ce4ce292a7cb_23 : Rule := ⟨"", [.encourage, .support], .none, "档案馆利用馆藏档案资源开展专题展览、公益讲座、媒体宣传等活动，进行爱国主义、集体主义、中国特色社会主义教育，增强文化自信，培育和践行社会主义核心价值观"⟩
theorem rule_ce4ce292a7cb_23 (e : Evidence) (cs : List Claim) :
    review check_ce4ce292a7cb_23 e cs = .matchesText ↔ applies check_ce4ce292a7cb_23 e cs :=
  matches_iff check_ce4ce292a7cb_23 e cs
example : tests check_ce4ce292a7cb_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大同市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b680a006bf8
原文节选
第二十五条（节选）　鼓励、支持档案馆加强同博物馆、图书馆、纪念馆以及其他机构档案室的协作联动，采取多种方式共同研究编纂有关史料，与新闻媒体、高等学校、企业等单位合作开发档案文化产品，建设基层档案文化阵地。
政策表述与事项
-/
def check_ce4ce292a7cb_25 : Rule := ⟨"", [.encourage, .support], .none, "档案馆加强同博物馆、图书馆、纪念馆以及其他机构档案室的协作联动，采取多种方式共同研究编纂有关史料，与新闻媒体、高等学校、企业等单位合作开发档案文化产品，建设基层档案文化阵地"⟩
theorem rule_ce4ce292a7cb_25 (e : Evidence) (cs : List Claim) :
    review check_ce4ce292a7cb_25 e cs = .matchesText ↔ applies check_ce4ce292a7cb_25 e cs :=
  matches_iff check_ce4ce292a7cb_25 e cs
example : tests check_ce4ce292a7cb_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大同市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171634a53d33499
原文节选
第十八条（节选）　鼓励在已建成的住宅小区、道路、广场、公园绿地、下凹式立交桥及其他人口密集、地势低洼场所，建设雨水控制与利用工程。
政策表述与事项
-/
def check_361576ddd06d_18 : Rule := ⟨"", [.encourage], .none, "在已建成的住宅小区、道路、广场、公园绿地、下凹式立交桥及其他人口密集、地势低洼场所，建设雨水控制与利用工程"⟩
theorem rule_361576ddd06d_18 (e : Evidence) (cs : List Claim) :
    review check_361576ddd06d_18 e cs = .matchesText ↔ applies check_361576ddd06d_18 e cs :=
  matches_iff check_361576ddd06d_18 e cs
example : tests check_361576ddd06d_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大同市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412
原文节选
第二十五条（节选）　鼓励建立志愿消防队的单位和组织，为志愿消防队员购买人身意外伤害保险，为参加火灾扑救或者应急救援的志愿消防队员提供交通、食宿等保障。
政策表述与事项
-/
def check_117594f21418_25 : Rule := ⟨"", [.encourage], .none, "建立志愿消防队的单位和组织，为志愿消防队员购买人身意外伤害保险，为参加火灾扑救或者应急救援的志愿消防队员提供交通、食宿等保障"⟩
theorem rule_117594f21418_25 (e : Evidence) (cs : List Claim) :
    review check_117594f21418_25 e cs = .matchesText ↔ applies check_117594f21418_25 e cs :=
  matches_iff check_117594f21418_25 e cs
example : tests check_117594f21418_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第七条（节选）　鼓励煤炭资源开发利用和保护的科学研究，推广应用新技术、新工艺，提高资源利用率。
政策表述与事项
-/
def check_a58592d3c24a_7 : Rule := ⟨"", [.encourage], .none, "煤炭资源开发利用和保护的科学研究，推广应用新技术、新工艺，提高资源利用率"⟩
theorem rule_a58592d3c24a_7 (e : Evidence) (cs : List Claim) :
    review check_a58592d3c24a_7 e cs = .matchesText ↔ applies check_a58592d3c24a_7 e cs :=
  matches_iff check_a58592d3c24a_7 e cs
example : tests check_a58592d3c24a_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第八条（节选）　鼓励煤炭矿山企业通过资产重组，合并相邻的井田、已关闭的煤炭矿山企业剩余资源和大型煤炭矿山企业机械化作业无法开采的边角、零星资源，实现资源整合、集约利用、规模化生产。
政策表述与事项
-/
def check_a58592d3c24a_8 : Rule := ⟨"", [.encourage], .none, "煤炭矿山企业通过资产重组，合并相邻的井田、已关闭的煤炭矿山企业剩余资源和大型煤炭矿山企业机械化作业无法开采的边角、零星资源，实现资源整合、集约利用、规模化生产"⟩
theorem rule_a58592d3c24a_8 (e : Evidence) (cs : List Claim) :
    review check_a58592d3c24a_8 e cs = .matchesText ↔ applies check_a58592d3c24a_8 e cs :=
  matches_iff check_a58592d3c24a_8 e cs
example : tests check_a58592d3c24a_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大同市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812
原文节选
第十一条（节选）　鼓励开展生活垃圾分类相关的技术创新，推动生活垃圾源头减量、分类投放、无害化处理以及再生资源利用等新技术、新工艺的引进、研发与应用。
政策表述与事项
-/
def check_08e395906c66_11 : Rule := ⟨"", [.encourage], .none, "开展生活垃圾分类相关的技术创新，推动生活垃圾源头减量、分类投放、无害化处理以及再生资源利用等新技术、新工艺的引进、研发与应用"⟩
theorem rule_08e395906c66_11 (e : Evidence) (cs : List Claim) :
    review check_08e395906c66_11 e cs = .matchesText ↔ applies check_08e395906c66_11 e cs :=
  matches_iff check_08e395906c66_11 e cs
example : tests check_08e395906c66_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大同市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812
原文节选
第十六条（节选）　鼓励在住宅小区、公共场所等区域，设置方便老年人、残疾人、未成年人等特殊群体使用的生活垃圾分类收集容器。
政策表述与事项
-/
def check_08e395906c66_16 : Rule := ⟨"", [.encourage], .none, "在住宅小区、公共场所等区域，设置方便老年人、残疾人、未成年人等特殊群体使用的生活垃圾分类收集容器"⟩
theorem rule_08e395906c66_16 (e : Evidence) (cs : List Claim) :
    review check_08e395906c66_16 e cs = .matchesText ↔ applies check_08e395906c66_16 e cs :=
  matches_iff check_08e395906c66_16 e cs
example : tests check_08e395906c66_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大同市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
原文节选
第八条（节选）　鼓励新建住宅使用双回路供电系统或者配置备用电源，并预留信息化平台建设管线接口。
政策表述与事项
-/
def check_939d1fcd30ea_8 : Rule := ⟨"", [.encourage], .none, "新建住宅使用双回路供电系统或者配置备用电源，并预留信息化平台建设管线接口"⟩
theorem rule_939d1fcd30ea_8 (e : Evidence) (cs : List Claim) :
    review check_939d1fcd30ea_8 e cs = .matchesText ↔ applies check_939d1fcd30ea_8 e cs :=
  matches_iff check_939d1fcd30ea_8 e cs
example : tests check_939d1fcd30ea_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大同市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
原文节选
第三十九条（节选）　鼓励特种设备行业协会发挥行业自律作用，定期开展电梯生产、维保服务质量评价活动，每年将评价结果向社会公示，促进行业有序竞争和规范运作。
政策表述与事项
-/
def check_939d1fcd30ea_39 : Rule := ⟨"", [.encourage], .none, "特种设备行业协会发挥行业自律作用，定期开展电梯生产、维保服务质量评价活动，每年将评价结果向社会公示，促进行业有序竞争和规范运作"⟩
theorem rule_939d1fcd30ea_39 (e : Evidence) (cs : List Claim) :
    review check_939d1fcd30ea_39 e cs = .matchesText ↔ applies check_939d1fcd30ea_39 e cs :=
  matches_iff check_939d1fcd30ea_39 e cs
example : tests check_939d1fcd30ea_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
