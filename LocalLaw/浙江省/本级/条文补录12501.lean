import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《浙江省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a025ee2313740
原文节选
第二十一条（节选）　省人大常委会组成人员和省人大专门委员会组成人员的代表职务被罢免的，其省人大常委会组成人员或者省人大专门委员会组成人员的职务相应撤销；代表辞职被接受的，其省人大常委会组成人员或者省人大专门委员会组成人员的职务相应终止。
两处明示条件及对应事项核对
-/
def check_17a953c60732_21 : Rule :=
  ⟨"省人大常委会组成人员和省人大专门委员会组成人员的代表职务被罢免的", "其省人大常委会组成人员或者省人大专门委员会组成人员的职务相应撤销", "代表辞职被接受的", "其省人大常委会组成人员或者省人大专门委员会组成人员的职务相应终止", .independent⟩
theorem rule_17a953c60732_21 (e : Evidence) :
    ((review check_17a953c60732_21 e).1 = .refer check_17a953c60732_21.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_17a953c60732_21.first = .yes) ∧
    ((review check_17a953c60732_21 e).2 = .refer check_17a953c60732_21.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_17a953c60732_21.second = .yes ∧ additional check_17a953c60732_21 e = .yes) :=
  review_iff check_17a953c60732_21 e
set_option maxRecDepth 4096 in
example : tests check_17a953c60732_21 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《浙江省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
原文节选
第四十四条（节选）　各级人民政府及有关部门未按照本条例规定编制规划、开展规划中期评估和总结评估，或者制定政策、开发利用资源和审批、核准固定资产投资项目违反规划要求的，由有权机关责令限期改正；逾期不改正或者改正不到位的，对负有责任的领导人员和直接责任人员依法给予处分。
后续条件和初始情形分开核对
-/
def check_df5b44209454_44 : Rule :=
  ⟨"各级人民政府及有关部门未按照本条例规定编制规划、开展规划中期评估和总结评估，或者制定政策、开发利用资源和审批、核准固定资产投资项目违反规划要求的", "由有权机关责令限期改正", "逾期不改正或者改正不到位的", "对负有责任的领导人员和直接责任人员依法给予处分", .later⟩
theorem rule_df5b44209454_44 (e : Evidence) :
    ((review check_df5b44209454_44 e).1 = .refer check_df5b44209454_44.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_df5b44209454_44.first = .yes) ∧
    ((review check_df5b44209454_44 e).2 = .refer check_df5b44209454_44.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_df5b44209454_44.second = .yes ∧ additional check_df5b44209454_44 e = .yes) :=
  review_iff check_df5b44209454_44 e
set_option maxRecDepth 4096 in
example : tests check_df5b44209454_44 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第四十二条（节选）　法律、法规、部门规章对相关地方金融组织违法行为已有法律责任规定的，依照其规定执行；未作规定的，依照本条例规定执行。
两处明示条件及对应事项核对
-/
def check_2aa226d2ee0f_42 : Rule :=
  ⟨"法律、法规、部门规章对相关地方金融组织违法行为已有法律责任规定的", "依照其规定执行", "未作规定的", "依照本条例规定执行", .independent⟩
theorem rule_2aa226d2ee0f_42 (e : Evidence) :
    ((review check_2aa226d2ee0f_42 e).1 = .refer check_2aa226d2ee0f_42.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2aa226d2ee0f_42.first = .yes) ∧
    ((review check_2aa226d2ee0f_42 e).2 = .refer check_2aa226d2ee0f_42.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2aa226d2ee0f_42.second = .yes ∧ additional check_2aa226d2ee0f_42 e = .yes) :=
  review_iff check_2aa226d2ee0f_42 e
