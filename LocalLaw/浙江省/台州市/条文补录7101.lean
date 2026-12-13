import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文节选
第一条（节选）　为了加强传统村落的保护和利用，传承优秀历史文化遗产，根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_eb7ff3bd2059_1 : Rule :=
  ⟨"加强传统村落的保护和利用", "传承优秀历史文化遗产", [], (some "根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_eb7ff3bd2059_1 (e : Evidence) :
    review check_eb7ff3bd2059_1 e = .allSupported ↔ aligned check_eb7ff3bd2059_1 e :=
  allSupported_iff check_eb7ff3bd2059_1 e
example : tests check_eb7ff3bd2059_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《台州市共富工坊建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8baec20468c
原文节选
第一条（节选）　为了加强共富工坊的建设和管理，推动农民增收、企业增效、集体增富，促进乡村振兴，推进共同富裕，根据有关法律、法规，结合我市实际，制定本规定。
并列立法目的与制定依据
-/
def check_b7a5371a28f7_1 : Rule :=
  ⟨"加强共富工坊的建设和管理", "推动农民增收、企业增效、集体增富", ["促进乡村振兴", "推进共同富裕"], (some "根据有关法律、法规"), (some "结合我市实际")⟩
theorem rule_b7a5371a28f7_1 (e : Evidence) :
    review check_b7a5371a28f7_1 e = .allSupported ↔ aligned check_b7a5371a28f7_1 e :=
  allSupported_iff check_b7a5371a28f7_1 e
example : tests check_b7a5371a28f7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第一条（节选）　为了规范地方立法活动，完善地方立法程序，提高地方立法质量，发挥立法的引领和推动作用，根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《浙江省地方立法条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_53d701852949_1 : Rule :=
  ⟨"规范地方立法活动", "完善地方立法程序", ["提高地方立法质量", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《浙江省地方立法条例》"), (some "结合本市实际")⟩
theorem rule_53d701852949_1 (e : Evidence) :
    review check_53d701852949_1 e = .allSupported ↔ aligned check_53d701852949_1 e :=
  allSupported_iff check_53d701852949_1 e
example : tests check_53d701852949_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、优美、文明的城市环境，根据国务院《城市市容和环境卫生管理条例》《浙江省城市市容和环境卫生管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4a0e015fb313_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美、文明的城市环境", [], (some "根据国务院《城市市容和环境卫生管理条例》《浙江省城市市容和环境卫生管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4a0e015fb313_1 (e : Evidence) :
    review check_4a0e015fb313_1 e = .allSupported ↔ aligned check_4a0e015fb313_1 e :=
  allSupported_iff check_4a0e015fb313_1 e
example : tests check_4a0e015fb313_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第一条（节选）　为了加强城市轨道交通管理，保障城市轨道交通建设和运营安全有序，维护各方合法权益，促进城市轨道交通高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b709531ec42e_1 : Rule :=
  ⟨"加强城市轨道交通管理", "保障城市轨道交通建设和运营安全有序", ["维护各方合法权益", "促进城市轨道交通高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b709531ec42e_1 (e : Evidence) :
    review check_b709531ec42e_1 e = .allSupported ↔ aligned check_b709531ec42e_1 e :=
  allSupported_iff check_b709531ec42e_1 e
example : tests check_b709531ec42e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《台州市居住出租房屋安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a6d46233307b2
原文节选
第一条（节选）　为了规范和加强居住出租房屋安全管理，保护公民、法人和其他组织的人身、财产安全，维护社会秩序和公共安全，根据《中华人民共和国消防法》《浙江省消防条例》《浙江省房屋使用安全管理条例》和《浙江省流动人口居住登记条例》等有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_b2492acd9a8e_1 : Rule :=
  ⟨"规范和加强居住出租房屋安全管理", "保护公民、法人和其他组织的人身、财产安全", ["维护社会秩序和公共安全"], (some "根据《中华人民共和国消防法》《浙江省消防条例》《浙江省房屋使用安全管理条例》和《浙江省流动人口居住登记条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b2492acd9a8e_1 (e : Evidence) :
    review check_b2492acd9a8e_1 e = .allSupported ↔ aligned check_b2492acd9a8e_1 e :=
  allSupported_iff check_b2492acd9a8e_1 e
example : tests check_b2492acd9a8e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文节选
第一条（节选）　为了规范和促进居家养老服务，提高老年人生活质量，根据《中华人民共和国老年人权益保障法》和其他有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_173307afd12c_1 : Rule :=
  ⟨"规范和促进居家养老服务", "提高老年人生活质量", [], (some "根据《中华人民共和国老年人权益保障法》和其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_173307afd12c_1 (e : Evidence) :
    review check_173307afd12c_1 e = .allSupported ↔ aligned check_173307afd12c_1 e :=
  allSupported_iff check_173307afd12c_1 e
example : tests check_173307afd12c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《台州市提高技术工人待遇扩大中等收入群体 若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2cd8fdbb5213
原文节选
第一条（节选）　为了提高技术工人待遇，推动技术工人加快进入中等收入群体，推进共同富裕，根据有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_027ae7662446_1 : Rule :=
  ⟨"提高技术工人待遇", "推动技术工人加快进入中等收入群体", ["推进共同富裕"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_027ae7662446_1 (e : Evidence) :
    review check_027ae7662446_1 e = .allSupported ↔ aligned check_027ae7662446_1 e :=
  allSupported_iff check_027ae7662446_1 e
example : tests check_027ae7662446_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《台州市母婴设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9207dac04bb9
原文节选
第一条（节选）　为了促进全市母婴设施的建设管理，保障妇女和婴幼儿合法权益，营造生育友好的社会环境，根据《中华人民共和国人口与计划生育法》《中华人民共和国妇女权益保障法》《浙江省人口与计划生育条例》等法律、法规规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_f51160a49b48_1 : Rule :=
  ⟨"促进全市母婴设施的建设管理", "保障妇女和婴幼儿合法权益", ["营造生育友好的社会环境"], (some "根据《中华人民共和国人口与计划生育法》《中华人民共和国妇女权益保障法》《浙江省人口与计划生育条例》等法律、法规规定"), (some "结合本市实际")⟩
theorem rule_f51160a49b48_1 (e : Evidence) :
    review check_f51160a49b48_1 e = .allSupported ↔ aligned check_f51160a49b48_1 e :=
  allSupported_iff check_f51160a49b48_1 e
example : tests check_f51160a49b48_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文节选
第一条（节选）　为了规范物业管理活动，维护物业管理各方的合法权益，营造良好的生活和工作环境，促进和谐社区建设，根据《中华人民共和国民法典》、国务院《物业管理条例》和《浙江省物业管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2a6797460486_1 : Rule :=
  ⟨"规范物业管理活动", "维护物业管理各方的合法权益", ["营造良好的生活和工作环境", "促进和谐社区建设"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和《浙江省物业管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_2a6797460486_1 (e : Evidence) :
    review check_2a6797460486_1 e = .allSupported ↔ aligned check_2a6797460486_1 e :=
  allSupported_iff check_2a6797460486_1 e
example : tests check_2a6797460486_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《台州市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168d003f000c2
原文节选
第一条（节选）　为了加强电梯安全工作，预防电梯事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》《浙江省特种设备安全管理条例》和有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_8fe19cdc3d45_1 : Rule :=
  ⟨"加强电梯安全工作", "预防电梯事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》《浙江省特种设备安全管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_8fe19cdc3d45_1 (e : Evidence) :
    review check_8fe19cdc3d45_1 e = .allSupported ↔ aligned check_8fe19cdc3d45_1 e :=
  allSupported_iff check_8fe19cdc3d45_1 e
example : tests check_8fe19cdc3d45_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《台州市长潭水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907c9d646d5cf3
原文节选
第一条（节选）　为了加强长潭水库饮用水水源保护，保障饮用水安全，根据《中华人民共和国水法》《中华人民共和国水污染防治法》《浙江省饮用水水源保护条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b34c6488b7fd_1 : Rule :=
  ⟨"加强长潭水库饮用水水源保护", "保障饮用水安全", [], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》《浙江省饮用水水源保护条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b34c6488b7fd_1 (e : Evidence) :
    review check_b34c6488b7fd_1 e = .allSupported ↔ aligned check_b34c6488b7fd_1 e :=
  allSupported_iff check_b34c6488b7fd_1 e
example : tests check_b34c6488b7fd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
