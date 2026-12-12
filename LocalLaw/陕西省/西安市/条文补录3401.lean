import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第五十五条（节选）　文物行政部门和其他国家机关、开发区管理委员会及其工作人员，在不可移动文物保护工作中有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反本条例规定，不履行职责或者发现违法行为不予查处，造成严重后果的；（二）因不负责任造成文物保护单位损毁或者流失的；（三）贪污、挪用文物保护经费的；（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_01dfc3440344_55 : Rule := ⟨"文物行政部门和其他国家机关、开发区管理委员会及其工作人员，在不可移动文物保护工作中", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本条例规定，不履行职责或者发现违法行为不予查处，造成严重后果的", ["因不负责任造成文物保护单位损毁或者流失的", "贪污、挪用文物保护经费的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_01dfc3440344_55 (e : Evidence) :
    review check_01dfc3440344_55 e = .matched ↔ supported check_01dfc3440344_55 e :=
  matched_iff check_01dfc3440344_55 e
example : tests check_01dfc3440344_55 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《西安市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61
原文节选
第三十条（节选）　违反本条例第十四条第一款规定，机关、人民团体、国有企业事业单位未严格执行公务活动用餐管理规定和要求，造成餐饮浪费的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_c8d13dc5f9ba_30 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本条例第十四条第一款规定，机关、人民团体、国有企业事业单位未严格执行公务活动用餐管理规定和要求，造成餐饮浪费的", []⟩
theorem rule_c8d13dc5f9ba_30 (e : Evidence) :
    review check_c8d13dc5f9ba_30 e = .matched ↔ supported check_c8d13dc5f9ba_30 e :=
  matched_iff check_c8d13dc5f9ba_30 e
example : tests check_c8d13dc5f9ba_30 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文节选
第三十八条（节选）　城管执法部门及其工作人员滥用职权、玩忽职守、徇私舞弊，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）无法定依据或者不遵守法定程序实施行政处罚的；（二）无法定事由或者违反法定程序擅自改变已作出的行政处罚决定的；（三）刁难、侮辱、殴打或者唆使他人殴打当事人的；（四）故意损毁当事人财物的；（五）截留、挪用、私分罚款或者扣押、没收财物的；（六）索要、收受他人财物的；（七）要求当事人承担非法定义务的；（八）有其他违法执法行为的。
列举行为处分核对
-/
def check_48651fa8bb4e_38 : Rule := ⟨"城管执法部门及其工作人员滥用职权、玩忽职守、徇私舞弊，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "无法定依据或者不遵守法定程序实施行政处罚的", ["无法定事由或者违反法定程序擅自改变已作出的行政处罚决定的", "刁难、侮辱、殴打或者唆使他人殴打当事人的", "故意损毁当事人财物的", "截留、挪用、私分罚款或者扣押、没收财物的", "索要、收受他人财物的", "要求当事人承担非法定义务的", "有其他违法执法行为的"]⟩
theorem rule_48651fa8bb4e_38 (e : Evidence) :
    review check_48651fa8bb4e_38 e = .matched ↔ supported check_48651fa8bb4e_38 e :=
  matched_iff check_48651fa8bb4e_38 e
example : tests check_48651fa8bb4e_38 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文节选
第四十一条（节选）　执行本条例的行政管理部门及其工作人员不履行职责、玩忽职守、滥用职权、徇私舞弊的，由其所在单位或上级主管机关给予行政处分；
履职行为行政处分核对
-/
def check_db0e6432d667_41 : Rule := ⟨"", "由其所在单位或上级主管机关给予行政处分", some "其所在单位或上级主管机关", none, .administrative,
    "执行本条例的行政管理部门及其工作人员不履行职责、玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_db0e6432d667_41 (e : Evidence) :
    review check_db0e6432d667_41 e = .matched ↔ supported check_db0e6432d667_41 e :=
  matched_iff check_db0e6432d667_41 e
