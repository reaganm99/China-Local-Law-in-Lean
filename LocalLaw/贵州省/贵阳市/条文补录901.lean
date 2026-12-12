import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《贵阳市人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2603f713f
原文节选
第二十五条（节选）　经调解达成协议的，人民调解委员会可以根据需要或者当事人请求制作调解协议书。
条件许可行为
-/
def check_619a5241e8c3_25 : Rule := ⟨.may, some "经调解达成协议的", some "人民调解委员会", "根据需要或者当事人请求制作调解协议书"⟩
theorem rule_619a5241e8c3_25 (x : Request) :
    basis check_619a5241e8c3_25 x = .allowed ↔ established check_619a5241e8c3_25 x :=
  basis_iff check_619a5241e8c3_25 x
example : tests check_619a5241e8c3_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵阳市人民防空工程建设管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d0f4d77970
原文节选
第三十六条（节选）　市人民政府可以根据本办法制定实施细则。
主体许可行为
-/
def check_c198bf5948d9_36 : Rule := ⟨.may, none, some "市人民政府", "根据本办法制定实施细则"⟩
theorem rule_c198bf5948d9_36 (x : Request) :
    basis check_c198bf5948d9_36 x = .allowed ↔ established check_c198bf5948d9_36 x :=
  basis_iff check_c198bf5948d9_36 x
example : tests check_c198bf5948d9_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵阳市促进旅游业发展办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d20e047661
原文节选
第十六条（节选）　旅游经营者从事旅游经营活动,达到规定条件的，可以享受所在地县级以上人民政府的贷款贴息、规费减免、资金奖励、补贴。
条件许可行为
-/
def check_fbcf66140d21_16 : Rule := ⟨.may, some "旅游经营者从事旅游经营活动,达到规定条件的", none, "享受所在地县级以上人民政府的贷款贴息、规费减免、资金奖励、补贴"⟩
theorem rule_fbcf66140d21_16 (x : Request) :
    basis check_fbcf66140d21_16 x = .allowed ↔ established check_fbcf66140d21_16 x :=
  basis_iff check_fbcf66140d21_16 x
example : tests check_fbcf66140d21_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵阳市健康医疗大数据应用发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d4510f76a0
原文节选
第七条（节选）　任何单位和个人有权投诉举报健康医疗大数据应用发展中的违法行为。
主体权利行使
-/
def check_704c7a13bc7c_7 : Rule := ⟨.right, none, some "任何单位和个人", "投诉举报健康医疗大数据应用发展中的违法行为"⟩
theorem rule_704c7a13bc7c_7 (x : Request) :
    basis check_704c7a13bc7c_7 x = .entitled ↔ established check_704c7a13bc7c_7 x :=
  basis_iff check_704c7a13bc7c_7 x
example : tests check_704c7a13bc7c_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵阳市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b871f65c75c0d
原文节选
第十三条（节选）　乡道、村道和组道难以通过公开竞争方式选择承包人承担日常维修工作的，可以择优选择承包人。
条件许可行为
-/
def check_a64842f22181_13 : Rule := ⟨.may, some "乡道、村道和组道难以通过公开竞争方式选择承包人承担日常维修工作的", none, "择优选择承包人"⟩
theorem rule_a64842f22181_13 (x : Request) :
    basis check_a64842f22181_13 x = .allowed ↔ established check_a64842f22181_13 x :=
  basis_iff check_a64842f22181_13 x
example : tests check_a64842f22181_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06560c71f0f0d
原文节选
第二十条（节选）　村（居）民委员会可以组织本辖区单位、家庭和个人签订农村生活垃圾治理责任书；
主体许可行为
-/
def check_5d5472d2cef0_20 : Rule := ⟨.may, none, some "村（居）民委员会", "组织本辖区单位、家庭和个人签订农村生活垃圾治理责任书"⟩
theorem rule_5d5472d2cef0_20 (x : Request) :
    basis check_5d5472d2cef0_20 x = .allowed ↔ established check_5d5472d2cef0_20 x :=
  basis_iff check_5d5472d2cef0_20 x
example : tests check_5d5472d2cef0_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第三十五条（节选）　市监察委员会、市中级人民法院、市人民检察院以及县级人民代表大会常务委员会可以向常务委员会提出法规解释要求。
主体许可行为
-/
def check_01f462d4213f_35 : Rule := ⟨.may, none, some "市监察委员会、市中级人民法院、市人民检察院以及县级人民代表大会常务委员会", "向常务委员会提出法规解释要求"⟩
theorem rule_01f462d4213f_35 (x : Request) :
    basis check_01f462d4213f_35 x = .allowed ↔ established check_01f462d4213f_35 x :=
  basis_iff check_01f462d4213f_35 x
example : tests check_01f462d4213f_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第四十条（节选）　常务委员会可以与相关设区的市、自治州人民代表大会常务委员会建立区域协同立法工作机制。
主体许可行为
-/
def check_01f462d4213f_40 : Rule := ⟨.may, none, some "常务委员会", "与相关设区的市、自治州人民代表大会常务委员会建立区域协同立法工作机制"⟩
theorem rule_01f462d4213f_40 (x : Request) :
    basis check_01f462d4213f_40 x = .allowed ↔ established check_01f462d4213f_40 x :=
  basis_iff check_01f462d4213f_40 x
