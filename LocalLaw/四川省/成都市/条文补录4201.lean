import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文节选
第三十二条（节选）　有下列行为之一的，由市人民政府或者监察机关责令改正，通报批评；对直接负责的主管人员和其他直接责任人依法给予政务处分：（一）未按照本条例规定制定三岔湖区域专项规划、控制性详细规划，或者违反本条例规定编制、审批、修改三岔湖区域专项规划、控制性详细规划的；（二）违反本条例规定批准新建、改建、扩建各类建设项目的；（三）违反本条例规定批准建设水上活动设施、开展水上活动的；（四）违反本条例规定批准设置排污口的；（五）不履行本条例规定的三岔湖水环境保护监督管理职责的。
列举行为择一核对
-/
def check_fd93cda3a578_32 : Rule := ⟨"有", "下列行为之一的，由市人民政府或者监察机关责令改正，通报批评；对直接负责的主管人员和其他直接责任人依法给予政务处分",
    "未按照本条例规定制定三岔湖区域专项规划、控制性详细规划，或者违反本条例规定编制、审批、修改三岔湖区域专项规划、控制性详细规划的", "违反本条例规定批准新建、改建、扩建各类建设项目的", ["违反本条例规定批准建设水上活动设施、开展水上活动的", "违反本条例规定批准设置排污口的", "不履行本条例规定的三岔湖水环境保护监督管理职责的"], none⟩
theorem rule_fd93cda3a578_32 (e : Evidence) :
    review check_fd93cda3a578_32 e = .triggered ↔ hit check_fd93cda3a578_32 e :=
  hit_iff check_fd93cda3a578_32 e
example : tests check_fd93cda3a578_32 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《成都市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0cfda023a6
原文节选
第二十三条（节选）　有下列情况之一，单位和员工可以根据平等自愿的原则，对专利申请权和专利权的归属等事项作出约定：（一）利用本单位的物质技术条件进行发明创造的；（二）个人兼职进行发明创造的；（三）合作或者委托进行发明创造的；（四）在其他单位进修、学习或者工作期间进行发明创造的；（五）订立其他科学研究与开发合同的。
列举情形择一核对
-/
def check_44591fc634ca_23 : Rule := ⟨"有", "下列情况之一，单位和员工可以根据平等自愿的原则，对专利申请权和专利权的归属等事项作出约定",
    "利用本单位的物质技术条件进行发明创造的", "个人兼职进行发明创造的", ["合作或者委托进行发明创造的", "在其他单位进修、学习或者工作期间进行发明创造的", "订立其他科学研究与开发合同的"], none⟩
theorem rule_44591fc634ca_23 (e : Evidence) :
    review check_44591fc634ca_23 e = .triggered ↔ hit check_44591fc634ca_23 e :=
  hit_iff check_44591fc634ca_23 e
example : tests check_44591fc634ca_23 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《成都市人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822b8de64b2
原文节选
第二十三条（节选）　有下列情况之一的，市人大常委会可以组织执法情况跟踪检查：（一）市人民政府及相关部门或者市人民法院、市人民检察院已经采取整改措施，但有必要对整改目标的实现情况进行跟踪检查的；（二）执法检查中发现的重大问题以及其他问题需要进行跟踪检查的。
列举情形择一核对
-/
def check_f1fee392650e_23 : Rule := ⟨"有", "下列情况之一的，市人大常委会可以组织执法情况跟踪检查",
    "市人民政府及相关部门或者市人民法院、市人民检察院已经采取整改措施，但有必要对整改目标的实现情况进行跟踪检查的", "执法检查中发现的重大问题以及其他问题需要进行跟踪检查的", [], none⟩
theorem rule_f1fee392650e_23 (e : Evidence) :
    review check_f1fee392650e_23 e = .triggered ↔ hit check_f1fee392650e_23 e :=
  hit_iff check_f1fee392650e_23 e
