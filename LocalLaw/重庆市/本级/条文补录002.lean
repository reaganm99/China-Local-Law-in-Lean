import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文
第五十条　备案审查工作机构应当每年向本级人大常委会报告备案审查工作情况，由人大常委会会议审议。
备案审查工作情况报告应当包括规范性文件报送备案的情况、开展审查的情况、审查中发现的主要问题、纠正处理的情况、备案审查制度和能力建设情况、以及上一年度发现的主要问题的纠正处理和工作改进情况等内容。
备案审查工作情况报告根据常委会组成人员的审议意见修改后在本级人大常委会公报和网站上公开。规范性文件备案审查的典型案例应当一并向社会公开。
备案审查工作机构应当自备案审查工作情况报告审议结束之日起十日内将本级人大常委会听取和审议备案审查工作报告的情况，报告上一级人大常委会。
日数余量 · 「自备案审查工作情况报告审议结束之日起十日内」
-/
def check_db50c4654fe3_50 := remaining .day 10
theorem rule_db50c4654fe3_50 (used : Nat) :
    (∃ r : Int, check_db50c4654fe3_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_db50c4654fe3_50 .day 9, check_db50c4654fe3_50 .day 10, check_db50c4654fe3_50 .day 11, check_db50c4654fe3_50 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文
第六十五条　本条例自2024年6月1日起施行。
施行日 · 「本条例自2024年6月1日起施行。」
-/
def check_db50c4654fe3_65 := reached 20240601
theorem rule_db50c4654fe3_65 (d : Nat) (h : check_db50c4654fe3_65 d) (later : Nat) (le : d ≤ later) :
    check_db50c4654fe3_65 later := reached_later h le
example : ¬ check_db50c4654fe3_65 20240531 ∧ check_db50c4654fe3_65 20240601 := by
  unfold check_db50c4654fe3_65 reached
  decide

/- 《重庆市哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197436207ed163f
原文
第三十二条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_c7dc6621b01a_32 := reached 20250901
theorem rule_c7dc6621b01a_32 (d : Nat) (h : check_c7dc6621b01a_32 d) (later : Nat) (le : d ≤ later) :
    check_c7dc6621b01a_32 later := reached_later h le
example : ¬ check_c7dc6621b01a_32 20250831 ∧ check_c7dc6621b01a_32 20250901 := by
  unfold check_c7dc6621b01a_32 reached
  decide

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文
第十五条　在房屋征收项目和范围确定后，区县（自治县）房屋征收部门应当向社会发布征集房地产价格评估机构的公告，报名期限自发布公告之日起应当不少于五个工作日。
房地产价格评估机构的选定按照以下规定进行：
（一）区县（自治县）房屋征收部门应当在房屋征收范围内将已经报名并符合相应条件的房地产价格评估机构名单进行公示。公示名单不得少于三家房地产价格评估机构。
（二）被征收人应当在公示后五个工作日内，协商选定公示名单中的一家房地产价格评估机构。协商期间被征收人未达成一致意见的，应当在公证机关现场公证下，按照投票方式确定或者通过摇号、抽签等随机方式确定。
（三）采取投票选定房地产价格评估机构的，应当由房屋所有权专有部分面积占比三分之二以上的被征收人且户数占比三分之二以上的被征收人参加投票，并获得参与投票房屋所有权专有部分面积过半数的被征收人且参与投票户数过半数的被征收人同意。房屋征收部门应当提前五个工作日将投票时间和地点等相关事项告知被征收人。
区县（自治县）房屋征收部门应当将按照前款规定确定的房地产价格评估机构名单在房屋征收范围内公布，并与确定的房地产价格评估机构签订房屋征收评估委托合同。
工作日数余量 · 「五个工作日内」
-/
def check_5ece454ddfa6_15 := remaining .workday 5
theorem rule_5ece454ddfa6_15 (used : Nat) :
    (∃ r : Int, check_5ece454ddfa6_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_5ece454ddfa6_15 .workday 4, check_5ece454ddfa6_15 .workday 5, check_5ece454ddfa6_15 .workday 6, check_5ece454ddfa6_15 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文
第二十五条　房屋征收决定作出后，区县（自治县）人民政府应当于七日内在房屋征收范围内予以公告。公告应当载明征收补偿方案和行政复议、行政诉讼权利等事项。
区县（自治县）人民政府及房屋征收部门应当做好房屋征收与补偿的宣传、解释工作。
房屋被依法征收的，国有土地使用权同时收回。
日数余量 · 「七日内」
-/
def check_5ece454ddfa6_25 := remaining .day 7
theorem rule_5ece454ddfa6_25 (used : Nat) :
    (∃ r : Int, check_5ece454ddfa6_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_5ece454ddfa6_25 .day 6, check_5ece454ddfa6_25 .day 7, check_5ece454ddfa6_25 .day 8, check_5ece454ddfa6_25 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文
第三十四条　被征收人或者区县（自治县）房屋征收部门对房地产价格评估机构的复核结果有异议的，应当自收到复核结果之日起十日内，书面向市房地产价格评估专家委员会申请鉴定。
市住房城乡建设主管部门应当组织成立房地产价格评估专家委员会，对征收评估复核结果进行鉴定。
房地产价格评估专家委员会由注册房地产估价师以及价格、房地产、土地、规划、法律等方面的专家组成。
日数余量 · 「自收到复核结果之日起十日内」
-/
def check_5ece454ddfa6_34 := remaining .day 10
theorem rule_5ece454ddfa6_34 (used : Nat) :
    (∃ r : Int, check_5ece454ddfa6_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_5ece454ddfa6_34 .day 9, check_5ece454ddfa6_34 .day 10, check_5ece454ddfa6_34 .day 11, check_5ece454ddfa6_34 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5731f35a7
原文
第四十六条　 企业事业单位有下列情形之一的，由市、区县（自治县）人民政府责令限期改正；逾期未改的，强制其履行义务，并可以处两万元以上二十万元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）在承建的贯彻国防要求的建设项目中未按照国防要求和技术规范、标准进行设计或者施工、生产的；
（二）拒绝或者故意延误军事订货的；
（三）拒绝、拖延民用资源征用或者阻碍对被征用的民用资源进行改造的；
（四）阻挠公民履行征召、担负国防勤务义务的；
（五）拒绝、拖延执行专业保障任务的。
罚款区间 · 「两万元以上二十万元以下的罚款」
-/
def check_b2f111a027c4_46 := inBand 2000000 20000000
theorem rule_b2f111a027c4_46 (fen : Nat) :
    check_b2f111a027c4_46 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_b2f111a027c4_46 1999999, check_b2f111a027c4_46 2000000, check_b2f111a027c4_46 20000000, check_b2f111a027c4_46 20000001) =
    (false, true, true, false) := by decide

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文
第六十条　预告登记后，债权消灭或者能够进行土地房屋登记之日起九十日内未申请登记的，预告登记失效。本条例另有规定的除外。
日数余量 · 「九十日内」
-/
def check_093e81c0475a_60 := remaining .day 90
theorem rule_093e81c0475a_60 (used : Nat) :
    (∃ r : Int, check_093e81c0475a_60 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_093e81c0475a_60 .day 89, check_093e81c0475a_60 .day 90, check_093e81c0475a_60 .day 91, check_093e81c0475a_60 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文
第六十九条　申请人应当在异议登记之日起十五日内向人民法院提起诉讼、向仲裁委员会申请仲裁或者向有关行政机关提起行政裁决，并在期限届满前向登记机构提交相关证明材料。
申请人未在前款规定的期限内起诉、申请仲裁或者提起行政裁决，异议登记失效。
异议登记失效后，原申请人就同一事实和理由再次申请异议登记的，登记机构不予受理。
日数余量 · 「十五日内」
-/
def check_093e81c0475a_69 := remaining .day 15
theorem rule_093e81c0475a_69 (used : Nat) :
    (∃ r : Int, check_093e81c0475a_69 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_093e81c0475a_69 .day 14, check_093e81c0475a_69 .day 15, check_093e81c0475a_69 .day 16, check_093e81c0475a_69 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文
第七十八条　有下列情形之一的，土地房屋权利人、利害关系人可以申请更正登记：
（一）土地房屋权利人、利害关系人认为不动产登记簿记载事项错误的；
（二）人民法院、仲裁委员会、行政机关生效法律文书确定的土地房屋权利归属或者内容与不动产登记簿记载不一致的；
（三）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，土地房屋权利人、利害关系人可以申请更正登记：」
-/
def check_093e81c0475a_78 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_093e81c0475a_78 (x1 x2 x3 : Bool) :
    check_093e81c0475a_78 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_093e81c0475a_78, and_assoc]
example : (check_093e81c0475a_78 false false false, check_093e81c0475a_78 false false true, check_093e81c0475a_78 true false false) =
    (false, true, true) := by decide

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文
第八十二条　更正登记后，登记机构应当通知有关权利人换领不动产权属证书。
原持有证书的权利人在收到通知之日起七个工作日内不交回权属证书的，由登记机构公告注销。
工作日数余量 · 「七个工作日内」
-/
def check_093e81c0475a_82 := remaining .workday 7
theorem rule_093e81c0475a_82 (used : Nat) :
    (∃ r : Int, check_093e81c0475a_82 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_093e81c0475a_82 .workday 6, check_093e81c0475a_82 .workday 7, check_093e81c0475a_82 .workday 8, check_093e81c0475a_82 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文
第二十五条　因挖损、塌陷、压占等造成土地破坏的，用地单位或者个人应当依法承担复垦义务。占用耕地的，应当保障复垦后耕地数量不减少、质量不降低。
土地复垦义务人应当编制土地复垦方案，并按照土地复垦方案确定的资金数额，在土地复垦费用专门账户中足额预存土地复垦费用或者按照规定开具银行保函。土地复垦义务人应当按照土地复垦方案的要求进行复垦。
土地复垦义务人应当自临时用地期满或者设施农业用地不再使用之日起一年内完成土地复垦。土地复垦义务人未在规定时间内完成复垦或者经整改仍不合格的，规划自然资源主管部门应当自复垦期限届满之日起十五个工作日内责令土地复垦义务人限期缴纳土地复垦费。逾期未缴纳经催告后仍不履行的，区县（自治县）规划自然资源主管部门应当及时依法申请人民法院强制执行。区县（自治县）规划自然资源主管部门应当自收到土地复垦费之日起代为组织复垦，并在一年内完成。
土地复垦费按照未达到土地复垦要求的面积以及本市相应的土地复垦费用标准计算。
工作日数余量 · 「自然资源主管部门应当自复垦期限届满之日起十五个工作日内」
-/
def check_22e4e7aa1373_25 := remaining .workday 15
theorem rule_22e4e7aa1373_25 (used : Nat) :
    (∃ r : Int, check_22e4e7aa1373_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_22e4e7aa1373_25 .workday 14, check_22e4e7aa1373_25 .workday 15, check_22e4e7aa1373_25 .workday 16, check_22e4e7aa1373_25 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文
第三十一条　依据《中华人民共和国土地管理法》第四十五条规定征收农用地，有下列情形之一，且不涉及建设的，按照农用地管理：
（一）水利水电工程中水库水面淹没区用地；
（二）农业科研院所的种子繁育、农业教学等试验用地；
（三）政府组织实施的生态环境和资源保护用地；
（四）国家规定的其他情形。
任一情形 · 「依据《中华人民共和国土地管理法》第四十五条规定征收农用地，有下列情形之一，且不涉及建设的，按照农用地管理：」
-/
def check_22e4e7aa1373_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_22e4e7aa1373_31 (x1 x2 x3 x4 : Bool) :
    check_22e4e7aa1373_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_22e4e7aa1373_31, and_assoc]
example : (check_22e4e7aa1373_31 false false false false, check_22e4e7aa1373_31 false false false true, check_22e4e7aa1373_31 true false false false) =
    (false, true, true) := by decide

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文
第七十二条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_22e4e7aa1373_72 := reached 20250101
theorem rule_22e4e7aa1373_72 (d : Nat) (h : check_22e4e7aa1373_72 d) (later : Nat) (le : d ≤ later) :
    check_22e4e7aa1373_72 later := reached_later h le
example : ¬ check_22e4e7aa1373_72 20241231 ∧ check_22e4e7aa1373_72 20250101 := by
  unfold check_22e4e7aa1373_72 reached
  decide

/- 《重庆市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018281be31cd2b57
原文
第十七条　地名命名、更名、废名后，由批准机关自批准之日起十五日内按照下列规定报送备案：
（一）市人民政府批准的地名报送国务院备案；
（二）区县（自治县）人民政府批准的地名报送市人民政府备案；
（三）市、区县（自治县）有关部门批准的地名报送同级民政部门备案。
地名信息数据应当一并报送备案。
日数余量 · 「自批准之日起十五日内」
-/
def check_57ba35863e8a_17 := remaining .day 15
theorem rule_57ba35863e8a_17 (used : Nat) :
    (∃ r : Int, check_57ba35863e8a_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_57ba35863e8a_17 .day 14, check_57ba35863e8a_17 .day 15, check_57ba35863e8a_17 .day 16, check_57ba35863e8a_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018281be31cd2b57
原文
第十八条　市、区县（自治县）人民政府批准的地名，自批准之日起十五日内，由同级民政部门向社会公告。
市、区县（自治县）有关部门批准的地名，自报送备案之日起十五日内，由同级民政部门向社会公告。
日数余量 · 「自批准之日起十五日内」
-/
def check_57ba35863e8a_18 := remaining .day 15
theorem rule_57ba35863e8a_18 (used : Nat) :
    (∃ r : Int, check_57ba35863e8a_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_57ba35863e8a_18 .day 14, check_57ba35863e8a_18 .day 15, check_57ba35863e8a_18 .day 16, check_57ba35863e8a_18 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018281be31cd2b57
原文
第二十六条　地名标志需要移动或者拆除的，应当经地名标志设置部门同意后，方可实施。
地名更名、废名的，原设置部门应当在作出或者收到批准决定之日起六十日内更换或者拆除原地名标志。
日数余量 · 「六十日内」
-/
def check_57ba35863e8a_26 := remaining .day 60
theorem rule_57ba35863e8a_26 (used : Nat) :
    (∃ r : Int, check_57ba35863e8a_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_57ba35863e8a_26 .day 59, check_57ba35863e8a_26 .day 60, check_57ba35863e8a_26 .day 61, check_57ba35863e8a_26 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文
第七十七条　负责法规案的立项、起草、提出、审议、表决、公布、备案等工作的有关单位，应当做好有关档案的收集和整理工作。
有关单位应当自法规公布之日起三十日内，将收集和整理的档案移送市人民代表大会常务委员会法制工作机构汇总归档。
日数余量 · 「自法规公布之日起三十日内」
-/
def check_6e1533977beb_77 := remaining .day 30
theorem rule_6e1533977beb_77 (used : Nat) :
    (∃ r : Int, check_6e1533977beb_77 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6e1533977beb_77 .day 29, check_6e1533977beb_77 .day 30, check_6e1533977beb_77 .day 31, check_6e1533977beb_77 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文
第八十六条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_6e1533977beb_86 := reached 20240301
theorem rule_6e1533977beb_86 (d : Nat) (h : check_6e1533977beb_86 d) (later : Nat) (le : d ≤ later) :
    check_6e1533977beb_86 later := reached_later h le
example : ¬ check_6e1533977beb_86 20240229 ∧ check_6e1533977beb_86 20240301 := by
  unfold check_6e1533977beb_86 reached
  decide

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文
第四十三条　违反本条例第十条规定，未经批准设立地方金融组织，或者从事、变相从事地方金融组织业务活动的，由市地方金融管理部门予以取缔或者责令停止经营，处五十万元以上一百万元以下的罚款，有违法所得的，没收违法所得。
违反本条例第十条规定，未经批准在名称或者经营范围中使用与地方金融业务活动特征相同或者类似字样的，由市地方金融管理部门责令限期改正；逾期不改正的，处五万元以上十万元以下的罚款，有违法所得的，没收违法所得。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_c676c9272f7e_43 := inBand 50000000 100000000
theorem rule_c676c9272f7e_43 (fen : Nat) :
    check_c676c9272f7e_43 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_c676c9272f7e_43 49999999, check_c676c9272f7e_43 50000000, check_c676c9272f7e_43 100000000, check_c676c9272f7e_43 100000001) =
    (false, true, true, false) := by decide

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文
第四十四条　违反本条例第十一条第一款规定，地方金融组织对有关事项未按照规定报经批准的，由市地方金融管理部门责令限期改正，处十万元以上五十万元以下的罚款，有违法所得的，没收违法所得；逾期不改正的，责令停业整顿；情节严重的，依法吊销有关金融业务经营许可证件。
违反本条例第十一条第二款规定，地方金融组织变更有关事项未按照规定报送备案的，由市地方金融管理部门责令限期改正；逾期不改正的，处五万元以上十万元以下的罚款；情节严重的，责令停业整顿。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_c676c9272f7e_44 := inBand 10000000 50000000
theorem rule_c676c9272f7e_44 (fen : Nat) :
    check_c676c9272f7e_44 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_c676c9272f7e_44 9999999, check_c676c9272f7e_44 10000000, check_c676c9272f7e_44 50000000, check_c676c9272f7e_44 50000001) =
    (false, true, true, false) := by decide

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文
第四十五条　违反本条例第十四条第二项至第四项规定的，由市地方金融管理部门责令限期改正，处五万元以上二十万元以下的罚款，有违法所得的，没收违法所得；逾期不改正的，责令停业整顿；情节严重的，依法吊销有关金融业务经营许可证件。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_c676c9272f7e_45 := inBand 5000000 20000000
theorem rule_c676c9272f7e_45 (fen : Nat) :
    check_c676c9272f7e_45 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_c676c9272f7e_45 4999999, check_c676c9272f7e_45 5000000, check_c676c9272f7e_45 20000000, check_c676c9272f7e_45 20000001) =
    (false, true, true, false) := by decide

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文
第四十六条　违反本条例第十六条第一款规定，地方金融组织未按照规定报送财务会计报告、经营报告、审计报告等文件、资料或者报告的事项不真实、不准确、不完整的，由市地方金融管理部门责令限期改正，处五万元以上二十万元以下的罚款；逾期不改正的，责令停业整顿；情节严重的，依法吊销有关金融业务经营许可证件。
违反本条例第十六条第二款规定，地方金融组织未向地方金融管理部门说明正当理由的，由市地方金融管理部门责令限期改正；逾期不改正的，市地方金融管理部门可以依法吊销有关金融业务经营许可证件。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_c676c9272f7e_46 := inBand 5000000 20000000
theorem rule_c676c9272f7e_46 (fen : Nat) :
    check_c676c9272f7e_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_c676c9272f7e_46 4999999, check_c676c9272f7e_46 5000000, check_c676c9272f7e_46 20000000, check_c676c9272f7e_46 20000001) =
    (false, true, true, false) := by decide

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文
第四十七条　违反本条例第二十一条第三款规定，拒绝、阻碍地方金融管理部门实施现场检查的，由市地方金融管理部门责令改正，处二十万元以上五十万元以下的罚款；拒不改正的，责令停业整顿；情节严重的，依法吊销有关金融业务经营许可证件。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_c676c9272f7e_47 := inBand 20000000 50000000
theorem rule_c676c9272f7e_47 (fen : Nat) :
    check_c676c9272f7e_47 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_c676c9272f7e_47 19999999, check_c676c9272f7e_47 20000000, check_c676c9272f7e_47 50000000, check_c676c9272f7e_47 50000001) =
    (false, true, true, false) := by decide

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文
第四十八条　违反本条例第三十条第一款规定，地方金融组织未按照规定报告重大风险事件的，由市地方金融管理部门责令限期改正，处五万元以上二十万元以下的罚款；逾期不改正的，责令停业整顿；情节严重的，依法吊销有关金融业务经营许可证件。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_c676c9272f7e_48 := inBand 5000000 20000000
theorem rule_c676c9272f7e_48 (fen : Nat) :
    check_c676c9272f7e_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_c676c9272f7e_48 4999999, check_c676c9272f7e_48 5000000, check_c676c9272f7e_48 20000000, check_c676c9272f7e_48 20000001) =
    (false, true, true, false) := by decide

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文
第五十一条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_c676c9272f7e_51 := reached 20260301
theorem rule_c676c9272f7e_51 (d : Nat) (h : check_c676c9272f7e_51 d) (later : Nat) (le : d ≤ later) :
    check_c676c9272f7e_51 later := reached_later h le
example : ¬ check_c676c9272f7e_51 20260228 ∧ check_c676c9272f7e_51 20260301 := by
  unfold check_c676c9272f7e_51 reached
  decide

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文
第四十九条　建设单位有下列行为之一的，由规划自然资源主管部门责令限期改正；逾期不改正的，责令停止生产、施工或者使用，处十万元以上五十万元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）未按照规定对地质灾害易发区内的建设工程进行地质灾害危险性评估的；
（二）配套的地质灾害治理工程未经验收或者经验收不合格，主体工程即投入生产或者使用的。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_f7dc296989df_49 := inBand 10000000 50000000
theorem rule_f7dc296989df_49 (fen : Nat) :
    check_f7dc296989df_49 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_f7dc296989df_49 9999999, check_f7dc296989df_49 10000000, check_f7dc296989df_49 50000000, check_f7dc296989df_49 50000001) =
    (false, true, true, false) := by decide

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文
第五十一条　在地质灾害危险区内从事与地质灾害防治工作无关的爆破、削坡、工程建设以及其他可能引发或者加剧地质灾害活动的，由规划自然资源主管部门责令停止违法行为，限期恢复原状或者采取补救措施，对单位处五万元以上二十万元以下的罚款，对个人处一万元以上五万元以下的罚款；构成犯罪的，依法追究刑事责任；给他人造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_f7dc296989df_51 := inBand 5000000 20000000
theorem rule_f7dc296989df_51 (fen : Nat) :
    check_f7dc296989df_51 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_f7dc296989df_51 4999999, check_f7dc296989df_51 5000000, check_f7dc296989df_51 20000000, check_f7dc296989df_51 20000001) =
    (false, true, true, false) := by decide

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文
第五十五条　本条例自2020年8月1日起施行。
施行日 · 「本条例自2020年8月1日起施行。」
-/
def check_f7dc296989df_55 := reached 20200801
theorem rule_f7dc296989df_55 (d : Nat) (h : check_f7dc296989df_55 d) (later : Nat) (le : d ≤ later) :
    check_f7dc296989df_55 later := reached_later h le
example : ¬ check_f7dc296989df_55 20200731 ∧ check_f7dc296989df_55 20200801 := by
  unfold check_f7dc296989df_55 reached
  decide

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文
第三十七条　应当为申请人申请最低生活保障出具证明而不出具证明，或者出具虚假证明的，由区县（自治县）民政部门对相关单位主管人员和其他直接责任人员处五百元以上一千元以下罚款。
国家机关工作人员有上述行为的，由其主管部门或者监察机关视其情节给予处分。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_5d91112b9b8a_37 := inBand 50000 100000
theorem rule_5d91112b9b8a_37 (fen : Nat) :
    check_5d91112b9b8a_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_5d91112b9b8a_37 49999, check_5d91112b9b8a_37 50000, check_5d91112b9b8a_37 100000, check_5d91112b9b8a_37 100001) =
    (false, true, true, false) := by decide

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文
第三十九条　本条例自2016年5月1 日起施行。
施行日 · 「本条例自2016年5月1日起施行。」
-/
def check_5d91112b9b8a_39 := reached 20160501
theorem rule_5d91112b9b8a_39 (d : Nat) (h : check_5d91112b9b8a_39 d) (later : Nat) (le : d ≤ later) :
    check_5d91112b9b8a_39 later := reached_later h le
