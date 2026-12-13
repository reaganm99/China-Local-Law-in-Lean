import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《昆明市中小学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebd13c2b81
原文节选
第三十二条（节选）　下列行政管理部门在学生体质健康促进工作中的主要职责是：（一）教育行政管理部门应当明确专门工作机构和人员，具体负责学生体质健康促进工作，并会同有关部门建立、实施学生体质健康监测和预警制度，加强对学生体质健康促进工作的监督检查；（二）体育行政管理部门应当指导学校开展学生体育训练、比赛、健身活动和体育传统项目学校建设工作；
按引导语核对前两项义务
-/
def check_72f7661f52a4_32 : Rule :=
  ⟨"下列行政管理部门在学生体质健康促进工作中的主要职责是", .must, "教育行政管理部门应当明确专门工作机构和人员，具体负责学生体质健康促进工作，并会同有关部门建立、实施学生体质健康监测和预警制度，加强对学生体质健康促进工作的监督检查", "体育行政管理部门应当指导学校开展学生体育训练、比赛、健身活动和体育传统项目学校建设工作"⟩
theorem rule_72f7661f52a4_32 (e : Evidence) (i : Position) :
    review check_72f7661f52a4_32 e i = .fulfilled ↔
    e.applies check_72f7661f52a4_32 i (words check_72f7661f52a4_32 i) = .yes ∧
    e.fact check_72f7661f52a4_32 i (words check_72f7661f52a4_32 i) = .yes :=
  positive_iff check_72f7661f52a4_32 e i
example : tests check_72f7661f52a4_32 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《昆明市中小学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebd13c2b81
原文节选
第三十六条（节选）　学校有下列行为之一的，由教育行政管理部门责令限期改正；拒不改正的，对其主要负责人和直接责任人依法给予行政处分：（一）削减或者挤占体育课时的；（二）未保证学生每天在校体育活动时间一小时的；
按引导语核对前两项的归属
-/
def check_72f7661f52a4_36 : Rule :=
  ⟨"学校有下列行为之一的，由教育行政管理部门责令限期改正；拒不改正的，对其主要负责人和直接责任人依法给予行政处分", .member, "削减或者挤占体育课时的", "未保证学生每天在校体育活动时间一小时的"⟩
theorem rule_72f7661f52a4_36 (e : Evidence) (i : Position) :
    review check_72f7661f52a4_36 e i = .listed ↔
    e.applies check_72f7661f52a4_36 i (words check_72f7661f52a4_36 i) = .yes ∧
    e.fact check_72f7661f52a4_36 i (words check_72f7661f52a4_36 i) = .yes :=
  positive_iff check_72f7661f52a4_36 e i
example : tests check_72f7661f52a4_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e93416e2
原文节选
第十九条（节选）　公园管理单位应当按照下列规定做好公园的日常管理工作：（一）建立健全安全管理等各项规章制度，制定突发事件的具体应急预案，做好防风、防雷、防火、防涝等工作；（二）保持公园园容整洁、美观，设备设施完好；
按引导语核对前两项的归属
-/
def check_e033b96895f6_19 : Rule :=
  ⟨"公园管理单位应当按照下列规定做好公园的日常管理工作", .member, "建立健全安全管理等各项规章制度，制定突发事件的具体应急预案，做好防风、防雷、防火、防涝等工作", "保持公园园容整洁、美观，设备设施完好"⟩
theorem rule_e033b96895f6_19 (e : Evidence) (i : Position) :
    review check_e033b96895f6_19 e i = .listed ↔
    e.applies check_e033b96895f6_19 i (words check_e033b96895f6_19 i) = .yes ∧
    e.fact check_e033b96895f6_19 i (words check_e033b96895f6_19 i) = .yes :=
  positive_iff check_e033b96895f6_19 e i
example : tests check_e033b96895f6_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第二十六条（节选）　在保护范围内禁止进行下列活动：（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；（二）占用保护规划确定保留的园林绿地、河湖水系、道路等；
按引导语核对前两项禁止事项
-/
def check_1fb030bb8a9d_26 : Rule :=
  ⟨"在保护范围内禁止进行下列活动", .ban, "开山、采石、开矿等破坏传统格局和历史风貌的活动", "占用保护规划确定保留的园林绿地、河湖水系、道路等"⟩
theorem rule_1fb030bb8a9d_26 (e : Evidence) (i : Position) :
    review check_1fb030bb8a9d_26 e i = .prohibited ↔
    e.applies check_1fb030bb8a9d_26 i (words check_1fb030bb8a9d_26 i) = .yes ∧
    e.fact check_1fb030bb8a9d_26 i (words check_1fb030bb8a9d_26 i) = .yes :=
  positive_iff check_1fb030bb8a9d_26 e i
