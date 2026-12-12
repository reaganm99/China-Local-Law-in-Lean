import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《深圳市义工服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551
原文节选
第三十三条（节选）　冒用义工服务组织的名义、标志和有关资料进行违法活动的，义工服务组织有权要求有关机关依法追究其相应的法律责任。
条件权利行使
-/
def check_859ead5dff3e_33 : Rule := ⟨.right, some "冒用义工服务组织的名义、标志和有关资料进行违法活动的", some "义工服务组织", "要求有关机关依法追究其相应的法律责任"⟩
theorem rule_859ead5dff3e_33 (x : Request) :
    basis check_859ead5dff3e_33 x = .entitled ↔ established check_859ead5dff3e_33 x :=
  basis_iff check_859ead5dff3e_33 x
example : tests check_859ead5dff3e_33 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f
原文节选
第二十四条（节选）　代表可以持代表证就地视察或者在常务委员会安排下统一视察建议、批评和意见办理情况。
主体许可行为
-/
def check_abd9cb42a643_24 : Rule := ⟨.may, none, some "代表", "持代表证就地视察或者在常务委员会安排下统一视察建议、批评和意见办理情况"⟩
theorem rule_abd9cb42a643_24 (x : Request) :
    basis check_abd9cb42a643_24 x = .allowed ↔ established check_abd9cb42a643_24 x :=
  basis_iff check_abd9cb42a643_24 x
example : tests check_abd9cb42a643_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f
原文节选
第二十七条（节选）　承办单位可以采取适当的方式将代表建议、批评和意见的内容和办理答复情况向社会公开。
主体许可行为
-/
def check_abd9cb42a643_27 : Rule := ⟨.may, none, some "承办单位", "采取适当的方式将代表建议、批评和意见的内容和办理答复情况向社会公开"⟩
theorem rule_abd9cb42a643_27 (x : Request) :
    basis check_abd9cb42a643_27 x = .allowed ↔ established check_abd9cb42a643_27 x :=
  basis_iff check_abd9cb42a643_27 x
example : tests check_abd9cb42a643_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f
原文节选
第三十九条（节选）　代表所提建议、批评和意见产生重大经济效益或者社会效益的，常务委员会可以对代表予以表彰。
条件许可行为
-/
def check_abd9cb42a643_39 : Rule := ⟨.may, some "代表所提建议、批评和意见产生重大经济效益或者社会效益的", some "常务委员会", "对代表予以表彰"⟩
theorem rule_abd9cb42a643_39 (x : Request) :
    basis check_abd9cb42a643_39 x = .allowed ↔ established check_abd9cb42a643_39 x :=
  basis_iff check_abd9cb42a643_39 x
example : tests check_abd9cb42a643_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba
原文节选
第二十条（节选）　提请市人大常委会任命国家机关工作人员职务未获通过的，可以在半年以后再次就同一职务提请任命同一人选。
条件许可行为
-/
def check_35651e14deb9_20 : Rule := ⟨.may, some "提请市人大常委会任命国家机关工作人员职务未获通过的", none, "在半年以后再次就同一职务提请任命同一人选"⟩
theorem rule_35651e14deb9_20 (x : Request) :
    basis check_35651e14deb9_20 x = .allowed ↔ established check_35651e14deb9_20 x :=
  basis_iff check_35651e14deb9_20 x
example : tests check_35651e14deb9_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba
原文节选
第三十二条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院可以向市人大常委会提出对由市人大常委会任命或者决定任命的本机关工作人员的撤职案。
主体许可行为
-/
def check_35651e14deb9_32 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院", "向市人大常委会提出对由市人大常委会任命或者决定任命的本机关工作人员的撤职案"⟩
theorem rule_35651e14deb9_32 (x : Request) :
    basis check_35651e14deb9_32 x = .allowed ↔ established check_35651e14deb9_32 x :=
  basis_iff check_35651e14deb9_32 x
example : tests check_35651e14deb9_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文节选
第八条（节选）　专门委员会、工作委员会可以自行决定举行听证会。
主体许可行为
-/
def check_4c4d338f2d56_8 : Rule := ⟨.may, none, some "专门委员会、工作委员会", "自行决定举行听证会"⟩
theorem rule_4c4d338f2d56_8 (x : Request) :
    basis check_4c4d338f2d56_8 x = .allowed ↔ established check_4c4d338f2d56_8 x :=
  basis_iff check_4c4d338f2d56_8 x
