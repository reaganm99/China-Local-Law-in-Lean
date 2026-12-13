import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第五十八条（节选）　国家机关及其工作人员有下列行为之一的，由有权机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违法改变中小企业产权关系的；（二）违法占有、无偿或者以不合理价格使用中小企业财产的；
按引导语核对前两项的归属
-/
def check_01a011b1d5d0_58 : Rule :=
  ⟨"国家机关及其工作人员有下列行为之一的，由有权机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "违法改变中小企业产权关系的", "违法占有、无偿或者以不合理价格使用中小企业财产的"⟩
theorem rule_01a011b1d5d0_58 (e : Evidence) (i : Position) :
    review check_01a011b1d5d0_58 e i = .listed ↔
    e.applies check_01a011b1d5d0_58 i (words check_01a011b1d5d0_58 i) = .yes ∧
    e.fact check_01a011b1d5d0_58 i (words check_01a011b1d5d0_58 i) = .yes :=
  positive_iff check_01a011b1d5d0_58 e i
example : tests check_01a011b1d5d0_58 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第六十一条（节选）　学校违反本条例，有下列情形之一的，由教育行政部门责令限期改正，有违规收费的，退还所收费用；有违法所得的，没收违法所得；情节严重或者逾期未改正的，对直接负责的主管人员和其他直接责任人员依法给予处分或者解聘；构成犯罪的，依法追究刑事责任：（一）侵占、挪用义务教育经费的；（二）对违反学校相关管理制度的学生劝其退学、开除或者限制其在本校就学的；
按引导语核对前两项的归属
-/
def check_309203bf7c3a_61 : Rule :=
  ⟨"学校违反本条例，有下列情形之一的，由教育行政部门责令限期改正，有违规收费的，退还所收费用；有违法所得的，没收违法所得；情节严重或者逾期未改正的，对直接负责的主管人员和其他直接责任人员依法给予处分或者解聘；构成犯罪的，依法追究刑事责任", .member, "侵占、挪用义务教育经费的", "对违反学校相关管理制度的学生劝其退学、开除或者限制其在本校就学的"⟩
theorem rule_309203bf7c3a_61 (e : Evidence) (i : Position) :
    review check_309203bf7c3a_61 e i = .listed ↔
    e.applies check_309203bf7c3a_61 i (words check_309203bf7c3a_61 i) = .yes ∧
    e.fact check_309203bf7c3a_61 i (words check_309203bf7c3a_61 i) = .yes :=
  positive_iff check_309203bf7c3a_61 e i
example : tests check_309203bf7c3a_61 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第六十二条（节选）　教师违反本条例规定，有下列情形之一的，由教育行政部门或者所在学校给予通报批评，责令限期改正，有违规收费的，退还所收费用；有违法所得的，没收违法所得；情节严重或者逾期未改正的，依法给予处分或者解聘：（一）对学生实施体罚、变相体罚或者其他侮辱人格尊严行为的；（二）举办、参与举办学生有偿培训补习活动，或者在工作日到校外的社会办学机构兼职兼课的；
按引导语核对前两项的归属
-/
def check_309203bf7c3a_62 : Rule :=
  ⟨"教师违反本条例规定，有下列情形之一的，由教育行政部门或者所在学校给予通报批评，责令限期改正，有违规收费的，退还所收费用；有违法所得的，没收违法所得；情节严重或者逾期未改正的，依法给予处分或者解聘", .member, "对学生实施体罚、变相体罚或者其他侮辱人格尊严行为的", "举办、参与举办学生有偿培训补习活动，或者在工作日到校外的社会办学机构兼职兼课的"⟩
theorem rule_309203bf7c3a_62 (e : Evidence) (i : Position) :
    review check_309203bf7c3a_62 e i = .listed ↔
    e.applies check_309203bf7c3a_62 i (words check_309203bf7c3a_62 i) = .yes ∧
    e.fact check_309203bf7c3a_62 i (words check_309203bf7c3a_62 i) = .yes :=
  positive_iff check_309203bf7c3a_62 e i
example : tests check_309203bf7c3a_62 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701669a1f56f90670
原文节选
第五条（节选）　下列事项应当向市人大常委会报告，市人大常委会可以提出审议意见，必要时可以作出相应的决议、决定：（一）贯彻实施宪法、法律、行政法规、地方性法规，全国人民代表大会及其常务委员会决议、决定，市人民代表大会及其常务委员会决议、决定的重要情况；（二）国民经济和社会发展计划的执行情况，财政预算的执行情况；
按引导语核对前两项的归属
-/
def check_2fd623423ffc_5 : Rule :=
  ⟨"下列事项应当向市人大常委会报告，市人大常委会可以提出审议意见，必要时可以作出相应的决议、决定", .member, "贯彻实施宪法、法律、行政法规、地方性法规，全国人民代表大会及其常务委员会决议、决定，市人民代表大会及其常务委员会决议、决定的重要情况", "国民经济和社会发展计划的执行情况，财政预算的执行情况"⟩
theorem rule_2fd623423ffc_5 (e : Evidence) (i : Position) :
    review check_2fd623423ffc_5 e i = .listed ↔
    e.applies check_2fd623423ffc_5 i (words check_2fd623423ffc_5 i) = .yes ∧
    e.fact check_2fd623423ffc_5 i (words check_2fd623423ffc_5 i) = .yes :=
  positive_iff check_2fd623423ffc_5 e i
example : tests check_2fd623423ffc_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第十五条（节选）　信访人享有下列权利：（一）对国家机关及其工作人员提出批评和建议；（二）对国家机关及其工作人员的违法失职行为提出申诉、控告或者检举；
按引导语核对前两项的归属
-/
def check_1c2cf33144fc_15 : Rule :=
  ⟨"信访人享有下列权利", .member, "对国家机关及其工作人员提出批评和建议", "对国家机关及其工作人员的违法失职行为提出申诉、控告或者检举"⟩
theorem rule_1c2cf33144fc_15 (e : Evidence) (i : Position) :
    review check_1c2cf33144fc_15 e i = .listed ↔
    e.applies check_1c2cf33144fc_15 i (words check_1c2cf33144fc_15 i) = .yes ∧
    e.fact check_1c2cf33144fc_15 i (words check_1c2cf33144fc_15 i) = .yes :=
  positive_iff check_1c2cf33144fc_15 e i
example : tests check_1c2cf33144fc_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第五十八条（节选）　国家机关工作人员有下列情形之一的，依照有关法律、法规的规定给予处分；构成犯罪的，依法追究刑事责任：（一）违反保密制度，泄露工作秘密的；（二）对可能造成社会影响的重大、紧急信访事项和信访信息，隐瞒、谎报、缓报，或者授意他人隐瞒、谎报、缓报，造成严重后果的；
按引导语核对前两项的归属
-/
def check_1c2cf33144fc_58 : Rule :=
  ⟨"国家机关工作人员有下列情形之一的，依照有关法律、法规的规定给予处分；构成犯罪的，依法追究刑事责任", .member, "违反保密制度，泄露工作秘密的", "对可能造成社会影响的重大、紧急信访事项和信访信息，隐瞒、谎报、缓报，或者授意他人隐瞒、谎报、缓报，造成严重后果的"⟩
theorem rule_1c2cf33144fc_58 (e : Evidence) (i : Position) :
    review check_1c2cf33144fc_58 e i = .listed ↔
    e.applies check_1c2cf33144fc_58 i (words check_1c2cf33144fc_58 i) = .yes ∧
    e.fact check_1c2cf33144fc_58 i (words check_1c2cf33144fc_58 i) = .yes :=
  positive_iff check_1c2cf33144fc_58 e i
example : tests check_1c2cf33144fc_58 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文节选
第二十条（节选）　下列区域不得设置路内停车泊位：（一）城市快速路；（二）人行横道以及人行横道线两侧五米以内区域；
按引导语核对前两项禁止事项
-/
def check_6771ebc2688f_20 : Rule :=
  ⟨"下列区域不得设置路内停车泊位", .ban, "城市快速路", "人行横道以及人行横道线两侧五米以内区域"⟩
theorem rule_6771ebc2688f_20 (e : Evidence) (i : Position) :
    review check_6771ebc2688f_20 e i = .prohibited ↔
    e.applies check_6771ebc2688f_20 i (words check_6771ebc2688f_20 i) = .yes ∧
    e.fact check_6771ebc2688f_20 i (words check_6771ebc2688f_20 i) = .yes :=
  positive_iff check_6771ebc2688f_20 e i
example : tests check_6771ebc2688f_20 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文节选
第五十四条（节选）　本条例中下列用语的含义：（一）停车场，是指供机动车停放的场所，包括公共停车场、专用停车场、临时停车场和路内停车泊位。（二）公共停车场，是指在城市道路外，为社会公众提供机动车停放的场所，包括根据规划独立建设和建筑工程配建的作为公共服务设施的停车场等。
按引导语核对前两项的归属
-/
def check_6771ebc2688f_54 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "停车场，是指供机动车停放的场所，包括公共停车场、专用停车场、临时停车场和路内停车泊位", "公共停车场，是指在城市道路外，为社会公众提供机动车停放的场所，包括根据规划独立建设和建筑工程配建的作为公共服务设施的停车场等"⟩
theorem rule_6771ebc2688f_54 (e : Evidence) (i : Position) :
    review check_6771ebc2688f_54 e i = .listed ↔
    e.applies check_6771ebc2688f_54 i (words check_6771ebc2688f_54 i) = .yes ∧
    e.fact check_6771ebc2688f_54 i (words check_6771ebc2688f_54 i) = .yes :=
  positive_iff check_6771ebc2688f_54 e i
example : tests check_6771ebc2688f_54 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文节选
第十八条（节选）　一般管理区内个人申请养犬登记，应当提供下列材料：（一）养犬人个人身份证件；（二）固定住所信息；
按引导语核对前两项义务
-/
def check_94ba3c592b64_18 : Rule :=
  ⟨"一般管理区内个人申请养犬登记，应当提供下列材料", .must, "养犬人个人身份证件", "固定住所信息"⟩
theorem rule_94ba3c592b64_18 (e : Evidence) (i : Position) :
    review check_94ba3c592b64_18 e i = .fulfilled ↔
    e.applies check_94ba3c592b64_18 i (words check_94ba3c592b64_18 i) = .yes ∧
    e.fact check_94ba3c592b64_18 i (words check_94ba3c592b64_18 i) = .yes :=
  positive_iff check_94ba3c592b64_18 e i
example : tests check_94ba3c592b64_18 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文节选
第二十条（节选）　公安机关应当会同农业农村、城市管理等部门通过养犬管理信息系统建立养犬管理电子档案，载明以下内容：（一）养犬人身份信息或者单位名称，养犬地址、联系方式；（二）犬只品种、照片、主要体貌特征；
按引导语核对前两项义务
-/
def check_94ba3c592b64_20 : Rule :=
  ⟨"公安机关应当会同农业农村、城市管理等部门通过养犬管理信息系统建立养犬管理电子档案，载明以下内容", .must, "养犬人身份信息或者单位名称，养犬地址、联系方式", "犬只品种、照片、主要体貌特征"⟩
theorem rule_94ba3c592b64_20 (e : Evidence) (i : Position) :
    review check_94ba3c592b64_20 e i = .fulfilled ↔
    e.applies check_94ba3c592b64_20 i (words check_94ba3c592b64_20 i) = .yes ∧
    e.fact check_94ba3c592b64_20 i (words check_94ba3c592b64_20 i) = .yes :=
  positive_iff check_94ba3c592b64_20 e i
example : tests check_94ba3c592b64_20 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《重庆市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751405a559c6
原文节选
第三十一条（节选）　本条例下列用语的含义：（一）县道，是指除国道、省道外的县际间公路，以及连接区县（自治县）人民政府所在地与乡（镇）人民政府、街道办事处所在地和主要商品生产、集散地的公路。（二）乡道，是指除县道及县道以上等级公路外的乡际间公路，以及连接乡（镇）人民政府、街道办事处所在地与建制村的公路。
按引导语核对前两项的归属
-/
def check_ad3359e67892_31 : Rule :=
  ⟨"本条例下列用语的含义", .member, "县道，是指除国道、省道外的县际间公路，以及连接区县（自治县）人民政府所在地与乡（镇）人民政府、街道办事处所在地和主要商品生产、集散地的公路", "乡道，是指除县道及县道以上等级公路外的乡际间公路，以及连接乡（镇）人民政府、街道办事处所在地与建制村的公路"⟩
theorem rule_ad3359e67892_31 (e : Evidence) (i : Position) :
    review check_ad3359e67892_31 e i = .listed ↔
    e.applies check_ad3359e67892_31 i (words check_ad3359e67892_31 i) = .yes ∧
    e.fact check_ad3359e67892_31 i (words check_ad3359e67892_31 i) = .yes :=
  positive_iff check_ad3359e67892_31 e i
example : tests check_ad3359e67892_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市农村初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128184a6558f9
原文节选
第七条（节选）　农民承担下列初级卫生保健的义务：（一）宣传初级卫生保健和做好家庭卫生保健工作；（二）改变不利于健康的行为和生活习惯；
按引导语核对前两项的归属
-/
def check_d6e6436cdffa_7 : Rule :=
  ⟨"农民承担下列初级卫生保健的义务", .member, "宣传初级卫生保健和做好家庭卫生保健工作", "改变不利于健康的行为和生活习惯"⟩
theorem rule_d6e6436cdffa_7 (e : Evidence) (i : Position) :
    review check_d6e6436cdffa_7 e i = .listed ↔
    e.applies check_d6e6436cdffa_7 i (words check_d6e6436cdffa_7 i) = .yes ∧
    e.fact check_d6e6436cdffa_7 i (words check_d6e6436cdffa_7 i) = .yes :=
  positive_iff check_d6e6436cdffa_7 e i
