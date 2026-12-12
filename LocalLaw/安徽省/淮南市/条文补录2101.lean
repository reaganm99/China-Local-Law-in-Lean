import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文节选
第十一条（节选）　有关专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_d12bfe2853d5_11 : Rule := ⟨.may, some "有关专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_d12bfe2853d5_11 (e : Evidence) :
    review check_d12bfe2853d5_11 e = .allowed ↔ established check_d12bfe2853d5_11 e :=
  established_iff check_d12bfe2853d5_11 e
example : tests check_d12bfe2853d5_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文节选
第二十条（节选）　同一物业管理区域分期开发的，可以在分期开发期间成立业主大会，选举产生业主委员会。
许可条件与完整事项
-/
def check_07db8bafcc31_20 : Rule := ⟨.may, some "同一物业管理区域分期开发的", none, .none, "在分期开发期间成立业主大会，选举产生业主委员会"⟩
theorem rule_07db8bafcc31_20 (e : Evidence) :
    review check_07db8bafcc31_20 e = .allowed ↔ established check_07db8bafcc31_20 e :=
  established_iff check_07db8bafcc31_20 e
example : tests check_07db8bafcc31_20 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《淮南市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
原文节选
第十三条（节选）　公共资源交易项目单位可以根据项目需要，提出竞争主体资格条件。
许可条件与依据
-/
def check_ce3e65f7da7d_13 : Rule := ⟨.may, none, some "公共资源交易项目单位", .basis "根据项目需要", "提出竞争主体资格条件"⟩
theorem rule_ce3e65f7da7d_13 (e : Evidence) :
    review check_ce3e65f7da7d_13 e = .allowed ↔ established check_ce3e65f7da7d_13 e :=
  established_iff check_ce3e65f7da7d_13 e
example : tests check_ce3e65f7da7d_13 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《淮南市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b84855953404d
原文节选
第十七条（节选）　任何单位和个人有权对餐饮浪费行为进行劝阻，向12345市民热线投诉、举报；
行使条件与完整事项
-/
def check_6d7eafdbf981_17 : Rule := ⟨.right, none, some "任何单位和个人", .none, "对餐饮浪费行为进行劝阻，向12345市民热线投诉、举报"⟩
theorem rule_6d7eafdbf981_17 (e : Evidence) :
    review check_6d7eafdbf981_17 e = .entitled ↔ established check_6d7eafdbf981_17 e :=
  established_iff check_6d7eafdbf981_17 e
example : tests check_6d7eafdbf981_17 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文节选
第十六条（节选）　政府在出让商品住宅用地时，可以按照保障性住房年度计划确定的比例和数量，与土地使用权受让人约定在该宗土地内建设一定比例的保障性住房。
许可条件与依据
-/
def check_9e2aeb89dcff_16 : Rule := ⟨.may, some "政府在出让商品住宅用地时", none, .basis "按照保障性住房年度计划确定的比例和数量", "与土地使用权受让人约定在该宗土地内建设一定比例的保障性住房"⟩
theorem rule_9e2aeb89dcff_16 (e : Evidence) :
    review check_9e2aeb89dcff_16 e = .allowed ↔ established check_9e2aeb89dcff_16 e :=
  established_iff check_9e2aeb89dcff_16 e
example : tests check_9e2aeb89dcff_16 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第三十八条（节选）　市人民政府可以根据实际需要，对城市管理事项制定具体管理办法。
许可条件与依据
-/
def check_46977e581c83_38 : Rule := ⟨.may, none, some "市人民政府", .basis "根据实际需要", "对城市管理事项制定具体管理办法"⟩
theorem rule_46977e581c83_38 (e : Evidence) :
    review check_46977e581c83_38 e = .allowed ↔ established check_46977e581c83_38 e :=
  established_iff check_46977e581c83_38 e
example : tests check_46977e581c83_38 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《淮南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02778422e39
原文节选
第二十二条（节选）　逾期不缴纳的，供热企业可以按照合同约定暂停供热，收取违约金。
许可条件与完整事项
-/
def check_3915041743a0_22 : Rule := ⟨.may, some "逾期不缴纳的", some "供热企业", .none, "按照合同约定暂停供热，收取违约金"⟩
theorem rule_3915041743a0_22 (e : Evidence) :
    review check_3915041743a0_22 e = .allowed ↔ established check_3915041743a0_22 e :=
  established_iff check_3915041743a0_22 e
example : tests check_3915041743a0_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《淮南市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843e7f30362
原文节选
第二十二条（节选）　烈士子女报考普通高级中学的，可以按照录取分值百分之十的标准，降低分数录取。
许可条件与依据
-/
def check_1733519e77a0_22 : Rule := ⟨.may, some "烈士子女报考普通高级中学的", none, .basis "按照录取分值百分之十的标准", "降低分数录取"⟩
theorem rule_1733519e77a0_22 (e : Evidence) :
    review check_1733519e77a0_22 e = .allowed ↔ established check_1733519e77a0_22 e :=
  established_iff check_1733519e77a0_22 e
example : tests check_1733519e77a0_22 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第九条（节选）　市人民政府可以根据社会经济发展和环境、道路交通状况，对某些营运车辆和特种车辆实行总量控制；
许可条件与依据
-/
def check_1310f342a142_9 : Rule := ⟨.may, none, some "市人民政府", .basis "根据社会经济发展和环境、道路交通状况", "对某些营运车辆和特种车辆实行总量控制"⟩
theorem rule_1310f342a142_9 (e : Evidence) :
    review check_1310f342a142_9 e = .allowed ↔ established check_1310f342a142_9 e :=
  established_iff check_1310f342a142_9 e
example : tests check_1310f342a142_9 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
