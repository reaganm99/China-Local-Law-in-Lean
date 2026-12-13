import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《广东省体育设施建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842290301ab
原文节选
第二条（节选）　本条例所称体育设施，是指用于体育训练、竞赛、健身活动的场地、建筑物及其配套设备。
本法规术语与完整定义的双向比对
-/
def check_0000635c91b0_2 : Rule :=
  ⟨"体育设施", "用于体育训练、竞赛、健身活动的场地、建筑物及其配套设备"⟩
theorem rule_0000635c91b0_2 (e : Review) :
    assess check_0000635c91b0_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0000635c91b0_2.term = .yes ∧
      ((e.description check_0000635c91b0_2.meaning = .yes ∧ e.usage check_0000635c91b0_2.term = .no) ∨
       (e.description check_0000635c91b0_2.meaning = .no ∧ e.usage check_0000635c91b0_2.term = .yes)) :=
  conflict_iff check_0000635c91b0_2 e
example : tests check_0000635c91b0_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广东省促进粤港澳大湾区内地九市轨道交通发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48d8f0217182
原文节选
第三十二条（节选）　本条例所称粤港澳大湾区内地九市，是指广州市、深圳市、珠海市、佛山市、惠州市、东莞市、中山市、江门市、肇庆市。
本法规术语与完整定义的双向比对
-/
def check_aa3c24ee55fb_32 : Rule :=
  ⟨"粤港澳大湾区内地九市", "广州市、深圳市、珠海市、佛山市、惠州市、东莞市、中山市、江门市、肇庆市"⟩
theorem rule_aa3c24ee55fb_32 (e : Review) :
    assess check_aa3c24ee55fb_32 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_aa3c24ee55fb_32.term = .yes ∧
      ((e.description check_aa3c24ee55fb_32.meaning = .yes ∧ e.usage check_aa3c24ee55fb_32.term = .no) ∨
       (e.description check_aa3c24ee55fb_32.meaning = .no ∧ e.usage check_aa3c24ee55fb_32.term = .yes)) :=
  conflict_iff check_aa3c24ee55fb_32 e
example : tests check_aa3c24ee55fb_32 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广东省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0a7c04a07049
原文节选
第四十一条（节选）　本条例所称的全民阅读服务，是指由政府主导、社会力量参与，以满足公民基本阅读需求为主要目的而提供的阅读服务设施、阅读产品、阅读活动以及其他相关服务。
本法规术语与完整定义的双向比对
-/
def check_ef7378746420_41 : Rule :=
  ⟨"全民阅读服务", "由政府主导、社会力量参与，以满足公民基本阅读需求为主要目的而提供的阅读服务设施、阅读产品、阅读活动以及其他相关服务"⟩
theorem rule_ef7378746420_41 (e : Review) :
    assess check_ef7378746420_41 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ef7378746420_41.term = .yes ∧
      ((e.description check_ef7378746420_41.meaning = .yes ∧ e.usage check_ef7378746420_41.term = .no) ∨
       (e.description check_ef7378746420_41.meaning = .no ∧ e.usage check_ef7378746420_41.term = .yes)) :=
  conflict_iff check_ef7378746420_41 e
example : tests check_ef7378746420_41 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a4905d0c1738f
原文节选
第二条（节选）　本条例所称农业机械，是指用于农业生产及其产品初加工等相关农事活动的机械、设备。
本法规术语与完整定义的双向比对
-/
def check_4180d4cc159d_2 : Rule :=
  ⟨"农业机械", "用于农业生产及其产品初加工等相关农事活动的机械、设备"⟩
theorem rule_4180d4cc159d_2 (e : Review) :
    assess check_4180d4cc159d_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4180d4cc159d_2.term = .yes ∧
      ((e.description check_4180d4cc159d_2.meaning = .yes ∧ e.usage check_4180d4cc159d_2.term = .no) ∨
       (e.description check_4180d4cc159d_2.meaning = .no ∧ e.usage check_4180d4cc159d_2.term = .yes)) :=
  conflict_iff check_4180d4cc159d_2 e
