import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《镇江市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854
原文节选
第六条（节选）　市、县级市（区）人民政府应当制定扶持政策，建立农贸市场经营管理评定以及奖励制度，鼓励、支持农贸市场实现规范化、规模化，提升农贸市场的功能和水平。
并列四项任务
-/
def check_2b7ce37ec522_6 : Rule := ⟨"市、县级市（区）人民政府", "制定扶持政策", "建立农贸市场经营管理评定以及奖励制度", ["鼓励、支持农贸市场实现规范化、规模化", "提升农贸市场的功能和水平"]⟩
theorem rule_2b7ce37ec522_6 (x : Record) :
    review check_2b7ce37ec522_6 x = .missing ↔ gap check_2b7ce37ec522_6 x :=
  missing_iff check_2b7ce37ec522_6 x
example : tests check_2b7ce37ec522_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第七条（节选）　市、县级市（区）人民政府及有关部门应当加强历史文化名城的宣传教育，普及保护知识，提高公众保护意识。
并列三项任务
-/
def check_cb9e1d1b3a21_7 : Rule := ⟨"市、县级市（区）人民政府及有关部门", "加强历史文化名城的宣传教育", "普及保护知识", ["提高公众保护意识"]⟩
theorem rule_cb9e1d1b3a21_7 (x : Record) :
    review check_cb9e1d1b3a21_7 x = .missing ↔ gap check_cb9e1d1b3a21_7 x :=
  missing_iff check_cb9e1d1b3a21_7 x
example : tests check_cb9e1d1b3a21_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第三十九条（节选）　市、县级市（区）人民政府应当组织开展历史文化研究、名家讲座、市民公开课、出版书籍、媒体宣传、展览等，普及历史文化名城保护知识。
并列两项任务
-/
def check_cb9e1d1b3a21_39 : Rule := ⟨"市、县级市（区）人民政府", "组织开展历史文化研究、名家讲座、市民公开课、出版书籍、媒体宣传、展览等", "普及历史文化名城保护知识", []⟩
theorem rule_cb9e1d1b3a21_39 (x : Record) :
    review check_cb9e1d1b3a21_39 x = .missing ↔ gap check_cb9e1d1b3a21_39 x :=
  missing_iff check_cb9e1d1b3a21_39 x
example : tests check_cb9e1d1b3a21_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《镇江市城乡网格化社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a57021fd83182
原文节选
第十五条（节选）　市、县级市（区）人民政府应当加强国家安全人民防线建设，推动基层人民防线工作融入城乡网格化社会治理体系。
并列两项任务
-/
def check_93acef6c4369_15 : Rule := ⟨"市、县级市（区）人民政府", "加强国家安全人民防线建设", "推动基层人民防线工作融入城乡网格化社会治理体系", []⟩
theorem rule_93acef6c4369_15 (x : Record) :
    review check_93acef6c4369_15 x = .missing ↔ gap check_93acef6c4369_15 x :=
  missing_iff check_93acef6c4369_15 x
example : tests check_93acef6c4369_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《镇江市工业固体废物管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f3220c0f51
原文节选
第十条（节选）　市、县级市（区）人民政府应当优化工业固体废物处置设施布局，提升处置能力。
并列两项任务
-/
def check_422cbb0e73f5_10 : Rule := ⟨"市、县级市（区）人民政府", "优化工业固体废物处置设施布局", "提升处置能力", []⟩
theorem rule_422cbb0e73f5_10 (x : Record) :
    review check_422cbb0e73f5_10 x = .missing ↔ gap check_422cbb0e73f5_10 x :=
  missing_iff check_422cbb0e73f5_10 x
example : tests check_422cbb0e73f5_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第七条（节选）　建筑、装饰装修、白蚁防治、物业服务等行业协会应当加强行业自律，配合有关部门和单位做好房屋安全管理工作。
并列两项任务
-/
def check_c5fafa6f8ab2_7 : Rule := ⟨"建筑、装饰装修、白蚁防治、物业服务等行业协会", "加强行业自律", "配合有关部门和单位做好房屋安全管理工作", []⟩
theorem rule_c5fafa6f8ab2_7 (x : Record) :
    review check_c5fafa6f8ab2_7 x = .missing ↔ gap check_c5fafa6f8ab2_7 x :=
  missing_iff check_c5fafa6f8ab2_7 x
example : tests check_c5fafa6f8ab2_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第八条（节选）　市、县级市（区）人民政府及其有关部门应当加强房屋安全知识宣传教育，提高公众房屋安全意识。
并列两项任务
-/
def check_c5fafa6f8ab2_8 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "加强房屋安全知识宣传教育", "提高公众房屋安全意识", []⟩
theorem rule_c5fafa6f8ab2_8 (x : Record) :
    review check_c5fafa6f8ab2_8 x = .missing ↔ gap check_c5fafa6f8ab2_8 x :=
  missing_iff check_c5fafa6f8ab2_8 x
