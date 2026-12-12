import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第三十四条（节选）　对法规案有关问题存在较大意见分歧或者有重要问题需要进一步研究的，可以经三次常务委员会会议审议后交付表决。
条件许可行为
-/
def check_9a18f0e06cd7_34 : Rule := ⟨.may, some "对法规案有关问题存在较大意见分歧或者有重要问题需要进一步研究的", none, "经三次常务委员会会议审议后交付表决"⟩
theorem rule_9a18f0e06cd7_34 (x : Request) :
    basis check_9a18f0e06cd7_34 x = .allowed ↔ established check_9a18f0e06cd7_34 x :=
  basis_iff check_9a18f0e06cd7_34 x
example : tests check_9a18f0e06cd7_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第五十三条（节选）　市人民政府、市人民代表大会专门委员会可以向市人民代表大会常务委员会提出法规解释要求或者提出相关法规案。
主体许可行为
-/
def check_9a18f0e06cd7_53 : Rule := ⟨.may, none, some "市人民政府、市人民代表大会专门委员会", "向市人民代表大会常务委员会提出法规解释要求或者提出相关法规案"⟩
theorem rule_9a18f0e06cd7_53 (x : Request) :
    basis check_9a18f0e06cd7_53 x = .allowed ↔ established check_9a18f0e06cd7_53 x :=
  basis_iff check_9a18f0e06cd7_53 x
example : tests check_9a18f0e06cd7_53 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第六十三条（节选）　法制委员会审查认为备案规章同宪法、法律、行政法规和本省、本市地方性法规相抵触或者存在合法性问题的，可以向制定机关提出书面审查意见。
条件许可行为
-/
def check_9a18f0e06cd7_63 : Rule := ⟨.may, some "法制委员会审查认为备案规章同宪法、法律、行政法规和本省、本市地方性法规相抵触或者存在合法性问题的", none, "向制定机关提出书面审查意见"⟩
theorem rule_9a18f0e06cd7_63 (x : Request) :
    basis check_9a18f0e06cd7_63 x = .allowed ↔ established check_9a18f0e06cd7_63 x :=
  basis_iff check_9a18f0e06cd7_63 x
example : tests check_9a18f0e06cd7_63 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第六十七条（节选）　专门委员会、常务委员会工作机构可以组织对有关法规或者法规中有关规定进行立法后评估。
主体许可行为
-/
def check_9a18f0e06cd7_67 : Rule := ⟨.may, none, some "专门委员会、常务委员会工作机构", "组织对有关法规或者法规中有关规定进行立法后评估"⟩
theorem rule_9a18f0e06cd7_67 (x : Request) :
    basis check_9a18f0e06cd7_67 x = .allowed ↔ established check_9a18f0e06cd7_67 x :=
  basis_iff check_9a18f0e06cd7_67 x
example : tests check_9a18f0e06cd7_67 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804ceac4671
原文节选
第十三条（节选）　听证机构认为必要的，可以要求陈述人提供书面材料。
条件许可行为
-/
def check_71a1000ee845_13 : Rule := ⟨.may, some "听证机构认为必要的", none, "要求陈述人提供书面材料"⟩
theorem rule_71a1000ee845_13 (x : Request) :
    basis check_71a1000ee845_13 x = .allowed ↔ established check_71a1000ee845_13 x :=
  basis_iff check_71a1000ee845_13 x
example : tests check_71a1000ee845_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804ceac4671
原文节选
第十四条（节选）　公民、法人或者其他组织要求旁听听证会的，可以向听证机构提出申请。
条件许可行为
-/
def check_71a1000ee845_14 : Rule := ⟨.may, some "公民、法人或者其他组织要求旁听听证会的", none, "向听证机构提出申请"⟩
theorem rule_71a1000ee845_14 (x : Request) :
    basis check_71a1000ee845_14 x = .allowed ↔ established check_71a1000ee845_14 x :=
  basis_iff check_71a1000ee845_14 x
