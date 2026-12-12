import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第七条（节选）　国家机关、社会团体、企业事业组织、公民可以向市人民代表大会常务委员会提出立法建议。
主体许可行为
-/
def check_d653614b330a_7 : Rule := ⟨.may, none, some "国家机关、社会团体、企业事业组织、公民", "向市人民代表大会常务委员会提出立法建议"⟩
theorem rule_d653614b330a_7 (x : Request) :
    basis check_d653614b330a_7 x = .allowed ↔ established check_d653614b330a_7 x :=
  basis_iff check_d653614b330a_7 x
example : tests check_d653614b330a_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第三十三条（节选）　常务委员会审议法规案时，可以采取分组会议、联组会议、全体会议的形式进行。
条件许可行为
-/
def check_d653614b330a_33 : Rule := ⟨.may, some "常务委员会审议法规案时", none, "采取分组会议、联组会议、全体会议的形式进行"⟩
theorem rule_d653614b330a_33 (x : Request) :
    basis check_d653614b330a_33 x = .allowed ↔ established check_d653614b330a_33 x :=
  basis_iff check_d653614b330a_33 x
example : tests check_d653614b330a_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第五十条（节选）　市人民代表大会及其常务委员会可以与相关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制。
主体许可行为
-/
def check_d653614b330a_50 : Rule := ⟨.may, none, some "市人民代表大会及其常务委员会", "与相关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制"⟩
theorem rule_d653614b330a_50 (x : Request) :
    basis check_d653614b330a_50 x = .allowed ↔ established check_d653614b330a_50 x :=
  basis_iff check_d653614b330a_50 x
example : tests check_d653614b330a_50 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第五十四条（节选）　有关专门委员会、法制工作机构可以组织对有关法规或者法规中有关规定进行立法后评估。
主体许可行为
-/
def check_d653614b330a_54 : Rule := ⟨.may, none, some "有关专门委员会、法制工作机构", "组织对有关法规或者法规中有关规定进行立法后评估"⟩
theorem rule_d653614b330a_54 (x : Request) :
    basis check_d653614b330a_54 x = .allowed ↔ established check_d653614b330a_54 x :=
  basis_iff check_d653614b330a_54 x
example : tests check_d653614b330a_54 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《六盘水市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066147eac6d72
原文节选
第六条（节选）　任何单位或者个人有权对违反城市山体保护的行为进行投诉和举报。
主体权利行使
-/
def check_32e302150251_6 : Rule := ⟨.right, none, some "任何单位或者个人", "对违反城市山体保护的行为进行投诉和举报"⟩
theorem rule_32e302150251_6 (x : Request) :
    basis check_32e302150251_6 x = .entitled ↔ established check_32e302150251_6 x :=
  basis_iff check_32e302150251_6 x
example : tests check_32e302150251_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文节选
第十五条（节选）　任何单位和个人有权对违反生活垃圾分类投放、收集、运输、处理过程中的违法行为进行举报。
主体权利行使
-/
def check_df16c6745c49_15 : Rule := ⟨.right, none, some "任何单位和个人", "对违反生活垃圾分类投放、收集、运输、处理过程中的违法行为进行举报"⟩
theorem rule_df16c6745c49_15 (x : Request) :
    basis check_df16c6745c49_15 x = .entitled ↔ established check_df16c6745c49_15 x :=
  basis_iff check_df16c6745c49_15 x
example : tests check_df16c6745c49_15 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《六盘水市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06613adbe6d67
原文节选
第二十三条（节选）　生态环境主管部门可以采用电子标签、电子围栏、远程排放管理系统等技术手段对非道路移动机械大气污染物排放状况进行监督管理。
主体许可行为
-/
def check_1967c8443af3_23 : Rule := ⟨.may, none, some "生态环境主管部门", "采用电子标签、电子围栏、远程排放管理系统等技术手段对非道路移动机械大气污染物排放状况进行监督管理"⟩
theorem rule_1967c8443af3_23 (x : Request) :
    basis check_1967c8443af3_23 x = .allowed ↔ established check_1967c8443af3_23 x :=
  basis_iff check_1967c8443af3_23 x
example : tests check_1967c8443af3_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《六盘水市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0661538062426
原文节选
第六条（节选）　任何单位和个人有权投诉、举报破坏韭菜坪景区景观、资源、环境和公共设施的行为。
主体权利行使
-/
def check_d6174c76a2a0_6 : Rule := ⟨.right, none, some "任何单位和个人", "投诉、举报破坏韭菜坪景区景观、资源、环境和公共设施的行为"⟩
theorem rule_d6174c76a2a0_6 (x : Request) :
    basis check_d6174c76a2a0_6 x = .entitled ↔ established check_d6174c76a2a0_6 x :=
  basis_iff check_d6174c76a2a0_6 x
example : tests check_d6174c76a2a0_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
