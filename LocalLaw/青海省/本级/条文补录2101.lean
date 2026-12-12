import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《青海省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe30df340eb1
原文节选
第二十八条（节选）　专利管理部门可以根据活动需要，提供专利保护指导和咨询服务。
许可条件与依据
-/
def check_aeb4c8f906f4_28 : Rule := ⟨.may, none, some "专利管理部门", .basis "根据活动需要", "提供专利保护指导和咨询服务"⟩
theorem rule_aeb4c8f906f4_28 (e : Evidence) :
    review check_aeb4c8f906f4_28 e = .allowed ↔ established check_aeb4c8f906f4_28 e :=
  established_iff check_aeb4c8f906f4_28 e
example : tests check_aeb4c8f906f4_28 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第七条（节选）　乡、民族乡、镇人民代表大会有权罢免本级人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长。
行使条件与完整事项
-/
def check_9b97a36c3f65_7 : Rule := ⟨.right, none, some "乡、民族乡、镇人民代表大会", .none, "罢免本级人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长"⟩
theorem rule_9b97a36c3f65_7 (e : Evidence) :
    review check_9b97a36c3f65_7 e = .entitled ↔ established check_9b97a36c3f65_7 e :=
  established_iff check_9b97a36c3f65_7 e
example : tests check_9b97a36c3f65_7 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第十七条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_e847b4816944_17 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_e847b4816944_17 (e : Evidence) :
    review check_e847b4816944_17 e = .allowed ↔ established check_e847b4816944_17 e :=
  established_iff check_e847b4816944_17 e
example : tests check_e847b4816944_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第十一条（节选）　根据会议议程的需要，可以邀请本省选出的全国人民代表大会代表、省人民代表大会代表、有关部门负责人以及其他相关人员列席会议。
许可条件与完整事项
-/
def check_e2000a668a9f_11 : Rule := ⟨.may, some "根据会议议程的需要", none, .none, "邀请本省选出的全国人民代表大会代表、省人民代表大会代表、有关部门负责人以及其他相关人员列席会议"⟩
theorem rule_e2000a668a9f_11 (e : Evidence) :
    review check_e2000a668a9f_11 e = .allowed ↔ established check_e2000a668a9f_11 e :=
  established_iff check_e2000a668a9f_11 e
example : tests check_e2000a668a9f_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第十一条（节选）　代表团可以分设若干代表小组。
许可条件与完整事项
-/
def check_b84ce2eb02a2_11 : Rule := ⟨.may, none, some "代表团", .none, "分设若干代表小组"⟩
theorem rule_b84ce2eb02a2_11 (e : Evidence) :
    review check_b84ce2eb02a2_11 e = .allowed ↔ established check_b84ce2eb02a2_11 e :=
  established_iff check_b84ce2eb02a2_11 e
example : tests check_b84ce2eb02a2_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第十七条（节选）　主席团可以召开大会全体会议进行大会发言，就议案和有关报告发表意见。
许可条件与完整事项
-/
def check_b84ce2eb02a2_17 : Rule := ⟨.may, none, some "主席团", .none, "召开大会全体会议进行大会发言，就议案和有关报告发表意见"⟩
theorem rule_b84ce2eb02a2_17 (e : Evidence) :
    review check_b84ce2eb02a2_17 e = .allowed ↔ established check_b84ce2eb02a2_17 e :=
  established_iff check_b84ce2eb02a2_17 e
example : tests check_b84ce2eb02a2_17 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第二十条（节选）　省人民代表大会全体会议可以设旁听席。
许可条件与完整事项
-/
def check_b84ce2eb02a2_20 : Rule := ⟨.may, none, some "省人民代表大会全体会议", .none, "设旁听席"⟩
theorem rule_b84ce2eb02a2_20 (e : Evidence) :
    review check_b84ce2eb02a2_20 e = .allowed ↔ established check_b84ce2eb02a2_20 e :=
  established_iff check_b84ce2eb02a2_20 e
example : tests check_b84ce2eb02a2_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《青海省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584d60d0b0fe8
原文节选
第十二条（节选）　市、县级人民政府可以根据实际情况，设立中小企业发展基金。
许可条件与依据
-/
def check_a8c0584e3717_12 : Rule := ⟨.may, none, some "市、县级人民政府", .basis "根据实际情况", "设立中小企业发展基金"⟩
theorem rule_a8c0584e3717_12 (e : Evidence) :
    review check_a8c0584e3717_12 e = .allowed ↔ established check_a8c0584e3717_12 e :=
  established_iff check_a8c0584e3717_12 e
