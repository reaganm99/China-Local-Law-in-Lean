import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黑龙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5
原文节选
第十条（节选）　中医医疗机构应当预防医疗纠纷发生，建立健全医患沟通机制和投诉接待制度，公布医疗纠纷解决途径、程序和联系方式等，方便患者投诉或者咨询。
明示主体的整句履行义务
-/
def check_ff926fcc50f5_10 : Rule :=
  ⟨"中医医疗机构", "中医医疗机构", "", "预防医疗纠纷发生，建立健全医患沟通机制和投诉接待制度，公布医疗纠纷解决途径、程序和联系方式等，方便患者投诉或者咨询", .duty⟩
theorem rule_ff926fcc50f5_10 (e : Evidence) :
    review check_ff926fcc50f5_10 e = outcome check_ff926fcc50f5_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff926fcc50f5_10.context = .yes ∧ e.party check_ff926fcc50f5_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff926fcc50f5_10.action = .yes ∧ qualification check_ff926fcc50f5_10 e = .yes :=
  review_iff check_ff926fcc50f5_10 e
example : tests check_ff926fcc50f5_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第五十九条（节选）　调查委员会可以聘请专家参加调查工作。
明示主体的整句选择办理
-/
def check_812790524f39_59 : Rule :=
  ⟨"调查委员会", "调查委员会", "", "聘请专家参加调查工作", .choice⟩
theorem rule_812790524f39_59 (e : Evidence) :
    review check_812790524f39_59 e = outcome check_812790524f39_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_812790524f39_59.context = .yes ∧ e.party check_812790524f39_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_812790524f39_59.action = .yes ∧ qualification check_812790524f39_59 e = .yes :=
  review_iff check_812790524f39_59 e
example : tests check_812790524f39_59 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第八十九条（节选）　有权机关应当依纪依法问责，并及时将问责结果向营商环境主管部门反馈。
明示主体的整句履行义务
-/
def check_d525f3e32ae3_89 : Rule :=
  ⟨"有权机关", "有权机关", "", "依纪依法问责，并及时将问责结果向营商环境主管部门反馈", .duty⟩
theorem rule_d525f3e32ae3_89 (e : Evidence) :
    review check_d525f3e32ae3_89 e = outcome check_d525f3e32ae3_89.mode true ↔ e.sameEvent = true ∧
    e.applies check_d525f3e32ae3_89.context = .yes ∧ e.party check_d525f3e32ae3_89.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d525f3e32ae3_89.action = .yes ∧ qualification check_d525f3e32ae3_89 e = .yes :=
  review_iff check_d525f3e32ae3_89 e
example : tests check_d525f3e32ae3_89 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23
原文节选
第四十九条（节选）　县级以上人民政府有关部门可以将不涉及行政处罚、行政强制的养老医疗、教育辅导、社区建设、志愿服务等民生事项，面向具有专业资质的中小企业购买服务。
明示主体的整句选择办理
-/
def check_579466a734db_49 : Rule :=
  ⟨"县级以上人民政府有关部门", "县级以上人民政府有关部门", "", "将不涉及行政处罚、行政强制的养老医疗、教育辅导、社区建设、志愿服务等民生事项，面向具有专业资质的中小企业购买服务", .choice⟩
theorem rule_579466a734db_49 (e : Evidence) :
    review check_579466a734db_49 e = outcome check_579466a734db_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_579466a734db_49.context = .yes ∧ e.party check_579466a734db_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_579466a734db_49.action = .yes ∧ qualification check_579466a734db_49 e = .yes :=
  review_iff check_579466a734db_49 e
example : tests check_579466a734db_49 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文节选
第三十九条（节选）　医疗保障行政部门、医疗保障经办机构应当做好集中带量采购医疗保障基金预付工作。
明示主体的整句履行义务
-/
def check_afcbd31cdcbd_39 : Rule :=
  ⟨"医疗保障行政部门、医疗保障经办机构", "医疗保障行政部门、医疗保障经办机构", "", "做好集中带量采购医疗保障基金预付工作", .duty⟩
theorem rule_afcbd31cdcbd_39 (e : Evidence) :
    review check_afcbd31cdcbd_39 e = outcome check_afcbd31cdcbd_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_afcbd31cdcbd_39.context = .yes ∧ e.party check_afcbd31cdcbd_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_afcbd31cdcbd_39.action = .yes ∧ qualification check_afcbd31cdcbd_39 e = .yes :=
  review_iff check_afcbd31cdcbd_39 e
example : tests check_afcbd31cdcbd_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03cac11ed3fc7
原文节选
第二十一条（节选）　省、设区的市级人民政府生态环境主管部门应当根据本行政区域危险废物产生量和利用处置能力，每年发布危险废物利用处置能力建设引导性公告，促进危险废物收集利用处置企业规模化发展、专业化运营。
明示主体的整句履行义务
-/
def check_9e85cf7fb87a_21 : Rule :=
  ⟨"省、设区的市级人民政府生态环境主管部门", "省、设区的市级人民政府生态环境主管部门", "", "根据本行政区域危险废物产生量和利用处置能力，每年发布危险废物利用处置能力建设引导性公告，促进危险废物收集利用处置企业规模化发展、专业化运营", .duty⟩