example : tests check_d6e6436cdffa_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市农村初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128184a6558f9
原文节选
第二十二条（节选）　对在开展农村初级卫生保健工作中取得下列成绩之一的单位和个人，按有关规定给予表彰和奖励：（一）在农村初级卫生保健工作和科学研究中做出突出贡献，取得显著效益的；（二）在农村初级卫生保健管理工作中成绩显著、有突出贡献的。
按引导语核对前两项的归属
-/
def check_d6e6436cdffa_22 : Rule :=
  ⟨"对在开展农村初级卫生保健工作中取得下列成绩之一的单位和个人，按有关规定给予表彰和奖励", .member, "在农村初级卫生保健工作和科学研究中做出突出贡献，取得显著效益的", "在农村初级卫生保健管理工作中成绩显著、有突出贡献的"⟩
theorem rule_d6e6436cdffa_22 (e : Evidence) (i : Position) :
    review check_d6e6436cdffa_22 e i = .listed ↔
    e.applies check_d6e6436cdffa_22 i (words check_d6e6436cdffa_22 i) = .yes ∧
    e.fact check_d6e6436cdffa_22 i (words check_d6e6436cdffa_22 i) = .yes :=
  positive_iff check_d6e6436cdffa_22 e i
example : tests check_d6e6436cdffa_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第十一条（节选）　市卫生健康主管部门负责下列医疗机构的设置审批：（一）五百张床位以上的综合医院；（二）三百张床位以上的中医医院、中西医结合医院；
按引导语核对前两项的归属
-/
def check_7f757487f8e1_11 : Rule :=
  ⟨"市卫生健康主管部门负责下列医疗机构的设置审批", .member, "五百张床位以上的综合医院", "三百张床位以上的中医医院、中西医结合医院"⟩
theorem rule_7f757487f8e1_11 (e : Evidence) (i : Position) :
    review check_7f757487f8e1_11 e i = .listed ↔
    e.applies check_7f757487f8e1_11 i (words check_7f757487f8e1_11 i) = .yes ∧
    e.fact check_7f757487f8e1_11 i (words check_7f757487f8e1_11 i) = .yes :=
  positive_iff check_7f757487f8e1_11 e i
example : tests check_7f757487f8e1_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875f33133d4
原文节选
第十四条（节选）　对有下列情形之一的国有、集体企业及其控股企业和事业单位，由其主管部门给予通报批评或者取消单位和厂务公开责任人及直接责任人员当年度评优受奖、授予荣誉称号的资格，并责令限期改正；拒不改正的，按照有关规定给予厂务公开责任人和直接责任人员行政处分：（一）拒不建立、实行厂务公开制度的；（二）按照本条例规定应当公开而未公开的；
按引导语核对前两项的归属
-/
def check_1a19c28aa345_14 : Rule :=
  ⟨"对有下列情形之一的国有、集体企业及其控股企业和事业单位，由其主管部门给予通报批评或者取消单位和厂务公开责任人及直接责任人员当年度评优受奖、授予荣誉称号的资格，并责令限期改正；拒不改正的，按照有关规定给予厂务公开责任人和直接责任人员行政处分", .member, "拒不建立、实行厂务公开制度的", "按照本条例规定应当公开而未公开的"⟩
theorem rule_1a19c28aa345_14 (e : Evidence) (i : Position) :
    review check_1a19c28aa345_14 e i = .listed ↔
    e.applies check_1a19c28aa345_14 i (words check_1a19c28aa345_14 i) = .yes ∧
    e.fact check_1a19c28aa345_14 i (words check_1a19c28aa345_14 i) = .yes :=
  positive_iff check_1a19c28aa345_14 e i
example : tests check_1a19c28aa345_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第六十四条（节选）　本条例下列用语的含义：（一）历史文化资源，是指历史文化名城、名镇、名村、街区，传统风貌区，不可移动文物，历史建筑，传统风貌建筑，非物质文化遗产，世界文化遗产，世界自然遗产，传统村落，古树名木等具有历史价值的保护对象。（二）传统风貌区，是指历史遗存较为丰富，能够比较完整、真实地反映重庆一定历史时期传统风貌或者民族、地方特色，并具有一定规模的地区。
按引导语核对前两项的归属
-/
def check_ddf2fb5a196c_64 : Rule :=
  ⟨"本条例下列用语的含义", .member, "历史文化资源，是指历史文化名城、名镇、名村、街区，传统风貌区，不可移动文物，历史建筑，传统风貌建筑，非物质文化遗产，世界文化遗产，世界自然遗产，传统村落，古树名木等具有历史价值的保护对象", "传统风貌区，是指历史遗存较为丰富，能够比较完整、真实地反映重庆一定历史时期传统风貌或者民族、地方特色，并具有一定规模的地区"⟩
theorem rule_ddf2fb5a196c_64 (e : Evidence) (i : Position) :
    review check_ddf2fb5a196c_64 e i = .listed ↔
    e.applies check_ddf2fb5a196c_64 i (words check_ddf2fb5a196c_64 i) = .yes ∧
    e.fact check_ddf2fb5a196c_64 i (words check_ddf2fb5a196c_64 i) = .yes :=
  positive_iff check_ddf2fb5a196c_64 e i
example : tests check_ddf2fb5a196c_64 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文节选
第十二条（节选）　下列信息不属于不为公众所知悉的信息：（一）该信息在所属领域属于一般常识或者行业惯例；（二）该信息仅涉及产品的尺寸、结构、材料、部件的简单组合等内容，所属领域的相关人员通过观察上市产品即可直接获得；
按引导语核对前两项的归属
-/
def check_1e0c451093a7_12 : Rule :=
  ⟨"下列信息不属于不为公众所知悉的信息", .member, "该信息在所属领域属于一般常识或者行业惯例", "该信息仅涉及产品的尺寸、结构、材料、部件的简单组合等内容，所属领域的相关人员通过观察上市产品即可直接获得"⟩
theorem rule_1e0c451093a7_12 (e : Evidence) (i : Position) :
    review check_1e0c451093a7_12 e i = .listed ↔
    e.applies check_1e0c451093a7_12 i (words check_1e0c451093a7_12 i) = .yes ∧
    e.fact check_1e0c451093a7_12 i (words check_1e0c451093a7_12 i) = .yes :=
  positive_iff check_1e0c451093a7_12 e i
example : tests check_1e0c451093a7_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文节选
第五十一条（节选）　司法鉴定机构或者司法鉴定人有下列情形之一的，由市司法行政部门给予停止从事司法鉴定业务三个月以上一年以下的处罚；情节严重的，吊销《司法鉴定许可证》或者《司法鉴定人执业证》：（一）因严重不负责任给当事人合法权益造成重大损失；（二）提供虚假证明文件或者采取其他欺诈手段，骗取登记；
按引导语核对前两项的归属
-/
def check_7ec003e486ca_51 : Rule :=
  ⟨"司法鉴定机构或者司法鉴定人有下列情形之一的，由市司法行政部门给予停止从事司法鉴定业务三个月以上一年以下的处罚；情节严重的，吊销《司法鉴定许可证》或者《司法鉴定人执业证》", .member, "因严重不负责任给当事人合法权益造成重大损失", "提供虚假证明文件或者采取其他欺诈手段，骗取登记"⟩
theorem rule_7ec003e486ca_51 (e : Evidence) (i : Position) :
    review check_7ec003e486ca_51 e i = .listed ↔
    e.applies check_7ec003e486ca_51 i (words check_7ec003e486ca_51 i) = .yes ∧
    e.fact check_7ec003e486ca_51 i (words check_7ec003e486ca_51 i) = .yes :=
  positive_iff check_7ec003e486ca_51 e i
example : tests check_7ec003e486ca_51 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第二十四条（节选）　有下列情形之一的，登记机构不予登记:（一）未足额缴纳土地有偿使用费和其他税费的；（二）申请登记的土地权利超过规定期限的；
按引导语核对前两项的归属
-/
def check_093e81c0475a_24 : Rule :=
  ⟨"有下列情形之一的，登记机构不予登记", .member, "未足额缴纳土地有偿使用费和其他税费的", "申请登记的土地权利超过规定期限的"⟩
theorem rule_093e81c0475a_24 (e : Evidence) (i : Position) :
    review check_093e81c0475a_24 e i = .listed ↔
    e.applies check_093e81c0475a_24 i (words check_093e81c0475a_24 i) = .yes ∧
    e.fact check_093e81c0475a_24 i (words check_093e81c0475a_24 i) = .yes :=
  positive_iff check_093e81c0475a_24 e i
example : tests check_093e81c0475a_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第八十一条（节选）　权利人逾期不申请的，登记机构可以依据原申请登记材料或者有效的法律文件予以更正登记：（一）不动产登记簿的记载与原申请登记材料不一致的；（二）记载错误不涉及权利归属和内容的。
按引导语核对前两项的归属
-/
def check_093e81c0475a_81 : Rule :=
  ⟨"权利人逾期不申请的，登记机构可以依据原申请登记材料或者有效的法律文件予以更正登记", .member, "不动产登记簿的记载与原申请登记材料不一致的", "记载错误不涉及权利归属和内容的"⟩
theorem rule_093e81c0475a_81 (e : Evidence) (i : Position) :
    review check_093e81c0475a_81 e i = .listed ↔
    e.applies check_093e81c0475a_81 i (words check_093e81c0475a_81 i) = .yes ∧
    e.fact check_093e81c0475a_81 i (words check_093e81c0475a_81 i) = .yes :=
  positive_iff check_093e81c0475a_81 e i
example : tests check_093e81c0475a_81 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第四十八条（节选）　各级人民政府、规划自然资源、应急等有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予降级或者撤职的处分；造成地质灾害导致人员伤亡和重大财产损失的，依法给予开除的处分；构成犯罪的，依法追究刑事责任：（一）未按照规定编制突发性地质灾害应急预案，或者未按照突发性地质灾害应急预案的要求采取有关措施、履行有关义务的；（二）在编制地质灾害易发区内的国土空间规划时，未按照规定对规划区进行地质灾害危险性评估的；
按引导语核对前两项的归属
-/
def check_f7dc296989df_48 : Rule :=
  ⟨"各级人民政府、规划自然资源、应急等有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予降级或者撤职的处分；造成地质灾害导致人员伤亡和重大财产损失的，依法给予开除的处分；构成犯罪的，依法追究刑事责任", .member, "未按照规定编制突发性地质灾害应急预案，或者未按照突发性地质灾害应急预案的要求采取有关措施、履行有关义务的", "在编制地质灾害易发区内的国土空间规划时，未按照规定对规划区进行地质灾害危险性评估的"⟩
theorem rule_f7dc296989df_48 (e : Evidence) (i : Position) :
    review check_f7dc296989df_48 e i = .listed ↔
    e.applies check_f7dc296989df_48 i (words check_f7dc296989df_48 i) = .yes ∧
    e.fact check_f7dc296989df_48 i (words check_f7dc296989df_48 i) = .yes :=
  positive_iff check_f7dc296989df_48 e i
example : tests check_f7dc296989df_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第五十四条（节选）　本条例中下列用语的含义：（一）地质灾害危险区，是指已经出现地质灾害迹象或者发生地质灾害，可能造成人员伤亡和经济损失的区域。（二）地质灾害易发区，是指具备地质灾害发生的地质构造、地形地貌和气候条件，容易发生地质灾害的区域。
按引导语核对前两项的归属
-/
def check_f7dc296989df_54 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "地质灾害危险区，是指已经出现地质灾害迹象或者发生地质灾害，可能造成人员伤亡和经济损失的区域", "地质灾害易发区，是指具备地质灾害发生的地质构造、地形地貌和气候条件，容易发生地质灾害的区域"⟩
theorem rule_f7dc296989df_54 (e : Evidence) (i : Position) :
    review check_f7dc296989df_54 e i = .listed ↔
    e.applies check_f7dc296989df_54 i (words check_f7dc296989df_54 i) = .yes ∧
    e.fact check_f7dc296989df_54 i (words check_f7dc296989df_54 i) = .yes :=
  positive_iff check_f7dc296989df_54 e i
example : tests check_f7dc296989df_54 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文节选
第十三条（节选）　家庭财产主要包括：（一）银行存款和有价证券；（二）机动车辆（残疾人功能性补偿代步机动车辆除外）、船舶；
按引导语核对前两项的归属
-/
def check_5d91112b9b8a_13 : Rule :=
  ⟨"家庭财产主要包括", .member, "银行存款和有价证券", "机动车辆（残疾人功能性补偿代步机动车辆除外）、船舶"⟩
theorem rule_5d91112b9b8a_13 (e : Evidence) (i : Position) :
    review check_5d91112b9b8a_13 e i = .listed ↔
    e.applies check_5d91112b9b8a_13 i (words check_5d91112b9b8a_13 i) = .yes ∧
    e.fact check_5d91112b9b8a_13 i (words check_5d91112b9b8a_13 i) = .yes :=
  positive_iff check_5d91112b9b8a_13 e i
example : tests check_5d91112b9b8a_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文节选
第二十四条（节选）　鼓励有劳动能力的最低生活保障对象就业：（一）最低生活保障对象按照国家和本市有关规定登记实现就业的，可以享受就业扶持政策；（二）公共就业人才服务机构对符合就业条件的最低生活保障对象，提供职业指导和职业介绍等服务，并免收相关费用；
按引导语核对前两项的归属
-/
def check_5d91112b9b8a_24 : Rule :=
  ⟨"鼓励有劳动能力的最低生活保障对象就业", .member, "最低生活保障对象按照国家和本市有关规定登记实现就业的，可以享受就业扶持政策", "公共就业人才服务机构对符合就业条件的最低生活保障对象，提供职业指导和职业介绍等服务，并免收相关费用"⟩