set_option maxRecDepth 4096 in
example : tests check_2aa226d2ee0f_42 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《浙江省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a77f0e1f2a
原文节选
第十六条（节选）　设区的市、县（市、区）、乡镇人民政府及有关部门违反《中华人民共和国教师法》及本办法有关规定，拖欠教师工资或者侵犯教师其他合法权益的，由上级人民政府责令其限期改正；情节严重的，并可对责任人给予处分。
程度条件与前段情形分开核对
-/
def check_8862429a8bcc_16 : Rule :=
  ⟨"设区的市、县（市、区）、乡镇人民政府及有关部门违反《中华人民共和国教师法》及本办法有关规定，拖欠教师工资或者侵犯教师其他合法权益的", "由上级人民政府责令其限期改正", "情节严重的", "并可对责任人给予处分", .degree⟩
theorem rule_8862429a8bcc_16 (e : Evidence) :
    ((review check_8862429a8bcc_16 e).1 = .refer check_8862429a8bcc_16.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8862429a8bcc_16.first = .yes) ∧
    ((review check_8862429a8bcc_16 e).2 = .refer check_8862429a8bcc_16.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8862429a8bcc_16.second = .yes ∧ additional check_8862429a8bcc_16 e = .yes) :=
  review_iff check_8862429a8bcc_16 e
set_option maxRecDepth 4096 in
example : tests check_8862429a8bcc_16 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《浙江省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d
原文节选
第二十九条（节选）　各级人民政府、有关部门及其工作人员阻挠、妨碍工会劳动法律监督的，对直接负责的主管人员和其他直接责任人员，由有权机关责令改正；情节严重的，依照有关规定给予处分。
程度条件与前段情形分开核对
-/
def check_27b8b8410cb3_29 : Rule :=
  ⟨"各级人民政府、有关部门及其工作人员阻挠、妨碍工会劳动法律监督的", "对直接负责的主管人员和其他直接责任人员，由有权机关责令改正", "情节严重的", "依照有关规定给予处分", .degree⟩
theorem rule_27b8b8410cb3_29 (e : Evidence) :
    ((review check_27b8b8410cb3_29 e).1 = .refer check_27b8b8410cb3_29.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_27b8b8410cb3_29.first = .yes) ∧
    ((review check_27b8b8410cb3_29 e).2 = .refer check_27b8b8410cb3_29.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_27b8b8410cb3_29.second = .yes ∧ additional check_27b8b8410cb3_29 e = .yes) :=
  review_iff check_27b8b8410cb3_29 e
set_option maxRecDepth 4096 in
example : tests check_27b8b8410cb3_29 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文节选
第六条（节选）　房屋所有权人与房屋使用人不一致的，房屋所有权人与房屋使用人按照约定承担房屋使用安全责任；没有约定或者约定不明的，房屋所有权人承担房屋使用安全责任。
两处明示条件及对应事项核对
-/
def check_3386188d33d6_6 : Rule :=
  ⟨"房屋所有权人与房屋使用人不一致的", "房屋所有权人与房屋使用人按照约定承担房屋使用安全责任", "没有约定或者约定不明的", "房屋所有权人承担房屋使用安全责任", .independent⟩
theorem rule_3386188d33d6_6 (e : Evidence) :
    ((review check_3386188d33d6_6 e).1 = .refer check_3386188d33d6_6.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3386188d33d6_6.first = .yes) ∧
    ((review check_3386188d33d6_6 e).2 = .refer check_3386188d33d6_6.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3386188d33d6_6.second = .yes ∧ additional check_3386188d33d6_6 e = .yes) :=
  review_iff check_3386188d33d6_6 e
set_option maxRecDepth 4096 in
example : tests check_3386188d33d6_6 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第四十五条（节选）　四至记载的地貌、地物泛指的，以靠得最近的地貌、地物为界址；四至记载的地貌、地物不能确定的，由有行政管辖权的人民政府根据土地改革后的演变情况和经营管理现状酌情划定。
两处明示条件及对应事项核对
-/
def check_1c112990b7c6_45 : Rule :=
  ⟨"四至记载的地貌、地物泛指的", "以靠得最近的地貌、地物为界址", "四至记载的地貌、地物不能确定的", "由有行政管辖权的人民政府根据土地改革后的演变情况和经营管理现状酌情划定", .independent⟩
