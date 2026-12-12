import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《青岛市中小学校规划建设和校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df3da91e19
原文节选
第十八条（节选）　经当地人民政府批准停办公办中小学校的，原有校舍的处置收益应当优先用于教育事业。
履行方式限定核对
-/
def check_ac34d7313b31_18 : Rule :=
  ⟨"经当地人民政府批准停办公办中小学校的，原有校舍的处置收益应当", "用于教育事业", .priority, none⟩
theorem rule_ac34d7313b31_18 (e : Evidence) :
    review check_ac34d7313b31_18 e = .met ↔ fulfilled check_ac34d7313b31_18 e :=
  met_iff check_ac34d7313b31_18 e
example : tests check_ac34d7313b31_18 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
原文节选
第三十七条（节选）　公民、法人和其他组织发现综合行政执法部门及其工作人员违法行使职权或者行政不作为的，有权向有关机关检举、控告，接到检举、控告的机关应当及时核实处理。
履行时间限定核对
-/
def check_606dcbaa7d03_37 : Rule :=
  ⟨"公民、法人和其他组织发现综合行政执法部门及其工作人员违法行使职权或者行政不作为的，有权向有关机关检举、控告，接到检举、控告的机关应当", "核实处理", .timely, none⟩
theorem rule_606dcbaa7d03_37 (e : Evidence) :
    review check_606dcbaa7d03_37 e = .met ↔ fulfilled check_606dcbaa7d03_37 e :=
  met_iff check_606dcbaa7d03_37 e
example : tests check_606dcbaa7d03_37 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市实施《中华人民共和国老年人权益保障法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128230dad6515
原文节选
第十七条（节选）　居住在老年人自有或者承租住房中的成年子女或者其他亲属,获得其他住房后，老年人不同意其继续居住的,应当及时迁出。
履行时间限定核对
-/
def check_18ac2ae92b39_17 : Rule :=
  ⟨"居住在老年人自有或者承租住房中的成年子女或者其他亲属,获得其他住房后，老年人不同意其继续居住的,应当", "迁出", .timely, none⟩
theorem rule_18ac2ae92b39_17 (e : Evidence) :
    review check_18ac2ae92b39_17 e = .met ↔ fulfilled check_18ac2ae92b39_17 e :=
  met_iff check_18ac2ae92b39_17 e
example : tests check_18ac2ae92b39_17 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文节选
第十八条（节选）　其中，人员密集场所的房屋超过设计使用年限后继续使用的，其房屋使用安全责任人应当每年向区（市）房屋行政主管部门提交房屋安全情况报告。
履行时间限定核对
-/
def check_967f3f687f43_18 : Rule :=
  ⟨"其中，人员密集场所的房屋超过设计使用年限后继续使用的，其房屋使用安全责任人应当", "向区（市）房屋行政主管部门提交房屋安全情况报告", .annual, none⟩
theorem rule_967f3f687f43_18 (e : Evidence) :
    review check_967f3f687f43_18 e = .met ↔ fulfilled check_967f3f687f43_18 e :=
  met_iff check_967f3f687f43_18 e
example : tests check_967f3f687f43_18 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文节选
第三十五条（节选）　大型群众性活动的组织者或者承办者应当主动向当地气象主管机构获取气象预报和气象灾害预警信息，
履行方式限定核对
-/
def check_b8060134f688_35 : Rule :=
  ⟨"大型群众性活动的组织者或者承办者应当", "向当地气象主管机构获取气象预报和气象灾害预警信息", .proactive, none⟩
theorem rule_b8060134f688_35 (e : Evidence) :
    review check_b8060134f688_35 e = .met ↔ fulfilled check_b8060134f688_35 e :=
  met_iff check_b8060134f688_35 e
example : tests check_b8060134f688_35 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
