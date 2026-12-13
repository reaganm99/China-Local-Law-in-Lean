import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第三十三条（节选）　实验区建立国际贸易单一窗口，形成区内跨部门的贸易、运输、加工、仓储等业务的综合管理服务平台，实现部门之间信息互换、监管互认、执法互助。
地方职责、权利范围及政策适用事项
-/
-- 限实验区跨部门综合管理服务平台的业务范围。第一项取「国际贸易单一窗口」这类主体或条件，第二项取「贸易」这类对应事项。
def listedPair_f566009be44a_33 (scope item : String) : Bool :=
  (["国际贸易单一窗口"] : List String).contains scope && (["贸易", "运输", "加工", "仓储"] : List String).contains item
theorem rule_f566009be44a_33 (s i : String) :
    listedPair_f566009be44a_33 s i = true ↔ s ∈ (["国际贸易单一窗口"] : List String) ∧ i ∈ (["贸易", "运输", "加工", "仓储"] : List String) := by
  simp only [listedPair_f566009be44a_33, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f566009be44a_33 "国际贸易单一窗口" "贸易" = true := by decide
example : listedPair_f566009be44a_33 "国际贸易单一窗口" "仓储" = true := by decide
example : listedPair_f566009be44a_33 "国际贸易单一窗口" "未列事项" = false := by decide
example : listedPair_f566009be44a_33 "未列对象" "仓储" = false := by decide

/- 《福建省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878aa143642
原文节选
第四条（节选）　继续教育应贯彻国家的教育方针，坚持理论联系实际，学用一致，按需施教，讲求实效的原则。
地方职责、权利范围及政策适用事项
-/
-- 核对列明的实施原则。第一项取「继续教育」这类主体或条件，第二项取「理论联系实际」这类对应事项。
def listedPair_60835743f05b_4 (scope item : String) : Bool :=
  (["继续教育"] : List String).contains scope && (["理论联系实际", "学用一致", "按需施教", "讲求实效"] : List String).contains item
theorem rule_60835743f05b_4 (s i : String) :
    listedPair_60835743f05b_4 s i = true ↔ s ∈ (["继续教育"] : List String) ∧ i ∈ (["理论联系实际", "学用一致", "按需施教", "讲求实效"] : List String) := by
  simp only [listedPair_60835743f05b_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_60835743f05b_4 "继续教育" "理论联系实际" = true := by decide
example : listedPair_60835743f05b_4 "继续教育" "讲求实效" = true := by decide
example : listedPair_60835743f05b_4 "继续教育" "未列事项" = false := by decide
example : listedPair_60835743f05b_4 "未列对象" "讲求实效" = false := by decide

/- 《福建省人民代表大会代表建议、批评和意见办理工作规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665a338f06ddb
原文节选
第四条（节选）　代表提出建议、批评和意见，是法律赋予代表参与管理国家事务、经济和文化事业、社会事务的重要权利，是执行代表职务，监督国家机关工作的一种重要形式。
地方职责、权利范围及政策适用事项
-/
-- 仅核对代表行使参与管理权利的方式和领域。第一项取「建议」这类主体或条件，第二项取「国家事务」这类对应事项。
def listedPair_99fcf72dac5d_4 (scope item : String) : Bool :=
  (["建议", "批评", "意见"] : List String).contains scope && (["国家事务", "经济和文化事业", "社会事务"] : List String).contains item
theorem rule_99fcf72dac5d_4 (s i : String) :
    listedPair_99fcf72dac5d_4 s i = true ↔ s ∈ (["建议", "批评", "意见"] : List String) ∧ i ∈ (["国家事务", "经济和文化事业", "社会事务"] : List String) := by
  simp only [listedPair_99fcf72dac5d_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_99fcf72dac5d_4 "建议" "国家事务" = true := by decide
example : listedPair_99fcf72dac5d_4 "意见" "社会事务" = true := by decide
example : listedPair_99fcf72dac5d_4 "建议" "未列事项" = false := by decide
example : listedPair_99fcf72dac5d_4 "未列对象" "社会事务" = false := by decide

/- 《福建省人民代表大会代表建议、批评和意见办理工作规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665a338f06ddb
原文节选
第九条（节选）　代表提出建议、批评和意见以及参加建议、批评和意见办理工作的情况，记入代表履职档案。
地方职责、权利范围及政策适用事项
-/
-- 核对代表提出和参加办理情况的记录归处。第一项取「建议」这类主体或条件，第二项取「代表履职档案」这类对应事项。
def listedPair_99fcf72dac5d_9 (scope item : String) : Bool :=
  (["建议", "批评", "意见"] : List String).contains scope && (["代表履职档案"] : List String).contains item
theorem rule_99fcf72dac5d_9 (s i : String) :
    listedPair_99fcf72dac5d_9 s i = true ↔ s ∈ (["建议", "批评", "意见"] : List String) ∧ i ∈ (["代表履职档案"] : List String) := by
  simp only [listedPair_99fcf72dac5d_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_99fcf72dac5d_9 "建议" "代表履职档案" = true := by decide
example : listedPair_99fcf72dac5d_9 "意见" "代表履职档案" = true := by decide
example : listedPair_99fcf72dac5d_9 "建议" "未列事项" = false := by decide
example : listedPair_99fcf72dac5d_9 "未列对象" "代表履职档案" = false := by decide

/- 《福建省企业事业单位保卫工作责任条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edeee32db4
原文节选
第三十一条（节选）　本条例的应用解释权属福建省公安厅。
地方职责、权利范围及政策适用事项
-/
-- 核对本条例明确的应用解释部门。第一项取「应用解释权」这类主体或条件，第二项取「福建省公安厅」这类对应事项。
def listedPair_cb1dedc137d1_31 (scope item : String) : Bool :=
  (["应用解释权"] : List String).contains scope && (["福建省公安厅"] : List String).contains item
theorem rule_cb1dedc137d1_31 (s i : String) :
    listedPair_cb1dedc137d1_31 s i = true ↔ s ∈ (["应用解释权"] : List String) ∧ i ∈ (["福建省公安厅"] : List String) := by
  simp only [listedPair_cb1dedc137d1_31, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_cb1dedc137d1_31 "应用解释权" "福建省公安厅" = true := by decide
example : listedPair_cb1dedc137d1_31 "应用解释权" "福建省公安厅" = true := by decide
example : listedPair_cb1dedc137d1_31 "应用解释权" "未列事项" = false := by decide
example : listedPair_cb1dedc137d1_31 "未列对象" "福建省公安厅" = false := by decide

/- 《福建省农业投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d5240155
原文节选
第十五条（节选）　农业科技三项费用，用于农业新技术开发、新产品试制、新品种的培育、中间试验、重点科学研究项目及农业科技成果示范推广的补助。
地方职责、权利范围及政策适用事项
-/
-- 限原文所列财政用途。第一项取「农业科技三项费用」这类主体或条件，第二项取「农业新技术开发」这类对应事项。
def listedPair_f9c95c2d7e41_15 (scope item : String) : Bool :=
  (["农业科技三项费用"] : List String).contains scope && (["农业新技术开发", "新产品试制", "新品种的培育"] : List String).contains item
theorem rule_f9c95c2d7e41_15 (s i : String) :
    listedPair_f9c95c2d7e41_15 s i = true ↔ s ∈ (["农业科技三项费用"] : List String) ∧ i ∈ (["农业新技术开发", "新产品试制", "新品种的培育"] : List String) := by
  simp only [listedPair_f9c95c2d7e41_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f9c95c2d7e41_15 "农业科技三项费用" "农业新技术开发" = true := by decide
example : listedPair_f9c95c2d7e41_15 "农业科技三项费用" "新品种的培育" = true := by decide
example : listedPair_f9c95c2d7e41_15 "农业科技三项费用" "未列事项" = false := by decide
example : listedPair_f9c95c2d7e41_15 "未列对象" "新品种的培育" = false := by decide

/- 《福建省农业投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d5240155
原文节选
第十六条（节选）　农业发展基金用于农业综合开发、农田水利建设、中低产田改造、滩涂围垦等。
地方职责、权利范围及政策适用事项
-/
-- 核对基金列明用途。第一项取「农业发展基金」这类主体或条件，第二项取「农业综合开发」这类对应事项。
def listedPair_f9c95c2d7e41_16 (scope item : String) : Bool :=
  (["农业发展基金"] : List String).contains scope && (["农业综合开发", "农田水利建设", "中低产田改造", "滩涂围垦"] : List String).contains item
theorem rule_f9c95c2d7e41_16 (s i : String) :
    listedPair_f9c95c2d7e41_16 s i = true ↔ s ∈ (["农业发展基金"] : List String) ∧ i ∈ (["农业综合开发", "农田水利建设", "中低产田改造", "滩涂围垦"] : List String) := by
  simp only [listedPair_f9c95c2d7e41_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f9c95c2d7e41_16 "农业发展基金" "农业综合开发" = true := by decide
example : listedPair_f9c95c2d7e41_16 "农业发展基金" "滩涂围垦" = true := by decide
example : listedPair_f9c95c2d7e41_16 "农业发展基金" "未列事项" = false := by decide
example : listedPair_f9c95c2d7e41_16 "未列对象" "滩涂围垦" = false := by decide

/- 《福建省农业投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d5240155
原文节选
第十七条（节选）　农业企业技术改造资金，用于农垦、农牧、林业、水产、水利等农业企业新技术、新工艺的开发、应用和设备的更新、改造。
地方职责、权利范围及政策适用事项
-/
-- 核对所列技术改造资金面向的农业企业领域。第一项取「农业企业技术改造资金」这类主体或条件，第二项取「农垦」这类对应事项。
def listedPair_f9c95c2d7e41_17 (scope item : String) : Bool :=
  (["农业企业技术改造资金"] : List String).contains scope && (["农垦", "农牧", "林业", "水产", "水利"] : List String).contains item
theorem rule_f9c95c2d7e41_17 (s i : String) :
    listedPair_f9c95c2d7e41_17 s i = true ↔ s ∈ (["农业企业技术改造资金"] : List String) ∧ i ∈ (["农垦", "农牧", "林业", "水产", "水利"] : List String) := by
  simp only [listedPair_f9c95c2d7e41_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f9c95c2d7e41_17 "农业企业技术改造资金" "农垦" = true := by decide
example : listedPair_f9c95c2d7e41_17 "农业企业技术改造资金" "水利" = true := by decide
example : listedPair_f9c95c2d7e41_17 "农业企业技术改造资金" "未列事项" = false := by decide
example : listedPair_f9c95c2d7e41_17 "未列对象" "水利" = false := by decide

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文节选
第二条（节选）　土地登记是依法对国有土地使用权、集体土地所有权、集体土地建设用地使用权和他项权利（以下统称土地权利）进行审查确认、登记造册、颁发证书。
地方职责、权利范围及政策适用事项
-/
-- 逐项判定登记范围与步骤，不推断个案发证条件。第一项取「国有土地使用权」这类主体或条件，第二项取「审查确认」这类对应事项。
def listedPair_2e6325da2d62_2 (scope item : String) : Bool :=
  (["国有土地使用权", "集体土地所有权", "集体土地建设用地使用权", "他项权利"] : List String).contains scope && (["审查确认", "登记造册", "颁发证书"] : List String).contains item
theorem rule_2e6325da2d62_2 (s i : String) :
    listedPair_2e6325da2d62_2 s i = true ↔ s ∈ (["国有土地使用权", "集体土地所有权", "集体土地建设用地使用权", "他项权利"] : List String) ∧ i ∈ (["审查确认", "登记造册", "颁发证书"] : List String) := by
  simp only [listedPair_2e6325da2d62_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2e6325da2d62_2 "国有土地使用权" "审查确认" = true := by decide
example : listedPair_2e6325da2d62_2 "他项权利" "颁发证书" = true := by decide
example : listedPair_2e6325da2d62_2 "国有土地使用权" "未列事项" = false := by decide
example : listedPair_2e6325da2d62_2 "未列对象" "颁发证书" = false := by decide

/- 《福建省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800aaba420c
原文节选
第二十三条（节选）　本条例应用解释权属福建省建设委员会。
地方职责、权利范围及政策适用事项
-/
-- 核对本条例应用解释机关。第一项取「应用解释权」这类主体或条件，第二项取「福建省建设委员会」这类对应事项。
def listedPair_f3cf5c86687a_23 (scope item : String) : Bool :=
  (["应用解释权"] : List String).contains scope && (["福建省建设委员会"] : List String).contains item
theorem rule_f3cf5c86687a_23 (s i : String) :
    listedPair_f3cf5c86687a_23 s i = true ↔ s ∈ (["应用解释权"] : List String) ∧ i ∈ (["福建省建设委员会"] : List String) := by
  simp only [listedPair_f3cf5c86687a_23, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f3cf5c86687a_23 "应用解释权" "福建省建设委员会" = true := by decide
example : listedPair_f3cf5c86687a_23 "应用解释权" "福建省建设委员会" = true := by decide
example : listedPair_f3cf5c86687a_23 "应用解释权" "未列事项" = false := by decide
example : listedPair_f3cf5c86687a_23 "未列对象" "福建省建设委员会" = false := by decide

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第九条（节选）　企业职工基本养老保险基金由社会统筹基金和个人账户金组成。
地方职责、权利范围及政策适用事项
-/
-- 核对基金的两个组成部分。第一项取「企业职工基本养老保险基金」这类主体或条件，第二项取「社会统筹基金」这类对应事项。
def listedPair_ba140424a521_9 (scope item : String) : Bool :=
  (["企业职工基本养老保险基金"] : List String).contains scope && (["社会统筹基金", "个人账户金"] : List String).contains item
theorem rule_ba140424a521_9 (s i : String) :
    listedPair_ba140424a521_9 s i = true ↔ s ∈ (["企业职工基本养老保险基金"] : List String) ∧ i ∈ (["社会统筹基金", "个人账户金"] : List String) := by
  simp only [listedPair_ba140424a521_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ba140424a521_9 "企业职工基本养老保险基金" "社会统筹基金" = true := by decide
example : listedPair_ba140424a521_9 "企业职工基本养老保险基金" "个人账户金" = true := by decide
example : listedPair_ba140424a521_9 "企业职工基本养老保险基金" "未列事项" = false := by decide
example : listedPair_ba140424a521_9 "未列对象" "个人账户金" = false := by decide

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第十五条（节选）　企业缴纳的基本养老保险费在企业管理费中列支；
地方职责、权利范围及政策适用事项
-/
-- 仅译企业缴费列支科目。第一项取「企业缴纳的基本养老保险费」这类主体或条件，第二项取「企业管理费」这类对应事项。
def listedPair_ba140424a521_15 (scope item : String) : Bool :=
  (["企业缴纳的基本养老保险费"] : List String).contains scope && (["企业管理费"] : List String).contains item
theorem rule_ba140424a521_15 (s i : String) :
    listedPair_ba140424a521_15 s i = true ↔ s ∈ (["企业缴纳的基本养老保险费"] : List String) ∧ i ∈ (["企业管理费"] : List String) := by
  simp only [listedPair_ba140424a521_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ba140424a521_15 "企业缴纳的基本养老保险费" "企业管理费" = true := by decide
example : listedPair_ba140424a521_15 "企业缴纳的基本养老保险费" "企业管理费" = true := by decide
example : listedPair_ba140424a521_15 "企业缴纳的基本养老保险费" "未列事项" = false := by decide
example : listedPair_ba140424a521_15 "未列对象" "企业管理费" = false := by decide

/- 《福建省扫除文盲工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d16e446f
原文节选
第十五条（节选）　本条例应用解释权属福建省教育委员会。
地方职责、权利范围及政策适用事项
-/
-- 核对本条例应用解释机关。第一项取「应用解释权」这类主体或条件，第二项取「福建省教育委员会」这类对应事项。
def listedPair_7db38cd1d778_15 (scope item : String) : Bool :=
  (["应用解释权"] : List String).contains scope && (["福建省教育委员会"] : List String).contains item
theorem rule_7db38cd1d778_15 (s i : String) :
    listedPair_7db38cd1d778_15 s i = true ↔ s ∈ (["应用解释权"] : List String) ∧ i ∈ (["福建省教育委员会"] : List String) := by
  simp only [listedPair_7db38cd1d778_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7db38cd1d778_15 "应用解释权" "福建省教育委员会" = true := by decide
example : listedPair_7db38cd1d778_15 "应用解释权" "福建省教育委员会" = true := by decide
example : listedPair_7db38cd1d778_15 "应用解释权" "未列事项" = false := by decide
example : listedPair_7db38cd1d778_15 "未列对象" "福建省教育委员会" = false := by decide

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第四十三条（节选）　探索建立军人父母、军人配偶父母养老服务保障机制，引导、促进各类养老机构为其提供便捷、优惠的养老服务。
地方职责、权利范围及政策适用事项
-/
-- 核对探索建立养老保障所面向的亲属。第一项取「军人父母」这类主体或条件，第二项取「养老服务保障机制」这类对应事项。
def listedPair_e28281b09d7b_43 (scope item : String) : Bool :=
  (["军人父母", "军人配偶父母"] : List String).contains scope && (["养老服务保障机制"] : List String).contains item
theorem rule_e28281b09d7b_43 (s i : String) :
    listedPair_e28281b09d7b_43 s i = true ↔ s ∈ (["军人父母", "军人配偶父母"] : List String) ∧ i ∈ (["养老服务保障机制"] : List String) := by
  simp only [listedPair_e28281b09d7b_43, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e28281b09d7b_43 "军人父母" "养老服务保障机制" = true := by decide
example : listedPair_e28281b09d7b_43 "军人配偶父母" "养老服务保障机制" = true := by decide
example : listedPair_e28281b09d7b_43 "军人父母" "未列事项" = false := by decide
example : listedPair_e28281b09d7b_43 "未列对象" "养老服务保障机制" = false := by decide

/- 《福建省行政监察案件移送规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9f94aeab0a97
原文节选
第十五条（节选）　本规定的应用解释权属省监察厅。
地方职责、权利范围及政策适用事项
-/
-- 只核该规定的应用解释机关。第一项取「应用解释权」这类主体或条件，第二项取「省监察厅」这类对应事项。
def listedPair_8651ef4bffe6_15 (scope item : String) : Bool :=
  (["应用解释权"] : List String).contains scope && (["省监察厅"] : List String).contains item
theorem rule_8651ef4bffe6_15 (s i : String) :
    listedPair_8651ef4bffe6_15 s i = true ↔ s ∈ (["应用解释权"] : List String) ∧ i ∈ (["省监察厅"] : List String) := by
  simp only [listedPair_8651ef4bffe6_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8651ef4bffe6_15 "应用解释权" "省监察厅" = true := by decide
example : listedPair_8651ef4bffe6_15 "应用解释权" "省监察厅" = true := by decide
example : listedPair_8651ef4bffe6_15 "应用解释权" "未列事项" = false := by decide
example : listedPair_8651ef4bffe6_15 "未列对象" "省监察厅" = false := by decide

/- 《福建省街道人大工作委员会工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef503c2f24
原文节选
第五条（节选）　街道人大工作委员会的工作经费列入所属行政区的财政预算。
地方职责、权利范围及政策适用事项
-/
-- 核对工作经费的列支归属。第一项取「街道人大工作委员会」这类主体或条件，第二项取「所属行政区的财政预算」这类对应事项。
def listedPair_aa408d0115d7_5 (scope item : String) : Bool :=
  (["街道人大工作委员会"] : List String).contains scope && (["所属行政区的财政预算"] : List String).contains item
theorem rule_aa408d0115d7_5 (s i : String) :
    listedPair_aa408d0115d7_5 s i = true ↔ s ∈ (["街道人大工作委员会"] : List String) ∧ i ∈ (["所属行政区的财政预算"] : List String) := by
  simp only [listedPair_aa408d0115d7_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_aa408d0115d7_5 "街道人大工作委员会" "所属行政区的财政预算" = true := by decide
example : listedPair_aa408d0115d7_5 "街道人大工作委员会" "所属行政区的财政预算" = true := by decide
example : listedPair_aa408d0115d7_5 "街道人大工作委员会" "未列事项" = false := by decide
example : listedPair_aa408d0115d7_5 "未列对象" "所属行政区的财政预算" = false := by decide

/- 《福建省高质量充分就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b43b47cd742bb
原文节选
第五十八条（节选）　本条例所称高质量充分就业，在宏观层面主要包括就业机会充分、就业环境公平、就业结构优化、人岗匹配高效、劳动关系和谐等；
地方职责、权利范围及政策适用事项
-/
-- 只判定高质量充分就业的宏观维度。第一项取「宏观层面」这类主体或条件，第二项取「就业机会充分」这类对应事项。
def listedPair_b5b6bf305be7_58 (scope item : String) : Bool :=
  (["宏观层面"] : List String).contains scope && (["就业机会充分", "就业环境公平", "就业结构优化", "人岗匹配高效", "劳动关系和谐"] : List String).contains item
theorem rule_b5b6bf305be7_58 (s i : String) :
    listedPair_b5b6bf305be7_58 s i = true ↔ s ∈ (["宏观层面"] : List String) ∧ i ∈ (["就业机会充分", "就业环境公平", "就业结构优化", "人岗匹配高效", "劳动关系和谐"] : List String) := by
  simp only [listedPair_b5b6bf305be7_58, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b5b6bf305be7_58 "宏观层面" "就业机会充分" = true := by decide
example : listedPair_b5b6bf305be7_58 "宏观层面" "劳动关系和谐" = true := by decide
example : listedPair_b5b6bf305be7_58 "宏观层面" "未列事项" = false := by decide
example : listedPair_b5b6bf305be7_58 "未列对象" "劳动关系和谐" = false := by decide

end LocalLaw.Supplement
