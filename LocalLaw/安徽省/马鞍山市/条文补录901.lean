import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第十四条（节选）　符合条件的高龄、失能、残疾老年人家庭进行适老化改造的，可以给予财政补贴。
条件许可行为
-/
def check_9fdd23174186_14 : Rule := ⟨.may, some "符合条件的高龄、失能、残疾老年人家庭进行适老化改造的", none, "给予财政补贴"⟩
theorem rule_9fdd23174186_14 (x : Request) :
    basis check_9fdd23174186_14 x = .allowed ↔ established check_9fdd23174186_14 x :=
  basis_iff check_9fdd23174186_14 x
example : tests check_9fdd23174186_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第四十六条（节选）　符合条件的养老服务组织从金融机构贷款用于发展养老服务的，市、县（区）人民政府可以给予贷款贴息。
条件许可行为
-/
def check_9fdd23174186_46 : Rule := ⟨.may, some "符合条件的养老服务组织从金融机构贷款用于发展养老服务的", some "市、县（区）人民政府", "给予贷款贴息"⟩
theorem rule_9fdd23174186_46 (x : Request) :
    basis check_9fdd23174186_46 x = .allowed ↔ established check_9fdd23174186_46 x :=
  basis_iff check_9fdd23174186_46 x
example : tests check_9fdd23174186_46 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《马鞍山市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f
原文节选
第十九条（节选）　所有人修缮非国有不可移动文物时，市、县（区）人民政府可以给予适当补助。
条件许可行为
-/
def check_ca0e308ea003_19 : Rule := ⟨.may, some "所有人修缮非国有不可移动文物时", some "市、县（区）人民政府", "给予适当补助"⟩
theorem rule_ca0e308ea003_19 (x : Request) :
    basis check_ca0e308ea003_19 x = .allowed ↔ established check_ca0e308ea003_19 x :=
  basis_iff check_ca0e308ea003_19 x
example : tests check_ca0e308ea003_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《马鞍山市机动车停车管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0eef1a920a8
原文节选
第七条（节选）　建筑物业主无土地使用权的，城市管理部门可以设置临时公共停车设施。
条件许可行为
-/
def check_c77c1758e643_7 : Rule := ⟨.may, some "建筑物业主无土地使用权的", some "城市管理部门", "设置临时公共停车设施"⟩
theorem rule_c77c1758e643_7 (x : Request) :
    basis check_c77c1758e643_7 x = .allowed ↔ established check_c77c1758e643_7 x :=
  basis_iff check_c77c1758e643_7 x
example : tests check_c77c1758e643_7 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《马鞍山市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd9146ee2
原文节选
第八条（节选）　公民、法人和其他组织可以向文化主管部门提出列入代表性项目名录的申请或者建议。
主体许可行为
-/
def check_db93bfc20414_8 : Rule := ⟨.may, none, some "公民、法人和其他组织", "向文化主管部门提出列入代表性项目名录的申请或者建议"⟩
theorem rule_db93bfc20414_8 (x : Request) :
    basis check_db93bfc20414_8 x = .allowed ↔ established check_db93bfc20414_8 x :=
  basis_iff check_db93bfc20414_8 x
example : tests check_db93bfc20414_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