example : tests check_1fb030bb8a9d_26 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第四十五条（节选）　本条例下列用语的含义是：（一）传统风貌建筑，是指历史城区、历史文化名镇、历史文化名村、历史村镇、历史文化街区、历史地段范围内除文物保护单位、历史建筑外，具有一定建成历史，对整体风貌形成具有价值和意义的建（构）筑物。（二）历史村镇，是指未被确定为国家、云南省的历史文化名镇、历史文化名村，经市人民政府批准公布为市级保护对象的村镇。
按引导语核对前两项的归属
-/
def check_1fb030bb8a9d_45 : Rule :=
  ⟨"本条例下列用语的含义是", .member, "传统风貌建筑，是指历史城区、历史文化名镇、历史文化名村、历史村镇、历史文化街区、历史地段范围内除文物保护单位、历史建筑外，具有一定建成历史，对整体风貌形成具有价值和意义的建（构）筑物", "历史村镇，是指未被确定为国家、云南省的历史文化名镇、历史文化名村，经市人民政府批准公布为市级保护对象的村镇"⟩
theorem rule_1fb030bb8a9d_45 (e : Evidence) (i : Position) :
    review check_1fb030bb8a9d_45 e i = .listed ↔
    e.applies check_1fb030bb8a9d_45 i (words check_1fb030bb8a9d_45 i) = .yes ∧
    e.fact check_1fb030bb8a9d_45 i (words check_1fb030bb8a9d_45 i) = .yes :=
  positive_iff check_1fb030bb8a9d_45 e i
example : tests check_1fb030bb8a9d_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文节选
第二十五条（节选）　除下列情形外，在地下水禁止开采区内禁止取用地下水：（一）为保障地下工程施工安全和生产安全必须进行临时应急取（排）水；（二）为消除对公共安全或者公共利益的危害临时应急取水；
按引导语核对前两项的归属
-/
def check_f8648c4fb3c6_25 : Rule :=
  ⟨"除下列情形外，在地下水禁止开采区内禁止取用地下水", .member, "为保障地下工程施工安全和生产安全必须进行临时应急取（排）水", "为消除对公共安全或者公共利益的危害临时应急取水"⟩
theorem rule_f8648c4fb3c6_25 (e : Evidence) (i : Position) :
    review check_f8648c4fb3c6_25 e i = .listed ↔
    e.applies check_f8648c4fb3c6_25 i (words check_f8648c4fb3c6_25 i) = .yes ∧
    e.fact check_f8648c4fb3c6_25 i (words check_f8648c4fb3c6_25 i) = .yes :=
  positive_iff check_f8648c4fb3c6_25 e i
example : tests check_f8648c4fb3c6_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文节选
第二十六条（节选）　除第二十五条第一款规定的情形外，下列区域禁止取用地下水：（一）对水功能区水域使用功能造成重大损害的区域；（二）因地下水开采引发地面建筑物出现基础凹陷、墙体开裂等情形的区域；
按引导语核对前两项的归属
-/
def check_f8648c4fb3c6_26 : Rule :=
  ⟨"除第二十五条第一款规定的情形外，下列区域禁止取用地下水", .member, "对水功能区水域使用功能造成重大损害的区域", "因地下水开采引发地面建筑物出现基础凹陷、墙体开裂等情形的区域"⟩
theorem rule_f8648c4fb3c6_26 (e : Evidence) (i : Position) :
    review check_f8648c4fb3c6_26 e i = .listed ↔
    e.applies check_f8648c4fb3c6_26 i (words check_f8648c4fb3c6_26 i) = .yes ∧
    e.fact check_f8648c4fb3c6_26 i (words check_f8648c4fb3c6_26 i) = .yes :=
  positive_iff check_f8648c4fb3c6_26 e i
example : tests check_f8648c4fb3c6_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第四十八条（节选）　本条例下列用语的含义：（一）城市供水，是指城市公共供水和自建设施供水。（二）城市公共供水，是指城市公共供水单位以公共供水管道及其附属设施设备向用水单位和个人的生活、生产和其他各项建设提供用水。
按引导语核对前两项的归属
-/
def check_bc9b53592022_48 : Rule :=
  ⟨"本条例下列用语的含义", .member, "城市供水，是指城市公共供水和自建设施供水", "城市公共供水，是指城市公共供水单位以公共供水管道及其附属设施设备向用水单位和个人的生活、生产和其他各项建设提供用水"⟩
theorem rule_bc9b53592022_48 (e : Evidence) (i : Position) :
    review check_bc9b53592022_48 e i = .listed ↔
    e.applies check_bc9b53592022_48 i (words check_bc9b53592022_48 i) = .yes ∧
    e.fact check_bc9b53592022_48 i (words check_bc9b53592022_48 i) = .yes :=
  positive_iff check_bc9b53592022_48 e i
example : tests check_bc9b53592022_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
原文节选
第二十六条（节选）　禁止下列影响城市地下管线安全运行的行为：（一）压占地下管线进行建设;（二）损坏、占用或者擅自挪移地下管线;
按引导语核对前两项禁止事项
-/
def check_7ada2b8e38d2_26 : Rule :=
  ⟨"禁止下列影响城市地下管线安全运行的行为", .ban, "压占地下管线进行建设", "损坏、占用或者擅自挪移地下管线"⟩