example : tests check_4180d4cc159d_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文节选
第四十五条（节选）　本规定所称交办单位，是指人民代表大会常务委员会办事机构或者乡镇人民代表大会主席团。
本法规术语与完整定义的双向比对
-/
def check_80a74871a5b7_45 : Rule :=
  ⟨"交办单位", "人民代表大会常务委员会办事机构或者乡镇人民代表大会主席团"⟩
theorem rule_80a74871a5b7_45 (e : Review) :
    assess check_80a74871a5b7_45 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_80a74871a5b7_45.term = .yes ∧
      ((e.description check_80a74871a5b7_45.meaning = .yes ∧ e.usage check_80a74871a5b7_45.term = .no) ∨
       (e.description check_80a74871a5b7_45.meaning = .no ∧ e.usage check_80a74871a5b7_45.term = .yes)) :=
  conflict_iff check_80a74871a5b7_45 e
example : tests check_80a74871a5b7_45 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广东省土地权属纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73279469140e
原文节选
第二条（节选）　本条例所称土地权属纠纷是指单位与单位之间、单位与个人之间、个人与个人之间发生的土地所有权或者使用权纠纷。
本法规术语与完整定义的双向比对
-/
def check_b7e614c390f1_2 : Rule :=
  ⟨"土地权属纠纷", "单位与单位之间、单位与个人之间、个人与个人之间发生的土地所有权或者使用权纠纷"⟩
theorem rule_b7e614c390f1_2 (e : Review) :
    assess check_b7e614c390f1_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b7e614c390f1_2.term = .yes ∧
      ((e.description check_b7e614c390f1_2.meaning = .yes ∧ e.usage check_b7e614c390f1_2.term = .no) ∨
       (e.description check_b7e614c390f1_2.meaning = .no ∧ e.usage check_b7e614c390f1_2.term = .yes)) :=
  conflict_iff check_b7e614c390f1_2 e
example : tests check_b7e614c390f1_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f23ad8320a
原文节选
第二条（节选）　本办法所称民族自治地方，是指连南瑶族自治县、连山壮族瑶族自治县和乳源瑶族自治县。
本法规术语与完整定义的双向比对
-/
def check_20b9e05bf9b0_2 : Rule :=
  ⟨"民族自治地方", "连南瑶族自治县、连山壮族瑶族自治县和乳源瑶族自治县"⟩
theorem rule_20b9e05bf9b0_2 (e : Review) :
    assess check_20b9e05bf9b0_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_20b9e05bf9b0_2.term = .yes ∧
      ((e.description check_20b9e05bf9b0_2.meaning = .yes ∧ e.usage check_20b9e05bf9b0_2.term = .no) ∨
       (e.description check_20b9e05bf9b0_2.meaning = .no ∧ e.usage check_20b9e05bf9b0_2.term = .yes)) :=
  conflict_iff check_20b9e05bf9b0_2 e
example : tests check_20b9e05bf9b0_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广东省征收农民集体所有土地各项补偿费管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e2f4e0ce0
原文节选
第二条（节选）　本办法所称征收农民集体所有土地各项补偿费，是指法律规定为农民集体所有的土地（包括耕地、林地、山岭、果园、牧地、荒地、滩涂、水面等）被依法征收所获得的经济补偿，包括土地补偿费、安置补助费、青苗补偿费和附着物补偿费。
本法规术语与完整定义的双向比对
-/
def check_62d26dceae56_2 : Rule :=
  ⟨"征收农民集体所有土地各项补偿费", "法律规定为农民集体所有的土地（包括耕地、林地、山岭、果园、牧地、荒地、滩涂、水面等）被依法征收所获得的经济补偿，包括土地补偿费、安置补助费、青苗补偿费和附着物补偿费"⟩