example : ¬ check_5d91112b9b8a_39 20160430 ∧ check_5d91112b9b8a_39 20160501 := by
  unfold check_5d91112b9b8a_39 reached
  decide

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文
第四十六条　按照国家规定需要有关部门批准或者核准、以划拨方式提供国有建设用地使用权的建设项目，管线类市政工程项目，其选址意见书和建设用地规划许可证按照以下程序办理:
（一）申请核发选址意见书。建设单位持书面申请、项目已被纳入经审批且对外发布的中长期规划的相关证明文件或者项目建议书批复等材料向城乡规划主管部门申请核发选址意见书，不需提供前述材料的市政工程项目除外；铁路、轨道等市政工程项目还应当提供选址、选线说明书及图纸。
城乡规划主管部门应当自收到申请之日起五个工作日内作出受理、不予受理的书面决定。
（二）核发选址意见书。城乡规划主管部门应当会同有关部门进行审查，自受理选址申请之日起二十个工作日内作出是否同意选址的决定，必要时进行技术论证与现场踏勘。同意的，城乡规划主管部门应当依据经批准的详细规划、专业规划、专项规划、城市设计或者选址、选线总平面图，核定建设项目的位置、拟用地性质、范围等规划条件，提出规划建设要求，核发建设工程选址意见书及附件、附图；不同意的，应当书面说明理由。
（三）申请建设用地规划许可。建设单位取得选址意见书及附件、附图后应当开展方案设计。设计方案经城乡规划主管部门批准后，建设单位持书面申请、土地主管部门的用地预审文件、建设项目的批准、核准、备案文件等材料，向城乡规划主管部门申请建设用地规划许可。
城乡规划主管部门应当自收到申请之日起五个工作日内作出受理、不予受理的书面决定。
（四）核发建设用地规划许可证。城乡规划主管部门应当自受理建设用地规划许可申请之日起二十个工作日内作出决定。同意的，城乡规划主管部门依据经批准的建设工程设计方案核定建设用地的位置、面积，确定建设规模、划定建设用地红线，核发建设用地规划许可证及附件、附图；不同意的，应当书面说明理由。
地下管线、架空线、电力杆塔、基站、市政人行过街设施等不需要办理用地手续的市政工程项目，不需办理建设用地规划许可证。
建设单位取得建设用地规划许可证后，方可向土地主管部门申请办理土地批准文件。
工作日数余量 · 「自受理选址申请之日起二十个工作日内」
-/
def check_be7bfb6ca5d0_46 := remaining .workday 20
theorem rule_be7bfb6ca5d0_46 (used : Nat) :
    (∃ r : Int, check_be7bfb6ca5d0_46 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_be7bfb6ca5d0_46 .workday 19, check_be7bfb6ca5d0_46 .workday 20, check_be7bfb6ca5d0_46 .workday 21, check_be7bfb6ca5d0_46 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文
第四十七条　以出让方式提供国有建设用地使用权的建设项目，在国有建设用地使用权出让前，城乡规划主管部门应当依据经批准的详细规划和城市设计等划定规划建设用地范围，提出拟出让地块的用地面积、使用性质、开发强度、道路开口方向、配套设施标准、空间形态要求、地下空间利用等规划条件及附图，作为国有建设用地使用权出让合同的组成部分。未确定规划条件的地块，不得出让国有建设用地使用权。
以出让方式提供国有建设用地的建设项目，建设用地规划许可证按照以下程序办理:
（一）申请建设用地规划许可。建设单位应当持书面申请、建设项目的批准、核准、备案文件和国有建设用地使用权出让合同等材料向城乡规划主管部门申请建设用地规划许可。
城乡规划主管部门应当自收到申请之日起五个工作日内作出受理、不予受理的书面决定。
（二）核发建设用地规划许可证。城乡规划主管部门应当自受理建设用地规划许可申请之日起二十个工作日内作出决定。同意的，核发建设用地规划许可证及附件、附图；不同意的，应当书面说明理由。
以出让方式取得国有建设用地使用权的建设项目，建设单位可以先行设计建设工程设计方案，城乡规划主管部门会同相关部门审查同意的，自收到建设工程设计方案之日起二十个工作日内核发审查意见，并按照前款程序核发建设用地规划许可证。
工作日数余量 · 「自收到申请之日起五个工作日内」
-/
def check_be7bfb6ca5d0_47 := remaining .workday 5
theorem rule_be7bfb6ca5d0_47 (used : Nat) :
    (∃ r : Int, check_be7bfb6ca5d0_47 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_be7bfb6ca5d0_47 .workday 4, check_be7bfb6ca5d0_47 .workday 5, check_be7bfb6ca5d0_47 .workday 6, check_be7bfb6ca5d0_47 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文
第四十八条　新建、改建、扩建建设项目，建设单位应当依法取得建设工程规划许可证，需要办理乡村建设规划许可证的除外。
建设工程规划许可证按照以下程序办理:
（一）申请建设工程规划许可证。建设单位应当持书面申请、使用土地的有关证明文件（不需办理国有建设用地批准手续的除外）、具备相应资质的设计单位设计的建设工程设计方案等材料向城乡规划主管部门申请核发建设工程规划许可证。需要建设单位编制修建性详细规划的建设项目，还应当提交修建性详细规划。
城乡规划主管部门应当自收到申请之日起五个工作日内作出受理、不予受理的书面决定。
（二）审查建设工程设计方案。城乡规划主管部门应当会同有关部门对建设工程设计方案进行审查，自决定受理之日起二十个工作日内作出审查决定，符合规划条件的，办理建设工程设计方案审查意见，建设单位应当按照审定的建设工程设计方案开展下阶段设计工作；不符合规划条件的，书面要求建设单位修改后提交。
以出让方式取得国有建设用地使用权的建设项目，已在申请建设用地规划许可阶段通过建设工程设计方案审查的，建设单位可以直接开展下阶段设计工作。
（三）核发与公布建设工程规划许可证。施工图设计完成后，建设单位应当将施工图中有关规划的相关材料提交城乡规划主管部门复核，符合审定的建设工程设计方案的，经放线、验线后，城乡规划主管部门应当在十个工作日内核发建设工程规划许可证及附件、附图。城乡规划主管部门应当依法公布经审定的建设工程施工图的总平面图。
随道路等主体工程同步实施的地下管线、综合管廊等地下空间利用工程，道路建设业主应当进行综合管线方案设计并专题审查，统筹处理好各类地下管线的关系，随主体工程一并申请规划许可。
在已建综合管廊内敷设各类管线的，建设单位直接申请办理建设工程规划许可证。
工作日数余量 · 「自收到申请之日起五个工作日内」
-/
def check_be7bfb6ca5d0_48 := remaining .workday 5
theorem rule_be7bfb6ca5d0_48 (used : Nat) :
    (∃ r : Int, check_be7bfb6ca5d0_48 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_be7bfb6ca5d0_48 .workday 4, check_be7bfb6ca5d0_48 .workday 5, check_be7bfb6ca5d0_48 .workday 6, check_be7bfb6ca5d0_48 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文
第五十八条　乡村公共设施、公益设施、乡镇企业和农村集中居民点建设，应当符合乡规划、村规划和村建设规划，并按照以下程序办理乡村建设规划许可证:
（一）建设单位或者个人持申请书、村民委员会意见及农用地转用审批手续或者土地主管部门的意见等有关材料向乡（镇）人民政府、街道办事处提出申请。
（二）乡（镇）人民政府、街道办事处应当自收到申请之日起三个工作日内作出初审决定，同意的，报城乡规划主管部门审批；不同意的，应当书面说明理由。
（三）城乡规划主管部门审查同意的，在五个工作日内确定规划设计要求并函告乡（镇）人民政府、街道办事处，乡（镇）人民政府、街道办事处在两个工作日内函告申请人。
（四）申请人持具有相应资质的设计单位设计的建筑（市政）施工图有关规划部分内容报城乡规划主管部门，城乡规划主管部门会同有关部门进行审查。同意的，在十个工作日内核发乡村建设规划许可证及附件、附图。
建设单位或者个人在取得乡村建设规划许可证后，方可办理用地审批手续。
位于规划城镇建设用地范围内的，参照本条规定程序办理，但不得占用农用地，不得影响批准的控制性详细规划的实施；位于城市规划近期建设用地范围的，不得批准，进行加固解危的除外。
农村集中居民点的建设应当符合村建设规划确定的风貌、样式等内容。村建设规划未确定的，鼓励村民选用有关部门组织编制的通用设计图集、图则中推荐的风貌、样式等。
工作日数余量 · 「自收到申请之日起三个工作日内」
-/
def check_be7bfb6ca5d0_58 := remaining .workday 3
theorem rule_be7bfb6ca5d0_58 (used : Nat) :
    (∃ r : Int, check_be7bfb6ca5d0_58 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_be7bfb6ca5d0_58 .workday 2, check_be7bfb6ca5d0_58 .workday 3, check_be7bfb6ca5d0_58 .workday 4, check_be7bfb6ca5d0_58 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文
第五十九条　农村居民住宅建设，宅基地面积应当符合国家和本市的有关规定，建筑应当与现状地形、周边环境相协调，并按照以下程序办理乡村建设规划许可证:
（一）农村居民持户口薄、建房申请、村民委员会意见、不动产登记证等材料向乡（镇）人民政府、街道办事处提出申请。
（二）乡（镇）人民政府、街道办事处自收到申请材料之日起二十个工作日内进行审查。同意的，核发乡村建设规划许可证；不同意的，应当书面说明理由。对新申请宅基地或者改变、扩大原有宅基地面积的，乡（镇）人民政府核发乡村建设规划许可证前，应当书面征求土地主管部门的意见。
农村居民在取得乡村建设规划许可证后，方可申请办理用地审批手续。
新申请宅基地或者改变、扩大原有宅基地面积确需占用农用地的，应当办理农用地转用审批手续。位于村建设规划范围内的，还应当符合村建设规划。
规划城镇建设用地范围内的农村居民住宅建设，不得占用农用地和规划城镇道路用地。乡（镇）人民政府、街道办事处在作出审查决定前，应当征求城乡规划主管部门的意见。
工作日数余量 · 「自收到申请材料之日起二十个工作日内」
-/
def check_be7bfb6ca5d0_59 := remaining .workday 20
theorem rule_be7bfb6ca5d0_59 (used : Nat) :
    (∃ r : Int, check_be7bfb6ca5d0_59 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_be7bfb6ca5d0_59 .workday 19, check_be7bfb6ca5d0_59 .workday 20, check_be7bfb6ca5d0_59 .workday 21, check_be7bfb6ca5d0_59 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文
第六十六条　建设项目应当符合建设工程规划许可内容，不得擅自变更；确需变更的，被许可人应当向作出规划许可的行政机关提出申请。
申请变更的内容不符合控制性详细规划的，城乡规划主管部门不得批准。对房地产开发项目，申请变更的内容涉及规划条件中的容积率、规划用地性质、绿地率、公共服务设施和基础设施的，城乡规划主管部门不得批准。因公共利益确需变更的，应当按照法定程序修改控制性详细规划。
申请变更的建设工程规划许可内容涉及审定的建设工程设计方案重大修改，但不涉及变更规划条件或者规划设计要求的，应当先按照程序修改审定的建设工程设计方案；涉及利害关系人权益的，城乡规划主管部门应当将修改申请及拟修改内容进行公示，听取利害关系人的意见，并告知利害关系人享有申请听证的权利。城乡规划主管部门同意的，重新核发建设工程设计方案审查意见。
申请变更的许可内容涉及变更规划条件或者规划设计要求的，城乡规划主管部门或者有关乡（镇）人民政府应当在受理之日起十五个工作日内征求有关部门意见，涉及利害关系人权益的，城乡规划主管部门或者有关乡（镇）人民政府应当将修改申请及拟修改内容进行公示，听取利害关系人的意见，并告知利害关系人享有申请听证的权利。城乡规划主管部门同意的，将变更的规划条件或者规划设计要求通报同级土地主管部门。
因变更规划许可内容给利害关系人合法权益造成损失的，申请变更的建设单位或者个人应当依法给予补偿。
工作日数余量 · 「十五个工作日内」
-/
def check_be7bfb6ca5d0_66 := remaining .workday 15
theorem rule_be7bfb6ca5d0_66 (used : Nat) :
    (∃ r : Int, check_be7bfb6ca5d0_66 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_be7bfb6ca5d0_66 .workday 14, check_be7bfb6ca5d0_66 .workday 15, check_be7bfb6ca5d0_66 .workday 16, check_be7bfb6ca5d0_66 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文
第六十九条　需要在司法处置国有建设用地使用权的土地上进行建设的，司法处置土地前人民法院应当向城乡规划主管部门函请提供处置土地的规划条件，作为有关司法文书的附件。
在司法处置未经竣工规划核实的建设项目前，人民法院应当向城乡规划主管部门函请提供规划意见。
其他有关部门处置国有建设用地使用权或者未经竣工规划核实的建设项目的，参照前两款规定执行。
城乡规划主管部门应当在收到函请之日起二十个工作日内提供处置土地的规划条件或者规划意见。
在处置土地和未经竣工规划核实的建设项目时，人民法院或者有关部门应当将城乡规划主管部门提供的规划条件或者规划意见作为处置依据。
工作日数余量 · 「二十个工作日内」
-/
def check_be7bfb6ca5d0_69 := remaining .workday 20
theorem rule_be7bfb6ca5d0_69 (used : Nat) :
    (∃ r : Int, check_be7bfb6ca5d0_69 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_be7bfb6ca5d0_69 .workday 19, check_be7bfb6ca5d0_69 .workday 20, check_be7bfb6ca5d0_69 .workday 21, check_be7bfb6ca5d0_69 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文
第八十七条　城乡规划主管部门对建设单位或者个人违反本条例的下列情形，应当按照以下规定给予处罚:
（一）擅自改变建设工程规划许可证及其附件、附图内容实施外立面建设，责令限期整改，对违法情节轻微或者在规定期限内按照规划要求整改的，可以免予处罚；逾期未整改或者整改不符合规划要求的，依据批准的施工图中外装饰工程造价标准，处整栋建筑外装饰工程造价两至三倍罚款。
（二）未按照规定在施工现场公示经审定的建设工程规划许可证和建设工程施工图的总平面图的，由城乡规划主管部门责令限期改正；逾期不改正的，对单位处五千元以上五万元以下罚款，对个人处五百元以上五千元以下罚款。
（三）未在建设工程竣工验收后六个月内向城乡规划主管部门报送有关竣工验收资料的，由建设项目所在地城乡规划主管部门责令限期补报；逾期不补报的，对单位处一万元以上五万元以下罚款，对个人处一千元以上五千元以下罚款。
（四）减少建设工程规划许可证所确定的配套设施面积进行建设的，责令整改；无法整改的，对减少面积部分处建设工程造价五倍以上十倍以下罚款。
（五）城镇房屋所有权人未经批准擅自改变建筑物的用途，涉及违法建设的，由城乡规划主管部门查处；涉及违法经营的，由负有查处职责的主管部门依法查处。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_be7bfb6ca5d0_87 := inBand 500000 5000000
theorem rule_be7bfb6ca5d0_87 (fen : Nat) :
    check_be7bfb6ca5d0_87 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_be7bfb6ca5d0_87 499999, check_be7bfb6ca5d0_87 500000, check_be7bfb6ca5d0_87 5000000, check_be7bfb6ca5d0_87 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文
第八十九条　供水、供电、供气等企业对违法建设提供服务的，由负有查处职责的主管部门依法责令停止服务；拒不停止服务的，由负有查处职责的主管部门处一万元以上三万元以下罚款，并提请监察机关或者其上级单位对直接负责的主管人员和其他直接责任人员给予处理。
物业服务企业应当对服务区域内的违法建设履行发现、劝阻、报告，协助查处的义务。不履行义务的，由房屋主管部门视情节轻重依法查处。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_be7bfb6ca5d0_89 := inBand 1000000 3000000
theorem rule_be7bfb6ca5d0_89 (fen : Nat) :
    check_be7bfb6ca5d0_89 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_be7bfb6ca5d0_89 999999, check_be7bfb6ca5d0_89 1000000, check_be7bfb6ca5d0_89 3000000, check_be7bfb6ca5d0_89 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文
第九十五条　行政相对人提交的申请材料不齐全或者不符合法定形式的，城乡规划主管部门、乡（镇）人民政府、街道办事处应当当场或者自收到申请材料之日起五个工作日内一次性书面告知需要补正的全部内容和合理的补正期限；逾期不告知的，自收到申请之日起视为受理。
城乡规划主管部门、乡（镇）人民政府、街道办事处依据本条例作出不予受理、不予许可以及行政处罚决定的，应当书面说明理由，并告知行政相对人享有依法申请行政复议或者提起行政诉讼的权利。
当事人对城乡规划等主管部门、乡（镇）人民政府、街道办事处依据本条例作出的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
工作日数余量 · 「自收到申请材料之日起五个工作日内」
-/
def check_be7bfb6ca5d0_95 := remaining .workday 5
theorem rule_be7bfb6ca5d0_95 (used : Nat) :
    (∃ r : Int, check_be7bfb6ca5d0_95 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_be7bfb6ca5d0_95 .workday 4, check_be7bfb6ca5d0_95 .workday 5, check_be7bfb6ca5d0_95 .workday 6, check_be7bfb6ca5d0_95 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文
第三十条　城市供水企业应当建立投诉处理机制，设置供水服务热线，二十四小时接受用水人咨询、求助及投诉，并与政务服务热线联动；受理用水人咨询与投诉后应当在两小时内作出答复，并在五个工作日内处理完毕；对处理期限内不能解决的，应当向用水人说明原因，提出处理方案，并在承诺时限内处理完毕。
工作日数余量 · 「五个工作日内」
-/
def check_53c41b5a7915_30 := remaining .workday 5
theorem rule_53c41b5a7915_30 (used : Nat) :
    (∃ r : Int, check_53c41b5a7915_30 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_53c41b5a7915_30 .workday 4, check_53c41b5a7915_30 .workday 5, check_53c41b5a7915_30 .workday 6, check_53c41b5a7915_30 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文
第五十条　违反本条例规定，有下列行为之一的，由城市供水节水主管部门责令其停止违法行为，限期改正，处五万元以上十万元以下罚款：
（一）未经审查新建、改建、扩建城市供水工程的；
（二）二次供水设施未配套建设或者未与主体工程同时设计、同时施工、同时投入使用的；
（三）使用城市公共供水管网的新建、改建、扩建建设项目，未制订节水措施方案的，或者节水设施未与主体工程同时设计、同时施工、同时投产的；
（四）在供水设施安全保护范围内，从事损坏供水设施或者危害供水设施安全活动的；
（五）擅自改装、拆除或者迁移供水设施的。
任一情形 · 「违反本条例规定，有下列行为之一的，由城市供水节水主管部门责令其停止违法行为，限期改正，处五万元以上十万元以下罚款：」
-/
def check_53c41b5a7915_50 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_53c41b5a7915_50 (x1 x2 x3 x4 x5 : Bool) :
    check_53c41b5a7915_50 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_53c41b5a7915_50, and_assoc]
example : (check_53c41b5a7915_50 false false false false false, check_53c41b5a7915_50 false false false false true, check_53c41b5a7915_50 true false false false false) =
    (false, true, true) := by decide

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文
第五十一条　城市供水企业违反本条例规定，有下列行为之一的，由城市供水节水主管部门责令限期改正，处一万元以上五万元以下罚款；情节严重的，报经市或者区县（自治县）人民政府批准，可以责令停业整顿；对负有直接责任的主管人员和其他直接责任人员，其所在单位或者上级机关可以给予处分：
（一）未对供水设施定期进行检修、清洗和消毒，确保其正常、安全运行的；
（二）擅自停止供水或者未提前二十四小时通知用水人的；
（三）发生灾难、紧急事故等造成停水时未立即抢修，抢修的同时未通知用水人或者未报告城市供水节水主管部门的；
（四）未根据城市供水应急预案制定本企业的应急预案、配备必要应急物资的，或者未定期组织演练的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_53c41b5a7915_51 := inBand 1000000 5000000
theorem rule_53c41b5a7915_51 (fen : Nat) :
    check_53c41b5a7915_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_53c41b5a7915_51 999999, check_53c41b5a7915_51 1000000, check_53c41b5a7915_51 5000000, check_53c41b5a7915_51 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文
第五十三条　违反本条例规定，有下列行为之一的，由城市供水节水主管部门、卫生健康部门按照职责责令限期改正，处一万元以上五万元以下的罚款；情节严重的，报经市或者区县（自治县）人民政府批准，可以责令停业整顿；对负有直接责任的主管人员和其他直接责任人员，其所在单位或者上级机关可以给予处分：
（一）供水水质、水压不符合国家规定标准的；
（二）未按照国家和本市规定对原水、出厂水、管网水、管网末梢水水质进行检测，未报送水质检测结果，或者未公布水质信息的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_53c41b5a7915_53 := inBand 1000000 5000000
theorem rule_53c41b5a7915_53 (fen : Nat) :
    check_53c41b5a7915_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_53c41b5a7915_53 999999, check_53c41b5a7915_53 1000000, check_53c41b5a7915_53 5000000, check_53c41b5a7915_53 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文
第五十四条　二次供水设施维护管理单位违反本条例，有下列行为之一的，由城市供水节水主管部门责令限期改正，处五千元以上两万元以下罚款：
（一）擅自停止供水或者未提前二十四小时通知用水人的；
（二）发生灾难、紧急事故等造成停水时未立即抢修，抢修的同时未通知用水人或者未报告城市供水节水主管部门的；
（三）未建立水质管理制度，未按照规定进行水质检测或者对各类储水设施清洗消毒的。
任一情形 · 「二次供水设施维护管理单位违反本条例，有下列行为之一的，由城市供水节水主管部门责令限期改正，处五千元以上两万元以下罚款：」
-/
def check_53c41b5a7915_54 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_53c41b5a7915_54 (x1 x2 x3 : Bool) :
    check_53c41b5a7915_54 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_53c41b5a7915_54, and_assoc]
example : (check_53c41b5a7915_54 false false false, check_53c41b5a7915_54 false false true, check_53c41b5a7915_54 true false false) =
    (false, true, true) := by decide

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文
第三十一条　任何单位和个人不得擅自砍伐城市园林树木，占用和临时占用城市园林绿地；不得擅自移植城市园林公共绿地内树木。移植城市园林公共绿地以外树木的，不得对绿地资源造成损害。
因项目建设、土地征转、排危排险、交通组织转换、增加市政配套设施等特殊原因需要移植城市园林公共绿地内树木，砍伐城市园林树木，占用和临时占用城市园林绿地的，应当按照本条例的规定办理审批手续。
因城市公共基础设施建设、国家重点建设项目需要移植、砍伐行道树，占用城市园林公共绿地的，在前期阶段应当征求城市园林绿化主管部门意见。
因紧急排危排险确需移植城市园林公共绿地内树木，砍伐城市园林树木或者临时占用城市园林绿地的，可以先行移植、砍伐或者临时占用。但是，应当在险情排除后五个工作日内补办审批手续，并及时告知城市园林绿化养护管理责任人。
城市园林绿化主管部门应当加强对移植、砍伐城市园林树木，占用和临时占用城市园林绿地的事中事后监管。
工作日数余量 · 「五个工作日内」
-/
def check_11d468cecb90_31 := remaining .workday 5
theorem rule_11d468cecb90_31 (used : Nat) :
    (∃ r : Int, check_11d468cecb90_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_11d468cecb90_31 .workday 4, check_11d468cecb90_31 .workday 5, check_11d468cecb90_31 .workday 6, check_11d468cecb90_31 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文
第四十五条　在城市园林绿地内，禁止下列行为：
（一）破坏城市园林绿地地形、地貌和水体；
（二）偷盗、践踏、损毁园林植物和设施，破坏园林建筑；
（三）摆摊设点、停放车辆、堆放杂物、种植农作物；
（四）在城市园林树木或者绿化设施上悬挂招牌及其他物品；
（五）在公园绿地及广场用地内放养动物；
（六）其他破坏城市园林绿化、设施及管理秩序的行为。
禁止行为 · 「在城市园林绿地内，禁止下列行为：」
-/
def check_11d468cecb90_45 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_11d468cecb90_45 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_11d468cecb90_45 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_11d468cecb90_45, and_assoc]
example : (check_11d468cecb90_45 false false false false false false, check_11d468cecb90_45 false false false false false true, check_11d468cecb90_45 true false false false false false) =
    (false, true, true) := by decide

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文
第五十条　单位和个人有下列行为之一的，按照以下规定给予处罚：
（一）违反本条例第十五条规定，建设项目绿地率未达到规定指标要求的，责令限期整改。按期达到整改要求的，处以五万元以下罚款；逾期未达到整改要求的，按照差额面积土地使用权出让价三倍以上五倍以下处以罚款，属于划拨土地的，参考同类土地使用权出让价。
（二）违反本条例第二十二条第一款规定，未对城市建成区适宜绿化的闲置土地和储备土地进行简易绿化的，责令限期改正。逾期未达到整改要求的，按照未简易绿化面积每平方米十元以上五十元以下处以罚款。
（三）违反本条例第三十条规定的，责令限期改正，赔偿损失，没收违法所得，处以五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_11d468cecb90_50 := inBand 5000000 10000000
theorem rule_11d468cecb90_50 (fen : Nat) :
    check_11d468cecb90_50 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_11d468cecb90_50 4999999, check_11d468cecb90_50 5000000, check_11d468cecb90_50 10000000, check_11d468cecb90_50 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文
第五十四条　违反本条例第四十一条规定，在公园绿地内设置户外商业广告，在防护绿地、广场用地和道路附属绿地内设置户外广告不符合户外广告设置规划的，责令限期改正或者拆除，处五千元以上五万元以下罚款；逾期未改正或者拆除的，依法强制拆除。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_11d468cecb90_54 := inBand 500000 5000000
theorem rule_11d468cecb90_54 (fen : Nat) :
    check_11d468cecb90_54 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_11d468cecb90_54 499999, check_11d468cecb90_54 500000, check_11d468cecb90_54 5000000, check_11d468cecb90_54 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文
第五十六条　违反本条例第四十五条规定，责令整改、恢复原状或者消除影响；情节轻微的，处以警告或者五百元以下罚款；情节较重的，处以五百元以上五千元以下罚款；情节严重的，处以五千元以上二万元以下罚款；造成损失的，责令赔偿损失。构成犯罪的，依法追究刑事责任。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_11d468cecb90_56 := inBand 50000 500000
theorem rule_11d468cecb90_56 (fen : Nat) :
    check_11d468cecb90_56 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_11d468cecb90_56 49999, check_11d468cecb90_56 50000, check_11d468cecb90_56 500000, check_11d468cecb90_56 500001) =
    (false, true, true, false) := by decide

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文
第十六条　房地产开发企业在项目开工前，应当根据土地出让合同和经批准的规划方案，制定开发建设总体方案，载明项目性质、规模、开发期数、开工时间、竣工时间、开发进度，明确应建配套设施的种类、内容、规模、交付使用时间等，并报住房城乡建设主管部门备案。分期开发的项目还应当报送各期的开发建设方案。
调整开发建设方案的，开发企业应当在方案调整后十日内将调整后的方案报住房城乡建设主管部门备案。
住房城乡建设主管部门应当对开发建设方案执行情况进行监督检查。
日数余量 · 「十日内」
-/
def check_3f74a22250d8_16 := remaining .day 10
theorem rule_3f74a22250d8_16 (used : Nat) :
    (∃ r : Int, check_3f74a22250d8_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_3f74a22250d8_16 .day 9, check_3f74a22250d8_16 .day 10, check_3f74a22250d8_16 .day 11, check_3f74a22250d8_16 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文
第二十五条　转让房地产开发项目，应当符合下列条件：
（一）转让人已支付全部土地使用权出让金并取得土地使用权证书；
（二）转让人已完成项目开发投资总额的百分之二十五以上；
（三）受让人具备相应的房地产开发资质；
（四）法律、法规规定的其他条件。
全部条件 · 「转让房地产开发项目，应当符合下列条件：」
-/
def check_3f74a22250d8_25 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_3f74a22250d8_25 (x1 x2 x3 x4 : Bool) :
    check_3f74a22250d8_25 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_3f74a22250d8_25, and_assoc]
example : (check_3f74a22250d8_25 true true true true, check_3f74a22250d8_25 true true true false, check_3f74a22250d8_25 false true true true) =
    (true, false, false) := by decide

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文
第二十七条　项目联合建设，应当符合下列条件：
（一）项目已取得有关管理部门批准项目建设的文件，建设规模已经确定；
（二）项目土地使用权出让金已支付完毕，并取得土地使用权；
（三）联合建设各方中至少有一方具有房地产开发资质；
（四）以划拨方式取得土地使用权的项目联合建设，应当报经有批准权的人民政府同意；
（五）法律、法规规定的其他条件。
全部条件 · 「项目联合建设，应当符合下列条件：」
-/
def check_3f74a22250d8_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_3f74a22250d8_27 (x1 x2 x3 x4 x5 : Bool) :
    check_3f74a22250d8_27 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_3f74a22250d8_27, and_assoc]
example : (check_3f74a22250d8_27 true true true true true, check_3f74a22250d8_27 true true true true false, check_3f74a22250d8_27 false true true true true) =
    (true, false, false) := by decide

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文
第二十八条　房地产开发项目进行联合建设的，房地产开发企业应当将具有法律效力的联建文书自生效之日起三十日内，送项目所在地区县（自治县）住房城乡建设主管部门备案。
未办理联合建设备案手续的房地产开发联合建设项目，有关管理部门不得办理变更项目开发主体的手续。
日数余量 · 「自生效之日起三十日内」
-/
def check_3f74a22250d8_28 := remaining .day 30
theorem rule_3f74a22250d8_28 (used : Nat) :
    (∃ r : Int, check_3f74a22250d8_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3f74a22250d8_28 .day 29, check_3f74a22250d8_28 .day 30, check_3f74a22250d8_28 .day 31, check_3f74a22250d8_28 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文
第三十六条　违反本条例规定，房地产开发企业未在住宅项目销售现场显著位置公示房地产开发项目配套设施建设承诺书，或者未在交房现场公示符合交房条件的证明材料的，由住房城乡建设主管部门责令限期改正，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_3f74a22250d8_36 := inBand 5000000 10000000
theorem rule_3f74a22250d8_36 (fen : Nat) :
    check_3f74a22250d8_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_3f74a22250d8_36 4999999, check_3f74a22250d8_36 5000000, check_3f74a22250d8_36 10000000, check_3f74a22250d8_36 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文
第三十七条　违反本条例规定，将不符合交付使用条件的住宅项目交付使用的，由住房城乡建设主管部门责令停止交付行为，限期改正，处二十万元以上五十万元以下的罚款；情节严重的，由资质许可机关吊销资质证书。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_3f74a22250d8_37 := inBand 20000000 50000000
theorem rule_3f74a22250d8_37 (fen : Nat) :
    check_3f74a22250d8_37 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_3f74a22250d8_37 19999999, check_3f74a22250d8_37 20000000, check_3f74a22250d8_37 50000000, check_3f74a22250d8_37 50000001) =
    (false, true, true, false) := by decide

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文
第三十八条　房地产开发企业在交付房屋时不向购房人提供由市住房城乡建设主管部门统一监制的商品房使用说明书和商品房质量保证书的，由住房城乡建设主管部门责令限期改正；逾期不改正的，处三万元以上五万元以下罚款。
违反本条例规定，房地产开发企业未按照商品房质量保证书的约定承担质量保修责任的，由住房城乡建设主管部门责令限期改正，处十万元以上五十万元以下的罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_3f74a22250d8_38 := inBand 3000000 5000000
theorem rule_3f74a22250d8_38 (fen : Nat) :
    check_3f74a22250d8_38 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_3f74a22250d8_38 2999999, check_3f74a22250d8_38 3000000, check_3f74a22250d8_38 5000000, check_3f74a22250d8_38 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文
第三十九条　违反本条例规定，擅自转让房地产开发项目的，由住房城乡建设主管部门责令停止违法行为，没收违法所得，可以并处违法所得五倍以下的罚款。
违反本条例规定，未按期办理联合建设项目备案手续的，由住房城乡建设主管部门责令限期改正，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_3f74a22250d8_39 := inBand 5000000 10000000
theorem rule_3f74a22250d8_39 (fen : Nat) :
    check_3f74a22250d8_39 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_3f74a22250d8_39 4999999, check_3f74a22250d8_39 5000000, check_3f74a22250d8_39 10000000, check_3f74a22250d8_39 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文
第四十条　违反本条例规定，房地产开发企业有下列行为之一的，由住房城乡建设主管部门责令限期改正，处五万元以上十万元以下的罚款：
（一）未办理开发建设方案备案手续的，或者擅自变更开发建设方案的；
（二）未按照规定执行房地产开发建设项目手册制度的；
（三）未按照规定将交付使用的住宅项目已完成配套设施建设情况书面告知住房城乡建设主管部门的。
任一情形 · 「违反本条例规定，房地产开发企业有下列行为之一的，由住房城乡建设主管部门责令限期改正，处五万元以上十万元以下的罚款：」
-/
def check_3f74a22250d8_40 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_3f74a22250d8_40 (x1 x2 x3 : Bool) :
    check_3f74a22250d8_40 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_3f74a22250d8_40, and_assoc]
example : (check_3f74a22250d8_40 false false false, check_3f74a22250d8_40 false false true, check_3f74a22250d8_40 true false false) =
    (false, true, true) := by decide

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文
第四十一条　违反本条例规定，未按时足额缴存或抽逃、挪用项目资本金的，由住房城乡建设主管部门责令限期改正，处十万元以上五十万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_3f74a22250d8_41 := inBand 10000000 50000000
theorem rule_3f74a22250d8_41 (fen : Nat) :
    check_3f74a22250d8_41 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_3f74a22250d8_41 9999999, check_3f74a22250d8_41 10000000, check_3f74a22250d8_41 50000000, check_3f74a22250d8_41 50000001) =
    (false, true, true, false) := by decide

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文
第四十二条　房地产开发企业不按照规定填报信用信息资料和统计报表资料的，由住房城乡建设主管部门责令限期改正，处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_3f74a22250d8_42 := inBand 500000 1000000
theorem rule_3f74a22250d8_42 (fen : Nat) :
    check_3f74a22250d8_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_3f74a22250d8_42 499999, check_3f74a22250d8_42 500000, check_3f74a22250d8_42 1000000, check_3f74a22250d8_42 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文
第四十六条　违反本条例规定，管线建设单位未按照城市管线与城市道路同步施工组织方案要求推进工程建设进度的，由住房城乡建设主管部门责令改正，处五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_7b5d1b11c9b6_46 := inBand 5000000 20000000
theorem rule_7b5d1b11c9b6_46 (fen : Nat) :
    check_7b5d1b11c9b6_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_7b5d1b11c9b6_46 4999999, check_7b5d1b11c9b6_46 5000000, check_7b5d1b11c9b6_46 20000000, check_7b5d1b11c9b6_46 20000001) =
    (false, true, true, false) := by decide

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文
第四十七条　违反本条例规定，管线建设单位未按照城市管线年度建设计划组织安排项目建设的，由住房城乡建设主管部门责令限期改正；逾期未改正的，处一万元以上五万元以下的罚款；情节严重的，处五万元以上十万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_7b5d1b11c9b6_47 := inBand 1000000 5000000
theorem rule_7b5d1b11c9b6_47 (fen : Nat) :
    check_7b5d1b11c9b6_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7b5d1b11c9b6_47 999999, check_7b5d1b11c9b6_47 1000000, check_7b5d1b11c9b6_47 5000000, check_7b5d1b11c9b6_47 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文
第四十九条　违反本条例规定，在综合管廊安全控制区从事作业的单位、个人，有下列行为之一的，由住房城乡建设主管部门责令限期改正，暂时停止作业；逾期未改正的，责令停止作业，处五万元以上十万元以下的罚款：
（一）未征得综合管廊建设或者运营单位书面同意进行作业；
（二）未制定或者未按照综合管廊安全保护方案进行作业。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_7b5d1b11c9b6_49 := inBand 5000000 10000000
theorem rule_7b5d1b11c9b6_49 (fen : Nat) :
    check_7b5d1b11c9b6_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_7b5d1b11c9b6_49 4999999, check_7b5d1b11c9b6_49 5000000, check_7b5d1b11c9b6_49 10000000, check_7b5d1b11c9b6_49 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文
第五十条　违反本条例规定，在综合管廊安全控制区从事作业的单位、个人，未按照规定将综合管廊安全保护方案报送备案的，由住房城乡建设主管部门责令限期改正；逾期未改正的，可以对个人处一千元以上一万元以下的罚款，对单位处二千元以上二万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_7b5d1b11c9b6_50 := inBand 100000 1000000
theorem rule_7b5d1b11c9b6_50 (fen : Nat) :
    check_7b5d1b11c9b6_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_7b5d1b11c9b6_50 99999, check_7b5d1b11c9b6_50 100000, check_7b5d1b11c9b6_50 1000000, check_7b5d1b11c9b6_50 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文
第五十二条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_7b5d1b11c9b6_52 := reached 20260301
theorem rule_7b5d1b11c9b6_52 (d : Nat) (h : check_7b5d1b11c9b6_52 d) (later : Nat) (le : d ≤ later) :
    check_7b5d1b11c9b6_52 later := reached_later h le
example : ¬ check_7b5d1b11c9b6_52 20260228 ∧ check_7b5d1b11c9b6_52 20260301 := by
  unfold check_7b5d1b11c9b6_52 reached
  decide

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文
第十一条　建筑设计为独立成套的住宅，不得分割拆零转让。
非住宅需要改变原登记的基本单元进行转让的，转让人应当将变更方案报规划自然资源、住房城乡建设等部门审查批准。规划自然资源、住房城乡建设等部门应当于二十个工作日内作出是否同意变更的决定。不动产登记机构根据经审查批准的基本单元变更方案办理房屋权属登记。
工作日数余量 · 「二十个工作日内」
-/
def check_5ac1555f3637_11 := remaining .workday 20
theorem rule_5ac1555f3637_11 (used : Nat) :
    (∃ r : Int, check_5ac1555f3637_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_5ac1555f3637_11 .workday 19, check_5ac1555f3637_11 .workday 20, check_5ac1555f3637_11 .workday 21, check_5ac1555f3637_11 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文
第十七条　取得商品房预售许可证的房地产开发企业，应当在十日内一次性公开全部准售房源，按照市场监管部门的规定明码标价对外销售。
日数余量 · 「十日内」
-/
def check_5ac1555f3637_17 := remaining .day 10
theorem rule_5ac1555f3637_17 (used : Nat) :
    (∃ r : Int, check_5ac1555f3637_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_5ac1555f3637_17 .day 9, check_5ac1555f3637_17 .day 10, check_5ac1555f3637_17 .day 11, check_5ac1555f3637_17 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文
第十九条　商品房预售人应当按照规定将商品房买卖合同报送住房城乡建设主管部门登记备案。未经登记备案的商品房买卖合同，不得对抗第三人；由此造成的损失，由预售人承担。
已实行商品房买卖合同网上签约、联机备案的地区，预售人与预购人应当网上签订合同，同时将合同的基本信息传送给房地产交易管理机构进行网上登记备案。预购人网上登记备案后可以到预售房屋所在地房地产交易管理机构领取预购商品房买卖合同登记备案证明。
未实行商品房买卖合同网上签约、联机备案的地区，预售人应当在签约之日起十五日内向预售房屋所在地房地产交易管理机构申请办理登记备案手续。房地产交易管理机构应当自受理之日起五个工作日内向买卖双方出具预购商品房买卖合同登记备案证明。
已登记备案的合同需要变更或者解除的，交易双方应当向房地产交易管理机构提交书面申请。
预售人与预购人签订商品房买卖合同后，可以依法申请预告登记。
日数余量 · 「十五日内」
-/
def check_5ac1555f3637_19 := remaining .day 15
theorem rule_5ac1555f3637_19 (used : Nat) :
    (∃ r : Int, check_5ac1555f3637_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_5ac1555f3637_19 .day 14, check_5ac1555f3637_19 .day 15, check_5ac1555f3637_19 .day 16, check_5ac1555f3637_19 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文
第二十条　商品房预售人应当从发放该项目按揭贷款的银行中选择一家银行作为预售资金监管银行，并设立预售资金监管账户。一个商品房预售许可证只能设立一个预售资金监管帐户。
预售资金由预售资金监管账户开户银行代为收取。办理按揭贷款的银行应当在办理抵押权预告登记之日起五日内将预购人的按揭贷款直接划入该项目预售资金监管账户。
日数余量 · 「五日内」
-/
def check_5ac1555f3637_20 := remaining .day 5
theorem rule_5ac1555f3637_20 (used : Nat) :
    (∃ r : Int, check_5ac1555f3637_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_5ac1555f3637_20 .day 4, check_5ac1555f3637_20 .day 5, check_5ac1555f3637_20 .day 6, check_5ac1555f3637_20 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文
第二十二条　预售人改变已经预售商品房项目的建筑容积率或者户型、结构、楼层、用途，必须经规划自然资源等部门依法批准，并委托原测绘机构对预售面积进行重新测算，方可办理商品房预售许可证变更手续。
预售人经批准改变已预售商品房的建筑设计，涉及合同约定的预购人权益的，预售人应当在批准之日起十日内，书面通知预购人，与预购人协商变更或者解除商品房买卖合同，并在变更或者解除合同之日起十五日内，向原合同登记备案机构办理合同登记备案变更或者注销。
预售人改变合同约定，给预购人造成损失的，由预售人承担相应赔偿责任。
日数余量 · 「十日内」
-/
def check_5ac1555f3637_22 := remaining .day 10
theorem rule_5ac1555f3637_22 (used : Nat) :
    (∃ r : Int, check_5ac1555f3637_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_5ac1555f3637_22 .day 9, check_5ac1555f3637_22 .day 10, check_5ac1555f3637_22 .day 11, check_5ac1555f3637_22 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文
第二十六条　商品房现售的，房地产开发企业应当自商品房买卖合同签订之日起三十日内，为购房人办理申请房地产权属登记的手续，并取得不动产登记机构出具的登记受理通知书。
商品房预售的，预售人应当自预售商品房交付使用之日起六十日内，为预购人办理申请房地产权属登记的手续，并取得不动产登记机构出具的登记受理通知书。
因房地产开发企业的原因，致使购房人无法办理房地产权属登记的，双方有约定的按照约定处理；未约定的，房地产开发企业应当依法承担民事责任，购房人可以要求解除商品房买卖合同。
日数余量 · 「自商品房买卖合同签订之日起三十日内」
-/
def check_5ac1555f3637_26 := remaining .day 30
theorem rule_5ac1555f3637_26 (used : Nat) :
    (∃ r : Int, check_5ac1555f3637_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5ac1555f3637_26 .day 29, check_5ac1555f3637_26 .day 30, check_5ac1555f3637_26 .day 31, check_5ac1555f3637_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文
第二十七条　房地产开发企业或者其委托的房地产中介服务机构销售商品房，不得有下列行为：
（一）采取返本销售或者变相返本销售的方式销售商品房；
（二）采取售后包租或者变相售后包租的方式销售未竣工的商品房；
（三）法律、法规禁止的其他行为。
禁止行为 · 「房地产开发企业或者其委托的房地产中介服务机构销售商品房，不得有下列行为：」
-/
def check_5ac1555f3637_27 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_5ac1555f3637_27 (x1 x2 x3 : Bool) :
    check_5ac1555f3637_27 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_5ac1555f3637_27, and_assoc]
example : (check_5ac1555f3637_27 false false false, check_5ac1555f3637_27 false false true, check_5ac1555f3637_27 true false false) =
    (false, true, true) := by decide

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文
第三十三条　有下列情形之一的房屋不得租赁：
（一）未取得房屋权属证明文件的；
（二）未取得商品房预售许可的；
（三）未经批准改变房屋用途的；
（四）已被鉴定为危险房屋的；
（五）司法机关和行政机关依法查封或者以其他形式限制房屋出租的；
（六）属违法建筑的；
（七）法律、法规规定的禁止租赁的其他情形。
任一情形 · 「有下列情形之一的房屋不得租赁：」
-/
def check_5ac1555f3637_33 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_5ac1555f3637_33 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_5ac1555f3637_33 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_5ac1555f3637_33, and_assoc]
example : (check_5ac1555f3637_33 false false false false false false false, check_5ac1555f3637_33 false false false false false false true, check_5ac1555f3637_33 true false false false false false false) =
    (false, true, true) := by decide

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文
第三十七条　房屋租赁双方应当签订书面合同。房屋出租人、代理出租人或者其委托的房地产中介服务机构应当自合同签订之日起三十日内向出租房屋所在地住房城乡建设主管部门办理房屋租赁合同登记备案手续。符合条件的，住房城乡建设主管部门应当自受理申请之日起三个工作日内核发房屋租赁合同登记备案证明。不符合条件的，向当事人出具不予租赁合同登记备案通知单。
经登记备案的房屋租赁合同约定事项发生变更的，应当在十日内到原登记机构申请变更登记。
日数余量 · 「自合同签订之日起三十日内」
-/
def check_5ac1555f3637_37 := remaining .day 30
theorem rule_5ac1555f3637_37 (used : Nat) :
    (∃ r : Int, check_5ac1555f3637_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5ac1555f3637_37 .day 29, check_5ac1555f3637_37 .day 30, check_5ac1555f3637_37 .day 31, check_5ac1555f3637_37 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文
第四十三条　房地产经纪、房地产咨询机构及其分支机构应当在取得营业执照或者办理营业执照变更之日起三十日内，持下列资料向经营场所所在地的住房城乡建设主管部门申请备案：
（一）备案申请；
（二）营业执照；
（三）聘用人员名册；
（四）业务、财务管理的相关制度；
（五）市住房城乡建设主管部门规定的其他资料。
法律和行政法规对房地产中介服务机构及其执业人员规定了资质、资格许可的，应当提交取得许可的证明。
住房城乡建设主管部门应当自受理备案申请之日起五个工作日内审查完毕，符合备案条件的，出具备案证明。
日数余量 · 「三十日内」
-/
def check_5ac1555f3637_43 := remaining .day 30
theorem rule_5ac1555f3637_43 (used : Nat) :
    (∃ r : Int, check_5ac1555f3637_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5ac1555f3637_43 .day 29, check_5ac1555f3637_43 .day 30, check_5ac1555f3637_43 .day 31, check_5ac1555f3637_43 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文
第四十九条　房地产经纪、房地产咨询机构及其从业人员不得有下列行为：
（一）伪造、涂改、转让、租借房地产经纪机构备案证明、执业资格证书、注册证书、执业专用章；
（二）允许他人以自己的名义从事房地产经纪、咨询业务；
（三）同时在两个以上的房地产经纪机构、房地产咨询机构执业；
（四）虚构事实或者隐瞒真相，误导、欺诈当事人或者赚取交易差价；
（五）与一方当事人串通，损害另一方当事人利益；
（六）索取、收受委托合同以外的酬金或者其他财物，或者利用工作之便牟取其他不正当收入；
（七）从事经济适用住房、公共租赁住房等保障性住房的经纪业务；
（八）法律、法规禁止的其他行为。
禁止行为 · 「房地产经纪、房地产咨询机构及其从业人员不得有下列行为：」
-/
def check_5ac1555f3637_49 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_5ac1555f3637_49 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_5ac1555f3637_49 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_5ac1555f3637_49, and_assoc]
example : (check_5ac1555f3637_49 false false false false false false false false, check_5ac1555f3637_49 false false false false false false false true, check_5ac1555f3637_49 true false false false false false false false) =
    (false, true, true) := by decide

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文
第五十八条　房地产开发企业有下列情形之一的，由住房城乡建设主管部门责令改正，处一万元以上三万元以下的罚款；拒不改正的，吊销其房地产预售许可证：
（一）违反本条例第十七条规定，未在规定时间内一次性公开全部房源进行预售的；
（二）违反本条例第十八条规定，售房现场未达到标准的；
（三）违反本条例第二十条规定，未按规定确定预售资金监管银行，设立预售资金监管帐户的。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_5ac1555f3637_58 := inBand 1000000 3000000
theorem rule_5ac1555f3637_58 (fen : Nat) :
    check_5ac1555f3637_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_5ac1555f3637_58 999999, check_5ac1555f3637_58 1000000, check_5ac1555f3637_58 3000000, check_5ac1555f3637_58 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文
第六十一条　违反本条例第二十七条规定，房地产开发企业或者其委托的房地产中介服务机构采取返本销售或者变相返本销售的方式销售房屋的；或者采取售后包租或者变相售后包租的方式销售未竣工房屋的，由住房城乡建设主管部门责令改正，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_5ac1555f3637_61 := inBand 1000000 10000000
theorem rule_5ac1555f3637_61 (fen : Nat) :
    check_5ac1555f3637_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_5ac1555f3637_61 999999, check_5ac1555f3637_61 1000000, check_5ac1555f3637_61 10000000, check_5ac1555f3637_61 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文
第六十二条　房地产开发企业有下列行为之一的，由住房城乡建设主管部门处已收转让价款一倍以下的罚款：
（一）将已经办理合同登记备案的商品房再出售给他人；
（二）未明示商品房已设定抵押的事实而将已办理抵押登记的商品房出售给他人；
（三）将已经预售的商品房设定抵押的。
任一情形 · 「房地产开发企业有下列行为之一的，由住房城乡建设主管部门处已收转让价款一倍以下的罚款：」
-/
def check_5ac1555f3637_62 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_5ac1555f3637_62 (x1 x2 x3 : Bool) :
    check_5ac1555f3637_62 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_5ac1555f3637_62, and_assoc]
example : (check_5ac1555f3637_62 false false false, check_5ac1555f3637_62 false false true, check_5ac1555f3637_62 true false false) =
    (false, true, true) := by decide

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文
第六十五条　违反本条例第四十五条、第四十七条规定，由住房城乡建设主管部门责令其限期改正，可并处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_5ac1555f3637_65 := inBand 1000000 3000000
theorem rule_5ac1555f3637_65 (fen : Nat) :
    check_5ac1555f3637_65 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_5ac1555f3637_65 999999, check_5ac1555f3637_65 1000000, check_5ac1555f3637_65 3000000, check_5ac1555f3637_65 3000001) =
    (false, true, true, false) := by decide

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文
第六十六条　违反本条例第四十八条、第四十九条规定的，由住房城乡建设主管部门责令改正，拒不改正的，对单位处五万元以上三十万元以下罚款，对个人处五千元以上三万元以下罚款；情节严重的，对单位处六个月以上两年以下停业整顿，对个人由原注册机关吊销注册证书。
罚款区间 · 「五万元以上三十万元以下罚款」
-/
def check_5ac1555f3637_66 := inBand 5000000 30000000
theorem rule_5ac1555f3637_66 (fen : Nat) :
    check_5ac1555f3637_66 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 25000000 :=
  offset_iff 5000000 30000000 fen (by decide)
example : (check_5ac1555f3637_66 4999999, check_5ac1555f3637_66 5000000, check_5ac1555f3637_66 30000000, check_5ac1555f3637_66 30000001) =
    (false, true, true, false) := by decide

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文
第九条　区县（自治县）司法行政部门应当自受理执业申请之日起二十日内予以审查，并将审查意见和全部申请材料报送市司法行政部门。市司法行政部门应当自收到报送材料之日起十日内予以审核，作出是否准予执业的决定。准予执业的，向申请人颁发法律服务工作者执业证；不准予执业的，向申请人书面说明理由。
日数余量 · 「自治县）司法行政部门应当自受理执业申请之日起二十日内」
-/
def check_6ddbca4bca15_9 := remaining .day 20
theorem rule_6ddbca4bca15_9 (used : Nat) :
    (∃ r : Int, check_6ddbca4bca15_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_6ddbca4bca15_9 .day 19, check_6ddbca4bca15_9 .day 20, check_6ddbca4bca15_9 .day 21, check_6ddbca4bca15_9 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文
第二十九条　区县（自治县）司法行政部门应当自收到申请之日起二十日内予以审查，并将审查意见和全部申请材料报送市司法行政部门。市司法行政部门应当自收到报送材料之日起十日内予以审核，作出是否准予执业的决定。符合条件的，准予执业，并颁发基层法律服务所执业证书；不准予执业的，向申请人书面说明理由。
日数余量 · 「自治县）司法行政部门应当自收到申请之日起二十日内」
-/
def check_6ddbca4bca15_29 := remaining .day 20
theorem rule_6ddbca4bca15_29 (used : Nat) :
    (∃ r : Int, check_6ddbca4bca15_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_6ddbca4bca15_29 .day 19, check_6ddbca4bca15_29 .day 20, check_6ddbca4bca15_29 .day 21, check_6ddbca4bca15_29 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文
第六十七条　违反本条例规定，未按照规定设置监测点位或者采样平台的，由生态环境主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_01c5111672d9_67 := inBand 1000000 5000000
theorem rule_01c5111672d9_67 (fen : Nat) :
    check_01c5111672d9_67 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_01c5111672d9_67 999999, check_01c5111672d9_67 1000000, check_01c5111672d9_67 5000000, check_01c5111672d9_67 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文
第六十八条　违反本条例规定，有关企业事业单位和其他生产经营者不按规定落实应对措施的，由生态环境主管部门处五万元以上五十万元以下罚款；土石方作业、建筑施工单位拒不执行的，由对其扬尘污染防治负有监督管理职责的部门处一万元以上十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_01c5111672d9_68 := inBand 5000000 50000000
theorem rule_01c5111672d9_68 (fen : Nat) :
    check_01c5111672d9_68 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_01c5111672d9_68 4999999, check_01c5111672d9_68 5000000, check_01c5111672d9_68 50000000, check_01c5111672d9_68 50000001) =
    (false, true, true, false) := by decide

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文
第六十九条　违反本条例规定，新建开采高硫分、高灰分煤炭的煤矿，未同步建设配套煤炭洗选设施的，由能源主管部门责令改正，处十万元以上一百万元以下罚款；拒不改正的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_01c5111672d9_69 := inBand 10000000 100000000
theorem rule_01c5111672d9_69 (fen : Nat) :
    check_01c5111672d9_69 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_01c5111672d9_69 9999999, check_01c5111672d9_69 10000000, check_01c5111672d9_69 100000000, check_01c5111672d9_69 100000001) =
    (false, true, true, false) := by decide

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文
第七十条　违反本条例规定，有下列行为之一的，由市场监管部门按照职责责令改正，没收原材料、产品和违法所得，并处货值金额一倍以上五倍以下的罚款：
（一）在禁燃区内销售高污染燃料；
（二）生产、销售不符合标准的机动车船、非道路移动机械用燃料、氮氧化物还原剂；
（三）销售不符合质量标准的煤炭、石油焦；
（四）生产、销售挥发性有机物含量不符合质量标准或者要求的原辅材料和产品。
销售车用燃料未明示燃料质量指标的，由市场监管部门责令改正，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_01c5111672d9_70 := inBand 50000 200000
theorem rule_01c5111672d9_70 (fen : Nat) :
    check_01c5111672d9_70 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_01c5111672d9_70 49999, check_01c5111672d9_70 50000, check_01c5111672d9_70 200000, check_01c5111672d9_70 200001) =
    (false, true, true, false) := by decide

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文
第七十一条　违反本条例规定，从事机动车船、非道路移动机械排放检验的生态环境技术服务机构，未使用符合法律、行政法规规定和国家标准的设施、设备，或者未遵守有关技术规范导致数据失真的，由生态环境主管部门责令改正，没收违法所得，并处二万元以上二十万元以下的罚款；拒不改正的，报经有批准权的人民政府批准，责令停业。
违反本条例规定，前款所列机构在生态环境服务活动中弄虚作假、出具虚假报告的，由生态环境主管部门没收违法所得，并处十万元以上五十万元以下的罚款；情节严重的，并处五十万元以上二百万元以下的罚款，有许可证的吊销许可证，禁止从事上述业务，报经有批准权的人民政府批准，责令停业、关闭。
有前款规定情形的，由生态环境主管部门对直接负责的主管人员和其他直接责任人员处一万元以上五万元以下的罚款，五年内禁止从事前款规定的业务；情节严重的，十年内禁止从事前款规定的业务。
机动车排放检验机构违反本条例规定，擅自终止检验活动，或者经营、参与经营机动车维修业务的，由生态环境主管部门责令限期改正，可以处三千元以上三万元以下罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_01c5111672d9_71 := inBand 2000000 20000000
theorem rule_01c5111672d9_71 (fen : Nat) :
    check_01c5111672d9_71 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_01c5111672d9_71 1999999, check_01c5111672d9_71 2000000, check_01c5111672d9_71 20000000, check_01c5111672d9_71 20000001) =
    (false, true, true, false) := by decide

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文
第七十二条　违反本条例规定，在用机动车排放污染物超过排放标准、排放黑烟或者其他明显可视污染物的，由生态环境主管部门责令限期改正，由公安机关交通管理部门对机动车所有人或者驾驶人暂扣机动车行驶证，处以警告或者一百元以上二百元以下罚款。
违反本条例规定，使用排放不合格的非道路移动机械、铁路内燃机车、船舶，或者在用重型汽车、船舶、非道路移动机械未加装、更换符合要求的排放控制系统或者采取其他有效措施的，由生态环境、海事管理、渔业渔政等部门按照职责分工责令改正，处每辆（艘）五千元的罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_01c5111672d9_72 := inBand 10000 20000
theorem rule_01c5111672d9_72 (fen : Nat) :
    check_01c5111672d9_72 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_01c5111672d9_72 9999, check_01c5111672d9_72 10000, check_01c5111672d9_72 20000, check_01c5111672d9_72 20001) =
    (false, true, true, false) := by decide

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文
第七十四条　违反本条例规定，船舶使用不符合标准或者要求的燃料的，由海事管理机构、渔业渔政主管部门按照职责责令改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_01c5111672d9_74 := inBand 1000000 10000000
theorem rule_01c5111672d9_74 (fen : Nat) :
    check_01c5111672d9_74 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_01c5111672d9_74 999999, check_01c5111672d9_74 1000000, check_01c5111672d9_74 10000000, check_01c5111672d9_74 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文
第七十六条　违反本条例规定，施工单位未在施工工地出入口的显著位置公示有关信息的，由对本工程负有监督管理职责的主管部门责令改正，处二千元以上一万元以下罚款。
违反本条例规定，施工单位未落实相关扬尘污染防治措施的，由相关主管部门按照各自职责责令改正，对单位处一万元以上十万元以下罚款，对单位主要责任人处五千元以上五万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_01c5111672d9_76 := inBand 200000 1000000
theorem rule_01c5111672d9_76 (fen : Nat) :
    check_01c5111672d9_76 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_01c5111672d9_76 199999, check_01c5111672d9_76 200000, check_01c5111672d9_76 1000000, check_01c5111672d9_76 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文
第七十八条　违反本条例规定，运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆和船舶，未采取密闭或者其他措施防止物料遗撒，或者未按照规定的时间、区域和线路行驶的，由城市管理、交通主管部门、海事管理机构按照职责分工责令改正，对机动车、船舶所有人或者驾驶人处二千元以上二万元以下罚款；拒不改正的，不得上路行驶。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_01c5111672d9_78 := inBand 200000 2000000
theorem rule_01c5111672d9_78 (fen : Nat) :
    check_01c5111672d9_78 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_01c5111672d9_78 199999, check_01c5111672d9_78 200000, check_01c5111672d9_78 2000000, check_01c5111672d9_78 2000001) =
    (false, true, true, false) := by decide

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文
第七十九条　违反本条例规定，露天堆场、仓库、消纳场、填埋场未采取措施防治扬尘污染的，由生态环境主管部门或者其他负有环境保护监督管理职责的部门责令改正，处一万元以上十万元以下罚款；逾期未改正的，责令停业整治或者停工整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_01c5111672d9_79 := inBand 1000000 10000000
theorem rule_01c5111672d9_79 (fen : Nat) :
    check_01c5111672d9_79 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_01c5111672d9_79 999999, check_01c5111672d9_79 1000000, check_01c5111672d9_79 10000000, check_01c5111672d9_79 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文
第八十一条　违反本条例规定，现场搅拌混凝土的，由住房城乡建设部门责令改正，处五千元以上二万元以下罚款；逾期未改正的，责令停工整顿。
违反本条例规定，现有混凝土搅拌站未采取扬尘污染防治措施或者扬尘污染防治措施达不到环境保护控尘要求的，由生态环境主管部门责令改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_01c5111672d9_81 := inBand 500000 2000000
theorem rule_01c5111672d9_81 (fen : Nat) :
    check_01c5111672d9_81 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_01c5111672d9_81 499999, check_01c5111672d9_81 500000, check_01c5111672d9_81 2000000, check_01c5111672d9_81 2000001) =
    (false, true, true, false) := by decide

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文
第八十二条　违反本条例规定，排放油烟、异味、废气的餐饮服务业、加工服务业等经营者未安装油烟净化等污染防治设施，未保持正常使用油烟净化等污染防治设施，或者未采取其他油烟净化措施，致使超过排放标准排放油烟污染物的，由生态环境主管部门责令改正，处五千元以上五万元以下罚款；拒不改正的，责令停业整治。
违反本条例规定，从事服装干洗和机动车维修等服务活动，未设置异味和废气处理装置等污染防治设施并保持正常使用的，由生态环境主管部门责令改正，处二千元以上二万元以下的罚款；拒不改正的，责令停业整治。
在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务、加工服务、服装干洗和机动车维修等项目的，由生态环境主管部门责令改正；拒不改正的，责令关闭，并处一万元以上十万元以下罚款。
在当地人民政府禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地的，由城市管理部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下罚款；拒不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_01c5111672d9_82 := inBand 500000 5000000
theorem rule_01c5111672d9_82 (fen : Nat) :
    check_01c5111672d9_82 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_01c5111672d9_82 499999, check_01c5111672d9_82 500000, check_01c5111672d9_82 5000000, check_01c5111672d9_82 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文