theorem rule_7ada2b8e38d2_26 (e : Evidence) (i : Position) :
    review check_7ada2b8e38d2_26 e i = .prohibited ↔
    e.applies check_7ada2b8e38d2_26 i (words check_7ada2b8e38d2_26 i) = .yes ∧
    e.fact check_7ada2b8e38d2_26 i (words check_7ada2b8e38d2_26 i) = .yes :=
  positive_iff check_7ada2b8e38d2_26 e i
example : tests check_7ada2b8e38d2_26 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第三十四条（节选）　禁止下列影响城市轨道交通公共场所容貌和环境卫生的行为：（一）在列车、站台、站厅、通道、出入口或者其他城市轨道交通设施内擅自停放车辆、堆放杂物、摆摊设点、兜售及派发印刷品；（二）在列车、站台、站厅、通道、出入口或者其他城市轨道交通设施内吸烟、乞讨、卖艺、随地便溺、吐痰和吐口香糖、乱扔垃圾等废弃物；
按引导语核对前两项禁止事项
-/
def check_9fe057337e06_34 : Rule :=
  ⟨"禁止下列影响城市轨道交通公共场所容貌和环境卫生的行为", .ban, "在列车、站台、站厅、通道、出入口或者其他城市轨道交通设施内擅自停放车辆、堆放杂物、摆摊设点、兜售及派发印刷品", "在列车、站台、站厅、通道、出入口或者其他城市轨道交通设施内吸烟、乞讨、卖艺、随地便溺、吐痰和吐口香糖、乱扔垃圾等废弃物"⟩
theorem rule_9fe057337e06_34 (e : Evidence) (i : Position) :
    review check_9fe057337e06_34 e i = .prohibited ↔
    e.applies check_9fe057337e06_34 i (words check_9fe057337e06_34 i) = .yes ∧
    e.fact check_9fe057337e06_34 i (words check_9fe057337e06_34 i) = .yes :=
  positive_iff check_9fe057337e06_34 e i
example : tests check_9fe057337e06_34 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《昆明市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659
原文节选
第三十一条（节选）　违反本条例，有下列行为之一的，由城市道路行政主管部门分别给予行政处罚：（一）未取得设计、施工资格或者未按照资质等级承担城市道路设计、施工任务的，责令其停止设计、施工，并处1万元以上3万元以下罚款；（二）未按照技术规范进行城市道路设计、施工的，或者未按照设计图纸施工、擅自修改图纸的，责令限期改正，并处1万元以上3万元以下罚款；情节严重的，提请原发证部门吊销设计、施工资格证书；
按引导语核对前两项的归属
-/
def check_683f3652a228_31 : Rule :=
  ⟨"违反本条例，有下列行为之一的，由城市道路行政主管部门分别给予行政处罚", .member, "未取得设计、施工资格或者未按照资质等级承担城市道路设计、施工任务的，责令其停止设计、施工，并处1万元以上3万元以下罚款", "未按照技术规范进行城市道路设计、施工的，或者未按照设计图纸施工、擅自修改图纸的，责令限期改正，并处1万元以上3万元以下罚款；情节严重的，提请原发证部门吊销设计、施工资格证书"⟩
theorem rule_683f3652a228_31 (e : Evidence) (i : Position) :
    review check_683f3652a228_31 e i = .listed ↔
    e.applies check_683f3652a228_31 i (words check_683f3652a228_31 i) = .yes ∧
    e.fact check_683f3652a228_31 i (words check_683f3652a228_31 i) = .yes :=
  positive_iff check_683f3652a228_31 e i
example : tests check_683f3652a228_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2095431d4
原文节选
第十七条（节选）　因下列情形之一造成的人身伤害事故，学校应当依法承担相应责任：（一）学校提供的饮用水、食品、药品、生活用品等不符合国家、行业的质量标准或者安全要求的；（二）学校的校舍、场地、设施设备不符合国家安全标准的以及对其隐瞒、拖延向主管部门报告的;维护管理不当的；存在重大安全隐患未及时采取措施的；
按引导语核对前两项的归属
-/
def check_fe97ab6ebb28_17 : Rule :=
  ⟨"因下列情形之一造成的人身伤害事故，学校应当依法承担相应责任", .member, "学校提供的饮用水、食品、药品、生活用品等不符合国家、行业的质量标准或者安全要求的", "学校的校舍、场地、设施设备不符合国家安全标准的以及对其隐瞒、拖延向主管部门报告的;维护管理不当的；存在重大安全隐患未及时采取措施的"⟩
theorem rule_fe97ab6ebb28_17 (e : Evidence) (i : Position) :
    review check_fe97ab6ebb28_17 e i = .listed ↔
    e.applies check_fe97ab6ebb28_17 i (words check_fe97ab6ebb28_17 i) = .yes ∧
    e.fact check_fe97ab6ebb28_17 i (words check_fe97ab6ebb28_17 i) = .yes :=
  positive_iff check_fe97ab6ebb28_17 e i
