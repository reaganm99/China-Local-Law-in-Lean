import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第二十九条（节选）　农贸市场开办者、场内经营者有权拒绝不合法的收费和各种形式的摊派。
主体权利行使
-/
def check_738bdd90df0a_29 : Rule := ⟨.right, none, some "农贸市场开办者、场内经营者", "拒绝不合法的收费和各种形式的摊派"⟩
theorem rule_738bdd90df0a_29 (x : Request) :
    basis check_738bdd90df0a_29 x = .entitled ↔ established check_738bdd90df0a_29 x :=
  basis_iff check_738bdd90df0a_29 x
example : tests check_738bdd90df0a_29 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第九条（节选）　常务委员会举行会议时，可以邀请省、市人民代表大会代表以及其他有关人员列席会议。
条件许可行为
-/
def check_07f4f70e32f7_9 : Rule := ⟨.may, some "常务委员会举行会议时", none, "邀请省、市人民代表大会代表以及其他有关人员列席会议"⟩
theorem rule_07f4f70e32f7_9 (x : Request) :
    basis check_07f4f70e32f7_9 x = .allowed ↔ established check_07f4f70e32f7_9 x :=
  basis_iff check_07f4f70e32f7_9 x
example : tests check_07f4f70e32f7_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第十条（节选）　具有完全行为能力的公民可以旁听常务委员会会议。
主体许可行为
-/
def check_07f4f70e32f7_10 : Rule := ⟨.may, none, some "具有完全行为能力的公民", "旁听常务委员会会议"⟩
theorem rule_07f4f70e32f7_10 (x : Request) :
    basis check_07f4f70e32f7_10 x = .allowed ↔ established check_07f4f70e32f7_10 x :=
  basis_iff check_07f4f70e32f7_10 x
example : tests check_07f4f70e32f7_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第十二条（节选）　市人民政府可以向常务委员会提出对市人民政府个别副市长、由常务委员会任命的市人民政府其他组成人员的撤职案；
主体许可行为
-/
def check_07f4f70e32f7_12 : Rule := ⟨.may, none, some "市人民政府", "向常务委员会提出对市人民政府个别副市长、由常务委员会任命的市人民政府其他组成人员的撤职案"⟩
theorem rule_07f4f70e32f7_12 (x : Request) :
    basis check_07f4f70e32f7_12 x = .allowed ↔ established check_07f4f70e32f7_12 x :=
  basis_iff check_07f4f70e32f7_12 x
example : tests check_07f4f70e32f7_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第三十九条（节选）　特定问题调查委员会可以聘请有关专家或者专业人员参加调查工作。
主体许可行为
-/
def check_07f4f70e32f7_39 : Rule := ⟨.may, none, some "特定问题调查委员会", "聘请有关专家或者专业人员参加调查工作"⟩
theorem rule_07f4f70e32f7_39 (x : Request) :
    basis check_07f4f70e32f7_39 x = .allowed ↔ established check_07f4f70e32f7_39 x :=
  basis_iff check_07f4f70e32f7_39 x
example : tests check_07f4f70e32f7_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第五十九条（节选）　投资者和企业认为行政规范性文件不合法的，可以向人民代表大会及其常务委员会、人民政府提出审查建议。
条件许可行为
-/
def check_f9422a839238_59 : Rule := ⟨.may, some "投资者和企业认为行政规范性文件不合法的", none, "向人民代表大会及其常务委员会、人民政府提出审查建议"⟩
theorem rule_f9422a839238_59 (x : Request) :
    basis check_f9422a839238_59 x = .allowed ↔ established check_f9422a839238_59 x :=
  basis_iff check_f9422a839238_59 x
