import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《辽宁省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8330213b2fae
原文节选
第三十四条（节选）　国有资产监督管理机构和其他负有国有资产监督管理职责的部门的工作人员玩忽职守、滥用职权、徇私舞弊的，由所在单位或者上级主管部门依法给予处分。
履职行为处分核对
-/
def check_67cfe99e8bb9_34 : Rule := ⟨"", "由所在单位或者上级主管部门依法给予处分", some "所在单位或者上级主管部门", none, .discipline,
    "国有资产监督管理机构和其他负有国有资产监督管理职责的部门的工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_67cfe99e8bb9_34 (e : Evidence) :
    review check_67cfe99e8bb9_34 e = .matched ↔ supported check_67cfe99e8bb9_34 e :=
  matched_iff check_67cfe99e8bb9_34 e
example : tests check_67cfe99e8bb9_34 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《辽宁省会计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6
原文节选
第三十五条（节选）　财政部门工作人员有下列情形之一的，依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）依法应当办理会计从业资格证书而不予办理或者对不符合法定条件的人员办理会计从业资格证书的；（二）对不符合设立代理记账条件的机构颁发代理记账许可证书的；（三）利用职务之便收受他人财物或者谋取其他非法利益的；（四）在监督检查中泄露国家秘密和商业秘密的；（五）超越法定职权或者违反法定程序实施行政处罚的；（六）其他未依法履行会计监督管理职责的行为。
列举行为行政处分核对
-/
def check_b2252afcbf85_35 : Rule := ⟨"财政部门工作人员", "依法给予行政处分", none, none, .administrative,
    "依法应当办理会计从业资格证书而不予办理或者对不符合法定条件的人员办理会计从业资格证书的", ["对不符合设立代理记账条件的机构颁发代理记账许可证书的", "利用职务之便收受他人财物或者谋取其他非法利益的", "在监督检查中泄露国家秘密和商业秘密的", "超越法定职权或者违反法定程序实施行政处罚的", "其他未依法履行会计监督管理职责的行为"]⟩
theorem rule_b2252afcbf85_35 (e : Evidence) :
    review check_b2252afcbf85_35 e = .matched ↔ supported check_b2252afcbf85_35 e :=
  matched_iff check_b2252afcbf85_35 e
example : tests check_b2252afcbf85_35 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文节选
第四十九条（节选）　交通运输主管部门、公路管理机构的工作人员有下列行为之一的，由所在单位或者上级主管部门依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）在监督管理工程质量和工程安全中不依法履行职责的；（二）截留、挤占、挪用公路专项资金的；（三）擅自使用停放和暂扣车辆或者由于管理不善致使停放和暂扣车辆严重受损或者灭失的；（四）打击、陷害、报复控告人或者检举人的；（五）其他徇私舞弊、滥用职权、玩忽职守的。
列举行为行政处分核对
-/
def check_fd7c93069473_49 : Rule := ⟨"交通运输主管部门、公路管理机构的工作人员", "由所在单位或者上级主管部门依法给予行政处分", some "所在单位或者上级主管部门", none, .administrative,
    "在监督管理工程质量和工程安全中不依法履行职责的", ["截留、挤占、挪用公路专项资金的", "擅自使用停放和暂扣车辆或者由于管理不善致使停放和暂扣车辆严重受损或者灭失的", "打击、陷害、报复控告人或者检举人的", "其他徇私舞弊、滥用职权、玩忽职守的"]⟩
theorem rule_fd7c93069473_49 (e : Evidence) :
    review check_fd7c93069473_49 e = .matched ↔ supported check_fd7c93069473_49 e :=
  matched_iff check_fd7c93069473_49 e
example : tests check_fd7c93069473_49 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《辽宁省农业资源综合管理与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
原文节选
第三十六条（节选）　农业资源管理部门的工作人员滥用职权、玩忽职守、徇私舞弊的，由其所在单位或上级主管机关给予行政处分；
履职行为行政处分核对
-/
def check_fab2807a45f4_36 : Rule := ⟨"", "由其所在单位或上级主管机关给予行政处分", some "其所在单位或上级主管机关", none, .administrative,
    "农业资源管理部门的工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_fab2807a45f4_36 (e : Evidence) :
    review check_fab2807a45f4_36 e = .matched ↔ supported check_fab2807a45f4_36 e :=
  matched_iff check_fab2807a45f4_36 e