第八十三条　违反本条例规定，在本市城市建成区、人口集中区域和其他依法需要特殊保护的区域内焚烧垃圾或者在城市建成区禁止焚烧的区域和时段，露天焚烧秸秆、落叶等产生烟尘污染的物质的，由城市管理部门责令改正，可以处五百元以上二千元以下罚款。
在城市建成区以外的禁止焚烧区域和时段露天焚烧秸秆、落叶等产生烟尘污染的物质的，由农业农村主管部门责令改正，可以处五百元以上二千元以下罚款。
违反本条例规定，在本市城市建成区、人口集中区域和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革以及其他产生有毒有害烟尘和恶臭气体的物质的，由生态环境主管部门责令改正，对单位处一万元以上十万元以下罚款，对个人处五百元以上二千元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_01c5111672d9_83 := inBand 1000000 10000000
theorem rule_01c5111672d9_83 (fen : Nat) :
    check_01c5111672d9_83 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_01c5111672d9_83 999999, check_01c5111672d9_83 1000000, check_01c5111672d9_83 10000000, check_01c5111672d9_83 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市大综合一体化行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193999e47e526e1
原文
第二十七条　本条例自2024年12月15日起施行。
施行日 · 「本条例自2024年12月15日起施行。」
-/
def check_e4b13ef22c8d_27 := reached 20241215
theorem rule_e4b13ef22c8d_27 (d : Nat) (h : check_e4b13ef22c8d_27 d) (later : Nat) (le : d ≤ later) :
    check_e4b13ef22c8d_27 later := reached_later h le
