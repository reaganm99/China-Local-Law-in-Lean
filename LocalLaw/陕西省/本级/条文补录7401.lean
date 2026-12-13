import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第二十九条（节选）　自贸试验区开展本外币合一银行结算账户体系试点，按照规定开展本外币账户金融服务，
明列依据与办理记录核对
-/
def check_614625c854e5_29 : Rule :=
  ⟨"自贸试验区开展本外币合一银行结算账户体系试点，", .record, .rule, "按照规定", "开展本外币账户金融服务"⟩
theorem rule_614625c854e5_29 (e : Evidence) :
    review check_614625c854e5_29 e = .matched ↔ confirmed check_614625c854e5_29 e :=
  matched_iff check_614625c854e5_29 e
example : tests check_614625c854e5_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第二十八条（节选）　在乡、村庄规划区内进行建设，应当按照《陕西省建设工程质量和安全生产管理条例》和有关技术规范的要求执行，
明列依据与办理记录核对
-/
def check_8cf4d2f42fa4_28 : Rule :=
  ⟨"在乡、村庄规划区内进行建设，", .duty, .requirement, "按照《陕西省建设工程质量和安全生产管理条例》和有关技术规范的要求", "执行"⟩
theorem rule_8cf4d2f42fa4_28 (e : Evidence) :
    review check_8cf4d2f42fa4_28 e = .matched ↔ confirmed check_8cf4d2f42fa4_28 e :=
  matched_iff check_8cf4d2f42fa4_28 e
example : tests check_8cf4d2f42fa4_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文节选
第十八条（节选）　工会组织、共青团、妇女联合会、残疾人联合会等群团组织依照章程和法律规定组织开展公益性就业服务，
明列依据与办理记录核对
-/
def check_0d5e7ec4a0ea_18 : Rule :=
  ⟨"工会组织、共青团、妇女联合会、残疾人联合会等群团组织", .record, .rule, "依照章程和法律规定", "组织开展公益性就业服务"⟩
theorem rule_0d5e7ec4a0ea_18 (e : Evidence) :
    review check_0d5e7ec4a0ea_18 e = .matched ↔ confirmed check_0d5e7ec4a0ea_18 e :=
  matched_iff check_0d5e7ec4a0ea_18 e
example : tests check_0d5e7ec4a0ea_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文节选
第二十二条（节选）　申请办理职业中介许可、开展人力资源服务业务备案需要提交的相关材料，按照国家和省人力资源社会保障行政部门有关规定执行。
明列依据与办理记录核对
-/
def check_0d5e7ec4a0ea_22 : Rule :=
  ⟨"申请办理职业中介许可、开展人力资源服务业务备案需要提交的相关材料，", .record, .rule, "按照国家和省人力资源社会保障行政部门有关规定", "执行"⟩
theorem rule_0d5e7ec4a0ea_22 (e : Evidence) :
    review check_0d5e7ec4a0ea_22 e = .matched ↔ confirmed check_0d5e7ec4a0ea_22 e :=
  matched_iff check_0d5e7ec4a0ea_22 e
example : tests check_0d5e7ec4a0ea_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文节选
第四十三条（节选）　在人力资源服务机构中，根据中国共产党章程及有关规定，建立党的组织并开展活动，
明列依据与办理记录核对
-/
def check_0d5e7ec4a0ea_43 : Rule :=
  ⟨"在人力资源服务机构中，", .record, .rule, "根据中国共产党章程及有关规定", "建立党的组织并开展活动"⟩
theorem rule_0d5e7ec4a0ea_43 (e : Evidence) :
    review check_0d5e7ec4a0ea_43 e = .matched ↔ confirmed check_0d5e7ec4a0ea_43 e :=
  matched_iff check_0d5e7ec4a0ea_43 e
example : tests check_0d5e7ec4a0ea_43 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a4574e13f00
原文节选
第二十八条（节选）　常务委员会任命或者决定任命的国家机关工作人员，依照《陕西省实行宪法宣誓制度组织办法》的有关规定公开进行宪法宣誓。
明列依据与办理记录核对
-/
def check_c57462ae784f_28 : Rule :=
  ⟨"常务委员会任命或者决定任命的国家机关工作人员，", .record, .rule, "依照《陕西省实行宪法宣誓制度组织办法》的有关规定", "公开进行宪法宣誓"⟩
theorem rule_c57462ae784f_28 (e : Evidence) :
    review check_c57462ae784f_28 e = .matched ↔ confirmed check_c57462ae784f_28 e :=
  matched_iff check_c57462ae784f_28 e
example : tests check_c57462ae784f_28 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第二十六条（节选）　有关机关向常务委员会提出的任免案，根据有关规定，拟任命人员在全体会议上作拟任职发言或者提交书面发言材料。
明列依据与办理记录核对
-/
def check_52d9ef2a5f71_26 : Rule :=
  ⟨"有关机关向常务委员会提出的任免案，", .record, .rule, "根据有关规定", "拟任命人员在全体会议上作拟任职发言或者提交书面发言材料"⟩
theorem rule_52d9ef2a5f71_26 (e : Evidence) :
    review check_52d9ef2a5f71_26 e = .matched ↔ confirmed check_52d9ef2a5f71_26 e :=
  matched_iff check_52d9ef2a5f71_26 e
example : tests check_52d9ef2a5f71_26 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第四十二条（节选）　〔援引条款〕企业民主管理活动中平等协商和集体合同事项，依照《陕西省企业集体合同条例》的规定执行。
明列依据与办理记录核对
-/
def check_e69b71c6de7d_42 : Rule :=
  ⟨"〔援引条款〕企业民主管理活动中平等协商和集体合同事项，", .record, .rule, "依照《陕西省企业集体合同条例》的规定", "执行"⟩
theorem rule_e69b71c6de7d_42 (e : Evidence) :
    review check_e69b71c6de7d_42 e = .matched ↔ confirmed check_e69b71c6de7d_42 e :=
  matched_iff check_e69b71c6de7d_42 e