example : tests check_f1fee392650e_23 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《成都市兴隆湖区域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1393140b91bbd
原文节选
第二十六条（节选）　违反本条例规定，主管部门及其工作人员有下列行为之一的，由市人民政府或者监察机关依据职权责令改正，通报批评；对直接负责的主管人员和其他直接责任人给予处分：（一）未依法组织编制兴隆湖区域专项规划或者控制性详细规划的；（二）未经法定程序修改兴隆湖区域专项规划或者控制性详细规划的；（三）超越职权或者违反规划改变兴隆湖区域土地用途的。
列举行为择一核对
-/
def check_4c9598dcd48e_26 : Rule := ⟨"违反本条例规定，主管部门及其工作人员有", "下列行为之一的，由市人民政府或者监察机关依据职权责令改正，通报批评；对直接负责的主管人员和其他直接责任人给予处分",
    "未依法组织编制兴隆湖区域专项规划或者控制性详细规划的", "未经法定程序修改兴隆湖区域专项规划或者控制性详细规划的", ["超越职权或者违反规划改变兴隆湖区域土地用途的"], none⟩
theorem rule_4c9598dcd48e_26 (e : Evidence) :
    review check_4c9598dcd48e_26 e = .triggered ↔ hit check_4c9598dcd48e_26 e :=
  hit_iff check_4c9598dcd48e_26 e
example : tests check_4c9598dcd48e_26 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《成都市历史文化名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855ce854fe796a
原文节选
第十二条（节选）　具备下列条件之一的镇、村（社区），可以申报市级历史文化名镇、名村：（一）存在不可移动文物、历史建筑或者传统建筑等较为完整的历史遗存；（二）保留着具有特色的地形地貌、传统格局、历史风貌；（三）保留着具有历史影响的工程、产业、事件或者人物相关的要素，或者具有独特的文化特色、民族特色。
列举条件择一核对
-/
def check_9df9ff1376d5_12 : Rule := ⟨"具备", "下列条件之一的镇、村（社区），可以申报市级历史文化名镇、名村",
    "存在不可移动文物、历史建筑或者传统建筑等较为完整的历史遗存", "保留着具有特色的地形地貌、传统格局、历史风貌", ["保留着具有历史影响的工程、产业、事件或者人物相关的要素，或者具有独特的文化特色、民族特色"], none⟩
theorem rule_9df9ff1376d5_12 (e : Evidence) :
    review check_9df9ff1376d5_12 e = .triggered ↔ hit check_9df9ff1376d5_12 e :=
  hit_iff check_9df9ff1376d5_12 e
example : tests check_9df9ff1376d5_12 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《成都市历史文化名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855ce854fe796a
原文节选
第十三条（节选）　具备下列条件之一的村（社区），可以申报市级传统村落：（一）保留着一定数量的传统建筑或者具有川西林盘等独特风貌；（二）原有的地形地貌、山川水系、传统格局等保存基本完整；（三）拥有一定的历史遗存或者非物质文化遗产资源，地域文化或者民族特色仍在村民中活态传承。
列举条件择一核对
-/
def check_9df9ff1376d5_13 : Rule := ⟨"具备", "下列条件之一的村（社区），可以申报市级传统村落",
    "保留着一定数量的传统建筑或者具有川西林盘等独特风貌", "原有的地形地貌、山川水系、传统格局等保存基本完整", ["拥有一定的历史遗存或者非物质文化遗产资源，地域文化或者民族特色仍在村民中活态传承"], none⟩
theorem rule_9df9ff1376d5_13 (e : Evidence) :
    review check_9df9ff1376d5_13 e = .triggered ↔ hit check_9df9ff1376d5_13 e :=
  hit_iff check_9df9ff1376d5_13 e
example : tests check_9df9ff1376d5_13 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《成都市历史文化名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855ce854fe796a
原文节选
第三十六条（节选）　有下列情形之一的，由监察机关或者上级机关责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处理：（一）因保护不力导致历史文化名镇、名村和传统村落的历史文化价值受到严重损害的；（二）未在规定期限组织编制或者未按照法定权限、依据、程序组织编制、修改保护规划的；（三）未对预先保护对象采取预先保护措施的；（四）未将批准的保护规划予以公布的；（五）未在规定期限内设置保护标志牌的；（六）未按照规定建立保护工作档案的；（七）其他在历史文化名镇、名村和传统村落保护管理工作中不履行本条例规定职责的。
列举情形择一核对
-/
def check_9df9ff1376d5_36 : Rule := ⟨"有", "下列情形之一的，由监察机关或者上级机关责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处理",
    "因保护不力导致历史文化名镇、名村和传统村落的历史文化价值受到严重损害的", "未在规定期限组织编制或者未按照法定权限、依据、程序组织编制、修改保护规划的", ["未对预先保护对象采取预先保护措施的", "未将批准的保护规划予以公布的", "未在规定期限内设置保护标志牌的", "未按照规定建立保护工作档案的", "其他在历史文化名镇、名村和传统村落保护管理工作中不履行本条例规定职责的"], some "其他在历史文化名镇、名村和传统村落保护管理工作中不履行本条例规定职责的"⟩
