import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《宁波市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76
原文节选
第四十五条（节选）　违反本条例规定，国家机关及其工作人员在全民健身工作中不依法履行职责，或者有其他滥用职权、徇私舞弊、玩忽职守行为的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_9278970dc434_45 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本条例规定，国家机关及其工作人员在全民健身工作中不依法履行职责，或者有其他滥用职权、徇私舞弊、玩忽职守行为的", []⟩
theorem rule_9278970dc434_45 (e : Evidence) :
    review check_9278970dc434_45 e = .matched ↔ supported check_9278970dc434_45 e :=
  matched_iff check_9278970dc434_45 e
example : tests check_9278970dc434_45 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《宁波市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804ef8f5bf71f5
原文节选
第三十七条（节选）　违反本条例的规定，有关主管部门及其工作人员，未依法履行职责的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_d560f8826a40_37 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本条例的规定，有关主管部门及其工作人员，未依法履行职责的", []⟩
theorem rule_d560f8826a40_37 (e : Evidence) :
    review check_d560f8826a40_37 e = .matched ↔ supported check_d560f8826a40_37 e :=
  matched_iff check_d560f8826a40_37 e
example : tests check_d560f8826a40_37 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《宁波市农村绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16
原文节选
第三十七条（节选）　林业行政主管部门的工作人员和其他国家机关的有关工作人员违反本条例规定，有下列行为之一的，由所在单位或者上一级主管部门给予行政处分；构成犯罪的，依法追究刑事责任：（一）对责任区内盗伐滥伐林木、破坏绿化用地事件不予制止或制止不力的；（二）不服从扑火指挥机构的指挥或者延误扑火时间，影响扑火救灾的；（三）在绿化规划、设计审批、种苗供应、检查验收中弄虚作假、徇私舞弊的；（四）挥霍浪费、挪用绿化资金的；（五）违法批准征用、占用林地的；（六）其他滥用职权、玩忽职守和徇私舞弊的行为。
列举行为行政处分核对
-/
def check_c6b6ef9adba5_37 : Rule := ⟨"林业行政主管部门的工作人员和其他国家机关的有关工作人员违反本条例规定，", "由所在单位或者上一级主管部门给予行政处分", some "所在单位或者上一级主管部门", none, .administrative,
    "对责任区内盗伐滥伐林木、破坏绿化用地事件不予制止或制止不力的", ["不服从扑火指挥机构的指挥或者延误扑火时间，影响扑火救灾的", "在绿化规划、设计审批、种苗供应、检查验收中弄虚作假、徇私舞弊的", "挥霍浪费、挪用绿化资金的", "违法批准征用、占用林地的", "其他滥用职权、玩忽职守和徇私舞弊的行为"]⟩
theorem rule_c6b6ef9adba5_37 (e : Evidence) :
    review check_c6b6ef9adba5_37 e = .matched ↔ supported check_c6b6ef9adba5_37 e :=
  matched_iff check_c6b6ef9adba5_37 e
example : tests check_c6b6ef9adba5_37 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第六十条（节选）　违反本条例规定，市和区（县、市）人民政府和城乡建设、文物等有关部门及其工作人员在历史文化名城、街区、名镇、名村以及历史建筑监督管理工作中滥用职权、玩忽职守、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_584f3ba643b1_60 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员，依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本条例规定，市和区（县、市）人民政府和城乡建设、文物等有关部门及其工作人员在历史文化名城、街区、名镇、名村以及历史建筑监督管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_584f3ba643b1_60 (e : Evidence) :
    review check_584f3ba643b1_60 e = .matched ↔ supported check_584f3ba643b1_60 e :=
  matched_iff check_584f3ba643b1_60 e
example : tests check_584f3ba643b1_60 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《宁波市城市排水和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e
原文节选
第四十七条（节选）　违反本条例的规定，各级人民政府、排水主管部门和其他负有城市排水和再生水利用监管职责的部门及其工作人员，未依法履行法定职责或者有其他徇私舞弊、玩忽职守、滥用职权行为的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_6ce645655e0c_47 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本条例的规定，各级人民政府、排水主管部门和其他负有城市排水和再生水利用监管职责的部门及其工作人员，未依法履行法定职责或者有其他徇私舞弊、玩忽职守、滥用职权行为的", []⟩
theorem rule_6ce645655e0c_47 (e : Evidence) :
    review check_6ce645655e0c_47 e = .matched ↔ supported check_6ce645655e0c_47 e :=
  matched_iff check_6ce645655e0c_47 e