example : tests check_fab2807a45f4_36 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《辽宁省地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202bdcc10323c
原文节选
第三十二条（节选）　水行政主管部门工作人员有下列情形之一的，由其所在单位或者上级主管部门给予行政处分；构成犯罪的，依法追究刑事责任：（一）违法批准取水许可申请，发放取水许可证的；（二）违法收取和擅自免征、减征地下水水资源费的；（三）发现违法行为不予查处的；（四）擅自更改取水计划指标的；（五）有其他滥用职权、徇私舞弊、玩忽职守行为的。
列举行为行政处分核对
-/
def check_696461d51eb4_32 : Rule := ⟨"水行政主管部门工作人员", "由其所在单位或者上级主管部门给予行政处分", some "其所在单位或者上级主管部门", none, .administrative,
    "违法批准取水许可申请，发放取水许可证的", ["违法收取和擅自免征、减征地下水水资源费的", "发现违法行为不予查处的", "擅自更改取水计划指标的", "有其他滥用职权、徇私舞弊、玩忽职守行为的"]⟩
theorem rule_696461d51eb4_32 (e : Evidence) :
    review check_696461d51eb4_32 e = .matched ↔ supported check_696461d51eb4_32 e :=
  matched_iff check_696461d51eb4_32 e
example : tests check_696461d51eb4_32 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《辽宁省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ff8f0507480
原文节选
第二十八条（节选）　县以上人民政府自然资源主管部门及其他有关部门工作人员违反本条例规定，有下列行为之一的，由所在单位或者上级主管部门依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）对不符合规定的审批事项予以批准的；（二）不履行地质环境保护监督管理职责，发现破坏地质环境的违法行为不予查处的；（三）对已经发现的重大地质灾害隐患未及时报告的；（四）对已经发现应当保护的地质遗迹没有采取必要保护措施的；（五）有其他玩忽职守、滥用职权、徇私舞弊行为的。
列举行为行政处分核对
-/
def check_cf5fb2bd5728_28 : Rule := ⟨"县以上人民政府自然资源主管部门及其他有关部门工作人员违反本条例规定，", "由所在单位或者上级主管部门依法给予行政处分", some "所在单位或者上级主管部门", none, .administrative,
    "对不符合规定的审批事项予以批准的", ["不履行地质环境保护监督管理职责，发现破坏地质环境的违法行为不予查处的", "对已经发现的重大地质灾害隐患未及时报告的", "对已经发现应当保护的地质遗迹没有采取必要保护措施的", "有其他玩忽职守、滥用职权、徇私舞弊行为的"]⟩
theorem rule_cf5fb2bd5728_28 (e : Evidence) :
    review check_cf5fb2bd5728_28 e = .matched ↔ supported check_cf5fb2bd5728_28 e :=
  matched_iff check_cf5fb2bd5728_28 e
example : tests check_cf5fb2bd5728_28 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文节选
第四十七条（节选）　供热行政主管部门和其他有关部门及其工作人员违反本条例规定，有下列行为之一的，由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）擅自变更经批准的供热专项规划的；（二）未依法审批供热工程项目和供热经营许可证的；（三）未依法审批供热单位停业、歇业的；（四）贪污、挪用供热建设资金、供热救助资金的；（五）未依法履行对供热单位的监督检查职责的；（六）接到供用热举报和投诉拒不受理或者不及时处理，以及发现违法行为拒不查处的；（七）未制定对供热单位的应急接管预案的；（八）出现供热突发事件，未及时采取应急措施，造成严重后果的；（九）有其他滥用职权、玩忽职守、徇私舞弊行为的。
列举行为处分核对
-/
def check_0020b69fd860_47 : Rule := ⟨"供热行政主管部门和其他有关部门及其工作人员违反本条例规定，", "由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员，依法给予处分", some "其所在单位或者上级主管部门", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "擅自变更经批准的供热专项规划的", ["未依法审批供热工程项目和供热经营许可证的", "未依法审批供热单位停业、歇业的", "贪污、挪用供热建设资金、供热救助资金的", "未依法履行对供热单位的监督检查职责的", "接到供用热举报和投诉拒不受理或者不及时处理，以及发现违法行为拒不查处的", "未制定对供热单位的应急接管预案的", "出现供热突发事件，未及时采取应急措施，造成严重后果的", "有其他滥用职权、玩忽职守、徇私舞弊行为的"]⟩
theorem rule_0020b69fd860_47 (e : Evidence) :
    review check_0020b69fd860_47 e = .matched ↔ supported check_0020b69fd860_47 e :=
  matched_iff check_0020b69fd860_47 e
