import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《徐州市人大常委会关于办理市人大代表建议、批评和意见的办法》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed7e766f3655
原文节选
第二十二条（节选）　县级人民代表大会常务委员会办理本级人大代表建议、批评和意见可以参照本办法执行。
可选行为记录
-/
def check_521b9a902060_22 : Rule :=
  ⟨"县级人民代表大会常务委员会办理本级人大代表建议、批评和意见", "参照本办法执行", .ordinary⟩
theorem rule_521b9a902060_22 (e : Evidence) :
    (review check_521b9a902060_22 e = success check_521b9a902060_22.mode ↔
      e.scope check_521b9a902060_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_521b9a902060_22 e = .yes ∧ e.actionRecord check_521b9a902060_22.action = .yes) ∧
    (review check_521b9a902060_22 e = .unused ↔
      e.scope check_521b9a902060_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_521b9a902060_22 e, unused_iff check_521b9a902060_22 e⟩
example : tests check_521b9a902060_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《徐州市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3a5ef22b1
原文节选
第四条（节选）　主任会议根据需要可以对年度执法检查计划作个别调整。
可选行为记录
-/
def check_a9f430f5395c_4 : Rule :=
  ⟨"主任会议根据需要", "对年度执法检查计划作个别调整", .ordinary⟩
theorem rule_a9f430f5395c_4 (e : Evidence) :
    (review check_a9f430f5395c_4 e = success check_a9f430f5395c_4.mode ↔
      e.scope check_a9f430f5395c_4.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a9f430f5395c_4 e = .yes ∧ e.actionRecord check_a9f430f5395c_4.action = .yes) ∧
    (review check_a9f430f5395c_4 e = .unused ↔
      e.scope check_a9f430f5395c_4.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a9f430f5395c_4 e, unused_iff check_a9f430f5395c_4 e⟩
example : tests check_a9f430f5395c_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第四十一条（节选）　列入常务委员会会议议程的地方性法规修正案、有关地方性法规问题的决定案、废止地方性法规案以及调整事项单一的地方性法规案，意见比较一致的，或者遇有紧急情形的，可以经一次常务委员会会议审议即交付表决。
可选行为记录
-/
def check_c2deb917b3d7_41 : Rule :=
  ⟨"列入常务委员会会议议程的地方性法规修正案、有关地方性法规问题的决定案、废止地方性法规案以及调整事项单一的地方性法规案，意见比较一致的，或者遇有紧急情形的，", "经一次常务委员会会议审议即交付表决", .ordinary⟩
theorem rule_c2deb917b3d7_41 (e : Evidence) :
    (review check_c2deb917b3d7_41 e = success check_c2deb917b3d7_41.mode ↔
      e.scope check_c2deb917b3d7_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c2deb917b3d7_41 e = .yes ∧ e.actionRecord check_c2deb917b3d7_41.action = .yes) ∧
    (review check_c2deb917b3d7_41 e = .unused ↔
      e.scope check_c2deb917b3d7_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c2deb917b3d7_41 e, unused_iff check_c2deb917b3d7_41 e⟩
example : tests check_c2deb917b3d7_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第五十一条（节选）　地方性法规案经常务委员会两次会议审议后，地方性法规修正案、有关地方性法规问题的决定案、废止地方性法规案经常务委员会一次会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经联组会议或者全体会议同意，可以暂不付表决，交法制委员会和有关专门委员会或者常务委员会工作机构进一步审议或者审查。
暂缓表决记录
-/
def check_c2deb917b3d7_51 : Rule :=
  ⟨"地方性法规案经常务委员会两次会议审议后，地方性法规修正案、有关地方性法规问题的决定案、废止地方性法规案经常务委员会一次会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经联组会议或者全体会议同意，", "暂不付表决，交法制委员会和有关专门委员会或者常务委员会工作机构进一步审议或者审查", .deferVote⟩
theorem rule_c2deb917b3d7_51 (e : Evidence) :
    (review check_c2deb917b3d7_51 e = success check_c2deb917b3d7_51.mode ↔
      e.scope check_c2deb917b3d7_51.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c2deb917b3d7_51 e = .yes ∧ e.actionRecord check_c2deb917b3d7_51.action = .yes) ∧
    (review check_c2deb917b3d7_51 e = .unused ↔
      e.scope check_c2deb917b3d7_51.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c2deb917b3d7_51 e, unused_iff check_c2deb917b3d7_51 e⟩
example : tests check_c2deb917b3d7_51 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第五十四条（节选）　地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选行为记录
-/
def check_c2deb917b3d7_54 : Rule :=
  ⟨"地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", "决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决", .ordinary⟩
theorem rule_c2deb917b3d7_54 (e : Evidence) :
    (review check_c2deb917b3d7_54 e = success check_c2deb917b3d7_54.mode ↔
      e.scope check_c2deb917b3d7_54.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c2deb917b3d7_54 e = .yes ∧ e.actionRecord check_c2deb917b3d7_54.action = .yes) ∧
    (review check_c2deb917b3d7_54 e = .unused ↔
      e.scope check_c2deb917b3d7_54.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c2deb917b3d7_54 e, unused_iff check_c2deb917b3d7_54 e⟩
example : tests check_c2deb917b3d7_54 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第四十三条（节选）　地下空间建设用地使用权以宗地为单位，可以分层设立、分层登记，并按照水平投影坐标、竖向高程确定权属范围。
可选行为记录
-/
def check_54790fd5b64a_43 : Rule :=
  ⟨"地下空间建设用地使用权以宗地为单位，", "分层设立、分层登记，并按照水平投影坐标、竖向高程确定权属范围", .ordinary⟩
theorem rule_54790fd5b64a_43 (e : Evidence) :
    (review check_54790fd5b64a_43 e = success check_54790fd5b64a_43.mode ↔
      e.scope check_54790fd5b64a_43.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_54790fd5b64a_43 e = .yes ∧ e.actionRecord check_54790fd5b64a_43.action = .yes) ∧
    (review check_54790fd5b64a_43 e = .unused ↔
      e.scope check_54790fd5b64a_43.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_54790fd5b64a_43 e, unused_iff check_54790fd5b64a_43 e⟩
example : tests check_54790fd5b64a_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《徐州市市区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc61d6d954c9
原文节选
第八条（节选）　农贸市场经营管理者、场内经营者等可以成立或者自主加入农贸市场行业组织，开展行业自律，促进行业规范有序发展。
可选行为记录
-/
def check_43566d1db24d_8 : Rule :=
  ⟨"农贸市场经营管理者、场内经营者等", "成立或者自主加入农贸市场行业组织，开展行业自律，促进行业规范有序发展", .ordinary⟩
theorem rule_43566d1db24d_8 (e : Evidence) :
    (review check_43566d1db24d_8 e = success check_43566d1db24d_8.mode ↔
      e.scope check_43566d1db24d_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_43566d1db24d_8 e = .yes ∧ e.actionRecord check_43566d1db24d_8.action = .yes) ∧
    (review check_43566d1db24d_8 e = .unused ↔
      e.scope check_43566d1db24d_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_43566d1db24d_8 e, unused_iff check_43566d1db24d_8 e⟩
example : tests check_43566d1db24d_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第六条（节选）　个人、组织依法享有数据资源持有、数据加工使用、数据产品经营等权益，可以依法获取相关收益。
可选行为记录
-/
def check_bbd1aecc70a7_6 : Rule :=
  ⟨"个人、组织依法享有数据资源持有、数据加工使用、数据产品经营等权益，", "依法获取相关收益", .ordinary⟩
theorem rule_bbd1aecc70a7_6 (e : Evidence) :
    (review check_bbd1aecc70a7_6 e = success check_bbd1aecc70a7_6.mode ↔
      e.scope check_bbd1aecc70a7_6.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_bbd1aecc70a7_6 e = .yes ∧ e.actionRecord check_bbd1aecc70a7_6.action = .yes) ∧
    (review check_bbd1aecc70a7_6 e = .unused ↔
      e.scope check_bbd1aecc70a7_6.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_bbd1aecc70a7_6 e, unused_iff check_bbd1aecc70a7_6 e⟩
example : tests check_bbd1aecc70a7_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第十七条（节选）　机关、企业事业单位和社会团体实行绿色办公，减少使用或者不使用一次性办公用品，优先采购可以循环利用、资源化利用的办公用品。
可选行为记录
-/
def check_ccf36245318f_17 : Rule :=
  ⟨"机关、企业事业单位和社会团体实行绿色办公，减少使用或者不使用一次性办公用品，优先采购", "循环利用、资源化利用的办公用品", .ordinary⟩
theorem rule_ccf36245318f_17 (e : Evidence) :
    (review check_ccf36245318f_17 e = success check_ccf36245318f_17.mode ↔
      e.scope check_ccf36245318f_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ccf36245318f_17 e = .yes ∧ e.actionRecord check_ccf36245318f_17.action = .yes) ∧
    (review check_ccf36245318f_17 e = .unused ↔
      e.scope check_ccf36245318f_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ccf36245318f_17 e, unused_iff check_ccf36245318f_17 e⟩
example : tests check_ccf36245318f_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第二十三条（节选）　物业服务合同中可以就生活垃圾分类投放服务内容进行约定。
可选行为记录
-/
def check_ccf36245318f_23 : Rule :=
  ⟨"物业服务合同中", "就生活垃圾分类投放服务内容进行约定", .ordinary⟩
theorem rule_ccf36245318f_23 (e : Evidence) :
    (review check_ccf36245318f_23 e = success check_ccf36245318f_23.mode ↔
      e.scope check_ccf36245318f_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ccf36245318f_23 e = .yes ∧ e.actionRecord check_ccf36245318f_23.action = .yes) ∧
    (review check_ccf36245318f_23 e = .unused ↔
      e.scope check_ccf36245318f_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ccf36245318f_23 e, unused_iff check_ccf36245318f_23 e⟩
example : tests check_ccf36245318f_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第二十四条（节选）　行政机关根据需要设立行政调解委员会，制作并公布行政调解受理事项清单，依法对有关的民事纠纷和行政争议履行调解职能，也可以委托、邀请或者联合其他调解组织调解。
可选委托记录
-/
def check_a94ebaa7eec6_24 : Rule :=
  ⟨"行政机关根据需要设立行政调解委员会，制作并公布行政调解受理事项清单，依法对有关的民事纠纷和行政争议履行调解职能，也", "委托、邀请或者联合其他调解组织调解", .delegate⟩
theorem rule_a94ebaa7eec6_24 (e : Evidence) :
    (review check_a94ebaa7eec6_24 e = success check_a94ebaa7eec6_24.mode ↔
      e.scope check_a94ebaa7eec6_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a94ebaa7eec6_24 e = .yes ∧ e.actionRecord check_a94ebaa7eec6_24.action = .yes) ∧
    (review check_a94ebaa7eec6_24 e = .unused ↔
      e.scope check_a94ebaa7eec6_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a94ebaa7eec6_24 e, unused_iff check_a94ebaa7eec6_24 e⟩
example : tests check_a94ebaa7eec6_24 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

end LocalLaw.Supplement
