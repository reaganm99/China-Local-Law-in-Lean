import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第二十二条（节选）　宗教活动场所应当建立并落实安全防范制度，明确治安保卫人员及其职责，安装符合公共安全相关标准和技术要求的物防、技防设施，并保障设施正常运行。
法规适用、工作职责和服务内容
-/
-- 只列制度与岗位管理事项。第一项取「宗教活动场所」这类主体或条件，第二项取「建立并落实安全防范制度」这类对应事项。
def listedPair_39a4b2aab65b_22 (scope item : String) : Bool :=
  (["宗教活动场所"] : List String).contains scope && (["建立并落实安全防范制度", "明确治安保卫人员及其职责"] : List String).contains item
theorem rule_39a4b2aab65b_22 (s i : String) :
    listedPair_39a4b2aab65b_22 s i = true ↔ s ∈ (["宗教活动场所"] : List String) ∧ i ∈ (["建立并落实安全防范制度", "明确治安保卫人员及其职责"] : List String) := by
  simp only [listedPair_39a4b2aab65b_22, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_39a4b2aab65b_22 "宗教活动场所" "建立并落实安全防范制度" = true := by decide
example : listedPair_39a4b2aab65b_22 "宗教活动场所" "明确治安保卫人员及其职责" = true := by decide
example : listedPair_39a4b2aab65b_22 "宗教活动场所" "未列事项" = false := by decide
example : listedPair_39a4b2aab65b_22 "未列对象" "明确治安保卫人员及其职责" = false := by decide

/- 《湖南省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189069e0b574545
原文节选
第二条（节选）　农民专业合作社是在农村家庭承包经营基础上，农产品的生产经营者或者农业生产经营服务的提供者、利用者，自愿联合、民主管理的互助性经济组织。
法规适用、工作职责和服务内容
-/
-- 后两项指农业生产经营服务的提供或利用主体。第一项取「农民专业合作社」这类主体或条件，第二项取「农产品的生产经营者」这类对应事项。
def listedPair_f303f6afd141_2 (scope item : String) : Bool :=
  (["农民专业合作社"] : List String).contains scope && (["农产品的生产经营者", "提供者", "利用者"] : List String).contains item
theorem rule_f303f6afd141_2 (s i : String) :
    listedPair_f303f6afd141_2 s i = true ↔ s ∈ (["农民专业合作社"] : List String) ∧ i ∈ (["农产品的生产经营者", "提供者", "利用者"] : List String) := by
  simp only [listedPair_f303f6afd141_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f303f6afd141_2 "农民专业合作社" "农产品的生产经营者" = true := by decide
example : listedPair_f303f6afd141_2 "农民专业合作社" "利用者" = true := by decide
example : listedPair_f303f6afd141_2 "农民专业合作社" "未列事项" = false := by decide
example : listedPair_f303f6afd141_2 "未列对象" "利用者" = false := by decide

/- 《湖南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018acf8d8f584584
原文节选
第八条（节选）　动物饲养场应当按照动物疫病净化计划和净化方案进行动物疫病净化。
法规适用、工作职责和服务内容
-/
-- 仅核对行政合规依据。第一项取「动物饲养场」这类主体或条件，第二项取「动物疫病净化计划」这类对应事项。
def listedPair_44f9854dd5e5_8 (scope item : String) : Bool :=
  (["动物饲养场"] : List String).contains scope && (["动物疫病净化计划", "净化方案"] : List String).contains item
theorem rule_44f9854dd5e5_8 (s i : String) :
    listedPair_44f9854dd5e5_8 s i = true ↔ s ∈ (["动物饲养场"] : List String) ∧ i ∈ (["动物疫病净化计划", "净化方案"] : List String) := by
  simp only [listedPair_44f9854dd5e5_8, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_44f9854dd5e5_8 "动物饲养场" "动物疫病净化计划" = true := by decide
example : listedPair_44f9854dd5e5_8 "动物饲养场" "净化方案" = true := by decide
example : listedPair_44f9854dd5e5_8 "动物饲养场" "未列事项" = false := by decide
example : listedPair_44f9854dd5e5_8 "未列对象" "净化方案" = false := by decide

/- 《湖南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b778b4d147f43
原文节选
第二十一条（节选）　高层建筑、易燃易爆物品生产储存场所、重要物资仓库、通信和广播电视设施、电力设施、电子设备等可能遭受雷击的建（构）筑物、场所、设施以及高雷击区，必须安装雷电灾害防护装置。
法规适用、工作职责和服务内容
-/
-- 限可能遭受雷击的所列对象的法定配置要求。第一项取「高层建筑」这类主体或条件，第二项取「雷电灾害防护装置」这类对应事项。
def listedPair_33a8cb61dc35_21 (scope item : String) : Bool :=
  (["高层建筑", "重要物资仓库", "通信和广播电视设施", "电力设施"] : List String).contains scope && (["雷电灾害防护装置"] : List String).contains item
theorem rule_33a8cb61dc35_21 (s i : String) :
    listedPair_33a8cb61dc35_21 s i = true ↔ s ∈ (["高层建筑", "重要物资仓库", "通信和广播电视设施", "电力设施"] : List String) ∧ i ∈ (["雷电灾害防护装置"] : List String) := by
  simp only [listedPair_33a8cb61dc35_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_33a8cb61dc35_21 "高层建筑" "雷电灾害防护装置" = true := by decide
example : listedPair_33a8cb61dc35_21 "电力设施" "雷电灾害防护装置" = true := by decide
example : listedPair_33a8cb61dc35_21 "高层建筑" "未列事项" = false := by decide
example : listedPair_33a8cb61dc35_21 "未列对象" "雷电灾害防护装置" = false := by decide

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第四十六条（节选）　歌舞厅、影剧院、网吧、酒吧等公共娱乐场所根据消防安全管理需要投保火灾公众责任险。
法规适用、工作职责和服务内容
-/
-- 根据消防安全管理需要投保的险种。第一项取「歌舞厅」这类主体或条件，第二项取「火灾公众责任险」这类对应事项。
def listedPair_043552042f00_46 (scope item : String) : Bool :=
  (["歌舞厅", "影剧院", "网吧", "酒吧"] : List String).contains scope && (["火灾公众责任险"] : List String).contains item
theorem rule_043552042f00_46 (s i : String) :
    listedPair_043552042f00_46 s i = true ↔ s ∈ (["歌舞厅", "影剧院", "网吧", "酒吧"] : List String) ∧ i ∈ (["火灾公众责任险"] : List String) := by
  simp only [listedPair_043552042f00_46, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_043552042f00_46 "歌舞厅" "火灾公众责任险" = true := by decide
example : listedPair_043552042f00_46 "酒吧" "火灾公众责任险" = true := by decide
example : listedPair_043552042f00_46 "歌舞厅" "未列事项" = false := by decide
example : listedPair_043552042f00_46 "未列对象" "火灾公众责任险" = false := by decide

/- 《湖南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178246ce1723d1e
原文节选
第四条（节选）　促进家庭教育发展是政府、学校、社会和家庭的共同责任。
法规适用、工作职责和服务内容
-/
-- 承担共同责任的各方。第一项取「政府」这类主体或条件，第二项取「促进家庭教育发展」这类对应事项。
def listedPair_1a7c0d9fe3ff_4 (scope item : String) : Bool :=
  (["政府", "学校", "社会", "家庭"] : List String).contains scope && (["促进家庭教育发展"] : List String).contains item
theorem rule_1a7c0d9fe3ff_4 (s i : String) :
    listedPair_1a7c0d9fe3ff_4 s i = true ↔ s ∈ (["政府", "学校", "社会", "家庭"] : List String) ∧ i ∈ (["促进家庭教育发展"] : List String) := by
  simp only [listedPair_1a7c0d9fe3ff_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1a7c0d9fe3ff_4 "政府" "促进家庭教育发展" = true := by decide
example : listedPair_1a7c0d9fe3ff_4 "家庭" "促进家庭教育发展" = true := by decide
example : listedPair_1a7c0d9fe3ff_4 "政府" "未列事项" = false := by decide
example : listedPair_1a7c0d9fe3ff_4 "未列对象" "促进家庭教育发展" = false := by decide

/- 《湖南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128172c3457c4
原文节选
第十七条（节选）　志愿服务的范围主要包括扶贫济困、帮老助幼、帮残助弱、支教助学、卫生保健、科技推广、环境保护、应急救援、治安防范、法律帮助、心理疏导、大型社会公益活动的服务等社会公益服务。
法规适用、工作职责和服务内容
-/
-- 志愿服务主要领域。第一项取「志愿服务」这类主体或条件，第二项取「扶贫济困」这类对应事项。
def listedPair_5f2c037b88ce_17 (scope item : String) : Bool :=
  (["志愿服务"] : List String).contains scope && (["扶贫济困", "帮老助幼", "帮残助弱", "支教助学", "卫生保健", "科技推广", "环境保护", "应急救援"] : List String).contains item
theorem rule_5f2c037b88ce_17 (s i : String) :
    listedPair_5f2c037b88ce_17 s i = true ↔ s ∈ (["志愿服务"] : List String) ∧ i ∈ (["扶贫济困", "帮老助幼", "帮残助弱", "支教助学", "卫生保健", "科技推广", "环境保护", "应急救援"] : List String) := by
  simp only [listedPair_5f2c037b88ce_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5f2c037b88ce_17 "志愿服务" "扶贫济困" = true := by decide
example : listedPair_5f2c037b88ce_17 "志愿服务" "应急救援" = true := by decide
example : listedPair_5f2c037b88ce_17 "志愿服务" "未列事项" = false := by decide
example : listedPair_5f2c037b88ce_17 "未列对象" "应急救援" = false := by decide

/- 《湖南省新型墙体材料推广应用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b41adc31ca
原文节选
第五条（节选）　新型墙体材料的推广应用，以城市为重点，逐步向农村推广。
法规适用、工作职责和服务内容
-/
-- 新型墙体材料从重点应用地区向逐步推广地区的方向。第一项取「城市」这类主体或条件，第二项取「农村」这类对应事项。
def listedPair_3c67da2c6372_5 (scope item : String) : Bool :=
  (["城市"] : List String).contains scope && (["农村"] : List String).contains item
theorem rule_3c67da2c6372_5 (s i : String) :
    listedPair_3c67da2c6372_5 s i = true ↔ s ∈ (["城市"] : List String) ∧ i ∈ (["农村"] : List String) := by
  simp only [listedPair_3c67da2c6372_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3c67da2c6372_5 "城市" "农村" = true := by decide
example : listedPair_3c67da2c6372_5 "城市" "农村" = true := by decide
example : listedPair_3c67da2c6372_5 "城市" "未列事项" = false := by decide
example : listedPair_3c67da2c6372_5 "未列对象" "农村" = false := by decide

/- 《湖南省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939d11351844
原文节选
第二条（节选）　本条例所称的植物保护是指对农业有害生物进行预防、治理和控制的活动。
法规适用、工作职责和服务内容
-/
-- 定义中针对农业有害生物的活动类型。第一项取「植物保护」这类主体或条件，第二项取「预防」这类对应事项。
def listedPair_3b05063f65c1_2 (scope item : String) : Bool :=
  (["植物保护"] : List String).contains scope && (["预防", "治理", "控制"] : List String).contains item
theorem rule_3b05063f65c1_2 (s i : String) :
    listedPair_3b05063f65c1_2 s i = true ↔ s ∈ (["植物保护"] : List String) ∧ i ∈ (["预防", "治理", "控制"] : List String) := by
  simp only [listedPair_3b05063f65c1_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3b05063f65c1_2 "植物保护" "预防" = true := by decide
example : listedPair_3b05063f65c1_2 "植物保护" "控制" = true := by decide
example : listedPair_3b05063f65c1_2 "植物保护" "未列事项" = false := by decide
example : listedPair_3b05063f65c1_2 "未列对象" "控制" = false := by decide

/- 《湖南省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477feb0b3711
原文节选
第二十六条（节选）　不准制造、销售禁用的渔具，不准传授禁用的捕鱼方法，不准宣传禁用的渔具、捕鱼方法。
法规适用、工作职责和服务内容
-/
-- 限本条禁用渔具的禁止行为。第一项取「禁用的渔具」这类主体或条件，第二项取「制造」这类对应事项。
def listedPair_120c656d809b_26 (scope item : String) : Bool :=
  (["禁用的渔具"] : List String).contains scope && (["制造", "销售", "宣传"] : List String).contains item
theorem rule_120c656d809b_26 (s i : String) :
    listedPair_120c656d809b_26 s i = true ↔ s ∈ (["禁用的渔具"] : List String) ∧ i ∈ (["制造", "销售", "宣传"] : List String) := by
  simp only [listedPair_120c656d809b_26, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_120c656d809b_26 "禁用的渔具" "制造" = true := by decide
example : listedPair_120c656d809b_26 "禁用的渔具" "宣传" = true := by decide
example : listedPair_120c656d809b_26 "禁用的渔具" "未列事项" = false := by decide
example : listedPair_120c656d809b_26 "未列对象" "宣传" = false := by decide

/- 《湖南省生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191300be672609e
原文节选
第十七条（节选）　小型生猪屠宰场定点屠宰证书和定点屠宰标志牌的管理、生猪进场查验登记、委托屠宰、动物疫病检测、肉品品质检验，以及生猪产品的出场记录、质量安全、召回等依照国务院《生猪屠宰管理条例》有关规定执行。
法规适用、工作职责和服务内容
-/
-- 小型生猪屠宰场产品的相关制度依据。第一项取「出场记录」这类主体或条件，第二项取「生猪屠宰管理条例」这类对应事项。
def listedPair_05bbd60d7081_17 (scope item : String) : Bool :=
  (["出场记录", "质量安全", "召回"] : List String).contains scope && (["生猪屠宰管理条例"] : List String).contains item
theorem rule_05bbd60d7081_17 (s i : String) :
    listedPair_05bbd60d7081_17 s i = true ↔ s ∈ (["出场记录", "质量安全", "召回"] : List String) ∧ i ∈ (["生猪屠宰管理条例"] : List String) := by
  simp only [listedPair_05bbd60d7081_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_05bbd60d7081_17 "出场记录" "生猪屠宰管理条例" = true := by decide
example : listedPair_05bbd60d7081_17 "召回" "生猪屠宰管理条例" = true := by decide
example : listedPair_05bbd60d7081_17 "出场记录" "未列事项" = false := by decide
example : listedPair_05bbd60d7081_17 "未列对象" "生猪屠宰管理条例" = false := by decide

/- 《湖南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181f6c410895ca3
原文节选
第三条（节选）　社会科学普及的主要内容包括:(一)马克思列宁主义、毛泽东思想、邓小平理论、"三个代表"重要思想、科学发展观、习近平新时代中国特色社会主义思想;(二)法治观念和法律常识;(三)中华民族优秀传统文化;(四)社会科学其他基本知识。
法规适用、工作职责和服务内容
-/
-- 第二项至第四项的主要内容。第一项取「社会科学普及」这类主体或条件，第二项取「法治观念和法律常识」这类对应事项。
def listedPair_2944a0f4e6bb_3 (scope item : String) : Bool :=
  (["社会科学普及"] : List String).contains scope && (["法治观念和法律常识", "中华民族优秀传统文化", "社会科学其他基本知识"] : List String).contains item
theorem rule_2944a0f4e6bb_3 (s i : String) :
    listedPair_2944a0f4e6bb_3 s i = true ↔ s ∈ (["社会科学普及"] : List String) ∧ i ∈ (["法治观念和法律常识", "中华民族优秀传统文化", "社会科学其他基本知识"] : List String) := by
  simp only [listedPair_2944a0f4e6bb_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2944a0f4e6bb_3 "社会科学普及" "法治观念和法律常识" = true := by decide
example : listedPair_2944a0f4e6bb_3 "社会科学普及" "社会科学其他基本知识" = true := by decide
example : listedPair_2944a0f4e6bb_3 "社会科学普及" "未列事项" = false := by decide
example : listedPair_2944a0f4e6bb_3 "未列对象" "社会科学其他基本知识" = false := by decide

/- 《湖南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67513b643aa
原文节选
第二条（节选）　科学技术普及(以下简称科普)工作是一项社会公益事业，是科学技术工作的重要组成部分，是科教兴湘的一项长期战略任务。
法规适用、工作职责和服务内容
-/
-- 明示的事业性质和工作归属。第一项取「科学技术普及」这类主体或条件，第二项取「社会公益事业」这类对应事项。
def listedPair_b78ca03ad620_2 (scope item : String) : Bool :=
  (["科学技术普及"] : List String).contains scope && (["社会公益事业", "科学技术工作的重要组成部分"] : List String).contains item
theorem rule_b78ca03ad620_2 (s i : String) :
    listedPair_b78ca03ad620_2 s i = true ↔ s ∈ (["科学技术普及"] : List String) ∧ i ∈ (["社会公益事业", "科学技术工作的重要组成部分"] : List String) := by
  simp only [listedPair_b78ca03ad620_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b78ca03ad620_2 "科学技术普及" "社会公益事业" = true := by decide
example : listedPair_b78ca03ad620_2 "科学技术普及" "科学技术工作的重要组成部分" = true := by decide
example : listedPair_b78ca03ad620_2 "科学技术普及" "未列事项" = false := by decide
example : listedPair_b78ca03ad620_2 "未列对象" "科学技术工作的重要组成部分" = false := by decide

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第四条（节选）　省网络安全和信息化议事协调机构负责研究制定本省网络安全和信息化发展战略、宏观规划和重大政策，统筹协调本省网络安全和信息化重大事项和重要工作，推进本省网络安全和信息化法治建设。
法规适用、工作职责和服务内容
-/
-- 本省网络安全和信息化政策研究制定职责。第一项取「省网络安全和信息化议事协调机构」这类主体或条件，第二项取「发展战略」这类对应事项。
def listedPair_b68416f482f4_4 (scope item : String) : Bool :=
  (["省网络安全和信息化议事协调机构"] : List String).contains scope && (["发展战略", "宏观规划", "重大政策"] : List String).contains item
theorem rule_b68416f482f4_4 (s i : String) :
    listedPair_b68416f482f4_4 s i = true ↔ s ∈ (["省网络安全和信息化议事协调机构"] : List String) ∧ i ∈ (["发展战略", "宏观规划", "重大政策"] : List String) := by
  simp only [listedPair_b68416f482f4_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b68416f482f4_4 "省网络安全和信息化议事协调机构" "发展战略" = true := by decide
example : listedPair_b68416f482f4_4 "省网络安全和信息化议事协调机构" "重大政策" = true := by decide
example : listedPair_b68416f482f4_4 "省网络安全和信息化议事协调机构" "未列事项" = false := by decide
example : listedPair_b68416f482f4_4 "未列对象" "重大政策" = false := by decide

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第十八条（节选）　重要信息系统运营者应当采购安全可信的网络硬件、软件产品和服务，并与网络产品和服务提供者签订安全保密协议，明确提供者的技术支持和安全保密义务与责任。
法规适用、工作职责和服务内容
-/
-- 须采购安全可信产品和服务的类型。第一项取「重要信息系统运营者」这类主体或条件，第二项取「网络硬件」这类对应事项。
def listedPair_b68416f482f4_18 (scope item : String) : Bool :=
  (["重要信息系统运营者"] : List String).contains scope && (["网络硬件", "软件产品", "服务"] : List String).contains item
theorem rule_b68416f482f4_18 (s i : String) :
    listedPair_b68416f482f4_18 s i = true ↔ s ∈ (["重要信息系统运营者"] : List String) ∧ i ∈ (["网络硬件", "软件产品", "服务"] : List String) := by
  simp only [listedPair_b68416f482f4_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b68416f482f4_18 "重要信息系统运营者" "网络硬件" = true := by decide
example : listedPair_b68416f482f4_18 "重要信息系统运营者" "服务" = true := by decide
example : listedPair_b68416f482f4_18 "重要信息系统运营者" "未列事项" = false := by decide
example : listedPair_b68416f482f4_18 "未列对象" "服务" = false := by decide

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第二十七条（节选）　开展重要数据处理的网络运营者应当明确数据安全负责人和管理机构，制定实施数据安全保护方案和数据安全事件应急预案，自行或者委托数据安全服务机构每年开展一次数据安全风险评估，并向网信、公安等有关部门报送风险评估报告。
法规适用、工作职责和服务内容
-/
-- 应明确的人员和组织。第一项取「开展重要数据处理的网络运营者」这类主体或条件，第二项取「数据安全负责人」这类对应事项。
def listedPair_b68416f482f4_27 (scope item : String) : Bool :=
  (["开展重要数据处理的网络运营者"] : List String).contains scope && (["数据安全负责人", "管理机构"] : List String).contains item
theorem rule_b68416f482f4_27 (s i : String) :
    listedPair_b68416f482f4_27 s i = true ↔ s ∈ (["开展重要数据处理的网络运营者"] : List String) ∧ i ∈ (["数据安全负责人", "管理机构"] : List String) := by
  simp only [listedPair_b68416f482f4_27, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b68416f482f4_27 "开展重要数据处理的网络运营者" "数据安全负责人" = true := by decide
example : listedPair_b68416f482f4_27 "开展重要数据处理的网络运营者" "管理机构" = true := by decide
example : listedPair_b68416f482f4_27 "开展重要数据处理的网络运营者" "未列事项" = false := by decide
example : listedPair_b68416f482f4_27 "未列对象" "管理机构" = false := by decide

/- 《湖南省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d619e5ea7
原文节选
第十五条（节选）　禁止违反法律、法规的规定向耕地排放有毒有害工业、生活废水和未经处理的养殖小区的畜禽粪便或者占用耕地倾倒、堆放城乡生活垃圾、建筑垃圾、医疗垃圾、工业废料及废渣等固体废弃物。
法规适用、工作职责和服务内容
-/
-- 限违反法律法规向耕地排放有毒有害工业或生活废水的禁止情形。第一项取「工业」这类主体或条件，第二项取「耕地」这类对应事项。
def listedPair_76716ab7445e_15 (scope item : String) : Bool :=
  (["工业", "生活"] : List String).contains scope && (["耕地"] : List String).contains item
theorem rule_76716ab7445e_15 (s i : String) :
    listedPair_76716ab7445e_15 s i = true ↔ s ∈ (["工业", "生活"] : List String) ∧ i ∈ (["耕地"] : List String) := by
  simp only [listedPair_76716ab7445e_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_76716ab7445e_15 "工业" "耕地" = true := by decide
example : listedPair_76716ab7445e_15 "生活" "耕地" = true := by decide
example : listedPair_76716ab7445e_15 "工业" "未列事项" = false := by decide
example : listedPair_76716ab7445e_15 "未列对象" "耕地" = false := by decide

end LocalLaw.Supplement