example : tests check_a8c0584e3717_12 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《青海省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584d60d0b0fe8
原文节选
第十三条（节选）　市、县级人民政府可以根据实际情况，设立中小企业续贷周转资金池。
许可条件与依据
-/
def check_a8c0584e3717_13 : Rule := ⟨.may, none, some "市、县级人民政府", .basis "根据实际情况", "设立中小企业续贷周转资金池"⟩
theorem rule_a8c0584e3717_13 (e : Evidence) :
    review check_a8c0584e3717_13 e = .allowed ↔ established check_a8c0584e3717_13 e :=
  established_iff check_a8c0584e3717_13 e
example : tests check_a8c0584e3717_13 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《青海省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584d60d0b0fe8
原文节选
第二十二条（节选）　县级以上人民政府可以通过补助、补偿、奖励等措施，鼓励建设和创办小型微型企业创业基地、孵化基地，为小型微型企业提供生产经营场地和创业辅导、研究开发、管理咨询、融资和市场开发等服务。
许可条件与方式
-/
def check_a8c0584e3717_22 : Rule := ⟨.may, none, some "县级以上人民政府", .method "通过补助、补偿、奖励等措施", "鼓励建设和创办小型微型企业创业基地、孵化基地，为小型微型企业提供生产经营场地和创业辅导、研究开发、管理咨询、融资和市场开发等服务"⟩
theorem rule_a8c0584e3717_22 (e : Evidence) :
    review check_a8c0584e3717_22 e = .allowed ↔ established check_a8c0584e3717_22 e :=
  established_iff check_a8c0584e3717_22 e
example : tests check_a8c0584e3717_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741063653960fa
原文节选
第九条（节选）　上级人力资源社会保障部门根据工作需要，可以调查处理下级人力资源社会保障部门管辖的劳动保障监察案件。
许可条件与完整事项
-/
def check_8f6298c8bfef_9 : Rule := ⟨.may, some "上级人力资源社会保障部门根据工作需要", none, .none, "调查处理下级人力资源社会保障部门管辖的劳动保障监察案件"⟩
theorem rule_8f6298c8bfef_9 (e : Evidence) :
    review check_8f6298c8bfef_9 e = .allowed ↔ established check_8f6298c8bfef_9 e :=
  established_iff check_8f6298c8bfef_9 e
example : tests check_8f6298c8bfef_9 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文节选
第二十一条（节选）　根据工作需要，可以对规范性文件进行联合审查。
许可条件与完整事项
-/
def check_b29b9a103b77_21 : Rule := ⟨.may, some "根据工作需要", none, .none, "对规范性文件进行联合审查"⟩
theorem rule_b29b9a103b77_21 (e : Evidence) :
    review check_b29b9a103b77_21 e = .allowed ↔ established check_b29b9a103b77_21 e :=
  established_iff check_b29b9a103b77_21 e
example : tests check_b29b9a103b77_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文节选
第七条（节选）　房屋征收部门根据需要，可以通过购买服务的方式实施摸底调查、资金测算、房屋测绘、价值评估、法律服务等相关工作。
许可条件与完整事项
-/
def check_4379b9a28128_7 : Rule := ⟨.may, some "房屋征收部门根据需要", none, .none, "通过购买服务的方式实施摸底调查、资金测算、房屋测绘、价值评估、法律服务等相关工作"⟩
theorem rule_4379b9a28128_7 (e : Evidence) :
    review check_4379b9a28128_7 e = .allowed ↔ established check_4379b9a28128_7 e :=
  established_iff check_4379b9a28128_7 e
example : tests check_4379b9a28128_7 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第十一条（节选）　乡（镇）人民政府可以根据实际需要，组织编制乡镇国土空间总体规划，按照国家和省的有关规定报批。
许可条件与依据
-/
def check_97e01ac587f5_11 : Rule := ⟨.may, none, some "乡（镇）人民政府", .basis "根据实际需要", "组织编制乡镇国土空间总体规划，按照国家和省的有关规定报批"⟩
theorem rule_97e01ac587f5_11 (e : Evidence) :
    review check_97e01ac587f5_11 e = .allowed ↔ established check_97e01ac587f5_11 e :=
  established_iff check_97e01ac587f5_11 e
