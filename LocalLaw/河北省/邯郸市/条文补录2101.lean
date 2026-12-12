import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第七条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以在立法权限内开展协同立法。
许可条件与完整事项
-/
def check_578ea3df8164_7 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "在立法权限内开展协同立法"⟩
theorem rule_578ea3df8164_7 (e : Evidence) :
    review check_578ea3df8164_7 e = .allowed ↔ established check_578ea3df8164_7 e :=
  established_iff check_578ea3df8164_7 e
example : tests check_578ea3df8164_7 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第八条（节选）　市人民代表大会常务委员会可以根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案的意见。
许可条件与完整事项
-/
def check_578ea3df8164_8 : Rule := ⟨.may, none, some "市人民代表大会常务委员会", .none, "根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案的意见"⟩
theorem rule_578ea3df8164_8 (e : Evidence) :
    review check_578ea3df8164_8 e = .allowed ↔ established check_578ea3df8164_8 e :=
  established_iff check_578ea3df8164_8 e
example : tests check_578ea3df8164_8 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第二十条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_578ea3df8164_20 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_578ea3df8164_20 (e : Evidence) :
    review check_578ea3df8164_20 e = .allowed ↔ established check_578ea3df8164_20 e :=
  established_iff check_578ea3df8164_20 e
example : tests check_578ea3df8164_20 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第三十条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见，回答问题。
许可条件与完整事项
-/
def check_578ea3df8164_30 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见，回答问题"⟩
theorem rule_578ea3df8164_30 (e : Evidence) :
    review check_578ea3df8164_30 e = .allowed ↔ established check_578ea3df8164_30 e :=
  established_iff check_578ea3df8164_30 e
example : tests check_578ea3df8164_30 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第六十七条（节选）　地方性法规根据内容需要，可以分章、节、条、款、项、目。
许可条件与完整事项
-/
def check_578ea3df8164_67 : Rule := ⟨.may, some "地方性法规根据内容需要", none, .none, "分章、节、条、款、项、目"⟩
theorem rule_578ea3df8164_67 (e : Evidence) :
    review check_578ea3df8164_67 e = .allowed ↔ established check_578ea3df8164_67 e :=
  established_iff check_578ea3df8164_67 e
example : tests check_578ea3df8164_67 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第五十四条（节选）　根据实际情况需要，可以对控制性详细规划、乡规划、村庄规划进行评估。
许可条件与完整事项
-/
def check_9bed9089730c_54 : Rule := ⟨.may, some "根据实际情况需要", none, .none, "对控制性详细规划、乡规划、村庄规划进行评估"⟩
theorem rule_9bed9089730c_54 (e : Evidence) :
    review check_9bed9089730c_54 e = .allowed ↔ established check_9bed9089730c_54 e :=
  established_iff check_9bed9089730c_54 e
example : tests check_9bed9089730c_54 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第八十二条（节选）　县级以上人民政府可以责成有关部门采取查封施工现场、强制拆除等措施，并在实施强制拆除前发布公告，限期当事人自行拆除。
许可条件与完整事项
-/
def check_9bed9089730c_82 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "责成有关部门采取查封施工现场、强制拆除等措施，并在实施强制拆除前发布公告，限期当事人自行拆除"⟩
theorem rule_9bed9089730c_82 (e : Evidence) :
    review check_9bed9089730c_82 e = .allowed ↔ established check_9bed9089730c_82 e :=
  established_iff check_9bed9089730c_82 e
example : tests check_9bed9089730c_82 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第十三条（节选）　供热单位在确保原有热用户用热质量的情况下，可以在原有热用户投资建设的供热管线及热力站发展新用户，新用户应合理分担相关费用。
许可条件与完整事项
-/
def check_f0c5a083d1f8_13 : Rule := ⟨.may, some "供热单位在确保原有热用户用热质量的情况下", none, .none, "在原有热用户投资建设的供热管线及热力站发展新用户，新用户应合理分担相关费用"⟩
theorem rule_f0c5a083d1f8_13 (e : Evidence) :
    review check_f0c5a083d1f8_13 e = .allowed ↔ established check_f0c5a083d1f8_13 e :=
  established_iff check_f0c5a083d1f8_13 e
example : tests check_f0c5a083d1f8_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第二十八条（节选）　城市供热设施发生故障需要占用、挖掘城市道路抢修的，供热单位可以先行施工，二十四小时内补办有关手续。
许可条件与完整事项
-/
def check_f0c5a083d1f8_28 : Rule := ⟨.may, some "城市供热设施发生故障需要占用、挖掘城市道路抢修的", some "供热单位", .none, "先行施工，二十四小时内补办有关手续"⟩
theorem rule_f0c5a083d1f8_28 (e : Evidence) :
    review check_f0c5a083d1f8_28 e = .allowed ↔ established check_f0c5a083d1f8_28 e :=
  established_iff check_f0c5a083d1f8_28 e