example : tests check_4c4d338f2d56_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848e23307e4
原文节选
第六条（节选）　代表在本行政区域内调动工作的，可以调整所参加的代表小组。
条件许可行为
-/
def check_a6ad4f9b4303_6 : Rule := ⟨.may, some "代表在本行政区域内调动工作的", none, "调整所参加的代表小组"⟩
theorem rule_a6ad4f9b4303_6 (x : Request) :
    basis check_a6ad4f9b4303_6 x = .allowed ↔ established check_a6ad4f9b4303_6 x :=
  basis_iff check_a6ad4f9b4303_6 x
example : tests check_a6ad4f9b4303_6 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848e23307e4
原文节选
第九条（节选）　常务委员会组成人员、专门委员会和工作机构工作人员到区、镇进行专题调查研究时，可以邀请当地有关代表参加。
条件许可行为
-/
def check_a6ad4f9b4303_9 : Rule := ⟨.may, some "常务委员会组成人员、专门委员会和工作机构工作人员到区、镇进行专题调查研究时", none, "邀请当地有关代表参加"⟩
theorem rule_a6ad4f9b4303_9 (x : Request) :
    basis check_a6ad4f9b4303_9 x = .allowed ↔ established check_a6ad4f9b4303_9 x :=
  basis_iff check_a6ad4f9b4303_9 x
example : tests check_a6ad4f9b4303_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第二十条（节选）　市政府可以根据公用事业的不同特点征收特许经营权使用费。
主体许可行为
-/
def check_0549520b35d8_20 : Rule := ⟨.may, none, some "市政府", "根据公用事业的不同特点征收特许经营权使用费"⟩
theorem rule_0549520b35d8_20 (x : Request) :
    basis check_0549520b35d8_20 x = .allowed ↔ established check_0549520b35d8_20 x :=
  basis_iff check_0549520b35d8_20 x
example : tests check_0549520b35d8_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第五十七条（节选）　经营者或者其他行政处罚相对人、利害关系人对市政府和监管部门的处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_0549520b35d8_57 : Rule := ⟨.may, some "经营者或者其他行政处罚相对人、利害关系人对市政府和监管部门的处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_0549520b35d8_57 (x : Request) :
    basis check_0549520b35d8_57 x = .allowed ↔ established check_0549520b35d8_57 x :=
  basis_iff check_0549520b35d8_57 x
example : tests check_0549520b35d8_57 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文节选
第十一条（节选）　区主管部门可以根据便民原则委托街道办事处或者其派出机构办理养犬登记。
主体许可行为
-/
def check_34e6d804f432_11 : Rule := ⟨.may, none, some "区主管部门", "根据便民原则委托街道办事处或者其派出机构办理养犬登记"⟩
theorem rule_34e6d804f432_11 (x : Request) :
    basis check_34e6d804f432_11 x = .allowed ↔ established check_34e6d804f432_11 x :=
  basis_iff check_34e6d804f432_11 x
example : tests check_34e6d804f432_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文节选
第二十五条（节选）　餐厅、商店、市场等经营单位可以限制犬只进入其经营场所。
主体许可行为
-/
def check_34e6d804f432_25 : Rule := ⟨.may, none, some "餐厅、商店、市场等经营单位", "限制犬只进入其经营场所"⟩
theorem rule_34e6d804f432_25 (x : Request) :
    basis check_34e6d804f432_25 x = .allowed ↔ established check_34e6d804f432_25 x :=
  basis_iff check_34e6d804f432_25 x
example : tests check_34e6d804f432_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文节选
第四十一条（节选）　情节严重的，区主管部门可以暂扣其犬只十日以下。
条件许可行为
-/
def check_34e6d804f432_41 : Rule := ⟨.may, some "情节严重的", some "区主管部门", "暂扣其犬只十日以下"⟩
theorem rule_34e6d804f432_41 (x : Request) :
    basis check_34e6d804f432_41 x = .allowed ↔ established check_34e6d804f432_41 x :=
  basis_iff check_34e6d804f432_41 x
example : tests check_34e6d804f432_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第二十九条（节选）　主任会议认为法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_eed50226ea34_29 : Rule := ⟨.may, some "主任会议认为法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_eed50226ea34_29 (x : Request) :
    basis check_eed50226ea34_29 x = .allowed ↔ established check_eed50226ea34_29 x :=
  basis_iff check_eed50226ea34_29 x
