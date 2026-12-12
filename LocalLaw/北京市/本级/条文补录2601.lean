import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文节选
第三十九条（节选）　本市设立的研发机构、高等院校未依照本条例规定提交科技成果转化情况年度报告的，由其主管部门责令改正；
责令事项核对
-/
def check_832c2986d018_39 : Rule := ⟨"本市设立的研发机构、高等院校未依照本条例规定提交科技成果转化情况年度报告的", "其主管部门", "", .unmarked, "改正"⟩
theorem rule_832c2986d018_39 (e : Evidence) :
    review check_832c2986d018_39 e = .matched ↔ matched check_832c2986d018_39 e :=
  matched_iff check_832c2986d018_39 e
example : tests check_832c2986d018_39 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《北京市养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1
原文节选
第三十条（节选）　对违反本规定第十七条第六项，携犬人对犬在户外排泄粪便不立即清除，破坏市容环境卫生的，由城市管理综合执法组织责令改正，
责令事项核对
-/
def check_c6ae6edc5ea8_30 : Rule := ⟨"对违反本规定第十七条第六项，携犬人对犬在户外排泄粪便不立即清除，破坏市容环境卫生的", "城市管理综合执法组织", "", .unmarked, "改正"⟩
theorem rule_c6ae6edc5ea8_30 (e : Evidence) :
    review check_c6ae6edc5ea8_30 e = .matched ↔ matched check_c6ae6edc5ea8_30 e :=
  matched_iff check_c6ae6edc5ea8_30 e
example : tests check_c6ae6edc5ea8_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《北京市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
原文节选
第二十五条（节选）　违反本条例的规定，出租汽车经营者未经批准擅自增加或者减少出租汽车营运车辆的，由交通行政主管部门责令限期改正，
限期指令核对
-/
def check_c78ade3f8e20_25 : Rule := ⟨"违反本条例的规定，出租汽车经营者未经批准擅自增加或者减少出租汽车营运车辆的", "交通行政主管部门", "", .deadline, "改正"⟩
theorem rule_c78ade3f8e20_25 (e : Evidence) :
    review check_c78ade3f8e20_25 e = .matched ↔ matched check_c78ade3f8e20_25 e :=
  matched_iff check_c78ade3f8e20_25 e
example : tests check_c78ade3f8e20_25 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《北京市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
原文节选
第二十六条（节选）　出租汽车经营者和驾驶员、乘务员、调度员不符合本条例规定的资质条件的，由交通行政主管部门责令限期改正。
限期指令核对
-/
def check_c78ade3f8e20_26 : Rule := ⟨"出租汽车经营者和驾驶员、乘务员、调度员不符合本条例规定的资质条件的", "交通行政主管部门", "", .deadline, "改正"⟩
theorem rule_c78ade3f8e20_26 (e : Evidence) :
    review check_c78ade3f8e20_26 e = .matched ↔ matched check_c78ade3f8e20_26 e :=
  matched_iff check_c78ade3f8e20_26 e
example : tests check_c78ade3f8e20_26 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《北京市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee4e64d706bf
原文节选
第十八条（节选）　违反本条例第十一条第一款、第二款规定，不按技术规范养护管理或者不按要求治理、复壮的，由城市管理综合执法部门责令改正；
责令事项核对
-/
def check_f821c3e47422_18 : Rule := ⟨"违反本条例第十一条第一款、第二款规定，不按技术规范养护管理或者不按要求治理、复壮的", "城市管理综合执法部门", "", .unmarked, "改正"⟩
theorem rule_f821c3e47422_18 (e : Evidence) :
    review check_f821c3e47422_18 e = .matched ↔ matched check_f821c3e47422_18 e :=
  matched_iff check_f821c3e47422_18 e
example : tests check_f821c3e47422_18 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第一百一十八条（节选）　违反本条例第八十条规定，未将防治扬尘污染的费用列入工程造价即开工建设的，由住房城乡建设行政主管部门责令停止施工。
责令事项核对
-/
def check_070b03337fb1_118 : Rule := ⟨"违反本条例第八十条规定，未将防治扬尘污染的费用列入工程造价即开工建设的", "住房城乡建设行政主管部门", "", .unmarked, "停止施工"⟩
theorem rule_070b03337fb1_118 (e : Evidence) :
    review check_070b03337fb1_118 e = .matched ↔ matched check_070b03337fb1_118 e :=
  matched_iff check_070b03337fb1_118 e