example : tests check_f0c5a083d1f8_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《邯郸市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f0de2ec0fd3
原文节选
第十三条（节选）　市、县（市、区）人民政府可以根据大气环境质量状况，依法划定并公布限制高排放柴油货车通行和高排放非道路移动机械使用的区域。
许可条件与依据
-/
def check_fe6e45bc579f_13 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .basis "根据大气环境质量状况", "依法划定并公布限制高排放柴油货车通行和高排放非道路移动机械使用的区域"⟩
theorem rule_fe6e45bc579f_13 (e : Evidence) :
    review check_fe6e45bc579f_13 e = .allowed ↔ established check_fe6e45bc579f_13 e :=
  established_iff check_fe6e45bc579f_13 e
example : tests check_fe6e45bc579f_13 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《邯郸市建筑垃圾处置条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae60848e6679
原文节选
第三十五条（节选）　邯郸经济技术开发区、冀南新区管委会可以根据市城市管理主管部门的委托，负责托管区域内建筑垃圾的监督管理工作。
许可条件与完整事项
-/
def check_72e9a35c3025_35 : Rule := ⟨.may, none, some "邯郸经济技术开发区、冀南新区管委会", .none, "根据市城市管理主管部门的委托，负责托管区域内建筑垃圾的监督管理工作"⟩
theorem rule_72e9a35c3025_35 (e : Evidence) :
    review check_72e9a35c3025_35 e = .allowed ↔ established check_72e9a35c3025_35 e :=
  established_iff check_72e9a35c3025_35 e
example : tests check_72e9a35c3025_35 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《邯郸市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e60fb26de7
原文节选
第九条（节选）　各级人民政府及其有关部门可以依法通过购买服务等方式，支持志愿服务运行管理，并依照国家有关规定向社会公开政府购买服务的项目目录、服务标准、资金预算等相关情况。
许可条件与完整事项
-/
def check_b4b6f1ff7d0c_9 : Rule := ⟨.may, none, some "各级人民政府及其有关部门", .none, "依法通过购买服务等方式，支持志愿服务运行管理，并依照国家有关规定向社会公开政府购买服务的项目目录、服务标准、资金预算等相关情况"⟩
theorem rule_b4b6f1ff7d0c_9 (e : Evidence) :
    review check_b4b6f1ff7d0c_9 e = .allowed ↔ established check_b4b6f1ff7d0c_9 e :=
  established_iff check_b4b6f1ff7d0c_9 e
example : tests check_b4b6f1ff7d0c_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《邯郸市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e60fb26de7
原文节选
第十四条（节选）　志愿服务组织可以承接政府向社会提供的公共服务，接受国家机关、人民团体、企业事业单位、基层群众性自治组织和其他组织委托，依法开展志愿服务活动。
许可条件与完整事项
-/
def check_b4b6f1ff7d0c_14 : Rule := ⟨.may, none, some "志愿服务组织", .none, "承接政府向社会提供的公共服务，接受国家机关、人民团体、企业事业单位、基层群众性自治组织和其他组织委托，依法开展志愿服务活动"⟩
theorem rule_b4b6f1ff7d0c_14 (e : Evidence) :
    review check_b4b6f1ff7d0c_14 e = .allowed ↔ established check_b4b6f1ff7d0c_14 e :=
  established_iff check_b4b6f1ff7d0c_14 e
example : tests check_b4b6f1ff7d0c_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《邯郸市磁州窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae5d5a396664
原文节选
第八条（节选）　市和相关县级人民政府可以对磁州窑文化资源相对集中、特色鲜明、保存完整的历史文化街区、名镇名村和传统村落、特色产业集聚区等特定区域，实行区域性整体保护，制定专项保护规划，在资金投入和基础设施建设等方面给予支持和保障。
许可条件与完整事项
-/
def check_d3dc80683c58_8 : Rule := ⟨.may, none, some "市和相关县级人民政府", .none, "对磁州窑文化资源相对集中、特色鲜明、保存完整的历史文化街区、名镇名村和传统村落、特色产业集聚区等特定区域，实行区域性整体保护，制定专项保护规划，在资金投入和基础设施建设等方面给予支持和保障"⟩
theorem rule_d3dc80683c58_8 (e : Evidence) :
    review check_d3dc80683c58_8 e = .allowed ↔ established check_d3dc80683c58_8 e :=
  established_iff check_d3dc80683c58_8 e
example : tests check_d3dc80683c58_8 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《邯郸市磁州窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae5d5a396664
原文节选
第二十三条（节选）　市和相关县级人民政府可以通过财政注资、鼓励捐赠等方式设立专项基金，专门用于磁州窑文化保护传承利用工作，发挥财政资金带动社会投资、支持创新创业、促进中小企业成长等作用。
许可条件与完整事项
-/
def check_d3dc80683c58_23 : Rule := ⟨.may, none, some "市和相关县级人民政府", .none, "通过财政注资、鼓励捐赠等方式设立专项基金，专门用于磁州窑文化保护传承利用工作，发挥财政资金带动社会投资、支持创新创业、促进中小企业成长等作用"⟩
theorem rule_d3dc80683c58_23 (e : Evidence) :
    review check_d3dc80683c58_23 e = .allowed ↔ established check_d3dc80683c58_23 e :=
  established_iff check_d3dc80683c58_23 e
example : tests check_d3dc80683c58_23 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
