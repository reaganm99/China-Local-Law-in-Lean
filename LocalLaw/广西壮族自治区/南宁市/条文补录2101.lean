import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《南宁市公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6
原文节选
第十四条（节选）　市、县（区）人民政府可以依法通过租赁、受让、置换、赎买等方式取得森林、林木、林地的使用权，建设和发展公益林。
许可条件与完整事项
-/
def check_849f0217b32c_14 : Rule := ⟨.may, none, some "市、县（区）人民政府", .none, "依法通过租赁、受让、置换、赎买等方式取得森林、林木、林地的使用权，建设和发展公益林"⟩
theorem rule_849f0217b32c_14 (e : Evidence) :
    review check_849f0217b32c_14 e = .allowed ↔ established check_849f0217b32c_14 e :=
  established_iff check_849f0217b32c_14 e
example : tests check_849f0217b32c_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第六条（节选）　在不与宪法、法律、行政法规和自治区地方性法规相抵触的情况下，市人民代表大会及其常务委员会可以就《中华人民共和国立法法》规定的事项制定地方性法规，报自治区人民代表大会常务委员会批准后施行。
许可条件与完整事项
-/
def check_1cf7b48db569_6 : Rule := ⟨.may, some "在不与宪法、法律、行政法规和自治区地方性法规相抵触的情况下", some "市人民代表大会及其常务委员会", .none, "就《中华人民共和国立法法》规定的事项制定地方性法规，报自治区人民代表大会常务委员会批准后施行"⟩
theorem rule_1cf7b48db569_6 (e : Evidence) :
    review check_1cf7b48db569_6 e = .allowed ↔ established check_1cf7b48db569_6 e :=
  established_iff check_1cf7b48db569_6 e
example : tests check_1cf7b48db569_6 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第三十八条（节选）　根据需要，可以安排公民旁听。
许可条件与完整事项
-/
def check_1cf7b48db569_38 : Rule := ⟨.may, some "根据需要", none, .none, "安排公民旁听"⟩
theorem rule_1cf7b48db569_38 (e : Evidence) :
    review check_1cf7b48db569_38 e = .allowed ↔ established check_1cf7b48db569_38 e :=
  established_iff check_1cf7b48db569_38 e
example : tests check_1cf7b48db569_38 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第五十六条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、县（区）人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_1cf7b48db569_56 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、县（区）人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规解释要求"⟩
theorem rule_1cf7b48db569_56 (e : Evidence) :
    review check_1cf7b48db569_56 e = .allowed ↔ established check_1cf7b48db569_56 e :=
  established_iff check_1cf7b48db569_56 e
example : tests check_1cf7b48db569_56 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文节选
第十条（节选）　根据经济社会发展和大明山生态保护的需要，大明山所在地的县（区）人民政府可以组织大明山内的居民搬迁。
许可条件与完整事项
-/
def check_594d0714b7a3_10 : Rule := ⟨.may, some "根据经济社会发展和大明山生态保护的需要", some "大明山所在地的县（区）人民政府", .none, "组织大明山内的居民搬迁"⟩
theorem rule_594d0714b7a3_10 (e : Evidence) :
    review check_594d0714b7a3_10 e = .allowed ↔ established check_594d0714b7a3_10 e :=
  established_iff check_594d0714b7a3_10 e
example : tests check_594d0714b7a3_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文节选
第九条（节选）　在治理期限内，作出限期治理决定的单位可以责令限制或停止使用产生噪声污染的设备、设施。
许可条件与完整事项
-/
def check_19822b9404c3_9 : Rule := ⟨.may, some "在治理期限内", some "作出限期治理决定的单位", .none, "责令限制或停止使用产生噪声污染的设备、设施"⟩
theorem rule_19822b9404c3_9 (e : Evidence) :
    review check_19822b9404c3_9 e = .allowed ↔ established check_19822b9404c3_9 e :=
  established_iff check_19822b9404c3_9 e
example : tests check_19822b9404c3_9 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