example : tests check_71a1000ee845_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第五十七条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_89354d4785b3_57 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_89354d4785b3_57 (x : Request) :
    basis check_89354d4785b3_57 x = .allowed ↔ established check_89354d4785b3_57 x :=
  basis_iff check_89354d4785b3_57 x
example : tests check_89354d4785b3_57 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文节选
第三十三条（节选）　业主对公示的情况有异议的，可以要求复核。
条件许可行为
-/
def check_a7b399073dfb_33 : Rule := ⟨.may, some "业主对公示的情况有异议的", none, "要求复核"⟩
theorem rule_a7b399073dfb_33 (x : Request) :
    basis check_a7b399073dfb_33 x = .allowed ↔ established check_a7b399073dfb_33 x :=
  basis_iff check_a7b399073dfb_33 x
example : tests check_a7b399073dfb_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市保障台湾同胞投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c3b34663
原文节选
第七条（节选）　台湾同胞投资者在福州市申请专利或办理其他专利事务的，可以委托有关专利代理机构办理。
条件许可行为
-/
def check_5c8eb3e0c3f6_7 : Rule := ⟨.may, some "台湾同胞投资者在福州市申请专利或办理其他专利事务的", none, "委托有关专利代理机构办理"⟩
theorem rule_5c8eb3e0c3f6_7 (x : Request) :
    basis check_5c8eb3e0c3f6_7 x = .allowed ↔ established check_5c8eb3e0c3f6_7 x :=
  basis_iff check_5c8eb3e0c3f6_7 x
example : tests check_5c8eb3e0c3f6_7 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市保障台湾同胞投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c3b34663
原文节选
第八条（节选）　因商务活动需出境前往他国的，可以申请办理《中华人民共和国公民护照》。
条件许可行为
-/
def check_5c8eb3e0c3f6_8 : Rule := ⟨.may, some "因商务活动需出境前往他国的", none, "申请办理《中华人民共和国公民护照》"⟩
theorem rule_5c8eb3e0c3f6_8 (x : Request) :
    basis check_5c8eb3e0c3f6_8 x = .allowed ↔ established check_5c8eb3e0c3f6_8 x :=
  basis_iff check_5c8eb3e0c3f6_8 x
example : tests check_5c8eb3e0c3f6_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第十二条（节选）　市、县（市、区）人民政府可以对在全域治水工作中作出贡献的单位和个人予以褒奖。
主体许可行为
-/
def check_7b43cc60864e_12 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", "对在全域治水工作中作出贡献的单位和个人予以褒奖"⟩
theorem rule_7b43cc60864e_12 (x : Request) :
    basis check_7b43cc60864e_12 x = .allowed ↔ established check_7b43cc60864e_12 x :=
  basis_iff check_7b43cc60864e_12 x
example : tests check_7b43cc60864e_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第十三条（节选）　任何单位和个人有权对涉及全域治水的违法行为进行投诉、举报；
主体权利行使
-/
def check_7b43cc60864e_13 : Rule := ⟨.right, none, some "任何单位和个人", "对涉及全域治水的违法行为进行投诉、举报"⟩
theorem rule_7b43cc60864e_13 (x : Request) :
    basis check_7b43cc60864e_13 x = .entitled ↔ established check_7b43cc60864e_13 x :=
  basis_iff check_7b43cc60864e_13 x
example : tests check_7b43cc60864e_13 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市农业技术推广若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007e7041d4
原文节选
第十六条（节选）　农业技术推广机构、农业科研单位、有关院校以及科技人员以技术转让、技术服务和技术承包等形式推广应用农业技术的，可以实行有偿服务。
条件许可行为
-/
def check_10ebe3a58610_16 : Rule := ⟨.may, some "农业技术推广机构、农业科研单位、有关院校以及科技人员以技术转让、技术服务和技术承包等形式推广应用农业技术的", none, "实行有偿服务"⟩
theorem rule_10ebe3a58610_16 (x : Request) :
    basis check_10ebe3a58610_16 x = .allowed ↔ established check_10ebe3a58610_16 x :=
  basis_iff check_10ebe3a58610_16 x
