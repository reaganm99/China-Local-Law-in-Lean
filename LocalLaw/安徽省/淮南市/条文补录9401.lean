import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《淮南市中小学校不动产保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d73586162c
原文节选
第十条（节选）　中小学校对原有校舍进行改建、扩建或拆除的，应当在征得教育行政部门同意后，按照有关规定办理审批手续。
按明文援引核对办理
-/
def check_e1c557807f48_10 : Rule :=
  ⟨"中小学校对原有校舍进行改建、扩建或拆除的，应当在征得教育行政部门同意后，", "按照", "有关规定", "办理审批手续", .direct⟩
theorem rule_e1c557807f48_10 (e : Evidence) :
    review check_e1c557807f48_10 e = success check_e1c557807f48_10.mode ↔
    e.scope check_e1c557807f48_10.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e1c557807f48_10.authority = .yes ∧ e.version check_e1c557807f48_10.authority = .yes ∧
    route check_e1c557807f48_10 e = .yes ∧ e.performed check_e1c557807f48_10.act = .yes ∧
    e.conformity check_e1c557807f48_10.authority check_e1c557807f48_10.act = .yes :=
  success_iff check_e1c557807f48_10 e
example : tests check_e1c557807f48_10 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《淮南市产品质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07605d44c7b
原文节选
第十八条（节选）　市和县、区人民政府应当对获得中国质量奖、安徽省人民政府质量奖和淮南市市长质量奖等质量荣誉的单位和个人，按照有关规定给予奖励。
按明文援引核对办理
-/
def check_59c390957df4_18 : Rule :=
  ⟨"市和县、区人民政府应当对获得中国质量奖、安徽省人民政府质量奖和淮南市市长质量奖等质量荣誉的单位和个人，", "按照", "有关规定", "给予奖励", .direct⟩
theorem rule_59c390957df4_18 (e : Evidence) :
    review check_59c390957df4_18 e = success check_59c390957df4_18.mode ↔
    e.scope check_59c390957df4_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_59c390957df4_18.authority = .yes ∧ e.version check_59c390957df4_18.authority = .yes ∧
    route check_59c390957df4_18 e = .yes ∧ e.performed check_59c390957df4_18.act = .yes ∧
    e.conformity check_59c390957df4_18.authority check_59c390957df4_18.act = .yes :=
  success_iff check_59c390957df4_18 e
example : tests check_59c390957df4_18 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文节选
第三十六条（节选）　法规案经市人民代表大会常务委员会审议通过后，按照本条例第四章第二十条、第二十一条的规定予以报批和公布。
按明文援引核对办理
-/
def check_d12bfe2853d5_36 : Rule :=
  ⟨"法规案经市人民代表大会常务委员会审议通过后，", "按照", "本条例第四章第二十条、第二十一条的规定", "予以报批和公布", .direct⟩
theorem rule_d12bfe2853d5_36 (e : Evidence) :
    review check_d12bfe2853d5_36 e = success check_d12bfe2853d5_36.mode ↔
    e.scope check_d12bfe2853d5_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d12bfe2853d5_36.authority = .yes ∧ e.version check_d12bfe2853d5_36.authority = .yes ∧
    route check_d12bfe2853d5_36 e = .yes ∧ e.performed check_d12bfe2853d5_36.act = .yes ∧
    e.conformity check_d12bfe2853d5_36.authority check_d12bfe2853d5_36.act = .yes :=
  success_iff check_d12bfe2853d5_36 e
example : tests check_d12bfe2853d5_36 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文节选
第三十条（节选）　乡、村庄规划区内进行乡镇企业、乡村公共设施、公益事业建设和农民住宅建设的，按照《安徽省城乡规划条例》有关规定办理乡村建设规划许可证。
按明文援引核对办理
-/
def check_52f23aa4c87d_30 : Rule :=
  ⟨"乡、村庄规划区内进行乡镇企业、乡村公共设施、公益事业建设和农民住宅建设的，", "按照", "《安徽省城乡规划条例》有关规定", "办理乡村建设规划许可证", .direct⟩
