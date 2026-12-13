import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第六条（节选）　自治区全面持续巩固拓展脱贫攻坚成果，保持主要帮扶政策总体稳定，确保过渡期政策的连续性，实现巩固拓展脱贫攻坚成果同乡村振兴有效衔接。
制度、人员、事项和地区的法定对应
-/
-- 巩固脱贫成果的政策连续性要求。第一项取「主要帮扶政策」这类主体或条件，第二项取「总体稳定」这类对应事项。
def listedPair_6de1e1ec983d_6 (scope item : String) : Bool :=
  (["主要帮扶政策"] : List String).contains scope && (["总体稳定"] : List String).contains item
theorem rule_6de1e1ec983d_6 (s i : String) :
    listedPair_6de1e1ec983d_6 s i = true ↔ s ∈ (["主要帮扶政策"] : List String) ∧ i ∈ (["总体稳定"] : List String) := by
  simp only [listedPair_6de1e1ec983d_6, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6de1e1ec983d_6 "主要帮扶政策" "总体稳定" = true := by decide
example : listedPair_6de1e1ec983d_6 "主要帮扶政策" "总体稳定" = true := by decide
example : listedPair_6de1e1ec983d_6 "主要帮扶政策" "未列事项" = false := by decide
example : listedPair_6de1e1ec983d_6 "未列对象" "总体稳定" = false := by decide

/- 《西藏自治区公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a75d412151e
原文节选
第二十九条（节选）　辅警服装和必要的安全防护装备按照有关配备标准，参照人民警察的配发周期进行配发。
制度、人员、事项和地区的法定对应
-/
-- 按有关标准发放时的周期参照。第一项取「辅警服装」这类主体或条件，第二项取「人民警察的配发周期」这类对应事项。
def listedPair_07d966e92372_29 (scope item : String) : Bool :=
  (["辅警服装"] : List String).contains scope && (["人民警察的配发周期"] : List String).contains item
theorem rule_07d966e92372_29 (s i : String) :
    listedPair_07d966e92372_29 s i = true ↔ s ∈ (["辅警服装"] : List String) ∧ i ∈ (["人民警察的配发周期"] : List String) := by
  simp only [listedPair_07d966e92372_29, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_07d966e92372_29 "辅警服装" "人民警察的配发周期" = true := by decide
example : listedPair_07d966e92372_29 "辅警服装" "人民警察的配发周期" = true := by decide
example : listedPair_07d966e92372_29 "辅警服装" "未列事项" = false := by decide
example : listedPair_07d966e92372_29 "未列对象" "人民警察的配发周期" = false := by decide

/- 《西藏自治区反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177658d117d0ed3
原文节选
第九条（节选）　自治区应当加强反间谍安全防范军民融合发展，推进基础设施共建共享、社会服务保障统筹、军地公共安全合作、边防民防融合建设，巩固军政军民团结，提高反间谍安全防范综合能力。
制度、人员、事项和地区的法定对应
-/
-- 工作协作涉及的公共事务。第一项取「自治区」这类主体或条件，第二项取「基础设施共建共享」这类对应事项。
def listedPair_2e27e3878e01_9 (scope item : String) : Bool :=
  (["自治区"] : List String).contains scope && (["基础设施共建共享", "社会服务保障统筹"] : List String).contains item
theorem rule_2e27e3878e01_9 (s i : String) :
    listedPair_2e27e3878e01_9 s i = true ↔ s ∈ (["自治区"] : List String) ∧ i ∈ (["基础设施共建共享", "社会服务保障统筹"] : List String) := by
  simp only [listedPair_2e27e3878e01_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2e27e3878e01_9 "自治区" "基础设施共建共享" = true := by decide
example : listedPair_2e27e3878e01_9 "自治区" "社会服务保障统筹" = true := by decide
example : listedPair_2e27e3878e01_9 "自治区" "未列事项" = false := by decide
example : listedPair_2e27e3878e01_9 "未列对象" "社会服务保障统筹" = false := by decide

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第三条（节选）　西藏是青藏高原的主体，是重要的国家生态安全屏障。
制度、人员、事项和地区的法定对应
-/
-- 本条确定的地理和生态定位。第一项取「西藏」这类主体或条件，第二项取「青藏高原的主体」这类对应事项。
def listedPair_a6481f2fc140_3 (scope item : String) : Bool :=
  (["西藏"] : List String).contains scope && (["青藏高原的主体", "国家生态安全屏障"] : List String).contains item
theorem rule_a6481f2fc140_3 (s i : String) :
    listedPair_a6481f2fc140_3 s i = true ↔ s ∈ (["西藏"] : List String) ∧ i ∈ (["青藏高原的主体", "国家生态安全屏障"] : List String) := by
  simp only [listedPair_a6481f2fc140_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a6481f2fc140_3 "西藏" "青藏高原的主体" = true := by decide
example : listedPair_a6481f2fc140_3 "西藏" "国家生态安全屏障" = true := by decide
example : listedPair_a6481f2fc140_3 "西藏" "未列事项" = false := by decide
example : listedPair_a6481f2fc140_3 "未列对象" "国家生态安全屏障" = false := by decide

/- 《西藏自治区学习、使用和发展藏语文的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab83d005192d
原文节选
第六条（节选）　义务教育阶段，以藏语文和国家通用语言文字作为基本的教育教学用语用字，开设藏语文、国家通用语言文字课程，适时开设外语课程。
制度、人员、事项和地区的法定对应
-/
-- 本条规定的基本教育教学用语用字。第一项取「义务教育阶段」这类主体或条件，第二项取「藏语文」这类对应事项。
def listedPair_530fdc978db8_6 (scope item : String) : Bool :=
  (["义务教育阶段"] : List String).contains scope && (["藏语文", "国家通用语言文字"] : List String).contains item
theorem rule_530fdc978db8_6 (s i : String) :
    listedPair_530fdc978db8_6 s i = true ↔ s ∈ (["义务教育阶段"] : List String) ∧ i ∈ (["藏语文", "国家通用语言文字"] : List String) := by
  simp only [listedPair_530fdc978db8_6, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_530fdc978db8_6 "义务教育阶段" "藏语文" = true := by decide
example : listedPair_530fdc978db8_6 "义务教育阶段" "国家通用语言文字" = true := by decide
example : listedPair_530fdc978db8_6 "义务教育阶段" "未列事项" = false := by decide
example : listedPair_530fdc978db8_6 "未列对象" "国家通用语言文字" = false := by decide

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文节选
第三十九条（节选）　人民防空法规教育和人民防空宣传应纳入国防教育和普法规划。
制度、人员、事项和地区的法定对应
-/
-- 应当纳入的教育及规划。第一项取「人民防空法规教育」这类主体或条件，第二项取「国防教育」这类对应事项。
def listedPair_06ea8b6e57bf_39 (scope item : String) : Bool :=
  (["人民防空法规教育", "人民防空宣传"] : List String).contains scope && (["国防教育", "普法规划"] : List String).contains item
theorem rule_06ea8b6e57bf_39 (s i : String) :
    listedPair_06ea8b6e57bf_39 s i = true ↔ s ∈ (["人民防空法规教育", "人民防空宣传"] : List String) ∧ i ∈ (["国防教育", "普法规划"] : List String) := by
  simp only [listedPair_06ea8b6e57bf_39, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_06ea8b6e57bf_39 "人民防空法规教育" "国防教育" = true := by decide
example : listedPair_06ea8b6e57bf_39 "人民防空宣传" "普法规划" = true := by decide
example : listedPair_06ea8b6e57bf_39 "人民防空法规教育" "未列事项" = false := by decide
example : listedPair_06ea8b6e57bf_39 "未列对象" "普法规划" = false := by decide

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文节选
第四十三条（节选）　城市居民和农牧民的人民防空教育，由城乡基层人民政府组织实施。
制度、人员、事项和地区的法定对应
-/
-- 教育组织实施机关。第一项取「城市居民」这类主体或条件，第二项取「城乡基层人民政府」这类对应事项。
def listedPair_06ea8b6e57bf_43 (scope item : String) : Bool :=
  (["城市居民", "农牧民"] : List String).contains scope && (["城乡基层人民政府"] : List String).contains item
theorem rule_06ea8b6e57bf_43 (s i : String) :
    listedPair_06ea8b6e57bf_43 s i = true ↔ s ∈ (["城市居民", "农牧民"] : List String) ∧ i ∈ (["城乡基层人民政府"] : List String) := by
  simp only [listedPair_06ea8b6e57bf_43, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_06ea8b6e57bf_43 "城市居民" "城乡基层人民政府" = true := by decide
example : listedPair_06ea8b6e57bf_43 "农牧民" "城乡基层人民政府" = true := by decide
example : listedPair_06ea8b6e57bf_43 "城市居民" "未列事项" = false := by decide
example : listedPair_06ea8b6e57bf_43 "未列对象" "城乡基层人民政府" = false := by decide

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文节选
第四十四条（节选）　新闻、出版、广播、电影、电视、文化等部门，应履行人民防空宣传教育的义务。
制度、人员、事项和地区的法定对应
-/
-- 相关部门履行的教育义务。第一项取「新闻」这类主体或条件，第二项取「人民防空宣传教育」这类对应事项。
def listedPair_06ea8b6e57bf_44 (scope item : String) : Bool :=
  (["新闻", "出版", "广播", "电影", "电视", "文化"] : List String).contains scope && (["人民防空宣传教育"] : List String).contains item
theorem rule_06ea8b6e57bf_44 (s i : String) :
    listedPair_06ea8b6e57bf_44 s i = true ↔ s ∈ (["新闻", "出版", "广播", "电影", "电视", "文化"] : List String) ∧ i ∈ (["人民防空宣传教育"] : List String) := by
  simp only [listedPair_06ea8b6e57bf_44, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_06ea8b6e57bf_44 "新闻" "人民防空宣传教育" = true := by decide
example : listedPair_06ea8b6e57bf_44 "文化" "人民防空宣传教育" = true := by decide
example : listedPair_06ea8b6e57bf_44 "新闻" "未列事项" = false := by decide
example : listedPair_06ea8b6e57bf_44 "未列对象" "人民防空宣传教育" = false := by decide

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第二十条（节选）　市辖区、县、乡、民族乡、镇人民代表大会的代表名额分配到选区，按照选区进行选举。
制度、人员、事项和地区的法定对应
-/
-- 分配代表名额和开展选举的单位。第一项取「市辖区」这类主体或条件，第二项取「选区」这类对应事项。
def listedPair_758e72528b0c_20 (scope item : String) : Bool :=
  (["市辖区", "县", "乡", "民族乡", "镇"] : List String).contains scope && (["选区"] : List String).contains item
theorem rule_758e72528b0c_20 (s i : String) :
    listedPair_758e72528b0c_20 s i = true ↔ s ∈ (["市辖区", "县", "乡", "民族乡", "镇"] : List String) ∧ i ∈ (["选区"] : List String) := by
  simp only [listedPair_758e72528b0c_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_758e72528b0c_20 "市辖区" "选区" = true := by decide
example : listedPair_758e72528b0c_20 "镇" "选区" = true := by decide
example : listedPair_758e72528b0c_20 "市辖区" "未列事项" = false := by decide
example : listedPair_758e72528b0c_20 "未列对象" "选区" = false := by decide

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第四十七条（节选）　事故调查组必要时应聘请专家对有关问题进行鉴定。
制度、人员、事项和地区的法定对应
-/
-- 必要时聘请开展鉴定的主体。第一项取「事故调查组」这类主体或条件，第二项取「专家」这类对应事项。
def listedPair_6dd67b2d6b66_47 (scope item : String) : Bool :=
  (["事故调查组"] : List String).contains scope && (["专家"] : List String).contains item
theorem rule_6dd67b2d6b66_47 (s i : String) :
    listedPair_6dd67b2d6b66_47 s i = true ↔ s ∈ (["事故调查组"] : List String) ∧ i ∈ (["专家"] : List String) := by
  simp only [listedPair_6dd67b2d6b66_47, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6dd67b2d6b66_47 "事故调查组" "专家" = true := by decide
example : listedPair_6dd67b2d6b66_47 "事故调查组" "专家" = true := by decide
example : listedPair_6dd67b2d6b66_47 "事故调查组" "未列事项" = false := by decide
example : listedPair_6dd67b2d6b66_47 "未列对象" "专家" = false := by decide

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文节选
第三十三条（节选）　本办法所称的野生动物产品是指：野生动物的任何部分及其衍生物。
制度、人员、事项和地区的法定对应
-/
-- 定义中所列两类对象。第一项取「野生动物产品」这类主体或条件，第二项取「任何部分」这类对应事项。
def listedPair_87584af74f84_33 (scope item : String) : Bool :=
  (["野生动物产品"] : List String).contains scope && (["任何部分", "衍生物"] : List String).contains item
theorem rule_87584af74f84_33 (s i : String) :
    listedPair_87584af74f84_33 s i = true ↔ s ∈ (["野生动物产品"] : List String) ∧ i ∈ (["任何部分", "衍生物"] : List String) := by
  simp only [listedPair_87584af74f84_33, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_87584af74f84_33 "野生动物产品" "任何部分" = true := by decide
example : listedPair_87584af74f84_33 "野生动物产品" "衍生物" = true := by decide
example : listedPair_87584af74f84_33 "野生动物产品" "未列事项" = false := by decide
example : listedPair_87584af74f84_33 "未列对象" "衍生物" = false := by decide

/- 《西藏自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019758fa7d6c6b58
原文节选
第五条（节选）　在本自治区集会、游行、示威的主管机关是集会、游行、示威举行地的地、市、县公安处、局。
制度、人员、事项和地区的法定对应
-/
-- 本自治区一般情形下确定主管机关的地域依据。第一项取「集会」这类主体或条件，第二项取「举行地」这类对应事项。
def listedPair_c081b77cdcfa_5 (scope item : String) : Bool :=
  (["集会", "游行", "示威"] : List String).contains scope && (["举行地"] : List String).contains item
theorem rule_c081b77cdcfa_5 (s i : String) :
    listedPair_c081b77cdcfa_5 s i = true ↔ s ∈ (["集会", "游行", "示威"] : List String) ∧ i ∈ (["举行地"] : List String) := by
  simp only [listedPair_c081b77cdcfa_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c081b77cdcfa_5 "集会" "举行地" = true := by decide
example : listedPair_c081b77cdcfa_5 "示威" "举行地" = true := by decide
example : listedPair_c081b77cdcfa_5 "集会" "未列事项" = false := by decide
example : listedPair_c081b77cdcfa_5 "未列对象" "举行地" = false := by decide

/- 《西藏自治区实施《中华人民共和国青藏高原生态保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e4d2f607547
原文节选
第十二条（节选）　自治区通过政策支持、科技支撑、资金保障、监测监管、宣传教育等措施，
制度、人员、事项和地区的法定对应
-/
-- 加强保护的措施。第一项取「自治区」这类主体或条件，第二项取「政策支持」这类对应事项。
def listedPair_ded72bf6e466_12 (scope item : String) : Bool :=
  (["自治区"] : List String).contains scope && (["政策支持", "科技支撑", "资金保障", "监测监管", "宣传教育"] : List String).contains item
theorem rule_ded72bf6e466_12 (s i : String) :
    listedPair_ded72bf6e466_12 s i = true ↔ s ∈ (["自治区"] : List String) ∧ i ∈ (["政策支持", "科技支撑", "资金保障", "监测监管", "宣传教育"] : List String) := by
  simp only [listedPair_ded72bf6e466_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ded72bf6e466_12 "自治区" "政策支持" = true := by decide
example : listedPair_ded72bf6e466_12 "自治区" "宣传教育" = true := by decide
example : listedPair_ded72bf6e466_12 "自治区" "未列事项" = false := by decide
example : listedPair_ded72bf6e466_12 "未列对象" "宣传教育" = false := by decide

/- 《西藏自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f35d960a1
原文节选
第二十一条（节选）　干旱灾害按照区域耕地和草场等受旱的面积与程度以及因干旱导致饮水困难人口的数量，分为轻度干旱、中度干旱、严重干旱、特大干旱四级。
制度、人员、事项和地区的法定对应
-/
-- 仅核对等级名称，灾情认定另计。第一项取「干旱灾害」这类主体或条件，第二项取「轻度干旱」这类对应事项。
def listedPair_cc96109000b4_21 (scope item : String) : Bool :=
  (["干旱灾害"] : List String).contains scope && (["轻度干旱", "中度干旱", "严重干旱", "特大干旱"] : List String).contains item
theorem rule_cc96109000b4_21 (s i : String) :
    listedPair_cc96109000b4_21 s i = true ↔ s ∈ (["干旱灾害"] : List String) ∧ i ∈ (["轻度干旱", "中度干旱", "严重干旱", "特大干旱"] : List String) := by
  simp only [listedPair_cc96109000b4_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_cc96109000b4_21 "干旱灾害" "轻度干旱" = true := by decide
example : listedPair_cc96109000b4_21 "干旱灾害" "特大干旱" = true := by decide
example : listedPair_cc96109000b4_21 "干旱灾害" "未列事项" = false := by decide
example : listedPair_cc96109000b4_21 "未列对象" "特大干旱" = false := by decide

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第七条（节选）　自治区赋予所有改革发展以彰显中华民族共同体意识的意义，以维护统一、反对分裂的意义，以改善民生、凝聚人心的意义，创建全国民族团结进步模范区、高原经济高质量发展先行区、国家生态文明高地、国家固边兴边富民行动示范区。
制度、人员、事项和地区的法定对应
-/
-- 自治区列举的改革发展意义。第一项取「改革发展」这类主体或条件，第二项取「维护统一」这类对应事项。
def listedPair_a8e2555458c8_7 (scope item : String) : Bool :=
  (["改革发展"] : List String).contains scope && (["维护统一", "反对分裂", "改善民生"] : List String).contains item
theorem rule_a8e2555458c8_7 (s i : String) :
    listedPair_a8e2555458c8_7 s i = true ↔ s ∈ (["改革发展"] : List String) ∧ i ∈ (["维护统一", "反对分裂", "改善民生"] : List String) := by
  simp only [listedPair_a8e2555458c8_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a8e2555458c8_7 "改革发展" "维护统一" = true := by decide
example : listedPair_a8e2555458c8_7 "改革发展" "改善民生" = true := by decide
example : listedPair_a8e2555458c8_7 "改革发展" "未列事项" = false := by decide
example : listedPair_a8e2555458c8_7 "未列对象" "改善民生" = false := by decide

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第四十八条（节选）　鼓励、引导公众聚集场所和生产、储存、运输、销售易燃易爆危险品的企业投保火灾公众责任保险。
制度、人员、事项和地区的法定对应
-/
-- 鼓励引导投保，企业限原文明列危险品行业。第一项取「公众聚集场所」这类主体或条件，第二项取「火灾公众责任保险」这类对应事项。
def listedPair_a62c00e7ea04_48 (scope item : String) : Bool :=
  (["公众聚集场所", "企业"] : List String).contains scope && (["火灾公众责任保险"] : List String).contains item
theorem rule_a62c00e7ea04_48 (s i : String) :
    listedPair_a62c00e7ea04_48 s i = true ↔ s ∈ (["公众聚集场所", "企业"] : List String) ∧ i ∈ (["火灾公众责任保险"] : List String) := by
  simp only [listedPair_a62c00e7ea04_48, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a62c00e7ea04_48 "公众聚集场所" "火灾公众责任保险" = true := by decide
example : listedPair_a62c00e7ea04_48 "企业" "火灾公众责任保险" = true := by decide
example : listedPair_a62c00e7ea04_48 "公众聚集场所" "未列事项" = false := by decide
example : listedPair_a62c00e7ea04_48 "未列对象" "火灾公众责任保险" = false := by decide

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第四十四条（节选）　自治区社会治安综合治理部门根据本条例制定见义勇为人员评定条件和表彰奖励的具体办法。
制度、人员、事项和地区的法定对应
-/
-- 制定见义勇为人员相关办法的责任。第一项取「自治区社会治安综合治理部门」这类主体或条件，第二项取「评定条件」这类对应事项。
def listedPair_9964549933cd_44 (scope item : String) : Bool :=
  (["自治区社会治安综合治理部门"] : List String).contains scope && (["评定条件", "表彰奖励"] : List String).contains item
theorem rule_9964549933cd_44 (s i : String) :
    listedPair_9964549933cd_44 s i = true ↔ s ∈ (["自治区社会治安综合治理部门"] : List String) ∧ i ∈ (["评定条件", "表彰奖励"] : List String) := by
  simp only [listedPair_9964549933cd_44, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9964549933cd_44 "自治区社会治安综合治理部门" "评定条件" = true := by decide
example : listedPair_9964549933cd_44 "自治区社会治安综合治理部门" "表彰奖励" = true := by decide
example : listedPair_9964549933cd_44 "自治区社会治安综合治理部门" "未列事项" = false := by decide
example : listedPair_9964549933cd_44 "未列对象" "表彰奖励" = false := by decide

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第四十二条（节选）　邮电运输车辆和供通信用自备发电机所需油料，按用油计划保证供应。
制度、人员、事项和地区的法定对应
-/
-- 保障所需油料供应的依据，自备发电机限供通信用。第一项取「邮电运输车辆」这类主体或条件，第二项取「用油计划」这类对应事项。
def listedPair_c351da1cef2c_42 (scope item : String) : Bool :=
  (["邮电运输车辆", "自备发电机"] : List String).contains scope && (["用油计划"] : List String).contains item
theorem rule_c351da1cef2c_42 (s i : String) :
    listedPair_c351da1cef2c_42 s i = true ↔ s ∈ (["邮电运输车辆", "自备发电机"] : List String) ∧ i ∈ (["用油计划"] : List String) := by
  simp only [listedPair_c351da1cef2c_42, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c351da1cef2c_42 "邮电运输车辆" "用油计划" = true := by decide
example : listedPair_c351da1cef2c_42 "自备发电机" "用油计划" = true := by decide
example : listedPair_c351da1cef2c_42 "邮电运输车辆" "未列事项" = false := by decide
example : listedPair_c351da1cef2c_42 "未列对象" "用油计划" = false := by decide

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第四十五条（节选）　邮电部门在自治区内开办的各种邮电业务，应逐步做到藏汉两种语言文字并用。
制度、人员、事项和地区的法定对应
-/
-- 自治区内邮电部门逐步实现的服务要求。第一项取「邮电业务」这类主体或条件，第二项取「藏汉两种语言文字并用」这类对应事项。
def listedPair_c351da1cef2c_45 (scope item : String) : Bool :=
  (["邮电业务"] : List String).contains scope && (["藏汉两种语言文字并用"] : List String).contains item
theorem rule_c351da1cef2c_45 (s i : String) :
    listedPair_c351da1cef2c_45 s i = true ↔ s ∈ (["邮电业务"] : List String) ∧ i ∈ (["藏汉两种语言文字并用"] : List String) := by
  simp only [listedPair_c351da1cef2c_45, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c351da1cef2c_45 "邮电业务" "藏汉两种语言文字并用" = true := by decide
example : listedPair_c351da1cef2c_45 "邮电业务" "藏汉两种语言文字并用" = true := by decide
example : listedPair_c351da1cef2c_45 "邮电业务" "未列事项" = false := by decide
example : listedPair_c351da1cef2c_45 "未列对象" "藏汉两种语言文字并用" = false := by decide

end LocalLaw.Supplement
