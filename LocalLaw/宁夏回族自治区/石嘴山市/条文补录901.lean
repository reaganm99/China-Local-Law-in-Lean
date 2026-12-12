import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第六条（节选）　市人民代表大会及其常务委员会可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规。
主体许可行为
-/
def check_0230585ca992_6 : Rule := ⟨.may, none, some "市人民代表大会及其常务委员会", "对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规"⟩
theorem rule_0230585ca992_6 (x : Request) :
    basis check_0230585ca992_6 x = .allowed ↔ established check_0230585ca992_6 x :=
  basis_iff check_0230585ca992_6 x
example : tests check_0230585ca992_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第五十条（节选）　有关专门委员会或者常务委员会有关工作机构可以组织政协委员、民主党派、工商联、无党派人士、人民团体、社会组织等有序参与地方立法协商工作。
主体许可行为
-/
def check_0230585ca992_50 : Rule := ⟨.may, none, some "有关专门委员会或者常务委员会有关工作机构", "组织政协委员、民主党派、工商联、无党派人士、人民团体、社会组织等有序参与地方立法协商工作"⟩
theorem rule_0230585ca992_50 (x : Request) :
    basis check_0230585ca992_50 x = .allowed ↔ established check_0230585ca992_50 x :=
  basis_iff check_0230585ca992_50 x
example : tests check_0230585ca992_50 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《石嘴山市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a92ae7753e08
原文节选
第七条（节选）　任何单位和个人有权对破坏城市公园环境和设施的行为进行投诉和举报；
主体权利行使
-/
def check_216f9cbd1eb5_7 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏城市公园环境和设施的行为进行投诉和举报"⟩
theorem rule_216f9cbd1eb5_7 (x : Request) :
    basis check_216f9cbd1eb5_7 x = .entitled ↔ established check_216f9cbd1eb5_7 x :=
  basis_iff check_216f9cbd1eb5_7 x
example : tests check_216f9cbd1eb5_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《石嘴山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f9f88326a1
原文节选
第二十七条（节选）　土壤污染责任主体灭失或者责任人无法认定的，市、县（区）人民政府及其有关部门可以根据实际情况组织实施土壤污染风险管控和修复。
条件许可行为
-/
def check_5a84f254ab96_27 : Rule := ⟨.may, some "土壤污染责任主体灭失或者责任人无法认定的", some "市、县（区）人民政府及其有关部门", "根据实际情况组织实施土壤污染风险管控和修复"⟩
theorem rule_5a84f254ab96_27 (x : Request) :
    basis check_5a84f254ab96_27 x = .allowed ↔ established check_5a84f254ab96_27 x :=
  basis_iff check_5a84f254ab96_27 x
example : tests check_5a84f254ab96_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《石嘴山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ef79cc7e13
原文节选
第七条（节选）　公民、法人和其他组织有权对破坏、损坏等危害工业遗产的行为进行劝阻、举报。
主体权利行使
-/
def check_5d52a1278cf9_7 : Rule := ⟨.right, none, some "公民、法人和其他组织", "对破坏、损坏等危害工业遗产的行为进行劝阻、举报"⟩
theorem rule_5d52a1278cf9_7 (x : Request) :
    basis check_5d52a1278cf9_7 x = .entitled ↔ established check_5d52a1278cf9_7 x :=
  basis_iff check_5d52a1278cf9_7 x
example : tests check_5d52a1278cf9_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文节选
第二十八条（节选）　居（村）民委员会可以指派人员列席会议。
主体许可行为
-/
def check_e18d872fbe8c_28 : Rule := ⟨.may, none, some "居（村）民委员会", "指派人员列席会议"⟩
theorem rule_e18d872fbe8c_28 (x : Request) :
    basis check_e18d872fbe8c_28 x = .allowed ↔ established check_e18d872fbe8c_28 x :=
  basis_iff check_e18d872fbe8c_28 x
example : tests check_e18d872fbe8c_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文节选
第五十一条（节选）　紧急情况下需要维修建筑物及其附属设施的，业主大会或者业主委员会可以依法申请使用建筑物及其附属设施的维修资金。
条件许可行为
-/
def check_e18d872fbe8c_51 : Rule := ⟨.may, some "紧急情况下需要维修建筑物及其附属设施的", some "业主大会或者业主委员会", "依法申请使用建筑物及其附属设施的维修资金"⟩
theorem rule_e18d872fbe8c_51 (x : Request) :
    basis check_e18d872fbe8c_51 x = .allowed ↔ established check_e18d872fbe8c_51 x :=
  basis_iff check_e18d872fbe8c_51 x
example : tests check_e18d872fbe8c_51 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