example : ¬ check_e4b13ef22c8d_27 20241214 ∧ check_e4b13ef22c8d_27 20241215 := by
  unfold check_e4b13ef22c8d_27 reached
  decide

/- 《重庆市大足石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c3a374ae132a
原文
第十八条　大足石刻建设控制地带内，禁止下列行为：
（一）损坏旅游基础设施、安全设施或者文物保护设施；
（二）挖坡、挖沟、取石、取土；
（三）从事经营性畜禽养殖；
（四）在店铺门面外堆放物品、材料；
（五）在非指定地点堆放、扔倒或者焚烧垃圾；
（六）法律、法规禁止的其他行为。
禁止行为 · 「大足石刻建设控制地带内，禁止下列行为：」
-/
def check_b84bd87824c1_18 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b84bd87824c1_18 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b84bd87824c1_18 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b84bd87824c1_18, and_assoc]
example : (check_b84bd87824c1_18 false false false false false false, check_b84bd87824c1_18 false false false false false true, check_b84bd87824c1_18 true false false false false false) =
    (false, true, true) := by decide

/- 《重庆市大足石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c3a374ae132a
原文
第三十一条　违反本条例规定，在大足石刻保护范围或者建设控制地带内有下列行为之一的，责令改正，可以处二千元以上一万元以下的罚款：
（一）损坏旅游基础设施、安全设施或者文物保护设施的；
（二）挖坡、挖沟、取石、取土；
（三）从事经营性畜禽养殖；
（四）在店铺门面外堆放物品、材料；
（五）在非指定地点堆放、扔倒或者焚烧垃圾。
前款第二项挖坡、挖沟、取石、取土造成景观、植被和地形地貌破坏的，依照《风景名胜区条例》的规定处理；第三项从事经营性畜禽养殖达到畜禽养殖场、养殖小区规模标准的，依照《畜禽规模养殖污染防治条例》的规定处理。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_b84bd87824c1_31 := inBand 200000 1000000
theorem rule_b84bd87824c1_31 (fen : Nat) :
    check_b84bd87824c1_31 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_b84bd87824c1_31 199999, check_b84bd87824c1_31 200000, check_b84bd87824c1_31 1000000, check_b84bd87824c1_31 1000001) =
    (false, true, true, false) := by decide

