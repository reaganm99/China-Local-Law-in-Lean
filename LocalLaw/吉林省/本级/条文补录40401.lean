import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《吉林向海国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685012e3ba0cba
原文节选
第三条（节选）　吉林向海国家级自然保护区（以下简称保护区）属森林和野生动物类型自然保护区，以保护丹顶鹤等国家珍贵稀有鸟类及其栖息繁殖环境和稀有植物为主要目的。
公共事项、地方职责及规范适用范围
-/
-- 本保护区的法定类型。第一项取「吉林向海国家级自然保护区」这类主体或条件，第二项取「森林和野生动物类型自然保护区」这类对应事项。
def listedPair_a52e78b2d8da_3 (scope item : String) : Bool :=
  (["吉林向海国家级自然保护区"] : List String).contains scope && (["森林和野生动物类型自然保护区"] : List String).contains item
theorem rule_a52e78b2d8da_3 (s i : String) :
    listedPair_a52e78b2d8da_3 s i = true ↔ s ∈ (["吉林向海国家级自然保护区"] : List String) ∧ i ∈ (["森林和野生动物类型自然保护区"] : List String) := by
  simp only [listedPair_a52e78b2d8da_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a52e78b2d8da_3 "吉林向海国家级自然保护区" "森林和野生动物类型自然保护区" = true := by decide
example : listedPair_a52e78b2d8da_3 "吉林向海国家级自然保护区" "森林和野生动物类型自然保护区" = true := by decide
example : listedPair_a52e78b2d8da_3 "吉林向海国家级自然保护区" "未列事项" = false := by decide
example : listedPair_a52e78b2d8da_3 "未列对象" "森林和野生动物类型自然保护区" = false := by decide

/- 《吉林向海国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685012e3ba0cba
原文节选
第十三条（节选）　保护局应有计划地采取封山育林、封沙育草、封沼育苇、设置围栏等措施增加植被，为野生动物栖息繁殖提供良好的生态环境。
公共事项、地方职责及规范适用范围
-/
-- 增加植被的计划措施。第一项取「保护局」这类主体或条件，第二项取「封山育林」这类对应事项。
def listedPair_a52e78b2d8da_13 (scope item : String) : Bool :=
  (["保护局"] : List String).contains scope && (["封山育林", "封沙育草", "封沼育苇", "设置围栏"] : List String).contains item
theorem rule_a52e78b2d8da_13 (s i : String) :
    listedPair_a52e78b2d8da_13 s i = true ↔ s ∈ (["保护局"] : List String) ∧ i ∈ (["封山育林", "封沙育草", "封沼育苇", "设置围栏"] : List String) := by
  simp only [listedPair_a52e78b2d8da_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a52e78b2d8da_13 "保护局" "封山育林" = true := by decide
example : listedPair_a52e78b2d8da_13 "保护局" "设置围栏" = true := by decide
example : listedPair_a52e78b2d8da_13 "保护局" "未列事项" = false := by decide
example : listedPair_a52e78b2d8da_13 "未列对象" "设置围栏" = false := by decide

/- 《吉林省中医药发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738c2ca3258b1
原文节选
第四十六条（节选）　社会力量举办的中医医疗机构在准入、执业、基本医疗保险、科研教学、职称评定、学科建设等方面享有与公立中医医疗机构同等的权利。
公共事项、地方职责及规范适用范围
-/
-- 与公立中医医疗机构享有同等权利的事项。第一项取「社会力量举办的中医医疗机构」这类主体或条件，第二项取「准入」这类对应事项。
def listedPair_e13ee705a9d1_46 (scope item : String) : Bool :=
  (["社会力量举办的中医医疗机构"] : List String).contains scope && (["准入", "执业", "基本医疗保险", "科研教学", "职称评定", "学科建设"] : List String).contains item
theorem rule_e13ee705a9d1_46 (s i : String) :
    listedPair_e13ee705a9d1_46 s i = true ↔ s ∈ (["社会力量举办的中医医疗机构"] : List String) ∧ i ∈ (["准入", "执业", "基本医疗保险", "科研教学", "职称评定", "学科建设"] : List String) := by
  simp only [listedPair_e13ee705a9d1_46, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e13ee705a9d1_46 "社会力量举办的中医医疗机构" "准入" = true := by decide
example : listedPair_e13ee705a9d1_46 "社会力量举办的中医医疗机构" "学科建设" = true := by decide
example : listedPair_e13ee705a9d1_46 "社会力量举办的中医医疗机构" "未列事项" = false := by decide
example : listedPair_e13ee705a9d1_46 "未列对象" "学科建设" = false := by decide

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第三十三条（节选）　人参检验检测和鉴定实行检验检测机构负责制。
公共事项、地方职责及规范适用范围
-/
-- 人参有关业务的责任制度。第一项取「人参检验检测」这类主体或条件，第二项取「检验检测机构负责制」这类对应事项。
def listedPair_2e4d9cf7473b_33 (scope item : String) : Bool :=
  (["人参检验检测", "鉴定"] : List String).contains scope && (["检验检测机构负责制"] : List String).contains item
theorem rule_2e4d9cf7473b_33 (s i : String) :
    listedPair_2e4d9cf7473b_33 s i = true ↔ s ∈ (["人参检验检测", "鉴定"] : List String) ∧ i ∈ (["检验检测机构负责制"] : List String) := by
  simp only [listedPair_2e4d9cf7473b_33, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2e4d9cf7473b_33 "人参检验检测" "检验检测机构负责制" = true := by decide
example : listedPair_2e4d9cf7473b_33 "鉴定" "检验检测机构负责制" = true := by decide
example : listedPair_2e4d9cf7473b_33 "人参检验检测" "未列事项" = false := by decide
example : listedPair_2e4d9cf7473b_33 "未列对象" "检验检测机构负责制" = false := by decide

/- 《吉林省人大常委会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881f24f0784e78
原文节选
第二条（节选）　常委会组成人员要坚持以习近平新时代中国特色社会主义思想为指导，深刻领悟“两个确立”的决定性意义，增强“四个意识”、坚定“四个自信”、做到“两个维护”，始终在思想上政治上行动上同以习近平同志为核心的党中央保持高度一致，不断提高政治判断力、政治领悟力、政治执行力。
公共事项、地方职责及规范适用范围
-/
-- 原文要求不断提高的能力。第一项取「常委会组成人员」这类主体或条件，第二项取「政治判断力」这类对应事项。
def listedPair_f9c75906eda6_2 (scope item : String) : Bool :=
  (["常委会组成人员"] : List String).contains scope && (["政治判断力", "政治领悟力", "政治执行力"] : List String).contains item
theorem rule_f9c75906eda6_2 (s i : String) :
    listedPair_f9c75906eda6_2 s i = true ↔ s ∈ (["常委会组成人员"] : List String) ∧ i ∈ (["政治判断力", "政治领悟力", "政治执行力"] : List String) := by
  simp only [listedPair_f9c75906eda6_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f9c75906eda6_2 "常委会组成人员" "政治判断力" = true := by decide
example : listedPair_f9c75906eda6_2 "常委会组成人员" "政治执行力" = true := by decide
example : listedPair_f9c75906eda6_2 "常委会组成人员" "未列事项" = false := by decide
example : listedPair_f9c75906eda6_2 "未列对象" "政治执行力" = false := by decide

/- 《吉林省人大常委会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881f24f0784e78
原文节选
第七条（节选）　常委会组成人员要积极践行全过程人民民主重大理念，把以人民为中心作为工作的根本出发点，在民主选举、民主决策、民主管理、民主监督等过程中，更好地履行人大职能、展现人大优势、发挥人大作用。
公共事项、地方职责及规范适用范围
-/
-- 所列履职过程。第一项取「常委会组成人员」这类主体或条件，第二项取「民主选举」这类对应事项。
def listedPair_f9c75906eda6_7 (scope item : String) : Bool :=
  (["常委会组成人员"] : List String).contains scope && (["民主选举", "民主决策", "民主管理", "民主监督"] : List String).contains item
theorem rule_f9c75906eda6_7 (s i : String) :
    listedPair_f9c75906eda6_7 s i = true ↔ s ∈ (["常委会组成人员"] : List String) ∧ i ∈ (["民主选举", "民主决策", "民主管理", "民主监督"] : List String) := by
  simp only [listedPair_f9c75906eda6_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f9c75906eda6_7 "常委会组成人员" "民主选举" = true := by decide
example : listedPair_f9c75906eda6_7 "常委会组成人员" "民主监督" = true := by decide
example : listedPair_f9c75906eda6_7 "常委会组成人员" "未列事项" = false := by decide
example : listedPair_f9c75906eda6_7 "未列对象" "民主监督" = false := by decide

/- 《吉林省人大常委会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881f24f0784e78
原文节选
第八条（节选）　常委会组成人员要强化法治意识、法治思维，熟悉法律和法规，自觉学习掌握依法履职所必备的知识，不断提高依法履职能力。
公共事项、地方职责及规范适用范围
-/
-- 要求强化的两项内容。第一项取「常委会组成人员」这类主体或条件，第二项取「法治意识」这类对应事项。
def listedPair_f9c75906eda6_8 (scope item : String) : Bool :=
  (["常委会组成人员"] : List String).contains scope && (["法治意识", "法治思维"] : List String).contains item
theorem rule_f9c75906eda6_8 (s i : String) :
    listedPair_f9c75906eda6_8 s i = true ↔ s ∈ (["常委会组成人员"] : List String) ∧ i ∈ (["法治意识", "法治思维"] : List String) := by
  simp only [listedPair_f9c75906eda6_8, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f9c75906eda6_8 "常委会组成人员" "法治意识" = true := by decide
example : listedPair_f9c75906eda6_8 "常委会组成人员" "法治思维" = true := by decide
example : listedPair_f9c75906eda6_8 "常委会组成人员" "未列事项" = false := by decide
example : listedPair_f9c75906eda6_8 "未列对象" "法治思维" = false := by decide

/- 《吉林省人大常委会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881f24f0784e78
原文节选
第十条（节选）　常委会组成人员要处理好人大常委会的工作与其他工作的关系，其他社会活动要服从常委会工作的需要。
公共事项、地方职责及规范适用范围
-/
-- 组成人员的其他社会活动应服从的工作需要。第一项取「其他社会活动」这类主体或条件，第二项取「常委会工作的需要」这类对应事项。
def listedPair_f9c75906eda6_10 (scope item : String) : Bool :=
  (["其他社会活动"] : List String).contains scope && (["常委会工作的需要"] : List String).contains item
theorem rule_f9c75906eda6_10 (s i : String) :
    listedPair_f9c75906eda6_10 s i = true ↔ s ∈ (["其他社会活动"] : List String) ∧ i ∈ (["常委会工作的需要"] : List String) := by
  simp only [listedPair_f9c75906eda6_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f9c75906eda6_10 "其他社会活动" "常委会工作的需要" = true := by decide
example : listedPair_f9c75906eda6_10 "其他社会活动" "常委会工作的需要" = true := by decide
example : listedPair_f9c75906eda6_10 "其他社会活动" "未列事项" = false := by decide
example : listedPair_f9c75906eda6_10 "未列对象" "常委会工作的需要" = false := by decide

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第十条（节选）　专门委员会主任委员主持委员会的工作，副主任委员协助主任委员工作。
公共事项、地方职责及规范适用范围
-/
-- 专门委员会副职的职责。第一项取「副主任委员」这类主体或条件，第二项取「协助主任委员工作」这类对应事项。
def listedPair_3f7a809d3a08_10 (scope item : String) : Bool :=
  (["副主任委员"] : List String).contains scope && (["协助主任委员工作"] : List String).contains item
theorem rule_3f7a809d3a08_10 (s i : String) :
    listedPair_3f7a809d3a08_10 s i = true ↔ s ∈ (["副主任委员"] : List String) ∧ i ∈ (["协助主任委员工作"] : List String) := by
  simp only [listedPair_3f7a809d3a08_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3f7a809d3a08_10 "副主任委员" "协助主任委员工作" = true := by decide
example : listedPair_3f7a809d3a08_10 "副主任委员" "协助主任委员工作" = true := by decide
example : listedPair_3f7a809d3a08_10 "副主任委员" "未列事项" = false := by decide
example : listedPair_3f7a809d3a08_10 "未列对象" "协助主任委员工作" = false := by decide

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第十五条（节选）　听取省人民代表大会主席团或者省人民代表大会常务委员会主任会议交由受质询机关对质询案的口头答复，向省人民代表大会主席团或者省人民代表大会常务委员会主任会议提出报告。
公共事项、地方职责及规范适用范围
-/
-- 听取受质询机关答复后可对应的报告对象。第一项取「口头答复」这类主体或条件，第二项取「省人民代表大会主席团」这类对应事项。
def listedPair_3f7a809d3a08_15 (scope item : String) : Bool :=
  (["口头答复"] : List String).contains scope && (["省人民代表大会主席团", "省人民代表大会常务委员会主任会议"] : List String).contains item
theorem rule_3f7a809d3a08_15 (s i : String) :
    listedPair_3f7a809d3a08_15 s i = true ↔ s ∈ (["口头答复"] : List String) ∧ i ∈ (["省人民代表大会主席团", "省人民代表大会常务委员会主任会议"] : List String) := by
  simp only [listedPair_3f7a809d3a08_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3f7a809d3a08_15 "口头答复" "省人民代表大会主席团" = true := by decide
example : listedPair_3f7a809d3a08_15 "口头答复" "省人民代表大会常务委员会主任会议" = true := by decide
example : listedPair_3f7a809d3a08_15 "口头答复" "未列事项" = false := by decide
example : listedPair_3f7a809d3a08_15 "未列对象" "省人民代表大会常务委员会主任会议" = false := by decide

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第十六条（节选）　审查与本委员会有关的规范性文件，向规范性文件制定机关提出审查意见。
公共事项、地方职责及规范适用范围
-/
-- 与本委员会有关的规范性文件审查意见的接收方。第一项取「审查意见」这类主体或条件，第二项取「规范性文件制定机关」这类对应事项。
def listedPair_3f7a809d3a08_16 (scope item : String) : Bool :=
  (["审查意见"] : List String).contains scope && (["规范性文件制定机关"] : List String).contains item
theorem rule_3f7a809d3a08_16 (s i : String) :
    listedPair_3f7a809d3a08_16 s i = true ↔ s ∈ (["审查意见"] : List String) ∧ i ∈ (["规范性文件制定机关"] : List String) := by
  simp only [listedPair_3f7a809d3a08_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3f7a809d3a08_16 "审查意见" "规范性文件制定机关" = true := by decide
example : listedPair_3f7a809d3a08_16 "审查意见" "规范性文件制定机关" = true := by decide
example : listedPair_3f7a809d3a08_16 "审查意见" "未列事项" = false := by decide
example : listedPair_3f7a809d3a08_16 "未列对象" "规范性文件制定机关" = false := by decide

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第二十五条（节选）　对全国人民代表大会有关专门委员会和全国人民代表大会常务委员会有关办事机构交付征求意见的法律草案，组织讨论，提出修改意见。
公共事项、地方职责及规范适用范围
-/
-- 限所列全国机构交付征求意见的草案。第一项取「法律草案」这类主体或条件，第二项取「组织讨论」这类对应事项。
def listedPair_3f7a809d3a08_25 (scope item : String) : Bool :=
  (["法律草案"] : List String).contains scope && (["组织讨论", "提出修改意见"] : List String).contains item
theorem rule_3f7a809d3a08_25 (s i : String) :
    listedPair_3f7a809d3a08_25 s i = true ↔ s ∈ (["法律草案"] : List String) ∧ i ∈ (["组织讨论", "提出修改意见"] : List String) := by
  simp only [listedPair_3f7a809d3a08_25, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3f7a809d3a08_25 "法律草案" "组织讨论" = true := by decide
example : listedPair_3f7a809d3a08_25 "法律草案" "提出修改意见" = true := by decide
example : listedPair_3f7a809d3a08_25 "法律草案" "未列事项" = false := by decide
example : listedPair_3f7a809d3a08_25 "未列对象" "提出修改意见" = false := by decide

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第二十四条（节选）　研究处理常务委员会会议审议中提出的意见。
公共事项、地方职责及规范适用范围
-/
-- 该类意见的处理任务。第一项取「常务委员会会议审议中提出的意见」这类主体或条件，第二项取「研究处理」这类对应事项。
def listedPair_896b435b3e96_24 (scope item : String) : Bool :=
  (["常务委员会会议审议中提出的意见"] : List String).contains scope && (["研究处理"] : List String).contains item
theorem rule_896b435b3e96_24 (s i : String) :
    listedPair_896b435b3e96_24 s i = true ↔ s ∈ (["常务委员会会议审议中提出的意见"] : List String) ∧ i ∈ (["研究处理"] : List String) := by
  simp only [listedPair_896b435b3e96_24, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_896b435b3e96_24 "常务委员会会议审议中提出的意见" "研究处理" = true := by decide
example : listedPair_896b435b3e96_24 "常务委员会会议审议中提出的意见" "研究处理" = true := by decide
example : listedPair_896b435b3e96_24 "常务委员会会议审议中提出的意见" "未列事项" = false := by decide
example : listedPair_896b435b3e96_24 "未列对象" "研究处理" = false := by decide

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第四十二条（节选）　研究、决定常务委员会与外国地方议会友好交往的计划，并组织实施；
公共事项、地方职责及规范适用范围
-/
-- 常委会与外国地方议会交往计划的处理环节。第一项取「友好交往的计划」这类主体或条件，第二项取「研究」这类对应事项。
def listedPair_896b435b3e96_42 (scope item : String) : Bool :=
  (["友好交往的计划"] : List String).contains scope && (["研究", "决定", "组织实施"] : List String).contains item
theorem rule_896b435b3e96_42 (s i : String) :
    listedPair_896b435b3e96_42 s i = true ↔ s ∈ (["友好交往的计划"] : List String) ∧ i ∈ (["研究", "决定", "组织实施"] : List String) := by
  simp only [listedPair_896b435b3e96_42, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_896b435b3e96_42 "友好交往的计划" "研究" = true := by decide
example : listedPair_896b435b3e96_42 "友好交往的计划" "组织实施" = true := by decide
example : listedPair_896b435b3e96_42 "友好交往的计划" "未列事项" = false := by decide
example : listedPair_896b435b3e96_42 "未列对象" "组织实施" = false := by decide

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第四十四条（节选）　处理常务委员会的其他重要日常工作。
公共事项、地方职责及规范适用范围
-/
-- 兜底工作事项限重要日常工作。第一项取「常务委员会」这类主体或条件，第二项取「其他重要日常工作」这类对应事项。
def listedPair_896b435b3e96_44 (scope item : String) : Bool :=
  (["常务委员会"] : List String).contains scope && (["其他重要日常工作"] : List String).contains item
theorem rule_896b435b3e96_44 (s i : String) :
    listedPair_896b435b3e96_44 s i = true ↔ s ∈ (["常务委员会"] : List String) ∧ i ∈ (["其他重要日常工作"] : List String) := by
  simp only [listedPair_896b435b3e96_44, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_896b435b3e96_44 "常务委员会" "其他重要日常工作" = true := by decide
example : listedPair_896b435b3e96_44 "常务委员会" "其他重要日常工作" = true := by decide
example : listedPair_896b435b3e96_44 "常务委员会" "未列事项" = false := by decide
example : listedPair_896b435b3e96_44 "未列对象" "其他重要日常工作" = false := by decide

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第三条（节选）　本条例所称农村土地是指乡（镇）、村、组（社）农民集体所有和国家所有依法由农民集体使用的耕地、林地、草地，以及依法用于农业的农田水利用地、养殖水面和"四荒"等其他土地。
公共事项、地方职责及规范适用范围
-/
-- 以本条规定的集体所有或国家所有且依法由集体使用为前提。第一项取「农村土地」这类主体或条件，第二项取「耕地」这类对应事项。
def listedPair_a225ee1f527c_3 (scope item : String) : Bool :=
  (["农村土地"] : List String).contains scope && (["耕地", "林地", "草地"] : List String).contains item
theorem rule_a225ee1f527c_3 (s i : String) :
    listedPair_a225ee1f527c_3 s i = true ↔ s ∈ (["农村土地"] : List String) ∧ i ∈ (["耕地", "林地", "草地"] : List String) := by
  simp only [listedPair_a225ee1f527c_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a225ee1f527c_3 "农村土地" "耕地" = true := by decide
example : listedPair_a225ee1f527c_3 "农村土地" "草地" = true := by decide
example : listedPair_a225ee1f527c_3 "农村土地" "未列事项" = false := by decide
example : listedPair_a225ee1f527c_3 "未列对象" "草地" = false := by decide

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第四条（节选）　属于村集体所有的土地，归村集体经济组织成员共同所有；
公共事项、地方职责及规范适用范围
-/
-- 仅第一分支的共同所有主体。第一项取「村集体所有的土地」这类主体或条件，第二项取「村集体经济组织成员」这类对应事项。
def listedPair_a225ee1f527c_4 (scope item : String) : Bool :=
  (["村集体所有的土地"] : List String).contains scope && (["村集体经济组织成员"] : List String).contains item
theorem rule_a225ee1f527c_4 (s i : String) :
    listedPair_a225ee1f527c_4 s i = true ↔ s ∈ (["村集体所有的土地"] : List String) ∧ i ∈ (["村集体经济组织成员"] : List String) := by
  simp only [listedPair_a225ee1f527c_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a225ee1f527c_4 "村集体所有的土地" "村集体经济组织成员" = true := by decide
example : listedPair_a225ee1f527c_4 "村集体所有的土地" "村集体经济组织成员" = true := by decide
example : listedPair_a225ee1f527c_4 "村集体所有的土地" "未列事项" = false := by decide
example : listedPair_a225ee1f527c_4 "未列对象" "村集体经济组织成员" = false := by decide

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第二十七条（节选）　开发经营"四荒"遵循下列原则：（一）合理规划；（二）治理与开发相结合；（三）实行综合治理；（四）保护和改善生态环境。
公共事项、地方职责及规范适用范围
-/
-- 开发经营原则。第一项取「四荒」这类主体或条件，第二项取「合理规划」这类对应事项。
def listedPair_a225ee1f527c_27 (scope item : String) : Bool :=
  (["四荒"] : List String).contains scope && (["合理规划", "治理与开发相结合", "实行综合治理", "保护和改善生态环境"] : List String).contains item
theorem rule_a225ee1f527c_27 (s i : String) :
    listedPair_a225ee1f527c_27 s i = true ↔ s ∈ (["四荒"] : List String) ∧ i ∈ (["合理规划", "治理与开发相结合", "实行综合治理", "保护和改善生态环境"] : List String) := by
  simp only [listedPair_a225ee1f527c_27, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a225ee1f527c_27 "四荒" "合理规划" = true := by decide
example : listedPair_a225ee1f527c_27 "四荒" "保护和改善生态环境" = true := by decide
example : listedPair_a225ee1f527c_27 "四荒" "未列事项" = false := by decide
example : listedPair_a225ee1f527c_27 "未列对象" "保护和改善生态环境" = false := by decide

/- 《吉林省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ffe121ff
原文节选
第三十二条（节选）　财政专项扶贫资金主要投向国家和省确定的连片特困地区、扶贫开发工作重点县（市）和贫困村。
公共事项、地方职责及规范适用范围
-/
-- 国家和省确定的主要投向。第一项取「财政专项扶贫资金」这类主体或条件，第二项取「连片特困地区」这类对应事项。
def listedPair_60469e0e59da_32 (scope item : String) : Bool :=
  (["财政专项扶贫资金"] : List String).contains scope && (["连片特困地区", "扶贫开发工作重点县（市）", "贫困村"] : List String).contains item
theorem rule_60469e0e59da_32 (s i : String) :
    listedPair_60469e0e59da_32 s i = true ↔ s ∈ (["财政专项扶贫资金"] : List String) ∧ i ∈ (["连片特困地区", "扶贫开发工作重点县（市）", "贫困村"] : List String) := by
  simp only [listedPair_60469e0e59da_32, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_60469e0e59da_32 "财政专项扶贫资金" "连片特困地区" = true := by decide
example : listedPair_60469e0e59da_32 "财政专项扶贫资金" "贫困村" = true := by decide
example : listedPair_60469e0e59da_32 "财政专项扶贫资金" "未列事项" = false := by decide
example : listedPair_60469e0e59da_32 "未列对象" "贫困村" = false := by decide

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第五条（节选）　集体资产的所有权与经营权可以分离。
公共事项、地方职责及规范适用范围
-/
-- 限集体资产可以分离的两项权利。第一项取「所有权」这类主体或条件，第二项取「经营权」这类对应事项。
def listedPair_4837add5bd72_5 (scope item : String) : Bool :=
  (["所有权"] : List String).contains scope && (["经营权"] : List String).contains item
theorem rule_4837add5bd72_5 (s i : String) :
    listedPair_4837add5bd72_5 s i = true ↔ s ∈ (["所有权"] : List String) ∧ i ∈ (["经营权"] : List String) := by
  simp only [listedPair_4837add5bd72_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4837add5bd72_5 "所有权" "经营权" = true := by decide
example : listedPair_4837add5bd72_5 "所有权" "经营权" = true := by decide
example : listedPair_4837add5bd72_5 "所有权" "未列事项" = false := by decide
example : listedPair_4837add5bd72_5 "未列对象" "经营权" = false := by decide

/- 《吉林省危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f
原文节选
第十七条（节选）　收集、贮存危险废物，应当根据危险废物的特性，选择安全的包装材料和包装方式分类包装，包装物和容器的外表层应当标明危险废物的形态、性质和安全保护要求。
公共事项、地方职责及规范适用范围
-/
-- 依危险废物特性选择安全包装的要求。第一项取「收集」这类主体或条件，第二项取「包装材料」这类对应事项。
def listedPair_d09ea93f6dae_17 (scope item : String) : Bool :=
  (["收集", "贮存"] : List String).contains scope && (["包装材料", "包装方式"] : List String).contains item
theorem rule_d09ea93f6dae_17 (s i : String) :
    listedPair_d09ea93f6dae_17 s i = true ↔ s ∈ (["收集", "贮存"] : List String) ∧ i ∈ (["包装材料", "包装方式"] : List String) := by
  simp only [listedPair_d09ea93f6dae_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d09ea93f6dae_17 "收集" "包装材料" = true := by decide
example : listedPair_d09ea93f6dae_17 "贮存" "包装方式" = true := by decide
example : listedPair_d09ea93f6dae_17 "收集" "未列事项" = false := by decide
example : listedPair_d09ea93f6dae_17 "未列对象" "包装方式" = false := by decide

/- 《吉林省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452590e600d71
原文节选
第五条（节选）　国家禁止任何形式的家庭暴力。
公共事项、地方职责及规范适用范围
-/
-- 禁令覆盖的形式范围。第一项取「任何形式」这类主体或条件，第二项取「家庭暴力」这类对应事项。
def listedPair_11c9488d5318_5 (scope item : String) : Bool :=
  (["任何形式"] : List String).contains scope && (["家庭暴力"] : List String).contains item
theorem rule_11c9488d5318_5 (s i : String) :
    listedPair_11c9488d5318_5 s i = true ↔ s ∈ (["任何形式"] : List String) ∧ i ∈ (["家庭暴力"] : List String) := by
  simp only [listedPair_11c9488d5318_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_11c9488d5318_5 "任何形式" "家庭暴力" = true := by decide
example : listedPair_11c9488d5318_5 "任何形式" "家庭暴力" = true := by decide
example : listedPair_11c9488d5318_5 "任何形式" "未列事项" = false := by decide
example : listedPair_11c9488d5318_5 "未列对象" "家庭暴力" = false := by decide

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文节选
第三十一条（节选）　在古树名木保护范围内，严格控制使用影响古树名木生长的融雪剂、生长调节剂等化学产品，避免对古树名木造成损害。
公共事项、地方职责及规范适用范围
-/
-- 仅指影响生长时严格控制使用的化学产品。第一项取「古树名木保护范围」这类主体或条件，第二项取「融雪剂」这类对应事项。
def listedPair_0a1b5ce57a17_31 (scope item : String) : Bool :=
  (["古树名木保护范围"] : List String).contains scope && (["融雪剂", "生长调节剂"] : List String).contains item
theorem rule_0a1b5ce57a17_31 (s i : String) :
    listedPair_0a1b5ce57a17_31 s i = true ↔ s ∈ (["古树名木保护范围"] : List String) ∧ i ∈ (["融雪剂", "生长调节剂"] : List String) := by
  simp only [listedPair_0a1b5ce57a17_31, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0a1b5ce57a17_31 "古树名木保护范围" "融雪剂" = true := by decide
example : listedPair_0a1b5ce57a17_31 "古树名木保护范围" "生长调节剂" = true := by decide
example : listedPair_0a1b5ce57a17_31 "古树名木保护范围" "未列事项" = false := by decide
example : listedPair_0a1b5ce57a17_31 "未列对象" "生长调节剂" = false := by decide

/- 《吉林省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840c79b004b
原文节选
第十三条（节选）　国防教育应当针对不同的教育对象，确定相应的教育内容，采取多种方式方法，分类组织实施。
公共事项、地方职责及规范适用范围
-/
-- 针对不同对象的教育组织要求。第一项取「国防教育」这类主体或条件，第二项取「确定相应的教育内容」这类对应事项。
def listedPair_d7341324dec9_13 (scope item : String) : Bool :=
  (["国防教育"] : List String).contains scope && (["确定相应的教育内容", "采取多种方式方法", "分类组织实施"] : List String).contains item
theorem rule_d7341324dec9_13 (s i : String) :
    listedPair_d7341324dec9_13 s i = true ↔ s ∈ (["国防教育"] : List String) ∧ i ∈ (["确定相应的教育内容", "采取多种方式方法", "分类组织实施"] : List String) := by
  simp only [listedPair_d7341324dec9_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d7341324dec9_13 "国防教育" "确定相应的教育内容" = true := by decide
example : listedPair_d7341324dec9_13 "国防教育" "分类组织实施" = true := by decide
example : listedPair_d7341324dec9_13 "国防教育" "未列事项" = false := by decide
example : listedPair_d7341324dec9_13 "未列对象" "分类组织实施" = false := by decide

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第九条（节选）　城镇饮用水水源地环境保护规划应当包括：城镇饮用水水源地基础情况调查和环境状况评价，城镇饮用水水源地污染负荷控制，城镇饮用水水源地环境保护工程规划和城镇饮用水水源保护区的核定与补充划分等。
公共事项、地方职责及规范适用范围
-/
-- 城镇饮用水水源地规划应包括的事项。第一项取「环境保护规划」这类主体或条件，第二项取「基础情况调查」这类对应事项。
def listedPair_38d11e89674b_9 (scope item : String) : Bool :=
  (["环境保护规划"] : List String).contains scope && (["基础情况调查", "环境状况评价", "污染负荷控制"] : List String).contains item
theorem rule_38d11e89674b_9 (s i : String) :
    listedPair_38d11e89674b_9 s i = true ↔ s ∈ (["环境保护规划"] : List String) ∧ i ∈ (["基础情况调查", "环境状况评价", "污染负荷控制"] : List String) := by
  simp only [listedPair_38d11e89674b_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_38d11e89674b_9 "环境保护规划" "基础情况调查" = true := by decide
example : listedPair_38d11e89674b_9 "环境保护规划" "污染负荷控制" = true := by decide
example : listedPair_38d11e89674b_9 "环境保护规划" "未列事项" = false := by decide
example : listedPair_38d11e89674b_9 "未列对象" "污染负荷控制" = false := by decide

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文节选
第三十八条（节选）　儿童的监护人要与学前教育机构密切配合，接受学前教育机构面向家长提供的有关科学保育教育的宣传、指导等服务，为儿童身心健康成长创造良好的教育环境。
公共事项、地方职责及规范适用范围
-/
-- 接受学前教育机构科学保育教育服务的对象和内容。第一项取「儿童的监护人」这类主体或条件，第二项取「宣传」这类对应事项。
def listedPair_fa9cb7ce2361_38 (scope item : String) : Bool :=
  (["儿童的监护人"] : List String).contains scope && (["宣传", "指导"] : List String).contains item
theorem rule_fa9cb7ce2361_38 (s i : String) :
    listedPair_fa9cb7ce2361_38 s i = true ↔ s ∈ (["儿童的监护人"] : List String) ∧ i ∈ (["宣传", "指导"] : List String) := by
  simp only [listedPair_fa9cb7ce2361_38, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_fa9cb7ce2361_38 "儿童的监护人" "宣传" = true := by decide
example : listedPair_fa9cb7ce2361_38 "儿童的监护人" "指导" = true := by decide
example : listedPair_fa9cb7ce2361_38 "儿童的监护人" "未列事项" = false := by decide
example : listedPair_fa9cb7ce2361_38 "未列对象" "指导" = false := by decide

/- 《吉林省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500401150bc1
原文节选
第一条（节选）　为贯彻实施《中华人民共和国人民防空法》，结合本省实际，制定本办法。
公共事项、地方职责及规范适用范围
-/
-- 本省制定办法所实施的上位法。第一项取「本办法」这类主体或条件，第二项取「中华人民共和国人民防空法」这类对应事项。
def listedPair_1ad0fbf75278_1 (scope item : String) : Bool :=
  (["本办法"] : List String).contains scope && (["中华人民共和国人民防空法"] : List String).contains item
theorem rule_1ad0fbf75278_1 (s i : String) :
    listedPair_1ad0fbf75278_1 s i = true ↔ s ∈ (["本办法"] : List String) ∧ i ∈ (["中华人民共和国人民防空法"] : List String) := by
  simp only [listedPair_1ad0fbf75278_1, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1ad0fbf75278_1 "本办法" "中华人民共和国人民防空法" = true := by decide
example : listedPair_1ad0fbf75278_1 "本办法" "中华人民共和国人民防空法" = true := by decide
example : listedPair_1ad0fbf75278_1 "本办法" "未列事项" = false := by decide
example : listedPair_1ad0fbf75278_1 "未列对象" "中华人民共和国人民防空法" = false := by decide

/- 《吉林省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500401150bc1
原文节选
第十条（节选）　投资人民防空工程建设，享受国家和省的有关优惠政策。
公共事项、地方职责及规范适用范围
-/
-- 享受有关优惠政策的层级来源。第一项取「投资人民防空工程建设」这类主体或条件，第二项取「国家」这类对应事项。
def listedPair_1ad0fbf75278_10 (scope item : String) : Bool :=
  (["投资人民防空工程建设"] : List String).contains scope && (["国家", "省"] : List String).contains item
theorem rule_1ad0fbf75278_10 (s i : String) :
    listedPair_1ad0fbf75278_10 s i = true ↔ s ∈ (["投资人民防空工程建设"] : List String) ∧ i ∈ (["国家", "省"] : List String) := by
  simp only [listedPair_1ad0fbf75278_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1ad0fbf75278_10 "投资人民防空工程建设" "国家" = true := by decide
example : listedPair_1ad0fbf75278_10 "投资人民防空工程建设" "省" = true := by decide
example : listedPair_1ad0fbf75278_10 "投资人民防空工程建设" "未列事项" = false := by decide
example : listedPair_1ad0fbf75278_10 "未列对象" "省" = false := by decide

/- 《吉林省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2
原文节选
第十七条（节选）　志愿服务的范围主要包括扶危济困、爱老助幼、帮孤助残、支教助学、抢险救灾、科技推广、医疗卫生、文化建设、治安防范、法律援助、环境保护、拥军优属、大型社会活动、应急救援等社会公益服务。
公共事项、地方职责及规范适用范围
-/
-- 主要范围中的部分事项。第一项取「志愿服务」这类主体或条件，第二项取「扶危济困」这类对应事项。
def listedPair_00447b73b3b8_17 (scope item : String) : Bool :=
  (["志愿服务"] : List String).contains scope && (["扶危济困", "爱老助幼", "帮孤助残", "支教助学", "抢险救灾", "科技推广", "医疗卫生", "文化建设", "法律援助"] : List String).contains item
theorem rule_00447b73b3b8_17 (s i : String) :
    listedPair_00447b73b3b8_17 s i = true ↔ s ∈ (["志愿服务"] : List String) ∧ i ∈ (["扶危济困", "爱老助幼", "帮孤助残", "支教助学", "抢险救灾", "科技推广", "医疗卫生", "文化建设", "法律援助"] : List String) := by
  simp only [listedPair_00447b73b3b8_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_00447b73b3b8_17 "志愿服务" "扶危济困" = true := by decide
example : listedPair_00447b73b3b8_17 "志愿服务" "法律援助" = true := by decide
example : listedPair_00447b73b3b8_17 "志愿服务" "未列事项" = false := by decide
example : listedPair_00447b73b3b8_17 "未列对象" "法律援助" = false := by decide

/- 《吉林省性病防治管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fd8de7f56
原文节选
第八条（节选）　有关单位要加强旅店业、浴室、游泳池（馆）及公共娱乐等行业和场所的性病预防和治安管理。
公共事项、地方职责及规范适用范围
-/
-- 有关单位应加强管理的行业与事项。第一项取「旅店业」这类主体或条件，第二项取「性病预防」这类对应事项。
def listedPair_6af593f55ae3_8 (scope item : String) : Bool :=
  (["旅店业", "浴室", "游泳池（馆）", "公共娱乐"] : List String).contains scope && (["性病预防", "治安管理"] : List String).contains item
theorem rule_6af593f55ae3_8 (s i : String) :
    listedPair_6af593f55ae3_8 s i = true ↔ s ∈ (["旅店业", "浴室", "游泳池（馆）", "公共娱乐"] : List String) ∧ i ∈ (["性病预防", "治安管理"] : List String) := by
  simp only [listedPair_6af593f55ae3_8, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6af593f55ae3_8 "旅店业" "性病预防" = true := by decide
example : listedPair_6af593f55ae3_8 "公共娱乐" "治安管理" = true := by decide
example : listedPair_6af593f55ae3_8 "旅店业" "未列事项" = false := by decide
example : listedPair_6af593f55ae3_8 "未列对象" "治安管理" = false := by decide

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第四十二条（节选）　鼓励森林经营管理单位建立林业有害生物防治专业队，承担林业有害生物防治任务。
公共事项、地方职责及规范适用范围
-/
-- 鼓励建立的组织。第一项取「森林经营管理单位」这类主体或条件，第二项取「林业有害生物防治专业队」这类对应事项。
def listedPair_49e360636412_42 (scope item : String) : Bool :=
  (["森林经营管理单位"] : List String).contains scope && (["林业有害生物防治专业队"] : List String).contains item
theorem rule_49e360636412_42 (s i : String) :
    listedPair_49e360636412_42 s i = true ↔ s ∈ (["森林经营管理单位"] : List String) ∧ i ∈ (["林业有害生物防治专业队"] : List String) := by
  simp only [listedPair_49e360636412_42, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_49e360636412_42 "森林经营管理单位" "林业有害生物防治专业队" = true := by decide
example : listedPair_49e360636412_42 "森林经营管理单位" "林业有害生物防治专业队" = true := by decide
example : listedPair_49e360636412_42 "森林经营管理单位" "未列事项" = false := by decide
example : listedPair_49e360636412_42 "未列对象" "林业有害生物防治专业队" = false := by decide

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第三十四条（节选）　平原地区的耕地，要按照造林规划的要求营造农田防护林，江河两岸、水库周围、铁路和公路两侧，要分别营造水源涵养林、护堤林、护岸林、护路林。
公共事项、地方职责及规范适用范围
-/
-- 仅判断按造林规划要求营造的林种。第一项取「平原地区的耕地」这类主体或条件，第二项取「农田防护林」这类对应事项。
def listedPair_686679d1da66_34 (scope item : String) : Bool :=
  (["平原地区的耕地"] : List String).contains scope && (["农田防护林"] : List String).contains item
theorem rule_686679d1da66_34 (s i : String) :
    listedPair_686679d1da66_34 s i = true ↔ s ∈ (["平原地区的耕地"] : List String) ∧ i ∈ (["农田防护林"] : List String) := by
  simp only [listedPair_686679d1da66_34, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_686679d1da66_34 "平原地区的耕地" "农田防护林" = true := by decide
example : listedPair_686679d1da66_34 "平原地区的耕地" "农田防护林" = true := by decide
example : listedPair_686679d1da66_34 "平原地区的耕地" "未列事项" = false := by decide
example : listedPair_686679d1da66_34 "未列对象" "农田防护林" = false := by decide

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第三十八条（节选）　民营经济组织中的中国共产党的组织和党员，按照中国共产党章程和有关党内法规开展党的活动，在促进民营经济组织健康发展中发挥党组织的政治引领作用和党员先锋模范作用。
公共事项、地方职责及规范适用范围
-/
-- 民营经济组织内开展党的活动的依据。第一项取「中国共产党的组织」这类主体或条件，第二项取「中国共产党章程」这类对应事项。
def listedPair_18a634f3a76b_38 (scope item : String) : Bool :=
  (["中国共产党的组织", "党员"] : List String).contains scope && (["中国共产党章程", "有关党内法规"] : List String).contains item
theorem rule_18a634f3a76b_38 (s i : String) :
    listedPair_18a634f3a76b_38 s i = true ↔ s ∈ (["中国共产党的组织", "党员"] : List String) ∧ i ∈ (["中国共产党章程", "有关党内法规"] : List String) := by
  simp only [listedPair_18a634f3a76b_38, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_18a634f3a76b_38 "中国共产党的组织" "中国共产党章程" = true := by decide
example : listedPair_18a634f3a76b_38 "党员" "有关党内法规" = true := by decide
example : listedPair_18a634f3a76b_38 "中国共产党的组织" "未列事项" = false := by decide
example : listedPair_18a634f3a76b_38 "未列对象" "有关党内法规" = false := by decide

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
原文节选
第七条（节选）　建立全省河湖管理保护信息系统平台，实行河湖管理保护信息共享，受理河湖管理保护投诉、举报，推动利用遥感、航摄、视频监控等科技手段对河湖进行监控，提高河湖管理保护数字化水平。
公共事项、地方职责及规范适用范围
-/
-- 纳入受理范围的事项。第一项取「河湖管理保护」这类主体或条件，第二项取「投诉」这类对应事项。
def listedPair_9a0e18412545_7 (scope item : String) : Bool :=
  (["河湖管理保护"] : List String).contains scope && (["投诉", "举报"] : List String).contains item
theorem rule_9a0e18412545_7 (s i : String) :
    listedPair_9a0e18412545_7 s i = true ↔ s ∈ (["河湖管理保护"] : List String) ∧ i ∈ (["投诉", "举报"] : List String) := by
  simp only [listedPair_9a0e18412545_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9a0e18412545_7 "河湖管理保护" "投诉" = true := by decide
example : listedPair_9a0e18412545_7 "河湖管理保护" "举报" = true := by decide
example : listedPair_9a0e18412545_7 "河湖管理保护" "未列事项" = false := by decide
example : listedPair_9a0e18412545_7 "未列对象" "举报" = false := by decide

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第四十一条（节选）　河道采砂许可证分为正本和副本，副本悬挂在采砂现场或者采砂机具上指定的位置，正本留存备查。
公共事项、地方职责及规范适用范围
-/
-- 许可证副本应悬挂在其中一类指定位置。第一项取「副本」这类主体或条件，第二项取「采砂现场」这类对应事项。
def listedPair_01dab53e3469_41 (scope item : String) : Bool :=
  (["副本"] : List String).contains scope && (["采砂现场", "采砂机具"] : List String).contains item
theorem rule_01dab53e3469_41 (s i : String) :
    listedPair_01dab53e3469_41 s i = true ↔ s ∈ (["副本"] : List String) ∧ i ∈ (["采砂现场", "采砂机具"] : List String) := by
  simp only [listedPair_01dab53e3469_41, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_01dab53e3469_41 "副本" "采砂现场" = true := by decide
example : listedPair_01dab53e3469_41 "副本" "采砂机具" = true := by decide
example : listedPair_01dab53e3469_41 "副本" "未列事项" = false := by decide
example : listedPair_01dab53e3469_41 "未列对象" "采砂机具" = false := by decide

/- 《吉林省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d8081191
原文节选
第十七条（节选）　科协要发挥科学技术普及工作主力军的作用，建设一支专业科学技术普及工作队伍，组织科学技术工作者开展群众性的科学技术普及工作，普及科学技术知识，捍卫科学尊严，传播科学思想和方法。
公共事项、地方职责及规范适用范围
-/
-- 建设专业队伍与组织群众性科普的责任。第一项取「科协」这类主体或条件，第二项取「科学技术普及工作队伍」这类对应事项。
def listedPair_574836463789_17 (scope item : String) : Bool :=
  (["科协"] : List String).contains scope && (["科学技术普及工作队伍", "群众性的科学技术普及工作"] : List String).contains item
theorem rule_574836463789_17 (s i : String) :
    listedPair_574836463789_17 s i = true ↔ s ∈ (["科协"] : List String) ∧ i ∈ (["科学技术普及工作队伍", "群众性的科学技术普及工作"] : List String) := by
  simp only [listedPair_574836463789_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_574836463789_17 "科协" "科学技术普及工作队伍" = true := by decide
example : listedPair_574836463789_17 "科协" "群众性的科学技术普及工作" = true := by decide
example : listedPair_574836463789_17 "科协" "未列事项" = false := by decide
example : listedPair_574836463789_17 "未列对象" "群众性的科学技术普及工作" = false := by decide

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第五十五条（节选）　第一条所称“三地三摇篮”，是指东北抗日联军创建地、东北解放战争发起地、抗美援朝后援地，新中国汽车工业的摇篮、新中国电影事业的摇篮、中国人民航空事业的摇篮。
公共事项、地方职责及规范适用范围
-/
-- 核对法定用语的组成。第一项取「三地三摇篮」这类主体或条件，第二项取「东北抗日联军创建地」这类对应事项。
def listedPair_72d025b3457e_55 (scope item : String) : Bool :=
  (["三地三摇篮"] : List String).contains scope && (["东北抗日联军创建地", "东北解放战争发起地", "抗美援朝后援地", "新中国汽车工业的摇篮", "新中国电影事业的摇篮", "中国人民航空事业的摇篮"] : List String).contains item
theorem rule_72d025b3457e_55 (s i : String) :
    listedPair_72d025b3457e_55 s i = true ↔ s ∈ (["三地三摇篮"] : List String) ∧ i ∈ (["东北抗日联军创建地", "东北解放战争发起地", "抗美援朝后援地", "新中国汽车工业的摇篮", "新中国电影事业的摇篮", "中国人民航空事业的摇篮"] : List String) := by
  simp only [listedPair_72d025b3457e_55, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_72d025b3457e_55 "三地三摇篮" "东北抗日联军创建地" = true := by decide
example : listedPair_72d025b3457e_55 "三地三摇篮" "中国人民航空事业的摇篮" = true := by decide
example : listedPair_72d025b3457e_55 "三地三摇篮" "未列事项" = false := by decide
example : listedPair_72d025b3457e_55 "未列对象" "中国人民航空事业的摇篮" = false := by decide

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文节选
第十八条（节选）　农村绿化要多形式、多层次、因地制宜地营造用材林、防护林、经济林、薪炭林、风景林、纪念林、种植纪念树及栽花、种草。
公共事项、地方职责及规范适用范围
-/
-- 因地制宜营造的林种。第一项取「农村绿化」这类主体或条件，第二项取「用材林」这类对应事项。
def listedPair_7d0bac280339_18 (scope item : String) : Bool :=
  (["农村绿化"] : List String).contains scope && (["用材林", "防护林", "经济林", "薪炭林", "风景林", "纪念林"] : List String).contains item
theorem rule_7d0bac280339_18 (s i : String) :
    listedPair_7d0bac280339_18 s i = true ↔ s ∈ (["农村绿化"] : List String) ∧ i ∈ (["用材林", "防护林", "经济林", "薪炭林", "风景林", "纪念林"] : List String) := by
  simp only [listedPair_7d0bac280339_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7d0bac280339_18 "农村绿化" "用材林" = true := by decide
example : listedPair_7d0bac280339_18 "农村绿化" "纪念林" = true := by decide
example : listedPair_7d0bac280339_18 "农村绿化" "未列事项" = false := by decide
example : listedPair_7d0bac280339_18 "未列对象" "纪念林" = false := by decide

/- 《吉林省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887af183f06
原文节选
第三条（节选）　本条例所称节约能源(以下简称节能)，是指加强用能管理，采取技术上可行、经济上合理以及环境和社会可以承受的措施，从能源生产到消费的各个环节，降低消耗、减少损失和污染物排放、制止浪费，科学、高效、合理地利用能源。
公共事项、地方职责及规范适用范围
-/
-- 定义要求措施满足的各方面条件。第一项取「节约能源」这类主体或条件，第二项取「技术上可行」这类对应事项。
def listedPair_208942c30fe6_3 (scope item : String) : Bool :=
  (["节约能源"] : List String).contains scope && (["技术上可行", "经济上合理", "环境和社会可以承受"] : List String).contains item
theorem rule_208942c30fe6_3 (s i : String) :
    listedPair_208942c30fe6_3 s i = true ↔ s ∈ (["节约能源"] : List String) ∧ i ∈ (["技术上可行", "经济上合理", "环境和社会可以承受"] : List String) := by
  simp only [listedPair_208942c30fe6_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_208942c30fe6_3 "节约能源" "技术上可行" = true := by decide
example : listedPair_208942c30fe6_3 "节约能源" "环境和社会可以承受" = true := by decide
example : listedPair_208942c30fe6_3 "节约能源" "未列事项" = false := by decide
example : listedPair_208942c30fe6_3 "未列对象" "环境和社会可以承受" = false := by decide

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第三十三条（节选）　非药品广告以及非药品的标签、说明书、包装和有关宣传资料，不得有涉及药品的宣传。
公共事项、地方职责及规范适用范围
-/
-- 限非药品范围，核对禁止宣传的载体。第一项取「非药品广告」这类主体或条件，第二项取「涉及药品的宣传」这类对应事项。
def listedPair_2ec210b2fe84_33 (scope item : String) : Bool :=
  (["非药品广告", "标签", "说明书", "包装", "有关宣传资料"] : List String).contains scope && (["涉及药品的宣传"] : List String).contains item
theorem rule_2ec210b2fe84_33 (s i : String) :
    listedPair_2ec210b2fe84_33 s i = true ↔ s ∈ (["非药品广告", "标签", "说明书", "包装", "有关宣传资料"] : List String) ∧ i ∈ (["涉及药品的宣传"] : List String) := by
  simp only [listedPair_2ec210b2fe84_33, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2ec210b2fe84_33 "非药品广告" "涉及药品的宣传" = true := by decide
example : listedPair_2ec210b2fe84_33 "有关宣传资料" "涉及药品的宣传" = true := by decide
example : listedPair_2ec210b2fe84_33 "非药品广告" "未列事项" = false := by decide
example : listedPair_2ec210b2fe84_33 "未列对象" "涉及药品的宣传" = false := by decide

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文节选
第十条（节选）　高句丽王城、王陵及贵族墓葬的下列文物为保护对象：（一）高句丽王城2座：丸都山城、国内城；
公共事项、地方职责及规范适用范围
-/
-- 保护对象中的两座王城。第一项取「高句丽王城」这类主体或条件，第二项取「丸都山城」这类对应事项。
def listedPair_37f9f0266aea_10 (scope item : String) : Bool :=
  (["高句丽王城"] : List String).contains scope && (["丸都山城", "国内城"] : List String).contains item
theorem rule_37f9f0266aea_10 (s i : String) :
    listedPair_37f9f0266aea_10 s i = true ↔ s ∈ (["高句丽王城"] : List String) ∧ i ∈ (["丸都山城", "国内城"] : List String) := by
  simp only [listedPair_37f9f0266aea_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_37f9f0266aea_10 "高句丽王城" "丸都山城" = true := by decide
example : listedPair_37f9f0266aea_10 "高句丽王城" "国内城" = true := by decide
example : listedPair_37f9f0266aea_10 "高句丽王城" "未列事项" = false := by decide
example : listedPair_37f9f0266aea_10 "未列对象" "国内城" = false := by decide

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文节选
第二条（节选）　本条例所称保护区的范围和界线以国务院批准确定的为准。
公共事项、地方职责及规范适用范围
-/
-- 本条例保护区以该机关批准确定为准。第一项取「范围」这类主体或条件，第二项取「国务院」这类对应事项。
def listedPair_9c86af92abd7_2 (scope item : String) : Bool :=
  (["范围", "界线"] : List String).contains scope && (["国务院"] : List String).contains item
theorem rule_9c86af92abd7_2 (s i : String) :
    listedPair_9c86af92abd7_2 s i = true ↔ s ∈ (["范围", "界线"] : List String) ∧ i ∈ (["国务院"] : List String) := by
  simp only [listedPair_9c86af92abd7_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9c86af92abd7_2 "范围" "国务院" = true := by decide
example : listedPair_9c86af92abd7_2 "界线" "国务院" = true := by decide
example : listedPair_9c86af92abd7_2 "范围" "未列事项" = false := by decide
example : listedPair_9c86af92abd7_2 "未列对象" "国务院" = false := by decide

/- 《长春经济技术开发区劳动管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f26a4b323c
原文节选
第九条（节选）　劳动合同中应约定劳动合同期限、工作内容、劳动报酬、劳动保护和劳动条件、劳动纪律、劳动合同终止的条件、违反劳动合同的责任及双方当事人认为需要规定的其他事项。
公共事项、地方职责及规范适用范围
-/
-- 应当约定的明列事项，其他约定另计。第一项取「劳动合同」这类主体或条件，第二项取「劳动合同期限」这类对应事项。
def listedPair_c55ebd8bb030_9 (scope item : String) : Bool :=
  (["劳动合同"] : List String).contains scope && (["劳动合同期限", "工作内容", "劳动报酬", "劳动保护和劳动条件", "劳动纪律", "劳动合同终止的条件", "违反劳动合同的责任"] : List String).contains item
theorem rule_c55ebd8bb030_9 (s i : String) :
    listedPair_c55ebd8bb030_9 s i = true ↔ s ∈ (["劳动合同"] : List String) ∧ i ∈ (["劳动合同期限", "工作内容", "劳动报酬", "劳动保护和劳动条件", "劳动纪律", "劳动合同终止的条件", "违反劳动合同的责任"] : List String) := by
  simp only [listedPair_c55ebd8bb030_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c55ebd8bb030_9 "劳动合同" "劳动合同期限" = true := by decide
example : listedPair_c55ebd8bb030_9 "劳动合同" "违反劳动合同的责任" = true := by decide
example : listedPair_c55ebd8bb030_9 "劳动合同" "未列事项" = false := by decide
example : listedPair_c55ebd8bb030_9 "未列对象" "违反劳动合同的责任" = false := by decide

end LocalLaw.Supplement
