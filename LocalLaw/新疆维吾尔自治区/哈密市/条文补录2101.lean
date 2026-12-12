import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文节选
第十一条（节选）　区（县）人民政府根据城镇建设现状、人口居住密度和现实需要，可以将养犬一般管理区调整为重点管理区，经市人民政府批准后，及时向社会公布。
许可条件与完整事项
-/
def check_057c25c95265_11 : Rule := ⟨.may, some "区（县）人民政府根据城镇建设现状、人口居住密度和现实需要", none, .none, "将养犬一般管理区调整为重点管理区，经市人民政府批准后，及时向社会公布"⟩
theorem rule_057c25c95265_11 (e : Evidence) :
    review check_057c25c95265_11 e = .allowed ↔ established check_057c25c95265_11 e :=
  established_iff check_057c25c95265_11 e
example : tests check_057c25c95265_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第九条（节选）　市人民代表大会及其常务委员会有权依照宪法和立法法的规定制定地方性法规，报自治区人民代表大会常务委员会批准后生效。
行使条件与完整事项
-/
def check_0e16491dc8bb_9 : Rule := ⟨.right, none, some "市人民代表大会及其常务委员会", .none, "依照宪法和立法法的规定制定地方性法规，报自治区人民代表大会常务委员会批准后生效"⟩
theorem rule_0e16491dc8bb_9 (e : Evidence) :
    review check_0e16491dc8bb_9 e = .entitled ↔ established check_0e16491dc8bb_9 e :=
  established_iff check_0e16491dc8bb_9 e
example : tests check_0e16491dc8bb_9 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第二十一条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_0e16491dc8bb_21 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_0e16491dc8bb_21 (e : Evidence) :
    review check_0e16491dc8bb_21 e = .allowed ↔ established check_0e16491dc8bb_21 e :=
  established_iff check_0e16491dc8bb_21 e
example : tests check_0e16491dc8bb_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第五十八条（节选）　根据需要，可以要求有关机关、组织派有关负责人到会说明情况。
许可条件与完整事项
-/
def check_0e16491dc8bb_58 : Rule := ⟨.may, some "根据需要", none, .none, "要求有关机关、组织派有关负责人到会说明情况"⟩
theorem rule_0e16491dc8bb_58 (e : Evidence) :
    review check_0e16491dc8bb_58 e = .allowed ↔ established check_0e16491dc8bb_58 e :=
  established_iff check_0e16491dc8bb_58 e
example : tests check_0e16491dc8bb_58 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《哈密市历史文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994bb4eb451b82
原文节选
第十七条（节选）　历史建筑的产权人可以根据有关法律、法规规定，申报相应级别的文物保护单位。
许可条件与依据
-/
def check_982e49a788dd_17 : Rule := ⟨.may, none, some "历史建筑的产权人", .basis "根据有关法律、法规规定", "申报相应级别的文物保护单位"⟩
theorem rule_982e49a788dd_17 (e : Evidence) :
    review check_982e49a788dd_17 e = .allowed ↔ established check_982e49a788dd_17 e :=
  established_iff check_982e49a788dd_17 e
example : tests check_982e49a788dd_17 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《哈密市百里风区公路极端天气防范应对规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8eca74c60d6
原文节选
第十三条（节选）　当一方应急物资短缺时，可以根据协议相互调配物资，事后及时补充归还，确保应急救援物资充足供应。
许可条件与完整事项
-/
def check_e9ba955037ec_13 : Rule := ⟨.may, some "当一方应急物资短缺时", none, .none, "根据协议相互调配物资，事后及时补充归还，确保应急救援物资充足供应"⟩
theorem rule_e9ba955037ec_13 (e : Evidence) :
    review check_e9ba955037ec_13 e = .allowed ↔ established check_e9ba955037ec_13 e :=
  established_iff check_e9ba955037ec_13 e
example : tests check_e9ba955037ec_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《哈密市经营主体政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cec764fba6dd9
原文节选
第三十条（节选）　市、区（县）人民政府及有关政务服务部门可以结合实际情况，在法治框架内积极探索服务经营主体的改革举措和提升服务水平的具体措施。
许可条件与依据
-/
def check_b0f68332bc60_30 : Rule := ⟨.may, none, some "市、区（县）人民政府及有关政务服务部门", .basis "结合实际情况", "在法治框架内积极探索服务经营主体的改革举措和提升服务水平的具体措施"⟩
theorem rule_b0f68332bc60_30 (e : Evidence) :
    review check_b0f68332bc60_30 e = .allowed ↔ established check_b0f68332bc60_30 e :=
  established_iff check_b0f68332bc60_30 e
example : tests check_b0f68332bc60_30 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《哈密河国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194022f18f60e92
原文节选
第十六条（节选）　湿地公园管理机构可以在湿地公园内的草坪、林下空间等区域划定开放共享区域并设置标志，满足公众搭建帐篷、运动健身、休闲游憩等户外活动需求，并向社会公布开放共享区域、开放时间、活动类型和注意事项等。
许可条件与完整事项
-/
def check_593cb5228a2f_16 : Rule := ⟨.may, none, some "湿地公园管理机构", .none, "在湿地公园内的草坪、林下空间等区域划定开放共享区域并设置标志，满足公众搭建帐篷、运动健身、休闲游憩等户外活动需求，并向社会公布开放共享区域、开放时间、活动类型和注意事项等"⟩
theorem rule_593cb5228a2f_16 (e : Evidence) :
    review check_593cb5228a2f_16 e = .allowed ↔ established check_593cb5228a2f_16 e :=
  established_iff check_593cb5228a2f_16 e
example : tests check_593cb5228a2f_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
