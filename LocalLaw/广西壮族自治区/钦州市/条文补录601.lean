import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《钦州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017dfb08c3d204e4
原文节选
第十八条（节选）　设计方案和施工图确需改变的，应当按照原审批程序报批，并不得减少绿地率指标和降低绿化工程品质。
条件下的义务与禁止
-/
def check_e36e2f459f74_18 : Branch := ⟨.db, "设计方案和施工图确需改变的", "", "按照原审批程序报批", "减少绿地率指标和降低绿化工程品质"⟩
theorem rule_e36e2f459f74_18 (e) :
    evaluate check_e36e2f459f74_18 e = .opposed ↔ Violated check_e36e2f459f74_18 e :=
  conflict_iff _ _
example : tests check_e36e2f459f74_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文节选
第九条（节选）　确需修改的，应当按照原编制和批准程序进行。
分句条件义务
-/
def check_7e4f1afb9755_9 : Branch := ⟨.d, "确需修改的", "", "按照原编制和批准程序进行", ""⟩
theorem rule_7e4f1afb9755_9 (e) :
    evaluate check_7e4f1afb9755_9 e = .opposed ↔ Violated check_7e4f1afb9755_9 e :=
  conflict_iff _ _
example : tests check_7e4f1afb9755_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文节选
第二十三条（节选）　宅基地被占用的，应当依法采取安排宅基地、提供安置房或者货币补偿等方式给予补偿。
分句条件义务
-/
def check_7e4f1afb9755_23 : Branch := ⟨.d, "宅基地被占用的", "", "依法采取安排宅基地、提供安置房或者货币补偿等方式给予补偿", ""⟩
theorem rule_7e4f1afb9755_23 (e) :
    evaluate check_7e4f1afb9755_23 e = .opposed ↔ Violated check_7e4f1afb9755_23 e :=
  conflict_iff _ _
example : tests check_7e4f1afb9755_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《钦州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0826802d2ae3
原文节选
第二十二条（节选）　确因公共利益需要停止使用的，应当向所在地的城市管理部门报告，并在停止使用三十日前向社会公告。
条件下的两项义务
-/
def check_4110ab6fce75_22 : Branch := ⟨.dd, "确因公共利益需要停止使用的", "", "向所在地的城市管理部门报告", "在停止使用三十日前向社会公告"⟩
theorem rule_4110ab6fce75_22 (e) :
    evaluate check_4110ab6fce75_22 e = .opposed ↔ Violated check_4110ab6fce75_22 e :=
  conflict_iff _ _
example : tests check_4110ab6fce75_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《钦州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847a78233f3683
原文节选
第七条（节选）　市、县（区）人民政府在新城区建设和旧城区改造时，应当保障农贸市场用地需求，不得改变农贸市场的用地性质。
条件下的义务与禁止
-/
def check_9e8259f8f749_7 : Branch := ⟨.db, "市、县（区）人民政府在新城区建设和旧城区改造时", "", "保障农贸市场用地需求", "改变农贸市场的用地性质"⟩
theorem rule_9e8259f8f749_7 (e) :
    evaluate check_9e8259f8f749_7 e = .opposed ↔ Violated check_9e8259f8f749_7 e :=
  conflict_iff _ _
example : tests check_9e8259f8f749_7 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《钦州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6daaa1d4c64
原文节选
第十九条（节选）　历史建筑和其他具有保护价值的建筑存在损毁危险的，保护责任人应当立即采取保护措施，并及时向市住房和城乡建设主管部门报告。
条件下的两项义务
-/
def check_c2d1111a3d47_19 : Branch := ⟨.dd, "历史建筑和其他具有保护价值的建筑存在损毁危险的", "保护责任人", "立即采取保护措施", "及时向市住房和城乡建设主管部门报告"⟩
theorem rule_c2d1111a3d47_19 (e) :
    evaluate check_c2d1111a3d47_19 e = .opposed ↔ Violated check_c2d1111a3d47_19 e :=
  conflict_iff _ _
example : tests check_c2d1111a3d47_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《钦州市坭兴陶土资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824dc52672c
原文节选
第十条（节选）　市人民政府国土资源主管部门在坭兴陶土资源保护专项规划报送市人民政府批准前，应当通过召开论证会或者听证会等方式，公开征求有关部门、专家和社会公众的意见。
分句条件义务
-/
def check_5dae1cc927b7_10 : Branch := ⟨.d, "市人民政府国土资源主管部门在坭兴陶土资源保护专项规划报送市人民政府批准前", "", "通过召开论证会或者听证会等方式，公开征求有关部门、专家和社会公众的意见", ""⟩
theorem rule_5dae1cc927b7_10 (e) :
    evaluate check_5dae1cc927b7_10 e = .opposed ↔ Violated check_5dae1cc927b7_10 e :=
  conflict_iff _ _
example : tests check_5dae1cc927b7_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文节选
第三十七条（节选）　零星饲养鸡、鸭、鹅等禽类的，应当在户内圈养，保持环境卫生。
分句条件义务
-/
def check_b837ab368e97_37 : Branch := ⟨.d, "零星饲养鸡、鸭、鹅等禽类的", "", "在户内圈养，保持环境卫生", ""⟩
theorem rule_b837ab368e97_37 (e) :
    evaluate check_b837ab368e97_37 e = .opposed ↔ Violated check_b837ab368e97_37 e :=
  conflict_iff _ _
example : tests check_b837ab368e97_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
