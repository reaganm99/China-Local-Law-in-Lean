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

/- 《湘潭市中小学校园餐管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87cb28116a63
原文节选
第八条（节选）　已建成的中小学校不能满足学生集中就餐需求的，应当创造条件改建、扩建食堂；
分句条件义务
-/
def check_c987b08b0e09_8 : Branch := ⟨.d, "已建成的中小学校不能满足学生集中就餐需求的", "", "创造条件改建、扩建食堂", ""⟩
theorem rule_c987b08b0e09_8 (e) :
    evaluate check_c987b08b0e09_8 e = .opposed ↔ Violated check_c987b08b0e09_8 e :=
  conflict_iff _ _
example : tests check_c987b08b0e09_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第二十二条（节选）　实施原址保护的，建设单位应当根据分类保护要求事先确定保护措施，报市、县(市)住房和城乡建设行政主管部门会同同级文物行政主管部门批准。
分句条件义务
-/
def check_082a4fa46c50_22 : Branch := ⟨.d, "实施原址保护的", "建设单位", "根据分类保护要求事先确定保护措施，报市、县(市)住房和城乡建设行政主管部门会同同级文物行政主管部门批准", ""⟩
theorem rule_082a4fa46c50_22 (e) :
    evaluate check_082a4fa46c50_22 e = .opposed ↔ Violated check_082a4fa46c50_22 e :=
  conflict_iff _ _
example : tests check_082a4fa46c50_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第三十二条（节选）　对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，应当经市、县（市）住房和城乡建设行政主管部门会同同级文物行政主管部门批准，并依照有关法律、法规的规定办理相关手续。
条件下的两项义务
-/
def check_082a4fa46c50_32 : Branch := ⟨.dd, "对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的", "", "经市、县（市）住房和城乡建设行政主管部门会同同级文物行政主管部门批准", "依照有关法律、法规的规定办理相关手续"⟩
theorem rule_082a4fa46c50_32 (e) :
    evaluate check_082a4fa46c50_32 e = .opposed ↔ Violated check_082a4fa46c50_32 e :=
  conflict_iff _ _
example : tests check_082a4fa46c50_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文节选
第十四条（节选）　住房和城乡建设行政主管部门在对建设工程进行初步设计方案审查批复前，城市绿化行政主管部门应当组织对附属绿化工程设计方案及施工图进行技术评审，并出具书面评审意见。
条件下的两项义务
-/
def check_5ac078019551_14 : Branch := ⟨.dd, "住房和城乡建设行政主管部门在对建设工程进行初步设计方案审查批复前", "城市绿化行政主管部门", "组织对附属绿化工程设计方案及施工图进行技术评审", "出具书面评审意见"⟩
theorem rule_5ac078019551_14 (e) :
    evaluate check_5ac078019551_14 e = .opposed ↔ Violated check_5ac078019551_14 e :=
  conflict_iff _ _
example : tests check_5ac078019551_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湘潭市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
原文节选
第十一条（节选）　有关国家机关在做出重大决策时，应当对可能引起的社会稳定风险进行分析和评估，提出防范和化解风险的相应措施。
分句条件义务
-/
def check_12f1d109c61f_11 : Branch := ⟨.d, "有关国家机关在做出重大决策时", "", "对可能引起的社会稳定风险进行分析和评估，提出防范和化解风险的相应措施", ""⟩
theorem rule_12f1d109c61f_11 (e) :
    evaluate check_12f1d109c61f_11 e = .opposed ↔ Violated check_12f1d109c61f_11 e :=
  conflict_iff _ _
example : tests check_12f1d109c61f_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湘潭市韶山灌区工程管护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed6a30817848
原文节选
第十八条（节选）　受益县（市、区）人民政府组织岁修时，应当与韶灌局协商确定渠道的停水、输水时间，并在岁修完成后将岁修有关情况通报韶灌局。
条件下的两项义务
-/
def check_21aae30947d7_18 : Branch := ⟨.dd, "受益县（市、区）人民政府组织岁修时", "", "与韶灌局协商确定渠道的停水、输水时间", "在岁修完成后将岁修有关情况通报韶灌局"⟩
theorem rule_21aae30947d7_18 (e) :
    evaluate check_21aae30947d7_18 e = .opposed ↔ Violated check_21aae30947d7_18 e :=
  conflict_iff _ _
example : tests check_21aae30947d7_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
