import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《呼伦贝尔市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4946fe5211ed
原文节选
第三十条（节选）　因树木生长严重影响架空线、管线、交通设施等公共设施安全的，管线或者交通设施管理单位可以向树木管理单位提出修剪请求。
条件许可行为
-/
def check_716b915a4f5e_30 : Rule := ⟨.may, some "因树木生长严重影响架空线、管线、交通设施等公共设施安全的", some "管线或者交通设施管理单位", "向树木管理单位提出修剪请求"⟩
theorem rule_716b915a4f5e_30 (x : Request) :
    basis check_716b915a4f5e_30 x = .allowed ↔ established check_716b915a4f5e_30 x :=
  basis_iff check_716b915a4f5e_30 x
example : tests check_716b915a4f5e_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《呼伦贝尔市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f143e03706
原文节选
第六条（节选）　公民、法人和其他组织有权对污染大气环境的行为和负有大气污染防治监督管理职责的部门及其工作人员不依法履行职责的行为进行举报。
主体权利行使
-/
def check_41f11edd2e60_6 : Rule := ⟨.right, none, some "公民、法人和其他组织", "对污染大气环境的行为和负有大气污染防治监督管理职责的部门及其工作人员不依法履行职责的行为进行举报"⟩
theorem rule_41f11edd2e60_6 (x : Request) :
    basis check_41f11edd2e60_6 x = .entitled ↔ established check_41f11edd2e60_6 x :=
  basis_iff check_41f11edd2e60_6 x
example : tests check_41f11edd2e60_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