example : tests check_e69b71c6de7d_42 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第十条（节选）　县级以上人民政府及其有关部门对在全民健身工作中做出突出贡献的组织和个人，按照有关规定给予表彰、奖励。
明列依据与办理记录核对
-/
def check_754ec10b081f_10 : Rule :=
  ⟨"县级以上人民政府及其有关部门对在全民健身工作中做出突出贡献的组织和个人，", .record, .rule, "按照有关规定", "给予表彰、奖励"⟩
theorem rule_754ec10b081f_10 (e : Evidence) :
    review check_754ec10b081f_10 e = .matched ↔ confirmed check_754ec10b081f_10 e :=
  matched_iff check_754ec10b081f_10 e
example : tests check_754ec10b081f_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第四十六条（节选）　县级以上残联、体育主管部门应当结合实际，在各类体育赛事中增加适合残疾人参与的项目或设立残健融合组别，
实际情况和需要核对
-/
def check_754ec10b081f_46 : Rule :=
  ⟨"县级以上残联、体育主管部门", .duty, .circumstance, "结合实际", "在各类体育赛事中增加适合残疾人参与的项目或设立残健融合组别"⟩
theorem rule_754ec10b081f_46 (e : Evidence) :
    review check_754ec10b081f_46 e = .matched ↔ confirmed check_754ec10b081f_46 e :=
  matched_iff check_754ec10b081f_46 e
example : tests check_754ec10b081f_46 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文节选
第七条（节选）　各级工会组织依照《中华人民共和国劳动法》和《中华人民共和国工会法》的规定，对用人单位遵守劳动保障法律、法规的情况实施监督。
明列依据与办理记录核对
-/
def check_f5b1dab6d0c9_7 : Rule :=
  ⟨"各级工会组织", .record, .rule, "依照《中华人民共和国劳动法》和《中华人民共和国工会法》的规定", "对用人单位遵守劳动保障法律、法规的情况实施监督"⟩
theorem rule_f5b1dab6d0c9_7 (e : Evidence) :
    review check_f5b1dab6d0c9_7 e = .matched ↔ confirmed check_f5b1dab6d0c9_7 e :=
  matched_iff check_f5b1dab6d0c9_7 e
example : tests check_f5b1dab6d0c9_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f9feecae406b
原文节选
第十五条（节选）　人大街道工委的工作经费和基层联系点、代表联络站以及由本辖区选举产生的县级人大代表的活动经费等，按照有关规定纳入县级财政预算予以保障。
明列依据与办理记录核对
-/
def check_87fbb739f86f_15 : Rule :=
  ⟨"人大街道工委的工作经费和基层联系点、代表联络站以及由本辖区选举产生的县级人大代表的活动经费等，", .record, .rule, "按照有关规定", "纳入县级财政预算予以保障"⟩
theorem rule_87fbb739f86f_15 (e : Evidence) :
    review check_87fbb739f86f_15 e = .matched ↔ confirmed check_87fbb739f86f_15 e :=
  matched_iff check_87fbb739f86f_15 e
example : tests check_87fbb739f86f_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a773446fb1f37
原文节选
第二十八条（节选）　开展捐赠活动或者成立学术基金的，按照有关规定享受优惠政策。
明列依据与办理记录核对
-/
def check_e73d1826ba70_28 : Rule :=
  ⟨"开展捐赠活动或者成立学术基金的，", .record, .rule, "按照有关规定", "享受优惠政策"⟩
theorem rule_e73d1826ba70_28 (e : Evidence) :
    review check_e73d1826ba70_28 e = .matched ↔ confirmed check_e73d1826ba70_28 e :=
  matched_iff check_e73d1826ba70_28 e
example : tests check_e73d1826ba70_28 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第五十条（节选）　地下水协会等行业组织依据法律和章程规定，加强地下水行业自律管理，
明列依据与办理记录核对
-/
def check_5cbe3c1717c0_50 : Rule :=
  ⟨"地下水协会等行业组织", .record, .rule, "依据法律和章程规定", "加强地下水行业自律管理"⟩
theorem rule_5cbe3c1717c0_50 (e : Evidence) :
    review check_5cbe3c1717c0_50 e = .matched ↔ confirmed check_5cbe3c1717c0_50 e :=
  matched_iff check_5cbe3c1717c0_50 e
example : tests check_5cbe3c1717c0_50 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第二条（节选）　省和设区的市的人民政府规章的制定、修改、废止和解释，依照有关法律、法规以及本条例的相关规定执行。
明列依据与办理记录核对
-/
def check_83bf6fcfef56_2 : Rule :=
  ⟨"省和设区的市的人民政府规章的制定、修改、废止和解释，", .record, .rule, "依照有关法律、法规以及本条例的相关规定", "执行"⟩
theorem rule_83bf6fcfef56_2 (e : Evidence) :
    review check_83bf6fcfef56_2 e = .matched ↔ confirmed check_83bf6fcfef56_2 e :=
  matched_iff check_83bf6fcfef56_2 e
example : tests check_83bf6fcfef56_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文节选
第六十条（节选）　非法集资的防范以及处置依照国务院《防范和处置非法集资条例》的有关规定执行。
明列依据与办理记录核对
-/
def check_7c3dff007c0a_60 : Rule :=
  ⟨"非法集资的防范以及处置", .record, .rule, "依照国务院《防范和处置非法集资条例》的有关规定", "执行"⟩
theorem rule_7c3dff007c0a_60 (e : Evidence) :
    review check_7c3dff007c0a_60 e = .matched ↔ confirmed check_7c3dff007c0a_60 e :=
  matched_iff check_7c3dff007c0a_60 e
example : tests check_7c3dff007c0a_60 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第四十一条（节选）　县级以上人民政府或者其委托的乡（镇）人民政府、街道办事处应当按照避灾搬迁安置方案的要求，事先与需要搬迁的村（居）民签订搬迁安置协议，
明列依据与办理记录核对
-/
def check_370b732889c7_41 : Rule :=
  ⟨"县级以上人民政府或者其委托的乡（镇）人民政府、街道办事处", .duty, .requirement, "按照避灾搬迁安置方案的要求", "事先与需要搬迁的村（居）民签订搬迁安置协议"⟩
