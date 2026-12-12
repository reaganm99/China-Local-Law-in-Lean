import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《新乡市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3d5463f4f5a
原文节选
第十五条（节选）　非国有不可移动文物保护管理责任人对不可移动文物进行修缮、保养或者实施其他保护措施的，市、县（市、区）人民政府可以给予适当补助。
条件许可行为
-/
def check_0b76e1a64b9a_15 : Rule := ⟨.may, some "非国有不可移动文物保护管理责任人对不可移动文物进行修缮、保养或者实施其他保护措施的", some "市、县（市、区）人民政府", "给予适当补助"⟩
theorem rule_0b76e1a64b9a_15 (x : Request) :
    basis check_0b76e1a64b9a_15 x = .allowed ↔ established check_0b76e1a64b9a_15 x :=
  basis_iff check_0b76e1a64b9a_15 x
example : tests check_0b76e1a64b9a_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《新乡市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3d5463f4f5a
原文节选
第十六条（节选）　国有不可移动文物保护管理责任人不履行或者不能履行安全管理、修缮、保养职责的，市、县（市、区）人民政府可以依法变更保护管理责任人。
条件许可行为
-/
def check_0b76e1a64b9a_16 : Rule := ⟨.may, some "国有不可移动文物保护管理责任人不履行或者不能履行安全管理、修缮、保养职责的", some "市、县（市、区）人民政府", "依法变更保护管理责任人"⟩
theorem rule_0b76e1a64b9a_16 (x : Request) :
    basis check_0b76e1a64b9a_16 x = .allowed ↔ established check_0b76e1a64b9a_16 x :=
  basis_iff check_0b76e1a64b9a_16 x
example : tests check_0b76e1a64b9a_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《新乡市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3d5463f4f5a
原文节选
第二十八条（节选）　文物行政主管部门可以依法委托具备相关资质的单位在建设工程范围内进行考古调查、勘探、发掘。
主体许可行为
-/
def check_0b76e1a64b9a_28 : Rule := ⟨.may, none, some "文物行政主管部门", "依法委托具备相关资质的单位在建设工程范围内进行考古调查、勘探、发掘"⟩
theorem rule_0b76e1a64b9a_28 (x : Request) :
    basis check_0b76e1a64b9a_28 x = .allowed ↔ established check_0b76e1a64b9a_28 x :=
  basis_iff check_0b76e1a64b9a_28 x
example : tests check_0b76e1a64b9a_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《新乡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acd7c7905ae7
原文节选
第十六条（节选）　已死亡的古树名木仍具有重要景观、文化、科研价值或者重要纪念意义的，古树名木主管部门可以采取相应措施予以后续保护。
条件许可行为
-/
def check_41c80db29a2b_16 : Rule := ⟨.may, some "已死亡的古树名木仍具有重要景观、文化、科研价值或者重要纪念意义的", some "古树名木主管部门", "采取相应措施予以后续保护"⟩
theorem rule_41c80db29a2b_16 (x : Request) :
    basis check_41c80db29a2b_16 x = .allowed ↔ established check_41c80db29a2b_16 x :=
  basis_iff check_41c80db29a2b_16 x
example : tests check_41c80db29a2b_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文节选
第三十六条（节选）　有密闭收集、运输能力的，可以自行运送到指定的城市生活垃圾处理场所。
条件许可行为
-/
def check_c7acdcf67786_36 : Rule := ⟨.may, some "有密闭收集、运输能力的", none, "自行运送到指定的城市生活垃圾处理场所"⟩
theorem rule_c7acdcf67786_36 (x : Request) :
    basis check_c7acdcf67786_36 x = .allowed ↔ established check_c7acdcf67786_36 x :=
  basis_iff check_c7acdcf67786_36 x
example : tests check_c7acdcf67786_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《新乡市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
原文节选
第十五条（节选）　违反特许经营协议或者供热能力不足的，集中供热主管部门可以报请本级人民政府依法变更或者终止特许经营协议。
条件许可行为
-/
def check_31d9dd2d0ee7_15 : Rule := ⟨.may, some "违反特许经营协议或者供热能力不足的", some "集中供热主管部门", "报请本级人民政府依法变更或者终止特许经营协议"⟩
theorem rule_31d9dd2d0ee7_15 (x : Request) :
    basis check_31d9dd2d0ee7_15 x = .allowed ↔ established check_31d9dd2d0ee7_15 x :=
  basis_iff check_31d9dd2d0ee7_15 x
example : tests check_31d9dd2d0ee7_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