example : tests check_97e01ac587f5_11 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104a82a65fbf
原文节选
第九条（节选）　县级以上市场监管部门可以根据本地实际，组织产品质量监督抽查。
许可条件与依据
-/
def check_21f017c20b8f_9 : Rule := ⟨.may, none, some "县级以上市场监管部门", .basis "根据本地实际", "组织产品质量监督抽查"⟩
theorem rule_21f017c20b8f_9 (e : Evidence) :
    review check_21f017c20b8f_9 e = .allowed ↔ established check_21f017c20b8f_9 e :=
  established_iff check_21f017c20b8f_9 e
example : tests check_21f017c20b8f_9 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第十三条（节选）　乡、民族乡、镇的人民代表大会代表根据实际需要，可以组成代表团。
许可条件与完整事项
-/
def check_934efe060df5_13 : Rule := ⟨.may, some "乡、民族乡、镇的人民代表大会代表根据实际需要", none, .none, "组成代表团"⟩
theorem rule_934efe060df5_13 (e : Evidence) :
    review check_934efe060df5_13 e = .allowed ↔ established check_934efe060df5_13 e :=
  established_iff check_934efe060df5_13 e
example : tests check_934efe060df5_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第十七条（节选）　提质询案的代表有权参加答复质询的会议，发表意见。
行使条件与完整事项
-/
def check_934efe060df5_17 : Rule := ⟨.right, none, some "提质询案的代表", .none, "参加答复质询的会议，发表意见"⟩
theorem rule_934efe060df5_17 (e : Evidence) :
    review check_934efe060df5_17 e = .entitled ↔ established check_934efe060df5_17 e :=
  established_iff check_934efe060df5_17 e
example : tests check_934efe060df5_17 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第六十五条（节选）　县级以上的地方各级人民代表大会闭会期间，可以由本级人民代表大会常务委员会补选上一级人民代表大会代表。
许可条件与完整事项
-/
def check_3f133be2ef77_65 : Rule := ⟨.may, some "县级以上的地方各级人民代表大会闭会期间", none, .none, "由本级人民代表大会常务委员会补选上一级人民代表大会代表"⟩
theorem rule_3f133be2ef77_65 (e : Evidence) :
    review check_3f133be2ef77_65 e = .allowed ↔ established check_3f133be2ef77_65 e :=
  established_iff check_3f133be2ef77_65 e
example : tests check_3f133be2ef77_65 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第三十二条（节选）　省人民代表大会常务委员会根据需要，可以委托下一级人民代表大会常务委员会对有关法律、法规在本行政区域内的实施情况进行检查。
许可条件与完整事项
-/
def check_29cdf146ee94_32 : Rule := ⟨.may, some "省人民代表大会常务委员会根据需要", none, .none, "委托下一级人民代表大会常务委员会对有关法律、法规在本行政区域内的实施情况进行检查"⟩
theorem rule_29cdf146ee94_32 (e : Evidence) :
    review check_29cdf146ee94_32 e = .allowed ↔ established check_29cdf146ee94_32 e :=
  established_iff check_29cdf146ee94_32 e
example : tests check_29cdf146ee94_32 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第四十条（节选）　质询案在专门委员会会议上答复的，提出质询案的常务委员会组成人员有权列席会议，发表意见。
行使条件与完整事项
-/
def check_29cdf146ee94_40 : Rule := ⟨.right, some "质询案在专门委员会会议上答复的", some "提出质询案的常务委员会组成人员", .none, "列席会议，发表意见"⟩
theorem rule_29cdf146ee94_40 (e : Evidence) :
    review check_29cdf146ee94_40 e = .entitled ↔ established check_29cdf146ee94_40 e :=
  established_iff check_29cdf146ee94_40 e
