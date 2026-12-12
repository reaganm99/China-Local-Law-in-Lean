import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《中山市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0
原文节选
第二十九条（节选）　高等院校、科研院所等事业单位可以聘请具有创新实践经验的企业家、科研和技术技能人才担任兼职教师或者兼职研究员。
主体许可行为
-/
def check_cc1e4a14e134_29 : Rule := ⟨.may, none, some "高等院校、科研院所等事业单位", "聘请具有创新实践经验的企业家、科研和技术技能人才担任兼职教师或者兼职研究员"⟩
theorem rule_cc1e4a14e134_29 (x : Request) :
    basis check_cc1e4a14e134_29 x = .allowed ↔ established check_cc1e4a14e134_29 x :=
  basis_iff check_cc1e4a14e134_29 x
example : tests check_cc1e4a14e134_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《中山市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0
原文节选
第三十五条（节选）　符合条件的高等学校、科研机构、医疗机构、大型企业以及其他专业技术人才密集的企业事业单位可以按照规定自主制定职称评审标准、组建评审机构以及评审专家库、开展职称评审。
主体许可行为
-/
def check_cc1e4a14e134_35 : Rule := ⟨.may, none, some "符合条件的高等学校、科研机构、医疗机构、大型企业以及其他专业技术人才密集的企业事业单位", "按照规定自主制定职称评审标准、组建评审机构以及评审专家库、开展职称评审"⟩
theorem rule_cc1e4a14e134_35 (x : Request) :
    basis check_cc1e4a14e134_35 x = .allowed ↔ established check_cc1e4a14e134_35 x :=
  basis_iff check_cc1e4a14e134_35 x
example : tests check_cc1e4a14e134_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《中山市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0
原文节选
第四十四条（节选）　单位可以制定奖励和报酬规定或者与科研人员约定奖励和报酬的方式、数额和时限。
主体许可行为
-/
def check_cc1e4a14e134_44 : Rule := ⟨.may, none, some "单位", "制定奖励和报酬规定或者与科研人员约定奖励和报酬的方式、数额和时限"⟩
theorem rule_cc1e4a14e134_44 (x : Request) :
    basis check_cc1e4a14e134_44 x = .allowed ↔ established check_cc1e4a14e134_44 x :=
  basis_iff check_cc1e4a14e134_44 x
example : tests check_cc1e4a14e134_44 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文节选
第十四条（节选）　单位和个人可以依法利用自有或者享有使用权的人防工程、储备土地、空置用地、闲置建筑等设置临时停车场。
主体许可行为
-/
def check_f0c272dc9683_14 : Rule := ⟨.may, none, some "单位和个人", "依法利用自有或者享有使用权的人防工程、储备土地、空置用地、闲置建筑等设置临时停车场"⟩
theorem rule_f0c272dc9683_14 (x : Request) :
    basis check_f0c272dc9683_14 x = .allowed ↔ established check_f0c272dc9683_14 x :=
  basis_iff check_f0c272dc9683_14 x
example : tests check_f0c272dc9683_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文节选
第二十三条（节选）　其他采用信息化管理的停车场的经营者或者管理者可以将停车泊位使用信息实时上传市停车信息综合服务平台。
主体许可行为
-/
def check_f0c272dc9683_23 : Rule := ⟨.may, none, some "其他采用信息化管理的停车场的经营者或者管理者", "将停车泊位使用信息实时上传市停车信息综合服务平台"⟩
theorem rule_f0c272dc9683_23 (x : Request) :
    basis check_f0c272dc9683_23 x = .allowed ↔ established check_f0c272dc9683_23 x :=
  basis_iff check_f0c272dc9683_23 x
example : tests check_f0c272dc9683_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文节选
第三十三条（节选）　逾期不改正的，可以按照每个停车泊位每日一百元的标准处以罚款。
条件许可行为
-/
def check_f0c272dc9683_33 : Rule := ⟨.may, some "逾期不改正的", none, "按照每个停车泊位每日一百元的标准处以罚款"⟩
theorem rule_f0c272dc9683_33 (x : Request) :
    basis check_f0c272dc9683_33 x = .allowed ↔ established check_f0c272dc9683_33 x :=
  basis_iff check_f0c272dc9683_33 x
example : tests check_f0c272dc9683_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第三十二条（节选）　主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改后再向常务委员会提出。
条件许可行为
-/
def check_b88b5d80b6ad_32 : Rule := ⟨.may, some "主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改后再向常务委员会提出"⟩
theorem rule_b88b5d80b6ad_32 (x : Request) :
    basis check_b88b5d80b6ad_32 x = .allowed ↔ established check_b88b5d80b6ad_32 x :=
  basis_iff check_b88b5d80b6ad_32 x
example : tests check_b88b5d80b6ad_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第六十一条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会有关专门委员会可以向常务委员会提出地方性法规解释的要求。
主体许可行为
-/
def check_b88b5d80b6ad_61 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会有关专门委员会", "向常务委员会提出地方性法规解释的要求"⟩
theorem rule_b88b5d80b6ad_61 (x : Request) :
    basis check_b88b5d80b6ad_61 x = .allowed ↔ established check_b88b5d80b6ad_61 x :=
  basis_iff check_b88b5d80b6ad_61 x
