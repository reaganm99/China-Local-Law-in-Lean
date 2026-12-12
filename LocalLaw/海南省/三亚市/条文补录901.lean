import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《三亚市乡村民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f36df20344f
原文节选
第十二条（节选）　市、区人民政府可以对农户和村集体经济组织的乡村民宿产业贷款提供贴息补助。
主体许可行为
-/
def check_c97512fdbe0e_12 : Rule := ⟨.may, none, some "市、区人民政府", "对农户和村集体经济组织的乡村民宿产业贷款提供贴息补助"⟩
theorem rule_c97512fdbe0e_12 (x : Request) :
    basis check_c97512fdbe0e_12 x = .allowed ↔ established check_c97512fdbe0e_12 x :=
  basis_iff check_c97512fdbe0e_12 x
example : tests check_c97512fdbe0e_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第二十九条（节选）　主任会议认为地方性法规案有重大问题需要进一步研究修改的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_f499fe853f4c_29 : Rule := ⟨.may, some "主任会议认为地方性法规案有重大问题需要进一步研究修改的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_f499fe853f4c_29 (x : Request) :
    basis check_f499fe853f4c_29 x = .allowed ↔ established check_f499fe853f4c_29 x :=
  basis_iff check_f499fe853f4c_29 x
example : tests check_f499fe853f4c_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第六十四条（节选）　市人民代表大会有关专门委员会、常务委员会工作机构可以组织对本市有关地方性法规或者法规中有关规定进行立法后评估。
主体许可行为
-/
def check_f499fe853f4c_64 : Rule := ⟨.may, none, some "市人民代表大会有关专门委员会、常务委员会工作机构", "组织对本市有关地方性法规或者法规中有关规定进行立法后评估"⟩
theorem rule_f499fe853f4c_64 (x : Request) :
    basis check_f499fe853f4c_64 x = .allowed ↔ established check_f499fe853f4c_64 x :=
  basis_iff check_f499fe853f4c_64 x
example : tests check_f499fe853f4c_64 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《三亚市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eeed0c8aa43e2
原文节选
第十五条（节选）　业主可以通过提取住宅专项维修资金、住房公积金、引入社会资本参与等方式筹措费用。
主体许可行为
-/
def check_c81e1785719e_15 : Rule := ⟨.may, none, some "业主", "通过提取住宅专项维修资金、住房公积金、引入社会资本参与等方式筹措费用"⟩
theorem rule_c81e1785719e_15 (x : Request) :
    basis check_c81e1785719e_15 x = .allowed ↔ established check_c81e1785719e_15 x :=
  basis_iff check_c81e1785719e_15 x
example : tests check_c81e1785719e_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《三亚市白鹭公园保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c97b34d11
原文节选
第二十三条（节选）　情节严重的，市园林行政管理部门可以提请工商行政管理部门吊销其营业执照。
条件许可行为
-/
def check_0ceddbb4cf84_23 : Rule := ⟨.may, some "情节严重的", some "市园林行政管理部门", "提请工商行政管理部门吊销其营业执照"⟩
theorem rule_0ceddbb4cf84_23 (x : Request) :
    basis check_0ceddbb4cf84_23 x = .allowed ↔ established check_0ceddbb4cf84_23 x :=
  basis_iff check_0ceddbb4cf84_23 x
example : tests check_0ceddbb4cf84_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第三十四条（节选）　提出质询案的常务委员会组成人员过半数对受质询机关的答复不满意时，可以要求其再作答复。
条件许可行为
-/
def check_5c7e6830570b_34 : Rule := ⟨.may, some "提出质询案的常务委员会组成人员过半数对受质询机关的答复不满意时", none, "要求其再作答复"⟩
theorem rule_5c7e6830570b_34 (x : Request) :
    basis check_5c7e6830570b_34 x = .allowed ↔ established check_5c7e6830570b_34 x :=
  basis_iff check_5c7e6830570b_34 x
example : tests check_5c7e6830570b_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