theorem rule_62d26dceae56_2 (e : Review) :
    assess check_62d26dceae56_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_62d26dceae56_2.term = .yes ∧
      ((e.description check_62d26dceae56_2.meaning = .yes ∧ e.usage check_62d26dceae56_2.term = .no) ∨
       (e.description check_62d26dceae56_2.meaning = .no ∧ e.usage check_62d26dceae56_2.term = .yes)) :=
  conflict_iff check_62d26dceae56_2 e
example : tests check_62d26dceae56_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广东省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055ab37e78eb
原文节选
第二条（节选）　本条例所称的散居少数民族，是指本省行政区域内除民族自治地方实行区域自治的少数民族以外的少数民族。
本法规术语与完整定义的双向比对
-/
def check_6476eff2df5f_2 : Rule :=
  ⟨"散居少数民族", "本省行政区域内除民族自治地方实行区域自治的少数民族以外的少数民族"⟩
theorem rule_6476eff2df5f_2 (e : Review) :
    assess check_6476eff2df5f_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6476eff2df5f_2.term = .yes ∧
      ((e.description check_6476eff2df5f_2.meaning = .yes ∧ e.usage check_6476eff2df5f_2.term = .no) ∨
       (e.description check_6476eff2df5f_2.meaning = .no ∧ e.usage check_6476eff2df5f_2.term = .yes)) :=
  conflict_iff check_6476eff2df5f_2 e
example : tests check_6476eff2df5f_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广东省文化设施条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225a453904d7
原文节选
第二条（节选）　本条例所称公共文化设施是指向公众开放用于文化活动的公益性的图书馆、博物馆、纪念馆、美术馆、文化馆（站）、青少年宫、文化广场、工人文化宫、综合性文化设施等的建筑物、场地和设备。
本法规术语与完整定义的双向比对
-/
def check_296539ecca20_2 : Rule :=
  ⟨"公共文化设施", "向公众开放用于文化活动的公益性的图书馆、博物馆、纪念馆、美术馆、文化馆（站）、青少年宫、文化广场、工人文化宫、综合性文化设施等的建筑物、场地和设备"⟩
theorem rule_296539ecca20_2 (e : Review) :
    assess check_296539ecca20_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_296539ecca20_2.term = .yes ∧
      ((e.description check_296539ecca20_2.meaning = .yes ∧ e.usage check_296539ecca20_2.term = .no) ∨
       (e.description check_296539ecca20_2.meaning = .no ∧ e.usage check_296539ecca20_2.term = .yes)) :=
  conflict_iff check_296539ecca20_2 e
example : tests check_296539ecca20_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
原文节选
第二条（节选）　本条例所称海域，是指毗邻本省陆地的平均大潮高潮时水陆分界痕迹线向海一侧的内水及领海的水面、水体、海床和底土。
本法规术语与完整定义的双向比对
-/
def check_fc170a2f30e4_2 : Rule :=
  ⟨"海域", "毗邻本省陆地的平均大潮高潮时水陆分界痕迹线向海一侧的内水及领海的水面、水体、海床和底土"⟩
theorem rule_fc170a2f30e4_2 (e : Review) :
    assess check_fc170a2f30e4_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_fc170a2f30e4_2.term = .yes ∧
      ((e.description check_fc170a2f30e4_2.meaning = .yes ∧ e.usage check_fc170a2f30e4_2.term = .no) ∨
       (e.description check_fc170a2f30e4_2.meaning = .no ∧ e.usage check_fc170a2f30e4_2.term = .yes)) :=
  conflict_iff check_fc170a2f30e4_2 e
example : tests check_fc170a2f30e4_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第四十七条（节选）　本条例所称的盐产品价值是指在不同环节查获的盐产品，分别按政府规定的出场（厂）价、批发价、零售价计算所得总额。
本法规术语与完整定义的双向比对
-/
def check_c7a0b5ac66f3_47 : Rule :=
  ⟨"盐产品价值", "在不同环节查获的盐产品，分别按政府规定的出场（厂）价、批发价、零售价计算所得总额"⟩
