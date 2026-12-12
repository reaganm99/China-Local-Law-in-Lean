import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第十条（节选）　国家机关和社会团体、企业事业组织以及公民可以向市人民代表大会及其常务委员会提出立法建议。
主体许可行为
-/
def check_1da5582e4105_10 : Rule := ⟨.may, none, some "国家机关和社会团体、企业事业组织以及公民", "向市人民代表大会及其常务委员会提出立法建议"⟩
theorem rule_1da5582e4105_10 (x : Request) :
    basis check_1da5582e4105_10 x = .allowed ↔ established check_1da5582e4105_10 x :=
  basis_iff check_1da5582e4105_10 x
example : tests check_1da5582e4105_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第三十三条（节选）　各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件许可行为
-/
def check_1da5582e4105_33 : Rule := ⟨.may, some "各方面意见比较一致的", none, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_1da5582e4105_33 (x : Request) :
    basis check_1da5582e4105_33 x = .allowed ↔ established check_1da5582e4105_33 x :=
  basis_iff check_1da5582e4105_33 x
example : tests check_1da5582e4105_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第六十一条（节选）　法制委员会或者有关专门委员会、常务委员会工作机构在审查中认为规章同宪法、法律、行政法规和本省、市法规相抵触或者存在合法性问题的，可以向市人民政府提出书面审查意见；
条件许可行为
-/
def check_1da5582e4105_61 : Rule := ⟨.may, some "法制委员会或者有关专门委员会、常务委员会工作机构在审查中认为规章同宪法、法律、行政法规和本省、市法规相抵触或者存在合法性问题的", none, "向市人民政府提出书面审查意见"⟩
theorem rule_1da5582e4105_61 (x : Request) :
    basis check_1da5582e4105_61 x = .allowed ↔ established check_1da5582e4105_61 x :=
  basis_iff check_1da5582e4105_61 x
example : tests check_1da5582e4105_61 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第六十六条（节选）　市人民代表大会专门委员会、常务委员会工作机构可以组织对有关法规或者法规中有关规定进行立法后评估。
主体许可行为
-/
def check_1da5582e4105_66 : Rule := ⟨.may, none, some "市人民代表大会专门委员会、常务委员会工作机构", "组织对有关法规或者法规中有关规定进行立法后评估"⟩
theorem rule_1da5582e4105_66 (x : Request) :
    basis check_1da5582e4105_66 x = .allowed ↔ established check_1da5582e4105_66 x :=
  basis_iff check_1da5582e4105_66 x
example : tests check_1da5582e4105_66 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文节选
第三十三条（节选）　合伙企业拖欠劳动者工资的，劳动和社会保障行政部门可以责令合伙人先予支付；
条件许可行为
-/
def check_6a04c9e59538_33 : Rule := ⟨.may, some "合伙企业拖欠劳动者工资的", some "劳动和社会保障行政部门", "责令合伙人先予支付"⟩
theorem rule_6a04c9e59538_33 (x : Request) :
    basis check_6a04c9e59538_33 x = .allowed ↔ established check_6a04c9e59538_33 x :=
  basis_iff check_6a04c9e59538_33 x
example : tests check_6a04c9e59538_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第八条（节选）　任何单位和个人有权对城乡规划的制定、修改和实施提出意见和建议；
主体权利行使
-/
def check_480b70ef33e5_8 : Rule := ⟨.right, none, some "任何单位和个人", "对城乡规划的制定、修改和实施提出意见和建议"⟩
theorem rule_480b70ef33e5_8 (x : Request) :
    basis check_480b70ef33e5_8 x = .entitled ↔ established check_480b70ef33e5_8 x :=
  basis_iff check_480b70ef33e5_8 x
example : tests check_480b70ef33e5_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第四十一条（节选）　村（居）民在村庄规划区内进行住宅建设的，市城乡规划主管部门可以委托镇人民政府、街道办事处进行开工前的验线和竣工后的核实工作。
条件许可行为
-/
def check_480b70ef33e5_41 : Rule := ⟨.may, some "村（居）民在村庄规划区内进行住宅建设的", some "市城乡规划主管部门", "委托镇人民政府、街道办事处进行开工前的验线和竣工后的核实工作"⟩
theorem rule_480b70ef33e5_41 (x : Request) :
    basis check_480b70ef33e5_41 x = .allowed ↔ established check_480b70ef33e5_41 x :=
  basis_iff check_480b70ef33e5_41 x
example : tests check_480b70ef33e5_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第五十三条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_18b1a9e58074_53 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_18b1a9e58074_53 (x : Request) :
    basis check_18b1a9e58074_53 x = .allowed ↔ established check_18b1a9e58074_53 x :=
  basis_iff check_18b1a9e58074_53 x