example : tests check_fe97ab6ebb28_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2095431d4
原文节选
第十八条（节选）　因下列情形之一造成的人身伤害事故，学校行为有过错的，应当依法承担相应责任；学校行为无过错的，依法不承担责任：（一）学生自杀、自伤的；（二）学生自行上学、放学、返校、离校途中发生的；
按引导语核对前两项的归属
-/
def check_fe97ab6ebb28_18 : Rule :=
  ⟨"因下列情形之一造成的人身伤害事故，学校行为有过错的，应当依法承担相应责任；学校行为无过错的，依法不承担责任", .member, "学生自杀、自伤的", "学生自行上学、放学、返校、离校途中发生的"⟩
theorem rule_fe97ab6ebb28_18 (e : Evidence) (i : Position) :
    review check_fe97ab6ebb28_18 e i = .listed ↔
    e.applies check_fe97ab6ebb28_18 i (words check_fe97ab6ebb28_18 i) = .yes ∧
    e.fact check_fe97ab6ebb28_18 i (words check_fe97ab6ebb28_18 i) = .yes :=
  positive_iff check_fe97ab6ebb28_18 e i
example : tests check_fe97ab6ebb28_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2095431d4
原文节选
第十九条（节选）　因下列情形之一造成的人身伤害事故，学校已履行了相应职责，行为并无不当的，不承担责任，法律、法规另有规定的除外：（一）地震、雷击、风灾、洪水、泥石流等不可抗力；（二）学生有特异体质、特殊疾病、其他异常生理心理情况，学校不知道或者难以知道的；
按引导语核对前两项的归属
-/
def check_fe97ab6ebb28_19 : Rule :=
  ⟨"因下列情形之一造成的人身伤害事故，学校已履行了相应职责，行为并无不当的，不承担责任，法律、法规另有规定的除外", .member, "地震、雷击、风灾、洪水、泥石流等不可抗力", "学生有特异体质、特殊疾病、其他异常生理心理情况，学校不知道或者难以知道的"⟩
theorem rule_fe97ab6ebb28_19 (e : Evidence) (i : Position) :
    review check_fe97ab6ebb28_19 e i = .listed ↔
    e.applies check_fe97ab6ebb28_19 i (words check_fe97ab6ebb28_19 i) = .yes ∧
    e.fact check_fe97ab6ebb28_19 i (words check_fe97ab6ebb28_19 i) = .yes :=
  positive_iff check_fe97ab6ebb28_19 e i
example : tests check_fe97ab6ebb28_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e17916d8
原文节选
第二十二条（节选）　用人单位及有关人员有下列行为之一的，工会应当告知政府有关行政管理部门，有关行政管理部门应当依法及时作出处理；涉嫌犯罪的，由司法机关依法处理：（一）工会劳动法律监督员因履行本条例规定的职责而被解除劳动合同的；（二）拒绝、阻挠、刁难工会劳动法律监督员正常工作的；
按引导语核对前两项的归属
-/
def check_34dc228e38ec_22 : Rule :=
  ⟨"用人单位及有关人员有下列行为之一的，工会应当告知政府有关行政管理部门，有关行政管理部门应当依法及时作出处理；涉嫌犯罪的，由司法机关依法处理", .member, "工会劳动法律监督员因履行本条例规定的职责而被解除劳动合同的", "拒绝、阻挠、刁难工会劳动法律监督员正常工作的"⟩
theorem rule_34dc228e38ec_22 (e : Evidence) (i : Position) :
    review check_34dc228e38ec_22 e i = .listed ↔
    e.applies check_34dc228e38ec_22 i (words check_34dc228e38ec_22 i) = .yes ∧
    e.fact check_34dc228e38ec_22 i (words check_34dc228e38ec_22 i) = .yes :=
  positive_iff check_34dc228e38ec_22 e i
example : tests check_34dc228e38ec_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f60316ee
原文节选
第十七条（节选）　下列区域或者情形，禁止设置户外广告设施：（一）国家机关、学校、医院、文物保护单位的建筑物、构筑物及其规划控制地带和风景名胜区核心景区；（二）市、县（市、区）城市规划区范围内设立立柱式户外广告；
按引导语核对前两项禁止事项
-/
def check_9ba129a496f0_17 : Rule :=
  ⟨"下列区域或者情形，禁止设置户外广告设施", .ban, "国家机关、学校、医院、文物保护单位的建筑物、构筑物及其规划控制地带和风景名胜区核心景区", "市、县（市、区）城市规划区范围内设立立柱式户外广告"⟩
theorem rule_9ba129a496f0_17 (e : Evidence) (i : Position) :
    review check_9ba129a496f0_17 e i = .prohibited ↔
    e.applies check_9ba129a496f0_17 i (words check_9ba129a496f0_17 i) = .yes ∧
    e.fact check_9ba129a496f0_17 i (words check_9ba129a496f0_17 i) = .yes :=
  positive_iff check_9ba129a496f0_17 e i
