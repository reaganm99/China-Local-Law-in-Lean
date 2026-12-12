import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《安顺市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154
原文节选
第六条（节选）　任何单位和个人有权举报和制止破坏、损坏、非法占用农村公路、公路用地、公路附属设施和影响农村公路安全的行为。
主体权利行使
-/
def check_561d2a8daa56_6 : Rule := ⟨.right, none, some "任何单位和个人", "举报和制止破坏、损坏、非法占用农村公路、公路用地、公路附属设施和影响农村公路安全的行为"⟩
theorem rule_561d2a8daa56_6 (x : Request) :
    basis check_561d2a8daa56_6 x = .entitled ↔ established check_561d2a8daa56_6 x :=
  basis_iff check_561d2a8daa56_6 x
example : tests check_561d2a8daa56_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第九条（节选）　本市国家机关、社会团体、企业事业单位、公民可以向常务委员会书面提出编制五年立法规划和年度立法计划项目的建议。
主体许可行为
-/
def check_f014f29b09b3_9 : Rule := ⟨.may, none, some "本市国家机关、社会团体、企业事业单位、公民", "向常务委员会书面提出编制五年立法规划和年度立法计划项目的建议"⟩
theorem rule_f014f29b09b3_9 (x : Request) :
    basis check_f014f29b09b3_9 x = .allowed ↔ established check_f014f29b09b3_9 x :=
  basis_iff check_f014f29b09b3_9 x
example : tests check_f014f29b09b3_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第三十三条（节选）　常务委员会会议审议法规案时，可以采取分组会议、联组会议、全体会议的形式进行。
条件许可行为
-/
def check_f014f29b09b3_33 : Rule := ⟨.may, some "常务委员会会议审议法规案时", none, "采取分组会议、联组会议、全体会议的形式进行"⟩
theorem rule_f014f29b09b3_33 (x : Request) :
    basis check_f014f29b09b3_33 x = .allowed ↔ established check_f014f29b09b3_33 x :=
  basis_iff check_f014f29b09b3_33 x
example : tests check_f014f29b09b3_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第五十七条（节选）　常务委员会可以与相关设区的市、自治州人民代表大会常务委员会建立区域协同立法工作机制。
主体许可行为
-/
def check_f014f29b09b3_57 : Rule := ⟨.may, none, some "常务委员会", "与相关设区的市、自治州人民代表大会常务委员会建立区域协同立法工作机制"⟩
theorem rule_f014f29b09b3_57 (x : Request) :
    basis check_f014f29b09b3_57 x = .allowed ↔ established check_f014f29b09b3_57 x :=
  basis_iff check_f014f29b09b3_57 x
example : tests check_f014f29b09b3_57 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文节选
第二十八条（节选）　上级精神文明建设工作指导机构可以对下级精神文明建设工作指导机构的文明行为促进工作进行考核。
主体许可行为
-/
def check_edc6d03ca419_28 : Rule := ⟨.may, none, some "上级精神文明建设工作指导机构", "对下级精神文明建设工作指导机构的文明行为促进工作进行考核"⟩
theorem rule_edc6d03ca419_28 (x : Request) :
    basis check_edc6d03ca419_28 x = .allowed ↔ established check_edc6d03ca419_28 x :=
  basis_iff check_edc6d03ca419_28 x
example : tests check_edc6d03ca419_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文节选
第三十一条（节选）　县级以上人民政府有关主管部门可以依法记录自然人、法人和非法人组织的不文明行为。
主体许可行为
-/
def check_edc6d03ca419_31 : Rule := ⟨.may, none, some "县级以上人民政府有关主管部门", "依法记录自然人、法人和非法人组织的不文明行为"⟩
theorem rule_edc6d03ca419_31 (x : Request) :
    basis check_edc6d03ca419_31 x = .allowed ↔ established check_edc6d03ca419_31 x :=
  basis_iff check_edc6d03ca419_31 x
example : tests check_edc6d03ca419_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