theorem rule_1c112990b7c6_45 (e : Evidence) :
    ((review check_1c112990b7c6_45 e).1 = .refer check_1c112990b7c6_45.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1c112990b7c6_45.first = .yes) ∧
    ((review check_1c112990b7c6_45 e).2 = .refer check_1c112990b7c6_45.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1c112990b7c6_45.second = .yes ∧ additional check_1c112990b7c6_45 e = .yes) :=
  review_iff check_1c112990b7c6_45 e
set_option maxRecDepth 4096 in
example : tests check_1c112990b7c6_45 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文节选
第四十六条（节选）　国家机关、社会组织、企业事业单位、居民委员会、村民委员会未按本条例规定要求开展爱国卫生工作的，由爱卫会责令限期改正；逾期不改正的，予以通报批评。
后续条件和初始情形分开核对
-/
def check_798d0aa54709_46 : Rule :=
  ⟨"国家机关、社会组织、企业事业单位、居民委员会、村民委员会未按本条例规定要求开展爱国卫生工作的", "由爱卫会责令限期改正", "逾期不改正的", "予以通报批评", .later⟩
theorem rule_798d0aa54709_46 (e : Evidence) :
    ((review check_798d0aa54709_46 e).1 = .refer check_798d0aa54709_46.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_798d0aa54709_46.first = .yes) ∧
    ((review check_798d0aa54709_46 e).2 = .refer check_798d0aa54709_46.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_798d0aa54709_46.second = .yes ∧ additional check_798d0aa54709_46 e = .yes) :=
  review_iff check_798d0aa54709_46 e
set_option maxRecDepth 4096 in
example : tests check_798d0aa54709_46 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《浙江省社会养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60
原文节选
第十八条（节选）　设立非营利性养老机构，符合民办非企业单位条件的，向民政部门办理登记手续；经批准设置为事业单位的，向事业单位登记管理机关办理登记手续。
两处明示条件及对应事项核对
-/
def check_cc537830a43c_18 : Rule :=
  ⟨"设立非营利性养老机构，符合民办非企业单位条件的", "向民政部门办理登记手续", "经批准设置为事业单位的", "向事业单位登记管理机关办理登记手续", .independent⟩
theorem rule_cc537830a43c_18 (e : Evidence) :
    ((review check_cc537830a43c_18 e).1 = .refer check_cc537830a43c_18.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_cc537830a43c_18.first = .yes) ∧
    ((review check_cc537830a43c_18 e).2 = .refer check_cc537830a43c_18.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_cc537830a43c_18.second = .yes ∧ additional check_cc537830a43c_18 e = .yes) :=
  review_iff check_cc537830a43c_18 e
set_option maxRecDepth 4096 in
example : tests check_cc537830a43c_18 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文节选
第二十三条（节选）　非物质文化遗产的代表性传承人、代表性传承单位丧失传承能力、无法履行传承义务的，由县级以上人民政府文化行政部门另行确认并公布代表性传承人、代表性传承单位；怠于履行传承义务的，取消其代表性传承人、代表性传承单位的资格。
两处明示条件及对应事项核对
-/
def check_27d97e437ab1_23 : Rule :=
  ⟨"非物质文化遗产的代表性传承人、代表性传承单位丧失传承能力、无法履行传承义务的", "由县级以上人民政府文化行政部门另行确认并公布代表性传承人、代表性传承单位", "怠于履行传承义务的", "取消其代表性传承人、代表性传承单位的资格", .independent⟩
theorem rule_27d97e437ab1_23 (e : Evidence) :
    ((review check_27d97e437ab1_23 e).1 = .refer check_27d97e437ab1_23.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_27d97e437ab1_23.first = .yes) ∧
    ((review check_27d97e437ab1_23 e).2 = .refer check_27d97e437ab1_23.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_27d97e437ab1_23.second = .yes ∧ additional check_27d97e437ab1_23 e = .yes) :=
  review_iff check_27d97e437ab1_23 e
set_option maxRecDepth 4096 in
example : tests check_27d97e437ab1_23 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
