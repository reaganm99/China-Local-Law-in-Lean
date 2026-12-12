import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文节选
第五十条（节选）　违反本条例规定，县级以上人民政府管理专利工作的部门及其工作人员在专利工作中有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）无法定事由拒不处理专利侵权纠纷、查处假冒专利案件的；（二）认定专利侵权、假冒专利行为成立，但未责令行为人立即停止侵权和未按照法律、法规的规定制止专利侵权、假冒专利行为的；（三）有其他玩忽职守、滥用职权、徇私舞弊行为的。
列举行为处分核对
-/
def check_d0d27f7af7c3_50 : Rule := ⟨"违反本条例规定，县级以上人民政府管理专利工作的部门及其工作人员在专利工作中", "依法给予处分", none, none, .discipline,
    "无法定事由拒不处理专利侵权纠纷、查处假冒专利案件的", ["认定专利侵权、假冒专利行为成立，但未责令行为人立即停止侵权和未按照法律、法规的规定制止专利侵权、假冒专利行为的", "有其他玩忽职守、滥用职权、徇私舞弊行为的"]⟩
theorem rule_d0d27f7af7c3_50 (e : Evidence) :
    review check_d0d27f7af7c3_50 e = .matched ↔ supported check_d0d27f7af7c3_50 e :=
  matched_iff check_d0d27f7af7c3_50 e
example : tests check_d0d27f7af7c3_50 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《河北省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe018315ff485b296a
原文节选
第六十四条（节选）　各级人民政府、有关部门及其工作人员有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）超越法定职权，违法干预应当由中小企业自主决定事项的；（二）制定或者实施政策措施不依法平等对待各类中小企业的；（三）违法向中小企业收取费用、罚款、摊派财物，或者违法对中小企业实施监督检查的；（四）对中小企业投诉、举报事项拖延、推诿或者不予办理的；（五）强制中小企业赞助捐赠、订购报刊、加入社团、购买指定产品或者接受指定服务的；（六）截留、挤占、挪用、侵占、贪污中小企业发展专项资金、中小企业发展基金的；（七）强制或者变相强制中小企业参加考核、评比、表彰、培训等活动的；（八）违法干扰、阻碍、限制中小企业生产经营活动的；（九）拒不执行国家和本省有关促进中小企业发展政策的；（十）侵犯中小企业合法权益的其他行为。
列举行为处分核对
-/
def check_8d41e432a84e_64 : Rule := ⟨"各级人民政府、有关部门及其工作人员", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "超越法定职权，违法干预应当由中小企业自主决定事项的", ["制定或者实施政策措施不依法平等对待各类中小企业的", "违法向中小企业收取费用、罚款、摊派财物，或者违法对中小企业实施监督检查的", "对中小企业投诉、举报事项拖延、推诿或者不予办理的", "强制中小企业赞助捐赠、订购报刊、加入社团、购买指定产品或者接受指定服务的", "截留、挤占、挪用、侵占、贪污中小企业发展专项资金、中小企业发展基金的", "强制或者变相强制中小企业参加考核、评比、表彰、培训等活动的", "违法干扰、阻碍、限制中小企业生产经营活动的", "拒不执行国家和本省有关促进中小企业发展政策的", "侵犯中小企业合法权益的其他行为"]⟩
theorem rule_8d41e432a84e_64 (e : Evidence) :
    review check_8d41e432a84e_64 e = .matched ↔ supported check_8d41e432a84e_64 e :=
  matched_iff check_8d41e432a84e_64 e
example : tests check_8d41e432a84e_64 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于加强船舶大气污染防治的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196cec933d6c
原文节选
第十六条（节选）　负有船舶大气污染防治监管职责的部门及其工作人员滥用职权、玩忽职守、徇私舞弊、弄虚作假的，依法给予处分。
履职行为处分核对
-/
def check_af2fb4a244c4_16 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "负有船舶大气污染防治监管职责的部门及其工作人员滥用职权、玩忽职守、徇私舞弊、弄虚作假的", []⟩
theorem rule_af2fb4a244c4_16 (e : Evidence) :
    review check_af2fb4a244c4_16 e = .matched ↔ supported check_af2fb4a244c4_16 e :=
  matched_iff check_af2fb4a244c4_16 e
example : tests check_af2fb4a244c4_16 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e24879d3f88
原文节选
第二十九条（节选）　县级以上人民政府及其有关部门在反对餐饮浪费监督管理过程中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_18b160e79133_29 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "县级以上人民政府及其有关部门在反对餐饮浪费监督管理过程中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_18b160e79133_29 (e : Evidence) :
    review check_18b160e79133_29 e = .matched ↔ supported check_18b160e79133_29 e :=
  matched_iff check_18b160e79133_29 e