example : tests check_29cdf146ee94_40 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第四十五条（节选）　主任会议可以向本级人民代表大会常务委员会提议组织关于特定问题的调查委员会，提请常务委员会会议审议。
许可条件与完整事项
-/
def check_29cdf146ee94_45 : Rule := ⟨.may, none, some "主任会议", .none, "向本级人民代表大会常务委员会提议组织关于特定问题的调查委员会，提请常务委员会会议审议"⟩
theorem rule_29cdf146ee94_45 (e : Evidence) :
    review check_29cdf146ee94_45 e = .allowed ↔ established check_29cdf146ee94_45 e :=
  established_iff check_29cdf146ee94_45 e
example : tests check_29cdf146ee94_45 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第五十条（节选）　城镇体系规划、城市总体规划、镇总体规划有《中华人民共和国城乡规划法》第四十七条规定情形的，组织编制机关可以依法组织修改，并依照法定程序报批。
许可条件与完整事项
-/
def check_06da40a84176_50 : Rule := ⟨.may, some "城镇体系规划、城市总体规划、镇总体规划有《中华人民共和国城乡规划法》第四十七条规定情形的", some "组织编制机关", .none, "依法组织修改，并依照法定程序报批"⟩
theorem rule_06da40a84176_50 (e : Evidence) :
    review check_06da40a84176_50 e = .allowed ↔ established check_06da40a84176_50 e :=
  established_iff check_06da40a84176_50 e
example : tests check_06da40a84176_50 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第五十九条（节选）　上级人民政府可以向下级人民政府派驻城乡规划督查员，城乡规划督察员对派驻地区的城乡规划工作进行督察。
许可条件与完整事项
-/
def check_06da40a84176_59 : Rule := ⟨.may, none, some "上级人民政府", .none, "向下级人民政府派驻城乡规划督查员，城乡规划督察员对派驻地区的城乡规划工作进行督察"⟩
theorem rule_06da40a84176_59 (e : Evidence) :
    review check_06da40a84176_59 e = .allowed ↔ established check_06da40a84176_59 e :=
  established_iff check_06da40a84176_59 e
example : tests check_06da40a84176_59 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7052379266f
原文节选
第十六条（节选）　居民委员会可以根据居民居住情况，按20户至50户范围设立居民小组，小组长由所在居民小组居民推选。
许可条件与依据
-/
def check_2e3d8934cd13_16 : Rule := ⟨.may, none, some "居民委员会", .basis "根据居民居住情况", "按20户至50户范围设立居民小组，小组长由所在居民小组居民推选"⟩
theorem rule_2e3d8934cd13_16 (e : Evidence) :
    review check_2e3d8934cd13_16 e = .allowed ↔ established check_2e3d8934cd13_16 e :=
  established_iff check_2e3d8934cd13_16 e
example : tests check_2e3d8934cd13_16 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第十六条（节选）　职工不足二百人的，可以根据工作需要，协商设置专职工作人员。
许可条件与依据
-/
def check_caa763980188_16 : Rule := ⟨.may, some "职工不足二百人的", none, .basis "根据工作需要", "协商设置专职工作人员"⟩
theorem rule_caa763980188_16 (e : Evidence) :
    review check_caa763980188_16 e = .allowed ↔ established check_caa763980188_16 e :=
  established_iff check_caa763980188_16 e
example : tests check_caa763980188_16 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第四十三条（节选）　各级工会有权对用人单位拨缴工会经费的情况进行检查。
行使条件与完整事项
-/
def check_caa763980188_43 : Rule := ⟨.right, none, some "各级工会", .none, "对用人单位拨缴工会经费的情况进行检查"⟩
theorem rule_caa763980188_43 (e : Evidence) :
    review check_caa763980188_43 e = .entitled ↔ established check_caa763980188_43 e :=
  established_iff check_caa763980188_43 e
example : tests check_caa763980188_43 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第四十四条（节选）　拒不执行支付令的，工会可以申请人民法院强制执行。
许可条件与完整事项
-/
def check_caa763980188_44 : Rule := ⟨.may, some "拒不执行支付令的", some "工会", .none, "申请人民法院强制执行"⟩
theorem rule_caa763980188_44 (e : Evidence) :
    review check_caa763980188_44 e = .allowed ↔ established check_caa763980188_44 e :=
  established_iff check_caa763980188_44 e