theorem rule_9df9ff1376d5_36 (e : Evidence) :
    review check_9df9ff1376d5_36 e = .triggered ↔ hit check_9df9ff1376d5_36 e :=
  hit_iff check_9df9ff1376d5_36 e
example : tests check_9df9ff1376d5_36 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文节选
第二十六条（节选）　发生下列情形之一的，运营企业应当按照城市公共交通主管部门的统一调度和应急预案，完成应急物资、人员的运输任务：（一）抢险救灾；（二）主要客流集散点运力严重不足；（三）举行重大公共活动；（四）其他需要应急运输的情形。
列举情形择一核对
-/
def check_dcffcea8d02f_26 : Rule := ⟨"发生", "下列情形之一的，运营企业应当按照城市公共交通主管部门的统一调度和应急预案，完成应急物资、人员的运输任务",
    "抢险救灾", "主要客流集散点运力严重不足", ["举行重大公共活动", "其他需要应急运输的情形"], some "其他需要应急运输的情形"⟩
theorem rule_dcffcea8d02f_26 (e : Evidence) :
    review check_dcffcea8d02f_26 e = .triggered ↔ hit check_dcffcea8d02f_26 e :=
  hit_iff check_dcffcea8d02f_26 e
example : tests check_dcffcea8d02f_26 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第五十四条（节选）　市和区（市）县人民政府及有关部门，有下列行为之一的，由上级行政机关或者监察机关责令改正，通报批评；对负责人和其他直接责任人员依法予以处理：（一）未按照本条例规定编制、修改各类专项规划、城市设计或者相关技术导则的；（二）违反本条例规定核发用地手续、核准规划许可手续的；（三）违反本条例规定办理户外广告、招牌设置许可手续的；（四）其他不履行城市景观风貌保护职责或者履行职责过程中滥用职权、徇私舞弊的。
列举行为择一核对
-/
def check_9bd4cf5abcf3_54 : Rule := ⟨"市和区（市）县人民政府及有关部门，有", "下列行为之一的，由上级行政机关或者监察机关责令改正，通报批评；对负责人和其他直接责任人员依法予以处理",
    "未按照本条例规定编制、修改各类专项规划、城市设计或者相关技术导则的", "违反本条例规定核发用地手续、核准规划许可手续的", ["违反本条例规定办理户外广告、招牌设置许可手续的", "其他不履行城市景观风貌保护职责或者履行职责过程中滥用职权、徇私舞弊的"], some "其他不履行城市景观风貌保护职责或者履行职责过程中滥用职权、徇私舞弊的"⟩
theorem rule_9bd4cf5abcf3_54 (e : Evidence) :
    review check_9bd4cf5abcf3_54 e = .triggered ↔ hit check_9bd4cf5abcf3_54 e :=
  hit_iff check_9bd4cf5abcf3_54 e
example : tests check_9bd4cf5abcf3_54 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《成都市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
原文节选
第四十六条（节选）　城市管理综合行政执法部门及其行政执法人员有下列情形之一的，由所在单位或者上级主管部门、监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分：（一）对依法应当予以制止或者处罚的违法行为不予制止、处罚的；（二）对依法应当处理的举报投诉不处理的；（三）应当移送有关部门处理而不及时移送的；（四）放弃、推诿、拖延、拒绝履行职责的其他情形。
列举情形择一核对
-/
def check_0828bd8d83dc_46 : Rule := ⟨"城市管理综合行政执法部门及其行政执法人员有", "下列情形之一的，由所在单位或者上级主管部门、监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分",
    "对依法应当予以制止或者处罚的违法行为不予制止、处罚的", "对依法应当处理的举报投诉不处理的", ["应当移送有关部门处理而不及时移送的", "放弃、推诿、拖延、拒绝履行职责的其他情形"], none⟩
