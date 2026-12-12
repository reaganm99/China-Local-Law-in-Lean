import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《潮州市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9bec538c8
原文节选
第七条（节选）　任何单位和个人有权对侵占或者破坏古茶树的行为进行投诉和举报。
主体权利行使
-/
def check_c1244ccf90f3_7 : Rule := ⟨.right, none, some "任何单位和个人", "对侵占或者破坏古茶树的行为进行投诉和举报"⟩
theorem rule_c1244ccf90f3_7 (x : Request) :
    basis check_c1244ccf90f3_7 x = .entitled ↔ established check_c1244ccf90f3_7 x :=
  basis_iff check_c1244ccf90f3_7 x
example : tests check_c1244ccf90f3_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《潮州市工艺美术保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957ed8c03676
原文节选
第七条（节选）　确有必要的，可以提请市人民政府授予称号、颁发证书。
条件许可行为
-/
def check_bf899bf67042_7 : Rule := ⟨.may, some "确有必要的", none, "提请市人民政府授予称号、颁发证书"⟩
theorem rule_bf899bf67042_7 (x : Request) :
    basis check_bf899bf67042_7 x = .allowed ↔ established check_bf899bf67042_7 x :=
  basis_iff check_bf899bf67042_7 x
example : tests check_bf899bf67042_7 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《潮州市工艺美术保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957ed8c03676
原文节选
第十五条（节选）　所在地县（区）以上人民政府以及所在单位可以予以授艺补贴。
主体许可行为
-/
def check_bf899bf67042_15 : Rule := ⟨.may, none, some "所在地县（区）以上人民政府以及所在单位", "予以授艺补贴"⟩
theorem rule_bf899bf67042_15 (x : Request) :
    basis check_bf899bf67042_15 x = .allowed ↔ established check_bf899bf67042_15 x :=
  basis_iff check_bf899bf67042_15 x
example : tests check_bf899bf67042_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《潮州市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde4a8dbb6618
原文节选
第十八条（节选）　本市辖区内的高等学校、职业学校可以将学生参与志愿服务活动纳入实践学分管理。
主体许可行为
-/
def check_5a4520f509c9_18 : Rule := ⟨.may, none, some "本市辖区内的高等学校、职业学校", "将学生参与志愿服务活动纳入实践学分管理"⟩
theorem rule_5a4520f509c9_18 (x : Request) :
    basis check_5a4520f509c9_18 x = .allowed ↔ established check_5a4520f509c9_18 x :=
  basis_iff check_5a4520f509c9_18 x
example : tests check_5a4520f509c9_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第三十二条（节选）　单位和个人发现流浪、乞讨及走失人员的，可以采取告知、引导、护送等方式帮助其向救助管理机构求助。
条件许可行为
-/
def check_2b4f352f131a_32 : Rule := ⟨.may, some "单位和个人发现流浪、乞讨及走失人员的", none, "采取告知、引导、护送等方式帮助其向救助管理机构求助"⟩
theorem rule_2b4f352f131a_32 (x : Request) :
    basis check_2b4f352f131a_32 x = .allowed ↔ established check_2b4f352f131a_32 x :=
  basis_iff check_2b4f352f131a_32 x
example : tests check_2b4f352f131a_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第三十条（节选）　本市国家机关、企业事业单位和其他组织可以定期开展文明行为志愿服务实践活动。
主体许可行为
-/
def check_16a035487d98_30 : Rule := ⟨.may, none, some "本市国家机关、企业事业单位和其他组织", "定期开展文明行为志愿服务实践活动"⟩
theorem rule_16a035487d98_30 (x : Request) :
    basis check_16a035487d98_30 x = .allowed ↔ established check_16a035487d98_30 x :=
  basis_iff check_16a035487d98_30 x
example : tests check_16a035487d98_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第四十一条（节选）　当事人自愿参加志愿者组织、助残、助医、维持道路交通、社会治安公共秩序等社会服务的，可以依法从轻或者减轻行政处罚；
条件许可行为
-/
def check_16a035487d98_41 : Rule := ⟨.may, some "当事人自愿参加志愿者组织、助残、助医、维持道路交通、社会治安公共秩序等社会服务的", none, "依法从轻或者减轻行政处罚"⟩
theorem rule_16a035487d98_41 (x : Request) :
    basis check_16a035487d98_41 x = .allowed ↔ established check_16a035487d98_41 x :=
  basis_iff check_16a035487d98_41 x
example : tests check_16a035487d98_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《潮州市生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cf511473b45
原文节选
第八条（节选）　任何单位和个人有权对破坏生物多样性的行为进行投诉和举报。
主体权利行使
-/
def check_6de722df97af_8 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏生物多样性的行为进行投诉和举报"⟩
theorem rule_6de722df97af_8 (x : Request) :
    basis check_6de722df97af_8 x = .entitled ↔ established check_6de722df97af_8 x :=
  basis_iff check_6de722df97af_8 x
example : tests check_6de722df97af_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文节选
第三十六条（节选）　交通运输、文化和旅游、自然资源等主管部门制作辖区地图、开发公众服务平台、建设公共交通站台、设置旅游交通标志和设施标牌时，可以包含红色文化资源相关内容。
条件许可行为
-/
def check_c27a8ab3f674_36 : Rule := ⟨.may, some "交通运输、文化和旅游、自然资源等主管部门制作辖区地图、开发公众服务平台、建设公共交通站台、设置旅游交通标志和设施标牌时", none, "包含红色文化资源相关内容"⟩
theorem rule_c27a8ab3f674_36 (x : Request) :
    basis check_c27a8ab3f674_36 x = .allowed ↔ established check_c27a8ab3f674_36 x :=
  basis_iff check_c27a8ab3f674_36 x
example : tests check_c27a8ab3f674_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《潮州市黄冈河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be02e630a3242
原文节选
第十四条（节选）　对生态环境主管部门或其他负有生态环境监督管理职责的部门及其工作人员不依法履行职责的，有权向其上级机关或者监察机关举报。
条件权利行使
-/
def check_e2c06bf84c40_14 : Rule := ⟨.right, some "对生态环境主管部门或其他负有生态环境监督管理职责的部门及其工作人员不依法履行职责的", none, "向其上级机关或者监察机关举报"⟩
theorem rule_e2c06bf84c40_14 (x : Request) :
    basis check_e2c06bf84c40_14 x = .entitled ↔ established check_e2c06bf84c40_14 x :=
  basis_iff check_e2c06bf84c40_14 x
example : tests check_e2c06bf84c40_14 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
