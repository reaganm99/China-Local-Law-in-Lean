import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第五十五条（节选）　违反本条例规定，有下列情形之一的，由主管部门责令改正，对相关单位和责任人员依法给予处罚:（一）对见义勇为负伤人员的急救治疗拒绝、拖延、推诿的；（二）无法定事由、非经法定程序解除见义勇为致残人员劳动关系的；
按共同前提逐项核对前两项归属
-/
def check_58f8394d5e5b_55 : Rule :=
  ⟨"违反本条例规定，有下列情形之一的，由主管部门责令改正，对相关单位和责任人员依法给予处罚", .member, "对见义勇为负伤人员的急救治疗拒绝、拖延、推诿的", "无法定事由、非经法定程序解除见义勇为致残人员劳动关系的"⟩
theorem rule_58f8394d5e5b_55 (e : Evidence) (i : Position) :
    review check_58f8394d5e5b_55 e i = .listed ↔
    e.applies check_58f8394d5e5b_55 i (words check_58f8394d5e5b_55 i) = .yes ∧
    e.fact check_58f8394d5e5b_55 i (words check_58f8394d5e5b_55 i) = .yes :=
  positive_iff check_58f8394d5e5b_55 e i
example : tests check_58f8394d5e5b_55 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《无锡市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b
原文节选
第十条（节选）　社区戒毒康复工作机构负责社区戒毒康复的日常工作，履行以下职责：（一）拟定社区戒毒康复工作计划，落实社区戒毒康复工作措施；（二）办理社区戒毒康复人员的接收和报到手续，与社区戒毒康复人员签订协议；
按共同前提逐项核对前两项归属
-/
def check_53e35a4c877b_10 : Rule :=
  ⟨"社区戒毒康复工作机构负责社区戒毒康复的日常工作，履行以下职责", .member, "拟定社区戒毒康复工作计划，落实社区戒毒康复工作措施", "办理社区戒毒康复人员的接收和报到手续，与社区戒毒康复人员签订协议"⟩
theorem rule_53e35a4c877b_10 (e : Evidence) (i : Position) :
    review check_53e35a4c877b_10 e i = .listed ↔
    e.applies check_53e35a4c877b_10 i (words check_53e35a4c877b_10 i) = .yes ∧
    e.fact check_53e35a4c877b_10 i (words check_53e35a4c877b_10 i) = .yes :=
  positive_iff check_53e35a4c877b_10 e i
example : tests check_53e35a4c877b_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《无锡市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b
原文节选
第十二条（节选）　社区戒毒康复工作小组负责具体实施社区戒毒康复工作，履行以下职责：（一）根据风险评估结果，落实社区戒毒康复人员分类分级管理措施；（二）建立社区戒毒康复人员个人档案，实行信息化管理；
按共同前提逐项核对前两项归属
-/
def check_53e35a4c877b_12 : Rule :=
  ⟨"社区戒毒康复工作小组负责具体实施社区戒毒康复工作，履行以下职责", .member, "根据风险评估结果，落实社区戒毒康复人员分类分级管理措施", "建立社区戒毒康复人员个人档案，实行信息化管理"⟩
theorem rule_53e35a4c877b_12 (e : Evidence) (i : Position) :
    review check_53e35a4c877b_12 e i = .listed ↔
    e.applies check_53e35a4c877b_12 i (words check_53e35a4c877b_12 i) = .yes ∧
    e.fact check_53e35a4c877b_12 i (words check_53e35a4c877b_12 i) = .yes :=
  positive_iff check_53e35a4c877b_12 e i
example : tests check_53e35a4c877b_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《无锡市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b
原文节选
第三十七条（节选）　镇人民政府、街道办事处以及公安、民政等部门的工作人员在社区戒毒康复工作中有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）泄露戒毒康复人员个人信息的；（二）侮辱、虐待、体罚社区戒毒康复人员的；
按共同前提逐项核对前两项归属
-/
def check_53e35a4c877b_37 : Rule :=
  ⟨"镇人民政府、街道办事处以及公安、民政等部门的工作人员在社区戒毒康复工作中有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任", .member, "泄露戒毒康复人员个人信息的", "侮辱、虐待、体罚社区戒毒康复人员的"⟩
theorem rule_53e35a4c877b_37 (e : Evidence) (i : Position) :
    review check_53e35a4c877b_37 e i = .listed ↔
    e.applies check_53e35a4c877b_37 i (words check_53e35a4c877b_37 i) = .yes ∧
    e.fact check_53e35a4c877b_37 i (words check_53e35a4c877b_37 i) = .yes :=
  positive_iff check_53e35a4c877b_37 e i
example : tests check_53e35a4c877b_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
