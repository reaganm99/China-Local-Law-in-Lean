import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文节选
第七条（节选）　城管执法部门可以配置城市管理执法协管人员，从事宣传教育、巡查、告知、信息收集、违法行为劝阻等执法辅助性事务。
许可条件与完整事项
-/
def check_075d1a84ec31_7 : Rule := ⟨.may, none, some "城管执法部门", .none, "配置城市管理执法协管人员，从事宣传教育、巡查、告知、信息收集、违法行为劝阻等执法辅助性事务"⟩
theorem rule_075d1a84ec31_7 (e : Evidence) :
    review check_075d1a84ec31_7 e = .allowed ↔ established check_075d1a84ec31_7 e :=
  established_iff check_075d1a84ec31_7 e
example : tests check_075d1a84ec31_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安阳市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab29bd855e25
原文节选
第十三条（节选）　县（市）、区人民政府民政部门以及乡镇人民政府、街道办事处可以采取公建民营、委托管理、购买服务等方式，通过公开招标、竞争性谈判等公开程序，选定专业机构运营居家社区养老服务设施。
许可条件与方式
-/
def check_0f3e22b9d0dd_13 : Rule := ⟨.may, none, some "县（市）、区人民政府民政部门以及乡镇人民政府、街道办事处", .method "采取公建民营、委托管理、购买服务等方式", "通过公开招标、竞争性谈判等公开程序，选定专业机构运营居家社区养老服务设施"⟩
theorem rule_0f3e22b9d0dd_13 (e : Evidence) :
    review check_0f3e22b9d0dd_13 e = .allowed ↔ established check_0f3e22b9d0dd_13 e :=
  established_iff check_0f3e22b9d0dd_13 e
example : tests check_0f3e22b9d0dd_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第十六条（节选）　经依法批准，行政机关可以按照法定程序和要求集中行使其他行政机关的行政许可权。
许可条件与完整事项
-/
def check_d835a1b409e5_16 : Rule := ⟨.may, some "经依法批准", some "行政机关", .none, "按照法定程序和要求集中行使其他行政机关的行政许可权"⟩
theorem rule_d835a1b409e5_16 (e : Evidence) :
    review check_d835a1b409e5_16 e = .allowed ↔ established check_d835a1b409e5_16 e :=
  established_iff check_d835a1b409e5_16 e
example : tests check_d835a1b409e5_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第三十一条（节选）　房屋建筑工程项目满足土地、规划条件后，申请人可以按照基坑支护和土方开挖、地基基础和地下结构、地上结构等施工进展顺序，分阶段申请办理施工许可证。
许可条件与完整事项
-/
def check_d835a1b409e5_31 : Rule := ⟨.may, some "房屋建筑工程项目满足土地、规划条件后", some "申请人", .none, "按照基坑支护和土方开挖、地基基础和地下结构、地上结构等施工进展顺序，分阶段申请办理施工许可证"⟩
theorem rule_d835a1b409e5_31 (e : Evidence) :
    review check_d835a1b409e5_31 e = .allowed ↔ established check_d835a1b409e5_31 e :=
  established_iff check_d835a1b409e5_31 e
example : tests check_d835a1b409e5_31 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
