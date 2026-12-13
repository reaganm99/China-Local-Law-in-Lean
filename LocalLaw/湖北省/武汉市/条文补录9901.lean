import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第二十条（节选）　借款人可以提前偿还部分或者全部住房公积金贷款本息。
可选行为记录
-/
def check_e181b4e11718_20 : Rule :=
  ⟨"借款人", "提前偿还部分或者全部住房公积金贷款本息", .ordinary⟩
theorem rule_e181b4e11718_20 (e : Evidence) :
    (review check_e181b4e11718_20 e = success check_e181b4e11718_20.mode ↔
      e.scope check_e181b4e11718_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e181b4e11718_20 e = .yes ∧ e.actionRecord check_e181b4e11718_20.action = .yes) ∧
    (review check_e181b4e11718_20 e = .unused ↔
      e.scope check_e181b4e11718_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e181b4e11718_20 e, unused_iff check_e181b4e11718_20 e⟩
example : tests check_e181b4e11718_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第二十一条（节选）　公积金管理中心可以根据经济社会的发展和职工住房需求，对住房公积金贷款的最高额度、贷款比例适时提出调整方案，报公积金管委会批准，并向社会公布。
可选行为记录
-/
def check_e181b4e11718_21 : Rule :=
  ⟨"公积金管理中心", "根据经济社会的发展和职工住房需求，对住房公积金贷款的最高额度、贷款比例适时提出调整方案，报公积金管委会批准，并向社会公布", .ordinary⟩
theorem rule_e181b4e11718_21 (e : Evidence) :
    (review check_e181b4e11718_21 e = success check_e181b4e11718_21.mode ↔
      e.scope check_e181b4e11718_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e181b4e11718_21 e = .yes ∧ e.actionRecord check_e181b4e11718_21.action = .yes) ∧
    (review check_e181b4e11718_21 e = .unused ↔
      e.scope check_e181b4e11718_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e181b4e11718_21 e, unused_iff check_e181b4e11718_21 e⟩
example : tests check_e181b4e11718_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文节选
第十三条（节选）　列入大会议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，大会全体会议决定，可以授权市人民代表大会常务委员会审议决定，并报市人民代表大会下一次会议备案或者提请市人民代表大会下一次会议审议。
可选行为记录
-/
def check_17f5b6d06518_13 : Rule :=
  ⟨"列入大会议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，大会全体会议决定，", "授权市人民代表大会常务委员会审议决定，并报市人民代表大会下一次会议备案或者提请市人民代表大会下一次会议审议", .ordinary⟩
theorem rule_17f5b6d06518_13 (e : Evidence) :
    (review check_17f5b6d06518_13 e = success check_17f5b6d06518_13.mode ↔
      e.scope check_17f5b6d06518_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_17f5b6d06518_13 e = .yes ∧ e.actionRecord check_17f5b6d06518_13.action = .yes) ∧
    (review check_17f5b6d06518_13 e = .unused ↔
      e.scope check_17f5b6d06518_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_17f5b6d06518_13 e, unused_iff check_17f5b6d06518_13 e⟩
example : tests check_17f5b6d06518_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第四十条（节选）　地方性法规案经常务委员会三次会议审议后，仍有重大问题需要进一步研究的，由主任会议提出并经常务委员会全体会议同意，可以暂不付表决，交法制委员会和有关的专门委员会进一步审议。
暂缓表决记录
-/
def check_e5f148387d01_40 : Rule :=
  ⟨"地方性法规案经常务委员会三次会议审议后，仍有重大问题需要进一步研究的，由主任会议提出并经常务委员会全体会议同意，", "暂不付表决，交法制委员会和有关的专门委员会进一步审议", .deferVote⟩
theorem rule_e5f148387d01_40 (e : Evidence) :
    (review check_e5f148387d01_40 e = success check_e5f148387d01_40.mode ↔
      e.scope check_e5f148387d01_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e5f148387d01_40 e = .yes ∧ e.actionRecord check_e5f148387d01_40.action = .yes) ∧
    (review check_e5f148387d01_40 e = .unused ↔
      e.scope check_e5f148387d01_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e5f148387d01_40 e, unused_iff check_e5f148387d01_40 e⟩
example : tests check_e5f148387d01_40 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《武汉市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
原文节选
第十五条（节选）　设立人民调解委员会的单位和组织根据需要，可以聘请符合本条例规定的人民调解员条件的人员担任调解员。
可选行为记录
-/
def check_48547aa4c076_15 : Rule :=
  ⟨"设立人民调解委员会的单位和组织根据需要，", "聘请符合本条例规定的人民调解员条件的人员担任调解员", .ordinary⟩
theorem rule_48547aa4c076_15 (e : Evidence) :
    (review check_48547aa4c076_15 e = success check_48547aa4c076_15.mode ↔
      e.scope check_48547aa4c076_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_48547aa4c076_15 e = .yes ∧ e.actionRecord check_48547aa4c076_15.action = .yes) ∧
    (review check_48547aa4c076_15 e = .unused ↔
      e.scope check_48547aa4c076_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_48547aa4c076_15 e, unused_iff check_48547aa4c076_15 e⟩
example : tests check_48547aa4c076_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文节选
第三十条（节选）　任何单位和个人发现流浪犬，可以将其送交犬只收容、留检场所或者报告所在地街道办事处、乡镇人民政府进行处置。
可选行为记录
-/
def check_c6901a439bd2_30 : Rule :=
  ⟨"任何单位和个人发现流浪犬，", "将其送交犬只收容、留检场所或者报告所在地街道办事处、乡镇人民政府进行处置", .ordinary⟩
theorem rule_c6901a439bd2_30 (e : Evidence) :
    (review check_c6901a439bd2_30 e = success check_c6901a439bd2_30.mode ↔
      e.scope check_c6901a439bd2_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c6901a439bd2_30 e = .yes ∧ e.actionRecord check_c6901a439bd2_30.action = .yes) ∧
    (review check_c6901a439bd2_30 e = .unused ↔
      e.scope check_c6901a439bd2_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c6901a439bd2_30 e, unused_iff check_c6901a439bd2_30 e⟩
example : tests check_c6901a439bd2_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第十条（节选）　辖区面积较小或者户数较少的街道、乡镇，经所在区民政主管部门同意，可以与邻近街道、乡镇统筹配置养老服务综合体。
可选行为记录
-/
def check_44df46b30abd_10 : Rule :=
  ⟨"辖区面积较小或者户数较少的街道、乡镇，经所在区民政主管部门同意，", "与邻近街道、乡镇统筹配置养老服务综合体", .ordinary⟩
theorem rule_44df46b30abd_10 (e : Evidence) :
    (review check_44df46b30abd_10 e = success check_44df46b30abd_10.mode ↔
      e.scope check_44df46b30abd_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_44df46b30abd_10 e = .yes ∧ e.actionRecord check_44df46b30abd_10.action = .yes) ∧
    (review check_44df46b30abd_10 e = .unused ↔
      e.scope check_44df46b30abd_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_44df46b30abd_10 e, unused_iff check_44df46b30abd_10 e⟩
example : tests check_44df46b30abd_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文节选
第十八条（节选）　宗教活动场所内可以经销宗教用品、宗教艺术品和经批准的宗教出版物。
可选行为记录
-/
def check_95f689ff31a6_18 : Rule :=
  ⟨"宗教活动场所内", "经销宗教用品、宗教艺术品和经批准的宗教出版物", .ordinary⟩
theorem rule_95f689ff31a6_18 (e : Evidence) :
    (review check_95f689ff31a6_18 e = success check_95f689ff31a6_18.mode ↔
      e.scope check_95f689ff31a6_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_95f689ff31a6_18 e = .yes ∧ e.actionRecord check_95f689ff31a6_18.action = .yes) ∧
    (review check_95f689ff31a6_18 e = .unused ↔
      e.scope check_95f689ff31a6_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_95f689ff31a6_18 e, unused_iff check_95f689ff31a6_18 e⟩
example : tests check_95f689ff31a6_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《武汉市实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f23594f84
原文节选
第四条（节选）　中小企业注册资本可以分期注入，具体办法由市人民政府制定。
可选行为记录
-/
def check_c73a0e131120_4 : Rule :=
  ⟨"中小企业注册资本", "分期注入，具体办法由市人民政府制定", .ordinary⟩
theorem rule_c73a0e131120_4 (e : Evidence) :
    (review check_c73a0e131120_4 e = success check_c73a0e131120_4.mode ↔
      e.scope check_c73a0e131120_4.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c73a0e131120_4 e = .yes ∧ e.actionRecord check_c73a0e131120_4.action = .yes) ∧
    (review check_c73a0e131120_4 e = .unused ↔
      e.scope check_c73a0e131120_4.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c73a0e131120_4 e, unused_iff check_c73a0e131120_4 e⟩
example : tests check_c73a0e131120_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《武汉市实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f23594f84
原文节选
第十四条（节选）　中小企业运用税后利润进行高新技术开发和项目投资，引进、消化和吸收先进技术成果，符合产业政策导向或者促进高新技术成果转化要求的，可以依法享受税收优惠。
可选行为记录
-/
def check_c73a0e131120_14 : Rule :=
  ⟨"中小企业运用税后利润进行高新技术开发和项目投资，引进、消化和吸收先进技术成果，符合产业政策导向或者促进高新技术成果转化要求的，", "依法享受税收优惠", .ordinary⟩
theorem rule_c73a0e131120_14 (e : Evidence) :
    (review check_c73a0e131120_14 e = success check_c73a0e131120_14.mode ↔
      e.scope check_c73a0e131120_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c73a0e131120_14 e = .yes ∧ e.actionRecord check_c73a0e131120_14.action = .yes) ∧
    (review check_c73a0e131120_14 e = .unused ↔
      e.scope check_c73a0e131120_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c73a0e131120_14 e, unused_iff check_c73a0e131120_14 e⟩
example : tests check_c73a0e131120_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文节选
第二十六条（节选）　工会经审会对于该审计项目的审计结论可以作为国家审计机关的参考依据。
可选行为记录
-/
def check_c6bac84f89d1_26 : Rule :=
  ⟨"工会经审会对于该审计项目的审计结论", "作为国家审计机关的参考依据", .ordinary⟩
theorem rule_c6bac84f89d1_26 (e : Evidence) :
    (review check_c6bac84f89d1_26 e = success check_c6bac84f89d1_26.mode ↔
      e.scope check_c6bac84f89d1_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c6bac84f89d1_26 e = .yes ∧ e.actionRecord check_c6bac84f89d1_26.action = .yes) ∧
    (review check_c6bac84f89d1_26 e = .unused ↔
      e.scope check_c6bac84f89d1_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c6bac84f89d1_26 e, unused_iff check_c6bac84f89d1_26 e⟩
example : tests check_c6bac84f89d1_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文节选
第十六条（节选）　居民委员会、村民委员会可以根据辖区居民托育服务需求和资源配置情况，设置社区托育点，或者提供社区公共服务设施用于托育服务。
可选行为记录
-/
def check_a361da0f0272_16 : Rule :=
  ⟨"居民委员会、村民委员会", "根据辖区居民托育服务需求和资源配置情况，设置社区托育点，或者提供社区公共服务设施用于托育服务", .ordinary⟩
theorem rule_a361da0f0272_16 (e : Evidence) :
    (review check_a361da0f0272_16 e = success check_a361da0f0272_16.mode ↔
      e.scope check_a361da0f0272_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a361da0f0272_16 e = .yes ∧ e.actionRecord check_a361da0f0272_16.action = .yes) ∧
    (review check_a361da0f0272_16 e = .unused ↔
      e.scope check_a361da0f0272_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a361da0f0272_16 e, unused_iff check_a361da0f0272_16 e⟩
example : tests check_a361da0f0272_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文节选
第二十二条（节选）　支持机关、企业事业单位、社会组织、产业园区、商务楼宇等通过单独或者联合兴办托育点等方式，为职工提供福利性托育服务，有条件的可以向社会开放。
可选行为记录
-/
def check_a361da0f0272_22 : Rule :=
  ⟨"支持机关、企业事业单位、社会组织、产业园区、商务楼宇等通过单独或者联合兴办托育点等方式，为职工提供福利性托育服务，有条件的", "向社会开放", .ordinary⟩
theorem rule_a361da0f0272_22 (e : Evidence) :
    (review check_a361da0f0272_22 e = success check_a361da0f0272_22.mode ↔
      e.scope check_a361da0f0272_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a361da0f0272_22 e = .yes ∧ e.actionRecord check_a361da0f0272_22.action = .yes) ∧
    (review check_a361da0f0272_22 e = .unused ↔
      e.scope check_a361da0f0272_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a361da0f0272_22 e, unused_iff check_a361da0f0272_22 e⟩
example : tests check_a361da0f0272_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第四条（节选）　森林、林木、林地使用权可以依法流转。
可选行为记录
-/
def check_5119c85ef7da_4 : Rule :=
  ⟨"森林、林木、林地使用权", "依法流转", .ordinary⟩
theorem rule_5119c85ef7da_4 (e : Evidence) :
    (review check_5119c85ef7da_4 e = success check_5119c85ef7da_4.mode ↔
      e.scope check_5119c85ef7da_4.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5119c85ef7da_4 e = .yes ∧ e.actionRecord check_5119c85ef7da_4.action = .yes) ∧
    (review check_5119c85ef7da_4 e = .unused ↔
      e.scope check_5119c85ef7da_4.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5119c85ef7da_4 e, unused_iff check_5119c85ef7da_4 e⟩
example : tests check_5119c85ef7da_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
