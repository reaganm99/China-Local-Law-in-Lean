import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文节选
第三十八条（节选）　市人民政府可以制定具体措施鼓励租住在历史文化街区和历史地段内公有房屋的居民申请腾退和交回公房使用权。
主体许可行为
-/
def check_d94837381a7b_38 : Rule := ⟨.may, none, some "市人民政府", "制定具体措施鼓励租住在历史文化街区和历史地段内公有房屋的居民申请腾退和交回公房使用权"⟩
theorem rule_d94837381a7b_38 (x : Request) :
    basis check_d94837381a7b_38 x = .allowed ↔ established check_d94837381a7b_38 x :=
  basis_iff check_d94837381a7b_38 x
example : tests check_d94837381a7b_38 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第三十条（节选）　成果产出周期较长的，可以采取阶段性评估或者后评估的方式进行评价。
条件许可行为
-/
def check_cfb2d66d102a_30 : Rule := ⟨.may, some "成果产出周期较长的", none, "采取阶段性评估或者后评估的方式进行评价"⟩
theorem rule_cfb2d66d102a_30 (x : Request) :
    basis check_cfb2d66d102a_30 x = .allowed ↔ established check_cfb2d66d102a_30 x :=
  basis_iff check_cfb2d66d102a_30 x
example : tests check_cfb2d66d102a_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第三十一条（节选）　符合条件的用人单位可以根据授权开展人才自主评审。
主体许可行为
-/
def check_cfb2d66d102a_31 : Rule := ⟨.may, none, some "符合条件的用人单位", "根据授权开展人才自主评审"⟩
theorem rule_cfb2d66d102a_31 (x : Request) :
    basis check_cfb2d66d102a_31 x = .allowed ↔ established check_cfb2d66d102a_31 x :=
  basis_iff check_cfb2d66d102a_31 x
example : tests check_cfb2d66d102a_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第三十四条（节选）　高等院校、科研院所科研人员可以按照有关规定离岗创新创业。
主体许可行为
-/
def check_cfb2d66d102a_34 : Rule := ⟨.may, none, some "高等院校、科研院所科研人员", "按照有关规定离岗创新创业"⟩
theorem rule_cfb2d66d102a_34 (x : Request) :
    basis check_cfb2d66d102a_34 x = .allowed ↔ established check_cfb2d66d102a_34 x :=
  basis_iff check_cfb2d66d102a_34 x
example : tests check_cfb2d66d102a_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第二十四条（节选）　常务委员会主任会议认为市人民政府、市人民代表大会各专门委员会提出的地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_1d643f0b43b8_24 : Rule := ⟨.may, some "常务委员会主任会议认为市人民政府、市人民代表大会各专门委员会提出的地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_1d643f0b43b8_24 (x : Request) :
    basis check_1d643f0b43b8_24 x = .allowed ↔ established check_1d643f0b43b8_24 x :=
  basis_iff check_1d643f0b43b8_24 x
example : tests check_1d643f0b43b8_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第五十二条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_1d643f0b43b8_52 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会工作机构", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_1d643f0b43b8_52 (x : Request) :
    basis check_1d643f0b43b8_52 x = .allowed ↔ established check_1d643f0b43b8_52 x :=
  basis_iff check_1d643f0b43b8_52 x
example : tests check_1d643f0b43b8_52 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《绍兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
原文节选
第十八条（节选）　志愿者或者其直系亲属进入老龄后，可以将其储蓄的养老志愿服务时间兑换相应的养老服务。
条件许可行为
-/
def check_289913d1a614_18 : Rule := ⟨.may, some "志愿者或者其直系亲属进入老龄后", none, "将其储蓄的养老志愿服务时间兑换相应的养老服务"⟩
theorem rule_289913d1a614_18 (x : Request) :
    basis check_289913d1a614_18 x = .allowed ↔ established check_289913d1a614_18 x :=
  basis_iff check_289913d1a614_18 x