example : tests check_db0e6432d667_41 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第五十九条（节选）　违反本条例规定，市、区县人民政府职能部门及开发区管理委员会有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违法实施行政许可或者行政处罚的；（二）未履行民用建筑节能监督检查职责，造成严重后果的；（三）其他滥用职权、玩忽职守、徇私舞弊行为的。
列举行为处分核对
-/
def check_954c46650cc6_59 : Rule := ⟨"违反本条例规定，市、区县人民政府职能部门及开发区管理委员会", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违法实施行政许可或者行政处罚的", ["未履行民用建筑节能监督检查职责，造成严重后果的", "其他滥用职权、玩忽职守、徇私舞弊行为的"]⟩
theorem rule_954c46650cc6_59 (e : Evidence) :
    review check_954c46650cc6_59 e = .matched ↔ supported check_954c46650cc6_59 e :=
  matched_iff check_954c46650cc6_59 e
example : tests check_954c46650cc6_59 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
原文节选
第三十六条（节选）　气象主管机构及其所属气象台站、有关部门的工作人员对气象灾害瞒报、迟报或者玩忽职守导致漏报、错报的，依法给予行政处分；
履职行为行政处分核对
-/
def check_d54a50f9525d_36 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "气象主管机构及其所属气象台站、有关部门的工作人员对气象灾害瞒报、迟报或者玩忽职守导致漏报、错报的", []⟩
theorem rule_d54a50f9525d_36 (e : Evidence) :
    review check_d54a50f9525d_36 e = .matched ↔ supported check_d54a50f9525d_36 e :=
  matched_iff check_d54a50f9525d_36 e
example : tests check_d54a50f9525d_36 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第五十七条（节选）　湿地保护行政主管部门、湿地保护管理机构或者其他相关部门的工作人员，违反本条例规定，有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定执行湿地保护规划的；（二）未按照规定审核占用湿地申请的；（三）未依法履行湿地保护管理职责的；（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_216763adea20_57 : Rule := ⟨"湿地保护行政主管部门、湿地保护管理机构或者其他相关部门的工作人员，违反本条例规定，", "依法给予处分", none, none, .discipline,
    "未按照规定执行湿地保护规划的", ["未按照规定审核占用湿地申请的", "未依法履行湿地保护管理职责的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_216763adea20_57 (e : Evidence) :
    review check_216763adea20_57 e = .matched ↔ supported check_216763adea20_57 e :=
  matched_iff check_216763adea20_57 e
example : tests check_216763adea20_57 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文节选
第四十三条（节选）　国家机关工作人员在执行公务时滥用职权、玩忽职守、徇私舞弊的，依法给予处分；
履职行为处分核对
-/
def check_76c98eb6d021_43 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家机关工作人员在执行公务时滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_76c98eb6d021_43 (e : Evidence) :
    review check_76c98eb6d021_43 e = .matched ↔ supported check_76c98eb6d021_43 e :=
  matched_iff check_76c98eb6d021_43 e
example : tests check_76c98eb6d021_43 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《西安市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ca43766b58
原文节选
第二十五条（节选）　国家机关及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，由司法机关依法追究刑事责任：（一）越权批准占用蔬菜基地的；（二）对违法占用蔬菜基地行为不履行管理职责的；（三）未按规定标准补足菜地的；（四）截留、挪用、贪污罚没款物和收受贿赂的；（五）法律法规禁止的其他行为。
列举行为处分核对
-/
def check_3b62a3db8c7f_25 : Rule := ⟨"国家机关及其工作人员违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "越权批准占用蔬菜基地的", ["对违法占用蔬菜基地行为不履行管理职责的", "未按规定标准补足菜地的", "截留、挪用、贪污罚没款物和收受贿赂的", "法律法规禁止的其他行为"]⟩
theorem rule_3b62a3db8c7f_25 (e : Evidence) :
    review check_3b62a3db8c7f_25 e = .matched ↔ supported check_3b62a3db8c7f_25 e :=
  matched_iff check_3b62a3db8c7f_25 e
example : tests check_3b62a3db8c7f_25 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