theorem rule_5d91112b9b8a_24 (e : Evidence) (i : Position) :
    review check_5d91112b9b8a_24 e i = .listed ↔
    e.applies check_5d91112b9b8a_24 i (words check_5d91112b9b8a_24 i) = .yes ∧
    e.fact check_5d91112b9b8a_24 i (words check_5d91112b9b8a_24 i) = .yes :=
  positive_iff check_5d91112b9b8a_24 e i
example : tests check_5d91112b9b8a_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文节选
第三十五条（节选）　区县（自治县）民政部门、乡（镇）人民政府、街道办事处及其工作人员有下列行为之一的，视其情节给予批评教育或者处分；构成犯罪的，依法追究刑事责任：（一）对材料齐备的最低生活保障申请不予受理的；（二）未在规定时间内办结审批手续的；
按引导语核对前两项的归属
-/
def check_5d91112b9b8a_35 : Rule :=
  ⟨"区县（自治县）民政部门、乡（镇）人民政府、街道办事处及其工作人员有下列行为之一的，视其情节给予批评教育或者处分；构成犯罪的，依法追究刑事责任", .member, "对材料齐备的最低生活保障申请不予受理的", "未在规定时间内办结审批手续的"⟩
theorem rule_5d91112b9b8a_35 (e : Evidence) (i : Position) :
    review check_5d91112b9b8a_35 e i = .listed ↔
    e.applies check_5d91112b9b8a_35 i (words check_5d91112b9b8a_35 i) = .yes ∧
    e.fact check_5d91112b9b8a_35 i (words check_5d91112b9b8a_35 i) = .yes :=
  positive_iff check_5d91112b9b8a_35 e i
example : tests check_5d91112b9b8a_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第八十一条（节选）　乡（镇）人民政府、街道办事处、城乡规划主管部门有下列行为之一的，由本级人民政府、上级人民政府或者上级人民政府城乡规划主管部门责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予警告或者记过处分；情节严重的，给予降级或者撤职处分；情节特别严重的，给予开除处分；构成犯罪的，依法追究刑事责任:（一）依法应当组织编制城乡规划而未组织编制，或者委托不具备相应资质等级的编制单位编制城乡规划的；（二）未按照法定权限、依据、程序组织编制、修改城乡规划的；
按引导语核对前两项的归属
-/
def check_be7bfb6ca5d0_81 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处、城乡规划主管部门有下列行为之一的，由本级人民政府、上级人民政府或者上级人民政府城乡规划主管部门责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予警告或者记过处分；情节严重的，给予降级或者撤职处分；情节特别严重的，给予开除处分；构成犯罪的，依法追究刑事责任", .member, "依法应当组织编制城乡规划而未组织编制，或者委托不具备相应资质等级的编制单位编制城乡规划的", "未按照法定权限、依据、程序组织编制、修改城乡规划的"⟩
theorem rule_be7bfb6ca5d0_81 (e : Evidence) (i : Position) :
    review check_be7bfb6ca5d0_81 e i = .listed ↔
    e.applies check_be7bfb6ca5d0_81 i (words check_be7bfb6ca5d0_81 i) = .yes ∧
    e.fact check_be7bfb6ca5d0_81 i (words check_be7bfb6ca5d0_81 i) = .yes :=
  positive_iff check_be7bfb6ca5d0_81 e i
example : tests check_be7bfb6ca5d0_81 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第九十六条（节选）　本条例中下列用语的含义:（一）规划区，是指城市、镇、乡和村的建成区及因城乡建设和发展需要必须实行规划控制的区域。（二）主城区，是指渝中区、大渡口区、江北区、沙坪坝区、九龙坡区、南岸区、北碚区、渝北区和巴南区等九个行政区。
按引导语核对前两项的归属
-/
def check_be7bfb6ca5d0_96 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "规划区，是指城市、镇、乡和村的建成区及因城乡建设和发展需要必须实行规划控制的区域", "主城区，是指渝中区、大渡口区、江北区、沙坪坝区、九龙坡区、南岸区、北碚区、渝北区和巴南区等九个行政区"⟩
theorem rule_be7bfb6ca5d0_96 (e : Evidence) (i : Position) :
    review check_be7bfb6ca5d0_96 e i = .listed ↔
    e.applies check_be7bfb6ca5d0_96 i (words check_be7bfb6ca5d0_96 i) = .yes ∧
    e.fact check_be7bfb6ca5d0_96 i (words check_be7bfb6ca5d0_96 i) = .yes :=
  positive_iff check_be7bfb6ca5d0_96 e i
example : tests check_be7bfb6ca5d0_96 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文节选
第五十七条（节选）　本条例有关用语含义：（一）城市供水用水节水，是指城市供水工程管网覆盖范围内的供水用水节水。（二）阶梯水价，是指居民用水在一定标准基础上，按不同梯次制定的不同用水价格。
按引导语核对前两项的归属
-/
def check_53c41b5a7915_57 : Rule :=
  ⟨"本条例有关用语含义", .member, "城市供水用水节水，是指城市供水工程管网覆盖范围内的供水用水节水", "阶梯水价，是指居民用水在一定标准基础上，按不同梯次制定的不同用水价格"⟩
theorem rule_53c41b5a7915_57 (e : Evidence) (i : Position) :
    review check_53c41b5a7915_57 e i = .listed ↔
    e.applies check_53c41b5a7915_57 i (words check_53c41b5a7915_57 i) = .yes ∧
    e.fact check_53c41b5a7915_57 i (words check_53c41b5a7915_57 i) = .yes :=
  positive_iff check_53c41b5a7915_57 e i
example : tests check_53c41b5a7915_57 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第四十七条（节选）　基层法律服务所有下列行为之一的，由区县（自治县）司法行政部门视其情节给予警告、一万元以下的罚款、停业整顿一个月以上六个月以下的处罚；情节特别严重的，由市司法行政部门吊销基层法律服务所执业证书；有违法所得的，没收违法所得:（一）违反规定接受委托、收取费用的；（二）擅自变更名称、住所、负责人、章程、合伙协议、合伙人的；
按引导语核对前两项的归属
-/
def check_6ddbca4bca15_47 : Rule :=
  ⟨"基层法律服务所有下列行为之一的，由区县（自治县）司法行政部门视其情节给予警告、一万元以下的罚款、停业整顿一个月以上六个月以下的处罚；情节特别严重的，由市司法行政部门吊销基层法律服务所执业证书；有违法所得的，没收违法所得", .member, "违反规定接受委托、收取费用的", "擅自变更名称、住所、负责人、章程、合伙协议、合伙人的"⟩
theorem rule_6ddbca4bca15_47 (e : Evidence) (i : Position) :
    review check_6ddbca4bca15_47 e i = .listed ↔
    e.applies check_6ddbca4bca15_47 i (words check_6ddbca4bca15_47 i) = .yes ∧
    e.fact check_6ddbca4bca15_47 i (words check_6ddbca4bca15_47 i) = .yes :=
  positive_iff check_6ddbca4bca15_47 e i
example : tests check_6ddbca4bca15_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文节选
第二条（节选）　本市行政区域内的下列单位及其职工（依照和参照公务员管理的人员除外），必须依照规定缴纳失业保险费，参加失业保险:（一）各类企业及其职工；（二）事业单位及其职工；
按引导语核对前两项的归属
-/
def check_e06597f54209_2 : Rule :=
  ⟨"本市行政区域内的下列单位及其职工（依照和参照公务员管理的人员除外），必须依照规定缴纳失业保险费，参加失业保险", .member, "各类企业及其职工", "事业单位及其职工"⟩
theorem rule_e06597f54209_2 (e : Evidence) (i : Position) :
    review check_e06597f54209_2 e i = .listed ↔
    e.applies check_e06597f54209_2 i (words check_e06597f54209_2 i) = .yes ∧
    e.fact check_e06597f54209_2 i (words check_e06597f54209_2 i) = .yes :=
  positive_iff check_e06597f54209_2 e i
example : tests check_e06597f54209_2 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文节选
第二十九条（节选）　单位成建制跨统筹地区转移和职工在职期间跨统筹地区转换工作单位，失业人员跨统筹地区流动的，失业保险关系随之转迁，按以下规定办理:（一）单位成建制跨统筹地区转移或职工在职期间跨统筹地区转换工作单位的，失业保险关系应随之转迁。转出前单位及其职工个人缴纳的失业保险费不转移，单位投保地失业保险经办机构应为转出单位或职工开具失业保险关系转迁证明。（二）失业人员流动的，应办理失业保险费用转移手续。
按引导语核对前两项的归属
-/
def check_e06597f54209_29 : Rule :=
  ⟨"单位成建制跨统筹地区转移和职工在职期间跨统筹地区转换工作单位，失业人员跨统筹地区流动的，失业保险关系随之转迁，按以下规定办理", .member, "单位成建制跨统筹地区转移或职工在职期间跨统筹地区转换工作单位的，失业保险关系应随之转迁。转出前单位及其职工个人缴纳的失业保险费不转移，单位投保地失业保险经办机构应为转出单位或职工开具失业保险关系转迁证明", "失业人员流动的，应办理失业保险费用转移手续"⟩
theorem rule_e06597f54209_29 (e : Evidence) (i : Position) :
    review check_e06597f54209_29 e i = .listed ↔
    e.applies check_e06597f54209_29 i (words check_e06597f54209_29 i) = .yes ∧
    e.fact check_e06597f54209_29 i (words check_e06597f54209_29 i) = .yes :=
  positive_iff check_e06597f54209_29 e i
example : tests check_e06597f54209_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第五十四条（节选）　有下列行为之一，情节轻微，由行为人所在单位或其上级主管部门给予批评教育、责令改正或依法给予处分；造成损失的，依法承担民事责任；违反《中华人民共和国治安管理处罚法》的，由公安机关依法给予处罚；构成犯罪的，依法追究刑事责任：（一）妨害妇女依法行使选举权和被选举权的；（二）阻止女性少年儿童接受义务教育的；
按引导语核对前两项的归属
-/
def check_9d665c54bbbc_54 : Rule :=
  ⟨"有下列行为之一，情节轻微，由行为人所在单位或其上级主管部门给予批评教育、责令改正或依法给予处分；造成损失的，依法承担民事责任；违反《中华人民共和国治安管理处罚法》的，由公安机关依法给予处罚；构成犯罪的，依法追究刑事责任", .member, "妨害妇女依法行使选举权和被选举权的", "阻止女性少年儿童接受义务教育的"⟩
theorem rule_9d665c54bbbc_54 (e : Evidence) (i : Position) :
    review check_9d665c54bbbc_54 e i = .listed ↔
    e.applies check_9d665c54bbbc_54 i (words check_9d665c54bbbc_54 i) = .yes ∧
    e.fact check_9d665c54bbbc_54 i (words check_9d665c54bbbc_54 i) = .yes :=
  positive_iff check_9d665c54bbbc_54 e i
example : tests check_9d665c54bbbc_54 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab
原文节选
第十条（节选）　市、区县（自治县）国家农业技术推广机构的职责是：（一）参与制定农业技术推广长远规划和年度计划，并组织实施；（二）负责重大科技成果的推广和先进实用技术的引进；
按引导语核对前两项义务
-/
def check_103868b70616_10 : Rule :=
  ⟨"市、区县（自治县）国家农业技术推广机构的职责是", .must, "参与制定农业技术推广长远规划和年度计划，并组织实施", "负责重大科技成果的推广和先进实用技术的引进"⟩
theorem rule_103868b70616_10 (e : Evidence) (i : Position) :
    review check_103868b70616_10 e i = .fulfilled ↔
    e.applies check_103868b70616_10 i (words check_103868b70616_10 i) = .yes ∧
    e.fact check_103868b70616_10 i (words check_103868b70616_10 i) = .yes :=
  positive_iff check_103868b70616_10 e i
example : tests check_103868b70616_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第十七条（节选）　人大常委会依照法律、法规和国家有关规定，听取和审议下列事项的专项工作报告：（一）法治政府建设、法治宣传教育等工作情况；（二）生态环境状况和生态环境保护目标完成情况，以及发生的重大生态环境事件；
按引导语核对前两项的归属
-/
def check_5da8a2c44507_17 : Rule :=
  ⟨"人大常委会依照法律、法规和国家有关规定，听取和审议下列事项的专项工作报告", .member, "法治政府建设、法治宣传教育等工作情况", "生态环境状况和生态环境保护目标完成情况，以及发生的重大生态环境事件"⟩
theorem rule_5da8a2c44507_17 (e : Evidence) (i : Position) :
    review check_5da8a2c44507_17 e i = .listed ↔
    e.applies check_5da8a2c44507_17 i (words check_5da8a2c44507_17 i) = .yes ∧
    e.fact check_5da8a2c44507_17 i (words check_5da8a2c44507_17 i) = .yes :=
  positive_iff check_5da8a2c44507_17 e i
example : tests check_5da8a2c44507_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第二十三条（节选）　有下列情形之一并造成损害的，赔偿义务机关应当径行作出赔偿决定：（一）对公民采取逮捕措施后，决定撤销案件、不起诉或者判决宣告无罪的；（二）一审判决有罪、二审判决无罪，且受害人被羁押的；
按引导语核对前两项的归属
-/
def check_c9128369c006_23 : Rule :=
  ⟨"有下列情形之一并造成损害的，赔偿义务机关应当径行作出赔偿决定", .member, "对公民采取逮捕措施后，决定撤销案件、不起诉或者判决宣告无罪的", "一审判决有罪、二审判决无罪，且受害人被羁押的"⟩
