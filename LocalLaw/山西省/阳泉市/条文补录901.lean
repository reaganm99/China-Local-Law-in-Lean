import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第二十六条（节选）　代表可以对法规草案中的有关问题进行调研。
主体许可行为
-/
def check_88a1a68cbcbc_26 : Rule := ⟨.may, none, some "代表", "对法规草案中的有关问题进行调研"⟩
theorem rule_88a1a68cbcbc_26 (x : Request) :
    basis check_88a1a68cbcbc_26 x = .allowed ↔ established check_88a1a68cbcbc_26 x :=
  basis_iff check_88a1a68cbcbc_26 x
example : tests check_88a1a68cbcbc_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第六十六条（节选）　市人民代表大会常务委员会有权撤销市人民政府制定的不适当的规章。
主体权利行使
-/
def check_88a1a68cbcbc_66 : Rule := ⟨.right, none, some "市人民代表大会常务委员会", "撤销市人民政府制定的不适当的规章"⟩
theorem rule_88a1a68cbcbc_66 (x : Request) :
    basis check_88a1a68cbcbc_66 x = .entitled ↔ established check_88a1a68cbcbc_66 x :=
  basis_iff check_88a1a68cbcbc_66 x
example : tests check_88a1a68cbcbc_66 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《阳泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d
原文节选
第三十二条（节选）　任何单位和个人有权对不文明行为进行劝阻、举报和投诉。
主体权利行使
-/
def check_4a9ba984cbda_32 : Rule := ⟨.right, none, some "任何单位和个人", "对不文明行为进行劝阻、举报和投诉"⟩
theorem rule_4a9ba984cbda_32 (x : Request) :
    basis check_4a9ba984cbda_32 x = .entitled ↔ established check_4a9ba984cbda_32 x :=
  basis_iff check_4a9ba984cbda_32 x
example : tests check_4a9ba984cbda_32 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《阳泉市智能网联汽车管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce7f027466b2
原文节选
第九条（节选）　临时行驶车号牌有效期届满的，可以重新申领新的临时行驶车号牌。
条件许可行为
-/
def check_682d85304e29_9 : Rule := ⟨.may, some "临时行驶车号牌有效期届满的", none, "重新申领新的临时行驶车号牌"⟩
theorem rule_682d85304e29_9 (x : Request) :
    basis check_682d85304e29_9 x = .allowed ↔ established check_682d85304e29_9 x :=
  basis_iff check_682d85304e29_9 x
example : tests check_682d85304e29_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《阳泉市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819e841e1efa
原文节选
第十二条（节选）　生态环境主管部门可以在机动车集中停放地、维修地对在用机动车大气污染物排放状况进行监督抽测。
主体许可行为
-/
def check_206f65518703_12 : Rule := ⟨.may, none, some "生态环境主管部门", "在机动车集中停放地、维修地对在用机动车大气污染物排放状况进行监督抽测"⟩
theorem rule_206f65518703_12 (x : Request) :
    basis check_206f65518703_12 x = .allowed ↔ established check_206f65518703_12 x :=
  basis_iff check_206f65518703_12 x
example : tests check_206f65518703_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文节选
第九条（节选）　任何单位或者个人有权对物业管理违法行为进行投诉举报。
主体权利行使
-/
def check_464a96bedbd1_9 : Rule := ⟨.right, none, some "任何单位或者个人", "对物业管理违法行为进行投诉举报"⟩
theorem rule_464a96bedbd1_9 (x : Request) :
    basis check_464a96bedbd1_9 x = .entitled ↔ established check_464a96bedbd1_9 x :=
  basis_iff check_464a96bedbd1_9 x
example : tests check_464a96bedbd1_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文节选
第十四条（节选）　业主委员会不履行或者怠于履行职责的，业主可以请求物业所在地街道办事处或者乡（镇）人民政府责令业主委员会限期召开；
条件许可行为
-/
def check_464a96bedbd1_14 : Rule := ⟨.may, some "业主委员会不履行或者怠于履行职责的", some "业主", "请求物业所在地街道办事处或者乡（镇）人民政府责令业主委员会限期召开"⟩
theorem rule_464a96bedbd1_14 (x : Request) :
    basis check_464a96bedbd1_14 x = .allowed ↔ established check_464a96bedbd1_14 x :=
  basis_iff check_464a96bedbd1_14 x
example : tests check_464a96bedbd1_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文节选
第五十条（节选）　物业服务人可以有偿为业主提供维修、更新和改造服务。
主体许可行为
-/
def check_464a96bedbd1_50 : Rule := ⟨.may, none, some "物业服务人", "有偿为业主提供维修、更新和改造服务"⟩
theorem rule_464a96bedbd1_50 (x : Request) :
    basis check_464a96bedbd1_50 x = .allowed ↔ established check_464a96bedbd1_50 x :=
  basis_iff check_464a96bedbd1_50 x
example : tests check_464a96bedbd1_50 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《阳泉市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4e7cd79d6b46
原文节选
第七条（节选）　任何组织和个人有权对损毁、侵占、破坏、污损红色文化资源的行为和以歪曲、贬损、丑化等方式利用红色文化资源的行为进行劝阻、举报。
主体权利行使
-/
def check_c71f2b232db9_7 : Rule := ⟨.right, none, some "任何组织和个人", "对损毁、侵占、破坏、污损红色文化资源的行为和以歪曲、贬损、丑化等方式利用红色文化资源的行为进行劝阻、举报"⟩
theorem rule_c71f2b232db9_7 (x : Request) :
    basis check_c71f2b232db9_7 x = .entitled ↔ established check_c71f2b232db9_7 x :=
  basis_iff check_c71f2b232db9_7 x
example : tests check_c71f2b232db9_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《阳泉市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4e7cd79d6b46
原文节选
第十六条（节选）　保护责任人养护、修缮能力不足的，可以向市、县（区）人民政府申请支持。
条件许可行为
-/
def check_c71f2b232db9_16 : Rule := ⟨.may, some "保护责任人养护、修缮能力不足的", none, "向市、县（区）人民政府申请支持"⟩
theorem rule_c71f2b232db9_16 (x : Request) :
    basis check_c71f2b232db9_16 x = .allowed ↔ established check_c71f2b232db9_16 x :=
  basis_iff check_c71f2b232db9_16 x
example : tests check_c71f2b232db9_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《阳泉市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e
原文节选
第二十八条（节选）　热用户拒不缴纳热费及违约金的，供热企业可以根据供用热合同约定停止供热。
条件许可行为
-/
def check_574e8e95fe28_28 : Rule := ⟨.may, some "热用户拒不缴纳热费及违约金的", some "供热企业", "根据供用热合同约定停止供热"⟩
theorem rule_574e8e95fe28_28 (x : Request) :
    basis check_574e8e95fe28_28 x = .allowed ↔ established check_574e8e95fe28_28 x :=
  basis_iff check_574e8e95fe28_28 x
example : tests check_574e8e95fe28_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《阳泉市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1819381391f60
原文节选
第七条（节选）　市、县（区）人民政府其他有关部门可以对其工作领域内的非物质文化遗产进行调查。
主体许可行为
-/
def check_3fc70492ab2d_7 : Rule := ⟨.may, none, some "市、县（区）人民政府其他有关部门", "对其工作领域内的非物质文化遗产进行调查"⟩
theorem rule_3fc70492ab2d_7 (x : Request) :
    basis check_3fc70492ab2d_7 x = .allowed ↔ established check_3fc70492ab2d_7 x :=
  basis_iff check_3fc70492ab2d_7 x
example : tests check_3fc70492ab2d_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
