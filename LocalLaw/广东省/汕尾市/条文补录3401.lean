import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《汕尾市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5
原文节选
第四十二条（节选）　城市管理行政主管部门和有关部门及其工作人员滥用职权、玩忽职守、徇私舞弊，有下列情形之一的，由所在单位或者上级主管部门、监察机关依法给予处分；构成犯罪的，依法追究刑事责任：（一）无法定依据或者违反法定程序执法，损害公民、法人或者其他组织合法权益的；（二）截留、私分或者变相私分没收的违法所得、非法财物以及查封、扣押的财物或者罚款的；（三）包庇、纵容违法行为人的；（四）利用职务上的便利，索要、收受当事人财物的；（五）要求当事人承担超出法律、法规规定义务的；（六）欺骗、引诱当事人实施违法行为的；（七）法律、法规规定的其他情形。
列举行为处分核对
-/
def check_a24f30ef88c4_42 : Rule := ⟨"城市管理行政主管部门和有关部门及其工作人员滥用职权、玩忽职守、徇私舞弊，", "由所在单位或者上级主管部门、监察机关依法给予处分", some "所在单位或者上级主管部门、监察机关", none, .discipline,
    "无法定依据或者违反法定程序执法，损害公民、法人或者其他组织合法权益的", ["截留、私分或者变相私分没收的违法所得、非法财物以及查封、扣押的财物或者罚款的", "包庇、纵容违法行为人的", "利用职务上的便利，索要、收受当事人财物的", "要求当事人承担超出法律、法规规定义务的", "欺骗、引诱当事人实施违法行为的", "法律、法规规定的其他情形"]⟩
theorem rule_a24f30ef88c4_42 (e : Evidence) :
    review check_a24f30ef88c4_42 e = .matched ↔ supported check_a24f30ef88c4_42 e :=
  matched_iff check_a24f30ef88c4_42 e
example : tests check_a24f30ef88c4_42 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《汕尾市居住出租房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e1c164d30e84
原文节选
第三十七条（节选）　负有居住出租房屋监督管理职责的部门及其工作人员违反本规定，有以下情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分;
履职行为处分核对
-/
def check_1f7a8b958c6a_37 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "负有居住出租房屋监督管理职责的部门及其工作人员违反本规定，有以下情形之一的", []⟩
theorem rule_1f7a8b958c6a_37 (e : Evidence) :
    review check_1f7a8b958c6a_37 e = .matched ↔ supported check_1f7a8b958c6a_37 e :=
  matched_iff check_1f7a8b958c6a_37 e
example : tests check_1f7a8b958c6a_37 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第四十二条（节选）　市、县级人民政府、有关部门及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）无正当理由不执行或者擅自变更文化旅游发展规划的；（二）不按规定制定或启动文化旅游突发事件应急预案，造成严重影响的；（三）不按规定发布旅游信息，造成旅游活动秩序混乱等严重后果的；（四）不履行监督检查职责或者发现违法行为不予查处的；（五）无正当理由拒绝受理或不按规定时限办理文化旅游投诉的；（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_fb670b6773b9_42 : Rule := ⟨"市、县级人民政府、有关部门及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "无正当理由不执行或者擅自变更文化旅游发展规划的", ["不按规定制定或启动文化旅游突发事件应急预案，造成严重影响的", "不按规定发布旅游信息，造成旅游活动秩序混乱等严重后果的", "不履行监督检查职责或者发现违法行为不予查处的", "无正当理由拒绝受理或不按规定时限办理文化旅游投诉的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_fb670b6773b9_42 (e : Evidence) :
    review check_fb670b6773b9_42 e = .matched ↔ supported check_fb670b6773b9_42 e :=
  matched_iff check_fb670b6773b9_42 e
example : tests check_fb670b6773b9_42 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《汕尾市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b
原文节选
第二十七条（节选）　本市各级人民政府及其负有水生态环境保护监督管理职责的部门有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未依法履行监督管理职责，造成水污染事件的；（二）违法实施行政许可、行政强制、行政处罚的；（三）发现水生态环境违法行为不予查处或者有其他包庇行为的；（四）篡改、伪造监测数据的；（五）截留、挤占或者挪用生态保护补偿资金的；（六）依法应当公开水生态环境信息而未公开的；（七）有关法律法规规定的其他违法行为。
列举行为处分核对
-/
def check_bf13a5c89a4c_27 : Rule := ⟨"本市各级人民政府及其负有水生态环境保护监督管理职责的部门", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未依法履行监督管理职责，造成水污染事件的", ["违法实施行政许可、行政强制、行政处罚的", "发现水生态环境违法行为不予查处或者有其他包庇行为的", "篡改、伪造监测数据的", "截留、挤占或者挪用生态保护补偿资金的", "依法应当公开水生态环境信息而未公开的", "有关法律法规规定的其他违法行为"]⟩
theorem rule_bf13a5c89a4c_27 (e : Evidence) :
    review check_bf13a5c89a4c_27 e = .matched ↔ supported check_bf13a5c89a4c_27 e :=
  matched_iff check_bf13a5c89a4c_27 e
example : tests check_bf13a5c89a4c_27 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《汕尾市海砂资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
原文节选
第三十五条（节选）　市、县级人民政府、有关部门及其工作人员，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违法批准港池、航道疏浚，或者对疏浚活动疏于监管的；（二）未按照规定建立和执行海砂资源保护与利用监督巡查制度的；（三）对违法行为不及时调查处理或者移送处理的；（四）接到投诉、举报不及时核实、处理的；（五）泄露投诉人、举报人信息的；（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_6e496d53be81_35 : Rule := ⟨"市、县级人民政府、有关部门及其工作人员，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违法批准港池、航道疏浚，或者对疏浚活动疏于监管的", ["未按照规定建立和执行海砂资源保护与利用监督巡查制度的", "对违法行为不及时调查处理或者移送处理的", "接到投诉、举报不及时核实、处理的", "泄露投诉人、举报人信息的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_6e496d53be81_35 (e : Evidence) :
    review check_6e496d53be81_35 e = .matched ↔ supported check_6e496d53be81_35 e :=
  matched_iff check_6e496d53be81_35 e
example : tests check_6e496d53be81_35 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