example : tests check_070b03337fb1_118 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第四十五条（节选）　宗教团体、宗教院校、宗教活动场所违反本条例第十八条第一款、第三十条、第三十一条第三款规定，未办理备案的，由宗教事务部门责令改正；
责令事项核对
-/
def check_30bb351ee42a_45 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所违反本条例第十八条第一款、第三十条、第三十一条第三款规定，未办理备案的", "宗教事务部门", "", .unmarked, "改正"⟩
theorem rule_30bb351ee42a_45 (e : Evidence) :
    review check_30bb351ee42a_45 e = .matched ↔ matched check_30bb351ee42a_45 e :=
  matched_iff check_30bb351ee42a_45 e
example : tests check_30bb351ee42a_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第五十八条（节选）　市人民政府有关部门和区、县人民政府违反本办法第六章规定，未履行义务教育经费保障职责的，由市人民政府责令限期改正；
限期指令核对
-/
def check_92bcc0147d61_58 : Rule := ⟨"市人民政府有关部门和区、县人民政府违反本办法第六章规定，未履行义务教育经费保障职责的", "市人民政府", "", .deadline, "改正"⟩
theorem rule_92bcc0147d61_58 (e : Evidence) :
    review check_92bcc0147d61_58 e = .matched ↔ matched check_92bcc0147d61_58 e :=
  matched_iff check_92bcc0147d61_58 e
example : tests check_92bcc0147d61_58 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
原文节选
第三十八条（节选）　民办学校违反本办法第十八条、第十九条、第二十条的规定，未建立、健全管理机构和管理制度，导致管理混乱、教育教学质量低下，造成恶劣影响的，由审批机关责令限期改正，
限期指令核对
-/
def check_637859406bb9_38 : Rule := ⟨"民办学校违反本办法第十八条、第十九条、第二十条的规定，未建立、健全管理机构和管理制度，导致管理混乱、教育教学质量低下，造成恶劣影响的", "审批机关", "", .deadline, "改正"⟩
theorem rule_637859406bb9_38 (e : Evidence) :
    review check_637859406bb9_38 e = .matched ↔ matched check_637859406bb9_38 e :=
  matched_iff check_637859406bb9_38 e
example : tests check_637859406bb9_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《北京市实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0
原文节选
第四十条（节选）　违反本办法第二十八条规定，应当安装防雷装置而拒不安装的，以及安装不符合使用要求的防雷装置的，由气象主管机构责令限期改正，
限期指令核对
-/
def check_de0bb4aa3ade_40 : Rule := ⟨"违反本办法第二十八条规定，应当安装防雷装置而拒不安装的，以及安装不符合使用要求的防雷装置的", "气象主管机构", "", .deadline, "改正"⟩
theorem rule_de0bb4aa3ade_40 (e : Evidence) :
    review check_de0bb4aa3ade_40 e = .matched ↔ matched check_de0bb4aa3ade_40 e :=
  matched_iff check_de0bb4aa3ade_40 e
example : tests check_de0bb4aa3ade_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《北京市实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855e0e6153e
原文节选
第十七条（节选）　违反本办法第五条规定，经营者不悬挂营业执照或者不标明其真实名称和标记的，展销会举办者、场地和柜台提供者不督促参展者和场地、柜台的使用者悬挂营业执照并标明其真实名称和标记的，由工商行政管理部门责令改正，
责令事项核对
-/
def check_6a7f1ac0321c_17 : Rule := ⟨"违反本办法第五条规定，经营者不悬挂营业执照或者不标明其真实名称和标记的，展销会举办者、场地和柜台提供者不督促参展者和场地、柜台的使用者悬挂营业执照并标明其真实名称和标记的", "工商行政管理部门", "", .unmarked, "改正"⟩
theorem rule_6a7f1ac0321c_17 (e : Evidence) :
    review check_6a7f1ac0321c_17 e = .matched ↔ matched check_6a7f1ac0321c_17 e :=
  matched_iff check_6a7f1ac0321c_17 e
example : tests check_6a7f1ac0321c_17 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《北京市实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855e0e6153e
原文节选
第十九条（节选）　经营者违反本办法第十三条第一款规定的，经营者、展销会举办者、场地和柜台的提供者违反本办法第十三条第二款规定的，由工商行政管理部门责令改正。
责令事项核对
-/
def check_6a7f1ac0321c_19 : Rule := ⟨"经营者违反本办法第十三条第一款规定的，经营者、展销会举办者、场地和柜台的提供者违反本办法第十三条第二款规定的", "工商行政管理部门", "", .unmarked, "改正"⟩
theorem rule_6a7f1ac0321c_19 (e : Evidence) :
    review check_6a7f1ac0321c_19 e = .matched ↔ matched check_6a7f1ac0321c_19 e :=
  matched_iff check_6a7f1ac0321c_19 e
