import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文节选
第六条（节选）　分洪区围堤、涵闸、泵站、排灌沟渠、安全区（台）、避水楼、转移公路（桥涵）、码头、转移安置房、专用通信、报警设施、升船机、救生设备、防护林、分洪标志及安全区围堤、抽水机台、临时避洪预留地等，均属水工程的分洪保安设施。
公共政策、机构分工与行政管理事项
-/
-- 限指定分洪区内列明设施的法定归类。第一项取「围堤」这类主体或条件，第二项取「分洪保安设施」这类对应事项。
def listedPair_65e679f0a48d_6 (scope item : String) : Bool :=
  (["围堤", "涵闸", "泵站", "排灌沟渠", "避水楼", "码头", "转移安置房"] : List String).contains scope && (["分洪保安设施"] : List String).contains item
theorem rule_65e679f0a48d_6 (s i : String) :
    listedPair_65e679f0a48d_6 s i = true ↔ s ∈ (["围堤", "涵闸", "泵站", "排灌沟渠", "避水楼", "码头", "转移安置房"] : List String) ∧ i ∈ (["分洪保安设施"] : List String) := by
  simp only [listedPair_65e679f0a48d_6, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_65e679f0a48d_6 "围堤" "分洪保安设施" = true := by decide
example : listedPair_65e679f0a48d_6 "转移安置房" "分洪保安设施" = true := by decide
example : listedPair_65e679f0a48d_6 "围堤" "未列事项" = false := by decide
example : listedPair_65e679f0a48d_6 "未列对象" "分洪保安设施" = false := by decide

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第四十五条（节选）　交通运输、邮政、电信、医药卫生、食品和粮食供应、工程建筑、能源化工、大型水利设施、民用核设施、新闻媒体、国防科研生产和市政设施保障等依法担负国防勤务的单位，应当按照专业对口、人员精干、应急有效的原则组建专业保障队伍，定期进行训练、演练，配备相关专业技术装备器材，提高专业保障队伍快速动员和遂行国防勤务能力。
公共政策、机构分工与行政管理事项
-/
-- 仅列组建应遵循的原则。第一项取「依法担负国防勤务的单位」这类主体或条件，第二项取「专业对口」这类对应事项。
def listedPair_34a2ba448c9c_45 (scope item : String) : Bool :=
  (["依法担负国防勤务的单位"] : List String).contains scope && (["专业对口", "人员精干", "应急有效"] : List String).contains item
theorem rule_34a2ba448c9c_45 (s i : String) :
    listedPair_34a2ba448c9c_45 s i = true ↔ s ∈ (["依法担负国防勤务的单位"] : List String) ∧ i ∈ (["专业对口", "人员精干", "应急有效"] : List String) := by
  simp only [listedPair_34a2ba448c9c_45, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_34a2ba448c9c_45 "依法担负国防勤务的单位" "专业对口" = true := by decide
example : listedPair_34a2ba448c9c_45 "依法担负国防勤务的单位" "应急有效" = true := by decide
example : listedPair_34a2ba448c9c_45 "依法担负国防勤务的单位" "未列事项" = false := by decide
example : listedPair_34a2ba448c9c_45 "未列对象" "应急有效" = false := by decide

/- 《湖北省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9d00d3a92
原文节选
第十七条（节选）　公民临床用血，只交付国家规定的有关费用。
公共政策、机构分工与行政管理事项
-/
-- 付费范围限于国家规定。第一项取「公民临床用血」这类主体或条件，第二项取「国家规定的有关费用」这类对应事项。
def listedPair_464f23542bda_17 (scope item : String) : Bool :=
  (["公民临床用血"] : List String).contains scope && (["国家规定的有关费用"] : List String).contains item
theorem rule_464f23542bda_17 (s i : String) :
    listedPair_464f23542bda_17 s i = true ↔ s ∈ (["公民临床用血"] : List String) ∧ i ∈ (["国家规定的有关费用"] : List String) := by
  simp only [listedPair_464f23542bda_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_464f23542bda_17 "公民临床用血" "国家规定的有关费用" = true := by decide
example : listedPair_464f23542bda_17 "公民临床用血" "国家规定的有关费用" = true := by decide
example : listedPair_464f23542bda_17 "公民临床用血" "未列事项" = false := by decide
example : listedPair_464f23542bda_17 "未列对象" "国家规定的有关费用" = false := by decide

/- 《湖北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8c23e3966
原文节选
第十二条（节选）　基干民兵、预备役部队、国防动员各专业保障队伍应当统筹规划，分别编组。
公共政策、机构分工与行政管理事项
-/
-- 明确规划和组织原则。第一项取「基干民兵」这类主体或条件，第二项取「统筹规划」这类对应事项。
def listedPair_0a42eeb04ecb_12 (scope item : String) : Bool :=
  (["基干民兵", "预备役部队", "国防动员各专业保障队伍"] : List String).contains scope && (["统筹规划", "分别编组"] : List String).contains item
theorem rule_0a42eeb04ecb_12 (s i : String) :
    listedPair_0a42eeb04ecb_12 s i = true ↔ s ∈ (["基干民兵", "预备役部队", "国防动员各专业保障队伍"] : List String) ∧ i ∈ (["统筹规划", "分别编组"] : List String) := by
  simp only [listedPair_0a42eeb04ecb_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0a42eeb04ecb_12 "基干民兵" "统筹规划" = true := by decide
example : listedPair_0a42eeb04ecb_12 "国防动员各专业保障队伍" "分别编组" = true := by decide
example : listedPair_0a42eeb04ecb_12 "基干民兵" "未列事项" = false := by decide
example : listedPair_0a42eeb04ecb_12 "未列对象" "分别编组" = false := by decide

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第九条（节选）　列入国家级和省级畜禽遗传资源保护名录的保种场、保护区、基因库，应当保存畜禽优良基因，依法利用畜禽遗传资源，不得擅自处理受保护的畜禽遗传资源。
公共政策、机构分工与行政管理事项
-/
-- 限列入所列名录的机构与受保护资源管理禁令。第一项取「保种场」这类主体或条件，第二项取「不得擅自处理」这类对应事项。
def listedPair_84aaa05e14de_9 (scope item : String) : Bool :=
  (["保种场", "保护区", "基因库"] : List String).contains scope && (["不得擅自处理"] : List String).contains item
theorem rule_84aaa05e14de_9 (s i : String) :
    listedPair_84aaa05e14de_9 s i = true ↔ s ∈ (["保种场", "保护区", "基因库"] : List String) ∧ i ∈ (["不得擅自处理"] : List String) := by
  simp only [listedPair_84aaa05e14de_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_84aaa05e14de_9 "保种场" "不得擅自处理" = true := by decide
example : listedPair_84aaa05e14de_9 "基因库" "不得擅自处理" = true := by decide
example : listedPair_84aaa05e14de_9 "保种场" "未列事项" = false := by decide
example : listedPair_84aaa05e14de_9 "未列对象" "不得擅自处理" = false := by decide

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第三十一条（节选）　畜禽养殖禁止使用国家明令禁止的违禁物、激素类药品、人药、假劣兽药以及其他对动物和人体具有直接或者潜在危害的物质。
公共政策、机构分工与行政管理事项
-/
-- 禁止使用的部分物质类别，违禁物限国家明令禁止。第一项取「畜禽养殖」这类主体或条件，第二项取「违禁物」这类对应事项。
def listedPair_84aaa05e14de_31 (scope item : String) : Bool :=
  (["畜禽养殖"] : List String).contains scope && (["违禁物", "激素类药品", "人药", "假劣兽药"] : List String).contains item
theorem rule_84aaa05e14de_31 (s i : String) :
    listedPair_84aaa05e14de_31 s i = true ↔ s ∈ (["畜禽养殖"] : List String) ∧ i ∈ (["违禁物", "激素类药品", "人药", "假劣兽药"] : List String) := by
  simp only [listedPair_84aaa05e14de_31, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_84aaa05e14de_31 "畜禽养殖" "违禁物" = true := by decide
example : listedPair_84aaa05e14de_31 "畜禽养殖" "假劣兽药" = true := by decide
example : listedPair_84aaa05e14de_31 "畜禽养殖" "未列事项" = false := by decide
example : listedPair_84aaa05e14de_31 "未列对象" "假劣兽药" = false := by decide

end LocalLaw.Supplement