example : tests check_caa763980188_44 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943aee38bc51e8
原文节选
第十六条（节选）　离休、退休、退职的归侨、侨眷职工出国（境）定居后，可以委托其国内的亲友向原单位提交本人生存证明，按期领取离休金、退休金、退职金并按有关规定兑换外币汇出境外。
许可条件与完整事项
-/
def check_34be0b939556_16 : Rule := ⟨.may, some "离休、退休、退职的归侨、侨眷职工出国（境）定居后", none, .none, "委托其国内的亲友向原单位提交本人生存证明，按期领取离休金、退休金、退职金并按有关规定兑换外币汇出境外"⟩
theorem rule_34be0b939556_16 (e : Evidence) :
    review check_34be0b939556_16 e = .allowed ↔ established check_34be0b939556_16 e :=
  established_iff check_34be0b939556_16 e
example : tests check_34be0b939556_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文节选
第十四条（节选）　村民委员会根据村民会议决定，可以将妇女村民代表和人数较少的民族的村民代表名额分配至村民小组。
许可条件与完整事项
-/
def check_655de84c6799_14 : Rule := ⟨.may, some "村民委员会根据村民会议决定", none, .none, "将妇女村民代表和人数较少的民族的村民代表名额分配至村民小组"⟩
theorem rule_655de84c6799_14 (e : Evidence) :
    review check_655de84c6799_14 e = .allowed ↔ established check_655de84c6799_14 e :=
  established_iff check_655de84c6799_14 e
example : tests check_655de84c6799_14 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第二十七条（节选）　情况紧急时，有权要求立即停止作业，从危险区内撤出作业人员。
行使条件与完整事项
-/
def check_92ee84967417_27 : Rule := ⟨.right, some "情况紧急时", none, .none, "要求立即停止作业，从危险区内撤出作业人员"⟩
theorem rule_92ee84967417_27 (e : Evidence) :
    review check_92ee84967417_27 e = .entitled ↔ established check_92ee84967417_27 e :=
  established_iff check_92ee84967417_27 e
example : tests check_92ee84967417_27 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《青海省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cbb96557807c0
原文节选
第二十六条（节选）　县级以上人民政府可以聘请社会监督员，对河湖管理和保护效果进行监督与评价。
许可条件与完整事项
-/
def check_64ca5f05315d_26 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "聘请社会监督员，对河湖管理和保护效果进行监督与评价"⟩
theorem rule_64ca5f05315d_26 (e : Evidence) :
    review check_64ca5f05315d_26 e = .allowed ↔ established check_64ca5f05315d_26 e :=
  established_iff check_64ca5f05315d_26 e
example : tests check_64ca5f05315d_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《青海省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d119ec3fb1458
原文节选
第二十二条（节选）　县级以上人民政府交通运输主管部门可以采取公路超限检测站检测、流动检测、不停车技术监控检测等方式，对货物运输车辆进行超限超载检测。
许可条件与方式
-/
def check_673cae17021f_22 : Rule := ⟨.may, none, some "县级以上人民政府交通运输主管部门", .method "采取公路超限检测站检测、流动检测、不停车技术监控检测等方式", "对货物运输车辆进行超限超载检测"⟩
theorem rule_673cae17021f_22 (e : Evidence) :
    review check_673cae17021f_22 e = .allowed ↔ established check_673cae17021f_22 e :=
  established_iff check_673cae17021f_22 e
example : tests check_673cae17021f_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第四十七条（节选）　消防救援机构经本级人民政府批准，可以招用合同制消防员。
许可条件与完整事项
-/
def check_355d2b53d59e_47 : Rule := ⟨.may, some "消防救援机构经本级人民政府批准", none, .none, "招用合同制消防员"⟩
theorem rule_355d2b53d59e_47 (e : Evidence) :
    review check_355d2b53d59e_47 e = .allowed ↔ established check_355d2b53d59e_47 e :=
  established_iff check_355d2b53d59e_47 e
example : tests check_355d2b53d59e_47 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第十四条（节选）　省人民政府可以根据本行政区域水环境质量状况和水污染防治工作的需要，对国家重点水污染物之外的其他水污染物排放实行总量控制。
许可条件与依据
-/
def check_886bc59cec07_14 : Rule := ⟨.may, none, some "省人民政府", .basis "根据本行政区域水环境质量状况和水污染防治工作的需要", "对国家重点水污染物之外的其他水污染物排放实行总量控制"⟩
theorem rule_886bc59cec07_14 (e : Evidence) :
    review check_886bc59cec07_14 e = .allowed ↔ established check_886bc59cec07_14 e :=
  established_iff check_886bc59cec07_14 e