example : tests check_6a7f1ac0321c_19 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《北京市实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c830dde53377c
原文节选
第十一条（节选）　矿山建设工程安全设施的设计未经批准擅自施工的，由管理矿山企业的主管部门责令停止施工；
责令事项核对
-/
def check_290ebfbcc630_11 : Rule := ⟨"矿山建设工程安全设施的设计未经批准擅自施工的", "管理矿山企业的主管部门", "", .unmarked, "停止施工"⟩
theorem rule_290ebfbcc630_11 (e : Evidence) :
    review check_290ebfbcc630_11 e = .matched ↔ matched check_290ebfbcc630_11 e :=
  matched_iff check_290ebfbcc630_11 e
example : tests check_290ebfbcc630_11 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《北京市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c064657f94
原文节选
第三十五条（节选）　有关单位或者个人违反本条例第三十一条第二款规定的，由审计机关责令改正，
责令事项核对
-/
def check_acffbde165ae_35 : Rule := ⟨"有关单位或者个人违反本条例第三十一条第二款规定的", "审计机关", "", .unmarked, "改正"⟩
theorem rule_acffbde165ae_35 (e : Evidence) :
    review check_acffbde165ae_35 e = .matched ↔ matched check_acffbde165ae_35 e :=
  matched_iff check_acffbde165ae_35 e
example : tests check_acffbde165ae_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第五十五条（节选）　违反本条例第十九条第一款规定，建设单位对查验不合格的建筑工程出具竣工验收合格报告的，由住房城乡建设部门责令改正，
责令事项核对
-/
def check_869b4067cc8c_55 : Rule := ⟨"违反本条例第十九条第一款规定，建设单位对查验不合格的建筑工程出具竣工验收合格报告的", "住房城乡建设部门", "", .unmarked, "改正"⟩
theorem rule_869b4067cc8c_55 (e : Evidence) :
    review check_869b4067cc8c_55 e = .matched ↔ matched check_869b4067cc8c_55 e :=
  matched_iff check_869b4067cc8c_55 e
example : tests check_869b4067cc8c_55 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第九十三条（节选）　勘察、设计单位在单位工程质量竣工验收中将质量不合格单位工程按照质量合格单位工程验收的，由规划行政主管部门责令改正，
责令事项核对
-/
def check_635dcb8af2d1_93 : Rule := ⟨"勘察、设计单位在单位工程质量竣工验收中将质量不合格单位工程按照质量合格单位工程验收的", "规划行政主管部门", "", .unmarked, "改正"⟩
theorem rule_635dcb8af2d1_93 (e : Evidence) :
    review check_635dcb8af2d1_93 e = .matched ↔ matched check_635dcb8af2d1_93 e :=
  matched_iff check_635dcb8af2d1_93 e
example : tests check_635dcb8af2d1_93 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第九十四条（节选）　勘察、设计单位在工程竣工验收中将竣工验收不合格工程按照合格工程验收的，由规划行政主管部门责令改正，
责令事项核对
-/
def check_635dcb8af2d1_94 : Rule := ⟨"勘察、设计单位在工程竣工验收中将竣工验收不合格工程按照合格工程验收的", "规划行政主管部门", "", .unmarked, "改正"⟩
theorem rule_635dcb8af2d1_94 (e : Evidence) :
    review check_635dcb8af2d1_94 e = .matched ↔ matched check_635dcb8af2d1_94 e :=
  matched_iff check_635dcb8af2d1_94 e
example : tests check_635dcb8af2d1_94 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《北京市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192794e44700f05
原文节选
第二十四条（节选）　履行公共服务职能的企业事业单位、社会组织及其工作人员，违反本规定，推诿、拒绝接受使用社会保障卡的，由有关部门责令改正；
责令事项核对
-/
def check_45d8995b8dcc_24 : Rule := ⟨"履行公共服务职能的企业事业单位、社会组织及其工作人员，违反本规定，推诿、拒绝接受使用社会保障卡的", "有关部门", "", .unmarked, "改正"⟩
theorem rule_45d8995b8dcc_24 (e : Evidence) :
    review check_45d8995b8dcc_24 e = .matched ↔ matched check_45d8995b8dcc_24 e :=
  matched_iff check_45d8995b8dcc_24 e