example : tests check_6ce645655e0c_47 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文节选
第四十五条（节选）　违反本条例规定，各级人民政府、有关主管部门及其工作人员在基层公共卫生服务工作中不依法履行职责，或者有其他滥用职权、徇私舞弊、玩忽职守等行为的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_13ec7d6d111d_45 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本条例规定，各级人民政府、有关主管部门及其工作人员在基层公共卫生服务工作中不依法履行职责，或者有其他滥用职权、徇私舞弊、玩忽职守等行为的", []⟩
theorem rule_13ec7d6d111d_45 (e : Evidence) :
    review check_13ec7d6d111d_45 e = .matched ↔ supported check_13ec7d6d111d_45 e :=
  matched_iff check_13ec7d6d111d_45 e
example : tests check_13ec7d6d111d_45 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
原文节选
第四十五条（节选）　教育行政部门和其他有关部门违反本条例规定，不履行法定职责的，对有关责任人员依法给予处分。
履职行为处分核对
-/
def check_d0bbd11e06a9_45 : Rule := ⟨"", "对有关责任人员依法给予处分", none, some "有关责任人员", .discipline,
    "教育行政部门和其他有关部门违反本条例规定，不履行法定职责的", []⟩
theorem rule_d0bbd11e06a9_45 (e : Evidence) :
    review check_d0bbd11e06a9_45 e = .matched ↔ supported check_d0bbd11e06a9_45 e :=
  matched_iff check_d0bbd11e06a9_45 e
example : tests check_d0bbd11e06a9_45 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《宁波市宗教活动场所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfe9b225aef
原文节选
第二十八条（节选）　国家机关及其工作人员在宗教活动场所管理工作中，未依法履行职责，或者有其他徇私舞弊、玩忽职守、滥用职权行为的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_674c77bc9eb8_28 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "国家机关及其工作人员在宗教活动场所管理工作中，未依法履行职责，或者有其他徇私舞弊、玩忽职守、滥用职权行为的", []⟩
theorem rule_674c77bc9eb8_28 (e : Evidence) :
    review check_674c77bc9eb8_28 e = .matched ↔ supported check_674c77bc9eb8_28 e :=
  matched_iff check_674c77bc9eb8_28 e
example : tests check_674c77bc9eb8_28 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《宁波市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc42c47b70ec
原文节选
第四十四条（节选）　市和区县（市）人民政府及其工作部门和镇（乡）人民政府、街道办事处的工作人员在居家养老服务工作中不履行、不当履行或者违法履行职责的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_ee6df81f37b6_44 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "市和区县（市）人民政府及其工作部门和镇（乡）人民政府、街道办事处的工作人员在居家养老服务工作中不履行、不当履行或者违法履行职责的", []⟩
theorem rule_ee6df81f37b6_44 (e : Evidence) :
    review check_ee6df81f37b6_44 e = .matched ↔ supported check_ee6df81f37b6_44 e :=
  matched_iff check_ee6df81f37b6_44 e
example : tests check_ee6df81f37b6_44 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《宁波市甬江奉化江余姚江河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f2f67bd2508
原文节选
第三十三条（节选）　水行政主管部门和其他相关部门及其工作人员违反本条例，有下列情形之一的，由有权机关按照管理权限，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）不依法实施涉河建设项目审批的；（二）不按规定履行河道整治、保洁等职责的；（三）对发现的危害河道安全的违法行为不予查处，或者在查处违法行为过程中推诿、拖延履行相关职责，造成较为严重后果的；（四）其他玩忽职守、滥用职权、徇私舞弊行为。
列举行为行政处分核对
-/
def check_786be5bc8a2a_33 : Rule := ⟨"水行政主管部门和其他相关部门及其工作人员违反本条例，", "由有权机关按照管理权限，对直接负责的主管人员和其他直接责任人员依法给予行政处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .administrative,
    "不依法实施涉河建设项目审批的", ["不按规定履行河道整治、保洁等职责的", "对发现的危害河道安全的违法行为不予查处，或者在查处违法行为过程中推诿、拖延履行相关职责，造成较为严重后果的", "其他玩忽职守、滥用职权、徇私舞弊行为"]⟩