example : tests check_10ebe3a58610_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文节选
第二十条（节选）　申请人对答复有异议的，可以书面向城市供水行政主管部门提出。
条件许可行为
-/
def check_d57f67a8d2c5_20 : Rule := ⟨.may, some "申请人对答复有异议的", none, "书面向城市供水行政主管部门提出"⟩
theorem rule_d57f67a8d2c5_20 (x : Request) :
    basis check_d57f67a8d2c5_20 x = .allowed ↔ established check_d57f67a8d2c5_20 x :=
  basis_iff check_d57f67a8d2c5_20 x
example : tests check_d57f67a8d2c5_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文节选
第二十六条（节选）　用户对水表计量精度有异议的，可以向具有法定资质的机构申请检定。
条件许可行为
-/
def check_d57f67a8d2c5_26 : Rule := ⟨.may, some "用户对水表计量精度有异议的", none, "向具有法定资质的机构申请检定"⟩
theorem rule_d57f67a8d2c5_26 (x : Request) :
    basis check_d57f67a8d2c5_26 x = .allowed ↔ established check_d57f67a8d2c5_26 x :=
  basis_iff check_d57f67a8d2c5_26 x
example : tests check_d57f67a8d2c5_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市城市公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a
原文节选
第三十条（节选）　当事人对行政处罚不服的，可以依法申请复议或者直接向人民法院起诉。
条件许可行为
-/
def check_db2744900f6b_30 : Rule := ⟨.may, some "当事人对行政处罚不服的", none, "依法申请复议或者直接向人民法院起诉"⟩
theorem rule_db2744900f6b_30 (x : Request) :
    basis check_db2744900f6b_30 x = .allowed ↔ established check_db2744900f6b_30 x :=
  basis_iff check_db2744900f6b_30 x
example : tests check_db2744900f6b_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04782e9b90689
原文节选
第八条（节选）　任何单位和个人有权对破坏城市内河的行为进行劝阻和举报。
主体权利行使
-/
def check_4b6be2c98b9b_8 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏城市内河的行为进行劝阻和举报"⟩
theorem rule_4b6be2c98b9b_8 (x : Request) :
    basis check_4b6be2c98b9b_8 x = .entitled ↔ established check_4b6be2c98b9b_8 x :=
  basis_iff check_4b6be2c98b9b_8 x
example : tests check_4b6be2c98b9b_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市城市排水设施建设与管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b
原文节选
第三十一条（节选）　当事人对行政处理决定不服的，可以依法申请复议或者直接向人民法院起诉。
条件许可行为
-/
def check_148c18c0bd02_31 : Rule := ⟨.may, some "当事人对行政处理决定不服的", none, "依法申请复议或者直接向人民法院起诉"⟩
theorem rule_148c18c0bd02_31 (x : Request) :
    basis check_148c18c0bd02_31 x = .allowed ↔ established check_148c18c0bd02_31 x :=
  basis_iff check_148c18c0bd02_31 x
example : tests check_148c18c0bd02_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文节选
第九条（节选）　任何单位和个人有权投诉、举报大气污染违法行为；
主体权利行使
-/
def check_d6b2df6b6a33_9 : Rule := ⟨.right, none, some "任何单位和个人", "投诉、举报大气污染违法行为"⟩
theorem rule_d6b2df6b6a33_9 (x : Request) :
    basis check_d6b2df6b6a33_9 x = .entitled ↔ established check_d6b2df6b6a33_9 x :=
  basis_iff check_d6b2df6b6a33_9 x
example : tests check_d6b2df6b6a33_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文节选
第三十八条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或者提起诉讼。
条件许可行为
-/
def check_37220ab34002_38 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议或者提起诉讼"⟩
theorem rule_37220ab34002_38 (x : Request) :
    basis check_37220ab34002_38 x = .allowed ↔ established check_37220ab34002_38 x :=
  basis_iff check_37220ab34002_38 x
example : tests check_37220ab34002_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市广播电视设施建设与管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286370282279
原文节选
第二十二条（节选）　逾期二个月仍未补缴的，可以停止向其传送信号；
条件许可行为
-/
def check_30e244866e2f_22 : Rule := ⟨.may, some "逾期二个月仍未补缴的", none, "停止向其传送信号"⟩
theorem rule_30e244866e2f_22 (x : Request) :
    basis check_30e244866e2f_22 x = .allowed ↔ established check_30e244866e2f_22 x :=
  basis_iff check_30e244866e2f_22 x