example : tests check_289913d1a614_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文节选
第三十二条（节选）　有关行政执法部门在查处违法的不文明行为时，有权要求违法行为人提供姓名、地址及联络电话号码等信息；
条件权利行使
-/
def check_77715e9478cf_32 : Rule := ⟨.right, some "有关行政执法部门在查处违法的不文明行为时", none, "要求违法行为人提供姓名、地址及联络电话号码等信息"⟩
theorem rule_77715e9478cf_32 (x : Request) :
    basis check_77715e9478cf_32 x = .entitled ↔ established check_77715e9478cf_32 x :=
  basis_iff check_77715e9478cf_32 x
example : tests check_77715e9478cf_32 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文节选
第四十条（节选）　逾期不改正的，可以依法拆除。
条件许可行为
-/
def check_bdb1d17e94fa_40 : Rule := ⟨.may, some "逾期不改正的", none, "依法拆除"⟩
theorem rule_bdb1d17e94fa_40 (x : Request) :
    basis check_bdb1d17e94fa_40 x = .allowed ↔ established check_bdb1d17e94fa_40 x :=
  basis_iff check_bdb1d17e94fa_40 x
example : tests check_bdb1d17e94fa_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《绍兴市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ea0a731477a
原文节选
第八条（节选）　任何单位和个人有权对破坏浙东唐诗之路文化资源的行为进行劝阻、检举或者控告。
主体权利行使
-/
def check_4f57cfc90048_8 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏浙东唐诗之路文化资源的行为进行劝阻、检举或者控告"⟩
theorem rule_4f57cfc90048_8 (x : Request) :
    basis check_4f57cfc90048_8 x = .entitled ↔ established check_4f57cfc90048_8 x :=
  basis_iff check_4f57cfc90048_8 x
example : tests check_4f57cfc90048_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《绍兴市越剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f1a0d49b4353
原文节选
第十八条（节选）　文化旅游主管部门可以通过公开征集、政府购买等方式扶持优秀越剧剧本创作。
主体许可行为
-/
def check_da67583dbcee_18 : Rule := ⟨.may, none, some "文化旅游主管部门", "通过公开征集、政府购买等方式扶持优秀越剧剧本创作"⟩
theorem rule_da67583dbcee_18 (x : Request) :
    basis check_da67583dbcee_18 x = .allowed ↔ established check_da67583dbcee_18 x :=
  basis_iff check_da67583dbcee_18 x
example : tests check_da67583dbcee_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《绍兴老字号保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965795959156c3
原文节选
第十三条（节选）　本市行政区域内拥有中华老字号、浙江老字号的市场主体以同一字号申报绍兴老字号的，市商务主管部门可以直接授予绍兴老字号称号并予以公布。
条件许可行为
-/
def check_bb72ebc40a63_13 : Rule := ⟨.may, some "本市行政区域内拥有中华老字号、浙江老字号的市场主体以同一字号申报绍兴老字号的", some "市商务主管部门", "直接授予绍兴老字号称号并予以公布"⟩
theorem rule_bb72ebc40a63_13 (x : Request) :
    basis check_bb72ebc40a63_13 x = .allowed ↔ established check_bb72ebc40a63_13 x :=
  basis_iff check_bb72ebc40a63_13 x
example : tests check_bb72ebc40a63_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《绍兴老字号保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965795959156c3
原文节选
第三十条（节选）　绍兴老字号市场主体在被责令暂停使用绍兴老字号标识、证书、牌匾期间继续使用的，市商务主管部门可以会同相关部门取消绍兴老字号称号并向社会公布。
条件许可行为
-/
def check_bb72ebc40a63_30 : Rule := ⟨.may, some "绍兴老字号市场主体在被责令暂停使用绍兴老字号标识、证书、牌匾期间继续使用的", some "市商务主管部门", "会同相关部门取消绍兴老字号称号并向社会公布"⟩
theorem rule_bb72ebc40a63_30 (x : Request) :
    basis check_bb72ebc40a63_30 x = .allowed ↔ established check_bb72ebc40a63_30 x :=
  basis_iff check_bb72ebc40a63_30 x
example : tests check_bb72ebc40a63_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