example : tests check_9ba129a496f0_17 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文节选
第八条（节选）　禁止下列不文明行为：（一）随地吐痰、便溺，乱扔烟蒂、纸屑、塑料袋、食物残渣等垃圾，在非指定场所摆摊设点，随意排放或者倾倒污水、污物、焚烧垃圾；（二）在有禁烟标志的公共场所吸烟；
按引导语核对前两项禁止事项
-/
def check_7299504fe63b_8 : Rule :=
  ⟨"禁止下列不文明行为", .ban, "随地吐痰、便溺，乱扔烟蒂、纸屑、塑料袋、食物残渣等垃圾，在非指定场所摆摊设点，随意排放或者倾倒污水、污物、焚烧垃圾", "在有禁烟标志的公共场所吸烟"⟩
theorem rule_7299504fe63b_8 (e : Evidence) (i : Position) :
    review check_7299504fe63b_8 e i = .prohibited ↔
    e.applies check_7299504fe63b_8 i (words check_7299504fe63b_8 i) = .yes ∧
    e.fact check_7299504fe63b_8 i (words check_7299504fe63b_8 i) = .yes :=
  positive_iff check_7299504fe63b_8 e i
example : tests check_7299504fe63b_8 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文节选
第三十一条（节选）　公民、法人和其他组织不得买卖下列文物：(一)国有文物，但是国家允许的除外；(二)非国有馆藏珍贵文物；
按引导语核对前两项禁止事项
-/
def check_1205c19a06f3_31 : Rule :=
  ⟨"公民、法人和其他组织不得买卖下列文物", .ban, "国有文物，但是国家允许的除外", "非国有馆藏珍贵文物"⟩
theorem rule_1205c19a06f3_31 (e : Evidence) (i : Position) :
    review check_1205c19a06f3_31 e i = .prohibited ↔
    e.applies check_1205c19a06f3_31 i (words check_1205c19a06f3_31 i) = .yes ∧
    e.fact check_1205c19a06f3_31 i (words check_1205c19a06f3_31 i) = .yes :=
  positive_iff check_1205c19a06f3_31 e i
example : tests check_1205c19a06f3_31 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《昆明市旅游业监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26
原文节选
第三十六条（节选）　旅游业监察人员有下列行为之一的，由旅游行政主管部门给予行政处分；构成犯罪的，依法追究刑事责任：（一）玩忽职守或者滥用职权；（二）利用职权徇私舞弊、谋取私利；
按引导语核对前两项的归属
-/
def check_16951e37d460_36 : Rule :=
  ⟨"旅游业监察人员有下列行为之一的，由旅游行政主管部门给予行政处分；构成犯罪的，依法追究刑事责任", .member, "玩忽职守或者滥用职权", "利用职权徇私舞弊、谋取私利"⟩
theorem rule_16951e37d460_36 (e : Evidence) (i : Position) :
    review check_16951e37d460_36 e i = .listed ↔
    e.applies check_16951e37d460_36 i (words check_16951e37d460_36 i) = .yes ∧
    e.fact check_16951e37d460_36 i (words check_16951e37d460_36 i) = .yes :=
  positive_iff check_16951e37d460_36 e i
example : tests check_16951e37d460_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文节选
第十四条（节选）　职工死亡后，由其所在单位凭下列材料之一按规定发放丧葬费、抚恤费和遗属定期生活困难补助费：（一）殡仪馆出具的火化证明；（二）允许土葬的少数民族公民的死亡证明；
按引导语核对前两项的归属
-/
def check_966939bbf22f_14 : Rule :=
  ⟨"职工死亡后，由其所在单位凭下列材料之一按规定发放丧葬费、抚恤费和遗属定期生活困难补助费", .member, "殡仪馆出具的火化证明", "允许土葬的少数民族公民的死亡证明"⟩
theorem rule_966939bbf22f_14 (e : Evidence) (i : Position) :
    review check_966939bbf22f_14 e i = .listed ↔
    e.applies check_966939bbf22f_14 i (words check_966939bbf22f_14 i) = .yes ∧
    e.fact check_966939bbf22f_14 i (words check_966939bbf22f_14 i) = .yes :=
  positive_iff check_966939bbf22f_14 e i
example : tests check_966939bbf22f_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第六条（节选）　市、县（市、区）人民政府应当履行下列消防工作职责：（一）建立消防安全委员会，研究并协调解决消防工作中的重大问题；（二）与下一级人民政府、本级人民政府派出机构及有关部门签订年度消防工作目标责任书，并对完成情况定期进行考核；
按引导语核对前两项义务
-/
def check_30b2145e9465_6 : Rule :=
  ⟨"市、县（市、区）人民政府应当履行下列消防工作职责", .must, "建立消防安全委员会，研究并协调解决消防工作中的重大问题", "与下一级人民政府、本级人民政府派出机构及有关部门签订年度消防工作目标责任书，并对完成情况定期进行考核"⟩
theorem rule_30b2145e9465_6 (e : Evidence) (i : Position) :
    review check_30b2145e9465_6 e i = .fulfilled ↔
    e.applies check_30b2145e9465_6 i (words check_30b2145e9465_6 i) = .yes ∧
    e.fact check_30b2145e9465_6 i (words check_30b2145e9465_6 i) = .yes :=
  positive_iff check_30b2145e9465_6 e i
