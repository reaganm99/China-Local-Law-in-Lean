import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《铜陵市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449
原文节选
第六条（节选）　住宅电梯相关企业可以建立行业协会，加强安全管理自律，推进行业诚信体系建设。
许可条件与完整事项
-/
def check_4863eca0bb04_6 : Rule := ⟨.may, none, some "住宅电梯相关企业", .none, "建立行业协会，加强安全管理自律，推进行业诚信体系建设"⟩
theorem rule_4863eca0bb04_6 (e : Evidence) :
    review check_4863eca0bb04_6 e = .allowed ↔ established check_4863eca0bb04_6 e :=
  established_iff check_4863eca0bb04_6 e
example : tests check_4863eca0bb04_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《铜陵市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449
原文节选
第七条（节选）　市和县、区人民政府可以采取措施，鼓励投保电梯安全责任保险。
许可条件与完整事项
-/
def check_4863eca0bb04_7 : Rule := ⟨.may, none, some "市和县、区人民政府", .none, "采取措施，鼓励投保电梯安全责任保险"⟩
theorem rule_4863eca0bb04_7 (e : Evidence) :
    review check_4863eca0bb04_7 e = .allowed ↔ established check_4863eca0bb04_7 e :=
  established_iff check_4863eca0bb04_7 e
example : tests check_4863eca0bb04_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
原文节选
第三条（节选）　市和县、区人民政府可以根据城镇建设状况、人口密度等情况调整增加重点管理区的范围，并向社会公布。
许可条件与完整事项
-/
def check_50f446337642_3 : Rule := ⟨.may, none, some "市和县、区人民政府", .none, "根据城镇建设状况、人口密度等情况调整增加重点管理区的范围，并向社会公布"⟩
theorem rule_50f446337642_3 (e : Evidence) :
    review check_50f446337642_3 e = .allowed ↔ established check_50f446337642_3 e :=
  established_iff check_50f446337642_3 e
example : tests check_50f446337642_3 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《铜陵市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f4e4b60ba
原文节选
第九条（节选）　单位和个人有权对破坏、损害工业遗产的行为进行劝阻，依法检举和控告。
行使条件与完整事项
-/
def check_6215f8bd69db_9 : Rule := ⟨.right, none, some "单位和个人", .none, "对破坏、损害工业遗产的行为进行劝阻，依法检举和控告"⟩
theorem rule_6215f8bd69db_9 (e : Evidence) :
    review check_6215f8bd69db_9 e = .entitled ↔ established check_6215f8bd69db_9 e :=
  established_iff check_6215f8bd69db_9 e
example : tests check_6215f8bd69db_9 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《铜陵市既有多层住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966174160b1ad3
原文节选
第二十五条（节选）　县、区人民政府可以采取工程总承包和装配式建设等方式，推行成片加装和统一维护保养，提高既有多层住宅加装电梯工作效率。
许可条件与方式
-/
def check_39a349172ede_25 : Rule := ⟨.may, none, some "县、区人民政府", .method "采取工程总承包和装配式建设等方式", "推行成片加装和统一维护保养，提高既有多层住宅加装电梯工作效率"⟩
theorem rule_39a349172ede_25 (e : Evidence) :
    review check_39a349172ede_25 e = .allowed ↔ established check_39a349172ede_25 e :=
  established_iff check_39a349172ede_25 e
example : tests check_39a349172ede_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