theorem rule_0828bd8d83dc_46 (e : Evidence) :
    review check_0828bd8d83dc_46 e = .triggered ↔ hit check_0828bd8d83dc_46 e :=
  hit_iff check_0828bd8d83dc_46 e
example : tests check_0828bd8d83dc_46 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文节选
第三十三条（节选）　再生水供水管网覆盖区域内，有下列情形之一的，应当优先使用再生水：（一）发电、冷却、洗涤等工业用水；（二）景观水体、河道补水、林草培育、城镇绿化、湿地养护等生态环境用水；（三）道路喷洒、车辆清洗、建筑施工、公厕冲洗和其他市政用水；（四）其他适宜使用再生水的情形。
列举情形择一核对
-/
def check_c61c57343173_33 : Rule := ⟨"再生水供水管网覆盖区域内，有", "下列情形之一的，应当优先使用再生水",
    "发电、冷却、洗涤等工业用水", "景观水体、河道补水、林草培育、城镇绿化、湿地养护等生态环境用水", ["道路喷洒、车辆清洗、建筑施工、公厕冲洗和其他市政用水", "其他适宜使用再生水的情形"], some "其他适宜使用再生水的情形"⟩
theorem rule_c61c57343173_33 (e : Evidence) :
    review check_c61c57343173_33 e = .triggered ↔ hit check_c61c57343173_33 e :=
  hit_iff check_c61c57343173_33 e
example : tests check_c61c57343173_33 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第五十二条（节选）　有下列行为之一的，由有权机关责令改正；对直接负责的主管人员和其他责任人员依法依规给予处理：（一）违反本条例规定核发用地手续的；（二）违反本条例规定核准建设工程规划许可手续的；（三）违反本条例规定核发施工许可手续的；（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为择一核对
-/
def check_e5d34c41c2db_52 : Rule := ⟨"有", "下列行为之一的，由有权机关责令改正；对直接负责的主管人员和其他责任人员依法依规给予处理",
    "违反本条例规定核发用地手续的", "违反本条例规定核准建设工程规划许可手续的", ["违反本条例规定核发施工许可手续的", "其他滥用职权、玩忽职守、徇私舞弊的行为"], some "其他滥用职权、玩忽职守、徇私舞弊的行为"⟩
theorem rule_e5d34c41c2db_52 (e : Evidence) :
    review check_e5d34c41c2db_52 e = .triggered ↔ hit check_e5d34c41c2db_52 e :=
  hit_iff check_e5d34c41c2db_52 e
example : tests check_e5d34c41c2db_52 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第五十三条（节选）　违反本条例规定，擅自实施下列行为之一的，由行业主管部门责令停止建设、限期拆除；逾期不拆除的，由市、区（市）县人民政府责成有关部门依法拆除，所需费用由违法者承担，并处建设工程造价百分之十的罚款：（一）在通风廊道区域新建、改建、扩建排放大气污染物的工业项目的；（二）在本市绕城高速公路（G4202）以内区域新建大型物流集散中心或者商品批发市场的；（三）在本市绕城高速公路（G4202）以内新建、扩建混凝土（砂浆）、沥青搅拌站的。
列举行为择一核对
-/
def check_e5d34c41c2db_53 : Rule := ⟨"违反本条例规定，擅自实施", "下列行为之一的，由行业主管部门责令停止建设、限期拆除；逾期不拆除的，由市、区（市）县人民政府责成有关部门依法拆除，所需费用由违法者承担，并处建设工程造价百分之十的罚款",
    "在通风廊道区域新建、改建、扩建排放大气污染物的工业项目的", "在本市绕城高速公路（G4202）以内区域新建大型物流集散中心或者商品批发市场的", ["在本市绕城高速公路（G4202）以内新建、扩建混凝土（砂浆）、沥青搅拌站的"], none⟩
theorem rule_e5d34c41c2db_53 (e : Evidence) :
    review check_e5d34c41c2db_53 e = .triggered ↔ hit check_e5d34c41c2db_53 e :=
  hit_iff check_e5d34c41c2db_53 e