example : tests check_886bc59cec07_14 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第五十五条（节选）　物业服务企业可以根据业主的委托，提供物业服务合同约定以外的服务项目，服务报酬由双方协商确定。
许可条件与完整事项
-/
def check_e5747f0801cf_55 : Rule := ⟨.may, none, some "物业服务企业", .none, "根据业主的委托，提供物业服务合同约定以外的服务项目，服务报酬由双方协商确定"⟩
theorem rule_e5747f0801cf_55 (e : Evidence) :
    review check_e5747f0801cf_55 e = .allowed ↔ established check_e5747f0801cf_55 e :=
  established_iff check_e5747f0801cf_55 e
example : tests check_e5747f0801cf_55 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第七十条（节选）　业主大会决定利用共有部分及其附属设施进行经营的，可以委托物业服务企业代为管理，并向其支付报酬。
许可条件与完整事项
-/
def check_e5747f0801cf_70 : Rule := ⟨.may, some "业主大会决定利用共有部分及其附属设施进行经营的", none, .none, "委托物业服务企业代为管理，并向其支付报酬"⟩
theorem rule_e5747f0801cf_70 (e : Evidence) :
    review check_e5747f0801cf_70 e = .allowed ↔ established check_e5747f0801cf_70 e :=
  established_iff check_e5747f0801cf_70 e
example : tests check_e5747f0801cf_70 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第四十二条（节选）　省人民政府文化和旅游主管部门可以设立旅游不文明行为记录，建立完善旅游者、旅游从业人员不文明旅游行为档案。
许可条件与完整事项
-/
def check_d11045ed66cf_42 : Rule := ⟨.may, none, some "省人民政府文化和旅游主管部门", .none, "设立旅游不文明行为记录，建立完善旅游者、旅游从业人员不文明旅游行为档案"⟩
theorem rule_d11045ed66cf_42 (e : Evidence) :
    review check_d11045ed66cf_42 e = .allowed ↔ established check_d11045ed66cf_42 e :=
  established_iff check_d11045ed66cf_42 e
example : tests check_d11045ed66cf_42 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第三十一条（节选）　县级人民政府可以根据当地生态环境和植被现状，将水源涵养林（草）区、小流域治理区、封山（滩）育草区和水土流失严重的荒山荒坡划定为禁牧区，并发布禁牧令。
许可条件与完整事项
-/
def check_485e4db4bdc5_31 : Rule := ⟨.may, none, some "县级人民政府", .none, "根据当地生态环境和植被现状，将水源涵养林（草）区、小流域治理区、封山（滩）育草区和水土流失严重的荒山荒坡划定为禁牧区，并发布禁牧令"⟩
theorem rule_485e4db4bdc5_31 (e : Evidence) :
    review check_485e4db4bdc5_31 e = .allowed ↔ established check_485e4db4bdc5_31 e :=
  established_iff check_485e4db4bdc5_31 e
example : tests check_485e4db4bdc5_31 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《青海省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f100545d21ea
原文节选
第二十七条（节选）　县级以上人民政府可以通过政府购买服务、委托运营的方式，为符合条件的居家老年人提供助餐、助浴、助洁、助行、助医、助急等服务，满足居家老年人照护服务需求。
许可条件与方式
-/
def check_c62b7ada4f1a_27 : Rule := ⟨.may, none, some "县级以上人民政府", .method "通过政府购买服务、委托运营的方式", "为符合条件的居家老年人提供助餐、助浴、助洁、助行、助医、助急等服务，满足居家老年人照护服务需求"⟩
theorem rule_c62b7ada4f1a_27 (e : Evidence) :
    review check_c62b7ada4f1a_27 e = .allowed ↔ established check_c62b7ada4f1a_27 e :=
  established_iff check_c62b7ada4f1a_27 e