theorem rule_c7a0b5ac66f3_47 (e : Review) :
    assess check_c7a0b5ac66f3_47 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c7a0b5ac66f3_47.term = .yes ∧
      ((e.description check_c7a0b5ac66f3_47.meaning = .yes ∧ e.usage check_c7a0b5ac66f3_47.term = .no) ∨
       (e.description check_c7a0b5ac66f3_47.meaning = .no ∧ e.usage check_c7a0b5ac66f3_47.term = .yes)) :=
  conflict_iff check_c7a0b5ac66f3_47 e
example : tests check_c7a0b5ac66f3_47 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第三条（节选）　本条例所称社会保险基金监督是指对社会保险基金收支、管理、服务、投资运营等全过程的监督。
本法规术语与完整定义的双向比对
-/
def check_1f31acfacfe0_3 : Rule :=
  ⟨"社会保险基金监督", "对社会保险基金收支、管理、服务、投资运营等全过程的监督"⟩
theorem rule_1f31acfacfe0_3 (e : Review) :
    assess check_1f31acfacfe0_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1f31acfacfe0_3.term = .yes ∧
      ((e.description check_1f31acfacfe0_3.meaning = .yes ∧ e.usage check_1f31acfacfe0_3.term = .no) ∨
       (e.description check_1f31acfacfe0_3.meaning = .no ∧ e.usage check_1f31acfacfe0_3.term = .yes)) :=
  conflict_iff check_1f31acfacfe0_3 e
example : tests check_1f31acfacfe0_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第二条（节选）　本条例所称的计算机信息系统，是指由计算机及其相关的和配套的设备、设施构成的，按照一定的应用目标和规则对信息进行采集、加工、存储、传输、检索等处理的人机系统或者网络。
本法规术语与完整定义的双向比对
-/
def check_ff0f08617738_2 : Rule :=
  ⟨"计算机信息系统", "由计算机及其相关的和配套的设备、设施构成的，按照一定的应用目标和规则对信息进行采集、加工、存储、传输、检索等处理的人机系统或者网络"⟩
theorem rule_ff0f08617738_2 (e : Review) :
    assess check_ff0f08617738_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ff0f08617738_2.term = .yes ∧
      ((e.description check_ff0f08617738_2.meaning = .yes ∧ e.usage check_ff0f08617738_2.term = .no) ∨
       (e.description check_ff0f08617738_2.meaning = .no ∧ e.usage check_ff0f08617738_2.term = .yes)) :=
  conflict_iff check_ff0f08617738_2 e
example : tests check_ff0f08617738_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广东省预算执行审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e49360239a
原文节选
第二条（节选）　本条例所称预算执行审计是指本省各级审计机关依照法律法规和人民代表大会批准的预算，对本级政府、本级各部门(含直属单位，下同)和下级政府的预算执行情况的真实、合法、效益进行审计监督。
本法规术语与完整定义的双向比对
-/
def check_25e18ebc5137_2 : Rule :=
  ⟨"预算执行审计", "本省各级审计机关依照法律法规和人民代表大会批准的预算，对本级政府、本级各部门(含直属单位，下同)和下级政府的预算执行情况的真实、合法、效益进行审计监督"⟩
theorem rule_25e18ebc5137_2 (e : Review) :
    assess check_25e18ebc5137_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_25e18ebc5137_2.term = .yes ∧
      ((e.description check_25e18ebc5137_2.meaning = .yes ∧ e.usage check_25e18ebc5137_2.term = .no) ∨
       (e.description check_25e18ebc5137_2.meaning = .no ∧ e.usage check_25e18ebc5137_2.term = .yes)) :=
  conflict_iff check_25e18ebc5137_2 e
example : tests check_25e18ebc5137_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
