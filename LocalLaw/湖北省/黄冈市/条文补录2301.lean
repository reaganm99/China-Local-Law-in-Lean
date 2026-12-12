import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第十四条（节选）　法规案未能按时提请审议的，提案人应当向主任会议报告并说明情况。
并列行为核对
-/
def check_8d26e9c8970b_14 : Rule := ⟨"法规案未能按时提请审议的，提案人", "向主任会议报告", .none, "说明情况"⟩
theorem rule_8d26e9c8970b_14 (e : Evidence) :
    review check_8d26e9c8970b_14 e = .met ↔ fulfilled check_8d26e9c8970b_14 e :=
  met_iff check_8d26e9c8970b_14 e
example : tests check_8d26e9c8970b_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第五十四条（节选）　提出法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_8d26e9c8970b_54 : Rule := ⟨"提出法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_8d26e9c8970b_54 (e : Evidence) :
    review check_8d26e9c8970b_54 e = .met ↔ fulfilled check_8d26e9c8970b_54 e :=
  met_iff check_8d26e9c8970b_54 e
example : tests check_8d26e9c8970b_54 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第五十九条（节选）　法规通过后，法规主要实施机关应当组织起草法规实施工作方案，明确责任主体、工作任务、完成时限等内容，并征求法制委员会、有关专门委员会、常务委员会工作机构和相关单位的意见，
并列行为核对
-/
def check_8d26e9c8970b_59 : Rule := ⟨"法规通过后，法规主要实施机关", "组织起草法规实施工作方案，明确责任主体、工作任务、完成时限等内容", .none, "征求法制委员会、有关专门委员会、常务委员会工作机构和相关单位的意见"⟩
theorem rule_8d26e9c8970b_59 (e : Evidence) :
    review check_8d26e9c8970b_59 e = .met ↔ fulfilled check_8d26e9c8970b_59 e :=
  met_iff check_8d26e9c8970b_59 e
example : tests check_8d26e9c8970b_59 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黄冈市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767e8c536da0
原文节选
第二十条（节选）　加装人应当委托具有相应资质的电梯维护保养单位对电梯进行日常维护保养，并签订维护保养合同。
并列行为核对
-/
def check_9b64ef0f7cd7_20 : Rule := ⟨"加装人", "委托具有相应资质的电梯维护保养单位对电梯进行日常维护保养", .none, "签订维护保养合同"⟩
theorem rule_9b64ef0f7cd7_20 (e : Evidence) :
    review check_9b64ef0f7cd7_20 e = .met ↔ fulfilled check_9b64ef0f7cd7_20 e :=
  met_iff check_9b64ef0f7cd7_20 e
example : tests check_9b64ef0f7cd7_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文节选
第十五条（节选）　畜禽养殖者自行建设的污染防治配套设施，应当确保其正常运行并建立相关设施运行管理台账。
并列行为核对
-/
def check_6d3924ce6023_15 : Rule := ⟨"畜禽养殖者自行建设的污染防治配套设施，", "确保其正常运行", .none, "建立相关设施运行管理台账"⟩
theorem rule_6d3924ce6023_15 (e : Evidence) :
    review check_6d3924ce6023_15 e = .met ↔ fulfilled check_6d3924ce6023_15 e :=
  met_iff check_6d3924ce6023_15 e
example : tests check_6d3924ce6023_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黄冈市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f836f32709
原文节选
第十条（节选）　市、县（市、区）人民政府应当每五年对革命遗址遗迹进行一次普查，建立革命遗址遗迹数据库，编制革命遗址遗迹保护名录并向社会公布。
并列公开核对
-/
def check_4b8fcd4debff_10 : Rule := ⟨"市、县（市、区）人民政府", "每五年对革命遗址遗迹进行一次普查，建立革命遗址遗迹数据库，编制革命遗址遗迹保护名录", .audience "向社会", "公布"⟩
theorem rule_4b8fcd4debff_10 (e : Evidence) :
    review check_4b8fcd4debff_10 e = .met ↔ fulfilled check_4b8fcd4debff_10 e :=
  met_iff check_4b8fcd4debff_10 e
example : tests check_4b8fcd4debff_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