example : tests check_f9422a839238_59 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第四十四条（节选）　市、县（区）人民政府可以通过购买服务等方式委托行业协会、中介组织、研究机构开展低碳宣传、技术推广、咨询等公共服务和专项研究。
主体许可行为
-/
def check_ee196aaff2f9_44 : Rule := ⟨.may, none, some "市、县（区）人民政府", "通过购买服务等方式委托行业协会、中介组织、研究机构开展低碳宣传、技术推广、咨询等公共服务和专项研究"⟩
theorem rule_ee196aaff2f9_44 (x : Request) :
    basis check_ee196aaff2f9_44 x = .allowed ↔ established check_ee196aaff2f9_44 x :=
  basis_iff check_ee196aaff2f9_44 x
example : tests check_ee196aaff2f9_44 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文节选
第二十五条（节选）　缴存住房公积金的职工在本市行政区域内购买、建造、翻建、大修自住住房的，可以申请住房公积金贷款。
条件许可行为
-/
def check_f9e05c0efb2a_25 : Rule := ⟨.may, some "缴存住房公积金的职工在本市行政区域内购买、建造、翻建、大修自住住房的", none, "申请住房公积金贷款"⟩
theorem rule_f9e05c0efb2a_25 (x : Request) :
    basis check_f9e05c0efb2a_25 x = .allowed ↔ established check_f9e05c0efb2a_25 x :=
  basis_iff check_f9e05c0efb2a_25 x
example : tests check_f9e05c0efb2a_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文节选
第三十七条（节选）　单位不为职工办理住房公积金账户转移、封存、变更登记、启封等手续的，职工可以凭相关证明材料向管理中心申请督促办理；
条件许可行为
-/
def check_f9e05c0efb2a_37 : Rule := ⟨.may, some "单位不为职工办理住房公积金账户转移、封存、变更登记、启封等手续的", some "职工", "凭相关证明材料向管理中心申请督促办理"⟩
theorem rule_f9e05c0efb2a_37 (x : Request) :
    basis check_f9e05c0efb2a_37 x = .allowed ↔ established check_f9e05c0efb2a_37 x :=
  basis_iff check_f9e05c0efb2a_37 x
example : tests check_f9e05c0efb2a_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文节选
第三十九条（节选）　单位和个人发现流浪犬、无主犬的，可以将其送至犬只收容场所或者报告公安机关进行处理。
条件许可行为
-/
def check_9646b249413f_39 : Rule := ⟨.may, some "单位和个人发现流浪犬、无主犬的", none, "将其送至犬只收容场所或者报告公安机关进行处理"⟩
theorem rule_9646b249413f_39 (x : Request) :
    basis check_9646b249413f_39 x = .allowed ↔ established check_9646b249413f_39 x :=
  basis_iff check_9646b249413f_39 x
example : tests check_9646b249413f_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第七条（节选）　市人民政府可以对城市管理有关部门的职责进行调整。
主体许可行为
-/
def check_9618c25b6bd6_7 : Rule := ⟨.may, none, some "市人民政府", "对城市管理有关部门的职责进行调整"⟩
theorem rule_9618c25b6bd6_7 (x : Request) :
    basis check_9618c25b6bd6_7 x = .allowed ↔ established check_9618c25b6bd6_7 x :=
  basis_iff check_9618c25b6bd6_7 x
example : tests check_9618c25b6bd6_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第五十三条（节选）　当事人对人民政府和水行政等主管部门作出的行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_0baf3510cd0c_53 : Rule := ⟨.may, some "当事人对人民政府和水行政等主管部门作出的行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_0baf3510cd0c_53 (x : Request) :
    basis check_0baf3510cd0c_53 x = .allowed ↔ established check_0baf3510cd0c_53 x :=
  basis_iff check_0baf3510cd0c_53 x
example : tests check_0baf3510cd0c_53 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南昌市工业节约能源监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817555157e8
原文节选
第三十条（节选）　建设、交通运输、机关事务和其他管理节能工作的部门可以根据节能工作需要委托工业节能主管部门所属的节能监察机构实施节能监察工作。
主体许可行为
-/
def check_91690f3dd64b_30 : Rule := ⟨.may, none, some "建设、交通运输、机关事务和其他管理节能工作的部门", "根据节能工作需要委托工业节能主管部门所属的节能监察机构实施节能监察工作"⟩
theorem rule_91690f3dd64b_30 (x : Request) :
    basis check_91690f3dd64b_30 x = .allowed ↔ established check_91690f3dd64b_30 x :=
  basis_iff check_91690f3dd64b_30 x