example : tests check_e5d34c41c2db_53 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《成都市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128838f063bfd
原文节选
第八条（节选）　申请举行集会、游行、示威，有下列情形之一的，不予许可:（一）反对宪法所确定的基本原则的;（二）危害国家统一、主权和领土完整的;（三）破坏民族团结，煽动民族分裂的;（四）有充分根据认定申请举行的集会、游行、示威将直接危害公共安全或者严重破坏社会秩序的。
列举情形择一核对
-/
def check_d86a13c6cdcb_8 : Rule := ⟨"申请举行集会、游行、示威，有", "下列情形之一的，不予许可",
    "反对宪法所确定的基本原则的", "危害国家统一、主权和领土完整的", ["破坏民族团结，煽动民族分裂的", "有充分根据认定申请举行的集会、游行、示威将直接危害公共安全或者严重破坏社会秩序的"], none⟩
theorem rule_d86a13c6cdcb_8 (e : Evidence) :
    review check_d86a13c6cdcb_8 e = .triggered ↔ hit check_d86a13c6cdcb_8 e :=
  hit_iff check_d86a13c6cdcb_8 e
example : tests check_d86a13c6cdcb_8 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《成都市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01904330a1007884
原文节选
第四十三条（节选）　国家机关、履行公共管理和服务职责的事业单位及其工作人员违反本条例规定，有下列行为之一的，由本级人民政府或者上级机关责令改正；造成不良后果或者影响的，对负有责任的领导人员和直接责任人员依法予以处理：（一）未按照规定收集、汇聚、共享、开放、应用公共数据的；（二）未按照规定开展公共数据目录编制、公共数据普查、质量管控、校核工作的；（三）未依法履行数据安全监管职责的；（四）擅自新建跨部门、跨层级的公共数据平台和共享、开放通道的；（五）未通过公共数据开放或者授权运营等法定渠道，擅自将公共数据提供给市场主体的；（六）篡改、伪造、破坏、泄露公共数据的；（七）滥用职权、玩忽职守、徇私舞弊的；（八）违反本条例规定的其他情形。
列举行为择一核对
-/
def check_d102e837a934_43 : Rule := ⟨"国家机关、履行公共管理和服务职责的事业单位及其工作人员违反本条例规定，有", "下列行为之一的，由本级人民政府或者上级机关责令改正；造成不良后果或者影响的，对负有责任的领导人员和直接责任人员依法予以处理",
    "未按照规定收集、汇聚、共享、开放、应用公共数据的", "未按照规定开展公共数据目录编制、公共数据普查、质量管控、校核工作的", ["未依法履行数据安全监管职责的", "擅自新建跨部门、跨层级的公共数据平台和共享、开放通道的", "未通过公共数据开放或者授权运营等法定渠道，擅自将公共数据提供给市场主体的", "篡改、伪造、破坏、泄露公共数据的", "滥用职权、玩忽职守、徇私舞弊的", "违反本条例规定的其他情形"], none⟩
theorem rule_d102e837a934_43 (e : Evidence) :
    review check_d102e837a934_43 e = .triggered ↔ hit check_d102e837a934_43 e :=
  hit_iff check_d102e837a934_43 e
example : tests check_d102e837a934_43 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文节选
第二十三条（节选）　有下列情况之一的，燃气管理部门应当采取措施，保障燃气用户的正常用气：（一）管道燃气经营者临时调整供气量或者暂停供气未及时恢复正常供气的；（二）管道燃气经营者因突发事件影响供气未采取紧急措施的；（三）燃气经营者擅自停业、歇业的；（四）燃气管理部门依法撤回、撤销、注销、吊销燃气经营许可的。
列举情形择一核对
-/
def check_4188d2d5268c_23 : Rule := ⟨"有", "下列情况之一的，燃气管理部门应当采取措施，保障燃气用户的正常用气",
    "管道燃气经营者临时调整供气量或者暂停供气未及时恢复正常供气的", "管道燃气经营者因突发事件影响供气未采取紧急措施的", ["燃气经营者擅自停业、歇业的", "燃气管理部门依法撤回、撤销、注销、吊销燃气经营许可的"], none⟩