theorem rule_c9128369c006_23 (e : Evidence) (i : Position) :
    review check_c9128369c006_23 e i = .listed ↔
    e.applies check_c9128369c006_23 i (words check_c9128369c006_23 i) = .yes ∧
    e.fact check_c9128369c006_23 i (words check_c9128369c006_23 i) = .yes :=
  positive_iff check_c9128369c006_23 e i
example : tests check_c9128369c006_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744764a84b063e
原文节选
第二十八条（节选）　自然人、法人或者非法人组织有下列情形之一，造成损害的，依法承担民事责任；违反治安管理规定的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：（一）冒用、滥用、纂改红十字标志和名称的；（二）利用红十字标志和名称牟利的；
按引导语核对前两项的归属
-/
def check_19c49ad7ff09_28 : Rule :=
  ⟨"自然人、法人或者非法人组织有下列情形之一，造成损害的，依法承担民事责任；违反治安管理规定的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任", .member, "冒用、滥用、纂改红十字标志和名称的", "利用红十字标志和名称牟利的"⟩
theorem rule_19c49ad7ff09_28 (e : Evidence) (i : Position) :
    review check_19c49ad7ff09_28 e i = .listed ↔
    e.applies check_19c49ad7ff09_28 i (words check_19c49ad7ff09_28 i) = .yes ∧
    e.fact check_19c49ad7ff09_28 i (words check_19c49ad7ff09_28 i) = .yes :=
  positive_iff check_19c49ad7ff09_28 e i
example : tests check_19c49ad7ff09_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286608f124db
原文节选
第十九条（节选）　举行集会、游行、示威应当遵守下列规定：（一）按照许可的目的、方式、时间、地点、路线和其他事项进行；（二）爱护公共设施和市容环境，不得沿途刻画、涂写和张贴宣传品；
按引导语核对前两项的归属
-/
def check_bdcd4dad9c90_19 : Rule :=
  ⟨"举行集会、游行、示威应当遵守下列规定", .member, "按照许可的目的、方式、时间、地点、路线和其他事项进行", "爱护公共设施和市容环境，不得沿途刻画、涂写和张贴宣传品"⟩
theorem rule_bdcd4dad9c90_19 (e : Evidence) (i : Position) :
    review check_bdcd4dad9c90_19 e i = .listed ↔
    e.applies check_bdcd4dad9c90_19 i (words check_bdcd4dad9c90_19 i) = .yes ∧
    e.fact check_bdcd4dad9c90_19 i (words check_bdcd4dad9c90_19 i) = .yes :=
  positive_iff check_bdcd4dad9c90_19 e i
example : tests check_bdcd4dad9c90_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第二十三条（节选）　居民房屋搬迁，可根据不同情况按下列方式之一进行：（一）依照规划集中统建，实行同结构产权调换，结构和面积价差找补结算；（二）统一规划，限额用地，补偿到户，由居民联户自建；
按引导语核对前两项的归属
-/
def check_540e00300e52_23 : Rule :=
  ⟨"居民房屋搬迁，可根据不同情况按下列方式之一进行", .member, "依照规划集中统建，实行同结构产权调换，结构和面积价差找补结算", "统一规划，限额用地，补偿到户，由居民联户自建"⟩
theorem rule_540e00300e52_23 (e : Evidence) (i : Position) :
    review check_540e00300e52_23 e i = .listed ↔
    e.applies check_540e00300e52_23 i (words check_540e00300e52_23 i) = .yes ∧
    e.fact check_540e00300e52_23 i (words check_540e00300e52_23 i) = .yes :=
  positive_iff check_540e00300e52_23 e i
example : tests check_540e00300e52_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第十四条（节选）　市容环境卫生责任区的责任要求：（一）市容有序，无乱摆摊、乱搭建、乱堆放、乱挂晒、乱张贴、乱涂写、乱刻画等行为；（二）环境整洁，无暴露垃圾、渣土、粪便、污水，无蚊蝇孳生地；
按引导语核对前两项的归属
-/
def check_2d3be3925d68_14 : Rule :=
  ⟨"市容环境卫生责任区的责任要求", .member, "市容有序，无乱摆摊、乱搭建、乱堆放、乱挂晒、乱张贴、乱涂写、乱刻画等行为", "环境整洁，无暴露垃圾、渣土、粪便、污水，无蚊蝇孳生地"⟩
theorem rule_2d3be3925d68_14 (e : Evidence) (i : Position) :
    review check_2d3be3925d68_14 e i = .listed ↔
    e.applies check_2d3be3925d68_14 i (words check_2d3be3925d68_14 i) = .yes ∧
    e.fact check_2d3be3925d68_14 i (words check_2d3be3925d68_14 i) = .yes :=
  positive_iff check_2d3be3925d68_14 e i
example : tests check_2d3be3925d68_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第四十四条（节选）　在城市排水设施及其安全范围内禁止下列活动：（一）损毁、侵占、盗窃排水设施；（二）穿凿、堵塞、擅自接入、改建排水设施；
按引导语核对前两项禁止事项
-/
def check_c13323a40263_44 : Rule :=
  ⟨"在城市排水设施及其安全范围内禁止下列活动", .ban, "损毁、侵占、盗窃排水设施", "穿凿、堵塞、擅自接入、改建排水设施"⟩
theorem rule_c13323a40263_44 (e : Evidence) (i : Position) :
    review check_c13323a40263_44 e i = .prohibited ↔
    e.applies check_c13323a40263_44 i (words check_c13323a40263_44 i) = .yes ∧
    e.fact check_c13323a40263_44 i (words check_c13323a40263_44 i) = .yes :=
  positive_iff check_c13323a40263_44 e i
example : tests check_c13323a40263_44 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第四条（节选）　平安建设的主要工作包括：（一）维护国家政治安全；（二）防范化解社会风险和矛盾纠纷；
按引导语核对前两项的归属
-/
def check_0efdf1de99bd_4 : Rule :=
  ⟨"平安建设的主要工作包括", .member, "维护国家政治安全", "防范化解社会风险和矛盾纠纷"⟩
theorem rule_0efdf1de99bd_4 (e : Evidence) (i : Position) :
    review check_0efdf1de99bd_4 e i = .listed ↔
    e.applies check_0efdf1de99bd_4 i (words check_0efdf1de99bd_4 i) = .yes ∧
    e.fact check_0efdf1de99bd_4 i (words check_0efdf1de99bd_4 i) = .yes :=
  positive_iff check_0efdf1de99bd_4 e i
example : tests check_0efdf1de99bd_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第五十一条（节选）　有下列情况之一的，建设单位应当依法到有关部门申请办理批准手续：（一）需要临时占用规划批准范围以外场地的；（二）可能损坏道路、管线、电力、邮电通信、消防等公共设施及需要占用园林绿地、砍伐树木、迁移古树名木的；
按引导语核对前两项的归属
-/
def check_9502480e74c6_51 : Rule :=
  ⟨"有下列情况之一的，建设单位应当依法到有关部门申请办理批准手续", .member, "需要临时占用规划批准范围以外场地的", "可能损坏道路、管线、电力、邮电通信、消防等公共设施及需要占用园林绿地、砍伐树木、迁移古树名木的"⟩
theorem rule_9502480e74c6_51 (e : Evidence) (i : Position) :
    review check_9502480e74c6_51 e i = .listed ↔
    e.applies check_9502480e74c6_51 i (words check_9502480e74c6_51 i) = .yes ∧
    e.fact check_9502480e74c6_51 i (words check_9502480e74c6_51 i) = .yes :=
  positive_iff check_9502480e74c6_51 e i
example : tests check_9502480e74c6_51 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第十七条（节选）　下列建设工程勘察、设计可以直接发包：（一）本条例第十四条规定以外的其他建设工程勘察、设计。（二）应当招标发包，但单项勘察、设计合同估算价在五十万元以下，且项目总投资额在三千万元以下的建设工程。
按引导语核对前两项的归属
-/
def check_5bd4a108cdc1_17 : Rule :=
  ⟨"下列建设工程勘察、设计可以直接发包", .member, "本条例第十四条规定以外的其他建设工程勘察、设计", "应当招标发包，但单项勘察、设计合同估算价在五十万元以下，且项目总投资额在三千万元以下的建设工程"⟩
theorem rule_5bd4a108cdc1_17 (e : Evidence) (i : Position) :
    review check_5bd4a108cdc1_17 e i = .listed ↔
    e.applies check_5bd4a108cdc1_17 i (words check_5bd4a108cdc1_17 i) = .yes ∧
    e.fact check_5bd4a108cdc1_17 i (words check_5bd4a108cdc1_17 i) = .yes :=
  positive_iff check_5bd4a108cdc1_17 e i
example : tests check_5bd4a108cdc1_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第三十六条（节选）　第三方机构应当依法为用户提供独立、公正、客观、科学的数据安全风险评估服务，对其出具的数据安全风险评估报告负责，不得有下列情形：（一）与委托单位存在利害关系或者有其他可能影响评估结果公正的行为；（二）隐瞒评估活动中发现的数据安全隐患，出具不实、虚假评估报告；
按引导语核对前两项的归属
-/
def check_6bd4072b5580_36 : Rule :=
  ⟨"第三方机构应当依法为用户提供独立、公正、客观、科学的数据安全风险评估服务，对其出具的数据安全风险评估报告负责，不得有下列情形", .member, "与委托单位存在利害关系或者有其他可能影响评估结果公正的行为", "隐瞒评估活动中发现的数据安全隐患，出具不实、虚假评估报告"⟩
theorem rule_6bd4072b5580_36 (e : Evidence) (i : Position) :
    review check_6bd4072b5580_36 e i = .listed ↔
    e.applies check_6bd4072b5580_36 i (words check_6bd4072b5580_36 i) = .yes ∧
    e.fact check_6bd4072b5580_36 i (words check_6bd4072b5580_36 i) = .yes :=
  positive_iff check_6bd4072b5580_36 e i
example : tests check_6bd4072b5580_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第十一条（节选）　维护公共秩序方面，遵守下列行为规范：（一）着装得体，举止文明，不高声喧哗，不说粗话脏话；（二）等候服务依次排队，上下楼梯靠右通行，乘坐电梯先下后上；
按引导语核对前两项的归属
-/
def check_5d1e7e210deb_11 : Rule :=
  ⟨"维护公共秩序方面，遵守下列行为规范", .member, "着装得体，举止文明，不高声喧哗，不说粗话脏话", "等候服务依次排队，上下楼梯靠右通行，乘坐电梯先下后上"⟩
theorem rule_5d1e7e210deb_11 (e : Evidence) (i : Position) :
    review check_5d1e7e210deb_11 e i = .listed ↔
    e.applies check_5d1e7e210deb_11 i (words check_5d1e7e210deb_11 i) = .yes ∧
    e.fact check_5d1e7e210deb_11 i (words check_5d1e7e210deb_11 i) = .yes :=
  positive_iff check_5d1e7e210deb_11 e i
example : tests check_5d1e7e210deb_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第十二条（节选）　维护公共卫生方面，遵守下列行为规范：（一）爱护市容环境，不随地吐痰、便溺，不违规张贴、涂写广告或者随意刻画；（二）遵守控制吸烟规定，不在禁止吸烟的公共场所吸烟；
按引导语核对前两项的归属
-/
def check_5d1e7e210deb_12 : Rule :=
  ⟨"维护公共卫生方面，遵守下列行为规范", .member, "爱护市容环境，不随地吐痰、便溺，不违规张贴、涂写广告或者随意刻画", "遵守控制吸烟规定，不在禁止吸烟的公共场所吸烟"⟩
theorem rule_5d1e7e210deb_12 (e : Evidence) (i : Position) :
    review check_5d1e7e210deb_12 e i = .listed ↔
    e.applies check_5d1e7e210deb_12 i (words check_5d1e7e210deb_12 i) = .yes ∧
    e.fact check_5d1e7e210deb_12 i (words check_5d1e7e210deb_12 i) = .yes :=
  positive_iff check_5d1e7e210deb_12 e i
example : tests check_5d1e7e210deb_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第十三条（节选）　维护社区文明方面，遵守下列行为规范：（一）不违法搭建，不侵占通道和绿地等公共空间；（二）不从建筑物中向外抛掷物品；
按引导语核对前两项的归属
-/
def check_5d1e7e210deb_13 : Rule :=
  ⟨"维护社区文明方面，遵守下列行为规范", .member, "不违法搭建，不侵占通道和绿地等公共空间", "不从建筑物中向外抛掷物品"⟩
theorem rule_5d1e7e210deb_13 (e : Evidence) (i : Position) :
    review check_5d1e7e210deb_13 e i = .listed ↔
    e.applies check_5d1e7e210deb_13 i (words check_5d1e7e210deb_13 i) = .yes ∧
    e.fact check_5d1e7e210deb_13 i (words check_5d1e7e210deb_13 i) = .yes :=
  positive_iff check_5d1e7e210deb_13 e i
example : tests check_5d1e7e210deb_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第十九条（节选）　文明健康生活方式方面，遵守下列行为规范：（一）积极参与生态文明建设活动；（二）低碳生活，优先选择步行或者乘坐公共交通工具出行；
按引导语核对前两项的归属
-/
def check_5d1e7e210deb_19 : Rule :=
  ⟨"文明健康生活方式方面，遵守下列行为规范", .member, "积极参与生态文明建设活动", "低碳生活，优先选择步行或者乘坐公共交通工具出行"⟩
theorem rule_5d1e7e210deb_19 (e : Evidence) (i : Position) :
    review check_5d1e7e210deb_19 e i = .listed ↔
    e.applies check_5d1e7e210deb_19 i (words check_5d1e7e210deb_19 i) = .yes ∧
    e.fact check_5d1e7e210deb_19 i (words check_5d1e7e210deb_19 i) = .yes :=
  positive_iff check_5d1e7e210deb_19 e i