example : tests check_eed50226ea34_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第三十六条（节选）　负责初审工作的市人民代表大会专门委员会、常务委员会工作机构进行立法调研、论证及对法规案进行初审时，可以邀请常务委员会法制工作机构派人参加。
条件许可行为
-/
def check_eed50226ea34_36 : Rule := ⟨.may, some "负责初审工作的市人民代表大会专门委员会、常务委员会工作机构进行立法调研、论证及对法规案进行初审时", none, "邀请常务委员会法制工作机构派人参加"⟩
theorem rule_eed50226ea34_36 (x : Request) :
    basis check_eed50226ea34_36 x = .allowed ↔ established check_eed50226ea34_36 x :=
  basis_iff check_eed50226ea34_36 x
example : tests check_eed50226ea34_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第七十六条（节选）　市人民代表大会专门委员会、常务委员会工作机构组织起草法规草案时，可以邀请市人民代表大会代表参加；
条件许可行为
-/
def check_eed50226ea34_76 : Rule := ⟨.may, some "市人民代表大会专门委员会、常务委员会工作机构组织起草法规草案时", none, "邀请市人民代表大会代表参加"⟩
theorem rule_eed50226ea34_76 (x : Request) :
    basis check_eed50226ea34_76 x = .allowed ↔ established check_eed50226ea34_76 x :=
  basis_iff check_eed50226ea34_76 x
example : tests check_eed50226ea34_76 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第八十五条（节选）　常务委员会办事机构可以聘请立法咨询专家为市人民代表大会专门委员会、常务委员会工作机构开展立法相关工作提供咨询论证意见。
主体许可行为
-/
def check_eed50226ea34_85 : Rule := ⟨.may, none, some "常务委员会办事机构", "聘请立法咨询专家为市人民代表大会专门委员会、常务委员会工作机构开展立法相关工作提供咨询论证意见"⟩
theorem rule_eed50226ea34_85 (x : Request) :
    basis check_eed50226ea34_85 x = .allowed ↔ established check_eed50226ea34_85 x :=
  basis_iff check_eed50226ea34_85 x
example : tests check_eed50226ea34_85 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第四十七条（节选）　用人单位克扣、无故拖欠员工工资或者低于最低工资标准支付工资的，人力资源主管部门有权要求用人单位在一年内定期报送工资支付表。
条件权利行使
-/
def check_6ddc9235b69d_47 : Rule := ⟨.right, some "用人单位克扣、无故拖欠员工工资或者低于最低工资标准支付工资的", some "人力资源主管部门", "要求用人单位在一年内定期报送工资支付表"⟩
theorem rule_6ddc9235b69d_47 (x : Request) :
    basis check_6ddc9235b69d_47 x = .entitled ↔ established check_6ddc9235b69d_47 x :=
  basis_iff check_6ddc9235b69d_47 x
example : tests check_6ddc9235b69d_47 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第五十五条（节选）　当事人对人力资源主管部门作出的行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_6ddc9235b69d_55 : Rule := ⟨.may, some "当事人对人力资源主管部门作出的行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_6ddc9235b69d_55 (x : Request) :
    basis check_6ddc9235b69d_55 x = .allowed ↔ established check_6ddc9235b69d_55 x :=
  basis_iff check_6ddc9235b69d_55 x
example : tests check_6ddc9235b69d_55 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eebd682e8b
原文节选
第十八条（节选）　设立人民调解委员会或者聘请人民调解员的决定被撤销后，有关单位或者组织可以依法重新设立或者聘请。
条件许可行为
-/
def check_121760d8b423_18 : Rule := ⟨.may, some "设立人民调解委员会或者聘请人民调解员的决定被撤销后", some "有关单位或者组织", "依法重新设立或者聘请"⟩
theorem rule_121760d8b423_18 (x : Request) :
    basis check_121760d8b423_18 x = .allowed ↔ established check_121760d8b423_18 x :=
  basis_iff check_121760d8b423_18 x
example : tests check_121760d8b423_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e953f077a32a2
原文节选
第三十二条（节选）　战时或者发生突发应急事件时，人民防空主管部门有权进行管理和调配。
条件权利行使
-/
def check_e0607738a13c_32 : Rule := ⟨.right, some "战时或者发生突发应急事件时", some "人民防空主管部门", "进行管理和调配"⟩
theorem rule_e0607738a13c_32 (x : Request) :
    basis check_e0607738a13c_32 x = .entitled ↔ established check_e0607738a13c_32 x :=
  basis_iff check_e0607738a13c_32 x