example : tests check_0020b69fd860_47 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第四十七条（节选）　违反本条例规定，教育等有关行政部门工作人员有下列情形之一的，依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）在幼儿园评估定级和年检工作中收受贿赂、弄虚作假；（二）对学前教育违法行为不予查处，造成不良社会影响；（三）违法办理登记注册或者办学许可手续；（四）参与学前教育办学活动从中牟利；（五）其他滥用职权、徇私舞弊、玩忽职守的行为。
列举行为行政处分核对
-/
def check_c9f258317277_47 : Rule := ⟨"违反本条例规定，教育等有关行政部门工作人员", "依法给予行政处分", none, none, .administrative,
    "在幼儿园评估定级和年检工作中收受贿赂、弄虚作假", ["对学前教育违法行为不予查处，造成不良社会影响", "违法办理登记注册或者办学许可手续", "参与学前教育办学活动从中牟利", "其他滥用职权、徇私舞弊、玩忽职守的行为"]⟩
theorem rule_c9f258317277_47 (e : Evidence) :
    review check_c9f258317277_47 e = .matched ↔ supported check_c9f258317277_47 e :=
  matched_iff check_c9f258317277_47 e
example : tests check_c9f258317277_47 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《辽宁省学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee
原文节选
第四十三条（节选）　学校主管部门和其他有关行政部门的工作人员在学校安全管理工作中，徇私舞弊、滥用职权、玩忽职守的，由其所在单位或者上级主管部门依法给予行政处分；
履职行为行政处分核对
-/
def check_343cf70ce6f5_43 : Rule := ⟨"", "由其所在单位或者上级主管部门依法给予行政处分", some "其所在单位或者上级主管部门", none, .administrative,
    "学校主管部门和其他有关行政部门的工作人员在学校安全管理工作中，徇私舞弊、滥用职权、玩忽职守的", []⟩
theorem rule_343cf70ce6f5_43 (e : Evidence) :
    review check_343cf70ce6f5_43 e = .matched ↔ supported check_343cf70ce6f5_43 e :=
  matched_iff check_343cf70ce6f5_43 e
example : tests check_343cf70ce6f5_43 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
原文节选
第三十九条（节选）　水行政主管部门或者其他主管部门以及水工程管理单位的工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管机关给予行政处分；
履职行为行政处分核对
-/
def check_4f3523a4c652_39 : Rule := ⟨"", "由其所在单位或者上级主管机关给予行政处分", some "其所在单位或者上级主管机关", none, .administrative,
    "水行政主管部门或者其他主管部门以及水工程管理单位的工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_4f3523a4c652_39 (e : Evidence) :
    review check_4f3523a4c652_39 e = .matched ↔ supported check_4f3523a4c652_39 e :=
  matched_iff check_4f3523a4c652_39 e
example : tests check_4f3523a4c652_39 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《辽宁省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862ca1421d6
原文节选
第三十八条（节选）　违反本条例规定，人力资源社会保障等有关行政部门、公共就业服务机构及其工作人员有下列情形之一的，对直接负责的主管人员和直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）因不履行促进就业职责或者重大决策失误导致突发大规模失业，引发群体性事件或者产生严重不良社会影响的；（二）提供公共就业服务有明显就业歧视行为或者从中营利的；（三）对人力资源服务机构和职业培训机构疏于管理，造成不良影响的；（四）截留、侵占、挪用政府补贴等就业专项资金的；（五）其他滥用职权、徇私舞弊、玩忽职守的行为。
列举行为行政处分核对
-/
def check_baf4a6cf44c1_38 : Rule := ⟨"违反本条例规定，人力资源社会保障等有关行政部门、公共就业服务机构及其工作人员", "对直接负责的主管人员和直接责任人员依法给予行政处分", none, some "直接负责的主管人员和直接责任人员", .administrative,
    "因不履行促进就业职责或者重大决策失误导致突发大规模失业，引发群体性事件或者产生严重不良社会影响的", ["提供公共就业服务有明显就业歧视行为或者从中营利的", "对人力资源服务机构和职业培训机构疏于管理，造成不良影响的", "截留、侵占、挪用政府补贴等就业专项资金的", "其他滥用职权、徇私舞弊、玩忽职守的行为"]⟩
theorem rule_baf4a6cf44c1_38 (e : Evidence) :
    review check_baf4a6cf44c1_38 e = .matched ↔ supported check_baf4a6cf44c1_38 e :=
  matched_iff check_baf4a6cf44c1_38 e
