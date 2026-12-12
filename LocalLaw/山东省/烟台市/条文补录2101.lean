import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《烟台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d36570fc33f08
原文节选
第三条（节选）　区（市）人民政府可以根据实际调整本行政区域内的重点管理区，并向社会公布。
许可条件与完整事项
-/
def check_65ac9a69cffc_3 : Rule := ⟨.may, none, some "区（市）人民政府", .none, "根据实际调整本行政区域内的重点管理区，并向社会公布"⟩
theorem rule_65ac9a69cffc_3 (e : Evidence) :
    review check_65ac9a69cffc_3 e = .allowed ↔ established check_65ac9a69cffc_3 e :=
  established_iff check_65ac9a69cffc_3 e
example : tests check_65ac9a69cffc_3 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第四十五条（节选）　市、区（市）人民政府及其有关部门可以通过购买服务、开办网络公开培训课等方式，开展失能老年人家庭照护者技能培训，组织有关社会组织、红十字会等开展养老照护、应急救护知识和技能培训。
许可条件与方式
-/
def check_bd1639866ec0_45 : Rule := ⟨.may, none, some "市、区（市）人民政府及其有关部门", .method "通过购买服务、开办网络公开培训课等方式", "开展失能老年人家庭照护者技能培训，组织有关社会组织、红十字会等开展养老照护、应急救护知识和技能培训"⟩
theorem rule_bd1639866ec0_45 (e : Evidence) :
    review check_bd1639866ec0_45 e = .allowed ↔ established check_bd1639866ec0_45 e :=
  established_iff check_bd1639866ec0_45 e
example : tests check_bd1639866ec0_45 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第三十二条（节选）　有关的专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_77fa3048e858_32 : Rule := ⟨.may, some "有关的专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_77fa3048e858_32 (e : Evidence) :
    review check_77fa3048e858_32 e = .allowed ↔ established check_77fa3048e858_32 e :=
  established_iff check_77fa3048e858_32 e
example : tests check_77fa3048e858_32 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第六十二条（节选）　市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释的要求。
许可条件与完整事项
-/
def check_77fa3048e858_62 : Rule := ⟨.may, none, some "市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各县（市、区）人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规解释的要求"⟩
theorem rule_77fa3048e858_62 (e : Evidence) :
    review check_77fa3048e858_62 e = .allowed ↔ established check_77fa3048e858_62 e :=
  established_iff check_77fa3048e858_62 e
example : tests check_77fa3048e858_62 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《烟台市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075bb7c147be0
原文节选
第十条（节选）　市、县（市、区）人民政府可以设立科技成果产业化引导基金，培育投资于民营经济组织科技创新的天使投资、风险投资等。
许可条件与完整事项
-/
def check_e5b0635233d0_10 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .none, "设立科技成果产业化引导基金，培育投资于民营经济组织科技创新的天使投资、风险投资等"⟩
theorem rule_e5b0635233d0_10 (e : Evidence) :
    review check_e5b0635233d0_10 e = .allowed ↔ established check_e5b0635233d0_10 e :=
  established_iff check_e5b0635233d0_10 e
example : tests check_e5b0635233d0_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