theorem rule_370b732889c7_41 (e : Evidence) :
    review check_370b732889c7_41 e = .matched ↔ confirmed check_370b732889c7_41 e :=
  matched_iff check_370b732889c7_41 e
example : tests check_370b732889c7_41 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第十七条（节选）　设区的市、县（市）城乡规划主管部门根据城市、县人民政府所在地的镇总体规划，组织编制地下空间开发利用专项规划，
明列依据与办理记录核对
-/
def check_ec7ce2025d74_17 : Rule :=
  ⟨"设区的市、县（市）城乡规划主管部门", .record, .plan, "根据城市、县人民政府所在地的镇总体规划", "组织编制地下空间开发利用专项规划"⟩
theorem rule_ec7ce2025d74_17 (e : Evidence) :
    review check_ec7ce2025d74_17 e = .matched ↔ confirmed check_ec7ce2025d74_17 e :=
  matched_iff check_ec7ce2025d74_17 e
example : tests check_ec7ce2025d74_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第三十七条（节选）　具体审批的程序和期限按照《中华人民共和国行政许可法》规定执行。
明列依据与办理记录核对
-/
def check_2e08932e9c88_37 : Rule :=
  ⟨"具体审批的程序和期限", .record, .rule, "按照《中华人民共和国行政许可法》规定", "执行"⟩
theorem rule_2e08932e9c88_37 (e : Evidence) :
    review check_2e08932e9c88_37 e = .matched ↔ confirmed check_2e08932e9c88_37 e :=
  matched_iff check_2e08932e9c88_37 e
example : tests check_2e08932e9c88_37 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第十五条（节选）　通过住房制度改革和享受国家优惠政策购买的房屋、单位补贴购买的房屋转让时，按国家和省人民政府有关规定执行。
明列依据与办理记录核对
-/
def check_08a127f5685d_15 : Rule :=
  ⟨"通过住房制度改革和享受国家优惠政策购买的房屋、单位补贴购买的房屋转让时，", .record, .rule, "按国家和省人民政府有关规定", "执行"⟩
theorem rule_08a127f5685d_15 (e : Evidence) :
    review check_08a127f5685d_15 e = .matched ↔ confirmed check_08a127f5685d_15 e :=
  matched_iff check_08a127f5685d_15 e
example : tests check_08a127f5685d_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第四十三条（节选）　房地产中介服务机构按规定收取中介服务费，
明列依据与办理记录核对
-/
def check_08a127f5685d_43 : Rule :=
  ⟨"房地产中介服务机构", .record, .rule, "按规定", "收取中介服务费"⟩
theorem rule_08a127f5685d_43 (e : Evidence) :
    review check_08a127f5685d_43 e = .matched ↔ confirmed check_08a127f5685d_43 e :=
  matched_iff check_08a127f5685d_43 e
example : tests check_08a127f5685d_43 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500e50dd0c04
原文节选
第十条（节选）　城市管理综合执法主管部门根据国家和本省有关规定，在城市管理领域实行城市管理综合执法，
明列依据与办理记录核对
-/
def check_472d861e4bd9_10 : Rule :=
  ⟨"城市管理综合执法主管部门", .record, .rule, "根据国家和本省有关规定", "在城市管理领域实行城市管理综合执法"⟩
theorem rule_472d861e4bd9_10 (e : Evidence) :
    review check_472d861e4bd9_10 e = .matched ↔ confirmed check_472d861e4bd9_10 e :=
  matched_iff check_472d861e4bd9_10 e
example : tests check_472d861e4bd9_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第二十六条（节选）　政务部门应当按照一数一源、一源多用的要求，在政务数据目录内收集数据，
明列依据与办理记录核对
-/
def check_81c10b79a073_26 : Rule :=
  ⟨"政务部门", .duty, .requirement, "按照一数一源、一源多用的要求", "在政务数据目录内收集数据"⟩
theorem rule_81c10b79a073_26 (e : Evidence) :
    review check_81c10b79a073_26 e = .matched ↔ confirmed check_81c10b79a073_26 e :=
  matched_iff check_81c10b79a073_26 e
example : tests check_81c10b79a073_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第十三条（节选）　宗教教职人员跨省担任宗教活动场所主要教职，按国家有关规定办理。
明列依据与办理记录核对
-/
def check_c35710361adb_13 : Rule :=
  ⟨"宗教教职人员跨省担任宗教活动场所主要教职，", .record, .rule, "按国家有关规定", "办理"⟩
theorem rule_c35710361adb_13 (e : Evidence) :
    review check_c35710361adb_13 e = .matched ↔ confirmed check_c35710361adb_13 e :=
  matched_iff check_c35710361adb_13 e
example : tests check_c35710361adb_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第三十条（节选）　按照有关规定，对初创期中小企业免收登记类、证照类、管理类行政事业性收费。
明列依据与办理记录核对
-/
def check_4bdb5d66fb2b_30 : Rule :=
  ⟨"", .record, .rule, "按照有关规定", "对初创期中小企业免收登记类、证照类、管理类行政事业性收费"⟩
theorem rule_4bdb5d66fb2b_30 (e : Evidence) :
    review check_4bdb5d66fb2b_30 e = .matched ↔ confirmed check_4bdb5d66fb2b_30 e :=
  matched_iff check_4bdb5d66fb2b_30 e
example : tests check_4bdb5d66fb2b_30 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第四十三条（节选）　县级以上人民政府根据需要，设立专项资金，
实际情况和需要核对
-/
def check_d267e6151080_43 : Rule :=
  ⟨"县级以上人民政府", .record, .need, "根据需要", "设立专项资金"⟩
theorem rule_d267e6151080_43 (e : Evidence) :
    review check_d267e6151080_43 e = .matched ↔ confirmed check_d267e6151080_43 e :=
  matched_iff check_d267e6151080_43 e
example : tests check_d267e6151080_43 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第四十九条（节选）　民办学校实施义务教育依照民办教育法律、法规的规定执行，
明列依据与办理记录核对
-/
def check_d267e6151080_49 : Rule :=
  ⟨"民办学校实施义务教育", .record, .rule, "依照民办教育法律、法规的规定", "执行"⟩
