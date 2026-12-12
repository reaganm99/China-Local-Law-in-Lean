import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文节选
第七条（节选）　代表可以通过多种方式听取、反映原选举单位和人民群众的意见和要求，充分发挥在全过程人民民主中的作用。
许可条件与完整事项
-/
def check_271db2382d6f_7 : Rule := ⟨.may, none, some "代表", .none, "通过多种方式听取、反映原选举单位和人民群众的意见和要求，充分发挥在全过程人民民主中的作用"⟩
theorem rule_271db2382d6f_7 (e : Evidence) :
    review check_271db2382d6f_7 e = .allowed ↔ established check_271db2382d6f_7 e :=
  established_iff check_271db2382d6f_7 e
example : tests check_271db2382d6f_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文节选
第二十三条（节选）　常务委员会组成人员可以通过多种形式加强与代表的联系，协助代表解决在履职过程中遇到的困难和问题。
许可条件与完整事项
-/
def check_271db2382d6f_23 : Rule := ⟨.may, none, some "常务委员会组成人员", .none, "通过多种形式加强与代表的联系，协助代表解决在履职过程中遇到的困难和问题"⟩
theorem rule_271db2382d6f_23 (e : Evidence) :
    review check_271db2382d6f_23 e = .allowed ↔ established check_271db2382d6f_23 e :=
  established_iff check_271db2382d6f_23 e
example : tests check_271db2382d6f_23 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第二十条（节选）　常务委员会有权撤销市人民政府不适当的规章、决定和命令，撤销旗、县、区人民代表大会及其常务委员会不适当的决议、决定。
行使条件与完整事项
-/
def check_1e6d29cf4ee6_20 : Rule := ⟨.right, none, some "常务委员会", .none, "撤销市人民政府不适当的规章、决定和命令，撤销旗、县、区人民代表大会及其常务委员会不适当的决议、决定"⟩
theorem rule_1e6d29cf4ee6_20 (e : Evidence) :
    review check_1e6d29cf4ee6_20 e = .entitled ↔ established check_1e6d29cf4ee6_20 e :=
  established_iff check_1e6d29cf4ee6_20 e
example : tests check_1e6d29cf4ee6_20 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第二十五条（节选）　经主任会议决定，可以邀请在本市的全国、自治区人民代表大会代表、市人民代表大会代表列席会议。
许可条件与完整事项
-/
def check_1e6d29cf4ee6_25 : Rule := ⟨.may, some "经主任会议决定", none, .none, "邀请在本市的全国、自治区人民代表大会代表、市人民代表大会代表列席会议"⟩
theorem rule_1e6d29cf4ee6_25 (e : Evidence) :
    review check_1e6d29cf4ee6_25 e = .allowed ↔ established check_1e6d29cf4ee6_25 e :=
  established_iff check_1e6d29cf4ee6_25 e
example : tests check_1e6d29cf4ee6_25 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
原文节选
第九条（节选）　经主任会议决定，可以邀请在本市的全国、自治区人民代表大会代表和市人民代表大会代表，列席会议。
许可条件与完整事项
-/
def check_225dcff0277c_9 : Rule := ⟨.may, some "经主任会议决定", none, .none, "邀请在本市的全国、自治区人民代表大会代表和市人民代表大会代表，列席会议"⟩
theorem rule_225dcff0277c_9 (e : Evidence) :
    review check_225dcff0277c_9 e = .allowed ↔ established check_225dcff0277c_9 e :=
  established_iff check_225dcff0277c_9 e
example : tests check_225dcff0277c_9 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
原文节选
第三十四条（节选）　根据需要，可以为使用少数民族语言发言的常务委员会组成人员和列席人员提供必要的翻译服务。
许可条件与完整事项
-/
def check_225dcff0277c_34 : Rule := ⟨.may, some "根据需要", none, .none, "为使用少数民族语言发言的常务委员会组成人员和列席人员提供必要的翻译服务"⟩
theorem rule_225dcff0277c_34 (e : Evidence) :
    review check_225dcff0277c_34 e = .allowed ↔ established check_225dcff0277c_34 e :=
  established_iff check_225dcff0277c_34 e
example : tests check_225dcff0277c_34 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第二十一条（节选）　主席团可以召开大会全体会议进行大会发言，就议案和有关报告发表意见。
许可条件与完整事项
-/
def check_c55ad1cb84af_21 : Rule := ⟨.may, none, some "主席团", .none, "召开大会全体会议进行大会发言，就议案和有关报告发表意见"⟩
theorem rule_c55ad1cb84af_21 (e : Evidence) :
    review check_c55ad1cb84af_21 e = .allowed ↔ established check_c55ad1cb84af_21 e :=
  established_iff check_c55ad1cb84af_21 e
example : tests check_c55ad1cb84af_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第二十四条（节选）　市人民代表大会全体会议可以设旁听席。
许可条件与完整事项
-/
def check_c55ad1cb84af_24 : Rule := ⟨.may, none, some "市人民代表大会全体会议", .none, "设旁听席"⟩
theorem rule_c55ad1cb84af_24 (e : Evidence) :
    review check_c55ad1cb84af_24 e = .allowed ↔ established check_c55ad1cb84af_24 e :=
  established_iff check_c55ad1cb84af_24 e
example : tests check_c55ad1cb84af_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第二十五条（节选）　根据需要，可以同时使用蒙古语言文字。
许可条件与完整事项
-/
def check_c55ad1cb84af_25 : Rule := ⟨.may, some "根据需要", none, .none, "同时使用蒙古语言文字"⟩
theorem rule_c55ad1cb84af_25 (e : Evidence) :
    review check_c55ad1cb84af_25 e = .allowed ↔ established check_c55ad1cb84af_25 e :=
  established_iff check_c55ad1cb84af_25 e