example : tests check_b88b5d80b6ad_61 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《中山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b802c406cfa
原文节选
第十五条（节选）　产生工业固体废物的单位和其他生产经营者可以依法委托他人处理所产生的工业固体废物。
主体许可行为
-/
def check_1d254aee1dd1_15 : Rule := ⟨.may, none, some "产生工业固体废物的单位和其他生产经营者", "依法委托他人处理所产生的工业固体废物"⟩
theorem rule_1d254aee1dd1_15 (x : Request) :
    basis check_1d254aee1dd1_15 x = .allowed ↔ established check_1d254aee1dd1_15 x :=
  basis_iff check_1d254aee1dd1_15 x
example : tests check_1d254aee1dd1_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《中山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b802c406cfa
原文节选
第二十一条（节选）　生态环境主管部门和其他负有工业固体废物污染防治监督管理职责的部门可以依法利用无人机、卫星遥感、视频巡检、视频监控等非现场监管手段开展监督管理和取证。
主体许可行为
-/
def check_1d254aee1dd1_21 : Rule := ⟨.may, none, some "生态环境主管部门和其他负有工业固体废物污染防治监督管理职责的部门", "依法利用无人机、卫星遥感、视频巡检、视频监控等非现场监管手段开展监督管理和取证"⟩
theorem rule_1d254aee1dd1_21 (x : Request) :
    basis check_1d254aee1dd1_21 x = .allowed ↔ established check_1d254aee1dd1_21 x :=
  basis_iff check_1d254aee1dd1_21 x
example : tests check_1d254aee1dd1_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《中山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b802c406cfa
原文节选
第二十二条（节选）　产生、收集、贮存、运输、利用、处置工业固体废物的单位可以依托市工业固体废物交易信息平台发布工业固体废物产生、收集、贮存、运输、利用、处置等交易信息。
主体许可行为
-/
def check_1d254aee1dd1_22 : Rule := ⟨.may, none, some "产生、收集、贮存、运输、利用、处置工业固体废物的单位", "依托市工业固体废物交易信息平台发布工业固体废物产生、收集、贮存、运输、利用、处置等交易信息"⟩
theorem rule_1d254aee1dd1_22 (x : Request) :
    basis check_1d254aee1dd1_22 x = .allowed ↔ established check_1d254aee1dd1_22 x :=
  basis_iff check_1d254aee1dd1_22 x
example : tests check_1d254aee1dd1_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《中山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b802c406cfa
原文节选
第二十三条（节选）　任何单位和个人可以通过市生态环境主管部门微信公众号、政务网以及公布的其他方式对违法行为进行举报。
主体许可行为
-/
def check_1d254aee1dd1_23 : Rule := ⟨.may, none, some "任何单位和个人", "通过市生态环境主管部门微信公众号、政务网以及公布的其他方式对违法行为进行举报"⟩
theorem rule_1d254aee1dd1_23 (x : Request) :
    basis check_1d254aee1dd1_23 x = .allowed ↔ established check_1d254aee1dd1_23 x :=
  basis_iff check_1d254aee1dd1_23 x
example : tests check_1d254aee1dd1_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《中山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b802c406cfa
原文节选
第三十一条（节选）　有关行政机关可以依法向人民法院提起生态环境损害赔偿诉讼；
主体许可行为
-/
def check_1d254aee1dd1_31 : Rule := ⟨.may, none, some "有关行政机关", "依法向人民法院提起生态环境损害赔偿诉讼"⟩
theorem rule_1d254aee1dd1_31 (x : Request) :
    basis check_1d254aee1dd1_31 x = .allowed ↔ established check_1d254aee1dd1_31 x :=
  basis_iff check_1d254aee1dd1_31 x
example : tests check_1d254aee1dd1_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《中山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f
原文节选
第二十九条（节选）　产权人、经营管理单位可以委托物业服务人或者专业运营维护单位维护管理。
主体许可行为
-/
def check_90f6773ccffc_29 : Rule := ⟨.may, none, some "产权人、经营管理单位", "委托物业服务人或者专业运营维护单位维护管理"⟩
theorem rule_90f6773ccffc_29 (x : Request) :
    basis check_90f6773ccffc_29 x = .allowed ↔ established check_90f6773ccffc_29 x :=
  basis_iff check_90f6773ccffc_29 x
example : tests check_90f6773ccffc_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《中山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e227201809e80148301f4
原文节选
第二十条（节选）　拒不提供的，现场行政执法人员可以按照规定通知公安机关进行现场查验。
条件许可行为
-/
def check_26b1e29f03cf_20 : Rule := ⟨.may, some "拒不提供的", some "现场行政执法人员", "按照规定通知公安机关进行现场查验"⟩
theorem rule_26b1e29f03cf_20 (x : Request) :
    basis check_26b1e29f03cf_20 x = .allowed ↔ established check_26b1e29f03cf_20 x :=
  basis_iff check_26b1e29f03cf_20 x
example : tests check_26b1e29f03cf_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《中山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e227201809e80148301f4
原文节选
第三十七条（节选）　拒不改正或者多次违反的，可以在法律、法规规定的行政处罚幅度范围内从重处罚。
条件许可行为
-/
def check_26b1e29f03cf_37 : Rule := ⟨.may, some "拒不改正或者多次违反的", none, "在法律、法规规定的行政处罚幅度范围内从重处罚"⟩
theorem rule_26b1e29f03cf_37 (x : Request) :
    basis check_26b1e29f03cf_37 x = .allowed ↔ established check_26b1e29f03cf_37 x :=
  basis_iff check_26b1e29f03cf_37 x
example : tests check_26b1e29f03cf_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