theorem rule_52f23aa4c87d_30 (e : Evidence) :
    review check_52f23aa4c87d_30 e = success check_52f23aa4c87d_30.mode ↔
    e.scope check_52f23aa4c87d_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_52f23aa4c87d_30.authority = .yes ∧ e.version check_52f23aa4c87d_30.authority = .yes ∧
    route check_52f23aa4c87d_30 e = .yes ∧ e.performed check_52f23aa4c87d_30.act = .yes ∧
    e.conformity check_52f23aa4c87d_30.authority check_52f23aa4c87d_30.act = .yes :=
  success_iff check_52f23aa4c87d_30 e
example : tests check_52f23aa4c87d_30 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文节选
第五条（节选）　公用事业行政主管部门会同有关部门按照《淮南市公用事业特许经营条例》的规定，提出实行特许经营的城市公共供水项目，拟订具体实施方案，经市人民政府批准后施行。
按明文援引核对办理
-/
def check_62594e7cd1ca_5 : Rule :=
  ⟨"公用事业行政主管部门会同有关部门", "按照", "《淮南市公用事业特许经营条例》的规定", "提出实行特许经营的城市公共供水项目，拟订具体实施方案，经市人民政府批准后施行", .direct⟩
theorem rule_62594e7cd1ca_5 (e : Evidence) :
    review check_62594e7cd1ca_5 e = success check_62594e7cd1ca_5.mode ↔
    e.scope check_62594e7cd1ca_5.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_62594e7cd1ca_5.authority = .yes ∧ e.version check_62594e7cd1ca_5.authority = .yes ∧
    route check_62594e7cd1ca_5 e = .yes ∧ e.performed check_62594e7cd1ca_5.act = .yes ∧
    e.conformity check_62594e7cd1ca_5.authority check_62594e7cd1ca_5.act = .yes :=
  success_iff check_62594e7cd1ca_5 e
example : tests check_62594e7cd1ca_5 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文节选
第八条（节选）　任何组织和个人有权通过12345政务服务便民热线、12315消费者投诉举报平台等投诉和举报损害淮南牛肉汤产业发展的行为，农业农村、商务、市场监督管理等部门应当按照规定及时予以处理。
按明文援引核对办理
-/
def check_ee3e9f77467a_8 : Rule :=
  ⟨"任何组织和个人有权通过12345政务服务便民热线、12315消费者投诉举报平台等投诉和举报损害淮南牛肉汤产业发展的行为，农业农村、商务、市场监督管理等部门应当", "按照", "规定", "及时予以处理", .direct⟩
theorem rule_ee3e9f77467a_8 (e : Evidence) :
    review check_ee3e9f77467a_8 e = success check_ee3e9f77467a_8.mode ↔
    e.scope check_ee3e9f77467a_8.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ee3e9f77467a_8.authority = .yes ∧ e.version check_ee3e9f77467a_8.authority = .yes ∧
    route check_ee3e9f77467a_8 e = .yes ∧ e.performed check_ee3e9f77467a_8.act = .yes ∧
    e.conformity check_ee3e9f77467a_8.authority check_ee3e9f77467a_8.act = .yes :=
  success_iff check_ee3e9f77467a_8 e
example : tests check_ee3e9f77467a_8 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《淮南市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e061710066
原文节选
第九条（节选）　鼓励符合条件的企业申报高新技术企业，对新获批的高新技术企业按照规定给予奖励。
按明文援引核对办理
-/
def check_f6f7d46389e4_9 : Rule :=
  ⟨"鼓励符合条件的企业申报高新技术企业，对新获批的高新技术企业", "按照", "规定", "给予奖励", .direct⟩
theorem rule_f6f7d46389e4_9 (e : Evidence) :
    review check_f6f7d46389e4_9 e = success check_f6f7d46389e4_9.mode ↔
    e.scope check_f6f7d46389e4_9.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f6f7d46389e4_9.authority = .yes ∧ e.version check_f6f7d46389e4_9.authority = .yes ∧
    route check_f6f7d46389e4_9 e = .yes ∧ e.performed check_f6f7d46389e4_9.act = .yes ∧
    e.conformity check_f6f7d46389e4_9.authority check_f6f7d46389e4_9.act = .yes :=
  success_iff check_f6f7d46389e4_9 e
example : tests check_f6f7d46389e4_9 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