example : tests check_baf4a6cf44c1_38 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《辽宁省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701723a56c2571874
原文节选
第二十九条（节选）　林业行政主管部门及其林木种子管理机构工作人员有下列行为之一的，由其所在单位或者上级主管部门给予行政处分；构成犯罪的，依法追究刑事责任：（一）参与林木种子生产、经营活动的；（二）违反规定发放林木种子生产、经营许可证的；（三）实施行政许可和监督检查违反规定收费的；（四）非法干预林木种子生产经营者自主权的；（五）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为行政处分核对
-/
def check_ad0f5e45c51b_29 : Rule := ⟨"林业行政主管部门及其林木种子管理机构工作人员", "由其所在单位或者上级主管部门给予行政处分", some "其所在单位或者上级主管部门", none, .administrative,
    "参与林木种子生产、经营活动的", ["违反规定发放林木种子生产、经营许可证的", "实施行政许可和监督检查违反规定收费的", "非法干预林木种子生产经营者自主权的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_ad0f5e45c51b_29 (e : Evidence) :
    review check_ad0f5e45c51b_29 e = .matched ↔ supported check_ad0f5e45c51b_29 e :=
  matched_iff check_ad0f5e45c51b_29 e
example : tests check_ad0f5e45c51b_29 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第五十七条（节选）　有关行政管理部门及其工作人员，违反本条例有下列行为之一的，由所在单位或者上级主管部门、监察机关对直接负责的主管人员和其他责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）对消费者符合受理条件的投诉拒绝受理或者对消费者的投诉拖延不处理的；（二）在处理投诉中与经营者串通故意刁难消费者，使消费者合法权益得不到保护的；（三）发现危害人身、财产安全的商品或者服务，未及时责令经营者停止销售商品或者提供服务的；（四）包庇、放纵经营者侵害消费者合法权益的行为，或者阻挠、干预对经营者的违法行为进行查处的；（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为行政处分核对
-/
def check_7a9adcfda7c8_57 : Rule := ⟨"有关行政管理部门及其工作人员，违反本条例", "由所在单位或者上级主管部门、监察机关对直接负责的主管人员和其他责任人员依法给予行政处分", some "所在单位或者上级主管部门、监察机关", some "直接负责的主管人员和其他责任人员", .administrative,
    "对消费者符合受理条件的投诉拒绝受理或者对消费者的投诉拖延不处理的", ["在处理投诉中与经营者串通故意刁难消费者，使消费者合法权益得不到保护的", "发现危害人身、财产安全的商品或者服务，未及时责令经营者停止销售商品或者提供服务的", "包庇、放纵经营者侵害消费者合法权益的行为，或者阻挠、干预对经营者的违法行为进行查处的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_7a9adcfda7c8_57 (e : Evidence) :
    review check_7a9adcfda7c8_57 e = .matched ↔ supported check_7a9adcfda7c8_57 e :=
  matched_iff check_7a9adcfda7c8_57 e
example : tests check_7a9adcfda7c8_57 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第六十六条（节选）　住房和城乡建设部门、消防救援机构的工作人员在消防工作中滥用职权、玩忽职守、徇私舞弊，有下列行为之一，依法给予处分；构成犯罪的，依法追究刑事责任：（一）在消防监督检查、建设工程审查验收、火灾事故调查、消防产品监督中为本人或者他人谋取不正当利益的；（二）利用职权干扰消防行政许可和消防监督检查工作的；（三）利用职务关系从事与消防有关的生产经营活动的；（四）对举报、投诉或者发现的消防违法行为未调查处理导致发生火灾事故的；（五）违法实施行政处罚或者行政强制措施的；（六）发现重大火灾隐患不及时通知有关单位或者个人采取措施消除隐患的；（七）其他徇私舞弊、滥用职权、玩忽职守的行为。
列举行为处分核对
-/
def check_7de84bb45287_66 : Rule := ⟨"住房和城乡建设部门、消防救援机构的工作人员在消防工作中滥用职权、玩忽职守、徇私舞弊，", "依法给予处分", none, none, .discipline,
    "在消防监督检查、建设工程审查验收、火灾事故调查、消防产品监督中为本人或者他人谋取不正当利益的", ["利用职权干扰消防行政许可和消防监督检查工作的", "利用职务关系从事与消防有关的生产经营活动的", "对举报、投诉或者发现的消防违法行为未调查处理导致发生火灾事故的", "违法实施行政处罚或者行政强制措施的", "发现重大火灾隐患不及时通知有关单位或者个人采取措施消除隐患的", "其他徇私舞弊、滥用职权、玩忽职守的行为"]⟩
theorem rule_7de84bb45287_66 (e : Evidence) :
    review check_7de84bb45287_66 e = .matched ↔ supported check_7de84bb45287_66 e :=
  matched_iff check_7de84bb45287_66 e
example : tests check_7de84bb45287_66 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《辽宁省煤矿安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018113f41abe0dc7
原文节选
第三十八条（节选）　煤矿安全生产监督管理部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）对不符合法定条件的煤矿企业安全生产事项予以批准或者验收通过的；（二）对依法应当责令停产整顿或者取缔的煤矿企业，未责令停产整顿或者取缔的;（三）对依法应当制止和处理的煤矿安全生产违法行为未予以制止和处理的；（四）未履行安全生产隐患监督管理职责的；（五）未依法对煤矿生产安全事故及时如实报告的；（六）有其他滥用职权、玩忽职守、徇私舞弊行为的。
列举行为行政处分核对
-/
def check_80cae21d12f7_38 : Rule := ⟨"煤矿安全生产监督管理部门", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "对不符合法定条件的煤矿企业安全生产事项予以批准或者验收通过的", ["对依法应当责令停产整顿或者取缔的煤矿企业，未责令停产整顿或者取缔的", "对依法应当制止和处理的煤矿安全生产违法行为未予以制止和处理的", "未履行安全生产隐患监督管理职责的", "未依法对煤矿生产安全事故及时如实报告的", "有其他滥用职权、玩忽职守、徇私舞弊行为的"]⟩
theorem rule_80cae21d12f7_38 (e : Evidence) :
    review check_80cae21d12f7_38 e = .matched ↔ supported check_80cae21d12f7_38 e :=
  matched_iff check_80cae21d12f7_38 e
example : tests check_80cae21d12f7_38 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文节选
第三十九条（节选）　电力管理部门和其他有关行政管理部门及其工作人员违反本条例规定，有下列行为之一的，由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员，依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）未依法办理审批事项造成不良影响的；（二）擅自变更经批准的电力发展规划的；（三）利用职务上的便利收受他人财物、其他好处的；（四）不依法履行监督管理职责或者发现违法行为不予查处的；（五）其他滥用职权、玩忽职守、徇私舞弊行为。
列举行为行政处分核对
-/
def check_28c7987d7db7_39 : Rule := ⟨"电力管理部门和其他有关行政管理部门及其工作人员违反本条例规定，", "由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员，依法给予行政处分", some "其所在单位或者上级主管部门", some "直接负责的主管人员和其他直接责任人员", .administrative,
    "未依法办理审批事项造成不良影响的", ["擅自变更经批准的电力发展规划的", "利用职务上的便利收受他人财物、其他好处的", "不依法履行监督管理职责或者发现违法行为不予查处的", "其他滥用职权、玩忽职守、徇私舞弊行为"]⟩
theorem rule_28c7987d7db7_39 (e : Evidence) :
    review check_28c7987d7db7_39 e = .matched ↔ supported check_28c7987d7db7_39 e :=
  matched_iff check_28c7987d7db7_39 e
example : tests check_28c7987d7db7_39 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文节选
第四十二条（节选）　违反本条例规定，市场监督管理部门和其他有关部门，发现电梯生产、经营、使用、维护保养、检验、检测违法行为不予查处，或者有其他滥用职权、玩忽职守、徇私舞弊行为的，对直接负责的主管人员和其他责任人员，依法依规给予处分；
履职行为处分核对
-/
def check_e5f1bc90fe6c_42 : Rule := ⟨"", "对直接负责的主管人员和其他责任人员，依法依规给予处分", none, some "直接负责的主管人员和其他责任人员", .discipline,
    "违反本条例规定，市场监督管理部门和其他有关部门，发现电梯生产、经营、使用、维护保养、检验、检测违法行为不予查处，或者有其他滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_e5f1bc90fe6c_42 (e : Evidence) :
    review check_e5f1bc90fe6c_42 e = .matched ↔ supported check_e5f1bc90fe6c_42 e :=
  matched_iff check_e5f1bc90fe6c_42 e
example : tests check_e5f1bc90fe6c_42 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文节选
第四十二条（节选）　畜牧兽医行政主管部门和其他有关部门工作人员在畜禽屠宰监督管理工作中有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）利用职务之便谋取非法利益的；（二）拒绝履行法定职责或者未在规定时限内办理有关事项，给畜禽屠宰企业造成损失的；（三）实施违法行政行为并造成严重后果的；（四）有其他滥用职权、玩忽职守、徇私舞弊行为的。
列举行为行政处分核对
-/
def check_c7178334f4ab_42 : Rule := ⟨"畜牧兽医行政主管部门和其他有关部门工作人员在畜禽屠宰监督管理工作中", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "利用职务之便谋取非法利益的", ["拒绝履行法定职责或者未在规定时限内办理有关事项，给畜禽屠宰企业造成损失的", "实施违法行政行为并造成严重后果的", "有其他滥用职权、玩忽职守、徇私舞弊行为的"]⟩
theorem rule_c7178334f4ab_42 (e : Evidence) :
    review check_c7178334f4ab_42 e = .matched ↔ supported check_c7178334f4ab_42 e :=
  matched_iff check_c7178334f4ab_42 e
example : tests check_c7178334f4ab_42 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
原文节选
第四十条（节选）　节约用水主管部门和其他有关部门的工作人员在节约用水工作中徇私舞弊、滥用职权、玩忽职守的，由其所在单位、上级主管机关依法给予行政处分。
履职行为行政处分核对
-/
def check_cb89febb3c18_40 : Rule := ⟨"", "由其所在单位、上级主管机关依法给予行政处分", some "其所在单位、上级主管机关", none, .administrative,
    "节约用水主管部门和其他有关部门的工作人员在节约用水工作中徇私舞弊、滥用职权、玩忽职守的", []⟩
theorem rule_cb89febb3c18_40 (e : Evidence) :
    review check_cb89febb3c18_40 e = .matched ↔ supported check_cb89febb3c18_40 e :=
  matched_iff check_cb89febb3c18_40 e
example : tests check_cb89febb3c18_40 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《辽宁省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810c552512e
原文节选
第三十四条（节选）　违反本条例规定，没有正当理由，未完成防沙治沙年度目标任务，不向上一级人民政府书面报告，或者报告后不采取必要补救措施的，由上级人民政府对直接负责的主管人员和其他直接责任人员给予行政处分。
履职行为行政处分核对
-/
def check_d260a09f575a_34 : Rule := ⟨"", "由上级人民政府对直接负责的主管人员和其他直接责任人员给予行政处分", some "上级人民政府", some "直接负责的主管人员和其他直接责任人员", .administrative,
    "违反本条例规定，没有正当理由，未完成防沙治沙年度目标任务，不向上一级人民政府书面报告，或者报告后不采取必要补救措施的", []⟩
theorem rule_d260a09f575a_34 (e : Evidence) :
    review check_d260a09f575a_34 e = .matched ↔ supported check_d260a09f575a_34 e :=
  matched_iff check_d260a09f575a_34 e
example : tests check_d260a09f575a_34 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《辽宁省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c
原文节选
第三十四条（节选）　文化主管部门和其他有关部门工作人员在非物质文化遗产保护工作中，有下列情形之一的，由任免机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）对明知濒临消失的非物质文化遗产不履行保护职责，致使其失传的；（二）在代表性项目及其传承人评审过程中，因显失公正造成不良社会影响的；（三）未组织制定代表性项目保护规划，或者未对保护规划的实施情况进行监督的；（四）截留、挪用非物质文化遗产保护专项资金的；（五）有滥用职权、徇私舞弊、玩忽职守等其他行为的。
列举行为行政处分核对
-/
def check_2465e5b3a339_34 : Rule := ⟨"文化主管部门和其他有关部门工作人员在非物质文化遗产保护工作中，", "由任免机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予行政处分", some "任免机关或者监察机关", some "直接负责的主管人员和其他直接责任人员", .administrative,
    "对明知濒临消失的非物质文化遗产不履行保护职责，致使其失传的", ["在代表性项目及其传承人评审过程中，因显失公正造成不良社会影响的", "未组织制定代表性项目保护规划，或者未对保护规划的实施情况进行监督的", "截留、挪用非物质文化遗产保护专项资金的", "有滥用职权、徇私舞弊、玩忽职守等其他行为的"]⟩
theorem rule_2465e5b3a339_34 (e : Evidence) :
    review check_2465e5b3a339_34 e = .matched ↔ supported check_2465e5b3a339_34 e :=
  matched_iff check_2465e5b3a339_34 e
example : tests check_2465e5b3a339_34 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
