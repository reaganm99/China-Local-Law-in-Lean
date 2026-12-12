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

/- 《永州市乡村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e44c4a5fc02f8
原文节选
第十七条（节选）　乡镇人民政府在房屋开工建设前，应当在施工现场设立建房监督牌，将土地审批面积、房屋占地面积、房屋建筑面积、高度、朝向等进行公示。
分句条件义务
-/
def check_60a7b5b6846c_17 : Branch := ⟨.d, "乡镇人民政府在房屋开工建设前", "", "在施工现场设立建房监督牌，将土地审批面积、房屋占地面积、房屋建筑面积、高度、朝向等进行公示", ""⟩
theorem rule_60a7b5b6846c_17 (e) :
    evaluate check_60a7b5b6846c_17 e = .opposed ↔ Violated check_60a7b5b6846c_17 e :=
  conflict_iff _ _
example : tests check_60a7b5b6846c_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《永州市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a786a1b42644
原文节选
第六条（节选）　对不属于本部门职责范围的，应当及时移交相关部门依法查处。
分句条件义务
-/
def check_73df2149e8f0_6 : Branch := ⟨.d, "对不属于本部门职责范围的", "", "及时移交相关部门依法查处", ""⟩
theorem rule_73df2149e8f0_6 (e) :
    evaluate check_73df2149e8f0_6 e = .opposed ↔ Violated check_73df2149e8f0_6 e :=
  conflict_iff _ _
example : tests check_73df2149e8f0_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文节选
第七条（节选）　任何单位和个人应当尊重市容和环境卫生工作者及其劳动成果，不得妨碍其正常作业。
义务与禁止
-/
def check_4d364b380e72_7 : Branch := ⟨.db, "", "任何单位和个人", "尊重市容和环境卫生工作者及其劳动成果", "妨碍其正常作业"⟩
theorem rule_4d364b380e72_7 (e) :
    evaluate check_4d364b380e72_7 e = .opposed ↔ Violated check_4d364b380e72_7 e :=
  conflict_iff _ _
example : tests check_4d364b380e72_7 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文节选
第十三条（节选）　在主要街道和重点区域建（构）筑物临街一侧需要设置隔离设施的，应当采用透景围墙、栅栏、绿篱、花坛（池）、草坪等形式，并保持完好、整洁、美观。
条件下的两项义务
-/
def check_4d364b380e72_13 : Branch := ⟨.dd, "在主要街道和重点区域建（构）筑物临街一侧需要设置隔离设施的", "", "采用透景围墙、栅栏、绿篱、花坛（池）、草坪等形式", "保持完好、整洁、美观"⟩
theorem rule_4d364b380e72_13 (e) :
    evaluate check_4d364b380e72_13 e = .opposed ↔ Violated check_4d364b380e72_13 e :=
  conflict_iff _ _
example : tests check_4d364b380e72_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文节选
第十九条（节选）　存在安全隐患的，应当及时拆除。
分句条件义务
-/
def check_4d364b380e72_19 : Branch := ⟨.d, "存在安全隐患的", "", "及时拆除", ""⟩
theorem rule_4d364b380e72_19 (e) :
    evaluate check_4d364b380e72_19 e = .opposed ↔ Violated check_4d364b380e72_19 e :=
  conflict_iff _ _
example : tests check_4d364b380e72_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文节选
第二十条（节选）　对现有不符合城市容貌标准的，应当逐步改造入地或者采取隐蔽措施。
分句条件义务
-/
def check_4d364b380e72_20 : Branch := ⟨.d, "对现有不符合城市容貌标准的", "", "逐步改造入地或者采取隐蔽措施", ""⟩
theorem rule_4d364b380e72_20 (e) :
    evaluate check_4d364b380e72_20 e = .opposed ↔ Violated check_4d364b380e72_20 e :=
  conflict_iff _ _
example : tests check_4d364b380e72_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文节选
第二十一条（节选）　任何单位和个人不得在树木、地面、电杆、路灯杆、建（构）筑物或者其他设施上涂写、刻画，不得擅自张贴、悬挂宣传品。
两项禁止
-/
def check_4d364b380e72_21 : Branch := ⟨.bb, "", "任何单位和个人", "在树木、地面、电杆、路灯杆、建（构）筑物或者其他设施上涂写、刻画", "擅自张贴、悬挂宣传品"⟩
theorem rule_4d364b380e72_21 (e) :
    evaluate check_4d364b380e72_21 e = .opposed ↔ Violated check_4d364b380e72_21 e :=
  conflict_iff _ _
example : tests check_4d364b380e72_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文节选
第二十三条（节选）　未经相关部门同意，不得擅自改变环境卫生设施用途，不得侵占、损坏、拆迁、封闭环境卫生设施。
条件下的两项禁止
-/
def check_4d364b380e72_23 : Branch := ⟨.bb, "未经相关部门同意", "", "擅自改变环境卫生设施用途", "侵占、损坏、拆迁、封闭环境卫生设施"⟩
theorem rule_4d364b380e72_23 (e) :
    evaluate check_4d364b380e72_23 e = .opposed ↔ Violated check_4d364b380e72_23 e :=
  conflict_iff _ _
example : tests check_4d364b380e72_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文节选
第三十二条（节选）　因教学、科研以及其他特殊需要饲养的，应当实行圈养，并不得影响周围环境卫生。
条件下的义务与禁止
-/
def check_4d364b380e72_32 : Branch := ⟨.db, "因教学、科研以及其他特殊需要饲养的", "", "实行圈养", "影响周围环境卫生"⟩
theorem rule_4d364b380e72_32 (e) :
    evaluate check_4d364b380e72_32 e = .opposed ↔ Violated check_4d364b380e72_32 e :=
  conflict_iff _ _
example : tests check_4d364b380e72_32 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《永州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610d560905c4
原文节选
第二十四条（节选）　因突发性事件造成无法正常收集、运输、处理生活垃圾的，相关单位应当立即采取应急处理措施，并及时向城市管理和综合执法部门报告。
条件下的两项义务
-/
def check_e5618af11904_24 : Branch := ⟨.dd, "因突发性事件造成无法正常收集、运输、处理生活垃圾的", "相关单位", "立即采取应急处理措施", "及时向城市管理和综合执法部门报告"⟩
theorem rule_e5618af11904_24 (e) :
    evaluate check_e5618af11904_24 e = .opposed ↔ Violated check_e5618af11904_24 e :=
  conflict_iff _ _
example : tests check_e5618af11904_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
