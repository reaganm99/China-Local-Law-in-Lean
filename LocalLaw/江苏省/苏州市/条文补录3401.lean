import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《苏州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
原文节选
第四十三条（节选）　本市各级人民政府及有关部门的工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊的，对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_fc0418839e1d_43 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "本市各级人民政府及有关部门的工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_fc0418839e1d_43 (e : Evidence) :
    review check_fc0418839e1d_43 e = .matched ↔ supported check_fc0418839e1d_43 e :=
  matched_iff check_fc0418839e1d_43 e
example : tests check_fc0418839e1d_43 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《苏州市古村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d08fed104b
原文节选
第三十二条（节选）　市、县级市（区）人民政府有关部门、镇人民政府及其工作人员在古村落保护中，违反本条例规定，有下列行为之一的，由所在单位或者上级主管机关对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，由司法机关依法追究刑事责任：（一）未按照规定组织编制、修改、公布古村落保护规划的；（二）未组织编制古村落内古建筑抢救修缮计划，未制定古村落保护具体实施方案的；（三）未落实古村落保护经费的；（四）未按照规划、计划和实施方案要求完成古村落风貌整治和古建筑抢救修缮工作，造成古村落格局破坏，或者古建筑坍塌、损毁的；（五）未按照规定落实古村落消防安全责任的；（六）未开展古村落动态监测、年度评估工作的；（七）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为行政处分核对
-/
def check_4b4dd3722bfd_32 : Rule := ⟨"市、县级市（区）人民政府有关部门、镇人民政府及其工作人员在古村落保护中，违反本条例规定，", "由所在单位或者上级主管机关对直接负责的主管人员和其他直接责任人员依法给予行政处分", some "所在单位或者上级主管机关", some "直接负责的主管人员和其他直接责任人员", .administrative,
    "未按照规定组织编制、修改、公布古村落保护规划的", ["未组织编制古村落内古建筑抢救修缮计划，未制定古村落保护具体实施方案的", "未落实古村落保护经费的", "未按照规划、计划和实施方案要求完成古村落风貌整治和古建筑抢救修缮工作，造成古村落格局破坏，或者古建筑坍塌、损毁的", "未按照规定落实古村落消防安全责任的", "未开展古村落动态监测、年度评估工作的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_4b4dd3722bfd_32 (e : Evidence) :
    review check_4b4dd3722bfd_32 e = .matched ↔ supported check_4b4dd3722bfd_32 e :=
  matched_iff check_4b4dd3722bfd_32 e
example : tests check_4b4dd3722bfd_32 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文节选
第四十三条（节选）　交通运输等有关部门及其工作人员在客运出租汽车监督管理工作中滥用职权、玩忽职守、徇私舞弊的，对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_b777bb285ffe_43 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "交通运输等有关部门及其工作人员在客运出租汽车监督管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_b777bb285ffe_43 (e : Evidence) :
    review check_b777bb285ffe_43 e = .matched ↔ supported check_b777bb285ffe_43 e :=
  matched_iff check_b777bb285ffe_43 e
example : tests check_b777bb285ffe_43 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第六十六条（节选）　公共管理和服务机构及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定收集、归集、共享、开放公共数据的；（二）未按照规定编制公共数据资源目录的；（三）未按照规定履行公共数据质量管理义务的；（四）违反规定，擅自新建跨部门、跨层级的公共数据平台和共享、开放通道，或者未按规定进行整合的；（五）未通过公共数据开放或者授权运营等法定渠道，擅自将公共数据提供给市场主体的。
列举行为处分核对
-/
def check_d4fabcc0b2f3_66 : Rule := ⟨"公共管理和服务机构及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未按照规定收集、归集、共享、开放公共数据的", ["未按照规定编制公共数据资源目录的", "未按照规定履行公共数据质量管理义务的", "违反规定，擅自新建跨部门、跨层级的公共数据平台和共享、开放通道，或者未按规定进行整合的", "未通过公共数据开放或者授权运营等法定渠道，擅自将公共数据提供给市场主体的"]⟩
theorem rule_d4fabcc0b2f3_66 (e : Evidence) :
    review check_d4fabcc0b2f3_66 e = .matched ↔ supported check_d4fabcc0b2f3_66 e :=
  matched_iff check_d4fabcc0b2f3_66 e
example : tests check_d4fabcc0b2f3_66 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《苏州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a54ef814060
原文节选
第三十六条（节选）　卫生健康行政部门、血站及其工作人员有下列行为之一的，由其所在单位或者上级主管机关对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定管理、使用献血工作经费的；（二）泄露献血者个人信息的；（三）其他未依法履行职责的。
列举行为处分核对
-/
def check_c99da1dd989b_36 : Rule := ⟨"卫生健康行政部门、血站及其工作人员", "由其所在单位或者上级主管机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "其所在单位或者上级主管机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未按照规定管理、使用献血工作经费的", ["泄露献血者个人信息的", "其他未依法履行职责的"]⟩
theorem rule_c99da1dd989b_36 (e : Evidence) :
    review check_c99da1dd989b_36 e = .matched ↔ supported check_c99da1dd989b_36 e :=
  matched_iff check_c99da1dd989b_36 e
example : tests check_c99da1dd989b_36 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《苏州市道路运输条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
原文节选
第四十四条（节选）　交通运输主管部门及道路运输管理机构的工作人员玩忽职守、滥用职权、徇私舞弊的，依法给予行政处分。
履职行为行政处分核对
-/
def check_03489d847355_44 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "交通运输主管部门及道路运输管理机构的工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_03489d847355_44 (e : Evidence) :
    review check_03489d847355_44 e = .matched ↔ supported check_03489d847355_44 e :=
  matched_iff check_03489d847355_44 e
example : tests check_03489d847355_44 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