theorem rule_9e85cf7fb87a_21 (e : Evidence) :
    review check_9e85cf7fb87a_21 e = outcome check_9e85cf7fb87a_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e85cf7fb87a_21.context = .yes ∧ e.party check_9e85cf7fb87a_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e85cf7fb87a_21.action = .yes ∧ qualification check_9e85cf7fb87a_21 e = .yes :=
  review_iff check_9e85cf7fb87a_21 e
example : tests check_9e85cf7fb87a_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03cac11ed3fc7
原文节选
第二十五条（节选）　省、设区的市级人民政府生态环境主管部门应当会同交通运输主管部门和公安部门加强危险废物转移管理工作。
明示主体的整句履行义务
-/
def check_9e85cf7fb87a_25 : Rule :=
  ⟨"省、设区的市级人民政府生态环境主管部门", "省、设区的市级人民政府生态环境主管部门", "", "会同交通运输主管部门和公安部门加强危险废物转移管理工作", .duty⟩
theorem rule_9e85cf7fb87a_25 (e : Evidence) :
    review check_9e85cf7fb87a_25 e = outcome check_9e85cf7fb87a_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e85cf7fb87a_25.context = .yes ∧ e.party check_9e85cf7fb87a_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e85cf7fb87a_25.action = .yes ∧ qualification check_9e85cf7fb87a_25 e = .yes :=
  review_iff check_9e85cf7fb87a_25 e
example : tests check_9e85cf7fb87a_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842ce4a0249
原文节选
第十八条（节选）　省人民政府应当加强民族师范院校建设，为民族教育学校培养合格教师。
明示主体的整句履行义务
-/
def check_a82d1d841bfd_18 : Rule :=
  ⟨"省人民政府", "省人民政府", "", "加强民族师范院校建设，为民族教育学校培养合格教师", .duty⟩
theorem rule_a82d1d841bfd_18 (e : Evidence) :
    review check_a82d1d841bfd_18 e = outcome check_a82d1d841bfd_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_a82d1d841bfd_18.context = .yes ∧ e.party check_a82d1d841bfd_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a82d1d841bfd_18.action = .yes ∧ qualification check_a82d1d841bfd_18 e = .yes :=
  review_iff check_a82d1d841bfd_18 e
example : tests check_a82d1d841bfd_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第七十五条（节选）　公安机关、人民检察院、人民法院应当坚持各类经营主体法律地位平等、权利保护平等，为民营经济发展提供司法保障。
明示主体的整句履行义务
-/
def check_ed5cd00fb3b2_75 : Rule :=
  ⟨"公安机关、人民检察院、人民法院", "公安机关、人民检察院、人民法院", "", "坚持各类经营主体法律地位平等、权利保护平等，为民营经济发展提供司法保障", .duty⟩
theorem rule_ed5cd00fb3b2_75 (e : Evidence) :
    review check_ed5cd00fb3b2_75 e = outcome check_ed5cd00fb3b2_75.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed5cd00fb3b2_75.context = .yes ∧ e.party check_ed5cd00fb3b2_75.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed5cd00fb3b2_75.action = .yes ∧ qualification check_ed5cd00fb3b2_75 e = .yes :=
  review_iff check_ed5cd00fb3b2_75 e
example : tests check_ed5cd00fb3b2_75 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文节选
第四十二条（节选）　人民法院、人民检察院、公安机关以及其他有关部门、单位应当保障法律援助人员依法提供法律援助，通过开通会见绿色通道、提供远程会见、电子阅卷、视频见证认罪认罚等方式，为法律援助人员开展工作提供便利。
明示主体的整句履行义务
-/
def check_f3f7af0b30d0_42 : Rule :=
  ⟨"人民法院、人民检察院、公安机关以及其他有关部门、单位", "人民法院、人民检察院、公安机关以及其他有关部门、单位", "", "保障法律援助人员依法提供法律援助，通过开通会见绿色通道、提供远程会见、电子阅卷、视频见证认罪认罚等方式，为法律援助人员开展工作提供便利", .duty⟩
theorem rule_f3f7af0b30d0_42 (e : Evidence) :
    review check_f3f7af0b30d0_42 e = outcome check_f3f7af0b30d0_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3f7af0b30d0_42.context = .yes ∧ e.party check_f3f7af0b30d0_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3f7af0b30d0_42.action = .yes ∧ qualification check_f3f7af0b30d0_42 e = .yes :=
  review_iff check_f3f7af0b30d0_42 e
example : tests check_f3f7af0b30d0_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第四十五条（节选）　县级以上人民政府消防救援机构可以在法定权限内书面委托符合法定条件的组织，对有关违反消防安全管理的行为依法实施行政处罚。
明示主体的整句选择办理
-/
def check_b3b514684164_45 : Rule :=
  ⟨"县级以上人民政府消防救援机构", "县级以上人民政府消防救援机构", "", "在法定权限内书面委托符合法定条件的组织，对有关违反消防安全管理的行为依法实施行政处罚", .choice⟩