example : tests check_30b2145e9465_6 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第九条（节选）　乡（镇）人民政府和街道办事处应当履行下列消防工作职责：（一）建立消防安全委员会，明确消防安全管理部门和人员，定期召开联席会议，研究解决消防工作突出问题；（二）落实乡（镇）和村庄消防规划，加强城乡消防基础设施建设，改善消防安全条件；
按引导语核对前两项义务
-/
def check_30b2145e9465_9 : Rule :=
  ⟨"乡（镇）人民政府和街道办事处应当履行下列消防工作职责", .must, "建立消防安全委员会，明确消防安全管理部门和人员，定期召开联席会议，研究解决消防工作突出问题", "落实乡（镇）和村庄消防规划，加强城乡消防基础设施建设，改善消防安全条件"⟩
theorem rule_30b2145e9465_9 (e : Evidence) (i : Position) :
    review check_30b2145e9465_9 e i = .fulfilled ↔
    e.applies check_30b2145e9465_9 i (words check_30b2145e9465_9 i) = .yes ∧
    e.fact check_30b2145e9465_9 i (words check_30b2145e9465_9 i) = .yes :=
  positive_iff check_30b2145e9465_9 e i
example : tests check_30b2145e9465_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第三十四条（节选）　下列地方应当组建政府专职消防队：（一）消防站数量未达到国家《城市消防站建设标准》规定的主城区和其他县（市、区）人民政府所在地的镇；（二）国家和省级重点镇；
按引导语核对前两项的归属
-/
def check_30b2145e9465_34 : Rule :=
  ⟨"下列地方应当组建政府专职消防队", .member, "消防站数量未达到国家《城市消防站建设标准》规定的主城区和其他县（市、区）人民政府所在地的镇", "国家和省级重点镇"⟩
theorem rule_30b2145e9465_34 (e : Evidence) (i : Position) :
    review check_30b2145e9465_34 e i = .listed ↔
    e.applies check_30b2145e9465_34 i (words check_30b2145e9465_34 i) = .yes ∧
    e.fact check_30b2145e9465_34 i (words check_30b2145e9465_34 i) = .yes :=
  positive_iff check_30b2145e9465_34 e i
example : tests check_30b2145e9465_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8197d274f
原文节选
第十一条（节选）　申请办理《清真食品准营证》的，应当提交下列材料:（一）书面申请；（二）企业或者个体工商户名称预先核准通知书；
按引导语核对前两项义务
-/
def check_9134a8b2eaa8_11 : Rule :=
  ⟨"申请办理《清真食品准营证》的，应当提交下列材料", .must, "书面申请", "企业或者个体工商户名称预先核准通知书"⟩
theorem rule_9134a8b2eaa8_11 (e : Evidence) (i : Position) :
    review check_9134a8b2eaa8_11 e i = .fulfilled ↔
    e.applies check_9134a8b2eaa8_11 i (words check_9134a8b2eaa8_11 i) = .yes ∧
    e.fact check_9134a8b2eaa8_11 i (words check_9134a8b2eaa8_11 i) = .yes :=
  positive_iff check_9134a8b2eaa8_11 e i
example : tests check_9134a8b2eaa8_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《昆明市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8197d274f
原文节选
第二十五条（节选）　有关行政管理部门在清真食品监督管理中的主要职责是：（一）质量监督部门负责生产领域的清真食品质量以及假冒伪劣产品违法行为的查处；（二）工商部门负责流通领域假冒伪劣清真食品以及违法广告的查处；
按引导语核对前两项义务
-/
def check_9134a8b2eaa8_25 : Rule :=
  ⟨"有关行政管理部门在清真食品监督管理中的主要职责是", .must, "质量监督部门负责生产领域的清真食品质量以及假冒伪劣产品违法行为的查处", "工商部门负责流通领域假冒伪劣清真食品以及违法广告的查处"⟩
theorem rule_9134a8b2eaa8_25 (e : Evidence) (i : Position) :
    review check_9134a8b2eaa8_25 e i = .fulfilled ↔
    e.applies check_9134a8b2eaa8_25 i (words check_9134a8b2eaa8_25 i) = .yes ∧
    e.fact check_9134a8b2eaa8_25 i (words check_9134a8b2eaa8_25 i) = .yes :=
  positive_iff check_9134a8b2eaa8_25 e i
example : tests check_9134a8b2eaa8_25 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文节选
第六条（节选）　燃气管理部门履行下列职责：（一）负责燃气经营许可，实行许可证年度审验，定期向社会公布燃气经营许可证、燃气供应许可证、燃气燃烧器具安装维修许可证的发放情况，建立健全许可证档案管理制度；（二）负责审查燃气工程建设项目；
按引导语核对前两项义务
-/
def check_e1db376a4822_6 : Rule :=
  ⟨"燃气管理部门履行下列职责", .must, "负责燃气经营许可，实行许可证年度审验，定期向社会公布燃气经营许可证、燃气供应许可证、燃气燃烧器具安装维修许可证的发放情况，建立健全许可证档案管理制度", "负责审查燃气工程建设项目"⟩