example : tests check_18b1a9e58074_53 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《厦门市最低生活保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da3df1cdc
原文节选
第三十一条（节选）　当事人对区民政部门作出的不批准享受最低生活保障待遇或者减发、停发最低生活保障补助金的决定或者给予的行政处罚不服的，可以依法申请行政复议；
条件许可行为
-/
def check_1ae0a8d58382_31 : Rule := ⟨.may, some "当事人对区民政部门作出的不批准享受最低生活保障待遇或者减发、停发最低生活保障补助金的决定或者给予的行政处罚不服的", none, "依法申请行政复议"⟩
theorem rule_1ae0a8d58382_31 (x : Request) :
    basis check_1ae0a8d58382_31 x = .allowed ↔ established check_1ae0a8d58382_31 x :=
  basis_iff check_1ae0a8d58382_31 x
example : tests check_1ae0a8d58382_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《厦门市海域使用管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe6fb2661db
原文节选
第二十六条（节选）　当事人对具体行政行为不服的，可以依法申请复议或者提起诉讼。
条件许可行为
-/
def check_f2cb1e6fbf80_26 : Rule := ⟨.may, some "当事人对具体行政行为不服的", none, "依法申请复议或者提起诉讼"⟩
theorem rule_f2cb1e6fbf80_26 (x : Request) :
    basis check_f2cb1e6fbf80_26 x = .allowed ↔ established check_f2cb1e6fbf80_26 x :=
  basis_iff check_f2cb1e6fbf80_26 x
example : tests check_f2cb1e6fbf80_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《厦门市海洋生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1
原文节选
第三十七条（节选）　人民检察院在履行职责中发现污染海洋环境、破坏海洋生态行为的，可以告知行使海洋生态环境保护监督管理权的部门提起海洋生态环境损害赔偿诉讼。
条件许可行为
-/
def check_e3ad5a99602b_37 : Rule := ⟨.may, some "人民检察院在履行职责中发现污染海洋环境、破坏海洋生态行为的", none, "告知行使海洋生态环境保护监督管理权的部门提起海洋生态环境损害赔偿诉讼"⟩
theorem rule_e3ad5a99602b_37 (x : Request) :
    basis check_e3ad5a99602b_37 x = .allowed ↔ established check_e3ad5a99602b_37 x :=
  basis_iff check_e3ad5a99602b_37 x
example : tests check_e3ad5a99602b_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第五十五条（节选）　单位和个人有权通过电话、网络等形式举报生态环境违法行为。
主体权利行使
-/
def check_993539fdd7ec_55 : Rule := ⟨.right, none, some "单位和个人", "通过电话、网络等形式举报生态环境违法行为"⟩
theorem rule_993539fdd7ec_55 (x : Request) :
    basis check_993539fdd7ec_55 x = .entitled ↔ established check_993539fdd7ec_55 x :=
  basis_iff check_993539fdd7ec_55 x
example : tests check_993539fdd7ec_55 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《厦门市砂、石、土资源管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757337d966447e
原文节选
第二十条（节选）　当事人对行政机关或者城市管理行政执法部门不予批准、不予办理采矿许可证或者行政处罚决定等具体行政行为不服的，可以依法申请行政复议或者向人民法院起诉。
条件许可行为
-/
def check_ec0c86a69adf_20 : Rule := ⟨.may, some "当事人对行政机关或者城市管理行政执法部门不予批准、不予办理采矿许可证或者行政处罚决定等具体行政行为不服的", none, "依法申请行政复议或者向人民法院起诉"⟩
theorem rule_ec0c86a69adf_20 (x : Request) :
    basis check_ec0c86a69adf_20 x = .allowed ↔ established check_ec0c86a69adf_20 x :=
  basis_iff check_ec0c86a69adf_20 x
example : tests check_ec0c86a69adf_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第四十八条（节选）　申请人对有关部门的审核结论、分配结果以及其他具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_8714938a5e45_48 : Rule := ⟨.may, some "申请人对有关部门的审核结论、分配结果以及其他具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_8714938a5e45_48 (x : Request) :
    basis check_8714938a5e45_48 x = .allowed ↔ established check_8714938a5e45_48 x :=
  basis_iff check_8714938a5e45_48 x
example : tests check_8714938a5e45_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《厦门市风景名胜资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff5234a64e8
原文节选
第二十八条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_7f80dd1bf002_28 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_7f80dd1bf002_28 (x : Request) :
    basis check_7f80dd1bf002_28 x = .allowed ↔ established check_7f80dd1bf002_28 x :=
  basis_iff check_7f80dd1bf002_28 x
example : tests check_7f80dd1bf002_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《厦门老字号保护发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b5104454
原文节选
第十四条（节选）　市、区人民政府可以根据实际情况规划厦门老字号聚集区、商业街区或者商业网点。
主体许可行为
-/
def check_43d34c56fa59_14 : Rule := ⟨.may, none, some "市、区人民政府", "根据实际情况规划厦门老字号聚集区、商业街区或者商业网点"⟩
theorem rule_43d34c56fa59_14 (x : Request) :
    basis check_43d34c56fa59_14 x = .allowed ↔ established check_43d34c56fa59_14 x :=
  basis_iff check_43d34c56fa59_14 x
example : tests check_43d34c56fa59_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