example : tests check_e0607738a13c_32 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第十四条（节选）　用人单位有会员一百人以上的，可以依法选举会员代表组成会员代表大会。
条件许可行为
-/
def check_9e380eab44db_14 : Rule := ⟨.may, some "用人单位有会员一百人以上的", none, "依法选举会员代表组成会员代表大会"⟩
theorem rule_9e380eab44db_14 (x : Request) :
    basis check_9e380eab44db_14 x = .allowed ↔ established check_9e380eab44db_14 x :=
  basis_iff check_9e380eab44db_14 x
example : tests check_9e380eab44db_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第二十七条（节选）　上级工会认为下级工会不能正常履行有关职责时，可以代表职工与企业、事业单位以及其他经济组织进行集体谈判。
条件许可行为
-/
def check_9e380eab44db_27 : Rule := ⟨.may, some "上级工会认为下级工会不能正常履行有关职责时", none, "代表职工与企业、事业单位以及其他经济组织进行集体谈判"⟩
theorem rule_9e380eab44db_27 (x : Request) :
    basis check_9e380eab44db_27 x = .allowed ↔ established check_9e380eab44db_27 x :=
  basis_iff check_9e380eab44db_27 x
example : tests check_9e380eab44db_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市市、区人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c
原文节选
第六条（节选）　人民政府、人民法院和人民检察院可以向本级人大常委会提出执法检查计划项目的建议。
主体许可行为
-/
def check_8fc50242d53c_6 : Rule := ⟨.may, none, some "人民政府、人民法院和人民检察院", "向本级人大常委会提出执法检查计划项目的建议"⟩
theorem rule_8fc50242d53c_6 (x : Request) :
    basis check_8fc50242d53c_6 x = .allowed ↔ established check_8fc50242d53c_6 x :=
  basis_iff check_8fc50242d53c_6 x
example : tests check_8fc50242d53c_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市建筑市场严重违法行为特别处理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ab299ba5235
原文节选
第十二条（节选）　对市住房建设部门作出的暂扣资质、资格证书决定不服的，当事人可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_74ddd4c36ca9_12 : Rule := ⟨.may, some "对市住房建设部门作出的暂扣资质、资格证书决定不服的", some "当事人", "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_74ddd4c36ca9_12 (x : Request) :
    basis check_74ddd4c36ca9_12 x = .allowed ↔ established check_74ddd4c36ca9_12 x :=
  basis_iff check_74ddd4c36ca9_12 x
example : tests check_74ddd4c36ca9_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市建筑废弃物减排与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd
原文节选
第三十六条（节选）　市主管部门可以对政府投资工程与其他工程使用建筑废弃物再生产品的比例作出规定。
主体许可行为
-/
def check_520bbccb31f3_36 : Rule := ⟨.may, none, some "市主管部门", "对政府投资工程与其他工程使用建筑废弃物再生产品的比例作出规定"⟩
theorem rule_520bbccb31f3_36 (x : Request) :
    basis check_520bbccb31f3_36 x = .allowed ↔ established check_520bbccb31f3_36 x :=
  basis_iff check_520bbccb31f3_36 x
example : tests check_520bbccb31f3_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第四十四条（节选）　市、区人民政府可以开展辅助性法律援助活动。
主体许可行为
-/
def check_f5ff2b8418a7_44 : Rule := ⟨.may, none, some "市、区人民政府", "开展辅助性法律援助活动"⟩
theorem rule_f5ff2b8418a7_44 (x : Request) :
    basis check_f5ff2b8418a7_44 x = .allowed ↔ established check_f5ff2b8418a7_44 x :=
  basis_iff check_f5ff2b8418a7_44 x
example : tests check_f5ff2b8418a7_44 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第五十四条（节选）　本市社区工作站不按规定出具经济状况证明或者弄虚作假的，司法行政机关可以建议有关机关对负责的主管人员和其他直接责任人员给予行政处分。
条件许可行为
-/
def check_f5ff2b8418a7_54 : Rule := ⟨.may, some "本市社区工作站不按规定出具经济状况证明或者弄虚作假的", some "司法行政机关", "建议有关机关对负责的主管人员和其他直接责任人员给予行政处分"⟩
theorem rule_f5ff2b8418a7_54 (x : Request) :
    basis check_f5ff2b8418a7_54 x = .allowed ↔ established check_f5ff2b8418a7_54 x :=
  basis_iff check_f5ff2b8418a7_54 x