theorem rule_e1db376a4822_6 (e : Evidence) (i : Position) :
    review check_e1db376a4822_6 e i = .fulfilled ↔
    e.applies check_e1db376a4822_6 i (words check_e1db376a4822_6 i) = .yes ∧
    e.fact check_e1db376a4822_6 i (words check_e1db376a4822_6 i) = .yes :=
  positive_iff check_e1db376a4822_6 e i
example : tests check_e1db376a4822_6 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文节选
第四十七条（节选）　本条例中有关用语的含义：（一）燃气设施，是燃气生产厂、燃气储配站、门站、气化站、混气站、加气站、灌装站、供应站、调压站、市政燃气管网等的总称，包括市政燃气设施、建筑区划内业主专有部分以外的燃气设施以及户内燃气设施等。（二）燃气燃烧器具，是指以燃气为燃料的燃烧器具，包括居民家庭和商业用户所使用的燃气灶、热水器、沸水器、采暖器、空调器等器具。
按引导语核对前两项的归属
-/
def check_e1db376a4822_47 : Rule :=
  ⟨"本条例中有关用语的含义", .member, "燃气设施，是燃气生产厂、燃气储配站、门站、气化站、混气站、加气站、灌装站、供应站、调压站、市政燃气管网等的总称，包括市政燃气设施、建筑区划内业主专有部分以外的燃气设施以及户内燃气设施等", "燃气燃烧器具，是指以燃气为燃料的燃烧器具，包括居民家庭和商业用户所使用的燃气灶、热水器、沸水器、采暖器、空调器等器具"⟩
theorem rule_e1db376a4822_47 (e : Evidence) (i : Position) :
    review check_e1db376a4822_47 e i = .listed ↔
    e.applies check_e1db376a4822_47 i (words check_e1db376a4822_47 i) = .yes ∧
    e.fact check_e1db376a4822_47 i (words check_e1db376a4822_47 i) = .yes :=
  positive_iff check_e1db376a4822_47 e i
example : tests check_e1db376a4822_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第三十八条（节选）　物业服务人应当按照物业服务合同的约定提供服务，遵守下列规定：（一）提供符合规定的物业服务；（二）告知业主、物业使用人安全、合理使用物业；
按引导语核对前两项的归属
-/
def check_d9b6de488bcc_38 : Rule :=
  ⟨"物业服务人应当按照物业服务合同的约定提供服务，遵守下列规定", .member, "提供符合规定的物业服务", "告知业主、物业使用人安全、合理使用物业"⟩
theorem rule_d9b6de488bcc_38 (e : Evidence) (i : Position) :
    review check_d9b6de488bcc_38 e i = .listed ↔
    e.applies check_d9b6de488bcc_38 i (words check_d9b6de488bcc_38 i) = .yes ∧
    e.fact check_d9b6de488bcc_38 i (words check_d9b6de488bcc_38 i) = .yes :=
  positive_iff check_d9b6de488bcc_38 e i
example : tests check_d9b6de488bcc_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文节选
第十七条（节选）　符合基本医疗保险药品目录、诊疗项目、医疗服务设施标准以及急诊、抢救等报销范围内的医疗费用，按照有关规定从社会医疗保险基金中支付，但有下列情形之一的除外：（一）应当从工伤保险基金中支付的；（二）应当由第三人负担的；
按引导语核对前两项的归属
-/
def check_b32455d340b4_17 : Rule :=
  ⟨"符合基本医疗保险药品目录、诊疗项目、医疗服务设施标准以及急诊、抢救等报销范围内的医疗费用，按照有关规定从社会医疗保险基金中支付，但有下列情形之一的除外", .member, "应当从工伤保险基金中支付的", "应当由第三人负担的"⟩
theorem rule_b32455d340b4_17 (e : Evidence) (i : Position) :
    review check_b32455d340b4_17 e i = .listed ↔
    e.applies check_b32455d340b4_17 i (words check_b32455d340b4_17 i) = .yes ∧
    e.fact check_b32455d340b4_17 i (words check_b32455d340b4_17 i) = .yes :=
  positive_iff check_b32455d340b4_17 e i
example : tests check_b32455d340b4_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第五十八条（节选）　违反本条例规定，有下列行为之一的，由行为人所在单位、村（居）民委员会或者老年人组织给予批评教育，责令改正；违反治安管理规定的，依法予以处罚；构成犯罪的，依法追究刑事责任：（一）歧视、侮辱、虐待或者遗弃老年人的；（二）赡养人拒不履行赡养义务的；
按引导语核对前两项的归属
-/
def check_5e3c948f57b0_58 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由行为人所在单位、村（居）民委员会或者老年人组织给予批评教育，责令改正；违反治安管理规定的，依法予以处罚；构成犯罪的，依法追究刑事责任", .member, "歧视、侮辱、虐待或者遗弃老年人的", "赡养人拒不履行赡养义务的"⟩
theorem rule_5e3c948f57b0_58 (e : Evidence) (i : Position) :
    review check_5e3c948f57b0_58 e i = .listed ↔
    e.applies check_5e3c948f57b0_58 i (words check_5e3c948f57b0_58 i) = .yes ∧
    e.fact check_5e3c948f57b0_58 i (words check_5e3c948f57b0_58 i) = .yes :=
  positive_iff check_5e3c948f57b0_58 e i
