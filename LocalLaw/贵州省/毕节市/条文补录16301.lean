import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《毕节市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8714448c5b64
原文节选
第三十条（节选）　各级人民政府、有关部门及其工作人员违反法律、法规规定，有下列损害营商环境情形的，由有权机关责令改正，逾期不改正的，县级以上人民政府投资促进部门可以向同级人民政府提出处理建议；造成严重后果的，对直接负责的主管人员和其他直接责任人员依法给予政务处分：（一）不平等对待各类市场主体的；（二）增设行政审批事项前置条件以及行政审批办理环节、办理条件和所需材料，或者违反规定延长办理时限的；
按引导语核对前两项的归属
-/
def check_ec73b1adfc24_30 : Rule :=
  ⟨"各级人民政府、有关部门及其工作人员违反法律、法规规定，有下列损害营商环境情形的，由有权机关责令改正，逾期不改正的，县级以上人民政府投资促进部门可以向同级人民政府提出处理建议；造成严重后果的，对直接负责的主管人员和其他直接责任人员依法给予政务处分", .member, "不平等对待各类市场主体的", "增设行政审批事项前置条件以及行政审批办理环节、办理条件和所需材料，或者违反规定延长办理时限的"⟩
theorem rule_ec73b1adfc24_30 (e : Evidence) (i : Position) :
    review check_ec73b1adfc24_30 e i = .listed ↔
    e.applies check_ec73b1adfc24_30 i (words check_ec73b1adfc24_30 i) = .yes ∧
    e.fact check_ec73b1adfc24_30 i (words check_ec73b1adfc24_30 i) = .yes :=
  positive_iff check_ec73b1adfc24_30 e i
example : tests check_ec73b1adfc24_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《毕节市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
原文节选
第十五条（节选）　培育文明乡风，自觉遵守乡村文明行为规范：（一）保持房前屋后卫生、整洁，及时清理畜禽粪便，不堆放农家肥；（二）不乱占耕地，违规建造、改造房屋；
按引导语核对前两项的归属
-/
def check_4000e221409e_15 : Rule :=
  ⟨"培育文明乡风，自觉遵守乡村文明行为规范", .member, "保持房前屋后卫生、整洁，及时清理畜禽粪便，不堆放农家肥", "不乱占耕地，违规建造、改造房屋"⟩
theorem rule_4000e221409e_15 (e : Evidence) (i : Position) :
    review check_4000e221409e_15 e i = .listed ↔
    e.applies check_4000e221409e_15 i (words check_4000e221409e_15 i) = .yes ∧
    e.fact check_4000e221409e_15 i (words check_4000e221409e_15 i) = .yes :=
  positive_iff check_4000e221409e_15 e i
example : tests check_4000e221409e_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文节选
第七条（节选）　鼓励物业管理纠纷按照下列方式化解：（一）业主之间的物业管理纠纷。可以由业主委员会组织，业主、物业服务人为主体，邀请网格长、网格员、联户长等参与的方式进行调解；（二）业主与物业服务人之间的物业管理纠纷。
按引导语核对前两项的归属
-/
def check_b1a783e046e3_7 : Rule :=
  ⟨"鼓励物业管理纠纷按照下列方式化解", .member, "业主之间的物业管理纠纷。可以由业主委员会组织，业主、物业服务人为主体，邀请网格长、网格员、联户长等参与的方式进行调解", "业主与物业服务人之间的物业管理纠纷"⟩
theorem rule_b1a783e046e3_7 (e : Evidence) (i : Position) :
    review check_b1a783e046e3_7 e i = .listed ↔
    e.applies check_b1a783e046e3_7 i (words check_b1a783e046e3_7 i) = .yes ∧
    e.fact check_b1a783e046e3_7 i (words check_b1a783e046e3_7 i) = .yes :=
  positive_iff check_b1a783e046e3_7 e i
example : tests check_b1a783e046e3_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文节选
第九条（节选）　物业管理区域内的以下部分属于业主共有：（一）道路、绿地，城镇公共道路、城镇公共绿地或者明示属于个人的除外；（二）占用业主共有的道路或者其他场地用于停放汽车、摩托车、电瓶车的车位（库）；
按引导语核对前两项的归属
-/
def check_b1a783e046e3_9 : Rule :=
  ⟨"物业管理区域内的以下部分属于业主共有", .member, "道路、绿地，城镇公共道路、城镇公共绿地或者明示属于个人的除外", "占用业主共有的道路或者其他场地用于停放汽车、摩托车、电瓶车的车位（库）"⟩
theorem rule_b1a783e046e3_9 (e : Evidence) (i : Position) :
    review check_b1a783e046e3_9 e i = .listed ↔
    e.applies check_b1a783e046e3_9 i (words check_b1a783e046e3_9 i) = .yes ∧
    e.fact check_b1a783e046e3_9 i (words check_b1a783e046e3_9 i) = .yes :=
  positive_iff check_b1a783e046e3_9 e i
example : tests check_b1a783e046e3_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
