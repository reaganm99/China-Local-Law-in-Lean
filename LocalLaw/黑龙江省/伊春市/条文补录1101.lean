import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
原文节选
第八条（节选）　市、县（市）、区人民政府应当引进和培养城市绿化人才，建设绿化专家团队和人才梯队。
并列两项任务
-/
def check_e84057daca7b_8 : Rule := ⟨"市、县（市）、区人民政府", "引进和培养城市绿化人才", "建设绿化专家团队和人才梯队", []⟩
theorem rule_e84057daca7b_8 (x : Record) :
    review check_e84057daca7b_8 x = .missing ↔ gap check_e84057daca7b_8 x :=
  missing_iff check_e84057daca7b_8 x
example : tests check_e84057daca7b_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《伊春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be310af763a6f
原文节选
第十六条（节选）　市、县（市）区精神文明建设指导委员会应当建立健全工作联动机制，统筹协调和推动不文明行为治理工作。
并列两项任务
-/
def check_4fdea2e1b9e2_16 : Rule := ⟨"市、县（市）区精神文明建设指导委员会", "建立健全工作联动机制", "统筹协调和推动不文明行为治理工作", []⟩
theorem rule_4fdea2e1b9e2_16 (x : Record) :
    review check_4fdea2e1b9e2_16 x = .missing ↔ gap check_4fdea2e1b9e2_16 x :=
  missing_iff check_4fdea2e1b9e2_16 x
example : tests check_4fdea2e1b9e2_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《伊春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be310af763a6f
原文节选
第二十条（节选）　市、县（市）区精神文明建设指导委员会应当建立和完善相关制度，做好文明城市建设工作，推进文明城市、文明村镇、文明单位、文明家庭、文明校园等创建活动，培育精神文明建设特色品牌。
并列四项任务
-/
def check_4fdea2e1b9e2_20 : Rule := ⟨"市、县（市）区精神文明建设指导委员会", "建立和完善相关制度", "做好文明城市建设工作", ["推进文明城市、文明村镇、文明单位、文明家庭、文明校园等创建活动", "培育精神文明建设特色品牌"]⟩
theorem rule_4fdea2e1b9e2_20 (x : Record) :
    review check_4fdea2e1b9e2_20 x = .missing ↔ gap check_4fdea2e1b9e2_20 x :=
  missing_iff check_4fdea2e1b9e2_20 x
example : tests check_4fdea2e1b9e2_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《伊春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be310af763a6f
原文节选
第二十五条（节选）　市、县（市）区精神文明建设指导委员会应当建立文明行为表彰奖励制度，建立健全道德先进人物的礼遇和困难帮扶制度。
并列两项任务
-/
def check_4fdea2e1b9e2_25 : Rule := ⟨"市、县（市）区精神文明建设指导委员会", "建立文明行为表彰奖励制度", "建立健全道德先进人物的礼遇和困难帮扶制度", []⟩
theorem rule_4fdea2e1b9e2_25 (x : Record) :
    review check_4fdea2e1b9e2_25 x = .missing ↔ gap check_4fdea2e1b9e2_25 x :=
  missing_iff check_4fdea2e1b9e2_25 x
example : tests check_4fdea2e1b9e2_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《伊春市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e5cd9c054cf
原文节选
第四条（节选）　市、县级人民政府应当加强对餐厨废弃物管理工作的统一领导，建立健全协调机制，统筹规划建设餐厨废弃物处置设施，提高无害化处理和资源化利用能力。
并列四项任务
-/
def check_7e07b7ef9d38_4 : Rule := ⟨"市、县级人民政府", "加强对餐厨废弃物管理工作的统一领导", "建立健全协调机制", ["统筹规划建设餐厨废弃物处置设施", "提高无害化处理和资源化利用能力"]⟩
theorem rule_7e07b7ef9d38_4 (x : Record) :
    review check_7e07b7ef9d38_4 x = .missing ↔ gap check_7e07b7ef9d38_4 x :=
  missing_iff check_7e07b7ef9d38_4 x
example : tests check_7e07b7ef9d38_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