example : tests check_01f462d4213f_40 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵阳市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0655d0d150ef2
原文节选
第十八条（节选）　无力清运的，可以委托环境卫生作业单位代为处置。
条件许可行为
-/
def check_6b2af3438952_18 : Rule := ⟨.may, some "无力清运的", none, "委托环境卫生作业单位代为处置"⟩
theorem rule_6b2af3438952_18 (x : Request) :
    basis check_6b2af3438952_18 x = .allowed ↔ established check_6b2af3438952_18 x :=
  basis_iff check_6b2af3438952_18 x
example : tests check_6b2af3438952_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第十八条（节选）　城市轨道交通建设工程验收合格后，可以试运行；
条件许可行为
-/
def check_eb030e4753ed_18 : Rule := ⟨.may, some "城市轨道交通建设工程验收合格后", none, "试运行"⟩
theorem rule_eb030e4753ed_18 (x : Request) :
    basis check_eb030e4753ed_18 x = .allowed ↔ established check_eb030e4753ed_18 x :=
  basis_iff check_eb030e4753ed_18 x
example : tests check_eb030e4753ed_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文节选
第三十一条（节选）　不能饲养的，可以将犬只送交他人饲养或者送交犬只收容场所。
条件许可行为
-/
def check_36189ff49cb2_31 : Rule := ⟨.may, some "不能饲养的", none, "将犬只送交他人饲养或者送交犬只收容场所"⟩
theorem rule_36189ff49cb2_31 (x : Request) :
    basis check_36189ff49cb2_31 x = .allowed ↔ established check_36189ff49cb2_31 x :=
  basis_iff check_36189ff49cb2_31 x
example : tests check_36189ff49cb2_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第六条（节选）　单位、社会组织和个人可以通过捐赠、志愿服务等方式参与生活垃圾源头减量和分类公益性服务活动。
主体许可行为
-/
def check_2e9920133357_6 : Rule := ⟨.may, none, some "单位、社会组织和个人", "通过捐赠、志愿服务等方式参与生活垃圾源头减量和分类公益性服务活动"⟩
theorem rule_2e9920133357_6 (x : Request) :
    basis check_2e9920133357_6 x = .allowed ↔ established check_2e9920133357_6 x :=
  basis_iff check_2e9920133357_6 x
example : tests check_2e9920133357_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵阳市环城林带建设保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655c2e181d7f
原文节选
第九条（节选）　土地使用权期限届满后，可以申请续期。
条件许可行为
-/
def check_3fda07564dcd_9 : Rule := ⟨.may, some "土地使用权期限届满后", none, "申请续期"⟩
theorem rule_3fda07564dcd_9 (x : Request) :
    basis check_3fda07564dcd_9 x = .allowed ↔ established check_3fda07564dcd_9 x :=
  basis_iff check_3fda07564dcd_9 x
example : tests check_3fda07564dcd_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵阳市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8
原文节选
第三十二条（节选）　逾期仍未安排资金和进行绿地建设的，综合行政执法部门可以处工程项目总投资金额5%以上10%以下的罚款。
条件许可行为
-/
def check_43158a6b936e_32 : Rule := ⟨.may, some "逾期仍未安排资金和进行绿地建设的", some "综合行政执法部门", "处工程项目总投资金额5%以上10%以下的罚款"⟩
theorem rule_43158a6b936e_32 (x : Request) :
    basis check_43158a6b936e_32 x = .allowed ↔ established check_43158a6b936e_32 x :=
  basis_iff check_43158a6b936e_32 x
example : tests check_43158a6b936e_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵阳市违法建设查处规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f01454d04fed
原文节选
第十四条（节选）　逾期不改正的，可以立即拆除。
条件许可行为
-/
def check_00a22f5ba829_14 : Rule := ⟨.may, some "逾期不改正的", none, "立即拆除"⟩
theorem rule_00a22f5ba829_14 (x : Request) :
    basis check_00a22f5ba829_14 x = .allowed ↔ established check_00a22f5ba829_14 x :=
  basis_iff check_00a22f5ba829_14 x
example : tests check_00a22f5ba829_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵阳综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3c7a7769b
原文节选
第三十条（节选）　对其他有关主管部门作出的行政行为不服的，可以依法申请行政复议或者向人民法院起诉。
条件许可行为
-/
def check_61a23c41406f_30 : Rule := ⟨.may, some "对其他有关主管部门作出的行政行为不服的", none, "依法申请行政复议或者向人民法院起诉"⟩
theorem rule_61a23c41406f_30 (x : Request) :
    basis check_61a23c41406f_30 x = .allowed ↔ established check_61a23c41406f_30 x :=
  basis_iff check_61a23c41406f_30 x
example : tests check_61a23c41406f_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵阳高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d2e1ba767d
原文节选
第十八条（节选）　风险投资机构可以通过企业并购、股权回购、证券市场上市等方式回收其风险投资。
主体许可行为
-/
def check_fbb5fd33cf3d_18 : Rule := ⟨.may, none, some "风险投资机构", "通过企业并购、股权回购、证券市场上市等方式回收其风险投资"⟩
theorem rule_fbb5fd33cf3d_18 (x : Request) :
    basis check_fbb5fd33cf3d_18 x = .allowed ↔ established check_fbb5fd33cf3d_18 x :=
  basis_iff check_fbb5fd33cf3d_18 x
example : tests check_fbb5fd33cf3d_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