example : tests check_18b160e79133_29 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河北省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff33ce4071
原文节选
第三十条（节选）　县级以上人民政府散装水泥行政主管部门和其他有关部门及其工作人员，违反本条例有下列行为之一的，由其上级主管机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不依法履行监督管理职责的；（二）收到有关违法行为的投诉举报，不依法处理的；（三）违反规定征收、使用散装水泥专项资金的；（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_9a942f8bab6c_30 : Rule := ⟨"县级以上人民政府散装水泥行政主管部门和其他有关部门及其工作人员，违反本条例", "由其上级主管机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "其上级主管机关或者监察机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "不依法履行监督管理职责的", ["收到有关违法行为的投诉举报，不依法处理的", "违反规定征收、使用散装水泥专项资金的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_9a942f8bab6c_30 (e : Evidence) :
    review check_9a942f8bab6c_30 e = .matched ↔ supported check_9a942f8bab6c_30 e :=
  matched_iff check_9a942f8bab6c_30 e
example : tests check_9a942f8bab6c_30 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第五十三条（节选）　各级人民政府及所属行政部门工作人员违反本条例，有下列行为之一的，由本级或者上级人民政府有关行政部门或者监察机关给予处分；构成犯罪的，依法追究刑事责任：（一）向农民工或者用人单位非法收取费用的；（二）对侵害农民工合法权益的行为不依法处理的；（三）侵害农民工人身权、财产权和劳动权的；（四）贪污、截留或者挪用农民工就业培训专项资金、农民工工资保证金等资金的。
列举行为处分核对
-/
def check_452f45bcf5e9_53 : Rule := ⟨"各级人民政府及所属行政部门工作人员违反本条例，", "由本级或者上级人民政府有关行政部门或者监察机关给予处分", some "本级或者上级人民政府有关行政部门或者监察机关", none, .discipline,
    "向农民工或者用人单位非法收取费用的", ["对侵害农民工合法权益的行为不依法处理的", "侵害农民工人身权、财产权和劳动权的", "贪污、截留或者挪用农民工就业培训专项资金、农民工工资保证金等资金的"]⟩
theorem rule_452f45bcf5e9_53 (e : Evidence) :
    review check_452f45bcf5e9_53 e = .matched ↔ supported check_452f45bcf5e9_53 e :=
  matched_iff check_452f45bcf5e9_53 e
example : tests check_452f45bcf5e9_53 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第五十六条（节选）　违反本条例规定，国家机关工作人员和受委托单位的人员在发展循环经济管理工作中有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）对资源消耗指标和资源循环利用情况不依法监督检查的；（二）对浪费资源、破坏环境的行为不依法调查处理的；（三）贪污、挪用发展循环经济专项资金或者其他有关资金的；（四）其他违反本条例规定的行为。
列举行为处分核对
-/
def check_7403c2f65118_56 : Rule := ⟨"违反本条例规定，国家机关工作人员和受委托单位的人员在发展循环经济管理工作中", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "对资源消耗指标和资源循环利用情况不依法监督检查的", ["对浪费资源、破坏环境的行为不依法调查处理的", "贪污、挪用发展循环经济专项资金或者其他有关资金的", "其他违反本条例规定的行为"]⟩
theorem rule_7403c2f65118_56 (e : Evidence) :
    review check_7403c2f65118_56 e = .matched ↔ supported check_7403c2f65118_56 e :=
  matched_iff check_7403c2f65118_56 e
example : tests check_7403c2f65118_56 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第七十二条（节选）　县级以上人民政府及其有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）在土地审批过程中弄虚作假的；（二）未履行监督检查职责，对发现的违反土地管理法律、法规的行为不依法查处的；（三）贪污、截留或者挪用与土地资源保护、开发、利用和土地征收有关费用的；（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_ee9f3207d4c1_72 : Rule := ⟨"县级以上人民政府及其有关部门", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "在土地审批过程中弄虚作假的", ["未履行监督检查职责，对发现的违反土地管理法律、法规的行为不依法查处的", "贪污、截留或者挪用与土地资源保护、开发、利用和土地征收有关费用的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_ee9f3207d4c1_72 (e : Evidence) :
    review check_ee9f3207d4c1_72 e = .matched ↔ supported check_ee9f3207d4c1_72 e :=
  matched_iff check_ee9f3207d4c1_72 e
example : tests check_ee9f3207d4c1_72 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第五十八条（节选）　各级人民政府、生活垃圾管理等有关部门及其工作人员违反本条例规定，未履行生活垃圾分类监督管理职责，或者有其他滥用职权、玩忽职守、徇私舞弊行为的，依法给予处分。
履职行为处分核对
-/
def check_8b9a2175b1ed_58 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "各级人民政府、生活垃圾管理等有关部门及其工作人员违反本条例规定，未履行生活垃圾分类监督管理职责，或者有其他滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_8b9a2175b1ed_58 (e : Evidence) :
    review check_8b9a2175b1ed_58 e = .matched ↔ supported check_8b9a2175b1ed_58 e :=
  matched_iff check_8b9a2175b1ed_58 e
example : tests check_8b9a2175b1ed_58 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文节选
第四十八条（节选）　市容和环境卫生行政主管部门工作人员及其他执法人员有下列行为之一的，由其主管机关或者行政监察机关依法对直接主管人员和责任人员给予行政处分；构成犯罪的，依法追究刑事责任：（一）不依照法定程序进行行政执法的；（二）收取罚款未出具罚没收据的；（三）打骂、侮辱当事人的；（四）故意损坏、擅自处理或者侵占当事人物品的；（五）对应当受理的举报、投诉不受理，对已受理的举报、投诉不调查、不处理的；（六）其他玩忽职守、滥用职权、徇私舞弊的。
列举行为行政处分核对
-/
def check_204ded70c591_48 : Rule := ⟨"市容和环境卫生行政主管部门工作人员及其他执法人员", "由其主管机关或者行政监察机关依法对直接主管人员和责任人员给予行政处分", some "其主管机关或者行政监察机关", some "直接主管人员和责任人员", .administrative,
    "不依照法定程序进行行政执法的", ["收取罚款未出具罚没收据的", "打骂、侮辱当事人的", "故意损坏、擅自处理或者侵占当事人物品的", "对应当受理的举报、投诉不受理，对已受理的举报、投诉不调查、不处理的", "其他玩忽职守、滥用职权、徇私舞弊的"]⟩
theorem rule_204ded70c591_48 (e : Evidence) :
    review check_204ded70c591_48 e = .matched ↔ supported check_204ded70c591_48 e :=
  matched_iff check_204ded70c591_48 e
example : tests check_204ded70c591_48 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河北省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877f96d35e6
原文节选
第二十九条（节选）　县级以上人民政府土地行政主管部门和农业行政主管部门负责基本农田保护的工作人员违反本条例规定，有下列情形之一的，由其所在单位或者上级机关给予行政处分；构成犯罪的，依法追究刑事责任：（一）违反规定办理占用基本农田审批事项的；（二）应当组织土地复垦而没有依法组织实施的；（三）对侵占、破坏基本农田的行为不认真查处、纠正的；（四）擅自减免、侵占、挪用耕地开垦费、土地复垦费和罚没收入的；（五）有其他滥用职权、玩忽职守、徇私舞弊行为的。
列举行为行政处分核对
-/
def check_701435618c7e_29 : Rule := ⟨"县级以上人民政府土地行政主管部门和农业行政主管部门负责基本农田保护的工作人员违反本条例规定，", "由其所在单位或者上级机关给予行政处分", some "其所在单位或者上级机关", none, .administrative,
    "违反规定办理占用基本农田审批事项的", ["应当组织土地复垦而没有依法组织实施的", "对侵占、破坏基本农田的行为不认真查处、纠正的", "擅自减免、侵占、挪用耕地开垦费、土地复垦费和罚没收入的", "有其他滥用职权、玩忽职守、徇私舞弊行为的"]⟩
theorem rule_701435618c7e_29 (e : Evidence) :
    review check_701435618c7e_29 e = .matched ↔ supported check_701435618c7e_29 e :=
  matched_iff check_701435618c7e_29 e
example : tests check_701435618c7e_29 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《河北省大运河文化遗产保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068ec40920322
原文节选
第五十八条（节选）　大运河沿线各级人民政府及其有关部门违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）擅自调整或者修改大运河文化保护传承利用实施规划及其专项规划的；（二）未根据考古、调查等相关研究成果对名录和档案进行调整的；（三）违法违规审批建设工程影响大运河文化遗产保护利用的；（四）未履行大运河文化遗产保护管理责任造成大运河文化遗产破坏的；（五）在文物主管部门对可能存在历史文化遗存的土地完成考古调查、勘探、发掘之前，划拨、出让土地使用权的；（六）接到建设单位在施工过程中发现历史文化遗存的报告后，未及时依法采取措施进行保护和处理的；（七）未履行大运河生态环境保护管理责任造成大运河环境污染和环境风貌破坏的；（八）未对河道内违法耕种的滩地进行退耕、未对裸露河滩进行生态修复、未对违法占用河堤的建（构）筑物进行清除的；（九）未按照规定履行河长责任造成大运河生态环境或者水工遗存破坏的；（十）发现违法行为或者接到举报不依法查处的；（十一）有其他玩忽职守、滥用职权、徇私舞弊行为的。
列举行为处分核对
-/
def check_c9a2d7f9d701_58 : Rule := ⟨"大运河沿线各级人民政府及其有关部门违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "擅自调整或者修改大运河文化保护传承利用实施规划及其专项规划的", ["未根据考古、调查等相关研究成果对名录和档案进行调整的", "违法违规审批建设工程影响大运河文化遗产保护利用的", "未履行大运河文化遗产保护管理责任造成大运河文化遗产破坏的", "在文物主管部门对可能存在历史文化遗存的土地完成考古调查、勘探、发掘之前，划拨、出让土地使用权的", "接到建设单位在施工过程中发现历史文化遗存的报告后，未及时依法采取措施进行保护和处理的", "未履行大运河生态环境保护管理责任造成大运河环境污染和环境风貌破坏的", "未对河道内违法耕种的滩地进行退耕、未对裸露河滩进行生态修复、未对违法占用河堤的建（构）筑物进行清除的", "未按照规定履行河长责任造成大运河生态环境或者水工遗存破坏的", "发现违法行为或者接到举报不依法查处的", "有其他玩忽职守、滥用职权、徇私舞弊行为的"]⟩
theorem rule_c9a2d7f9d701_58 (e : Evidence) :
    review check_c9a2d7f9d701_58 e = .matched ↔ supported check_c9a2d7f9d701_58 e :=
  matched_iff check_c9a2d7f9d701_58 e
example : tests check_c9a2d7f9d701_58 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281850555902
原文节选
第二十一条（节选）　语言文字工作主管部门和其他有关行政管理部门及其工作人员不依法履行语言文字工作职责、滥用职权、徇私舞弊的，对负有责任的主管人员和其他直接责任人员依法给予行政处分。
履职行为行政处分核对
-/
def check_e8c2bda906c2_21 : Rule := ⟨"", "对负有责任的主管人员和其他直接责任人员依法给予行政处分", none, some "负有责任的主管人员和其他直接责任人员", .administrative,
    "语言文字工作主管部门和其他有关行政管理部门及其工作人员不依法履行语言文字工作职责、滥用职权、徇私舞弊的", []⟩
theorem rule_e8c2bda906c2_21 (e : Evidence) :
    review check_e8c2bda906c2_21 e = .matched ↔ supported check_e8c2bda906c2_21 e :=
  matched_iff check_e8c2bda906c2_21 e
example : tests check_e8c2bda906c2_21 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128093f6b4b28
原文节选
第四十八条（节选）　县级以上人民政府有关部门及其工作人员违反本办法规定，有下列行为之一的，依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）对违反促进就业法律、法规的行为不及时查处造成严重后果的；（二）贪污、截留、挪用就业专项资金或者其他有关资金的；（三）对劳动者就业违法设置歧视性登记项目和职业（工种）限制的；（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为行政处分核对
-/
def check_72cbf271705b_48 : Rule := ⟨"县级以上人民政府有关部门及其工作人员违反本办法规定，", "依法给予行政处分", none, none, .administrative,
    "对违反促进就业法律、法规的行为不及时查处造成严重后果的", ["贪污、截留、挪用就业专项资金或者其他有关资金的", "对劳动者就业违法设置歧视性登记项目和职业（工种）限制的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_72cbf271705b_48 (e : Evidence) :
    review check_72cbf271705b_48 e = .matched ↔ supported check_72cbf271705b_48 e :=
  matched_iff check_72cbf271705b_48 e
example : tests check_72cbf271705b_48 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文节选
第四十七条（节选）　文物行政主管部门的工作人员有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违法实施行政许可或者行政处罚的；（二）发现违法行为不予查处的；（三）接到危及文物安全险情的报告不及时采取措施，造成后果的；（四）非法借用、窃取、侵占文物的；（五）其他滥用职权、玩忽职守、徇私舞弊行为的。
列举行为处分核对
-/
def check_b2b559d2d279_47 : Rule := ⟨"文物行政主管部门的工作人员", "对负有责任的主管人员和其他直接责任人员依法给予处分", none, some "负有责任的主管人员和其他直接责任人员", .discipline,
    "违法实施行政许可或者行政处罚的", ["发现违法行为不予查处的", "接到危及文物安全险情的报告不及时采取措施，造成后果的", "非法借用、窃取、侵占文物的", "其他滥用职权、玩忽职守、徇私舞弊行为的"]⟩
theorem rule_b2b559d2d279_47 (e : Evidence) :
    review check_b2b559d2d279_47 e = .matched ↔ supported check_b2b559d2d279_47 e :=
  matched_iff check_b2b559d2d279_47 e
example : tests check_b2b559d2d279_47 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
原文节选
第五十八条（节选）　县级以上人民政府水行政主管部门、河系管理机构及其工作人员，有下列行为之一，对负有责任的领导人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不按照规定执行水资源规划的；（二）不依法核发许可证、办理批准文件的；（三）拒不执行水量分配方案的；（四）不履行监督检查职责或者发现违法行为不予查处，造成严重后果的；（五）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_68cbbe0d7045_58 : Rule := ⟨"县级以上人民政府水行政主管部门、河系管理机构及其工作人员，", "对负有责任的领导人员和其他直接责任人员依法给予处分", none, some "负有责任的领导人员和其他直接责任人员", .discipline,
    "不按照规定执行水资源规划的", ["不依法核发许可证、办理批准文件的", "拒不执行水量分配方案的", "不履行监督检查职责或者发现违法行为不予查处，造成严重后果的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_68cbbe0d7045_58 (e : Evidence) :
    review check_68cbbe0d7045_58 e = .matched ↔ supported check_68cbbe0d7045_58 e :=
  matched_iff check_68cbbe0d7045_58 e
example : tests check_68cbbe0d7045_58 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河北省推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ada367b5042b
原文节选
第二十五条（节选）　国家机关工作人员在京津冀一卡通服务管理工作中不履行或者不正确履行职责的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_e02e09e1c7c2_25 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "国家机关工作人员在京津冀一卡通服务管理工作中不履行或者不正确履行职责的", []⟩
theorem rule_e02e09e1c7c2_25 (e : Evidence) :
    review check_e02e09e1c7c2_25 e = .matched ↔ supported check_e02e09e1c7c2_25 e :=
  matched_iff check_e02e09e1c7c2_25 e
example : tests check_e02e09e1c7c2_25 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文节选
第三十八条（节选）　生态环境主管部门和其他负有监督管理职责的部门及其工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊、弄虚作假的，依法给予处分。
履职行为处分核对
-/
def check_a72f1bb9e6b2_38 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "生态环境主管部门和其他负有监督管理职责的部门及其工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊、弄虚作假的", []⟩
theorem rule_a72f1bb9e6b2_38 (e : Evidence) :
    review check_a72f1bb9e6b2_38 e = .matched ↔ supported check_a72f1bb9e6b2_38 e :=
  matched_iff check_a72f1bb9e6b2_38 e
example : tests check_a72f1bb9e6b2_38 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第四十七条（节选）　县级以上人民政府有关部门及其工作人员违反本条例规定，有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）对不符合民用建筑节能强制性标准的民用建筑工程，核发建设工程规划许可证、批准开工建设、批准预售、予以竣工验收备案和产权初始登记的；（二）不依法履行监督检查职责，对应当制止和查处的违法行为不制止、不查处，造成严重后果的；（三）有其他滥用职权、玩忽职守、徇私舞弊行为的。
列举行为行政处分核对
-/
def check_b8f215997880_47 : Rule := ⟨"县级以上人民政府有关部门及其工作人员违反本条例规定，", "对负有责任的主管人员和其他直接责任人员依法给予行政处分", none, some "负有责任的主管人员和其他直接责任人员", .administrative,
    "对不符合民用建筑节能强制性标准的民用建筑工程，核发建设工程规划许可证、批准开工建设、批准预售、予以竣工验收备案和产权初始登记的", ["不依法履行监督检查职责，对应当制止和查处的违法行为不制止、不查处，造成严重后果的", "有其他滥用职权、玩忽职守、徇私舞弊行为的"]⟩
theorem rule_b8f215997880_47 (e : Evidence) :
    review check_b8f215997880_47 e = .matched ↔ supported check_b8f215997880_47 e :=
  matched_iff check_b8f215997880_47 e
example : tests check_b8f215997880_47 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河北省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f86c7b5130
原文节选
第三十三条（节选）　县级以上人民政府气象主管机构及其工作人员违反本条例规定，有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）在气候资源监测、分析、评估、区划及编制气候资源保护和开发利用规划中弄虚作假的；（二）对不符合法定条件的事项予以批准、核准或者备案的；（三）因玩忽职守导致气候资源区划、评估报告、气候公报、气候可行性论证报告等出现重大错误的；（四）对违法行为不查处或者查处不力，造成严重后果的；（五）泄露气候资源秘密的；（六）其他玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_bae668b900a5_33 : Rule := ⟨"县级以上人民政府气象主管机构及其工作人员违反本条例规定，", "对负有责任的主管人员和其他直接责任人员依法给予处分", none, some "负有责任的主管人员和其他直接责任人员", .discipline,
    "在气候资源监测、分析、评估、区划及编制气候资源保护和开发利用规划中弄虚作假的", ["对不符合法定条件的事项予以批准、核准或者备案的", "因玩忽职守导致气候资源区划、评估报告、气候公报、气候可行性论证报告等出现重大错误的", "对违法行为不查处或者查处不力，造成严重后果的", "泄露气候资源秘密的", "其他玩忽职守、徇私舞弊的行为"]⟩
theorem rule_bae668b900a5_33 (e : Evidence) :
    review check_bae668b900a5_33 e = .matched ↔ supported check_bae668b900a5_33 e :=
  matched_iff check_bae668b900a5_33 e
example : tests check_bae668b900a5_33 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第六十三条（节选）　各级人民政府、负有水生态环境保护监督管理职责的部门发现违法行为或者接到对违法行为的举报后不予查处，或者有其他未依法履行职责行为的，对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_2fc163dd2369_63 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "各级人民政府、负有水生态环境保护监督管理职责的部门发现违法行为或者接到对违法行为的举报后不予查处，或者有其他未依法履行职责行为的", []⟩
theorem rule_2fc163dd2369_63 (e : Evidence) :
    review check_2fc163dd2369_63 e = .matched ↔ supported check_2fc163dd2369_63 e :=
  matched_iff check_2fc163dd2369_63 e
example : tests check_2fc163dd2369_63 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河北省河湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535e85443491
原文节选
第五十四条（节选）　国家机关及其工作人员违反本条例规定，有下列行为之一的，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未制定河湖保护名录的；（二）未划定河湖管理范围的；（三）未履行监管职责的；（四）应当依法公开信息而未公开的；（五）对应当受理的投诉、举报不受理，或者对已受理的投诉、举报不调查、不处理的；（六）其他玩忽职守、滥用职权、弄虚作假、徇私舞弊的。
列举行为处分核对
-/
def check_35e914854612_54 : Rule := ⟨"国家机关及其工作人员违反本条例规定，", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "未制定河湖保护名录的", ["未划定河湖管理范围的", "未履行监管职责的", "应当依法公开信息而未公开的", "对应当受理的投诉、举报不受理，或者对已受理的投诉、举报不调查、不处理的", "其他玩忽职守、滥用职权、弄虚作假、徇私舞弊的"]⟩
theorem rule_35e914854612_54 (e : Evidence) :
    review check_35e914854612_54 e = .matched ↔ supported check_35e914854612_54 e :=
  matched_iff check_35e914854612_54 e
example : tests check_35e914854612_54 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文节选
第四十条（节选）　沿海县级以上人民政府及其有关部门有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予行政处分；构成犯罪的，由司法机关依法追究刑事责任：（一）对符合法定条件的海域使用申请不予受理或者对不予批准的海域使用申请未依法说明理由的；（二）违法批准使用海域的；（三）不按规定收取、减免海域使用金或者贪污、截留、挪用海域使用金的；（四）其他玩忽职守、徇私舞弊、滥用职权的。
列举行为行政处分核对
-/
def check_67c069c82dd8_40 : Rule := ⟨"沿海县级以上人民政府及其有关部门", "对直接负责的主管人员和其他直接责任人员，依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "对符合法定条件的海域使用申请不予受理或者对不予批准的海域使用申请未依法说明理由的", ["违法批准使用海域的", "不按规定收取、减免海域使用金或者贪污、截留、挪用海域使用金的", "其他玩忽职守、徇私舞弊、滥用职权的"]⟩
theorem rule_67c069c82dd8_40 (e : Evidence) :
    review check_67c069c82dd8_40 e = .matched ↔ supported check_67c069c82dd8_40 e :=
  matched_iff check_67c069c82dd8_40 e
example : tests check_67c069c82dd8_40 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第六十四条（节选）　有关行政部门、消费者权益保护委员会及其工作人员，违反本条例规定，有下列行为之一的，由所在单位或者上级主管部门对直接负责的主管人员和其他责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）对消费者符合受理条件的投诉，拒绝受理或者拖延不处理的；（二）发现危害人身、财产安全的商品或者服务，未依法责令经营者停止销售商品或者提供服务的；（三）在调解消费权益争议时，向消费者或者经营者收取或者变相收取费用的；（四）包庇、放纵经营者侵害消费者合法权益，或者阻挠、干预对经营者的违法行为进行查处的；（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_e832468b6ebf_64 : Rule := ⟨"有关行政部门、消费者权益保护委员会及其工作人员，违反本条例规定，", "由所在单位或者上级主管部门对直接负责的主管人员和其他责任人员依法给予处分", some "所在单位或者上级主管部门", some "直接负责的主管人员和其他责任人员", .discipline,
    "对消费者符合受理条件的投诉，拒绝受理或者拖延不处理的", ["发现危害人身、财产安全的商品或者服务，未依法责令经营者停止销售商品或者提供服务的", "在调解消费权益争议时，向消费者或者经营者收取或者变相收取费用的", "包庇、放纵经营者侵害消费者合法权益，或者阻挠、干预对经营者的违法行为进行查处的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_e832468b6ebf_64 (e : Evidence) :
    review check_e832468b6ebf_64 e = .matched ↔ supported check_e832468b6ebf_64 e :=
  matched_iff check_e832468b6ebf_64 e
example : tests check_e832468b6ebf_64 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第五十六条（节选）　各级人民政府及渔业行政主管部门和其他有关部门的工作人员，违反本条例规定，有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按规定办理渔业船舶和船员证书、证件的；（二）遇险渔业船舶报险后，未采取有效抢险救助措施的；（三）接到渔业船舶违法行为举报，未及时处理的；（四）未按规定实施渔业船舶检验的；（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_aadfa7586b43_56 : Rule := ⟨"各级人民政府及渔业行政主管部门和其他有关部门的工作人员，违反本条例规定，", "依法给予处分", none, none, .discipline,
    "未按规定办理渔业船舶和船员证书、证件的", ["遇险渔业船舶报险后，未采取有效抢险救助措施的", "接到渔业船舶违法行为举报，未及时处理的", "未按规定实施渔业船舶检验的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_aadfa7586b43_56 (e : Evidence) :
    review check_aadfa7586b43_56 e = .matched ↔ supported check_aadfa7586b43_56 e :=
  matched_iff check_aadfa7586b43_56 e
example : tests check_aadfa7586b43_56 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《河北省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e
原文节选
第五十三条（节选）　县级以上人民政府节能主管部门和其他负有节能监督管理、节能监察职责的部门以及机构，有下列行为之一的，由其上级主管部门或者其他有关部门对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未依法履行节能监督检查、节能监察职责或者未依法查处违法违规用能行为的；（二）提供虚假节能监察、能源消费总量数据的；（三）违反规定向被监察单位收取费用的；（四）对不符合强制性节能标准的政府投资项目予以批准建设的；（五）其他滥用职权、玩忽职守、徇私舞弊的。
列举行为处分核对
-/
def check_4c37fd95da13_53 : Rule := ⟨"县级以上人民政府节能主管部门和其他负有节能监督管理、节能监察职责的部门以及机构，", "由其上级主管部门或者其他有关部门对直接负责的主管人员和其他直接责任人员依法给予处分", some "其上级主管部门或者其他有关部门", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未依法履行节能监督检查、节能监察职责或者未依法查处违法违规用能行为的", ["提供虚假节能监察、能源消费总量数据的", "违反规定向被监察单位收取费用的", "对不符合强制性节能标准的政府投资项目予以批准建设的", "其他滥用职权、玩忽职守、徇私舞弊的"]⟩
theorem rule_4c37fd95da13_53 (e : Evidence) :
    review check_4c37fd95da13_53 e = .matched ↔ supported check_4c37fd95da13_53 e :=
  matched_iff check_4c37fd95da13_53 e
example : tests check_4c37fd95da13_53 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文节选
第四十七条（节选）　计量行政主管部门工作人员违反本条例规定，未在规定期限内对计量违法行为的投诉、申诉和举报作出是否受理决定的，由所在单位或者上级主管机关给予行政处分。
履职行为行政处分核对
-/
def check_e319d6a5d829_47 : Rule := ⟨"", "由所在单位或者上级主管机关给予行政处分", some "所在单位或者上级主管机关", none, .administrative,
    "计量行政主管部门工作人员违反本条例规定，未在规定期限内对计量违法行为的投诉、申诉和举报作出是否受理决定的", []⟩
theorem rule_e319d6a5d829_47 (e : Evidence) :
    review check_e319d6a5d829_47 e = .matched ↔ supported check_e319d6a5d829_47 e :=
  matched_iff check_e319d6a5d829_47 e
example : tests check_e319d6a5d829_47 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第五十六条（节选）　违反本条例规定，县级以上人民政府交通运输主管部门及其工作人员有下列情形之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反规定审查批准道路运输经营业务的；（二）参与或者变相参与道路运输经营以及道路运输相关业务的；（三）违反规定拦截、检查正常行驶的道路运输车辆的；（四）违反规定扣留道路运输车辆、道路运输证件的；（五）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_58bf283e4050_56 : Rule := ⟨"违反本条例规定，县级以上人民政府交通运输主管部门及其工作人员", "依法给予处分", none, none, .discipline,
    "违反规定审查批准道路运输经营业务的", ["参与或者变相参与道路运输经营以及道路运输相关业务的", "违反规定拦截、检查正常行驶的道路运输车辆的", "违反规定扣留道路运输车辆、道路运输证件的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_58bf283e4050_56 (e : Evidence) :
    review check_58bf283e4050_56 e = .matched ↔ supported check_58bf283e4050_56 e :=
  matched_iff check_58bf283e4050_56 e
example : tests check_58bf283e4050_56 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文节选
第五十二条（节选）　邮政管理部门工作人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反法定条件、程序实施行政许可，侵害行政相对人合法权益的；（二）明知有违反邮政法律、法规的行为不依法、不及时查处的；（三）泄露在监督管理工作中知悉的企业商业秘密的；（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_65ee4754b1f2_52 : Rule := ⟨"邮政管理部门工作人员", "依法给予处分", none, none, .discipline,
    "违反法定条件、程序实施行政许可，侵害行政相对人合法权益的", ["明知有违反邮政法律、法规的行为不依法、不及时查处的", "泄露在监督管理工作中知悉的企业商业秘密的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_65ee4754b1f2_52 (e : Evidence) :
    review check_65ee4754b1f2_52 e = .matched ↔ supported check_65ee4754b1f2_52 e :=
  matched_iff check_65ee4754b1f2_52 e
example : tests check_65ee4754b1f2_52 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《河北省非煤矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3
原文节选
第四十六条（节选）　违反本条例规定，县级以上人民政府及其有关监督管理部门未依法履行非煤矿山综合治理监督管理职责的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_7508e01623e8_46 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本条例规定，县级以上人民政府及其有关监督管理部门未依法履行非煤矿山综合治理监督管理职责的", []⟩
theorem rule_7508e01623e8_46 (e : Evidence) :
    review check_7508e01623e8_46 e = .matched ↔ supported check_7508e01623e8_46 e :=
  matched_iff check_7508e01623e8_46 e
example : tests check_7508e01623e8_46 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc0d133d03
原文节选
第三十九条（节选）　县级以上人民政府及其有关部门和非物质文化遗产保护工作机构、保护单位的工作人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）不履行非物质文化遗产保护、保存监督管理职责的；（二）在非物质文化遗产代表性项目和代表性传承人认定工作中不作为或者弄虚作假的；（三）不采取有效措施，造成濒危的非物质文化遗产代表性项目失传的；（四）截留、挪用、侵占非物质文化遗产保护专项资金的；（五）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_0930f9e5febf_39 : Rule := ⟨"县级以上人民政府及其有关部门和非物质文化遗产保护工作机构、保护单位的工作人员", "依法给予处分", none, none, .discipline,
    "不履行非物质文化遗产保护、保存监督管理职责的", ["在非物质文化遗产代表性项目和代表性传承人认定工作中不作为或者弄虚作假的", "不采取有效措施，造成濒危的非物质文化遗产代表性项目失传的", "截留、挪用、侵占非物质文化遗产保护专项资金的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_0930f9e5febf_39 (e : Evidence) :
    review check_0930f9e5febf_39 e = .matched ↔ supported check_0930f9e5febf_39 e :=
  matched_iff check_0930f9e5febf_39 e
example : tests check_0930f9e5febf_39 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第五十八条（节选）　国家机关及其工作人员在预防未成年人犯罪工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的领导人员和直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_b7359f663cf3_58 : Rule := ⟨"", "对直接负责的领导人员和直接责任人员，依法给予处分", none, some "直接负责的领导人员和直接责任人员", .discipline,
    "国家机关及其工作人员在预防未成年人犯罪工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_b7359f663cf3_58 (e : Evidence) :
    review check_b7359f663cf3_58 e = .matched ↔ supported check_b7359f663cf3_58 e :=
  matched_iff check_b7359f663cf3_58 e
example : tests check_b7359f663cf3_58 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196c080626bc
原文节选
第三十四条（节选）　违反本条例规定，县级以上人民政府及有关主管部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反风景名胜区规划，在风景名胜区内设立各类开发区的；（二）风景名胜区自设立之日起未在两年内编制完成风景名胜区总体规划的；（三）未按照要求设置风景名胜区界标的；（四）选择不具有相应资质等级的单位编制风景名胜区规划的；（五）风景名胜区内重大建设项目选址方案未经核准，批准有关手续的；（六）擅自修改风景名胜区规划的；（七）不依法履行监督管理职责的其他行为。
列举行为处分核对
-/
def check_f177ee929501_34 : Rule := ⟨"违反本条例规定，县级以上人民政府及有关主管部门", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反风景名胜区规划，在风景名胜区内设立各类开发区的", ["风景名胜区自设立之日起未在两年内编制完成风景名胜区总体规划的", "未按照要求设置风景名胜区界标的", "选择不具有相应资质等级的单位编制风景名胜区规划的", "风景名胜区内重大建设项目选址方案未经核准，批准有关手续的", "擅自修改风景名胜区规划的", "不依法履行监督管理职责的其他行为"]⟩
theorem rule_f177ee929501_34 (e : Evidence) :
    review check_f177ee929501_34 e = .matched ↔ supported check_f177ee929501_34 e :=
  matched_iff check_f177ee929501_34 e
example : tests check_f177ee929501_34 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河北雄安新区轨道快线运营安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa
原文节选
第三十四条（节选）　雄安新区管理委员会和轨道快线沿线设区的市、县级人民政府及其有关部门，未履行轨道快线运营安全监督管理职责，或者有滥用职权、玩忽职守、徇私舞弊行为的，对负有责任的领导人员和直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_0c61d0d66c1f_34 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员，依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "雄安新区管理委员会和轨道快线沿线设区的市、县级人民政府及其有关部门，未履行轨道快线运营安全监督管理职责，或者有滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_0c61d0d66c1f_34 (e : Evidence) :
    review check_0c61d0d66c1f_34 e = .matched ↔ supported check_0c61d0d66c1f_34 e :=
  matched_iff check_0c61d0d66c1f_34 e
example : tests check_0c61d0d66c1f_34 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文节选
第八十二条（节选）　白洋淀流域各级人民政府及其有关部门在水资源保护利用、环境污染防治、防洪排涝、生态修复保护及其监督管理等活动中未依照本条例规定履行职责，有滥用职权、玩忽职守、徇私舞弊等违法行为的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_907bf1a50a3d_82 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "白洋淀流域各级人民政府及其有关部门在水资源保护利用、环境污染防治、防洪排涝、生态修复保护及其监督管理等活动中未依照本条例规定履行职责，有滥用职权、玩忽职守、徇私舞弊等违法行为的", []⟩
theorem rule_907bf1a50a3d_82 (e : Evidence) :
    review check_907bf1a50a3d_82 e = .matched ↔ supported check_907bf1a50a3d_82 e :=
  matched_iff check_907bf1a50a3d_82 e
example : tests check_907bf1a50a3d_82 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