example : tests check_5d1e7e210deb_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第二十三条（节选）　维护家庭文明方面，遵守下列行为规范：（一）孝敬长辈，履行赡养义务，关心照料和看望问候老年人；（二）夫妻互相忠实、尊重、关爱；
按引导语核对前两项的归属
-/
def check_5d1e7e210deb_23 : Rule :=
  ⟨"维护家庭文明方面，遵守下列行为规范", .member, "孝敬长辈，履行赡养义务，关心照料和看望问候老年人", "夫妻互相忠实、尊重、关爱"⟩
theorem rule_5d1e7e210deb_23 (e : Evidence) (i : Position) :
    review check_5d1e7e210deb_23 e i = .listed ↔
    e.applies check_5d1e7e210deb_23 i (words check_5d1e7e210deb_23 i) = .yes ∧
    e.fact check_5d1e7e210deb_23 i (words check_5d1e7e210deb_23 i) = .yes :=
  positive_iff check_5d1e7e210deb_23 e i
example : tests check_5d1e7e210deb_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第五十四条（节选）　本条例中下列用语的含义：（一）规模化供水工程，是指设计日供水一千立方米以上或者设计供水人口一万人以上的村镇供水工程。（二）小型集中供水工程，是指设计日供水大于等于十立方米以上或者设计供水人口一百人以上，但是未达到规模化供水工程标准的村镇供水工程。
按引导语核对前两项的归属
-/
def check_c4c5ea623b58_54 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "规模化供水工程，是指设计日供水一千立方米以上或者设计供水人口一万人以上的村镇供水工程", "小型集中供水工程，是指设计日供水大于等于十立方米以上或者设计供水人口一百人以上，但是未达到规模化供水工程标准的村镇供水工程"⟩
theorem rule_c4c5ea623b58_54 (e : Evidence) (i : Position) :
    review check_c4c5ea623b58_54 e i = .listed ↔
    e.applies check_c4c5ea623b58_54 i (words check_c4c5ea623b58_54 i) = .yes ∧
    e.fact check_c4c5ea623b58_54 i (words check_c4c5ea623b58_54 i) = .yes :=
  positive_iff check_c4c5ea623b58_54 e i
example : tests check_c4c5ea623b58_54 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市查禁赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ed6821e09
原文节选
第十二条（节选）　赌博者有下列行为或情节之一的可以从轻、减轻或者不予处罚：（一）主动向公安机关如实陈述自己的赌博行为，且表示悔改的；（二）检举、揭发他人违法行为，经查证属实的；
按引导语核对前两项的归属
-/
def check_e75967f0f818_12 : Rule :=
  ⟨"赌博者有下列行为或情节之一的可以从轻、减轻或者不予处罚", .member, "主动向公安机关如实陈述自己的赌博行为，且表示悔改的", "检举、揭发他人违法行为，经查证属实的"⟩
theorem rule_e75967f0f818_12 (e : Evidence) (i : Position) :
    review check_e75967f0f818_12 e i = .listed ↔
    e.applies check_e75967f0f818_12 i (words check_e75967f0f818_12 i) = .yes ∧
    e.fact check_e75967f0f818_12 i (words check_e75967f0f818_12 i) = .yes :=
  positive_iff check_e75967f0f818_12 e i
example : tests check_e75967f0f818_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第四十六条（节选）　违反本条例规定，有下列行为之一的，由有关主管部门责令改正；拒不改正的，依法处理：（一）医疗机构出具虚假残疾评定结果的；（二）教育机构拒不接收残疾学生入学，或者在国家规定的录取要求以外附加条件限制残疾学生入学的；
按引导语核对前两项的归属
-/
def check_f2bf49c1e2d0_46 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由有关主管部门责令改正；拒不改正的，依法处理", .member, "医疗机构出具虚假残疾评定结果的", "教育机构拒不接收残疾学生入学，或者在国家规定的录取要求以外附加条件限制残疾学生入学的"⟩
theorem rule_f2bf49c1e2d0_46 (e : Evidence) (i : Position) :
    review check_f2bf49c1e2d0_46 e i = .listed ↔
    e.applies check_f2bf49c1e2d0_46 i (words check_f2bf49c1e2d0_46 i) = .yes ∧
    e.fact check_f2bf49c1e2d0_46 i (words check_f2bf49c1e2d0_46 i) = .yes :=
  positive_iff check_f2bf49c1e2d0_46 e i
example : tests check_f2bf49c1e2d0_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第五十一条（节选）　本条例中下列用语的含义：（一）工（农）疗机构，是指集劳动和康复为一体，组织精神、智力等残疾人员参加适当生产劳动与训练、开展生活与职业技能训练和实施康复治疗的集中安置残疾人机构，包括精神病院附设的康复车间、企业附设的工疗车间、基层政府和组织兴办的工疗或者家疗站等。（二）辅助性就业工场，是指除福利企业、盲人按摩机构、工疗或者农疗机构以外的，集中安置残疾人的托养服务工场、职业康复工场等。
按引导语核对前两项的归属
-/
def check_f2bf49c1e2d0_51 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "工（农）疗机构，是指集劳动和康复为一体，组织精神、智力等残疾人员参加适当生产劳动与训练、开展生活与职业技能训练和实施康复治疗的集中安置残疾人机构，包括精神病院附设的康复车间、企业附设的工疗车间、基层政府和组织兴办的工疗或者家疗站等", "辅助性就业工场，是指除福利企业、盲人按摩机构、工疗或者农疗机构以外的，集中安置残疾人的托养服务工场、职业康复工场等"⟩
theorem rule_f2bf49c1e2d0_51 (e : Evidence) (i : Position) :
    review check_f2bf49c1e2d0_51 e i = .listed ↔
    e.applies check_f2bf49c1e2d0_51 i (words check_f2bf49c1e2d0_51 i) = .yes ∧
    e.fact check_f2bf49c1e2d0_51 i (words check_f2bf49c1e2d0_51 i) = .yes :=
  positive_iff check_f2bf49c1e2d0_51 e i
example : tests check_f2bf49c1e2d0_51 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第五十九条（节选）　本条例中下列用语的含义：（一）民用航空，包括运输航空和通用航空。运输航空，是指公共航空运输企业使用民用航空器运送旅客、货物、行李或者邮件，进行经营性客货运输的航空活动。通用航空，是指使用民用航空器从事公共航空运输以外的民用航空活动，包括从事工业、农业、林业、渔业和建筑业的作业飞行以及医疗卫生、抢险救灾、气象探测、海洋监测、科学实验、教育训练、文化体育等方面的飞行活动。（二）民用机场，是指专供民用航空器起飞、降落、滑行、停放以及进行其他活动使用的划定区域，以及附属的建筑物、装置和设施。民用机场包括运输机场和通用机场。运输机场，是指为从事旅客、货物运输等公共航空运输活动的民用航空器提供起飞、降落等服务的机场。通用机场，是指为从事工业、农业、林业、渔业和建筑业的作业飞行，以及医疗卫生、抢险救灾、气象探测、海洋监测、科学实验、教育训练、文化体育等飞行活动的民用航空器提供起飞、降落等服务的机场。
按引导语核对前两项的归属
-/
def check_aeaff8dfa986_59 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "民用航空，包括运输航空和通用航空。运输航空，是指公共航空运输企业使用民用航空器运送旅客、货物、行李或者邮件，进行经营性客货运输的航空活动。通用航空，是指使用民用航空器从事公共航空运输以外的民用航空活动，包括从事工业、农业、林业、渔业和建筑业的作业飞行以及医疗卫生、抢险救灾、气象探测、海洋监测、科学实验、教育训练、文化体育等方面的飞行活动", "民用机场，是指专供民用航空器起飞、降落、滑行、停放以及进行其他活动使用的划定区域，以及附属的建筑物、装置和设施。民用机场包括运输机场和通用机场。运输机场，是指为从事旅客、货物运输等公共航空运输活动的民用航空器提供起飞、降落等服务的机场。通用机场，是指为从事工业、农业、林业、渔业和建筑业的作业飞行，以及医疗卫生、抢险救灾、气象探测、海洋监测、科学实验、教育训练、文化体育等飞行活动的民用航空器提供起飞、降落等服务的机场"⟩
theorem rule_aeaff8dfa986_59 (e : Evidence) (i : Position) :
    review check_aeaff8dfa986_59 e i = .listed ↔
    e.applies check_aeaff8dfa986_59 i (words check_aeaff8dfa986_59 i) = .yes ∧
    e.fact check_aeaff8dfa986_59 i (words check_aeaff8dfa986_59 i) = .yes :=
  positive_iff check_aeaff8dfa986_59 e i
example : tests check_aeaff8dfa986_59 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第十五条（节选）　除法律、行政法规另有规定外，政府采购的采购人、采购代理机构以及依法必须进行招标的项目的招标人，应当及时、有效、完整发布或者提供采购项目信息和招标信息，不得实施下列行为：（一）限定供应商、投标人的所有制形式、组织形式、股权结构或者注册地；（二）限定保证金形式，或者指定出具保函、保单的金融机构、担保机构、保险机构等；
按引导语核对前两项的归属
-/
def check_b9136bcbbbc2_15 : Rule :=
  ⟨"除法律、行政法规另有规定外，政府采购的采购人、采购代理机构以及依法必须进行招标的项目的招标人，应当及时、有效、完整发布或者提供采购项目信息和招标信息，不得实施下列行为", .member, "限定供应商、投标人的所有制形式、组织形式、股权结构或者注册地", "限定保证金形式，或者指定出具保函、保单的金融机构、担保机构、保险机构等"⟩
theorem rule_b9136bcbbbc2_15 (e : Evidence) (i : Position) :
    review check_b9136bcbbbc2_15 e i = .listed ↔
    e.applies check_b9136bcbbbc2_15 i (words check_b9136bcbbbc2_15 i) = .yes ∧
    e.fact check_b9136bcbbbc2_15 i (words check_b9136bcbbbc2_15 i) = .yes :=
  positive_iff check_b9136bcbbbc2_15 e i
example : tests check_b9136bcbbbc2_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第四十四条（节选）　船舶、浮动设施有下列危及水上交通安全行为的，可以禁止其离港、责令驶向或者移至指定地点接受处理；对拒不执行者，可以采取拖移、卸载、解除动力、暂扣等紧急措施：（一）超额、超载、超速、超时、超越航线航行的；（二）在封航、封渡水位航行的；
按引导语核对前两项的归属
-/
def check_9ab1719119f5_44 : Rule :=
  ⟨"船舶、浮动设施有下列危及水上交通安全行为的，可以禁止其离港、责令驶向或者移至指定地点接受处理；对拒不执行者，可以采取拖移、卸载、解除动力、暂扣等紧急措施", .member, "超额、超载、超速、超时、超越航线航行的", "在封航、封渡水位航行的"⟩
theorem rule_9ab1719119f5_44 (e : Evidence) (i : Position) :
    review check_9ab1719119f5_44 e i = .listed ↔
    e.applies check_9ab1719119f5_44 i (words check_9ab1719119f5_44 i) = .yes ∧
    e.fact check_9ab1719119f5_44 i (words check_9ab1719119f5_44 i) = .yes :=
  positive_iff check_9ab1719119f5_44 e i
example : tests check_9ab1719119f5_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文节选
第四十二条（节选）　本条例中下列用语的含义：（一）水域企事业单位，是指在本条例规定的水域范围内从事生产、经营等活动的企业事业单位。（二）船舶，是指各类排水或者非排水的船、艇、筏、水上飞行器、潜水器、移动式平台以及其他水上移动装置。
按引导语核对前两项的归属
-/
def check_52985f94780a_42 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "水域企事业单位，是指在本条例规定的水域范围内从事生产、经营等活动的企业事业单位", "船舶，是指各类排水或者非排水的船、艇、筏、水上飞行器、潜水器、移动式平台以及其他水上移动装置"⟩
theorem rule_52985f94780a_42 (e : Evidence) (i : Position) :
    review check_52985f94780a_42 e i = .listed ↔
    e.applies check_52985f94780a_42 i (words check_52985f94780a_42 i) = .yes ∧
    e.fact check_52985f94780a_42 i (words check_52985f94780a_42 i) = .yes :=
  positive_iff check_52985f94780a_42 e i
example : tests check_52985f94780a_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第六十九条（节选）　本条例下列用语的含义：（一）动物源性饲料，是指以动物或者动物副产品为原料，经工业化加工、制作的单一饲料。（二）重要支流，是指重庆境内除长江干流外，流域面积在一千平方公里以上的河流。
按引导语核对前两项的归属
-/
def check_a2ce1adef102_69 : Rule :=
  ⟨"本条例下列用语的含义", .member, "动物源性饲料，是指以动物或者动物副产品为原料，经工业化加工、制作的单一饲料", "重要支流，是指重庆境内除长江干流外，流域面积在一千平方公里以上的河流"⟩
theorem rule_a2ce1adef102_69 (e : Evidence) (i : Position) :
    review check_a2ce1adef102_69 e i = .listed ↔
    e.applies check_a2ce1adef102_69 i (words check_a2ce1adef102_69 i) = .yes ∧
    e.fact check_a2ce1adef102_69 i (words check_a2ce1adef102_69 i) = .yes :=
  positive_iff check_a2ce1adef102_69 e i
example : tests check_a2ce1adef102_69 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文节选
第三十五条（节选）　载客十二人以下客运船舶运输经营者应当在营运前持下列材料向交通运输主管部门申请许可：（一）法人身份证明；（二）安全管理制度；
按引导语核对前两项的归属
-/
def check_fe14586dbbc0_35 : Rule :=
  ⟨"载客十二人以下客运船舶运输经营者应当在营运前持下列材料向交通运输主管部门申请许可", .member, "法人身份证明", "安全管理制度"⟩