example : tests check_c5fafa6f8ab2_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第四十五条（节选）　县级市（区）人民政府应当完善相关工作机制，推动农村低收入人口的危险房屋治理；
并列两项任务
-/
def check_c5fafa6f8ab2_45 : Rule := ⟨"县级市（区）人民政府", "完善相关工作机制", "推动农村低收入人口的危险房屋治理", []⟩
theorem rule_c5fafa6f8ab2_45 (x : Record) :
    review check_c5fafa6f8ab2_45 x = .missing ↔ gap check_c5fafa6f8ab2_45 x :=
  missing_iff check_c5fafa6f8ab2_45 x
example : tests check_c5fafa6f8ab2_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《镇江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046
原文节选
第八条（节选）　市、县级市（区）人民政府应当建立健全社会信用体系，持续推进政务诚信、商务诚信、社会诚信建设，提高全社会诚信意识。
并列三项任务
-/
def check_a13ccf2e9f5c_8 : Rule := ⟨"市、县级市（区）人民政府", "建立健全社会信用体系", "持续推进政务诚信、商务诚信、社会诚信建设", ["提高全社会诚信意识"]⟩
theorem rule_a13ccf2e9f5c_8 (x : Record) :
    review check_a13ccf2e9f5c_8 x = .missing ↔ gap check_a13ccf2e9f5c_8 x :=
  missing_iff check_a13ccf2e9f5c_8 x
example : tests check_a13ccf2e9f5c_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《镇江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046
原文节选
第十二条（节选）　市、县级市（区）精神文明建设机构和有关部门应当组织开展文明城市、文明单位、文明家庭等群众性精神文明创建活动和道德典型宣传活动，建立健全道德典型帮扶礼遇制度。
并列两项任务
-/
def check_a13ccf2e9f5c_12 : Rule := ⟨"市、县级市（区）精神文明建设机构和有关部门", "组织开展文明城市、文明单位、文明家庭等群众性精神文明创建活动和道德典型宣传活动", "建立健全道德典型帮扶礼遇制度", []⟩
theorem rule_a13ccf2e9f5c_12 (x : Record) :
    review check_a13ccf2e9f5c_12 x = .missing ↔ gap check_a13ccf2e9f5c_12 x :=
  missing_iff check_a13ccf2e9f5c_12 x
example : tests check_a13ccf2e9f5c_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《镇江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046
原文节选
第十七条（节选）　医疗机构、红十字会等单位应当普及急救知识，开展急救培训，提升社会公众救护能力。
并列三项任务
-/
def check_a13ccf2e9f5c_17 : Rule := ⟨"医疗机构、红十字会等单位", "普及急救知识", "开展急救培训", ["提升社会公众救护能力"]⟩
theorem rule_a13ccf2e9f5c_17 (x : Record) :
    review check_a13ccf2e9f5c_17 x = .missing ↔ gap check_a13ccf2e9f5c_17 x :=
  missing_iff check_a13ccf2e9f5c_17 x
example : tests check_a13ccf2e9f5c_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《镇江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046
原文节选
第三十二条（节选）　教育主管部门和教育机构应当推进文明校园建设，开展校园文明行为规范教育；
并列两项任务
-/
def check_a13ccf2e9f5c_32 : Rule := ⟨"教育主管部门和教育机构", "推进文明校园建设", "开展校园文明行为规范教育", []⟩
theorem rule_a13ccf2e9f5c_32 (x : Record) :
    review check_a13ccf2e9f5c_32 x = .missing ↔ gap check_a13ccf2e9f5c_32 x :=
  missing_iff check_a13ccf2e9f5c_32 x
example : tests check_a13ccf2e9f5c_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《镇江市未成年残疾人保障规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4ca28204eb2
原文节选
第七条（节选）　教育等部门应当加强特殊教育学校和普通学校专职特殊教育教师配备，完善并落实特殊教育教师津贴标准、职称评聘、专项奖励等制度。
并列两项任务
-/
def check_f7c25936246c_7 : Rule := ⟨"教育等部门", "加强特殊教育学校和普通学校专职特殊教育教师配备", "完善并落实特殊教育教师津贴标准、职称评聘、专项奖励等制度", []⟩
theorem rule_f7c25936246c_7 (x : Record) :
    review check_f7c25936246c_7 x = .missing ↔ gap check_f7c25936246c_7 x :=
  missing_iff check_f7c25936246c_7 x
example : tests check_f7c25936246c_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《镇江市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084eab63428c7
原文节选
第七条（节选）　档案主管部门应当建立档案人才库，开展档案业务知识培训。
并列两项任务
-/
def check_4b1b80d56c97_7 : Rule := ⟨"档案主管部门", "建立档案人才库", "开展档案业务知识培训", []⟩
theorem rule_4b1b80d56c97_7 (x : Record) :
    review check_4b1b80d56c97_7 x = .missing ↔ gap check_4b1b80d56c97_7 x :=
  missing_iff check_4b1b80d56c97_7 x