example : tests check_30e244866e2f_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文节选
第十八条（节选）　新建、改建、扩建的建（构）筑物需要设置大型户外广告的，可以在办理建设工程规划许可的过程中一并审查户外广告设置要求。
条件许可行为
-/
def check_b3f0046e0a4e_18 : Rule := ⟨.may, some "新建、改建、扩建的建（构）筑物需要设置大型户外广告的", none, "在办理建设工程规划许可的过程中一并审查户外广告设置要求"⟩
theorem rule_b3f0046e0a4e_18 (x : Request) :
    basis check_b3f0046e0a4e_18 x = .allowed ↔ established check_b3f0046e0a4e_18 x :=
  basis_iff check_b3f0046e0a4e_18 x
example : tests check_b3f0046e0a4e_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7e0e83054ab
原文节选
第九条（节选）　市、县（市、区）人民政府可以对在摩崖石刻保护利用工作中作出突出贡献的单位或者个人给予奖励。
主体许可行为
-/
def check_f727615c6232_9 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", "对在摩崖石刻保护利用工作中作出突出贡献的单位或者个人给予奖励"⟩
theorem rule_f727615c6232_9 (x : Request) :
    basis check_f727615c6232_9 x = .allowed ↔ established check_f727615c6232_9 x :=
  basis_iff check_f727615c6232_9 x
example : tests check_f727615c6232_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc89db3d86
原文节选
第二十四条（节选）　福州市人民政府可以根据本办法制定实施细则。
主体许可行为
-/
def check_76ae26ece708_24 : Rule := ⟨.may, none, some "福州市人民政府", "根据本办法制定实施细则"⟩
theorem rule_76ae26ece708_24 (x : Request) :
    basis check_76ae26ece708_24 x = .allowed ↔ established check_76ae26ece708_24 x :=
  basis_iff check_76ae26ece708_24 x
example : tests check_76ae26ece708_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市河道防洪岸线管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b7791265
原文节选
第二十四条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或向人民法院提起诉讼。
条件许可行为
-/
def check_934be0f954a0_24 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议或向人民法院提起诉讼"⟩
theorem rule_934be0f954a0_24 (x : Request) :
    basis check_934be0f954a0_24 x = .allowed ↔ established check_934be0f954a0_24 x :=
  basis_iff check_934be0f954a0_24 x
example : tests check_934be0f954a0_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市烟花爆竹销售和燃放管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dfb3c7aec030c
原文节选
第十三条（节选）　限制燃放期间，市生态环境管理部门可以根据城市空气质量情况启动应急响应。
条件许可行为
-/
def check_4e10b88741b1_13 : Rule := ⟨.may, some "限制燃放期间", some "市生态环境管理部门", "根据城市空气质量情况启动应急响应"⟩
theorem rule_4e10b88741b1_13 (x : Request) :
    basis check_4e10b88741b1_13 x = .allowed ↔ established check_4e10b88741b1_13 x :=
  basis_iff check_4e10b88741b1_13 x
example : tests check_4e10b88741b1_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第四十条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或提起行政诉讼。
条件许可行为
-/
def check_101afdfa5aa6_40 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议或提起行政诉讼"⟩
theorem rule_101afdfa5aa6_40 (x : Request) :
    basis check_101afdfa5aa6_40 x = .allowed ↔ established check_101afdfa5aa6_40 x :=
  basis_iff check_101afdfa5aa6_40 x
example : tests check_101afdfa5aa6_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第十五条（节选）　拒不改正的，可以向所在地的乡（镇）人民政府或者街道办事处报告。
条件许可行为
-/
def check_f7489d76a3d3_15 : Rule := ⟨.may, some "拒不改正的", none, "向所在地的乡（镇）人民政府或者街道办事处报告"⟩
theorem rule_f7489d76a3d3_15 (x : Request) :
    basis check_f7489d76a3d3_15 x = .allowed ↔ established check_f7489d76a3d3_15 x :=
  basis_iff check_f7489d76a3d3_15 x