/- 《重庆市大足石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c3a374ae132a
原文
第三十二条　违反本条例规定，在大足石刻保护范围内有下列行为的，按照下列规定予以处罚：
（一）燃放烟花爆竹的，责令停止燃放，处一百元以上两百元以下罚款；情节严重的，处两百元以上五百元以下罚款；
（二）在非指定地点燃烧香蜡纸烛的，责令改正；情节严重的，处二百元以上一千元以下罚款；
（三）打井、修渠的，责令改正，处二千元以上一万元以下罚款；属于经营性活动的，并处责令停产停业；
（四）在无吸烟标志区域内吸烟或者在禁止闪光标志区域内闪光拍摄的，责令改正；情节严重的，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上两百元以下罚款」
-/
def check_b84bd87824c1_32 := inBand 10000 20000
theorem rule_b84bd87824c1_32 (fen : Nat) :
    check_b84bd87824c1_32 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_b84bd87824c1_32 9999, check_b84bd87824c1_32 10000, check_b84bd87824c1_32 20000, check_b84bd87824c1_32 20001) =
    (false, true, true, false) := by decide

/- 《重庆市大足石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c3a374ae132a
原文
第三十三条　违反本条例规定，在大足石刻保护范围和建设控制地带内从事生产经营活动，未遵守大足石刻保护管理统一规划，造成与大足石刻整体风貌不相协调的，责令改正；拒不改正的，处五千元以上两万元以下罚款；情节严重的，责令停产停业。
罚款区间 · 「五千元以上两万元以下罚款」
-/
def check_b84bd87824c1_33 := inBand 500000 2000000
theorem rule_b84bd87824c1_33 (fen : Nat) :
    check_b84bd87824c1_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_b84bd87824c1_33 499999, check_b84bd87824c1_33 500000, check_b84bd87824c1_33 2000000, check_b84bd87824c1_33 2000001) =
    (false, true, true, false) := by decide

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文
第二十一条　取得天然气经营许可，应当具备下列条件：
（一）依法注册的企业；
（二）符合天然气发展规划要求；
（三）有符合国家标准的天然气气源和天然气设施；
（四）有固定的经营场所、完善的管理制度和健全的经营方案；
（五）企业的主要负责人、安全生产管理人员以及运行、维护和抢修人员经专业培训并考核合格；
（六）法律、法规规定的其他条件。
全部条件 · 「取得天然气经营许可，应当具备下列条件：」
-/
def check_bb459f0b56b4_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_bb459f0b56b4_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_bb459f0b56b4_21 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_bb459f0b56b4_21, and_assoc]
example : (check_bb459f0b56b4_21 true true true true true true, check_bb459f0b56b4_21 true true true true true false, check_bb459f0b56b4_21 false true true true true true) =
    (true, false, false) := by decide

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文
第三十四条　天然气经营企业不得有下列行为：
（一）拒绝向天然气管网覆盖范围内符合用气条件的单位或者个人供气；
（二）倒卖、抵押、出租、出借、转让、涂改天然气经营许可证；
（三）未履行必要告知义务擅自停止供气、调整供气量，或者未经审批擅自停业或者歇业；
（四）向未取得天然气经营许可的单位或者个人提供用于经营的天然气；
（五）在不具备安全条件的场所储存天然气；
（六）要求天然气用户购买其指定的产品或者接受其提供的服务；
（七）冒用其他企业名称或者标识从事天然气经营、服务活动；
（八）超出天然气经营许可证上载明的经营区域（站）从事天然气经营活动；
（九）危及公共安全或者损害用户利益的其他行为。
禁止行为 · 「天然气经营企业不得有下列行为：」
-/
def check_bb459f0b56b4_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_bb459f0b56b4_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_bb459f0b56b4_34 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_bb459f0b56b4_34, and_assoc]
example : (check_bb459f0b56b4_34 false false false false false false false false false, check_bb459f0b56b4_34 false false false false false false false false true, check_bb459f0b56b4_34 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文
第三十九条　天然气用户及相关单位和个人不得有下列行为：
（一）擅自操作公用天然气阀门；
（二）将天然气管道作为负重支架或者接地引线；
（三）安装、使用不符合气源要求的天然气燃烧器具；
（四）擅自安装、改装、拆除户内天然气设施和天然气计量器具；
（五）在不具备安全条件的场所使用、储存天然气；
（六）盗用天然气；
（七）转供天然气或者擅自改变天然气用途；
（八）危及自身安全和公共安全的其他用气行为。
禁止行为 · 「天然气用户及相关单位和个人不得有下列行为：」
-/
def check_bb459f0b56b4_39 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_bb459f0b56b4_39 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_bb459f0b56b4_39 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_bb459f0b56b4_39, and_assoc]
example : (check_bb459f0b56b4_39 false false false false false false false false, check_bb459f0b56b4_39 false false false false false false false true, check_bb459f0b56b4_39 true false false false false false false false) =
    (false, true, true) := by decide

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文
第四十四条　天然气用户在安装、改装天然气设施完成后，应当向管道天然气经营企业申请通气验收，管道天然气经营企业应当自收到申请之日起五个工作日内进行通气验收。验收合格后方可通气；未经验收或者验收不合格的，禁止通气。
通气验收不得向天然气用户收取费用。
天然气经营企业对首次安装天然气设施用户通气验收合格的，应当在天然气计量器具上或者靠近天然气燃烧器具的位置张贴安全须知和抢险电话，并告知相关安全注意事项。
工作日数余量 · 「自收到申请之日起五个工作日内」
-/
def check_bb459f0b56b4_44 := remaining .workday 5
theorem rule_bb459f0b56b4_44 (used : Nat) :
    (∃ r : Int, check_bb459f0b56b4_44 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_bb459f0b56b4_44 .workday 4, check_bb459f0b56b4_44 .workday 5, check_bb459f0b56b4_44 .workday 6, check_bb459f0b56b4_44 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文
第五十四条　天然气管理部门应当建立投诉、举报制度，公开举报电话、通信地址和电子邮箱，受理投诉、举报。
天然气管理部门对受理的举报或者投诉应当在三十日内作出处理，并回复投诉人、举报人。情况复杂的，应当在六十日内作出处理并回复。
日数余量 · 「三十日内」
-/
def check_bb459f0b56b4_54 := remaining .day 30
theorem rule_bb459f0b56b4_54 (used : Nat) :
    (∃ r : Int, check_bb459f0b56b4_54 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_bb459f0b56b4_54 .day 29, check_bb459f0b56b4_54 .day 30, check_bb459f0b56b4_54 .day 31, check_bb459f0b56b4_54 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文
第五十六条　违反本条例规定，未取得天然气经营许可证从事天然气经营活动的，由天然气管理部门责令停止违法行为，处五万元以上五十万元以下罚款；有违法所得的，没收违法所得。
违反本条例规定，天然气经营企业不按照天然气经营许可证的规定从事天然气经营活动的，由天然气管理部门责令限期改正，处三万元以上二十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销天然气经营许可证。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_bb459f0b56b4_56 := inBand 5000000 50000000
theorem rule_bb459f0b56b4_56 (fen : Nat) :
    check_bb459f0b56b4_56 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_bb459f0b56b4_56 4999999, check_bb459f0b56b4_56 5000000, check_bb459f0b56b4_56 50000000, check_bb459f0b56b4_56 50000001) =
    (false, true, true, false) := by decide

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文
第五十七条　违反本条例规定，天然气经营企业有下列行为之一的，由天然气管理部门责令改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销天然气经营许可证：
（一）不具备符合国家规定的储气能力，或者未按照规定承担小时调峰供气责任的；
（二）转让、出租特许经营权或者将特许经营权交与其他单位或者个人经营的；
（三）未按照规定向天然气管理部门申请变更或者重新申请天然气经营许可的；
（四）未按照规定向天然气管理部门报送天然气管网设施现状图、储气设施基本情况、月度经营信息或者企业年度报告的；
（五）非因天然气用户原因，未按照规定时间进行通气验收的；
（六）非因居民用户原因，超过两年未对居民用户开展入户安全检查的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_bb459f0b56b4_57 := inBand 1000000 10000000
theorem rule_bb459f0b56b4_57 (fen : Nat) :
    check_bb459f0b56b4_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_bb459f0b56b4_57 999999, check_bb459f0b56b4_57 1000000, check_bb459f0b56b4_57 10000000, check_bb459f0b56b4_57 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文
第五十八条　违反本条例第二十九条第一款规定，天然气经营企业未按照国家《燃气服务导则》提供服务的，由天然气管理部门责令改正，可以处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_bb459f0b56b4_58 := inBand 1000000 5000000
theorem rule_bb459f0b56b4_58 (fen : Nat) :
    check_bb459f0b56b4_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_bb459f0b56b4_58 999999, check_bb459f0b56b4_58 1000000, check_bb459f0b56b4_58 5000000, check_bb459f0b56b4_58 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文
第五十九条　违反本条例规定，天然气供应企业有下列行为之一的，由天然气管理部门责令改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得：
（一）未按照规定储备天然气，承担季节（月）调峰供气责任的；
（二）发现可能发生天然气供应严重短缺、供应中断等突发事件时，未按照规定通知天然气经营企业，或者报告天然气管理部门的；
（三）在具备服务能力且符合安全运营的情况下，拒绝为符合条件的天然气经营企业提供服务或者提出不合理要求的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_bb459f0b56b4_59 := inBand 1000000 10000000
theorem rule_bb459f0b56b4_59 (fen : Nat) :
    check_bb459f0b56b4_59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_bb459f0b56b4_59 999999, check_bb459f0b56b4_59 1000000, check_bb459f0b56b4_59 10000000, check_bb459f0b56b4_59 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文
第六十条　违反本条例规定，天然气用户有下列行为之一的，由天然气管理部门责令限期改正；逾期未改正的，对天然气单位用户处一万元以上十万元以下罚款，对天然气居民用户处两百元以上一千元以下罚款：
（一）无正当理由拒绝入户安全检查的；
（二）未及时整改户内安全隐患的；
（三）委托不符合条件的人员安装、维修天然气燃烧器具的；
（四）在地下室、半地下室和其他通风不良的用气场所，未按照规定设置天然气泄漏报警装置、安全自闭阀、通风等安全设施的。
不符合条件的人员擅自安装、维修天然气燃烧器具的，由天然气管理部门给予警告，并处一千元以上五千元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_bb459f0b56b4_60 := inBand 1000000 10000000
theorem rule_bb459f0b56b4_60 (fen : Nat) :
    check_bb459f0b56b4_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_bb459f0b56b4_60 999999, check_bb459f0b56b4_60 1000000, check_bb459f0b56b4_60 10000000, check_bb459f0b56b4_60 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文
第六十一条　违反本条例规定，实施下列危害天然气设施行为之一的，由天然气管理部门责令限期改正，恢复原状或者采取其他补救措施，对单位处五万元以上十万元以下罚款，对个人处五千元以上五万元以下罚款：
（一）盗窃、哄抢天然气设施的；
（二）向天然气设施倾倒、排放腐蚀性物质的；
（三）在天然气管道穿越河流的标志区域内抛锚或者进行危及天然气管道安全的作业的；
（四）移动、覆盖、涂改、拆除、损坏天然气设施保护装置的。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_bb459f0b56b4_61 := inBand 5000000 10000000
theorem rule_bb459f0b56b4_61 (fen : Nat) :
    check_bb459f0b56b4_61 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_bb459f0b56b4_61 4999999, check_bb459f0b56b4_61 5000000, check_bb459f0b56b4_61 10000000, check_bb459f0b56b4_61 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文
第二十一条　单位与职工终止、解除劳动关系后，应当及时为失业人员办理终止或解除劳动关系的证明，书面告知其按照有关规定办理失业登记和享受失业保险待遇的权利，并将失业人员的名单及档案自终止或者解除劳动关系之日起七个工作日内送失业人员户口所在区县（自治县）失业保险经办机构审查。区县（自治县）失业保险经办机构应于收到失业人员有关材料之日起七个工作日内书面答复单位能否享受失业保险待遇。
失业人员自原单位签发有关证件之日起六十日内，到户口所在区县（自治县）失业保险经办机构办理失业登记和申领失业保险金手续。
工作日数余量 · 「自终止或者解除劳动关系之日起七个工作日内」
-/
def check_e06597f54209_21 := remaining .workday 7
theorem rule_e06597f54209_21 (used : Nat) :
    (∃ r : Int, check_e06597f54209_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_e06597f54209_21 .workday 6, check_e06597f54209_21 .workday 7, check_e06597f54209_21 .workday 8, check_e06597f54209_21 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文
第三十一条　单位未按规定办理单位和职工失业保险登记、申报缴纳失业保险费基数的，由县级以上人力资源和社会保障行政部门责令限期改正，情节严重的，对直接负责的主管人员和其他直接责任人员各处一千元以上五千元以下罚款；情节特别严重的，对直接负责的主管人员和其他直接责任人员各处五千元以上一万元以下罚款；造成失业人员失业保险待遇损失的，由单位负责赔偿。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_e06597f54209_31 := inBand 100000 500000
theorem rule_e06597f54209_31 (fen : Nat) :
    check_e06597f54209_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_e06597f54209_31 99999, check_e06597f54209_31 100000, check_e06597f54209_31 500000, check_e06597f54209_31 500001) =
    (false, true, true, false) := by decide

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文
第三十二条　违反本条例，有下列情形之一的，由县级以上劳动保障行政部门责令限期改正，情节严重的，对直接负责的主管人员和其他直接责任人员各处五百元以上两千元以下罚款；造成失业人员失业保险待遇损失的，由单位负责赔偿:
（一）单位未按规定告知失业人员应当享受的失业保险待遇、为失业人员出具终止或解除劳动关系证明，或者不在规定期限内提交失业人员名单、档案的；
（二）单位不为职工办理跨统筹地区迁移参保关系转移手续的；
（三）单位拒不提供办理失业保险登记、缴费基数的资料的。
罚款区间 · 「五百元以上两千元以下罚款」
-/
def check_e06597f54209_32 := inBand 50000 200000
theorem rule_e06597f54209_32 (fen : Nat) :
    check_e06597f54209_32 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_e06597f54209_32 49999, check_e06597f54209_32 50000, check_e06597f54209_32 200000, check_e06597f54209_32 200001) =
    (false, true, true, false) := by decide

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文
第三十三条　单位没有按时足额缴纳和代扣、代缴失业保险费，由地方税务机关责令其限期缴纳，从欠缴之日起，按日加收欠缴额万分之五的滞纳金，但滞纳金不得超过欠款本金，并可对直接负责的主管人员和其他直接责任人员各处五千元以上二万元以下罚款；逾期仍不缴纳的，地方税务机关可以申请人民法院强制执行。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_e06597f54209_33 := inBand 500000 2000000
theorem rule_e06597f54209_33 (fen : Nat) :
    check_e06597f54209_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_e06597f54209_33 499999, check_e06597f54209_33 500000, check_e06597f54209_33 2000000, check_e06597f54209_33 2000001) =
    (false, true, true, false) := by decide

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文
第五十八条　本条例自2008年12月1日起施行。
施行日 · 「本条例自2008年12月1日起施行。」
-/
def check_9d665c54bbbc_58 := reached 20081201
theorem rule_9d665c54bbbc_58 (d : Nat) (h : check_9d665c54bbbc_58 d) (later : Nat) (le : d ≤ later) :
    check_9d665c54bbbc_58 later := reached_later h le