example : tests check_f5ff2b8418a7_54 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第六十七条（节选）　当事人对海事部门以及有关部门作出的行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_160e86615b3c_67 : Rule := ⟨.may, some "当事人对海事部门以及有关部门作出的行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_160e86615b3c_67 (x : Request) :
    basis check_160e86615b3c_67 x = .allowed ↔ established check_160e86615b3c_67 x :=
  basis_iff check_160e86615b3c_67 x
example : tests check_160e86615b3c_67 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文节选
第二十二条（节选）　案件当事人或者利害关系人要求鉴证人回避的，可以向委托机关提出。
条件许可行为
-/
def check_ea2de79a9e9e_22 : Rule := ⟨.may, some "案件当事人或者利害关系人要求鉴证人回避的", none, "向委托机关提出"⟩
theorem rule_ea2de79a9e9e_22 (x : Request) :
    basis check_ea2de79a9e9e_22 x = .allowed ↔ established check_ea2de79a9e9e_22 x :=
  basis_iff check_ea2de79a9e9e_22 x
example : tests check_ea2de79a9e9e_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第五十五条（节选）　组织物业服务企业安排督导员的，可以采用购买服务的方式。
条件许可行为
-/
def check_c9757f2a337c_55 : Rule := ⟨.may, some "组织物业服务企业安排督导员的", none, "采用购买服务的方式"⟩
theorem rule_c9757f2a337c_55 (x : Request) :
    basis check_c9757f2a337c_55 x = .allowed ↔ established check_c9757f2a337c_55 x :=
  basis_iff check_c9757f2a337c_55 x
example : tests check_c9757f2a337c_55 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市职业训练条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3692e2270
原文节选
第二十四条（节选）　劳动者参加职业训练后，可以依法向职业技能鉴定机构申请技能鉴定；
条件许可行为
-/
def check_7dfff63d680e_24 : Rule := ⟨.may, some "劳动者参加职业训练后", none, "依法向职业技能鉴定机构申请技能鉴定"⟩
theorem rule_7dfff63d680e_24 (x : Request) :
    basis check_7dfff63d680e_24 x = .allowed ↔ established check_7dfff63d680e_24 x :=
  basis_iff check_7dfff63d680e_24 x
example : tests check_7dfff63d680e_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第四十九条（节选）　当事人对水务主管部门以及有关部门作出的行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_cbe905faf8ac_49 : Rule := ⟨.may, some "当事人对水务主管部门以及有关部门作出的行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_cbe905faf8ac_49 (x : Request) :
    basis check_cbe905faf8ac_49 x = .allowed ↔ established check_cbe905faf8ac_49 x :=
  basis_iff check_cbe905faf8ac_49 x
example : tests check_cbe905faf8ac_49 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市茅洲河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765c156f18b0
原文节选
第九条（节选）　经两市人民政府协商一致认为确有必要的，可以共同提请省人民政府相关主管部门提高茅洲河流域水污染物排放标准。
条件许可行为
-/
def check_2a2904070819_9 : Rule := ⟨.may, some "经两市人民政府协商一致认为确有必要的", none, "共同提请省人民政府相关主管部门提高茅洲河流域水污染物排放标准"⟩
theorem rule_2a2904070819_9 (x : Request) :
    basis check_2a2904070819_9 x = .allowed ↔ established check_2a2904070819_9 x :=
  basis_iff check_2a2904070819_9 x
example : tests check_2a2904070819_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第三十八条（节选）　符合有关规定的，可以享受高新技术企业、项目和技术改造的优惠政策。
条件许可行为
-/
def check_b8df6aa54308_38 : Rule := ⟨.may, some "符合有关规定的", none, "享受高新技术企业、项目和技术改造的优惠政策"⟩
theorem rule_b8df6aa54308_38 (x : Request) :
    basis check_b8df6aa54308_38 x = .allowed ↔ established check_b8df6aa54308_38 x :=
  basis_iff check_b8df6aa54308_38 x
example : tests check_b8df6aa54308_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