example : tests check_f7489d76a3d3_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802378e43ce
原文节选
第三条（节选）　私营企业职工有权依法参加和组织工会；
主体权利行使
-/
def check_5fb2c26f7de6_3 : Rule := ⟨.right, none, some "私营企业职工", "依法参加和组织工会"⟩
theorem rule_5fb2c26f7de6_3 (x : Request) :
    basis check_5fb2c26f7de6_3 x = .entitled ↔ established check_5fb2c26f7de6_3 x :=
  basis_iff check_5fb2c26f7de6_3 x
example : tests check_5fb2c26f7de6_3 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802378e43ce
原文节选
第五条（节选）　私营企业职工在企业建立工会之前，可以直接申请加入联合基层工会、区域性或行业性的工会联合会。
条件许可行为
-/
def check_5fb2c26f7de6_5 : Rule := ⟨.may, some "私营企业职工在企业建立工会之前", none, "直接申请加入联合基层工会、区域性或行业性的工会联合会"⟩
theorem rule_5fb2c26f7de6_5 (x : Request) :
    basis check_5fb2c26f7de6_5 x = .allowed ↔ established check_5fb2c26f7de6_5 x :=
  basis_iff check_5fb2c26f7de6_5 x
example : tests check_5fb2c26f7de6_5 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802378e43ce
原文节选
第十三条（节选）　工会认为不适当的，有权提出意见；
条件权利行使
-/
def check_5fb2c26f7de6_13 : Rule := ⟨.right, some "工会认为不适当的", none, "提出意见"⟩
theorem rule_5fb2c26f7de6_13 (x : Request) :
    basis check_5fb2c26f7de6_13 x = .entitled ↔ established check_5fb2c26f7de6_13 x :=
  basis_iff check_5fb2c26f7de6_13 x
example : tests check_5fb2c26f7de6_13 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863fd8b22f6
原文节选
第十三条（节选）　私营企业符合规定条件的，可以申请发行企业债券和发行股票并上市。
条件许可行为
-/
def check_25865606be1a_13 : Rule := ⟨.may, some "私营企业符合规定条件的", none, "申请发行企业债券和发行股票并上市"⟩
theorem rule_25865606be1a_13 (x : Request) :
    basis check_25865606be1a_13 x = .allowed ↔ established check_25865606be1a_13 x :=
  basis_iff check_25865606be1a_13 x
example : tests check_25865606be1a_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863fd8b22f6
原文节选
第十六条（节选）　私营企业可以依法与外国、香港特别行政区、澳门特别行政区、台湾地区的公司、企业及其他经济组织或个人开办合资经营企业、合作经营企业；
主体许可行为
-/
def check_25865606be1a_16 : Rule := ⟨.may, none, some "私营企业", "依法与外国、香港特别行政区、澳门特别行政区、台湾地区的公司、企业及其他经济组织或个人开办合资经营企业、合作经营企业"⟩
theorem rule_25865606be1a_16 (x : Request) :
    basis check_25865606be1a_16 x = .allowed ↔ established check_25865606be1a_16 x :=
  basis_iff check_25865606be1a_16 x
example : tests check_25865606be1a_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863fd8b22f6
原文节选
第十八条（节选）　私营企业从业人员可以按规定参加荣誉称号的评选。
主体许可行为
-/
def check_25865606be1a_18 : Rule := ⟨.may, none, some "私营企业从业人员", "按规定参加荣誉称号的评选"⟩
theorem rule_25865606be1a_18 (x : Request) :
    basis check_25865606be1a_18 x = .allowed ↔ established check_25865606be1a_18 x :=
  basis_iff check_25865606be1a_18 x
