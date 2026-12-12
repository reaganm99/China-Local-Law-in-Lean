import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第十四条（节选）　城市供水企业对其管理的城市供水专用水库、引水渠道、取水口、泵站、井群、输（配）水管网、贸易结算水表、净（配）水厂、消火栓、测压点、阀门井等设施，应当定期检修，
履行时间限定核对
-/
def check_76fc65901529_14 : Rule :=
  ⟨"城市供水企业对其管理的城市供水专用水库、引水渠道、取水口、泵站、井群、输（配）水管网、贸易结算水表、净（配）水厂、消火栓、测压点、阀门井等设施，应当", "检修", .periodic, none⟩
theorem rule_76fc65901529_14 (e : Evidence) :
    review check_76fc65901529_14 e = .met ↔ fulfilled check_76fc65901529_14 e :=
  met_iff check_76fc65901529_14 e
example : tests check_76fc65901529_14 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第四十九条（节选）　市政、园林绿化、环境卫生、工程施工和景观用水等，应当优先使用江水、河水、湖水、雨水或者再生水。
履行方式限定核对
-/
def check_76fc65901529_49 : Rule :=
  ⟨"市政、园林绿化、环境卫生、工程施工和景观用水等，应当", "使用江水、河水、湖水、雨水或者再生水", .priority, none⟩
theorem rule_76fc65901529_49 (e : Evidence) :
    review check_76fc65901529_49 e = .met ↔ fulfilled check_76fc65901529_49 e :=
  met_iff check_76fc65901529_49 e
example : tests check_76fc65901529_49 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128756498334d
原文节选
第十五条（节选）　前两款涉及国家规定由地方财政给予补贴的，地方财政应当及时补贴。
履行时间限定核对
-/
def check_608bec242744_15 : Rule :=
  ⟨"前两款涉及国家规定由地方财政给予补贴的，地方财政应当", "补贴", .timely, none⟩
theorem rule_608bec242744_15 (e : Evidence) :
    review check_608bec242744_15 e = .met ↔ fulfilled check_608bec242744_15 e :=
  met_iff check_608bec242744_15 e
example : tests check_608bec242744_15 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128756498334d
原文节选
第二十六条（节选）　对符合购买经济适用房和承租廉租房条件的优抚对象，有关单位应当优先安排购买或者承租。
履行方式限定核对
-/
def check_608bec242744_26 : Rule :=
  ⟨"对符合购买经济适用房和承租廉租房条件的优抚对象，有关单位应当", "安排购买或者承租", .priority, none⟩
theorem rule_608bec242744_26 (e : Evidence) :
    review check_608bec242744_26 e = .met ↔ fulfilled check_608bec242744_26 e :=
  met_iff check_608bec242744_26 e
example : tests check_608bec242744_26 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文节选
第十四条（节选）　疏干排水或者施工降水的退水，应当优先排入自然水体。
履行方式限定核对
-/
def check_05eb593f5e0d_14 : Rule :=
  ⟨"疏干排水或者施工降水的退水，应当", "排入自然水体", .priority, none⟩
theorem rule_05eb593f5e0d_14 (e : Evidence) :
    review check_05eb593f5e0d_14 e = .met ↔ fulfilled check_05eb593f5e0d_14 e :=
  met_iff check_05eb593f5e0d_14 e
example : tests check_05eb593f5e0d_14 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ebab588b
原文节选
第九条（节选）　城乡规划、国土资源主管部门在受理建设单位有关申请时，对属于本条例第八条规定的建设项目，应当书面告知建设单位报市国家安全机关进行涉及国家安全事项审查，
履行方式限定核对
-/
def check_34ea27415a29_9 : Rule :=
  ⟨"城乡规划、国土资源主管部门在受理建设单位有关申请时，对属于本条例第八条规定的建设项目，应当", "告知建设单位报市国家安全机关进行涉及国家安全事项审查", .written, none⟩
theorem rule_34ea27415a29_9 (e : Evidence) :
    review check_34ea27415a29_9 e = .met ↔ fulfilled check_34ea27415a29_9 e :=
  met_iff check_34ea27415a29_9 e
example : tests check_34ea27415a29_9 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

end LocalLaw.Supplement
