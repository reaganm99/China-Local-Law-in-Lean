import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《日喀则市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cf67cb264bb
原文节选
第九条（节选）　根据需要，市人大常委会主任会议可以对年度执法检查计划进行部分调整。
许可条件与完整事项
-/
def check_a497df2b440f_9 : Rule := ⟨.may, some "根据需要", some "市人大常委会主任会议", .none, "对年度执法检查计划进行部分调整"⟩
theorem rule_a497df2b440f_9 (e : Evidence) :
    review check_a497df2b440f_9 e = .allowed ↔ established check_a497df2b440f_9 e :=
  established_iff check_a497df2b440f_9 e
example : tests check_a497df2b440f_9 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《日喀则市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cf67cb264bb
原文节选
第十三条（节选）　根据需要，市人大常委会可以与县（区）人大常委会联动开展执法检查。
许可条件与完整事项
-/
def check_a497df2b440f_13 : Rule := ⟨.may, some "根据需要", some "市人大常委会", .none, "与县（区）人大常委会联动开展执法检查"⟩
theorem rule_a497df2b440f_13 (e : Evidence) :
    review check_a497df2b440f_13 e = .allowed ↔ established check_a497df2b440f_13 e :=
  established_iff check_a497df2b440f_13 e
example : tests check_a497df2b440f_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第十七条（节选）　主任会议根据工作需要，可以委托常务委员会工作机构、办事机构拟订有关议案草案，并向常务委员会会议作说明。
许可条件与完整事项
-/
def check_f515d6b96ae2_17 : Rule := ⟨.may, some "主任会议根据工作需要", none, .none, "委托常务委员会工作机构、办事机构拟订有关议案草案，并向常务委员会会议作说明"⟩
theorem rule_f515d6b96ae2_17 (e : Evidence) :
    review check_f515d6b96ae2_17 e = .allowed ↔ established check_f515d6b96ae2_17 e :=
  established_iff check_f515d6b96ae2_17 e
example : tests check_f515d6b96ae2_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第十五条（节选）　主席团可以召开大会全体会议进行大会发言，就议案和有关报告发表意见。
许可条件与完整事项
-/
def check_64f67de40245_15 : Rule := ⟨.may, none, some "主席团", .none, "召开大会全体会议进行大会发言，就议案和有关报告发表意见"⟩
theorem rule_64f67de40245_15 (e : Evidence) :
    review check_64f67de40245_15 e = .allowed ↔ established check_64f67de40245_15 e :=
  established_iff check_64f67de40245_15 e
example : tests check_64f67de40245_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第十七条（节选）　大会全体会议可以设旁听席。
许可条件与完整事项
-/
def check_64f67de40245_17 : Rule := ⟨.may, none, some "大会全体会议", .none, "设旁听席"⟩
theorem rule_64f67de40245_17 (e : Evidence) :
    review check_64f67de40245_17 e = .allowed ↔ established check_64f67de40245_17 e :=
  established_iff check_64f67de40245_17 e
example : tests check_64f67de40245_17 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第十八条（节选）　市人民代表大会全体会议可以通过广播、电视、网络等媒体进行公开报道。
许可条件与完整事项
-/
def check_64f67de40245_18 : Rule := ⟨.may, none, some "市人民代表大会全体会议", .none, "通过广播、电视、网络等媒体进行公开报道"⟩
theorem rule_64f67de40245_18 (e : Evidence) :
    review check_64f67de40245_18 e = .allowed ↔ established check_64f67de40245_18 e :=
  established_iff check_64f67de40245_18 e
example : tests check_64f67de40245_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《日喀则市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
原文节选
第十五条（节选）　在可采区、可采期内因防洪、河势改变、水工程建设、水生态环境遭到严重破坏以及重大水上活动等情形不宜采砂的，市、县（区）人民政府水行政主管部门可以划定临时禁采区、规定临时禁采期，报同级人民政府批准后予以公告。
许可条件与完整事项
-/
def check_014df20eb905_15 : Rule := ⟨.may, some "在可采区、可采期内因防洪、河势改变、水工程建设、水生态环境遭到严重破坏以及重大水上活动等情形不宜采砂的", some "市、县（区）人民政府水行政主管部门", .none, "划定临时禁采区、规定临时禁采期，报同级人民政府批准后予以公告"⟩
theorem rule_014df20eb905_15 (e : Evidence) :
    review check_014df20eb905_15 e = .allowed ↔ established check_014df20eb905_15 e :=
  established_iff check_014df20eb905_15 e
example : tests check_014df20eb905_15 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
