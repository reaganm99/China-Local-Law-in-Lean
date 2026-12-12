import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《延安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80b5d9df4865
原文节选
第七条（节选）　任何单位和个人有权劝阻、举报、投诉不依法、不文明养犬行为。
主体权利行使
-/
def check_72b2bba249e7_7 : Rule := ⟨.right, none, some "任何单位和个人", "劝阻、举报、投诉不依法、不文明养犬行为"⟩
theorem rule_72b2bba249e7_7 (x : Request) :
    basis check_72b2bba249e7_7 x = .entitled ↔ established check_72b2bba249e7_7 x :=
  basis_iff check_72b2bba249e7_7 x
example : tests check_72b2bba249e7_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《延安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80b5d9df4865
原文节选
第三十一条（节选）　检察机关可以督促具有监督管理职责的行政机关依法履行职责。
主体许可行为
-/
def check_72b2bba249e7_31 : Rule := ⟨.may, none, some "检察机关", "督促具有监督管理职责的行政机关依法履行职责"⟩
theorem rule_72b2bba249e7_31 (x : Request) :
    basis check_72b2bba249e7_31 x = .allowed ↔ established check_72b2bba249e7_31 x :=
  basis_iff check_72b2bba249e7_31 x
example : tests check_72b2bba249e7_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第十八条（节选）　磋商未达成一致的，可以向人民法院提起诉讼。
条件许可行为
-/
def check_9baf11b4df71_18 : Rule := ⟨.may, some "磋商未达成一致的", none, "向人民法院提起诉讼"⟩
theorem rule_9baf11b4df71_18 (x : Request) :
    basis check_9baf11b4df71_18 x = .allowed ↔ established check_9baf11b4df71_18 x :=
  basis_iff check_9baf11b4df71_18 x
example : tests check_9baf11b4df71_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第二十三条（节选）　原住居民、原使用人参与保护革命旧址的，市、县（市、区）人民政府可以给予适当补助。
条件许可行为
-/
def check_424ec1f04578_23 : Rule := ⟨.may, some "原住居民、原使用人参与保护革命旧址的", some "市、县（市、区）人民政府", "给予适当补助"⟩
theorem rule_424ec1f04578_23 (x : Request) :
    basis check_424ec1f04578_23 x = .allowed ↔ established check_424ec1f04578_23 x :=
  basis_iff check_424ec1f04578_23 x
example : tests check_424ec1f04578_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第二十九条（节选）　非国有革命旧址保护管理责任人承担修缮费用的，市、县（市、区）人民政府可以通过资金补助、税收优惠、奖励等措施予以鼓励和支持。
条件许可行为
-/
def check_424ec1f04578_29 : Rule := ⟨.may, some "非国有革命旧址保护管理责任人承担修缮费用的", some "市、县（市、区）人民政府", "通过资金补助、税收优惠、奖励等措施予以鼓励和支持"⟩
theorem rule_424ec1f04578_29 (x : Request) :
    basis check_424ec1f04578_29 x = .allowed ↔ established check_424ec1f04578_29 x :=
  basis_iff check_424ec1f04578_29 x
example : tests check_424ec1f04578_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第二十八条（节选）　志愿服务组织依照规定在公共场所开展志愿服务时，相关组织和个人可以提供便利。
条件许可行为
-/
def check_ba56def81081_28 : Rule := ⟨.may, some "志愿服务组织依照规定在公共场所开展志愿服务时", some "相关组织和个人", "提供便利"⟩
theorem rule_ba56def81081_28 (x : Request) :
    basis check_ba56def81081_28 x = .allowed ↔ established check_ba56def81081_28 x :=
  basis_iff check_ba56def81081_28 x
example : tests check_ba56def81081_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第四十一条（节选）　单位和个人可以对不文明行为进行劝阻或者向有关部门投诉和举报。
主体许可行为
-/
def check_ba56def81081_41 : Rule := ⟨.may, none, some "单位和个人", "对不文明行为进行劝阻或者向有关部门投诉和举报"⟩
theorem rule_ba56def81081_41 (x : Request) :
    basis check_ba56def81081_41 x = .allowed ↔ established check_ba56def81081_41 x :=
  basis_iff check_ba56def81081_41 x
example : tests check_ba56def81081_41 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《延安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348c7d2f15998
原文节选
第六条（节选）　任何单位和个人发现海绵城市建设工程存在安全隐患和质量缺陷时，有权依法向相关部门投诉、举报。
条件权利行使
-/
def check_4c81fa3ef5d0_6 : Rule := ⟨.right, some "任何单位和个人发现海绵城市建设工程存在安全隐患和质量缺陷时", none, "依法向相关部门投诉、举报"⟩
theorem rule_4c81fa3ef5d0_6 (x : Request) :
    basis check_4c81fa3ef5d0_6 x = .entitled ↔ established check_4c81fa3ef5d0_6 x :=
  basis_iff check_4c81fa3ef5d0_6 x
example : tests check_4c81fa3ef5d0_6 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文节选
第七条（节选）　其他相关部门可以对其工作领域内的非物质文化遗产进行调查。
主体许可行为
-/
def check_1a8d9de1585a_7 : Rule := ⟨.may, none, some "其他相关部门", "对其工作领域内的非物质文化遗产进行调查"⟩
theorem rule_1a8d9de1585a_7 (x : Request) :
    basis check_1a8d9de1585a_7 x = .allowed ↔ established check_1a8d9de1585a_7 x :=
  basis_iff check_1a8d9de1585a_7 x
example : tests check_1a8d9de1585a_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文节选
第三十六条（节选）　有条件的学校可以将非物质文化遗产代表性项目开发为校本教材。
主体许可行为
-/
def check_1a8d9de1585a_36 : Rule := ⟨.may, none, some "有条件的学校", "将非物质文化遗产代表性项目开发为校本教材"⟩
theorem rule_1a8d9de1585a_36 (x : Request) :
    basis check_1a8d9de1585a_36 x = .allowed ↔ established check_1a8d9de1585a_36 x :=
  basis_iff check_1a8d9de1585a_36 x
example : tests check_1a8d9de1585a_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