example : tests check_5e3c948f57b0_58 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第六十七条（节选）　公安机关交通管理部门及其交通警察有下列行为之一的，依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）不执行罚款决定与罚款收缴分离制度或者不按规定将依法收缴的费用、收缴的罚款及没收的违法所得全部上缴国库的；（二）利用职务上的便利收受他人财物或者谋取其他利益的；
按引导语核对前两项的归属
-/
def check_fbea430a187b_67 : Rule :=
  ⟨"公安机关交通管理部门及其交通警察有下列行为之一的，依法给予行政处分；构成犯罪的，依法追究刑事责任", .member, "不执行罚款决定与罚款收缴分离制度或者不按规定将依法收缴的费用、收缴的罚款及没收的违法所得全部上缴国库的", "利用职务上的便利收受他人财物或者谋取其他利益的"⟩
theorem rule_fbea430a187b_67 (e : Evidence) (i : Position) :
    review check_fbea430a187b_67 e i = .listed ↔
    e.applies check_fbea430a187b_67 i (words check_fbea430a187b_67 i) = .yes ∧
    e.fact check_fbea430a187b_67 i (words check_fbea430a187b_67 i) = .yes :=
  positive_iff check_fbea430a187b_67 e i
example : tests check_fbea430a187b_67 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第七十九条（节选）　驾驶机动车发生致人员重伤的交通事故，尚不构成犯罪的，按下列规定处罚：（一）承担事故主要责任的，暂扣机动车驾驶证6个月；（二）承担事故同等责任的，暂扣机动车驾驶证3个月；
按引导语核对前两项的归属
-/
def check_fbea430a187b_79 : Rule :=
  ⟨"驾驶机动车发生致人员重伤的交通事故，尚不构成犯罪的，按下列规定处罚", .member, "承担事故主要责任的，暂扣机动车驾驶证6个月", "承担事故同等责任的，暂扣机动车驾驶证3个月"⟩
theorem rule_fbea430a187b_79 (e : Evidence) (i : Position) :
    review check_fbea430a187b_79 e i = .listed ↔
    e.applies check_fbea430a187b_79 i (words check_fbea430a187b_79 i) = .yes ∧
    e.fact check_fbea430a187b_79 i (words check_fbea430a187b_79 i) = .yes :=
  positive_iff check_fbea430a187b_79 e i
example : tests check_fbea430a187b_79 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第八十条（节选）　驾驶机动车发生致人员死亡的交通事故，尚不构成犯罪的，按下列规定处罚：（一）承担事故同等责任的，暂扣机动车驾驶证6个月；（二）承担事故次要责任的，暂扣机动车驾驶证3个月。
按引导语核对前两项的归属
-/
def check_fbea430a187b_80 : Rule :=
  ⟨"驾驶机动车发生致人员死亡的交通事故，尚不构成犯罪的，按下列规定处罚", .member, "承担事故同等责任的，暂扣机动车驾驶证6个月", "承担事故次要责任的，暂扣机动车驾驶证3个月"⟩
theorem rule_fbea430a187b_80 (e : Evidence) (i : Position) :
    review check_fbea430a187b_80 e i = .listed ↔
    e.applies check_fbea430a187b_80 i (words check_fbea430a187b_80 i) = .yes ∧
    e.fact check_fbea430a187b_80 i (words check_fbea430a187b_80 i) = .yes :=
  positive_iff check_fbea430a187b_80 e i
example : tests check_fbea430a187b_80 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e68a7225af
原文节选
第二十五条（节选）　国家机关、国有公司、企业、事业单位、人民团体违反本条例规定，有下列情形之一的，对负有领导责任的主管人员和其他直接责任人员予以问责；构成犯罪的，依法追究刑事责任：（一）发现本单位人员涉嫌职务犯罪，不查处、不移送或者隐瞒不报的；（二）干扰、阻碍新闻媒体依法开展舆论监督的；
按引导语核对前两项的归属
-/
def check_42ecadf79dfa_25 : Rule :=
  ⟨"国家机关、国有公司、企业、事业单位、人民团体违反本条例规定，有下列情形之一的，对负有领导责任的主管人员和其他直接责任人员予以问责；构成犯罪的，依法追究刑事责任", .member, "发现本单位人员涉嫌职务犯罪，不查处、不移送或者隐瞒不报的", "干扰、阻碍新闻媒体依法开展舆论监督的"⟩
theorem rule_42ecadf79dfa_25 (e : Evidence) (i : Position) :
    review check_42ecadf79dfa_25 e i = .listed ↔
    e.applies check_42ecadf79dfa_25 i (words check_42ecadf79dfa_25 i) = .yes ∧
    e.fact check_42ecadf79dfa_25 i (words check_42ecadf79dfa_25 i) = .yes :=
  positive_iff check_42ecadf79dfa_25 e i
example : tests check_42ecadf79dfa_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