theorem rule_fe14586dbbc0_35 (e : Evidence) (i : Position) :
    review check_fe14586dbbc0_35 e i = .listed ↔
    e.applies check_fe14586dbbc0_35 i (words check_fe14586dbbc0_35 i) = .yes ∧
    e.fact check_fe14586dbbc0_35 i (words check_fe14586dbbc0_35 i) = .yes :=
  positive_iff check_fe14586dbbc0_35 e i
example : tests check_fe14586dbbc0_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第十七条（节选）　经营者提供商品或者服务，不得有下列欺诈行为：（一）利用他人进行欺骗性的诱导；（二）作虚假的现场演示和说明；
按引导语核对前两项禁止事项
-/
def check_04601ef9c3f2_17 : Rule :=
  ⟨"经营者提供商品或者服务，不得有下列欺诈行为", .ban, "利用他人进行欺骗性的诱导", "作虚假的现场演示和说明"⟩
theorem rule_04601ef9c3f2_17 (e : Evidence) (i : Position) :
    review check_04601ef9c3f2_17 e i = .prohibited ↔
    e.applies check_04601ef9c3f2_17 i (words check_04601ef9c3f2_17 i) = .yes ∧
    e.fact check_04601ef9c3f2_17 i (words check_04601ef9c3f2_17 i) = .yes :=
  positive_iff check_04601ef9c3f2_17 e i
example : tests check_04601ef9c3f2_17 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《重庆市涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24
原文节选
第二十六条（节选）　有下列情形之一的，复核机构可以不予受理：（一）国家价格认定机构已经作出最终复核的；（二）已经结案且未启动其他法定程序的；
按引导语核对前两项的归属
-/
def check_8bf2674a0b5d_26 : Rule :=
  ⟨"有下列情形之一的，复核机构可以不予受理", .member, "国家价格认定机构已经作出最终复核的", "已经结案且未启动其他法定程序的"⟩
theorem rule_8bf2674a0b5d_26 (e : Evidence) (i : Position) :
    review check_8bf2674a0b5d_26 e i = .listed ↔
    e.applies check_8bf2674a0b5d_26 i (words check_8bf2674a0b5d_26 i) = .yes ∧
    e.fact check_8bf2674a0b5d_26 i (words check_8bf2674a0b5d_26 i) = .yes :=
  positive_iff check_8bf2674a0b5d_26 e i
example : tests check_8bf2674a0b5d_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文节选
第三十九条（节选）　本条例有关用语的解释：（一）液化气储配站，是兼有液化气储存站和充装站（灌装站）两者全部功能的站场。（二）液化气瓶装供应站（点），是指储存、销售瓶装液化气的场所。
按引导语核对前两项的归属
-/
def check_cd55c1200222_39 : Rule :=
  ⟨"本条例有关用语的解释", .member, "液化气储配站，是兼有液化气储存站和充装站（灌装站）两者全部功能的站场", "液化气瓶装供应站（点），是指储存、销售瓶装液化气的场所"⟩
theorem rule_cd55c1200222_39 (e : Evidence) (i : Position) :
    review check_cd55c1200222_39 e i = .listed ↔
    e.applies check_cd55c1200222_39 i (words check_cd55c1200222_39 i) = .yes ∧
    e.fact check_cd55c1200222_39 i (words check_cd55c1200222_39 i) = .yes :=
  positive_iff check_cd55c1200222_39 e i
example : tests check_cd55c1200222_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文节选
第二十四条（节选）　有下外情形之一的，为无烟草专卖品准运证运输烟草专卖品的行为：（一）重复使用烟草专卖品准运证的；（二）使用过期、涂改、复印、变造、伪造的烟草专卖品准运证的；
按引导语核对前两项的归属
-/
def check_a833291cc530_24 : Rule :=
  ⟨"有下外情形之一的，为无烟草专卖品准运证运输烟草专卖品的行为", .member, "重复使用烟草专卖品准运证的", "使用过期、涂改、复印、变造、伪造的烟草专卖品准运证的"⟩
theorem rule_a833291cc530_24 (e : Evidence) (i : Position) :
    review check_a833291cc530_24 e i = .listed ↔
    e.applies check_a833291cc530_24 i (words check_a833291cc530_24 i) = .yes ∧
    e.fact check_a833291cc530_24 i (words check_a833291cc530_24 i) = .yes :=
  positive_iff check_a833291cc530_24 e i
example : tests check_a833291cc530_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第六十条（节选）　物业服务企业不得有下列行为：（一）违反物业服务合同约定降低物业服务标准。（二）擅自提高物业服务收费标准。
按引导语核对前两项禁止事项
-/
def check_53b44a05d5c7_60 : Rule :=
  ⟨"物业服务企业不得有下列行为", .ban, "违反物业服务合同约定降低物业服务标准", "擅自提高物业服务收费标准"⟩
theorem rule_53b44a05d5c7_60 (e : Evidence) (i : Position) :
    review check_53b44a05d5c7_60 e i = .prohibited ↔
    e.applies check_53b44a05d5c7_60 i (words check_53b44a05d5c7_60 i) = .yes ∧
    e.fact check_53b44a05d5c7_60 i (words check_53b44a05d5c7_60 i) = .yes :=
  positive_iff check_53b44a05d5c7_60 e i
example : tests check_53b44a05d5c7_60 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第一百一十条（节选）　本条例下列用语的含义：（一）物业，是指房屋及配套的设施设备和相关场地。（二）业主，是指房地产权证载明或者其他法定文件确定的物业所有权人。
按引导语核对前两项的归属
-/
def check_53b44a05d5c7_110 : Rule :=
  ⟨"本条例下列用语的含义", .member, "物业，是指房屋及配套的设施设备和相关场地", "业主，是指房地产权证载明或者其他法定文件确定的物业所有权人"⟩
theorem rule_53b44a05d5c7_110 (e : Evidence) (i : Position) :
    review check_53b44a05d5c7_110 e i = .listed ↔
    e.applies check_53b44a05d5c7_110 i (words check_53b44a05d5c7_110 i) = .yes ∧
    e.fact check_53b44a05d5c7_110 i (words check_53b44a05d5c7_110 i) = .yes :=
  positive_iff check_53b44a05d5c7_110 e i
example : tests check_53b44a05d5c7_110 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第十五条（节选）　特种设备使用单位按照下列规定确定：（一）新安装未移交所有权人的，项目建设单位是使用单位。（二）自行管理的，所有权人是使用单位。
按引导语核对前两项的归属
-/
def check_27101f8a98b3_15 : Rule :=
  ⟨"特种设备使用单位按照下列规定确定", .member, "新安装未移交所有权人的，项目建设单位是使用单位", "自行管理的，所有权人是使用单位"⟩
theorem rule_27101f8a98b3_15 (e : Evidence) (i : Position) :
    review check_27101f8a98b3_15 e i = .listed ↔
    e.applies check_27101f8a98b3_15 i (words check_27101f8a98b3_15 i) = .yes ∧
    e.fact check_27101f8a98b3_15 i (words check_27101f8a98b3_15 i) = .yes :=
  positive_iff check_27101f8a98b3_15 e i
example : tests check_27101f8a98b3_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第十八条（节选）　特种设备出厂资料灭失或者部分灭失的，特种设备使用单位可以通过下列途径之一补齐相关资料：（一）由原制造单位补齐相关资料；（二）由取得生产许可证的制造单位进行改造、修理，补齐相关资料并经检验合格。
按引导语核对前两项的归属
-/
def check_27101f8a98b3_18 : Rule :=
  ⟨"特种设备出厂资料灭失或者部分灭失的，特种设备使用单位可以通过下列途径之一补齐相关资料", .member, "由原制造单位补齐相关资料", "由取得生产许可证的制造单位进行改造、修理，补齐相关资料并经检验合格"⟩
theorem rule_27101f8a98b3_18 (e : Evidence) (i : Position) :
    review check_27101f8a98b3_18 e i = .listed ↔
    e.applies check_27101f8a98b3_18 i (words check_27101f8a98b3_18 i) = .yes ∧
    e.fact check_27101f8a98b3_18 i (words check_27101f8a98b3_18 i) = .yes :=
  positive_iff check_27101f8a98b3_18 e i
example : tests check_27101f8a98b3_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第九十六条（节选）　企业事业单位和其他生产经营者有下列行为之一，受到罚款处罚，被责令改正的，依法作出处罚决定的生态环境主管部门应当组织复查，发现其继续实施该违法行为、拒不改正或者拒绝、阻挠复查的，可以自责令改正之日的次日起，按照原罚款数额按日连续处罚，并及时采取措施制止违法行为：（一）超过国家或者本市规定的污染物排放标准，或者超过重点污染物排放总量控制指标排放污染物的；（二）通过逃避监管的方式排放污染物的；
按引导语核对前两项的归属
-/
def check_35b3ceb95a12_96 : Rule :=
  ⟨"企业事业单位和其他生产经营者有下列行为之一，受到罚款处罚，被责令改正的，依法作出处罚决定的生态环境主管部门应当组织复查，发现其继续实施该违法行为、拒不改正或者拒绝、阻挠复查的，可以自责令改正之日的次日起，按照原罚款数额按日连续处罚，并及时采取措施制止违法行为", .member, "超过国家或者本市规定的污染物排放标准，或者超过重点污染物排放总量控制指标排放污染物的", "通过逃避监管的方式排放污染物的"⟩
theorem rule_35b3ceb95a12_96 (e : Evidence) (i : Position) :
    review check_35b3ceb95a12_96 e i = .listed ↔
    e.applies check_35b3ceb95a12_96 i (words check_35b3ceb95a12_96 i) = .yes ∧
    e.fact check_35b3ceb95a12_96 i (words check_35b3ceb95a12_96 i) = .yes :=
  positive_iff check_35b3ceb95a12_96 e i
example : tests check_35b3ceb95a12_96 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市生态文明宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c5519501179b
原文节选
第二十九条（节选）　市、区县（自治县）人民政府应当采取措施，鼓励、引导、支持下列单位或者场所发挥生态文明宣传教育功能，保障生态文明宣传教育活动常态化开展：（一）科技馆、文化馆、博物馆、图书馆、动植物园、公园等；（二）自然保护地依法可以对外开放的区域等；
按引导语核对前两项的归属
-/
def check_37dd5b3ab33a_29 : Rule :=
  ⟨"市、区县（自治县）人民政府应当采取措施，鼓励、引导、支持下列单位或者场所发挥生态文明宣传教育功能，保障生态文明宣传教育活动常态化开展", .member, "科技馆、文化馆、博物馆、图书馆、动植物园、公园等", "自然保护地依法可以对外开放的区域等"⟩
theorem rule_37dd5b3ab33a_29 (e : Evidence) (i : Position) :
    review check_37dd5b3ab33a_29 e i = .listed ↔
    e.applies check_37dd5b3ab33a_29 i (words check_37dd5b3ab33a_29 i) = .yes ∧
    e.fact check_37dd5b3ab33a_29 i (words check_37dd5b3ab33a_29 i) = .yes :=
  positive_iff check_37dd5b3ab33a_29 e i
example : tests check_37dd5b3ab33a_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第三十四条（节选）　生活垃圾应当按照下列要求进行分类收集、运输：（一）对可回收物、有害垃圾实行预约或者定期收集、运输。（二）对厨余垃圾实行每日定时定点收集、运输。
按引导语核对前两项的归属
-/
def check_087a2ec4ec71_34 : Rule :=
  ⟨"生活垃圾应当按照下列要求进行分类收集、运输", .member, "对可回收物、有害垃圾实行预约或者定期收集、运输", "对厨余垃圾实行每日定时定点收集、运输"⟩
theorem rule_087a2ec4ec71_34 (e : Evidence) (i : Position) :
    review check_087a2ec4ec71_34 e i = .listed ↔
    e.applies check_087a2ec4ec71_34 i (words check_087a2ec4ec71_34 i) = .yes ∧
    e.fact check_087a2ec4ec71_34 i (words check_087a2ec4ec71_34 i) = .yes :=
  positive_iff check_087a2ec4ec71_34 e i
example : tests check_087a2ec4ec71_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第二十三条（节选）　开采下列矿产资源，由区县（自治县）规划自然资源主管部门审批，颁发采矿许可证：（一）用作普通建筑材料的砂、石、粘土；（二）储量规模为小型的矿产资源，但是，应当由上级规划自然资源主管部门审批的除外。
按引导语核对前两项的归属
-/
def check_6a8481b08d26_23 : Rule :=
  ⟨"开采下列矿产资源，由区县（自治县）规划自然资源主管部门审批，颁发采矿许可证", .member, "用作普通建筑材料的砂、石、粘土", "储量规模为小型的矿产资源，但是，应当由上级规划自然资源主管部门审批的除外"⟩
theorem rule_6a8481b08d26_23 (e : Evidence) (i : Position) :
    review check_6a8481b08d26_23 e i = .listed ↔
    e.applies check_6a8481b08d26_23 i (words check_6a8481b08d26_23 i) = .yes ∧
    e.fact check_6a8481b08d26_23 i (words check_6a8481b08d26_23 i) = .yes :=
  positive_iff check_6a8481b08d26_23 e i