example : tests check_25865606be1a_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863fd8b22f6
原文节选
第二十九条（节选）　私营企业对行政机关作出的行政处罚不服的，可以依法申请行政复议或向人民法院提起行政诉讼；
条件许可行为
-/
def check_25865606be1a_29 : Rule := ⟨.may, some "私营企业对行政机关作出的行政处罚不服的", none, "依法申请行政复议或向人民法院提起行政诉讼"⟩
theorem rule_25865606be1a_29 (x : Request) :
    basis check_25865606be1a_29 x = .allowed ↔ established check_25865606be1a_29 x :=
  basis_iff check_25865606be1a_29 x
example : tests check_25865606be1a_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805353646d8
原文节选
第二十四条（节选）　科学技术工作者的知识产权经法定机构评估后，可以按其价值依法入股投资企业。
条件许可行为
-/
def check_22c06a0b0122_24 : Rule := ⟨.may, some "科学技术工作者的知识产权经法定机构评估后", none, "按其价值依法入股投资企业"⟩
theorem rule_22c06a0b0122_24 (x : Request) :
    basis check_22c06a0b0122_24 x = .allowed ↔ established check_22c06a0b0122_24 x :=
  basis_iff check_22c06a0b0122_24 x
example : tests check_22c06a0b0122_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市统计工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869e93e287e
原文节选
第十三条（节选）　各级人民政府统计机构有权予以废除。
主体权利行使
-/
def check_92a800910462_13 : Rule := ⟨.right, none, some "各级人民政府统计机构", "予以废除"⟩
theorem rule_92a800910462_13 (x : Request) :
    basis check_92a800910462_13 x = .entitled ↔ established check_92a800910462_13 x :=
  basis_iff check_92a800910462_13 x
example : tests check_92a800910462_13 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市统计工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869e93e287e
原文节选
第十四条（节选）　统计检查员在执行统计检查任务时，有权向被检查单位发出《统计检查查询书》。
条件权利行使
-/
def check_92a800910462_14 : Rule := ⟨.right, some "统计检查员在执行统计检查任务时", none, "向被检查单位发出《统计检查查询书》"⟩
theorem rule_92a800910462_14 (x : Request) :
    basis check_92a800910462_14 x = .entitled ↔ established check_92a800910462_14 x :=
  basis_iff check_92a800910462_14 x
example : tests check_92a800910462_14 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第四十八条（节选）　强行进站、拒不出站或者扰乱安全检查现场秩序的，轨道交通运营单位有权进行劝阻和制止；
条件权利行使
-/
def check_c1c8ed7b74ac_48 : Rule := ⟨.right, some "强行进站、拒不出站或者扰乱安全检查现场秩序的", some "轨道交通运营单位", "进行劝阻和制止"⟩
theorem rule_c1c8ed7b74ac_48 (x : Request) :
    basis check_c1c8ed7b74ac_48 x = .entitled ↔ established check_c1c8ed7b74ac_48 x :=
  basis_iff check_c1c8ed7b74ac_48 x
example : tests check_c1c8ed7b74ac_48 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市除四害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b7d03a77
原文节选
第二十二条（节选）　单位和个人可以委托专业服务组织除四害。
主体许可行为
-/
def check_d4bce5fd1a53_22 : Rule := ⟨.may, none, some "单位和个人", "委托专业服务组织除四害"⟩
theorem rule_d4bce5fd1a53_22 (x : Request) :
    basis check_d4bce5fd1a53_22 x = .allowed ↔ established check_d4bce5fd1a53_22 x :=
  basis_iff check_d4bce5fd1a53_22 x
example : tests check_d4bce5fd1a53_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9c1853a83
原文节选
第九条（节选）　供电企业在检查中发现用户有窃电嫌疑的，可以提请电力行政管理部门调查处理或者向公安机关报案。
条件许可行为
-/
def check_3bb53ac0bd19_9 : Rule := ⟨.may, some "供电企业在检查中发现用户有窃电嫌疑的", none, "提请电力行政管理部门调查处理或者向公安机关报案"⟩
theorem rule_3bb53ac0bd19_9 (x : Request) :
    basis check_3bb53ac0bd19_9 x = .allowed ↔ established check_3bb53ac0bd19_9 x :=
  basis_iff check_3bb53ac0bd19_9 x
example : tests check_3bb53ac0bd19_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