theorem rule_d267e6151080_49 (e : Evidence) :
    review check_d267e6151080_49 e = .matched ↔ confirmed check_d267e6151080_49 e :=
  matched_iff check_d267e6151080_49 e
example : tests check_d267e6151080_49 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a137db2
原文节选
第二十一条（节选）　国家规定实行审定（登记）或许可证管理的，按有关规定执行。
明列依据与办理记录核对
-/
def check_62363bf19671_21 : Rule :=
  ⟨"国家规定实行审定（登记）或许可证管理的，", .record, .rule, "按有关规定", "执行"⟩
theorem rule_62363bf19671_21 (e : Evidence) :
    review check_62363bf19671_21 e = .matched ↔ confirmed check_62363bf19671_21 e :=
  matched_iff check_62363bf19671_21 e
example : tests check_62363bf19671_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第四条（节选）　在农民专业合作社中，根据《中国共产党章程》和党内法规的规定，成立党组织，
明列依据与办理记录核对
-/
def check_b9076149f48b_4 : Rule :=
  ⟨"在农民专业合作社中，", .record, .rule, "根据《中国共产党章程》和党内法规的规定", "成立党组织"⟩
theorem rule_b9076149f48b_4 (e : Evidence) :
    review check_b9076149f48b_4 e = .matched ↔ confirmed check_b9076149f48b_4 e :=
  matched_iff check_b9076149f48b_4 e
example : tests check_b9076149f48b_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第三十九条（节选）　农业生产性配套辅助设施用地按农用地管理，具体依照国务院有关规定执行。
明列依据与办理记录核对
-/
def check_b9076149f48b_39 : Rule :=
  ⟨"农业生产性配套辅助设施用地按农用地管理，具体", .record, .rule, "依照国务院有关规定", "执行"⟩
theorem rule_b9076149f48b_39 (e : Evidence) :
    review check_b9076149f48b_39 e = .matched ↔ confirmed check_b9076149f48b_39 e :=
  matched_iff check_b9076149f48b_39 e
example : tests check_b9076149f48b_39 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第二十九条（节选）　专门委员会和常务委员会工作机构按照职责分工，对本办法第十二条规定途径反映的问题归纳研究，
明列依据与办理记录核对
-/
def check_221747cf4789_29 : Rule :=
  ⟨"专门委员会和常务委员会工作机构", .record, .division, "按照职责分工", "对本办法第十二条规定途径反映的问题归纳研究"⟩
theorem rule_221747cf4789_29 (e : Evidence) :
    review check_221747cf4789_29 e = .matched ↔ confirmed check_221747cf4789_29 e :=
  matched_iff check_221747cf4789_29 e
example : tests check_221747cf4789_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《陕西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283606d275ec
原文节选
第二十二条（节选）　教师在教育教学、人才培养、科学研究、教学改革、勤工俭学等方面成绩优异、贡献突出的，依照《教师法》第三十三条和国家与本省的有关规定，分别由所在学校和设区的市、县（市、区）人民政府及其有关部门予以表彰奖励。
明列依据与办理记录核对
-/
def check_e0bc554e1d1d_22 : Rule :=
  ⟨"教师在教育教学、人才培养、科学研究、教学改革、勤工俭学等方面成绩优异、贡献突出的，", .record, .rule, "依照《教师法》第三十三条和国家与本省的有关规定", "分别由所在学校和设区的市、县（市、区）人民政府及其有关部门予以表彰奖励"⟩
theorem rule_e0bc554e1d1d_22 (e : Evidence) :
    review check_e0bc554e1d1d_22 e = .matched ↔ confirmed check_e0bc554e1d1d_22 e :=
  matched_iff check_e0bc554e1d1d_22 e
example : tests check_e0bc554e1d1d_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c510b105e5
原文节选
第十条（节选）　统计登记按照国务院或省人民政府的规定执行。
明列依据与办理记录核对
-/
def check_6130e969ab9d_10 : Rule :=
  ⟨"统计登记", .record, .rule, "按照国务院或省人民政府的规定", "执行"⟩
theorem rule_6130e969ab9d_10 (e : Evidence) :
    review check_6130e969ab9d_10 e = .matched ↔ confirmed check_6130e969ab9d_10 e :=
  matched_iff check_6130e969ab9d_10 e
example : tests check_6130e969ab9d_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第五十条（节选）　县级以上人民政府及其有关部门根据当地经济社会发展情况和老年人的特殊需要，制定优待老年人的具体办法，
实际情况和需要核对
-/
def check_d8db80da7842_50 : Rule :=
  ⟨"县级以上人民政府及其有关部门", .record, .need, "根据当地经济社会发展情况和老年人的特殊需要", "制定优待老年人的具体办法"⟩
theorem rule_d8db80da7842_50 (e : Evidence) :
    review check_d8db80da7842_50 e = .matched ↔ confirmed check_d8db80da7842_50 e :=
  matched_iff check_d8db80da7842_50 e
example : tests check_d8db80da7842_50 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a130f85a25b4
原文节选
第十三条（节选）　行业主管部门、工会和中华职业教育社等群团组织、行业组织可以根据需要，参与制定职业教育专业目录和相关职业教育标准，
明列依据与可选行为核对
-/
def check_732fcf0854bd_13 : Rule :=
  ⟨"行业主管部门、工会和中华职业教育社等群团组织、行业组织", .option, .need, "根据需要", "参与制定职业教育专业目录和相关职业教育标准"⟩
theorem rule_732fcf0854bd_13 (e : Evidence) :
    review check_732fcf0854bd_13 e = .matched ↔ confirmed check_732fcf0854bd_13 e :=
  matched_iff check_732fcf0854bd_13 e
example : tests check_732fcf0854bd_13 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第十一条（节选）　城市公交车按有关规定执行。
明列依据与办理记录核对
-/
def check_d4eb0b0ee6bd_11 : Rule :=
  ⟨"城市公交车", .record, .rule, "按有关规定", "执行"⟩
theorem rule_d4eb0b0ee6bd_11 (e : Evidence) :
    review check_d4eb0b0ee6bd_11 e = .matched ↔ confirmed check_d4eb0b0ee6bd_11 e :=
  matched_iff check_d4eb0b0ee6bd_11 e
example : tests check_d4eb0b0ee6bd_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第十六条（节选）　驾驶机动车应当依照国家有关法律、法规规定取得机动车驾驶证。
明列依据与办理记录核对
-/
def check_d4eb0b0ee6bd_16 : Rule :=
  ⟨"驾驶机动车", .duty, .rule, "依照国家有关法律、法规规定", "取得机动车驾驶证"⟩
theorem rule_d4eb0b0ee6bd_16 (e : Evidence) :
    review check_d4eb0b0ee6bd_16 e = .matched ↔ confirmed check_d4eb0b0ee6bd_16 e :=
  matched_iff check_d4eb0b0ee6bd_16 e
example : tests check_d4eb0b0ee6bd_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee65346d0f34
原文节选
第三十五条（节选）　猎获物价值、野生动物及其制品价值的评估标准和方法，依照国务院野生动物保护主管部门规定执行。
明列依据与办理记录核对
-/
def check_0c9f6a7a60d7_35 : Rule :=
  ⟨"猎获物价值、野生动物及其制品价值的评估标准和方法，", .record, .rule, "依照国务院野生动物保护主管部门规定", "执行"⟩
theorem rule_0c9f6a7a60d7_35 (e : Evidence) :
    review check_0c9f6a7a60d7_35 e = .matched ↔ confirmed check_0c9f6a7a60d7_35 e :=
  matched_iff check_0c9f6a7a60d7_35 e
example : tests check_0c9f6a7a60d7_35 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第十四条（节选）　律师事务所根据中国共产党章程的规定，设立党的组织，
明列依据与办理记录核对
-/
def check_90dd1051502b_14 : Rule :=
  ⟨"律师事务所", .record, .rule, "根据中国共产党章程的规定", "设立党的组织"⟩
theorem rule_90dd1051502b_14 (e : Evidence) :
    review check_90dd1051502b_14 e = .matched ↔ confirmed check_90dd1051502b_14 e :=
  matched_iff check_90dd1051502b_14 e
example : tests check_90dd1051502b_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第十六条（节选）　县级以上人民政府按照循环经济的产业链关系、资源循环利用和能量梯级利用关系等循环经济要求，统筹规划本行政区域的产业布局和产业园区，
明列依据与办理记录核对
-/
def check_3d8e0b707c23_16 : Rule :=
  ⟨"县级以上人民政府", .record, .requirement, "按照循环经济的产业链关系、资源循环利用和能量梯级利用关系等循环经济要求", "统筹规划本行政区域的产业布局和产业园区"⟩
theorem rule_3d8e0b707c23_16 (e : Evidence) :
    review check_3d8e0b707c23_16 e = .matched ↔ confirmed check_3d8e0b707c23_16 e :=
  matched_iff check_3d8e0b707c23_16 e
example : tests check_3d8e0b707c23_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第二十条（节选）　县级以上工业和信息化、商务等行政主管部门依据各自职责，对强制回收的产品或者包装物回收情况进行监督检查。
明列依据与办理记录核对
-/
def check_3d8e0b707c23_20 : Rule :=
  ⟨"县级以上工业和信息化、商务等行政主管部门", .record, .division, "依据各自职责", "对强制回收的产品或者包装物回收情况进行监督检查"⟩
theorem rule_3d8e0b707c23_20 (e : Evidence) :
    review check_3d8e0b707c23_20 e = .matched ↔ confirmed check_3d8e0b707c23_20 e :=
  matched_iff check_3d8e0b707c23_20 e
example : tests check_3d8e0b707c23_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第三十一条（节选）　电力、石油加工、化工、钢铁、有色金属、建材等企业按照国家规定，以洁净煤、石油焦、天然气等清洁能源替代燃料油，
明列依据与办理记录核对
-/
def check_3d8e0b707c23_31 : Rule :=
  ⟨"电力、石油加工、化工、钢铁、有色金属、建材等企业", .record, .rule, "按照国家规定", "以洁净煤、石油焦、天然气等清洁能源替代燃料油"⟩
theorem rule_3d8e0b707c23_31 (e : Evidence) :
    review check_3d8e0b707c23_31 e = .matched ↔ confirmed check_3d8e0b707c23_31 e :=
  matched_iff check_3d8e0b707c23_31 e
example : tests check_3d8e0b707c23_31 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第五十条（节选）　省发展和改革行政主管部门根据国家发布的鼓励发展循环经济的技术、工艺、设备名录及相关规定，组织认定循环经济示范单位。
明列依据与办理记录核对
-/
def check_3d8e0b707c23_50 : Rule :=
  ⟨"省发展和改革行政主管部门", .record, .rule, "根据国家发布的鼓励发展循环经济的技术、工艺、设备名录及相关规定", "组织认定循环经济示范单位"⟩
theorem rule_3d8e0b707c23_50 (e : Evidence) :
    review check_3d8e0b707c23_50 e = .matched ↔ confirmed check_3d8e0b707c23_50 e :=
  matched_iff check_3d8e0b707c23_50 e
example : tests check_3d8e0b707c23_50 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第二十一条（节选）　志愿服务组织或者志愿服务对象可以根据志愿服务项目需要，对志愿者进行专项服务培训，
明列依据与可选行为核对
-/
def check_9a8640773da2_21 : Rule :=
  ⟨"志愿服务组织或者志愿服务对象", .option, .need, "根据志愿服务项目需要", "对志愿者进行专项服务培训"⟩
theorem rule_9a8640773da2_21 (e : Evidence) :
    review check_9a8640773da2_21 e = .matched ↔ confirmed check_9a8640773da2_21 e :=
  matched_iff check_9a8640773da2_21 e
example : tests check_9a8640773da2_21 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4fbdf49477b
原文节选
第五条（节选）　县级以上人民政府其他有关部门，按照各自职责做好新型墙体材料发展应用的相关工作。
明列依据与办理记录核对
-/
def check_0dc05f45e9b9_5 : Rule :=
  ⟨"县级以上人民政府其他有关部门，", .record, .division, "按照各自职责", "做好新型墙体材料发展应用的相关工作"⟩
theorem rule_0dc05f45e9b9_5 (e : Evidence) :
    review check_0dc05f45e9b9_5 e = .matched ↔ confirmed check_0dc05f45e9b9_5 e :=
  matched_iff check_0dc05f45e9b9_5 e
example : tests check_0dc05f45e9b9_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《陕西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e456ce3a3b45
原文节选
第七条（节选）　县级以上财政部门根据实物定额和服务标准，组织制定和调整机关运行经费预算支出定额和有关开支标准。
明列依据与办理记录核对
-/
def check_c400b3f14503_7 : Rule :=
  ⟨"县级以上财政部门", .record, .standard, "根据实物定额和服务标准", "组织制定和调整机关运行经费预算支出定额和有关开支标准"⟩
theorem rule_c400b3f14503_7 (e : Evidence) :
    review check_c400b3f14503_7 e = .matched ↔ confirmed check_c400b3f14503_7 e :=
  matched_iff check_c400b3f14503_7 e
example : tests check_c400b3f14503_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第三条（节选）　具体职数按照《陕西省实施〈中华人民共和国村民委员会组织法〉办法》第六条的规定确定。
明列依据与办理记录核对
-/
def check_9aa1d2537adf_3 : Rule :=
  ⟨"具体职数", .record, .rule, "按照《陕西省实施〈中华人民共和国村民委员会组织法〉办法》第六条的规定", "确定"⟩
theorem rule_9aa1d2537adf_3 (e : Evidence) :
    review check_9aa1d2537adf_3 e = .matched ↔ confirmed check_9aa1d2537adf_3 e :=
  matched_iff check_9aa1d2537adf_3 e
example : tests check_9aa1d2537adf_3 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文节选
第三十九条（节选）　县级以上人民政府根据果业发展的需要，规划建设果品产地批发市场，
实际情况和需要核对
-/
def check_b0d0a0fc89a5_39 : Rule :=
  ⟨"县级以上人民政府", .record, .need, "根据果业发展的需要", "规划建设果品产地批发市场"⟩
theorem rule_b0d0a0fc89a5_39 (e : Evidence) :
    review check_b0d0a0fc89a5_39 e = .matched ↔ confirmed check_b0d0a0fc89a5_39 e :=
  matched_iff check_b0d0a0fc89a5_39 e
example : tests check_b0d0a0fc89a5_39 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文节选
第三十一条（节选）　森林公园管理组织根据环境承受能力和旅游安全条件，科学合理确定游览线路和各景区、景点的游客容量，
明列依据与办理记录核对
-/
def check_47c4715ba7f8_31 : Rule :=
  ⟨"森林公园管理组织", .record, .condition, "根据环境承受能力和旅游安全条件", "科学合理确定游览线路和各景区、景点的游客容量"⟩
theorem rule_47c4715ba7f8_31 (e : Evidence) :
    review check_47c4715ba7f8_31 e = .matched ↔ confirmed check_47c4715ba7f8_31 e :=
  matched_iff check_47c4715ba7f8_31 e
example : tests check_47c4715ba7f8_31 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched] := by rfl

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文节选
第三十四条（节选）　进入森林公园从事商业经营的单位和个人，应当按照森林公园的统一规划，在划定的区域或者地点依法从事经营活动，
明列依据与办理记录核对
-/
def check_47c4715ba7f8_34 : Rule :=
  ⟨"进入森林公园从事商业经营的单位和个人，", .duty, .plan, "按照森林公园的统一规划", "在划定的区域或者地点依法从事经营活动"⟩
theorem rule_47c4715ba7f8_34 (e : Evidence) :
    review check_47c4715ba7f8_34 e = .matched ↔ confirmed check_47c4715ba7f8_34 e :=
  matched_iff check_47c4715ba7f8_34 e
example : tests check_47c4715ba7f8_34 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文节选
第二十条（节选）　预备役部队的组织建设按国家和本省有关规定执行。
明列依据与办理记录核对
-/
def check_44d0d7093bf8_20 : Rule :=
  ⟨"预备役部队的组织建设", .record, .rule, "按国家和本省有关规定", "执行"⟩
theorem rule_44d0d7093bf8_20 (e : Evidence) :
    review check_44d0d7093bf8_20 e = .matched ↔ confirmed check_44d0d7093bf8_20 e :=
  matched_iff check_44d0d7093bf8_20 e
example : tests check_44d0d7093bf8_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9ce7992e1f
原文节选
第十八条（节选）　民办学校的受教育者学籍、学历的管理，按照法律、行政法规及国家教育行政部门的有关规定执行。
明列依据与办理记录核对
-/
def check_87562f6119c7_18 : Rule :=
  ⟨"民办学校的受教育者学籍、学历的管理，", .record, .rule, "按照法律、行政法规及国家教育行政部门的有关规定", "执行"⟩
theorem rule_87562f6119c7_18 (e : Evidence) :
    review check_87562f6119c7_18 e = .matched ↔ confirmed check_87562f6119c7_18 e :=
  matched_iff check_87562f6119c7_18 e
example : tests check_87562f6119c7_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第二十七条（节选）　新建、扩建和改建民用建筑应当根据当地资源与适用条件，选择太阳能、地热能、空气能等可再生能源，
明列依据与办理记录核对
-/
def check_60dc079f50f2_27 : Rule :=
  ⟨"新建、扩建和改建民用建筑", .duty, .condition, "根据当地资源与适用条件", "选择太阳能、地热能、空气能等可再生能源"⟩
theorem rule_60dc079f50f2_27 (e : Evidence) :
    review check_60dc079f50f2_27 e = .matched ↔ confirmed check_60dc079f50f2_27 e :=
  matched_iff check_60dc079f50f2_27 e
example : tests check_60dc079f50f2_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched] := by rfl

/- 《陕西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1e9563112e5
原文节选
第十三条（节选）　县级以上人民政府根据水工程设计要求，划定国有水工程的管理范围和保护范围。
明列依据与办理记录核对
-/
def check_7b5cea3799a4_13 : Rule :=
  ⟨"县级以上人民政府", .record, .requirement, "根据水工程设计要求", "划定国有水工程的管理范围和保护范围"⟩
theorem rule_7b5cea3799a4_13 (e : Evidence) :
    review check_7b5cea3799a4_13 e = .matched ↔ confirmed check_7b5cea3799a4_13 e :=
  matched_iff check_7b5cea3799a4_13 e
example : tests check_7b5cea3799a4_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1e9563112e5
原文节选
第二十三条（节选）　水费计收及使用管理办法按照国务院和省人民政府规定执行。
明列依据与办理记录核对
-/
def check_7b5cea3799a4_23 : Rule :=
  ⟨"水费计收及使用管理办法", .record, .rule, "按照国务院和省人民政府规定", "执行"⟩
theorem rule_7b5cea3799a4_23 (e : Evidence) :
    review check_7b5cea3799a4_23 e = .matched ↔ confirmed check_7b5cea3799a4_23 e :=
  matched_iff check_7b5cea3799a4_23 e
example : tests check_7b5cea3799a4_23 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文节选
第九条（节选）　水文站网建设按照国家固定资产投资项目建设程序组织实施。
明列依据与办理记录核对
-/
def check_8b6c80f213af_9 : Rule :=
  ⟨"水文站网建设", .record, .process, "按照国家固定资产投资项目建设程序", "组织实施"⟩
theorem rule_8b6c80f213af_9 (e : Evidence) :
    review check_8b6c80f213af_9 e = .matched ↔ confirmed check_8b6c80f213af_9 e :=
  matched_iff check_8b6c80f213af_9 e
example : tests check_8b6c80f213af_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第二十六条（节选）　从事载客十二人以下的船舶和乡镇客运渡船运输经营业务的经营者，应当按照要求向所在地县级交通运输主管部门提供企业和船舶营运的相关文件。
明列依据与办理记录核对
-/
def check_6a6d80b280cc_26 : Rule :=
  ⟨"从事载客十二人以下的船舶和乡镇客运渡船运输经营业务的经营者，", .duty, .requirement, "按照要求", "向所在地县级交通运输主管部门提供企业和船舶营运的相关文件"⟩
theorem rule_6a6d80b280cc_26 (e : Evidence) :
    review check_6a6d80b280cc_26 e = .matched ↔ confirmed check_6a6d80b280cc_26 e :=
  matched_iff check_6a6d80b280cc_26 e
example : tests check_6a6d80b280cc_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文节选
第十三条（节选）　法律援助机构根据工作需要，综合考虑交通便利、群众需求等因素，
实际情况和需要核对
-/
def check_2567c2f6331b_13 : Rule :=
  ⟨"法律援助机构", .record, .need, "根据工作需要", "综合考虑交通便利、群众需求等因素"⟩
theorem rule_2567c2f6331b_13 (e : Evidence) :
    review check_2567c2f6331b_13 e = .matched ↔ confirmed check_2567c2f6331b_13 e :=
  matched_iff check_2567c2f6331b_13 e
example : tests check_2567c2f6331b_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第三十条（节选）　测绘成果的汇交、管理和使用，依照《陕西省测绘成果管理条例》的规定执行。
明列依据与办理记录核对
-/
def check_e5abfe534a05_30 : Rule :=
  ⟨"测绘成果的汇交、管理和使用，", .record, .rule, "依照《陕西省测绘成果管理条例》的规定", "执行"⟩
theorem rule_e5abfe534a05_30 (e : Evidence) :
    review check_e5abfe534a05_30 e = .matched ↔ confirmed check_e5abfe534a05_30 e :=
  matched_iff check_e5abfe534a05_30 e
example : tests check_e5abfe534a05_30 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第五十六条（节选）　其他消费者组织依照法律、法规及其章程的规定，开展保护消费者合法权益的活动。
明列依据与办理记录核对
-/
def check_79513a30ca8f_56 : Rule :=
  ⟨"其他消费者组织", .record, .rule, "依照法律、法规及其章程的规定", "开展保护消费者合法权益的活动"⟩
theorem rule_79513a30ca8f_56 (e : Evidence) :
    review check_79513a30ca8f_56 e = .matched ↔ confirmed check_79513a30ca8f_56 e :=
  matched_iff check_79513a30ca8f_56 e
example : tests check_79513a30ca8f_56 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第七十三条（节选）　河道管理区的管理，按照河道管理的法律法规和本条例的相关规定执行。
明列依据与办理记录核对
-/
def check_872bf1468634_73 : Rule :=
  ⟨"河道管理区的管理，", .record, .rule, "按照河道管理的法律法规和本条例的相关规定", "执行"⟩
theorem rule_872bf1468634_73 (e : Evidence) :
    review check_872bf1468634_73 e = .matched ↔ confirmed check_872bf1468634_73 e :=
  matched_iff check_872bf1468634_73 e
example : tests check_872bf1468634_73 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第二十一条（节选）　在河道管理范围内新建、改建、扩建水库、水电站、防洪工程、抽水站、岸线管控工程、河道整治和河湖生态修复等水利工程的，按照水法、防洪法、河道管理条例等有关法律法规的规定执行，
明列依据与办理记录核对
-/
def check_ec8e9484c4d5_21 : Rule :=
  ⟨"在河道管理范围内新建、改建、扩建水库、水电站、防洪工程、抽水站、岸线管控工程、河道整治和河湖生态修复等水利工程的，", .record, .rule, "按照水法、防洪法、河道管理条例等有关法律法规的规定", "执行"⟩
theorem rule_ec8e9484c4d5_21 (e : Evidence) :
    review check_ec8e9484c4d5_21 e = .matched ↔ confirmed check_ec8e9484c4d5_21 e :=
  matched_iff check_ec8e9484c4d5_21 e
example : tests check_ec8e9484c4d5_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文节选
第三十九条（节选）　省级财政按照有关规定予以补贴。
明列依据与办理记录核对
-/
def check_959e08de7261_39 : Rule :=
  ⟨"省级财政", .record, .rule, "按照有关规定", "予以补贴"⟩
theorem rule_959e08de7261_39 (e : Evidence) :
    review check_959e08de7261_39 e = .matched ↔ confirmed check_959e08de7261_39 e :=
  matched_iff check_959e08de7261_39 e
example : tests check_959e08de7261_39 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文节选
第十条（节选）　发电设施、变电设施、电力线路设施及其有关辅助设施的保护范围按照国务院《电力设施保护条例》的规定执行。
明列依据与办理记录核对
-/
def check_4fd6db380f87_10 : Rule :=
  ⟨"发电设施、变电设施、电力线路设施及其有关辅助设施的保护范围", .record, .rule, "按照国务院《电力设施保护条例》的规定", "执行"⟩
theorem rule_4fd6db380f87_10 (e : Evidence) :
    review check_4fd6db380f87_10 e = .matched ↔ confirmed check_4fd6db380f87_10 e :=
  matched_iff check_4fd6db380f87_10 e
example : tests check_4fd6db380f87_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文节选
第十一条（节选）　电力线路保护区按照国务院《电力设施保护条例》的规定执行。
明列依据与办理记录核对
-/
def check_4fd6db380f87_11 : Rule :=
  ⟨"电力线路保护区", .record, .rule, "按照国务院《电力设施保护条例》的规定", "执行"⟩
theorem rule_4fd6db380f87_11 (e : Evidence) :
    review check_4fd6db380f87_11 e = .matched ↔ confirmed check_4fd6db380f87_11 e :=
  matched_iff check_4fd6db380f87_11 e
example : tests check_4fd6db380f87_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第二十一条（节选）　具体办法按照国家和省人民政府的规定执行。
明列依据与办理记录核对
-/
def check_eca64a133a9b_21 : Rule :=
  ⟨"具体办法", .record, .rule, "按照国家和省人民政府的规定", "执行"⟩
theorem rule_eca64a133a9b_21 (e : Evidence) :
    review check_eca64a133a9b_21 e = .matched ↔ confirmed check_eca64a133a9b_21 e :=
  matched_iff check_eca64a133a9b_21 e
example : tests check_eca64a133a9b_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b6242e70fb5
原文节选
第二十六条（节选）　省人民政府根据创新驱动发展战略需要，统筹规划科学技术研究开发机构布局，
实际情况和需要核对
-/
def check_44af9bd304ee_26 : Rule :=
  ⟨"省人民政府", .record, .need, "根据创新驱动发展战略需要", "统筹规划科学技术研究开发机构布局"⟩
theorem rule_44af9bd304ee_26 (e : Evidence) :
    review check_44af9bd304ee_26 e = .matched ↔ confirmed check_44af9bd304ee_26 e :=
  matched_iff check_44af9bd304ee_26 e
example : tests check_44af9bd304ee_26 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b6242e70fb5
原文节选
第二十八条（节选）　新型研究开发机构等新型创新主体在承担政府项目、引进和培养人才、投资融资服务等方面，按照规定享受相关优惠政策。
明列依据与办理记录核对
-/
def check_44af9bd304ee_28 : Rule :=
  ⟨"新型研究开发机构等新型创新主体在承担政府项目、引进和培养人才、投资融资服务等方面，", .record, .rule, "按照规定", "享受相关优惠政策"⟩
theorem rule_44af9bd304ee_28 (e : Evidence) :
    review check_44af9bd304ee_28 e = .matched ↔ confirmed check_44af9bd304ee_28 e :=
  matched_iff check_44af9bd304ee_28 e
example : tests check_44af9bd304ee_28 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文节选
第八条（节选）　省人民政府计量行政管理部门根据经济建设和社会发展需要，统一制定全省社会公用计量标准器具规划。
实际情况和需要核对
-/
def check_8f2b8b2069c3_8 : Rule :=
  ⟨"省人民政府计量行政管理部门", .record, .need, "根据经济建设和社会发展需要", "统一制定全省社会公用计量标准器具规划"⟩
theorem rule_8f2b8b2069c3_8 (e : Evidence) :
    review check_8f2b8b2069c3_8 e = .matched ↔ confirmed check_8f2b8b2069c3_8 e :=
  matched_iff check_8f2b8b2069c3_8 e
example : tests check_8f2b8b2069c3_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第五十二条（节选）　产品质量鉴定检验和产品质量仲裁检验依照国家专门规定执行。
明列依据与办理记录核对
-/
def check_de5a51cdc7f9_52 : Rule :=
  ⟨"产品质量鉴定检验和产品质量仲裁检验", .record, .rule, "依照国家专门规定", "执行"⟩
theorem rule_de5a51cdc7f9_52 (e : Evidence) :
    review check_de5a51cdc7f9_52 e = .matched ↔ confirmed check_de5a51cdc7f9_52 e :=
  matched_iff check_de5a51cdc7f9_52 e
example : tests check_de5a51cdc7f9_52 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文节选
第九条（节选）　省人民政府根据国家有关规定建立健全水生态保护补偿制度，
明列依据与办理记录核对
-/
def check_0d6822fc71dd_9 : Rule :=
  ⟨"省人民政府", .record, .rule, "根据国家有关规定", "建立健全水生态保护补偿制度"⟩
theorem rule_0d6822fc71dd_9 (e : Evidence) :
    review check_0d6822fc71dd_9 e = .matched ↔ confirmed check_0d6822fc71dd_9 e :=
  matched_iff check_0d6822fc71dd_9 e
example : tests check_0d6822fc71dd_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文节选
第四十条（节选）　县级以上自然资源、林业、水利、生态环境主管部门应当根据饮用水水源保护需要，采取工程措施或者建造湿地、水源涵养林和退耕还林还草等水源涵养和水土保持措施，
实际情况和需要核对
-/
def check_0d6822fc71dd_40 : Rule :=
  ⟨"县级以上自然资源、林业、水利、生态环境主管部门", .duty, .need, "根据饮用水水源保护需要", "采取工程措施或者建造湿地、水源涵养林和退耕还林还草等水源涵养和水土保持措施"⟩
theorem rule_0d6822fc71dd_40 (e : Evidence) :
    review check_0d6822fc71dd_40 e = .matched ↔ confirmed check_0d6822fc71dd_40 e :=
  matched_iff check_0d6822fc71dd_40 e
example : tests check_0d6822fc71dd_40 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
