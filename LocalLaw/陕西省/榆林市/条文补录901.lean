import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第六十五条（节选）　市人民政府可以根据法律、行政法规和本省、市的地方性法规对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方政府规章。
主体许可行为
-/
def check_ddab9aed31ca_65 : Rule := ⟨.may, none, some "市人民政府", "根据法律、行政法规和本省、市的地方性法规对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方政府规章"⟩
theorem rule_ddab9aed31ca_65 (x : Request) :
    basis check_ddab9aed31ca_65 x = .allowed ↔ established check_ddab9aed31ca_65 x :=
  basis_iff check_ddab9aed31ca_65 x
example : tests check_ddab9aed31ca_65 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《榆林市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e
原文节选
第十九条（节选）　住宅小区周边道路具备节假日、夜间等时段性停车条件的，公安机关交通管理部门可以设置限时段道路停车泊位。
条件许可行为
-/
def check_1e93dbdc540a_19 : Rule := ⟨.may, some "住宅小区周边道路具备节假日、夜间等时段性停车条件的", some "公安机关交通管理部门", "设置限时段道路停车泊位"⟩
theorem rule_1e93dbdc540a_19 (x : Request) :
    basis check_1e93dbdc540a_19 x = .allowed ↔ established check_1e93dbdc540a_19 x :=
  basis_iff check_1e93dbdc540a_19 x
example : tests check_1e93dbdc540a_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《榆林市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e
原文节选
第三十五条（节选）　没有违法所得的，可以处以罚款；
条件许可行为
-/
def check_1e93dbdc540a_35 : Rule := ⟨.may, some "没有违法所得的", none, "处以罚款"⟩
theorem rule_1e93dbdc540a_35 (x : Request) :
    basis check_1e93dbdc540a_35 x = .allowed ↔ established check_1e93dbdc540a_35 x :=
  basis_iff check_1e93dbdc540a_35 x
example : tests check_1e93dbdc540a_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《榆林市气象灾害防御重点单位气象安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913c2e17f5935
原文节选
第八条（节选）　相关单位认为其符合本规定第六条、第七条规定的，可以向所在地县级气象主管机构或者行业主管部门申请列入拟定重点单位名录。
条件许可行为
-/
def check_bfac67d6177d_8 : Rule := ⟨.may, some "相关单位认为其符合本规定第六条、第七条规定的", none, "向所在地县级气象主管机构或者行业主管部门申请列入拟定重点单位名录"⟩
theorem rule_bfac67d6177d_8 (x : Request) :
    basis check_bfac67d6177d_8 x = .allowed ↔ established check_bfac67d6177d_8 x :=
  basis_iff check_bfac67d6177d_8 x
example : tests check_bfac67d6177d_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