example : tests check_91690f3dd64b_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南昌市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128156477561f
原文节选
第二十一条（节选）　工会劳动法律监督委员会或者基层工会实施劳动法律监督时，可以向用人单位了解情况。
条件许可行为
-/
def check_e02a24ca1f51_21 : Rule := ⟨.may, some "工会劳动法律监督委员会或者基层工会实施劳动法律监督时", none, "向用人单位了解情况"⟩
theorem rule_e02a24ca1f51_21 (x : Request) :
    basis check_e02a24ca1f51_21 x = .allowed ↔ established check_e02a24ca1f51_21 x :=
  basis_iff check_e02a24ca1f51_21 x
example : tests check_e02a24ca1f51_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第二十四条（节选）　无偿献血者及其配偶、直系亲属临床需要用血时，可以享受用血费用减免的优惠待遇。
条件许可行为
-/
def check_ba6bf778f9ca_24 : Rule := ⟨.may, some "无偿献血者及其配偶、直系亲属临床需要用血时", none, "享受用血费用减免的优惠待遇"⟩
theorem rule_ba6bf778f9ca_24 (x : Request) :
    basis check_ba6bf778f9ca_24 x = .allowed ↔ established check_ba6bf778f9ca_24 x :=
  basis_iff check_ba6bf778f9ca_24 x
example : tests check_ba6bf778f9ca_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南昌市机动车和非道路移动机械排放污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a21fe7254981
原文节选
第五条（节选）　市人民政府生态环境主管部门可以通过现场检测、电子监控、摄像拍照、遥感监测等方式依法对机动车和非道路移动机械的大气污染物排放状况进行监督检查。
主体许可行为
-/
def check_f786fecdf63c_5 : Rule := ⟨.may, none, some "市人民政府生态环境主管部门", "通过现场检测、电子监控、摄像拍照、遥感监测等方式依法对机动车和非道路移动机械的大气污染物排放状况进行监督检查"⟩
theorem rule_f786fecdf63c_5 (x : Request) :
    basis check_f786fecdf63c_5 x = .allowed ↔ established check_f786fecdf63c_5 x :=
  basis_iff check_f786fecdf63c_5 x
example : tests check_f786fecdf63c_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第四十六条（节选）　电动自行车驾驶人拒绝接受罚款处罚的，可以扣留其电动自行车。
条件许可行为
-/
def check_fc47150c1b83_46 : Rule := ⟨.may, some "电动自行车驾驶人拒绝接受罚款处罚的", none, "扣留其电动自行车"⟩
theorem rule_fc47150c1b83_46 (x : Request) :
    basis check_fc47150c1b83_46 x = .allowed ↔ established check_fc47150c1b83_46 x :=
  basis_iff check_fc47150c1b83_46 x
example : tests check_fc47150c1b83_46 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文节选
第三十九条（节选）　任何单位和个人发现影响电梯安全正常运行行为的，可以投诉或者举报。
条件许可行为
-/
def check_0b990ed5de5e_39 : Rule := ⟨.may, some "任何单位和个人发现影响电梯安全正常运行行为的", none, "投诉或者举报"⟩
theorem rule_0b990ed5de5e_39 (x : Request) :
    basis check_0b990ed5de5e_39 x = .allowed ↔ established check_0b990ed5de5e_39 x :=
  basis_iff check_0b990ed5de5e_39 x
example : tests check_0b990ed5de5e_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南昌市粉煤灰综合利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b2a2729ad
原文节选
第二十六条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_9c8449e245f8_26 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_9c8449e245f8_26 (x : Request) :
    basis check_9c8449e245f8_26 x = .allowed ↔ established check_9c8449e245f8_26 x :=
  basis_iff check_9c8449e245f8_26 x
example : tests check_9c8449e245f8_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