theorem rule_4188d2d5268c_23 (e : Evidence) :
    review check_4188d2d5268c_23 e = .triggered ↔ hit check_4188d2d5268c_23 e :=
  hit_iff check_4188d2d5268c_23 e
example : tests check_4188d2d5268c_23 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第二十五条（节选）　符合下列情形之一的，应当召开首次业主大会会议：（一）交付的专有部分面积达到建筑物总面积百分之五十以上或者交付的房屋套数达到总套数百分之五十以上；（二）首套房屋交付已满两年且交付的房屋套数达到总套数百分之二十以上；（三）前期物业服务合同到期前九十日或者前期物业服务合同依法解除的。
列举情形择一核对
-/
def check_82d30cd49249_25 : Rule := ⟨"符合", "下列情形之一的，应当召开首次业主大会会议",
    "交付的专有部分面积达到建筑物总面积百分之五十以上或者交付的房屋套数达到总套数百分之五十以上", "首套房屋交付已满两年且交付的房屋套数达到总套数百分之二十以上", ["前期物业服务合同到期前九十日或者前期物业服务合同依法解除的"], none⟩
theorem rule_82d30cd49249_25 (e : Evidence) :
    review check_82d30cd49249_25 e = .triggered ↔ hit check_82d30cd49249_25 e :=
  hit_iff check_82d30cd49249_25 e
example : tests check_82d30cd49249_25 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第四十四条（节选）　有下列行为之一的，由上级行政机关或者监察部门责令改正，通报批评；对负责人和其他直接责任人员依法给予行政处分：（一）未按照本条例规定制定环城生态区总体规划、土地利用专项规划和控制性详细规划，或者违反本条例规定编制、审批、修改环城生态区总体规划、土地利用专项规划和控制性详细规划的；（二）违反本条例规定核发用地手续的；（三）违反本条例规定核准规划许可手续的；（四）违反本条例规定制定、实施生态建设实施计划的；（五）不履行环城生态区保护监督管理职责的。
列举行为择一核对
-/
def check_ab30fc61aa5b_44 : Rule := ⟨"有", "下列行为之一的，由上级行政机关或者监察部门责令改正，通报批评；对负责人和其他直接责任人员依法给予行政处分",
    "未按照本条例规定制定环城生态区总体规划、土地利用专项规划和控制性详细规划，或者违反本条例规定编制、审批、修改环城生态区总体规划、土地利用专项规划和控制性详细规划的", "违反本条例规定核发用地手续的", ["违反本条例规定核准规划许可手续的", "违反本条例规定制定、实施生态建设实施计划的", "不履行环城生态区保护监督管理职责的"], none⟩
theorem rule_ab30fc61aa5b_44 (e : Evidence) :
    review check_ab30fc61aa5b_44 e = .triggered ↔ hit check_ab30fc61aa5b_44 e :=
  hit_iff check_ab30fc61aa5b_44 e
example : tests check_ab30fc61aa5b_44 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《成都市龙泉山城市森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142d585c86
原文节选
第三十三条（节选）　违反本条例规定，有下列行为之一的，由上级行政机关或者监察机关责令改正，通报批评；对负责人和其他直接责任人员依法给予处分：（一）未按照本条例规定批准、编制、修改城市森林公园国土空间规划、专项规划、控制性详细规划的；（二）违反本条例规定核发用地手续的；（三）违反本条例规定核准规划许可手续的；（四）不履行城市森林公园保护职责的。
列举行为择一核对
-/
def check_e581c3678186_33 : Rule := ⟨"违反本条例规定，有", "下列行为之一的，由上级行政机关或者监察机关责令改正，通报批评；对负责人和其他直接责任人员依法给予处分",
    "未按照本条例规定批准、编制、修改城市森林公园国土空间规划、专项规划、控制性详细规划的", "违反本条例规定核发用地手续的", ["违反本条例规定核准规划许可手续的", "不履行城市森林公园保护职责的"], none⟩
theorem rule_e581c3678186_33 (e : Evidence) :
    review check_e581c3678186_33 e = .triggered ↔ hit check_e581c3678186_33 e :=
  hit_iff check_e581c3678186_33 e
example : tests check_e581c3678186_33 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement
