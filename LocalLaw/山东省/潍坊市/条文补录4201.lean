import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《潍坊市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738
原文节选
第三十三条（节选）　承办单位及12345热线工作人员有下列情形之一的，由上级主管部门或者有关机关责令改正；情节严重的，对负有责任的领导人员和直接责任人员依法给予处分：（一）有本条例第二十六条所列情形，经督办后仍未整改的；（二）办理热线事项弄虚作假的；（三）工作方式不规范，造成负面影响的；（四）泄露不应当公开数据信息的；（五）其他违反本条例的情形。
列举情形择一核对
-/
def check_fd39b590c43e_33 : Rule := ⟨"承办单位及12345热线工作人员有", "下列情形之一的，由上级主管部门或者有关机关责令改正；情节严重的，对负有责任的领导人员和直接责任人员依法给予处分",
    "有本条例第二十六条所列情形，经督办后仍未整改的", "办理热线事项弄虚作假的", ["工作方式不规范，造成负面影响的", "泄露不应当公开数据信息的", "其他违反本条例的情形"], some "其他违反本条例的情形"⟩
theorem rule_fd39b590c43e_33 (e : Evidence) :
    review check_fd39b590c43e_33 e = .triggered ↔ hit check_fd39b590c43e_33 e :=
  hit_iff check_fd39b590c43e_33 e
example : tests check_fd39b590c43e_33 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文节选
第十九条（节选）　对已具备供热条件的住宅小区，符合下列条件之一的，供热企业应当供热：（一）建筑节能达到百分之五十的，申请用热户数达到小区总户数百分之四十以上的；（二）建筑节能达不到百分之五十的，申请用热户数达到小区总户数百分之五十以上的。
列举条件择一核对
-/
def check_b895a1a5951d_19 : Rule := ⟨"对已具备供热条件的住宅小区，符合", "下列条件之一的，供热企业应当供热",
    "建筑节能达到百分之五十的，申请用热户数达到小区总户数百分之四十以上的", "建筑节能达不到百分之五十的，申请用热户数达到小区总户数百分之五十以上的", [], none⟩
theorem rule_b895a1a5951d_19 (e : Evidence) :
    review check_b895a1a5951d_19 e = .triggered ↔ hit check_b895a1a5951d_19 e :=
  hit_iff check_b895a1a5951d_19 e
example : tests check_b895a1a5951d_19 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文节选
第二十条（节选）　申请用热户数达不到第十九条规定比例，但符合下列情形之一的，供热企业应当供热：（一）新建住宅集中交房之日起二个采暖期内，房地产开发企业向供热企业补足缺口户数的基础热价的；（二）供热用热双方对供热温度、供热时间和缴费金额等协商后达成一致的。
列举情形择一核对
-/
def check_b895a1a5951d_20 : Rule := ⟨"申请用热户数达不到第十九条规定比例，但符合", "下列情形之一的，供热企业应当供热",
    "新建住宅集中交房之日起二个采暖期内，房地产开发企业向供热企业补足缺口户数的基础热价的", "供热用热双方对供热温度、供热时间和缴费金额等协商后达成一致的", [], none⟩
theorem rule_b895a1a5951d_20 (e : Evidence) :
    review check_b895a1a5951d_20 e = .triggered ↔ hit check_b895a1a5951d_20 e :=
  hit_iff check_b895a1a5951d_20 e
example : tests check_b895a1a5951d_20 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文节选
第三十七条（节选）　有下列情形之一的，电梯使用单位可以委托检验检测机构开展电梯安全评估，根据评估结论确定继续使用电梯的条件或者对电梯进行更新、改造、修理:（一）电梯故障率高、影响正常使用的;（二）电梯曾遭遇水浸、火灾、雷击、地震等灾害影响的;（三）其他需要进行安全评估的。
列举情形择一核对
-/
def check_fc4a37c559f5_37 : Rule := ⟨"有", "下列情形之一的，电梯使用单位可以委托检验检测机构开展电梯安全评估，根据评估结论确定继续使用电梯的条件或者对电梯进行更新、改造、修理",
    "电梯故障率高、影响正常使用的", "电梯曾遭遇水浸、火灾、雷击、地震等灾害影响的", ["其他需要进行安全评估的"], some "其他需要进行安全评估的"⟩
theorem rule_fc4a37c559f5_37 (e : Evidence) :
    review check_fc4a37c559f5_37 e = .triggered ↔ hit check_fc4a37c559f5_37 e :=
  hit_iff check_fc4a37c559f5_37 e
example : tests check_fc4a37c559f5_37 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文节选
第五十条（节选）　违反本条例规定，特种设备安全监督管理部门及其工作人员有下列情形之一的，由其上级机关或者监察机关责令改正；对直接负责的主管人员和其他直接责任人员，依法给予处分：（一）发现违法行为未依法进行查处的；（二）发现在用电梯存在严重事故隐患未依法进行处理的；（三）接到报告或者投诉、举报未按照规定及时处理的；（四）在电梯事故应急救援工作中失职的；（五）违法实施行政处罚的；（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举情形择一核对
-/
def check_fc4a37c559f5_50 : Rule := ⟨"违反本条例规定，特种设备安全监督管理部门及其工作人员有", "下列情形之一的，由其上级机关或者监察机关责令改正；对直接负责的主管人员和其他直接责任人员，依法给予处分",
    "发现违法行为未依法进行查处的", "发现在用电梯存在严重事故隐患未依法进行处理的", ["接到报告或者投诉、举报未按照规定及时处理的", "在电梯事故应急救援工作中失职的", "违法实施行政处罚的", "其他滥用职权、玩忽职守、徇私舞弊的行为"], some "其他滥用职权、玩忽职守、徇私舞弊的行为"⟩
theorem rule_fc4a37c559f5_50 (e : Evidence) :
    review check_fc4a37c559f5_50 e = .triggered ↔ hit check_fc4a37c559f5_50 e :=
  hit_iff check_fc4a37c559f5_50 e
example : tests check_fc4a37c559f5_50 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文节选
第三十三条（节选）　违反本条例规定，国家机关及其工作人员有下列情形之一的，由潍坊市人民政府、青州市人民政府或者有关行政主管部门责令其改正，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照法定程序组织编制、修改保护规划的；（二）未按照法定程序或者未按照保护规划的要求履行审批职责的；（三）未依法对保护对象的保护状况实施监督检查，或者对经批准的保护对象的修缮、利用情况监管不力的；（四）滥用职权、玩忽职守、徇私舞弊的；（五）法律法规规定的其他违法行为。
列举情形择一核对
-/
def check_b4d17d614b45_33 : Rule := ⟨"违反本条例规定，国家机关及其工作人员有", "下列情形之一的，由潍坊市人民政府、青州市人民政府或者有关行政主管部门责令其改正，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任",
    "未按照法定程序组织编制、修改保护规划的", "未按照法定程序或者未按照保护规划的要求履行审批职责的", ["未依法对保护对象的保护状况实施监督检查，或者对经批准的保护对象的修缮、利用情况监管不力的", "滥用职权、玩忽职守、徇私舞弊的", "法律法规规定的其他违法行为"], some "法律法规规定的其他违法行为"⟩
theorem rule_b4d17d614b45_33 (e : Evidence) :
    review check_b4d17d614b45_33 e = .triggered ↔ hit check_b4d17d614b45_33 e :=
  hit_iff check_b4d17d614b45_33 e
example : tests check_b4d17d614b45_33 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