example : tests check_c55ad1cb84af_25 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第七条（节选）　行业协会、商会等社会组织可以向政府及其有关部门反馈行业内的招聘用工、职业培训等信息，并为用人单位提供相应的就业服务。
许可条件与完整事项
-/
def check_b867e2a67988_7 : Rule := ⟨.may, none, some "行业协会、商会等社会组织", .none, "向政府及其有关部门反馈行业内的招聘用工、职业培训等信息，并为用人单位提供相应的就业服务"⟩
theorem rule_b867e2a67988_7 (e : Evidence) :
    review check_b867e2a67988_7 e = .allowed ↔ established check_b867e2a67988_7 e :=
  established_iff check_b867e2a67988_7 e
example : tests check_b867e2a67988_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第二十六条（节选）　市、旗县区人民政府人力资源和社会保障行政部门可以根据工作量、服务人数、实施效果和运行成本等因素，对基层公共就业服务机构以及政府设立的就业服务站、零工驿站等提供的免费公共就业服务、创业孵化基地开展的创业孵化服务，以及公共就业服务机构与高校合作开展的招聘和创业服务，按照规定给予相应补助。
许可条件与完整事项
-/
def check_b867e2a67988_26 : Rule := ⟨.may, none, some "市、旗县区人民政府人力资源和社会保障行政部门", .none, "根据工作量、服务人数、实施效果和运行成本等因素，对基层公共就业服务机构以及政府设立的就业服务站、零工驿站等提供的免费公共就业服务、创业孵化基地开展的创业孵化服务，以及公共就业服务机构与高校合作开展的招聘和创业服务，按照规定给予相应补助"⟩
theorem rule_b867e2a67988_26 (e : Evidence) :
    review check_b867e2a67988_26 e = .allowed ↔ established check_b867e2a67988_26 e :=
  established_iff check_b867e2a67988_26 e
example : tests check_b867e2a67988_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第二十五条（节选）　情况紧急危及公共安全的，旗县区人民政府可以依法责成有关部门组织人员紧急撤离，并妥善予以安置。
许可条件与完整事项
-/
def check_c6254c05db57_25 : Rule := ⟨.may, some "情况紧急危及公共安全的", some "旗县区人民政府", .none, "依法责成有关部门组织人员紧急撤离，并妥善予以安置"⟩
theorem rule_c6254c05db57_25 (e : Evidence) :
    review check_c6254c05db57_25 e = .allowed ↔ established check_c6254c05db57_25 e :=
  established_iff check_c6254c05db57_25 e
example : tests check_c6254c05db57_25 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d11474229c
原文节选
第七条（节选）　市、旗县区人民政府林业草原主管部门可以根据实际需要，会同有关部门依据本级国土空间规划和上一级湿地保护规划，组织编制本行政区域内的湿地保护规划，报同级人民政府批准后组织实施并向社会公开。
许可条件与依据
-/
def check_73999f8dd6fe_7 : Rule := ⟨.may, none, some "市、旗县区人民政府林业草原主管部门", .basis "根据实际需要", "会同有关部门依据本级国土空间规划和上一级湿地保护规划，组织编制本行政区域内的湿地保护规划，报同级人民政府批准后组织实施并向社会公开"⟩
theorem rule_73999f8dd6fe_7 (e : Evidence) :
    review check_73999f8dd6fe_7 e = .allowed ↔ established check_73999f8dd6fe_7 e :=
  established_iff check_73999f8dd6fe_7 e
example : tests check_73999f8dd6fe_7 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d11474229c
原文节选
第十一条（节选）　市、旗县区人民政府可以采取定向扶持、产业转移、吸引社会资金、社区共建等方式，加强湿地保护和管理，推动湿地周边地区绿色发展。
许可条件与方式
-/
def check_73999f8dd6fe_11 : Rule := ⟨.may, none, some "市、旗县区人民政府", .method "采取定向扶持、产业转移、吸引社会资金、社区共建等方式", "加强湿地保护和管理，推动湿地周边地区绿色发展"⟩
theorem rule_73999f8dd6fe_11 (e : Evidence) :
    review check_73999f8dd6fe_11 e = .allowed ↔ established check_73999f8dd6fe_11 e :=
  established_iff check_73999f8dd6fe_11 e
example : tests check_73999f8dd6fe_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第四十四条（节选）　各级人民政府及相关部门可以通过购买服务的方式，支持社会组织为贫困、空巢、失独等特殊家庭，高龄独居老人以及生活失意、心态失衡、性格偏执、行为失常者提供心理辅导、危机干预、情绪疏解、家庭婚恋关系调适等援助服务，防范和降低社会风险。
许可条件与方式
-/
def check_926fa9078f70_44 : Rule := ⟨.may, none, some "各级人民政府及相关部门", .method "通过购买服务的方式", "支持社会组织为贫困、空巢、失独等特殊家庭，高龄独居老人以及生活失意、心态失衡、性格偏执、行为失常者提供心理辅导、危机干预、情绪疏解、家庭婚恋关系调适等援助服务，防范和降低社会风险"⟩
theorem rule_926fa9078f70_44 (e : Evidence) :
    review check_926fa9078f70_44 e = .allowed ↔ established check_926fa9078f70_44 e :=
  established_iff check_926fa9078f70_44 e
example : tests check_926fa9078f70_44 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