theorem rule_b3b514684164_45 (e : Evidence) :
    review check_b3b514684164_45 e = outcome check_b3b514684164_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3b514684164_45.context = .yes ∧ e.party check_b3b514684164_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3b514684164_45.action = .yes ∧ qualification check_b3b514684164_45 e = .yes :=
  review_iff check_b3b514684164_45 e
example : tests check_b3b514684164_45 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584fbf411112b
原文节选
第十三条（节选）　设区的市、县（市）人民政府公安机关交通管理部门应当将电动车登记的事项、条件、依据、程序、时限以及收费标准、需要提交的材料目录和申请表示范文本等在办公场所公示，推行一次办结、限时办结等制度，并通过合理设置登记办理站点和推行带牌销售等方式，为办理电动车登记提供便利高效的服务。
明示主体的整句履行义务
-/
def check_687c4032369b_13 : Rule :=
  ⟨"设区的市、县（市）人民政府公安机关交通管理部门", "设区的市、县（市）人民政府公安机关交通管理部门", "", "将电动车登记的事项、条件、依据、程序、时限以及收费标准、需要提交的材料目录和申请表示范文本等在办公场所公示，推行一次办结、限时办结等制度，并通过合理设置登记办理站点和推行带牌销售等方式，为办理电动车登记提供便利高效的服务", .duty⟩
theorem rule_687c4032369b_13 (e : Evidence) :
    review check_687c4032369b_13 e = outcome check_687c4032369b_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_687c4032369b_13.context = .yes ∧ e.party check_687c4032369b_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_687c4032369b_13.action = .yes ∧ qualification check_687c4032369b_13 e = .yes :=
  review_iff check_687c4032369b_13 e
example : tests check_687c4032369b_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第十八条（节选）　省人民政府和边境所在地设区的市级、县级人民政府及有关主管部门应当加强边境防火通道、防火隔离带、瞭望台建设，健全瞭望监测和巡护预警机制，采取措施预防火灾从陆地国界传入或者在边境蔓延。
明示主体的整句履行义务
-/
def check_745591c921d2_18 : Rule :=
  ⟨"省人民政府和边境所在地设区的市级、县级人民政府及有关主管部门", "省人民政府和边境所在地设区的市级、县级人民政府及有关主管部门", "", "加强边境防火通道、防火隔离带、瞭望台建设，健全瞭望监测和巡护预警机制，采取措施预防火灾从陆地国界传入或者在边境蔓延", .duty⟩
theorem rule_745591c921d2_18 (e : Evidence) :
    review check_745591c921d2_18 e = outcome check_745591c921d2_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_745591c921d2_18.context = .yes ∧ e.party check_745591c921d2_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_745591c921d2_18.action = .yes ∧ qualification check_745591c921d2_18 e = .yes :=
  review_iff check_745591c921d2_18 e
example : tests check_745591c921d2_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第二十九条（节选）　公安机关交通管理部门、交通运输部门和安全生产监督管理部门应当通过共享信息，实行动态监管。
明示主体的整句履行义务
-/
def check_d3f68cd1e21b_29 : Rule :=
  ⟨"公安机关交通管理部门、交通运输部门和安全生产监督管理部门", "公安机关交通管理部门、交通运输部门和安全生产监督管理部门", "", "通过共享信息，实行动态监管", .duty⟩
theorem rule_d3f68cd1e21b_29 (e : Evidence) :
    review check_d3f68cd1e21b_29 e = outcome check_d3f68cd1e21b_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3f68cd1e21b_29.context = .yes ∧ e.party check_d3f68cd1e21b_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3f68cd1e21b_29.action = .yes ∧ qualification check_d3f68cd1e21b_29 e = .yes :=
  review_iff check_d3f68cd1e21b_29 e
example : tests check_d3f68cd1e21b_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文节选
第十三条（节选）　县级以上地震工作管理部门应当会同公安、国土、规划等有关部门，按照国务院有关规定划定地震监测环境的保护范围，设置地震监测设施保护标志，标明保护要求，并向社会公示。
明示主体的整句履行义务
-/
def check_8120980145dc_13 : Rule :=
  ⟨"县级以上地震工作管理部门", "县级以上地震工作管理部门", "", "会同公安、国土、规划等有关部门，按照国务院有关规定划定地震监测环境的保护范围，设置地震监测设施保护标志，标明保护要求，并向社会公示", .duty⟩
theorem rule_8120980145dc_13 (e : Evidence) :
    review check_8120980145dc_13 e = outcome check_8120980145dc_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_8120980145dc_13.context = .yes ∧ e.party check_8120980145dc_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8120980145dc_13.action = .yes ∧ qualification check_8120980145dc_13 e = .yes :=
  review_iff check_8120980145dc_13 e
example : tests check_8120980145dc_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
