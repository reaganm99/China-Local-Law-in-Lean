import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《山东省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7c9ee08a1
原文节选
第二十五条（节选）　对符合听证条件的，有权要求听证。
条件权利行使
-/
def check_cd437c1825a7_25 : Rule := ⟨.right, some "对符合听证条件的", none, "要求听证"⟩
theorem rule_cd437c1825a7_25 (x : Request) :
    basis check_cd437c1825a7_25 x = .entitled ↔ established check_cd437c1825a7_25 x :=
  basis_iff check_cd437c1825a7_25 x
example : tests check_cd437c1825a7_25 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287238c93042
原文节选
第十条（节选）　企业的产品、项目具备资源综合利用认定条件的，可以向资源综合利用行政主管部门申请认定。
条件许可行为
-/
def check_6f95209abc2d_10 : Rule := ⟨.may, some "企业的产品、项目具备资源综合利用认定条件的", none, "向资源综合利用行政主管部门申请认定"⟩
theorem rule_6f95209abc2d_10 (x : Request) :
    basis check_6f95209abc2d_10 x = .allowed ↔ established check_6f95209abc2d_10 x :=
  basis_iff check_6f95209abc2d_10 x
example : tests check_6f95209abc2d_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第三十条（节选）　入学或者复学后，可以按照国家和省有关规定转入本校其他专业学习。
条件许可行为
-/
def check_264d51e8f2ad_30 : Rule := ⟨.may, some "入学或者复学后", none, "按照国家和省有关规定转入本校其他专业学习"⟩
theorem rule_264d51e8f2ad_30 (x : Request) :
    basis check_264d51e8f2ad_30 x = .allowed ↔ established check_264d51e8f2ad_30 x :=
  basis_iff check_264d51e8f2ad_30 x
example : tests check_264d51e8f2ad_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第六十条（节选）　退役军人对省人民政府退役军人工作主管部门作出的中止、降低或者取消其退役相关待遇的决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_264d51e8f2ad_60 : Rule := ⟨.may, some "退役军人对省人民政府退役军人工作主管部门作出的中止、降低或者取消其退役相关待遇的决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_264d51e8f2ad_60 (x : Request) :
    basis check_264d51e8f2ad_60 x = .allowed ↔ established check_264d51e8f2ad_60 x :=
  basis_iff check_264d51e8f2ad_60 x
example : tests check_264d51e8f2ad_60 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第二十二条（节选）　不适合招标或者招标不成的，交通运输主管部门或者其他有关部门可以采取直接授予的方式确定城市公共汽（电）车客运线路运营权。
条件许可行为
-/
def check_9086c9792e3b_22 : Rule := ⟨.may, some "不适合招标或者招标不成的", some "交通运输主管部门或者其他有关部门", "采取直接授予的方式确定城市公共汽（电）车客运线路运营权"⟩
theorem rule_9086c9792e3b_22 (x : Request) :
    basis check_9086c9792e3b_22 x = .allowed ↔ established check_9086c9792e3b_22 x :=
  basis_iff check_9086c9792e3b_22 x
example : tests check_9086c9792e3b_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第五十六条（节选）　逾期不接受处理的，交通运输主管部门可以依法作出行政处罚决定。
条件许可行为
-/
def check_9086c9792e3b_56 : Rule := ⟨.may, some "逾期不接受处理的", some "交通运输主管部门", "依法作出行政处罚决定"⟩
theorem rule_9086c9792e3b_56 (x : Request) :
    basis check_9086c9792e3b_56 x = .allowed ↔ established check_9086c9792e3b_56 x :=
  basis_iff check_9086c9792e3b_56 x
example : tests check_9086c9792e3b_56 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第十三条（节选）　公民、法人或者其他组织对西海岸新区管理委员会工作机构的行政行为不服的，可以向西海岸新区管理委员会提出行政复议申请；
条件许可行为
-/
def check_6408202c07ad_13 : Rule := ⟨.may, some "公民、法人或者其他组织对西海岸新区管理委员会工作机构的行政行为不服的", none, "向西海岸新区管理委员会提出行政复议申请"⟩
theorem rule_6408202c07ad_13 (x : Request) :
    basis check_6408202c07ad_13 x = .allowed ↔ established check_6408202c07ad_13 x :=
  basis_iff check_6408202c07ad_13 x
example : tests check_6408202c07ad_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第四十六条（节选）　需要调整耕地占补平衡指标的，可以在省内有偿调剂使用。
条件许可行为
-/
def check_6408202c07ad_46 : Rule := ⟨.may, some "需要调整耕地占补平衡指标的", none, "在省内有偿调剂使用"⟩
theorem rule_6408202c07ad_46 (x : Request) :
    basis check_6408202c07ad_46 x = .allowed ↔ established check_6408202c07ad_46 x :=
  basis_iff check_6408202c07ad_46 x