example : ¬ check_9d665c54bbbc_58 20081130 ∧ check_9d665c54bbbc_58 20081201 := by
  unfold check_9d665c54bbbc_58 reached
  decide

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文
第五十九条　生产经营单位违反本条例第十八条规定，未按照规定设置安全生产管理机构、配备安全生产管理人员的，由负有安全生产监督管理职责的部门责令限期改正，处十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_a76a38920ba6_59 := inBand 10000000 20000000
theorem rule_a76a38920ba6_59 (fen : Nat) :
    check_a76a38920ba6_59 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_a76a38920ba6_59 9999999, check_a76a38920ba6_59 10000000, check_a76a38920ba6_59 20000000, check_a76a38920ba6_59 20000001) =
    (false, true, true, false) := by decide

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文
第六十二条　发生生产安全事故，对负有责任的生产经营单位除要求其依法承担相应的赔偿等责任外，由应急管理部门依照下列规定处以罚款：
（一）发生一般事故的，处三十万元以上一百万元以下的罚款；
（二）发生较大事故的，处一百万元以上二百万元以下的罚款；
（三）发生重大事故的，处二百万元以上一千万元以下的罚款；
（四）发生特别重大事故的，处一千万元以上二千万元以下的罚款。
发生生产安全事故，有下列情节特别严重、影响特别恶劣的情形之一的，应急管理部门可以按照前款罚款数额的二倍以上五倍以下对负有责任的生产经营单位处以罚款：
（一）强令他人违章冒险作业，或者明知存在重大事故隐患而不排除，仍冒险组织作业的；
（二）关闭、破坏直接关系生产安全的监控、报警、防护、救生设备、设施，或者篡改、隐瞒、销毁其相关数据、信息的；
（三）因存在重大事故隐患被依法责令停产停业、停止施工、停止使用有关设备、设施、场所或者立即采取排除危险的整改措施，而拒不执行的；
（四）涉及安全生产的事项未经依法批准或者许可，擅自从事矿山开采、金属冶炼、建筑施工，以及危险物品生产、经营、储存等高度危险的生产作业活动，或者未依法取得有关证照尚在从事生产经营活动的；
（五）拒绝、阻碍行政执法的；
（六）其他情节特别严重、影响特别恶劣的情形。
发生生产安全事故，构成犯罪的，依法追究刑事责任。
罚款区间 · 「三十万元以上一百万元以下的罚款」
-/
def check_a76a38920ba6_62 := inBand 30000000 100000000
theorem rule_a76a38920ba6_62 (fen : Nat) :
    check_a76a38920ba6_62 fen = true ↔ 30000000 ≤ fen ∧ fen - 30000000 ≤ 70000000 :=
  offset_iff 30000000 100000000 fen (by decide)
example : (check_a76a38920ba6_62 29999999, check_a76a38920ba6_62 30000000, check_a76a38920ba6_62 100000000, check_a76a38920ba6_62 100000001) =
    (false, true, true, false) := by decide

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文
第六十七条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_a76a38920ba6_67 := reached 20240701
theorem rule_a76a38920ba6_67 (d : Nat) (h : check_a76a38920ba6_67 d) (later : Nat) (le : d ≤ later) :
    check_a76a38920ba6_67 later := reached_later h le
example : ¬ check_a76a38920ba6_67 20240630 ∧ check_a76a38920ba6_67 20240701 := by
  unfold check_a76a38920ba6_67 reached
  decide

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文
第七十六条　本办法自2026年3月1日起施行。
施行日 · 「本办法自2026年3月1日起施行。」
-/
def check_a75e051f3c19_76 := reached 20260301
theorem rule_a75e051f3c19_76 (d : Nat) (h : check_a75e051f3c19_76 d) (later : Nat) (le : d ≤ later) :
    check_a75e051f3c19_76 later := reached_later h le
example : ¬ check_a75e051f3c19_76 20260228 ∧ check_a75e051f3c19_76 20260301 := by
  unfold check_a75e051f3c19_76 reached
  decide

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文
第三十一条　对于公布的选民名单有不同意见的，可以在选民名单公布之日起五日内向选举委员会提出申诉。选举委员会对申诉意见，应当在三日内作出处理决定。申诉人如果对处理决定不服，可以在选举日的五日以前向选区所在地的基层人民法院起诉，人民法院应当在选举日以前作出判决。人民法院的判决为最后决定。
日数余量 · 「五日内」
-/
def check_2a1150c521ab_31 := remaining .day 5
theorem rule_2a1150c521ab_31 (used : Nat) :
    (∃ r : Int, check_2a1150c521ab_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_2a1150c521ab_31 .day 4, check_2a1150c521ab_31 .day 5, check_2a1150c521ab_31 .day 6, check_2a1150c521ab_31 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文
第五十三条　本办法自2020年8月 1日起施行。
施行日 · 「本办法自2020年8月1日起施行。」
-/
def check_e5e70d0fa486_53 := reached 20200801
theorem rule_e5e70d0fa486_53 (d : Nat) (h : check_e5e70d0fa486_53 d) (later : Nat) (le : d ≤ later) :
    check_e5e70d0fa486_53 later := reached_later h le
example : ¬ check_e5e70d0fa486_53 20200731 ∧ check_e5e70d0fa486_53 20200801 := by
  unfold check_e5e70d0fa486_53 reached
  decide

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文
第十二条　以家庭承包方式承包土地，承包期内，发包方不得收回承包地。有下列情形之一的，发包方依法收回承包地：
（一）耕地、草地农村承包经营户内家庭成员全部死亡的；
（二）林地农村承包经营户内家庭成员全部死亡且无继承人的；
（三）农村承包经营户内家庭成员全部丧失中华人民共和国国籍的；
（四）农村承包经营户家庭成员全部迁入其他集体经济组织落户并取得承包地的；
（五）农村承包经营户内家庭成员全部自愿书面申请放弃承包土地的；
（六）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，发包方依法收回承包地：」
-/
def check_209bd84f4ce5_12 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_209bd84f4ce5_12 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_209bd84f4ce5_12 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_209bd84f4ce5_12, and_assoc]
example : (check_209bd84f4ce5_12 false false false false false false, check_209bd84f4ce5_12 false false false false false true, check_209bd84f4ce5_12 true false false false false false) =
    (false, true, true) := by decide

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文
第十八条　经发包方同意，承包方可以将全部或者部分的土地承包经营权转让给本集体经济组织的其他农户。发包方应当在收到承包方的书面申请后十五日内书面答复，签署意见、加盖印章；逾期不答复的，视为同意。
日数余量 · 「十五日内」
-/
def check_209bd84f4ce5_18 := remaining .day 15
theorem rule_209bd84f4ce5_18 (used : Nat) :
    (∃ r : Int, check_209bd84f4ce5_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_209bd84f4ce5_18 .day 14, check_209bd84f4ce5_18 .day 15, check_209bd84f4ce5_18 .day 16, check_209bd84f4ce5_18 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文
第三十一条　发包方有下列行为之一的，应当承担停止侵害、排除妨碍、消除危险、返还财产、恢复原状、赔偿损失等民事责任：
（一）干涉承包方依法享有的生产经营自主权；
（二）违法收回、调整承包地；
（三）强迫或者阻碍承包方进行土地承包经营权的互换、转让或者土地经营权流转；
（四）假借少数服从多数强迫承包方放弃或者变更土地承包经营权；
（五）剥夺、侵害妇女依法享有的土地承包经营权；
（六）其他侵害土地承包经营权的行为。
任一情形 · 「发包方有下列行为之一的，应当承担停止侵害、排除妨碍、消除危险、返还财产、恢复原状、赔偿损失等民事责任：」
-/
def check_209bd84f4ce5_31 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_209bd84f4ce5_31 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_209bd84f4ce5_31 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_209bd84f4ce5_31, and_assoc]
example : (check_209bd84f4ce5_31 false false false false false false, check_209bd84f4ce5_31 false false false false false true, check_209bd84f4ce5_31 true false false false false false) =
    (false, true, true) := by decide

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文
第三十二条　土地经营权人擅自改变土地的农业用途、弃耕抛荒连续两年以上、给土地造成严重损害或者严重破坏土地生态环境，发包方可以催告承包方解除土地经营权流转合同。
承包方自收到催告后十五日内未解除的，发包方有权要求终止土地经营权流转合同。
承包方、土地经营权人给承包地造成严重损害的，发包方有权制止，并有权请求侵权人承担恢复原状、赔偿损失等民事责任。
日数余量 · 「十五日内」
-/
def check_209bd84f4ce5_32 := remaining .day 15
theorem rule_209bd84f4ce5_32 (used : Nat) :
    (∃ r : Int, check_209bd84f4ce5_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_209bd84f4ce5_32 .day 14, check_209bd84f4ce5_32 .day 15, check_209bd84f4ce5_32 .day 16, check_209bd84f4ce5_32 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ba5826b5657d
原文
第三十四条　本办法自2022年9月1日起施行。
施行日 · 「本办法自2022年9月1日起施行。」
-/
def check_e7d876fb22de_34 := reached 20220901
theorem rule_e7d876fb22de_34 (d : Nat) (h : check_e7d876fb22de_34 d) (later : Nat) (le : d ≤ later) :
    check_e7d876fb22de_34 later := reached_later h le
example : ¬ check_e7d876fb22de_34 20220831 ∧ check_e7d876fb22de_34 20220901 := by
  unfold check_e7d876fb22de_34 reached
  decide

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文
第二十六条　家庭暴力情节较轻，依法不给予治安管理处罚的，由公安机关对加害人给予批评教育或者出具告诫书。
有下列情形之一的，应当出具告诫书：
（一）未取得受害人谅解的；
（二）对未成年人、老年人、残疾人、孕期和哺乳期的妇女、终止妊娠六个月内的妇女、重病患者实施家庭暴力的；
（三）事实清楚，加害人拒不接受批评教育的；
（四）因实施家庭暴力曾被公安机关给予批评教育的；
（五）其他依法应当出具告诫书的情形。
任一情形 · 「有下列情形之一的，应当出具告诫书：」
-/
def check_dc0456dfb0b0_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_dc0456dfb0b0_26 (x1 x2 x3 x4 x5 : Bool) :
    check_dc0456dfb0b0_26 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_dc0456dfb0b0_26, and_assoc]
example : (check_dc0456dfb0b0_26 false false false false false, check_dc0456dfb0b0_26 false false false false true, check_dc0456dfb0b0_26 true false false false false) =
    (false, true, true) := by decide

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文
第六十二条　特定问题调查一般应当在调查委员会成立之日起六十日内完成，涉及重大复杂问题的，经主任会议决定，可以延长三十日。
日数余量 · 「六十日内」
-/
def check_5da8a2c44507_62 := remaining .day 60
theorem rule_5da8a2c44507_62 (used : Nat) :
    (∃ r : Int, check_5da8a2c44507_62 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_5da8a2c44507_62 .day 59, check_5da8a2c44507_62 .day 60, check_5da8a2c44507_62 .day 61, check_5da8a2c44507_62 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文
第七十三条　人民政府、监察委员会、人民法院或者人民检察院应当将审议意见的研究处理情况，由其办事机构送交人大有关专门委员会和常委会有关工作机构征求意见，并在审议意见规定的期限内向人大常委会提出研究处理情况报告，由人大常委会办公厅（室）发送人大常委会组成人员。
向人大常委会提出的研究处理情况报告应当对照人大常委会组成人员的审议意见梳理问题，形成问题清单，提出处理措施，重点说明研究处理的方案、过程、内容以及其他需要说明的问题。人大有关专门委员会和常委会有关工作机构可以对研究处理情况报告提出审查意见，印发人大常委会会议。
对审议意见研究处理情况不满意的，市人大常委会组成人员五人以上书面联名，区县（自治县）人大常委会组成人员三人以上书面联名，可以建议本级人大常委会会议对人民政府、监察委员会、人民法院或者人民检察院的研究处理情况报告进行表决，由主任会议决定是否提请人大常委会会议表决。经表决未获人大常委会全体组成人员过半数通过的，由人民政府、监察委员会、人民法院或者人民检察院重新研究处理，并在六十日内重新向人大常委会提交研究处理情况报告。
日数余量 · 「六十日内」
-/
def check_5da8a2c44507_73 := remaining .day 60
theorem rule_5da8a2c44507_73 (used : Nat) :
    (∃ r : Int, check_5da8a2c44507_73 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_5da8a2c44507_73 .day 59, check_5da8a2c44507_73 .day 60, check_5da8a2c44507_73 .day 61, check_5da8a2c44507_73 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文
第八十六条　违反本办法规定，被监督的国家机关及其工作人员有下列行为之一，由有权机关依法追究其责任：
（一）拒绝或者不按照法定时间送交专项工作报告的；
（二）不按照本办法规定研究处理人大常委会审议意见或者不在规定期限内报告决议、决定执行情况的；
（三）不执行上级和本级人民代表大会及其常务委员会决议、决定的；
（四）阻碍、干扰执法检查和特定问题调查的；
（五）拒不接受或者虚假答复询问、专题询问和质询的；
（六）不如实报告审计结果的；
（七）拒绝或者不按照规定时限向人大常委会报送应当备案的规范性文件及其相关材料的；
（八）对向人大常委会控告、检举国家机关及其工作人员违法行为的公民、法人和其他组织，或者对质询案、撤职案、罢免案的提起人，或者对特定问题调查委员会成员进行打击报复的；
（九）其他妨碍人大常委会依法行使监督职权的。
任一情形 · 「违反本办法规定，被监督的国家机关及其工作人员有下列行为之一，由有权机关依法追究其责任：」
-/
def check_5da8a2c44507_86 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_5da8a2c44507_86 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_5da8a2c44507_86 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_5da8a2c44507_86, and_assoc]
example : (check_5da8a2c44507_86 false false false false false false false false false, check_5da8a2c44507_86 false false false false false false false false true, check_5da8a2c44507_86 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文
第八十九条　人大常委会责成有关机关、单位对责任人员进行处理的，有关机关、单位应当于交办之日起六十日内，向人大常委会书面报告处理工作情况。
日数余量 · 「六十日内」
-/
def check_5da8a2c44507_89 := remaining .day 60
theorem rule_5da8a2c44507_89 (used : Nat) :
    (∃ r : Int, check_5da8a2c44507_89 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_5da8a2c44507_89 .day 59, check_5da8a2c44507_89 .day 60, check_5da8a2c44507_89 .day 61, check_5da8a2c44507_89 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文
第九十条　本办法自2026年5月1日起施行。
施行日 · 「本办法自2026年5月1日起施行。」
-/
def check_5da8a2c44507_90 := reached 20260501
theorem rule_5da8a2c44507_90 (d : Nat) (h : check_5da8a2c44507_90 d) (later : Nat) (le : d ≤ later) :
    check_5da8a2c44507_90 later := reached_later h le
example : ¬ check_5da8a2c44507_90 20260430 ∧ check_5da8a2c44507_90 20260501 := by
  unfold check_5da8a2c44507_90 reached
  decide

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文
第十九条　有下列情形之一并造成损害的，赔偿义务机关应当径行作出赔偿决定：
（一）行政机关对本机关及其工作人员已实施的行政行为作出减轻变更或者撤销的；
（二）复议机关对下级行政机关已实施的行政行为作出减轻变更或者撤销的；
（三）人民法院对行政机关已实施的行政行为作出减轻变更判决、撤销判决或者确认违法判决的；
（四）行政机关或者监察机关对有实施国家赔偿法第三条、第四条规定行为的国家机关及其工作人员作出处理决定或者人民法院依法对有关工作人员作出有罪判决的。
任一情形 · 「有下列情形之一并造成损害的，赔偿义务机关应当径行作出赔偿决定：」
-/
def check_c9128369c006_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c9128369c006_19 (x1 x2 x3 x4 : Bool) :
    check_c9128369c006_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c9128369c006_19, and_assoc]
example : (check_c9128369c006_19 false false false false, check_c9128369c006_19 false false false true, check_c9128369c006_19 true false false false) =
    (false, true, true) := by decide

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文
第二十四条　赔偿义务机关逾期未作出赔偿决定，赔偿请求人可以自赔偿义务机关办理期限届满之日起三十日内向赔偿义务机关的上一级机关申请复议。
赔偿请求人对赔偿义务机关作出的赔偿决定、不予受理决定、驳回申请决定不服的，可以自收到决定书之日起三十日内，向赔偿义务机关的上一级机关申请复议。
赔偿义务机关是人民法院的，赔偿请求人可以向其上一级人民法院赔偿委员会申请作出赔偿决定。
日数余量 · 「自赔偿义务机关办理期限届满之日起三十日内」
-/
def check_c9128369c006_24 := remaining .day 30
theorem rule_c9128369c006_24 (used : Nat) :
    (∃ r : Int, check_c9128369c006_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c9128369c006_24 .day 29, check_c9128369c006_24 .day 30, check_c9128369c006_24 .day 31, check_c9128369c006_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文
第二十六条　复议机关收到复议申请后，经审查，发现赔偿义务机关作出的不予受理决定正确的，应当在七日内作出予以维持的决定。发现赔偿义务机关作出的不予受理决定错误的，可以撤销赔偿义务机关不予受理决定并责令其在两个月内作出是否赔偿的决定，或者直接作出赔偿决定。
日数余量 · 「七日内」
-/
def check_c9128369c006_26 := remaining .day 7
theorem rule_c9128369c006_26 (used : Nat) :
    (∃ r : Int, check_c9128369c006_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_c9128369c006_26 .day 6, check_c9128369c006_26 .day 7, check_c9128369c006_26 .day 8, check_c9128369c006_26 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文
第三十九条　赔偿委员会应当自立案之日起五日内将赔偿申请书副本或者《申请赔偿登记表》副本送达赔偿义务机关和复议机关。
赔偿义务机关和复议机关应当自收到申请书副本或者《申请赔偿登记表》副本之日起十五日内提交书面答辩意见，同时提供证明职权行为合法的证据和依据，不提供或者无正当理由逾期提供的，视为没有证据和依据。
日数余量 · 「自立案之日起五日内」
-/
def check_c9128369c006_39 := remaining .day 5
theorem rule_c9128369c006_39 (used : Nat) :
    (∃ r : Int, check_c9128369c006_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_c9128369c006_39 .day 4, check_c9128369c006_39 .day 5, check_c9128369c006_39 .day 6, check_c9128369c006_39 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文
第五十条　赔偿义务机关应当自受理赔偿请求人支付申请之日起七日内，依照预算管理权限向有关财政部门提出书面拨付申请，并提交下列材料：
（一）赔偿请求人请求支付国家赔偿费用的申请；
（二）生效的判决书、复议决定书、赔偿决定书或者调解书；
（三）赔偿请求人的身份证明。
日数余量 · 「自受理赔偿请求人支付申请之日起七日内」
-/
def check_c9128369c006_50 := remaining .day 7
theorem rule_c9128369c006_50 (used : Nat) :
    (∃ r : Int, check_c9128369c006_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_c9128369c006_50 .day 6, check_c9128369c006_50 .day 7, check_c9128369c006_50 .day 8, check_c9128369c006_50 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文
第五十一条　财政部门收到赔偿义务机关的拨付申请，主要审查以下内容：
（一）报送资料是否完备；
（二）赔偿义务机关是否属于本级财政预算管理范围；
（三）赔偿费用数额是否符合生效的判决书、复议决定书、赔偿决定书或者调解书确定的数额；
（四）申请返还财产的是否已全额上缴。
财政部门对赔偿义务机关的拨付申请进行审查后，应当根据具体情况作出以下处理：
（一）符合条件的，财政部门应当在收到拨付申请后十个工作日内拨付赔偿费用。
（二）财政部门认为申请的国家赔偿费用依照预算管理权限不属于本财政部门支付的，应当在三个工作日内退回申请材料并书面通知赔偿义务机关向有管理权限的财政部门申请。
（三）财政部门认为申请材料不符合要求的，应当在三个工作日内一次性告知赔偿义务机关需要补正的全部材料。赔偿义务机关应当在五个工作日内提交全部补正材料。赔偿义务机关未提交全部补正材料或者不能按照要求提交全部补正材料的，应当自提交补正材料期限届满之日起十个工作日内向赔偿请求人先行支付。
工作日数余量 · 「五个工作日内」
-/
def check_c9128369c006_51 := remaining .workday 5
theorem rule_c9128369c006_51 (used : Nat) :
    (∃ r : Int, check_c9128369c006_51 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_c9128369c006_51 .workday 4, check_c9128369c006_51 .workday 5, check_c9128369c006_51 .workday 6, check_c9128369c006_51 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文
第五十三条　赔偿义务机关可以与赔偿请求人协商给付的方式、期限；协议不成的，赔偿义务机关收到财政部门拨付的赔偿费后，应当在十日内通知赔偿请求人领取。
日数余量 · 「十日内」
-/
def check_c9128369c006_53 := remaining .day 10
theorem rule_c9128369c006_53 (used : Nat) :
    (∃ r : Int, check_c9128369c006_53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_c9128369c006_53 .day 9, check_c9128369c006_53 .day 10, check_c9128369c006_53 .day 11, check_c9128369c006_53 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文
第五十八条　行政机关工作人员或者行政机关依法委托的组织或者个人，因故意违法而导致国家赔偿的，应当承担赔偿总额的百分之五十至百分之一百的赔偿费用；因重大过失而导致国家赔偿的，应当承担赔偿总额的百分之二十至百分之八十的赔偿费用。
侦查、检察、审判机关工作人员以及看守所、监狱管理机关工作人员有国家赔偿法第三十一条规定情形导致国家赔偿的，应当承担赔偿总额百分之五十至百分之一百的赔偿费用。
依照前两款规定对个人的追偿总额，不得超过其月工资的二十四倍。赔偿义务机关追偿的赔偿费，应当在十日内上缴国库。
日数余量 · 「十日内」
-/
def check_c9128369c006_58 := remaining .day 10
theorem rule_c9128369c006_58 (used : Nat) :
    (∃ r : Int, check_c9128369c006_58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_c9128369c006_58 .day 9, check_c9128369c006_58 .day 10, check_c9128369c006_58 .day 11, check_c9128369c006_58 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文
第六十条　赔偿义务机关工作人员或者受委托的组织或者个人对追偿决定不服，可以自收到追偿决定书之日起三十日内向赔偿义务机关申请复核，或者向赔偿义务机关的上一级机关提出申诉。
赔偿义务机关应当自收到复核申请书之日起三十日内作出复核决定。上一级机关应当自收到申诉之日起两个月内作出处理决定。
日数余量 · 「自收到追偿决定书之日起三十日内」
-/
def check_c9128369c006_60 := remaining .day 30
theorem rule_c9128369c006_60 (used : Nat) :
    (∃ r : Int, check_c9128369c006_60 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c9128369c006_60 .day 29, check_c9128369c006_60 .day 30, check_c9128369c006_60 .day 31, check_c9128369c006_60 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文
第六十五条　本办法自2013年1月1日起施行。
施行日 · 「本办法自2013年1月1日起施行。」
-/
def check_c9128369c006_65 := reached 20130101
theorem rule_c9128369c006_65 (d : Nat) (h : check_c9128369c006_65 d) (later : Nat) (le : d ≤ later) :
    check_c9128369c006_65 later := reached_later h le
example : ¬ check_c9128369c006_65 20121231 ∧ check_c9128369c006_65 20130101 := by
  unfold check_c9128369c006_65 reached
  decide

/- 《重庆市实施《中华人民共和国国旗法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673c7f4180798
原文
第十七条　升挂国旗、使用国旗及其图案应当维护国旗尊严，禁止下列行为：
（一）升挂和使用破损、污损、褪色或者不合规格的国旗；
（二）倒挂、倒插国旗；
（三）遮挡、挤占升挂、使用国旗的位置；
（四）将国旗及其图案用作商标和商业广告，以及用于私人丧事活动；
（五）以其他有损国旗尊严的方式升挂国旗、使用国旗及其图案。
禁止行为 · 「升挂国旗、使用国旗及其图案应当维护国旗尊严，禁止下列行为：」
-/
def check_493407d72339_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_493407d72339_17 (x1 x2 x3 x4 x5 : Bool) :
    check_493407d72339_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_493407d72339_17, and_assoc]
example : (check_493407d72339_17 false false false false false, check_493407d72339_17 false false false false true, check_493407d72339_17 true false false false false) =
    (false, true, true) := by decide

/- 《重庆市实施《中华人民共和国国旗法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673c7f4180798
原文
第二十二条　违反本办法规定，大型群众性活动使用国旗，活动举办者未在显著位置设置国旗收回点，导致国旗被随意丢弃，造成不良影响的，由活动举办地国旗主管部门对活动举办者处五百元以上二千元以下的罚款；情节严重的，处二千元以上一万元以下罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_493407d72339_22 := inBand 50000 200000
theorem rule_493407d72339_22 (fen : Nat) :
    check_493407d72339_22 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_493407d72339_22 49999, check_493407d72339_22 50000, check_493407d72339_22 200000, check_493407d72339_22 200001) =
    (false, true, true, false) := by decide

/- 《重庆市实施《中华人民共和国国旗法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673c7f4180798
原文
第二十三条　违反本办法规定，升挂和使用破损、污损、褪色、不合规格的国旗，倒挂、倒插国旗，遮挡、挤占升挂、使用国旗位置，或者以其他有损国旗尊严的方式升挂国旗、使用国旗及其图案的，由国旗主管部门责令改正；拒不改正的，对个人处二百元以上五百元以下罚款，对单位处五百元以上二千元以下罚款。
违反本办法规定，将国旗及其图案用于私人丧事活动的，由国旗主管部门责令改正；拒不改正的，对个人处五百元以上二千元以下罚款，对单位处二千元以上一万元以下罚款。
违反本办法规定，将国旗及其图案用作商标、商业广告的，由市场监督管理部门依法给予相应处罚。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_493407d72339_23 := inBand 20000 50000
theorem rule_493407d72339_23 (fen : Nat) :
    check_493407d72339_23 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_493407d72339_23 19999, check_493407d72339_23 20000, check_493407d72339_23 50000, check_493407d72339_23 50001) =
    (false, true, true, false) := by decide

/- 《重庆市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874543f323e
原文
第三十条　本办法自2012年1月1日起施行。
施行日 · 「本办法自2012年1月1日起施行。」
-/
def check_9c2f813d52fd_30 := reached 20120101
theorem rule_9c2f813d52fd_30 (d : Nat) (h : check_9c2f813d52fd_30 d) (later : Nat) (le : d ≤ later) :
    check_9c2f813d52fd_30 later := reached_later h le
example : ¬ check_9c2f813d52fd_30 20111231 ∧ check_9c2f813d52fd_30 20120101 := by
  unfold check_9c2f813d52fd_30 reached
  decide

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文
第十二条　村民代表会议由村民委员会召集。村民委员会可以根据需要召集村民代表会议。有五分之一以上的村民代表提议，村民委员会应当在十五日内召集村民代表会议。
召开村民代表会议，村民委员会应当提前三日将需要讨论的事项告知村民代表会议组成人员，重要事项应当提供相关材料。
日数余量 · 「十五日内」
-/
def check_ec5f7c1f0bbc_12 := remaining .day 15
theorem rule_ec5f7c1f0bbc_12 (used : Nat) :
    (∃ r : Int, check_ec5f7c1f0bbc_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ec5f7c1f0bbc_12 .day 14, check_ec5f7c1f0bbc_12 .day 15, check_ec5f7c1f0bbc_12 .day 16, check_ec5f7c1f0bbc_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文
第十四条　村民代表丧失行为能力或者被判处刑罚的，其职务自行终止。村民代表严重违反村民自治章程，或者连续三次无正当理由不参加村民代表会议的，村民小组可以终止其资格。
村民代表书面向村民委员会提出不再担任村民代表要求的，经村民小组会议同意，可以不再担任村民代表。
村民小组五分之一以上有选举权的村民，可以向村民委员会提出取消本村民小组推选产生的村民代表的资格。村民委员会在接到提出取消资格要求的三十日内，应当组织召开村民小组会议进行表决。
村民代表出缺的，由村民小组会议决定是否进行补选。村民代表的变动情况由村民委员会自村民代表变动之日起五日内向村民公告。
村民小组撤销的，由村民代表现在所属的村民小组履行原推选村民小组的职责。
日数余量 · 「自村民代表变动之日起五日内」
-/
def check_ec5f7c1f0bbc_14 := remaining .day 5
theorem rule_ec5f7c1f0bbc_14 (used : Nat) :
    (∃ r : Int, check_ec5f7c1f0bbc_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_ec5f7c1f0bbc_14 .day 4, check_ec5f7c1f0bbc_14 .day 5, check_ec5f7c1f0bbc_14 .day 6, check_ec5f7c1f0bbc_14 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文
第三十条　法律规定按照季度公布的村务事项，应当在下一季度第一个月的十五日前公布；法律规定按照月公布的村务事项，应当在下月的十五日前公布；法律规定随时公布的村务事项，应当在事项发生之日起十日内公布。在村务公开栏公布的内容应当保留十日以上，少于十日的，应当重新公布。
日数余量 · 「十日内」
-/
def check_ec5f7c1f0bbc_30 := remaining .day 10
theorem rule_ec5f7c1f0bbc_30 (used : Nat) :
    (∃ r : Int, check_ec5f7c1f0bbc_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_ec5f7c1f0bbc_30 .day 9, check_ec5f7c1f0bbc_30 .day 10, check_ec5f7c1f0bbc_30 .day 11, check_ec5f7c1f0bbc_30 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文
第三十一条　村民对村务公开的内容、时间、形式等有异议的，可以通过村务监督委员会向村民委员会提出，也可以直接向村民委员会提出。村民委员会应当自收到异议之日起三日内给予答复；确有错误的，应当及时纠正。
村民对村务公开的内容、时间、形式等有异议的，也可以依法向乡、民族乡、镇的人民政府或者区县（自治县）人民政府及其有关主管部门反映，有关人民政府或者主管部门应当自收到异议之日起十日内调查核实并给予答复；确有错误的，应当责令有关村民委员会依法改正并重新公布。
日数余量 · 「自收到异议之日起三日内」
-/
def check_ec5f7c1f0bbc_31 := remaining .day 3
theorem rule_ec5f7c1f0bbc_31 (used : Nat) :
    (∃ r : Int, check_ec5f7c1f0bbc_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_ec5f7c1f0bbc_31 .day 2, check_ec5f7c1f0bbc_31 .day 3, check_ec5f7c1f0bbc_31 .day 4, check_ec5f7c1f0bbc_31 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文
第三十五条　村务监督委员会对村务公开的内容、时间、形式等有异议的，应当自村民委员会提出具体方案之日起五日内提出。村民委员会应当自收到异议之日起五日内给予答复；确有错误的，应当及时纠正。
村务监督委员会对村民委员会的答复或者纠正结果仍有异议的，由村民会议或者村民代表会议讨论决定；也可以向乡、民族乡、镇人民政府或者区县（自治县）人民政府及其有关部门提出调查申请。乡、民族乡、镇人民政府，或者区县（自治县）人民政府及其有关部门，应当自收到申请之日起十日内调查处理，并给予书面答复。
日数余量 · 「自村民委员会提出具体方案之日起五日内」
-/
def check_ec5f7c1f0bbc_35 := remaining .day 5
theorem rule_ec5f7c1f0bbc_35 (used : Nat) :
    (∃ r : Int, check_ec5f7c1f0bbc_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_ec5f7c1f0bbc_35 .day 4, check_ec5f7c1f0bbc_35 .day 5, check_ec5f7c1f0bbc_35 .day 6, check_ec5f7c1f0bbc_35 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文
第三十六条　村民委员会成员以及由村集体承担误工补贴的聘用人员，应当接受村民会议或者村民代表会议对其履行职责是否称职的民主评议。民主评议由乡、民族乡、镇人民政府统一组织，村务监督委员会主持，每年至少进行一次。对同一评议对象的民主评议，间隔时间不得少于六个月。
村务监督委员会应当在民主评议前十日将实施方案书面告知评议对象，并向村民公布。
十分之一以上村民或者三分之一以上村民代表提议时，乡、民族乡、镇人民政府应当在二十日内开展民主评议。但是，对同一评议对象的民主评议，间隔时间少于六个月的除外。
村民委员会成员连续两次被评议不称职的，其职务终止；其他评议对象连续两次被评议不称职的，应当予以解聘，一年内不得再次聘用。
村民小组组长和由组集体承担误工补贴的聘用人员的民主评议，参照本办法有关村民委员会成员和由村集体承担误工补贴的聘用人员民主评议的规定执行。
日数余量 · 「二十日内」
-/
def check_ec5f7c1f0bbc_36 := remaining .day 20
theorem rule_ec5f7c1f0bbc_36 (used : Nat) :
    (∃ r : Int, check_ec5f7c1f0bbc_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_ec5f7c1f0bbc_36 .day 19, check_ec5f7c1f0bbc_36 .day 20, check_ec5f7c1f0bbc_36 .day 21, check_ec5f7c1f0bbc_36 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文
第三十七条　村民委员会成员和行使财务审批权的人员应当接受任期和离任经济责任审计。离任的村民委员会成员和行使财务审批权的人员，未经审计，不得解除在任期间的经济责任。
任期届满离任或者因辞职、罢免、职务自行终止等原因任期未满离任的，应当接受离任经济责任审计。任期届满离任的，由区县（自治县）农业主管部门负责组织审计，审计结果应当在下一届村民选举委员会推选产生三日前公布；因辞职、罢免、职务自行终止等原因任期未满离任的，由乡、民族乡、镇人民政府负责组织审计，审计结果应当在离任后三十日内公布。
任职期内，本村五分之一以上的村民提出审计要求的，乡、民族乡、镇人民政府应当在二十日内组织开展任期经济责任审计，并公布审计结果。
村民小组五分之一以上的村民要求对本村民小组组长进行审计的，乡、民族乡、镇人民政府应当在二十日内组织开展经济责任审计，并公布审计结果。
村民对审计结果有异议的，可以自审计结果公布之日起三十日内向村务监督委员会提出，要求审计单位作出说明。对审计单位的说明仍有异议的，本村或者本村民小组五分之一以上的村民可以联合申请复查。
日数余量 · 「自审计结果公布之日起三十日内」
-/
def check_ec5f7c1f0bbc_37 := remaining .day 30
theorem rule_ec5f7c1f0bbc_37 (used : Nat) :
    (∃ r : Int, check_ec5f7c1f0bbc_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ec5f7c1f0bbc_37 .day 29, check_ec5f7c1f0bbc_37 .day 30, check_ec5f7c1f0bbc_37 .day 31, check_ec5f7c1f0bbc_37 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文
第四十条　违反本办法规定，有下列情形之一的，村民有权向村民委员会和村务监督委员会提出询问，村民委员会和村务监督委员会应当在三日内予以书面答复；村民对书面答复有异议的，可以向乡、民族乡、镇人民政府或者区县（自治县）人民政府及其有关主管部门反映；有关人民政府或者主管部门应当在二十日内调查核实，并予以答复；经查证确有违法行为的，责令改正，依法追究有关人员的责任：
（一）应当经村民会议、村民代表会议或者村民小组会议讨论决定的事项，未经村民会议、村民代表会议或者村民小组会议讨论就作出决定或者处理的；
（二）擅自变更或者不执行村民会议、村民代表会议和村民小组会议决定的；
（三）不按照规定公开村务，或者在村务公开中弄虚作假的；
（四）打击报复对村务公开提出异议的村务监督委员会成员或者村民的；
（五）违反印章使用管理规定的；
（六）将村务档案据为己有或者擅自更改、销毁的；
（七）村民委员会、村务监督委员会不依照法律、法规的规定履行法定职责的。
日数余量 · 「三日内」
-/
def check_ec5f7c1f0bbc_40 := remaining .day 3
theorem rule_ec5f7c1f0bbc_40 (used : Nat) :
    (∃ r : Int, check_ec5f7c1f0bbc_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_ec5f7c1f0bbc_40 .day 2, check_ec5f7c1f0bbc_40 .day 3, check_ec5f7c1f0bbc_40 .day 4, check_ec5f7c1f0bbc_40 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文
第四十二条　乡、民族乡、镇人民政府及其工作人员有下列行为之一的，由上一级人民政府或者相关部门责令改正，并追究有关人员的责任：
（一）违反法律、法规规定，停止村民委员会成员职务的；
（二）以不正当手段妨碍村民委员会成员履行职责的；
（三）其他干预依法属于村民自治事项的行为。
任一情形 · 「乡、民族乡、镇人民政府及其工作人员有下列行为之一的，由上一级人民政府或者相关部门责令改正，并追究有关人员的责任：」
-/
def check_ec5f7c1f0bbc_42 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ec5f7c1f0bbc_42 (x1 x2 x3 : Bool) :
    check_ec5f7c1f0bbc_42 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ec5f7c1f0bbc_42, and_assoc]
example : (check_ec5f7c1f0bbc_42 false false false, check_ec5f7c1f0bbc_42 false false true, check_ec5f7c1f0bbc_42 true false false) =
    (false, true, true) := by decide

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文
第四十四条　本办法自2013年11月1 日起施行。
施行日 · 「本办法自2013年11月1日起施行。」
-/
def check_ec5f7c1f0bbc_44 := reached 20131101
theorem rule_ec5f7c1f0bbc_44 (d : Nat) (h : check_ec5f7c1f0bbc_44 d) (later : Nat) (le : d ≤ later) :
    check_ec5f7c1f0bbc_44 later := reached_later h le
example : ¬ check_ec5f7c1f0bbc_44 20131031 ∧ check_ec5f7c1f0bbc_44 20131101 := by
  unfold check_ec5f7c1f0bbc_44 reached
  decide

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文
第十六条　孕妇有下列情形之一的，应当接受产前诊断：
（一）出生过某种遗传病患儿，或者夫妻一方为某种遗传病患者的，或者有家庭遗传病史的；
（二）羊水过多或过少的；
（三）胎儿发育异常或胎儿可能有畸形的；
（四）孕早期接触过可能导致胎儿先天缺陷的物质的；
（五）年龄超过三十五周岁的初产妇；
（六）原因不明多次流产、死胎、死产的；
（七）市以上卫生行政部门规定的其他情形。
任一情形 · 「孕妇有下列情形之一的，应当接受产前诊断：」
-/
def check_e957d3c4857e_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_e957d3c4857e_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_e957d3c4857e_16 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_e957d3c4857e_16, and_assoc]
example : (check_e957d3c4857e_16 false false false false false false false, check_e957d3c4857e_16 false false false false false false true, check_e957d3c4857e_16 true false false false false false false) =
    (false, true, true) := by decide

/- 《重庆市实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f41b5f3428
原文
第四十三条　本办法自2007年10月1日起施行。
施行日 · 「本办法自2007年10月1日起施行。」
-/
def check_637354c87c7d_43 := reached 20071001
theorem rule_637354c87c7d_43 (d : Nat) (h : check_637354c87c7d_43 d) (later : Nat) (le : d ≤ later) :
    check_637354c87c7d_43 later := reached_later h le
example : ¬ check_637354c87c7d_43 20070930 ∧ check_637354c87c7d_43 20071001 := by
  unfold check_637354c87c7d_43 reached
  decide

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文
第三十五条　渔业行政主管部门及其所属的渔政渔港监督管理机构的工作人员有下列行为之一的，由其所在单位或者上级主管部门给予行政处分：
（一）违反规定发放捕捞证、养殖证以及其他渔业许可证的；
（二）违反规定分配捕捞限额指标的；
（三）参与或从事渔业生产经营活动的；
（四）利用职务便利非法收受他人财物或谋取其他利益的；
（五）不按规定收取渔业资源增殖保护费的；
（六）发现违法行为不予查处的；
（七）包庇、纵容或伙同他人实施违反渔业法律法规行为的；
（八）其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「渔业行政主管部门及其所属的渔政渔港监督管理机构的工作人员有下列行为之一的，由其所在单位或者上级主管部门给予行政处分：」
-/
def check_d8770e9b5b00_35 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_d8770e9b5b00_35 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_d8770e9b5b00_35 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_d8770e9b5b00_35, and_assoc]
example : (check_d8770e9b5b00_35 false false false false false false false false, check_d8770e9b5b00_35 false false false false false false false true, check_d8770e9b5b00_35 true false false false false false false false) =
    (false, true, true) := by decide

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文
第三十六条　违反本办法规定，破坏、损害渔业资源的，依照下列规定处罚：
（一）在长江流域水生生物保护区内从事生产性捕捞，或者在长江干流和重要支流等重点水域禁捕期间从事天然渔业资源的生产性捕捞的，由农业农村主管部门没收渔获物、违法所得以及用于违法活动的渔船、渔具和其他工具，并处一万元以上五万元以下罚款；采取电鱼、毒鱼、炸鱼等方式捕捞，或者有其他严重情节的，并处五万元以上五十万元以下罚款。
（二）在前项规定以外水域电鱼、毒鱼、炸鱼的，没收渔获物和违法所得，处三千元以上五万元以下的罚款；情节严重的，没收渔具，吊销捕捞许可证；情节特别严重的，可以没收渔船；构成犯罪的，依法追究刑事责任。在渔船上放置炸药、毒药、电捕渔器的，予以没收，处一千元以上一万元以下罚款。
（三）在禁渔区或禁渔期采取其他方式捕捞的，没收渔获物和违法所得，并处二千元以上二万元以下的罚款。收购、加工、销售非法捕捞的渔获物的，由农业农村、市场监督管理等部门按照职责分工，没收渔获物及其制品和违法所得，并处货值金额十倍以上二十倍以下罚款；情节严重的，吊销相关生产经营许可证或者责令关闭。
（四）在禁渔区或禁渔期内扎巢采卵、挖沙采石的，给予警告，责令改正；拒不改正的，处一千元以上一万元以下的罚款。
（五）违反规定采卵捞苗或者捕捞怀卵亲体的，没收渔具、渔获物和违法所得，并处五百元以上五千元以下的罚款。
（六）在天然水域放养禁止放养的养殖品种的，责令停止放养，并处一千元以上一万元以下的罚款；对渔业资源造成严重影响的，处一万元以上十万元以下的罚款。
（七）捕捞、销售未达到可捕捞标准幼鱼的，没收渔获物和违法所得，并处五百元以上五千元以下的罚款。
（八）未经批准使用鱼鹰捕捞的，没收鱼鹰、渔获物和违法所得，并处二百元以上二千元以下的罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_d8770e9b5b00_36 := inBand 1000000 5000000
theorem rule_d8770e9b5b00_36 (fen : Nat) :
    check_d8770e9b5b00_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d8770e9b5b00_36 999999, check_d8770e9b5b00_36 1000000, check_d8770e9b5b00_36 5000000, check_d8770e9b5b00_36 5000001) =
    (false, true, true, false) := by decide

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文
第三十七条　违反渔业行政管理规定的，依照下列规定处罚：
（一）生产、销售含有毒有害物质的渔药的，没收渔药和违法所得，并处二千元以上二万元以下的罚款。
（二）将天然水域占为己有，向渔民收取费用或者分成的，没收违法所得，并处三千元以上三万元以下的罚款。
（三）未经批准生产水产苗种的，责令停止生产，没收水产苗种和违法所得，并处一千元以上五万元以下的罚款。
（四）从事渔业养殖生产使用含有毒有害物质的饵料、饲料或不符合安全标准渔药的，责令停止使用，并处一千元以上一万元以下的罚款。
（五）未依法取得养殖证擅自在国有水域从事养殖生产的，责令改正，补办养殖证或者限期拆除养殖设施。
（六）引进水产苗种未经检疫的，责令检疫，并处五百元以上五千元以下的罚款。
（七）销售不合格水产品的，没收不合格水产品和违法所得，可以并处五百元以上五千元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_d8770e9b5b00_37 := inBand 200000 2000000
theorem rule_d8770e9b5b00_37 (fen : Nat) :
    check_d8770e9b5b00_37 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_d8770e9b5b00_37 199999, check_d8770e9b5b00_37 200000, check_d8770e9b5b00_37 2000000, check_d8770e9b5b00_37 2000001) =
    (false, true, true, false) := by decide

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文
第三十八条　违反本办法第二十七条规定的，责令采取补救措施，可并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_d8770e9b5b00_38 := inBand 1000000 10000000
theorem rule_d8770e9b5b00_38 (fen : Nat) :
    check_d8770e9b5b00_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d8770e9b5b00_38 999999, check_d8770e9b5b00_38 1000000, check_d8770e9b5b00_38 10000000, check_d8770e9b5b00_38 10000001) =
    (false, true, true, false) := by decide

/- 《重庆市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744764a84b063e
原文
第三十条　本办法自2020年11月1日起施行。
施行日 · 「本办法自2020年11月1日起施行。」
-/
def check_19c49ad7ff09_30 := reached 20201101
theorem rule_19c49ad7ff09_30 (d : Nat) (h : check_19c49ad7ff09_30 d) (later : Nat) (le : d ≤ later) :
    check_19c49ad7ff09_30 later := reached_later h le
example : ¬ check_19c49ad7ff09_30 20201031 ∧ check_19c49ad7ff09_30 20201101 := by
  unfold check_19c49ad7ff09_30 reached
  decide

/- 《重庆市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286608f124db
原文
第十三条　申请举行的集会、游行、示威，有下列情形之一的，不予许可：
（一）反对宪法确定的基本原则的；
（二）危害国家统一、主权和领土完整的；
（三）煽动民族分裂的；
（四）有充分根据认定申请举行的集会、游行、示威将直接危害公共安全或者严重破坏社会秩序的。
任一情形 · 「申请举行的集会、游行、示威，有下列情形之一的，不予许可：」
-/
def check_bdcd4dad9c90_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bdcd4dad9c90_13 (x1 x2 x3 x4 : Bool) :
    check_bdcd4dad9c90_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bdcd4dad9c90_13, and_assoc]
example : (check_bdcd4dad9c90_13 false false false false, check_bdcd4dad9c90_13 false false false true, check_bdcd4dad9c90_13 true false false false) =
    (false, true, true) := by decide

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文
第十二条　审计机关和审计人员应当依法接受监督，不得有下列行为：
（一）参与工程建设、招商引资、土地出让等可能影响其依法独立履行审计监督职责的议事协调机构或者活动；
（二）干预、插手被审计单位及其相关单位的正常生产经营和管理活动；
（三）泄露或者向他人非法提供在执行职务中知悉的国家秘密、工作秘密、商业秘密、个人隐私和个人信息；
（四）超越审计职权或者违反法定程序实施审计；
（五）对审计发现的重要问题隐瞒不报或者不如实报告；
（六）法律、法规禁止的其他行为。
禁止行为 · 「审计机关和审计人员应当依法接受监督，不得有下列行为：」
-/
def check_81c1be8200d1_12 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_81c1be8200d1_12 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_81c1be8200d1_12 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_81c1be8200d1_12, and_assoc]
example : (check_81c1be8200d1_12 false false false false false false, check_81c1be8200d1_12 false false false false false true, check_81c1be8200d1_12 true false false false false false) =
    (false, true, true) := by decide

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文
第四十七条　审计机关和审计人员违反本条例第十二条规定，有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处理：
（一）干预、插手被审计单位及其相关单位的正常生产经营和管理活动的；
（二）超越审计职权或者违反法定程序实施审计的；
（三）对审计发现的重要问题隐瞒不报或者不如实报告的；
（四）其他滥用职权、徇私舞弊、玩忽职守的。
任一情形 · 「审计机关和审计人员违反本条例第十二条规定，有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处理：」
-/
def check_81c1be8200d1_47 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_81c1be8200d1_47 (x1 x2 x3 x4 : Bool) :
    check_81c1be8200d1_47 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_81c1be8200d1_47, and_assoc]
example : (check_81c1be8200d1_47 false false false false, check_81c1be8200d1_47 false false false true, check_81c1be8200d1_47 true false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