example : tests check_4b1b80d56c97_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《镇江市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084eab63428c7
原文节选
第十二条（节选）　非物质文化遗产保护中心、非物质文化遗产项目保护单位应当制定非物质文化遗产档案管理制度，规范非物质文化遗产档案的收集、整理、移交、保护、利用工作，加强数字化建设。
并列三项任务
-/
def check_4b1b80d56c97_12 : Rule := ⟨"非物质文化遗产保护中心、非物质文化遗产项目保护单位", "制定非物质文化遗产档案管理制度", "规范非物质文化遗产档案的收集、整理、移交、保护、利用工作", ["加强数字化建设"]⟩
theorem rule_4b1b80d56c97_12 (x : Record) :
    review check_4b1b80d56c97_12 x = .missing ↔ gap check_4b1b80d56c97_12 x :=
  missing_iff check_4b1b80d56c97_12 x
example : tests check_4b1b80d56c97_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《镇江市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084eab63428c7
原文节选
第十七条（节选）　市、县级市（区）对口支援协作部门及其前方工作机构应当建立对口支援协作档案工作机制，健全对口支援协作各门类文件材料的收集、整理、归档和档案保管、利用、移交等管理制度。
并列两项任务
-/
def check_4b1b80d56c97_17 : Rule := ⟨"市、县级市（区）对口支援协作部门及其前方工作机构", "建立对口支援协作档案工作机制", "健全对口支援协作各门类文件材料的收集、整理、归档和档案保管、利用、移交等管理制度", []⟩
theorem rule_4b1b80d56c97_17 (x : Record) :
    review check_4b1b80d56c97_17 x = .missing ↔ gap check_4b1b80d56c97_17 x :=
  missing_iff check_4b1b80d56c97_17 x
example : tests check_4b1b80d56c97_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《镇江市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f24c26360c
原文节选
第三条（节选）　市、县级市（区）人民政府应当组织水行政、自然资源和规划、生态环境、住房和城乡建设、城市管理、交通运输、农业农村等部门，开展河道管理协同保护、联合执法和信息共享等工作。
并列两项任务
-/
def check_1fdde00d4b74_3 : Rule := ⟨"市、县级市（区）人民政府", "组织水行政、自然资源和规划、生态环境、住房和城乡建设、城市管理、交通运输、农业农村等部门", "开展河道管理协同保护、联合执法和信息共享等工作", []⟩
theorem rule_1fdde00d4b74_3 (x : Record) :
    review check_1fdde00d4b74_3 x = .missing ↔ gap check_1fdde00d4b74_3 x :=
  missing_iff check_1fdde00d4b74_3 x
example : tests check_1fdde00d4b74_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第三十三条（节选）　市、县级市（区）人民政府应当建立灭火救援指挥体系和社会应急联动机制，加强灭火救援装备建设和物资储备。
并列两项任务
-/
def check_5f98bc38da1f_33 : Rule := ⟨"市、县级市（区）人民政府", "建立灭火救援指挥体系和社会应急联动机制", "加强灭火救援装备建设和物资储备", []⟩
theorem rule_5f98bc38da1f_33 (x : Record) :
    review check_5f98bc38da1f_33 x = .missing ↔ gap check_5f98bc38da1f_33 x :=
  missing_iff check_5f98bc38da1f_33 x
example : tests check_5f98bc38da1f_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第四十二条（节选）　报刊、广播、电视、网络等媒体和广告运营单位应当开设消防宣传栏目，开展公益性消防安全宣传。
并列两项任务
-/
def check_5f98bc38da1f_42 : Rule := ⟨"报刊、广播、电视、网络等媒体和广告运营单位", "开设消防宣传栏目", "开展公益性消防安全宣传", []⟩
theorem rule_5f98bc38da1f_42 (x : Record) :
    review check_5f98bc38da1f_42 x = .missing ↔ gap check_5f98bc38da1f_42 x :=
  missing_iff check_5f98bc38da1f_42 x
example : tests check_5f98bc38da1f_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第四十三条（节选）　市、县级市（区）人民政府应当组织开展重大火灾隐患和区域性火灾隐患整治工作，建立健全重大火灾隐患督办制度。
并列两项任务
-/
def check_5f98bc38da1f_43 : Rule := ⟨"市、县级市（区）人民政府", "组织开展重大火灾隐患和区域性火灾隐患整治工作", "建立健全重大火灾隐患督办制度", []⟩
theorem rule_5f98bc38da1f_43 (x : Record) :
    review check_5f98bc38da1f_43 x = .missing ↔ gap check_5f98bc38da1f_43 x :=
  missing_iff check_5f98bc38da1f_43 x
example : tests check_5f98bc38da1f_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