example : tests check_c62b7ada4f1a_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第二十三条（节选）　邮政企业可以根据用户要求，与用户签订邮政普遍服务的延伸服务协议，提供延伸服务。
许可条件与依据
-/
def check_66dc5d6ff3a0_23 : Rule := ⟨.may, none, some "邮政企业", .basis "根据用户要求", "与用户签订邮政普遍服务的延伸服务协议，提供延伸服务"⟩
theorem rule_66dc5d6ff3a0_23 (e : Evidence) :
    review check_66dc5d6ff3a0_23 e = .allowed ↔ established check_66dc5d6ff3a0_23 e :=
  established_iff check_66dc5d6ff3a0_23 e
example : tests check_66dc5d6ff3a0_23 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《青海省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd36fcc119d4
原文节选
第八条（节选）　执收单位根据法律、法规、规章、国家及省人民政府的规定，可以委托其他单位征收非税收入。
许可条件与完整事项
-/
def check_a90a90ede142_8 : Rule := ⟨.may, some "执收单位根据法律、法规、规章、国家及省人民政府的规定", none, .none, "委托其他单位征收非税收入"⟩
theorem rule_a90a90ede142_8 (e : Evidence) :
    review check_a90a90ede142_8 e = .allowed ↔ established check_a90a90ede142_8 e :=
  established_iff check_a90a90ede142_8 e
example : tests check_a90a90ede142_8 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第四十四条（节选）　县级以上人民代表大会常务委员会可以要求本级人民政府对重点部门、重点支出、重大投资项目以及政府债务等进行专项绩效评价，并听取和审议关于绩效评价的专项工作报告。
许可条件与完整事项
-/
def check_0da8de37db15_44 : Rule := ⟨.may, none, some "县级以上人民代表大会常务委员会", .none, "要求本级人民政府对重点部门、重点支出、重大投资项目以及政府债务等进行专项绩效评价，并听取和审议关于绩效评价的专项工作报告"⟩
theorem rule_0da8de37db15_44 (e : Evidence) :
    review check_0da8de37db15_44 e = .allowed ↔ established check_0da8de37db15_44 e :=
  established_iff check_0da8de37db15_44 e
example : tests check_0da8de37db15_44 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第四十五条（节选）　县级以上人民代表大会财政经济委员会可以对照绩效目标、支出预算和支出政策等，通过听取汇报、实地检查、专题调研、召开座谈会、参与重大事项事前评估、利用预算联网监督系统、引入第三方中介机构等多种形式跟踪监督绩效管理情况。
许可条件与完整事项
-/
def check_0da8de37db15_45 : Rule := ⟨.may, none, some "县级以上人民代表大会财政经济委员会", .none, "对照绩效目标、支出预算和支出政策等，通过听取汇报、实地检查、专题调研、召开座谈会、参与重大事项事前评估、利用预算联网监督系统、引入第三方中介机构等多种形式跟踪监督绩效管理情况"⟩
theorem rule_0da8de37db15_45 (e : Evidence) :
    review check_0da8de37db15_45 e = .allowed ↔ established check_0da8de37db15_45 e :=
  established_iff check_0da8de37db15_45 e
example : tests check_0da8de37db15_45 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第五十条（节选）　根据需要，人民代表大会常务委员会可以听取审计查出突出问题责任部门单位的单项整改报告。
许可条件与完整事项
-/
def check_0da8de37db15_50 : Rule := ⟨.may, some "根据需要", some "人民代表大会常务委员会", .none, "听取审计查出突出问题责任部门单位的单项整改报告"⟩
theorem rule_0da8de37db15_50 (e : Evidence) :
    review check_0da8de37db15_50 e = .allowed ↔ established check_0da8de37db15_50 e :=
  established_iff check_0da8de37db15_50 e
example : tests check_0da8de37db15_50 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《青海省鼠疫防控条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f3af1d8f3b55
原文节选
第十条（节选）　县级以上人民政府可以通过购买服务、引导志愿者参与等方式，动员社会力量共同开展鼠疫防控工作。
许可条件与方式
-/
def check_58cc30052bb3_10 : Rule := ⟨.may, none, some "县级以上人民政府", .method "通过购买服务、引导志愿者参与等方式", "动员社会力量共同开展鼠疫防控工作"⟩
theorem rule_58cc30052bb3_10 (e : Evidence) :
    review check_58cc30052bb3_10 e = .allowed ↔ established check_58cc30052bb3_10 e :=
  established_iff check_58cc30052bb3_10 e
example : tests check_58cc30052bb3_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