example : tests check_6408202c07ad_46 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第二十九条（节选）　未成年人的父母或者其他监护人在干预未成年人不良行为时遇到困难的，可以向教育、公安、共产主义青年团、妇女联合会等部门和单位以及学校、居民委员会、村民委员会或者家庭教育服务机构、心理健康服务机构等社会组织寻求帮助。
条件许可行为
-/
def check_0384efc776c0_29 : Rule := ⟨.may, some "未成年人的父母或者其他监护人在干预未成年人不良行为时遇到困难的", none, "向教育、公安、共产主义青年团、妇女联合会等部门和单位以及学校、居民委员会、村民委员会或者家庭教育服务机构、心理健康服务机构等社会组织寻求帮助"⟩
theorem rule_0384efc776c0_29 (x : Request) :
    basis check_0384efc776c0_29 x = .allowed ↔ established check_0384efc776c0_29 x :=
  basis_iff check_0384efc776c0_29 x
example : tests check_0384efc776c0_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第三十九条（节选）　公安机关在对未成年人进行矫治教育时，可以邀请学校、居民委员会、村民委员会以及社会工作服务机构等社会组织参与。
条件许可行为
-/
def check_0384efc776c0_39 : Rule := ⟨.may, some "公安机关在对未成年人进行矫治教育时", none, "邀请学校、居民委员会、村民委员会以及社会工作服务机构等社会组织参与"⟩
theorem rule_0384efc776c0_39 (x : Request) :
    basis check_0384efc776c0_39 x = .allowed ↔ established check_0384efc776c0_39 x :=
  basis_iff check_0384efc776c0_39 x
example : tests check_0384efc776c0_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第四十八条（节选）　公民、法人和其他组织发现需要制定或者修订食品安全地方标准的，可以向省人民政府卫生健康部门提出制定或者修订建议。
条件许可行为
-/
def check_715ec9a2c2e1_48 : Rule := ⟨.may, some "公民、法人和其他组织发现需要制定或者修订食品安全地方标准的", none, "向省人民政府卫生健康部门提出制定或者修订建议"⟩
theorem rule_715ec9a2c2e1_48 (x : Request) :
    basis check_715ec9a2c2e1_48 x = .allowed ↔ established check_715ec9a2c2e1_48 x :=
  basis_iff check_715ec9a2c2e1_48 x
example : tests check_715ec9a2c2e1_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第四十九条（节选）　食品生产企业可以根据需要自行制定或者与其他食品生产企业联合制定企业标准；
主体许可行为
-/
def check_715ec9a2c2e1_49 : Rule := ⟨.may, none, some "食品生产企业", "根据需要自行制定或者与其他食品生产企业联合制定企业标准"⟩
theorem rule_715ec9a2c2e1_49 (x : Request) :
    basis check_715ec9a2c2e1_49 x = .allowed ↔ established check_715ec9a2c2e1_49 x :=
  basis_iff check_715ec9a2c2e1_49 x
example : tests check_715ec9a2c2e1_49 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文节选
第十三条（节选）　设区的市、县级人民政府可以依法制定扶持高新技术创业服务中心及在孵企业、科技中介服务机构发展的相关政策。
主体许可行为
-/
def check_320154dd1bad_13 : Rule := ⟨.may, none, some "设区的市、县级人民政府", "依法制定扶持高新技术创业服务中心及在孵企业、科技中介服务机构发展的相关政策"⟩
theorem rule_320154dd1bad_13 (x : Request) :
    basis check_320154dd1bad_13 x = .allowed ↔ established check_320154dd1bad_13 x :=
  basis_iff check_320154dd1bad_13 x
example : tests check_320154dd1bad_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省黄河三角洲生态保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9cc6320d7c
原文节选
第五十条（节选）　致使国家利益或者社会公共利益受到侵害的，人民检察院可以依法提起公益诉讼。
条件许可行为
-/
def check_f5922f2417db_50 : Rule := ⟨.may, some "致使国家利益或者社会公共利益受到侵害的", some "人民检察院", "依法提起公益诉讼"⟩
theorem rule_f5922f2417db_50 (x : Request) :
    basis check_f5922f2417db_50 x = .allowed ↔ established check_f5922f2417db_50 x :=
  basis_iff check_f5922f2417db_50 x
example : tests check_f5922f2417db_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第五十四条（节选）　省人民政府可以制定严于黄河流域水环境质量标准的地方水环境质量标准。
主体许可行为
-/
def check_74cfe4940d55_54 : Rule := ⟨.may, none, some "省人民政府", "制定严于黄河流域水环境质量标准的地方水环境质量标准"⟩
theorem rule_74cfe4940d55_54 (x : Request) :
    basis check_74cfe4940d55_54 x = .allowed ↔ established check_74cfe4940d55_54 x :=
  basis_iff check_74cfe4940d55_54 x
example : tests check_74cfe4940d55_54 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第八十八条（节选）　致使国家利益或者社会公共利益受到侵害的，人民检察院可以依法提起公益诉讼。
条件许可行为
-/
def check_74cfe4940d55_88 : Rule := ⟨.may, some "致使国家利益或者社会公共利益受到侵害的", some "人民检察院", "依法提起公益诉讼"⟩
theorem rule_74cfe4940d55_88 (x : Request) :
    basis check_74cfe4940d55_88 x = .allowed ↔ established check_74cfe4940d55_88 x :=
  basis_iff check_74cfe4940d55_88 x
example : tests check_74cfe4940d55_88 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
