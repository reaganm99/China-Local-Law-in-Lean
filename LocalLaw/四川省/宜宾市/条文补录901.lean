import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第十三条（节选）　国家机关、社会组织、企业事业单位以及公民可以向市人民代表大会常务委员会提出制定、修改或者废止地方性法规的建议。
主体许可行为
-/
def check_6debdb6cee23_13 : Rule := ⟨.may, none, some "国家机关、社会组织、企业事业单位以及公民", "向市人民代表大会常务委员会提出制定、修改或者废止地方性法规的建议"⟩
theorem rule_6debdb6cee23_13 (x : Request) :
    basis check_6debdb6cee23_13 x = .allowed ↔ established check_6debdb6cee23_13 x :=
  basis_iff check_6debdb6cee23_13 x
example : tests check_6debdb6cee23_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文节选
第九条（节选）　任何组织和个人有权对损毁、侵占、破坏地下管线的行为进行制止和投诉举报。
主体权利行使
-/
def check_5791222809b9_9 : Rule := ⟨.right, none, some "任何组织和个人", "对损毁、侵占、破坏地下管线的行为进行制止和投诉举报"⟩
theorem rule_5791222809b9_9 (x : Request) :
    basis check_5791222809b9_9 x = .entitled ↔ established check_5791222809b9_9 x :=
  basis_iff check_5791222809b9_9 x
example : tests check_5791222809b9_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文节选
第十六条（节选）　市、县级人民政府城镇绿化建设管理主管部门可以委托具有相应资质的质量监督机构按照有关规定对城镇绿化工程进行质量监督。
主体许可行为
-/
def check_861b96fa9ff0_16 : Rule := ⟨.may, none, some "市、县级人民政府城镇绿化建设管理主管部门", "委托具有相应资质的质量监督机构按照有关规定对城镇绿化工程进行质量监督"⟩
theorem rule_861b96fa9ff0_16 (x : Request) :
    basis check_861b96fa9ff0_16 x = .allowed ↔ established check_861b96fa9ff0_16 x :=
  basis_iff check_861b96fa9ff0_16 x
example : tests check_861b96fa9ff0_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宜宾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6
原文节选
第四十二条（节选）　非机动车驾驶人拒绝接受罚款处罚的，可以扣留其非机动车。
条件许可行为
-/
def check_614c6c0a2801_42 : Rule := ⟨.may, some "非机动车驾驶人拒绝接受罚款处罚的", none, "扣留其非机动车"⟩
theorem rule_614c6c0a2801_42 (x : Request) :
    basis check_614c6c0a2801_42 x = .allowed ↔ established check_614c6c0a2801_42 x :=
  basis_iff check_614c6c0a2801_42 x
example : tests check_614c6c0a2801_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宜宾市翠屏山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047541a9774b2
原文节选
第八条（节选）　任何单位和个人有权制止、举报破坏翠屏山生态环境、文物古迹和公共设施的行为。
主体权利行使
-/
def check_17c773133541_8 : Rule := ⟨.right, none, some "任何单位和个人", "制止、举报破坏翠屏山生态环境、文物古迹和公共设施的行为"⟩
theorem rule_17c773133541_8 (x : Request) :
    basis check_17c773133541_8 x = .entitled ↔ established check_17c773133541_8 x :=
  basis_iff check_17c773133541_8 x
example : tests check_17c773133541_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宜宾市茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c02716347e95
原文节选
第十八条（节选）　市、县级人民政府农业农村、文化旅游等主管部门可以组织有关专家学者编写茶科普读物。
主体许可行为
-/
def check_e092c89d0bea_18 : Rule := ⟨.may, none, some "市、县级人民政府农业农村、文化旅游等主管部门", "组织有关专家学者编写茶科普读物"⟩
theorem rule_e092c89d0bea_18 (x : Request) :
    basis check_e092c89d0bea_18 x = .allowed ↔ established check_e092c89d0bea_18 x :=
  basis_iff check_e092c89d0bea_18 x
example : tests check_e092c89d0bea_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