example : tests check_45d8995b8dcc_24 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文节选
第二十一条（节选）　违反第一款规定，未如实报送停车设施设置情况的，由城市管理综合执法部门责令限期改正；
限期指令核对
-/
def check_68a446d89fc1_21 : Rule := ⟨"违反第一款规定，未如实报送停车设施设置情况的", "城市管理综合执法部门", "", .deadline, "改正"⟩
theorem rule_68a446d89fc1_21 (e : Evidence) :
    review check_68a446d89fc1_21 e = .matched ↔ matched check_68a446d89fc1_21 e :=
  matched_iff check_68a446d89fc1_21 e
example : tests check_68a446d89fc1_21 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文节选
第二十九条（节选）　违反规定程序调整居住小区停车收费价格的，由住房城乡建设部门责令限期改正，
限期指令核对
-/
def check_68a446d89fc1_29 : Rule := ⟨"违反规定程序调整居住小区停车收费价格的", "住房城乡建设部门", "", .deadline, "改正"⟩
theorem rule_68a446d89fc1_29 (e : Evidence) :
    review check_68a446d89fc1_29 e = .matched ↔ matched check_68a446d89fc1_29 e :=
  matched_iff check_68a446d89fc1_29 e
example : tests check_68a446d89fc1_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文节选
第三十五条（节选）　违反本条例第十一条第一款规定，在本市注册登记的重型柴油车、重型燃气车和在用的非道路移动机械未按照规定安装远程排放管理车载终端的，由生态环境部门责令改正，
责令事项核对
-/
def check_bb673a918136_35 : Rule := ⟨"违反本条例第十一条第一款规定，在本市注册登记的重型柴油车、重型燃气车和在用的非道路移动机械未按照规定安装远程排放管理车载终端的", "生态环境部门", "", .unmarked, "改正"⟩
theorem rule_bb673a918136_35 (e : Evidence) :
    review check_bb673a918136_35 e = .matched ↔ matched check_bb673a918136_35 e :=
  matched_iff check_bb673a918136_35 e
example : tests check_bb673a918136_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文节选
第四十五条（节选）　违反本条例第二十五条第一款规定，在本市使用的非道路移动机械未经信息编码登记或者未如实登记信息的，由生态环境部门责令改正，
责令事项核对
-/
def check_bb673a918136_45 : Rule := ⟨"违反本条例第二十五条第一款规定，在本市使用的非道路移动机械未经信息编码登记或者未如实登记信息的", "生态环境部门", "", .unmarked, "改正"⟩
theorem rule_bb673a918136_45 (e : Evidence) :
    review check_bb673a918136_45 e = .matched ↔ matched check_bb673a918136_45 e :=
  matched_iff check_bb673a918136_45 e
example : tests check_bb673a918136_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第四十条（节选）　列入名录的湿地的管理机构或者责任单位违反本条例第二十四条规定不履行职责的，由湿地保护管理部门责令改正；
责令事项核对
-/
def check_89753a224609_40 : Rule := ⟨"列入名录的湿地的管理机构或者责任单位违反本条例第二十四条规定不履行职责的", "湿地保护管理部门", "", .unmarked, "改正"⟩
theorem rule_89753a224609_40 (e : Evidence) :
    review check_89753a224609_40 e = .matched ↔ matched check_89753a224609_40 e :=
  matched_iff check_89753a224609_40 e
example : tests check_89753a224609_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《北京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
原文节选
第三十九条（节选）　违反本条例第二十四条规定，出租、出借科普场所、设施的，改变科普场所、设施性质，妨碍开展科普活动的，由上级主管部门责令改正；
责令事项核对
-/
def check_d02355c26278_39 : Rule := ⟨"违反本条例第二十四条规定，出租、出借科普场所、设施的，改变科普场所、设施性质，妨碍开展科普活动的", "上级主管部门", "", .unmarked, "改正"⟩
theorem rule_d02355c26278_39 (e : Evidence) :
    review check_d02355c26278_39 e = .matched ↔ matched check_d02355c26278_39 e :=
  matched_iff check_d02355c26278_39 e
example : tests check_d02355c26278_39 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第五十九条（节选）　违反本条例第五十三条规定，开发利用非物质文化遗产，有歪曲、贬损等行为的，由文化和旅游主管部门责令停止违法行为，
责令事项核对
-/
def check_b5d83e6244aa_59 : Rule := ⟨"违反本条例第五十三条规定，开发利用非物质文化遗产，有歪曲、贬损等行为的", "文化和旅游主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_b5d83e6244aa_59 (e : Evidence) :
    review check_b5d83e6244aa_59 e = .matched ↔ matched check_b5d83e6244aa_59 e :=
  matched_iff check_b5d83e6244aa_59 e
example : tests check_b5d83e6244aa_59 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