example : tests check_6a8481b08d26_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第二十一条（节选）　公共信用信息提供单位在记录信用主体违反法定义务、不履行约定义务、不践行承诺的信息时，应当依据下列文书：（一）生效的司法裁判文书和仲裁文书；（二）生效的行政处罚和行政裁决等行政行为决定文书；
按引导语核对前两项的归属
-/
def check_380fb232551f_21 : Rule :=
  ⟨"公共信用信息提供单位在记录信用主体违反法定义务、不履行约定义务、不践行承诺的信息时，应当依据下列文书", .member, "生效的司法裁判文书和仲裁文书", "生效的行政处罚和行政裁决等行政行为决定文书"⟩
theorem rule_380fb232551f_21 (e : Evidence) (i : Position) :
    review check_380fb232551f_21 e i = .listed ↔
    e.applies check_380fb232551f_21 i (words check_380fb232551f_21 i) = .yes ∧
    e.fact check_380fb232551f_21 i (words check_380fb232551f_21 i) = .yes :=
  positive_iff check_380fb232551f_21 e i
example : tests check_380fb232551f_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第三十一条（节选）　市、区县（自治县）有关部门和单位在法定权限范围内，可以对信用良好的信用主体采取与其守信行为、社会贡献程度相适应的以下激励措施，并向社会公布：（一）在行政许可、资质等级评定中，给予优先办理、简化程序等便利服务措施；（二）在日常监督管理和专项检查中，优化检查频次；
按引导语核对前两项的归属
-/
def check_380fb232551f_31 : Rule :=
  ⟨"市、区县（自治县）有关部门和单位在法定权限范围内，可以对信用良好的信用主体采取与其守信行为、社会贡献程度相适应的以下激励措施，并向社会公布", .member, "在行政许可、资质等级评定中，给予优先办理、简化程序等便利服务措施", "在日常监督管理和专项检查中，优化检查频次"⟩
theorem rule_380fb232551f_31 (e : Evidence) (i : Position) :
    review check_380fb232551f_31 e i = .listed ↔
    e.applies check_380fb232551f_31 i (words check_380fb232551f_31 i) = .yes ∧
    e.fact check_380fb232551f_31 i (words check_380fb232551f_31 i) = .yes :=
  positive_iff check_380fb232551f_31 e i
example : tests check_380fb232551f_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第三十六条（节选）　设定失信惩戒措施应当遵循关联、比例的原则，限制在下列范围内：（一）约谈；（二）在实施行政许可等工作中，列为重点审查对象，不适用告知承诺等便利服务措施；
按引导语核对前两项的归属
-/
def check_380fb232551f_36 : Rule :=
  ⟨"设定失信惩戒措施应当遵循关联、比例的原则，限制在下列范围内", .member, "约谈", "在实施行政许可等工作中，列为重点审查对象，不适用告知承诺等便利服务措施"⟩
theorem rule_380fb232551f_36 (e : Evidence) (i : Position) :
    review check_380fb232551f_36 e i = .listed ↔
    e.applies check_380fb232551f_36 i (words check_380fb232551f_36 i) = .yes ∧
    e.fact check_380fb232551f_36 i (words check_380fb232551f_36 i) = .yes :=
  positive_iff check_380fb232551f_36 e i
example : tests check_380fb232551f_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b22c729a5
原文节选
第十三条（节选）　科协经费来源：（一）同级人民政府拨给的经费；（二）国内外法人、个人或其他组织的资助、捐赠；
按引导语核对前两项的归属
-/
def check_0f5af2aa51fa_13 : Rule :=
  ⟨"科协经费来源", .member, "同级人民政府拨给的经费", "国内外法人、个人或其他组织的资助、捐赠"⟩
theorem rule_0f5af2aa51fa_13 (e : Evidence) (i : Position) :
    review check_0f5af2aa51fa_13 e i = .listed ↔
    e.applies check_0f5af2aa51fa_13 i (words check_0f5af2aa51fa_13 i) = .yes ∧
    e.fact check_0f5af2aa51fa_13 i (words check_0f5af2aa51fa_13 i) = .yes :=
  positive_iff check_0f5af2aa51fa_13 e i
example : tests check_0f5af2aa51fa_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第五十五条（节选）　财政性科学技术资金应当主要用于支持下列事项：（一）科技研发；（二）科技成果转移转化；
按引导语核对前两项的归属
-/
def check_5d8cb914bc4c_55 : Rule :=
  ⟨"财政性科学技术资金应当主要用于支持下列事项", .member, "科技研发", "科技成果转移转化"⟩
theorem rule_5d8cb914bc4c_55 (e : Evidence) (i : Position) :
    review check_5d8cb914bc4c_55 e i = .listed ↔
    e.applies check_5d8cb914bc4c_55 i (words check_5d8cb914bc4c_55 i) = .yes ∧
    e.fact check_5d8cb914bc4c_55 i (words check_5d8cb914bc4c_55 i) = .yes :=
  positive_iff check_5d8cb914bc4c_55 e i
example : tests check_5d8cb914bc4c_55 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第六十一条（节选）　市、区县（自治县）人民政府有关部门应当按照国家和本市有关规定，做好下列灾后恢复重建工作：（一）发展改革部门协调编制恢复重建规划；（二）财政部门做好恢复重建资金的保障工作；
按引导语核对前两项的归属
-/
def check_423c1931157d_61 : Rule :=
  ⟨"市、区县（自治县）人民政府有关部门应当按照国家和本市有关规定，做好下列灾后恢复重建工作", .member, "发展改革部门协调编制恢复重建规划", "财政部门做好恢复重建资金的保障工作"⟩
theorem rule_423c1931157d_61 (e : Evidence) (i : Position) :
    review check_423c1931157d_61 e i = .listed ↔
    e.applies check_423c1931157d_61 i (words check_423c1931157d_61 i) = .yes ∧
    e.fact check_423c1931157d_61 i (words check_423c1931157d_61 i) = .yes :=
  positive_iff check_423c1931157d_61 e i
example : tests check_423c1931157d_61 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190489e7f5c520a
原文节选
第二十九条（节选）　违反本条例的规定，有下列行为之一的，由所在单位或者上一级主管部门给予行政处分；构成犯罪的，依法追究刑事责任：（一）违法制定城市园林绿化用地面积规划指标，经劝阻无效造成不良后果的；（二）对责任区内盗伐滥伐林木、破坏园林绿化、破坏草场事件制止不力的；
按引导语核对前两项的归属
-/
def check_6a51f6bb66ea_29 : Rule :=
  ⟨"违反本条例的规定，有下列行为之一的，由所在单位或者上一级主管部门给予行政处分；构成犯罪的，依法追究刑事责任", .member, "违法制定城市园林绿化用地面积规划指标，经劝阻无效造成不良后果的", "对责任区内盗伐滥伐林木、破坏园林绿化、破坏草场事件制止不力的"⟩
theorem rule_6a51f6bb66ea_29 (e : Evidence) (i : Position) :
    review check_6a51f6bb66ea_29 e i = .listed ↔
    e.applies check_6a51f6bb66ea_29 i (words check_6a51f6bb66ea_29 i) = .yes ∧
    e.fact check_6a51f6bb66ea_29 i (words check_6a51f6bb66ea_29 i) = .yes :=
  positive_iff check_6a51f6bb66ea_29 e i
example : tests check_6a51f6bb66ea_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文节选
第三十五条（节选）　除国有企业、集体企业及其控股企业以外的其他企业、个体经济组织、民办非企业单位，应当经职工（代表）大会或者其他与本单位相适应的民主管理形式，通报、协商或者提请通过下列事项：（一）通报单位的生产经营状况，发展规划，职工培训计划，企业辞退、处分职工的情况及理由；（二）报告集体合同的履行情况、社会保险费的缴纳情况、住房公积金的缴存情况、职工福利基金的使用情况等涉及职工利益的重大事项，接受职工的监督；
按引导语核对前两项的归属
-/
def check_a8a6f7291199_35 : Rule :=
  ⟨"除国有企业、集体企业及其控股企业以外的其他企业、个体经济组织、民办非企业单位，应当经职工（代表）大会或者其他与本单位相适应的民主管理形式，通报、协商或者提请通过下列事项", .member, "通报单位的生产经营状况，发展规划，职工培训计划，企业辞退、处分职工的情况及理由", "报告集体合同的履行情况、社会保险费的缴纳情况、住房公积金的缴存情况、职工福利基金的使用情况等涉及职工利益的重大事项，接受职工的监督"⟩
theorem rule_a8a6f7291199_35 (e : Evidence) (i : Position) :
    review check_a8a6f7291199_35 e i = .listed ↔
    e.applies check_a8a6f7291199_35 i (words check_a8a6f7291199_35 i) = .yes ∧
    e.fact check_a8a6f7291199_35 i (words check_a8a6f7291199_35 i) = .yes :=
  positive_iff check_a8a6f7291199_35 e i
example : tests check_a8a6f7291199_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文节选
第四十八条（节选）　违反本条例第八条规定，用人单位未与职工续签劳动合同的，依以下情形处理：（一）超过一个月不满一年未与职工续签劳动合同的，自合同期满后第一日起满一个月的次日至满一年的前一日应当依照劳动合同法第八十二条的规定向职工每月支付两倍的工资，并与职工补订书面劳动合同；（二）超过一年未与职工订立书面劳动合同的，自用工之日起满一个月的次日至满一年的前一日应当依照劳动合同法第八十二条的规定向职工每月支付两倍的工资，并视为自合同期满之日起满一年的当日与职工已订立无固定期限劳动合同。
按引导语核对前两项的归属
-/
def check_a8a6f7291199_48 : Rule :=
  ⟨"违反本条例第八条规定，用人单位未与职工续签劳动合同的，依以下情形处理", .member, "超过一个月不满一年未与职工续签劳动合同的，自合同期满后第一日起满一个月的次日至满一年的前一日应当依照劳动合同法第八十二条的规定向职工每月支付两倍的工资，并与职工补订书面劳动合同", "超过一年未与职工订立书面劳动合同的，自用工之日起满一个月的次日至满一年的前一日应当依照劳动合同法第八十二条的规定向职工每月支付两倍的工资，并视为自合同期满之日起满一年的当日与职工已订立无固定期限劳动合同"⟩
theorem rule_a8a6f7291199_48 (e : Evidence) (i : Position) :
    review check_a8a6f7291199_48 e i = .listed ↔
    e.applies check_a8a6f7291199_48 i (words check_a8a6f7291199_48 i) = .yes ∧
    e.fact check_a8a6f7291199_48 i (words check_a8a6f7291199_48 i) = .yes :=
  positive_iff check_a8a6f7291199_48 e i
example : tests check_a8a6f7291199_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市自然灾害避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff46b646e51e2
原文节选
第二十九条（节选）　有关单位或者个人有下列情形之一，违反治安管理规定的，由公安机关依照《中华人民共和国治安管理处罚法》给予处罚；构成犯罪的，依法追究刑事责任：（一）殴打、故意伤害避险转移工作人员的；（二）谎报灾情或者故意散布灾情谣言的；
按引导语核对前两项的归属
-/
def check_7204e72cd1df_29 : Rule :=
  ⟨"有关单位或者个人有下列情形之一，违反治安管理规定的，由公安机关依照《中华人民共和国治安管理处罚法》给予处罚；构成犯罪的，依法追究刑事责任", .member, "殴打、故意伤害避险转移工作人员的", "谎报灾情或者故意散布灾情谣言的"⟩
theorem rule_7204e72cd1df_29 (e : Evidence) (i : Position) :
    review check_7204e72cd1df_29 e i = .listed ↔
    e.applies check_7204e72cd1df_29 i (words check_7204e72cd1df_29 i) = .yes ∧
    e.fact check_7204e72cd1df_29 i (words check_7204e72cd1df_29 i) = .yes :=
  positive_iff check_7204e72cd1df_29 e i
example : tests check_7204e72cd1df_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
原文节选
第三十六条（节选）　本条例中下列用语的含义：（一）通航水域，是指由海事管理机构或者交通运输主管部门认定的可供船舶航行的江、河、湖泊、水库等水域。（二）冲滩，是指船舶依靠自身动力或者借助潮差或者外力，冲上滩地搁置。
按引导语核对前两项的归属
-/
def check_f2ca92bce3e8_36 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "通航水域，是指由海事管理机构或者交通运输主管部门认定的可供船舶航行的江、河、湖泊、水库等水域", "冲滩，是指船舶依靠自身动力或者借助潮差或者外力，冲上滩地搁置"⟩
theorem rule_f2ca92bce3e8_36 (e : Evidence) (i : Position) :
    review check_f2ca92bce3e8_36 e i = .listed ↔
    e.applies check_f2ca92bce3e8_36 i (words check_f2ca92bce3e8_36 i) = .yes ∧
    e.fact check_f2ca92bce3e8_36 i (words check_f2ca92bce3e8_36 i) = .yes :=
  positive_iff check_f2ca92bce3e8_36 e i
example : tests check_f2ca92bce3e8_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第四十三条（节选）　蚕业管理人员有下列行为之一的，给予行政处分，造成经济损失的依法承担赔偿责任；构成犯罪的，依法追究刑事责任：（一）允许无供应许可证或无调运许可证的单位与个人从事蚕种供应或进出市蚕种调运的；（二）允许无生产许可证、调运许可证、质量合格证的蚕种入库的；
按引导语核对前两项的归属
-/
def check_bc4b0a915e8e_43 : Rule :=
  ⟨"蚕业管理人员有下列行为之一的，给予行政处分，造成经济损失的依法承担赔偿责任；构成犯罪的，依法追究刑事责任", .member, "允许无供应许可证或无调运许可证的单位与个人从事蚕种供应或进出市蚕种调运的", "允许无生产许可证、调运许可证、质量合格证的蚕种入库的"⟩
theorem rule_bc4b0a915e8e_43 (e : Evidence) (i : Position) :
    review check_bc4b0a915e8e_43 e i = .listed ↔
    e.applies check_bc4b0a915e8e_43 i (words check_bc4b0a915e8e_43 i) = .yes ∧
    e.fact check_bc4b0a915e8e_43 i (words check_bc4b0a915e8e_43 i) = .yes :=
  positive_iff check_bc4b0a915e8e_43 e i
example : tests check_bc4b0a915e8e_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第三十八条（节选）　各级人民政府及其主管部门违反本条例规定，超越行政事业性收费审批权限，擅自批准设立收费项目、调高收费标准、扩大收费范围、增加收费频次的，按以下规定处理，并由上级主管部门或监察部门对直接负责的主管人员和其他直接责任人员依法给予处分：（一）主管部门越权批准的，由本级人民政府或其价格主管部门责令改正或直接予以纠正；（二）价格主管部门、财政部门越权批准的，由本级人民政府或上一级价格主管部门、财政部门责令改正或直接予以纠正；
按引导语核对前两项的归属
-/
def check_c7cd60342733_38 : Rule :=
  ⟨"各级人民政府及其主管部门违反本条例规定，超越行政事业性收费审批权限，擅自批准设立收费项目、调高收费标准、扩大收费范围、增加收费频次的，按以下规定处理，并由上级主管部门或监察部门对直接负责的主管人员和其他直接责任人员依法给予处分", .member, "主管部门越权批准的，由本级人民政府或其价格主管部门责令改正或直接予以纠正", "价格主管部门、财政部门越权批准的，由本级人民政府或上一级价格主管部门、财政部门责令改正或直接予以纠正"⟩
theorem rule_c7cd60342733_38 (e : Evidence) (i : Position) :
    review check_c7cd60342733_38 e i = .listed ↔
    e.applies check_c7cd60342733_38 i (words check_c7cd60342733_38 i) = .yes ∧
    e.fact check_c7cd60342733_38 i (words check_c7cd60342733_38 i) = .yes :=
  positive_iff check_c7cd60342733_38 e i
example : tests check_c7cd60342733_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第三十九条（节选）　价格主管部门和财政部门及其工作人员在收费管理工作中有下列行为的，由其所在部门或其上级主管部门、监察部门依法给予处分；构成犯罪的，依法追究刑事责任：（一）擅自将行政事业性收费项目设定为经营性收费项目或者擅自将经营性收费项目设定为行政事业性收费项目的；（二）违反第九条第一款第一项、第二项规定，制定的收费标准明显高于实际成本的；
按引导语核对前两项的归属
-/
def check_c7cd60342733_39 : Rule :=
  ⟨"价格主管部门和财政部门及其工作人员在收费管理工作中有下列行为的，由其所在部门或其上级主管部门、监察部门依法给予处分；构成犯罪的，依法追究刑事责任", .member, "擅自将行政事业性收费项目设定为经营性收费项目或者擅自将经营性收费项目设定为行政事业性收费项目的", "违反第九条第一款第一项、第二项规定，制定的收费标准明显高于实际成本的"⟩
theorem rule_c7cd60342733_39 (e : Evidence) (i : Position) :
    review check_c7cd60342733_39 e i = .listed ↔
    e.applies check_c7cd60342733_39 i (words check_c7cd60342733_39 i) = .yes ∧
    e.fact check_c7cd60342733_39 i (words check_c7cd60342733_39 i) = .yes :=
  positive_iff check_c7cd60342733_39 e i
example : tests check_c7cd60342733_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第二十七条（节选）　没有加害人、其他责任人的，或者加害人、其他责任人下落不明或者无力承担，按照下列方式支付：（一）见义勇为人员符合社会保险法律法规规定，享受工伤保险、医疗保险待遇的，按照有关规定支付；（二）由受益人依法给予适当补偿；
按引导语核对前两项的归属
-/
def check_96d0ed89e8f3_27 : Rule :=
  ⟨"没有加害人、其他责任人的，或者加害人、其他责任人下落不明或者无力承担，按照下列方式支付", .member, "见义勇为人员符合社会保险法律法规规定，享受工伤保险、医疗保险待遇的，按照有关规定支付", "由受益人依法给予适当补偿"⟩
theorem rule_96d0ed89e8f3_27 (e : Evidence) (i : Position) :
    review check_96d0ed89e8f3_27 e i = .listed ↔
    e.applies check_96d0ed89e8f3_27 i (words check_96d0ed89e8f3_27 i) = .yes ∧
    e.fact check_96d0ed89e8f3_27 i (words check_96d0ed89e8f3_27 i) = .yes :=
  positive_iff check_96d0ed89e8f3_27 e i
example : tests check_96d0ed89e8f3_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第三十五条（节选）　有关单位及其工作人员有下列情形之一的，对主管人员及直接责任人员依法予以处分；构成犯罪的，依法追究刑事责任：（一）在见义勇为认定、奖励和保护等工作中滥用职权、玩忽职守、徇私舞弊的；（二）贪污、侵占或者挪用见义勇为人员奖励保护经费或者见义勇为基金的；
按引导语核对前两项的归属
-/
def check_96d0ed89e8f3_35 : Rule :=
  ⟨"有关单位及其工作人员有下列情形之一的，对主管人员及直接责任人员依法予以处分；构成犯罪的，依法追究刑事责任", .member, "在见义勇为认定、奖励和保护等工作中滥用职权、玩忽职守、徇私舞弊的", "贪污、侵占或者挪用见义勇为人员奖励保护经费或者见义勇为基金的"⟩
theorem rule_96d0ed89e8f3_35 (e : Evidence) (i : Position) :
    review check_96d0ed89e8f3_35 e i = .listed ↔
    e.applies check_96d0ed89e8f3_35 i (words check_96d0ed89e8f3_35 i) = .yes ∧
    e.fact check_96d0ed89e8f3_35 i (words check_96d0ed89e8f3_35 i) = .yes :=
  positive_iff check_96d0ed89e8f3_35 e i
example : tests check_96d0ed89e8f3_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5fc4f80570
原文节选
第五条（节选）　公安机关是计算机信息系统安全保护工作的主管部门，其主要职责是：（一）监督、检查、指导计算机信息系统安全保护工作；（二）查处危害计算机信息系统安全的违法犯罪案件；
按引导语核对前两项义务
-/
def check_8424cf1e4166_5 : Rule :=
  ⟨"公安机关是计算机信息系统安全保护工作的主管部门，其主要职责是", .must, "监督、检查、指导计算机信息系统安全保护工作", "查处危害计算机信息系统安全的违法犯罪案件"⟩
theorem rule_8424cf1e4166_5 (e : Evidence) (i : Position) :
    review check_8424cf1e4166_5 e i = .fulfilled ↔
    e.applies check_8424cf1e4166_5 i (words check_8424cf1e4166_5 i) = .yes ∧
    e.fact check_8424cf1e4166_5 i (words check_8424cf1e4166_5 i) = .yes :=
  positive_iff check_8424cf1e4166_5 e i
example : tests check_8424cf1e4166_5 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第七条（节选）　下列活动涉及计量单位，除法律、行政法规另有规定的以外，应当使用国家法定计量单位：（一）制发公文、公报、统计报表；（二）编制、播放广播、电视节目；
按引导语核对前两项的归属
-/
def check_450c84cac489_7 : Rule :=
  ⟨"下列活动涉及计量单位，除法律、行政法规另有规定的以外，应当使用国家法定计量单位", .member, "制发公文、公报、统计报表", "编制、播放广播、电视节目"⟩
theorem rule_450c84cac489_7 (e : Evidence) (i : Position) :
    review check_450c84cac489_7 e i = .listed ↔
    e.applies check_450c84cac489_7 i (words check_450c84cac489_7 i) = .yes ∧
    e.fact check_450c84cac489_7 i (words check_450c84cac489_7 i) = .yes :=
  positive_iff check_450c84cac489_7 e i
example : tests check_450c84cac489_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第四十二条（节选）　运营单位应当遵守下列规定，保障乘客合法权利：（一）在车站醒目位置公布首末班车时间、轨道交通线网示意图、进出站指示、换乘指示和票价等信息；（二）在站厅或者站台提供列车到达、间隔时间、方向提示、周边交通方式换乘、安全提示、无障碍出行等信息；
按引导语核对前两项义务
-/
def check_ffbbccced29c_42 : Rule :=
  ⟨"运营单位应当遵守下列规定，保障乘客合法权利", .must, "在车站醒目位置公布首末班车时间、轨道交通线网示意图、进出站指示、换乘指示和票价等信息", "在站厅或者站台提供列车到达、间隔时间、方向提示、周边交通方式换乘、安全提示、无障碍出行等信息"⟩
theorem rule_ffbbccced29c_42 (e : Evidence) (i : Position) :
    review check_ffbbccced29c_42 e i = .fulfilled ↔
    e.applies check_ffbbccced29c_42 i (words check_ffbbccced29c_42 i) = .yes ∧
    e.fact check_ffbbccced29c_42 i (words check_ffbbccced29c_42 i) = .yes :=
  positive_iff check_ffbbccced29c_42 e i
example : tests check_ffbbccced29c_42 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第八十六条（节选）　有下列行为之一，影响交通安全畅通的，责令停止违法行为，迅速恢复交通；拒不执行的，强制排除妨碍，所需费用由行为人承担：（一）违反本条例规定设置户外广告设施、霓虹灯等或者建设建（构）筑物的；（二）未经审批擅自在城市道路上占用、挖掘道路或者跨越、穿越道路架设、增设管线设施的；
按引导语核对前两项的归属
-/
def check_01e10a361e8c_86 : Rule :=
  ⟨"有下列行为之一，影响交通安全畅通的，责令停止违法行为，迅速恢复交通；拒不执行的，强制排除妨碍，所需费用由行为人承担", .member, "违反本条例规定设置户外广告设施、霓虹灯等或者建设建（构）筑物的", "未经审批擅自在城市道路上占用、挖掘道路或者跨越、穿越道路架设、增设管线设施的"⟩
theorem rule_01e10a361e8c_86 (e : Evidence) (i : Position) :
    review check_01e10a361e8c_86 e i = .listed ↔
    e.applies check_01e10a361e8c_86 i (words check_01e10a361e8c_86 i) = .yes ∧
    e.fact check_01e10a361e8c_86 i (words check_01e10a361e8c_86 i) = .yes :=
  positive_iff check_01e10a361e8c_86 e i
example : tests check_01e10a361e8c_86 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第九十一条（节选）　交通警察有下列行为之一的，依法给予行政处分；在作出行政处分决定前，可以停止其执行职务，必要时可以给予禁闭：（一）违反道路交通安全法律、法规发放机动车登记证书、号牌、行驶证、检验合格标志、驾驶证的；（二）不按规定将依法收取的费用、收缴的罚款及没收的违法所得全部上缴国库的；
按引导语核对前两项的归属
-/
def check_01e10a361e8c_91 : Rule :=
  ⟨"交通警察有下列行为之一的，依法给予行政处分；在作出行政处分决定前，可以停止其执行职务，必要时可以给予禁闭", .member, "违反道路交通安全法律、法规发放机动车登记证书、号牌、行驶证、检验合格标志、驾驶证的", "不按规定将依法收取的费用、收缴的罚款及没收的违法所得全部上缴国库的"⟩
theorem rule_01e10a361e8c_91 (e : Evidence) (i : Position) :
    review check_01e10a361e8c_91 e i = .listed ↔
    e.applies check_01e10a361e8c_91 i (words check_01e10a361e8c_91 i) = .yes ∧
    e.fact check_01e10a361e8c_91 i (words check_01e10a361e8c_91 i) = .yes :=
  positive_iff check_01e10a361e8c_91 e i
example : tests check_01e10a361e8c_91 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第十五条（节选）　父母或者其他监护人对未成年人的预防犯罪教育负有直接责任，应当依法履行监护职责，采取下列措施预防未成年人犯罪：（一）主动接受家庭教育指导，学习科学的家庭教育理念和方法，提升监护能力；（二）树立优良家风，为未成年人创造良好的家庭环境；
按引导语核对前两项的归属
-/
def check_da9d7d22325c_15 : Rule :=
  ⟨"父母或者其他监护人对未成年人的预防犯罪教育负有直接责任，应当依法履行监护职责，采取下列措施预防未成年人犯罪", .member, "主动接受家庭教育指导，学习科学的家庭教育理念和方法，提升监护能力", "树立优良家风，为未成年人创造良好的家庭环境"⟩
theorem rule_da9d7d22325c_15 (e : Evidence) (i : Position) :
    review check_da9d7d22325c_15 e i = .listed ↔
    e.applies check_da9d7d22325c_15 i (words check_da9d7d22325c_15 i) = .yes ∧
    e.fact check_da9d7d22325c_15 i (words check_da9d7d22325c_15 i) = .yes :=
  positive_iff check_da9d7d22325c_15 e i
example : tests check_da9d7d22325c_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第二十三条（节选）　未成年人不良行为，是指未成年人实施的不利于其健康成长的下列行为：（一）吸烟（含电子烟）、饮酒；（二）多次旷课、逃学；
按引导语核对前两项的归属
-/
def check_da9d7d22325c_23 : Rule :=
  ⟨"未成年人不良行为，是指未成年人实施的不利于其健康成长的下列行为", .member, "吸烟（含电子烟）、饮酒", "多次旷课、逃学"⟩
theorem rule_da9d7d22325c_23 (e : Evidence) (i : Position) :
    review check_da9d7d22325c_23 e i = .listed ↔
    e.applies check_da9d7d22325c_23 i (words check_da9d7d22325c_23 i) = .yes ∧
    e.fact check_da9d7d22325c_23 i (words check_da9d7d22325c_23 i) = .yes :=
  positive_iff check_da9d7d22325c_23 e i
example : tests check_da9d7d22325c_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