theorem rule_786be5bc8a2a_33 (e : Evidence) :
    review check_786be5bc8a2a_33 e = .matched ↔ supported check_786be5bc8a2a_33 e :=
  matched_iff check_786be5bc8a2a_33 e
example : tests check_786be5bc8a2a_33 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第六十四条（节选）　科技主管部门和其他有关部门及其工作人员违反本条例规定，在科技创新服务和管理活动中滥用职权、玩忽职守、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_934c12544aa9_64 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "科技主管部门和其他有关部门及其工作人员违反本条例规定，在科技创新服务和管理活动中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_934c12544aa9_64 (e : Evidence) :
    review check_934c12544aa9_64 e = .matched ↔ supported check_934c12544aa9_64 e :=
  matched_iff check_934c12544aa9_64 e
example : tests check_934c12544aa9_64 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《宁波市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b5c044c44
原文节选
第三十二条（节选）　违反本条例规定，从事终身教育的相关部门、单位及其工作人员有下列行为之一，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）侵占、截留或者挪用终身教育经费的；（二）违法统计终身教育数据的；（三）擅自改变捐赠款物性质、用途的；（四）有其他玩忽职守、滥用职权、徇私舞弊行为的。
列举行为处分核对
-/
def check_c6d7483ef278_32 : Rule := ⟨"违反本条例规定，从事终身教育的相关部门、单位及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "侵占、截留或者挪用终身教育经费的", ["违法统计终身教育数据的", "擅自改变捐赠款物性质、用途的", "有其他玩忽职守、滥用职权、徇私舞弊行为的"]⟩
theorem rule_c6d7483ef278_32 (e : Evidence) :
    review check_c6d7483ef278_32 e = .matched ↔ supported check_c6d7483ef278_32 e :=
  matched_iff check_c6d7483ef278_32 e
example : tests check_c6d7483ef278_32 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《宁波市菜市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9e841b4a1c
原文节选
第三十六条（节选）　违反本条例的规定，有关行政管理部门及其工作人员，未依法履行职责，或者有其他徇私舞弊、玩忽职守、滥用职权行为的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_e4bc445c2a98_36 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本条例的规定，有关行政管理部门及其工作人员，未依法履行职责，或者有其他徇私舞弊、玩忽职守、滥用职权行为的", []⟩
theorem rule_e4bc445c2a98_36 (e : Evidence) :
    review check_e4bc445c2a98_36 e = .matched ↔ supported check_e4bc445c2a98_36 e :=
  matched_iff check_e4bc445c2a98_36 e
example : tests check_e4bc445c2a98_36 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文节选
第四十八条（节选）　违反本条例规定，各级人民政府、有关主管部门及其工作人员在院前医疗急救服务工作中不依法履行职责，或者有其他滥用职权、徇私舞弊、玩忽职守等行为的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_459dbc8a5f25_48 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本条例规定，各级人民政府、有关主管部门及其工作人员在院前医疗急救服务工作中不依法履行职责，或者有其他滥用职权、徇私舞弊、玩忽职守等行为的", []⟩
theorem rule_459dbc8a5f25_48 (e : Evidence) :
    review check_459dbc8a5f25_48 e = .matched ↔ supported check_459dbc8a5f25_48 e :=
  matched_iff check_459dbc8a5f25_48 e
example : tests check_459dbc8a5f25_48 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《宁波市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869c125cf341a8
原文节选
第三十五条（节选）　违反本条例规定,国家工作人员在预防和制止家庭暴力工作中不依法履行职责,或者有其他滥用职权、徇私舞弊、玩忽职守行为的,由有权机关依法给予处分。
履职行为处分核对
-/
def check_12ca3594e2e8_35 : Rule := ⟨"", "由有权机关依法给予处分", some "有权机关", none, .discipline,
    "违反本条例规定,国家工作人员在预防和制止家庭暴力工作中不依法履行职责,或者有其他滥用职权、徇私舞弊、玩忽职守行为的", []⟩
theorem rule_12ca3594e2e8_35 (e : Evidence) :
    review check_12ca3594e2e8_35 e = .matched ↔ supported check_12ca3594e2e8_35 e :=
  matched_iff check_12ca3594e2e8_35 e
example : tests check_12ca3594e2e8_35 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
