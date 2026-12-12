import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第三十七条（节选）　采取按时计费的，可以根据道路交通状况实行短时免费停车和累进制收费方式。
条件许可行为
-/
def check_ba7e7447f6be_37 : Rule := ⟨.may, some "采取按时计费的", none, "根据道路交通状况实行短时免费停车和累进制收费方式"⟩
theorem rule_ba7e7447f6be_37 (x : Request) :
    basis check_ba7e7447f6be_37 x = .allowed ↔ established check_ba7e7447f6be_37 x :=
  basis_iff check_ba7e7447f6be_37 x
example : tests check_ba7e7447f6be_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贺州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbdaabbe00ddd
原文节选
第五条（节选）　村（居）民委员会、业主委员会可以依法推动将养犬行为规范纳入村规民约、居民公约、管理规约。
主体许可行为
-/
def check_70207eab974d_5 : Rule := ⟨.may, none, some "村（居）民委员会、业主委员会", "依法推动将养犬行为规范纳入村规民约、居民公约、管理规约"⟩
theorem rule_70207eab974d_5 (x : Request) :
    basis check_70207eab974d_5 x = .allowed ↔ established check_70207eab974d_5 x :=
  basis_iff check_70207eab974d_5 x
example : tests check_70207eab974d_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文节选
第九条（节选）　任何单位和个人有权对损毁、侵占、偷盗和破坏地下管线等违法行为进行制止和投诉举报。
主体权利行使
-/
def check_aff1c7d77bbf_9 : Rule := ⟨.right, none, some "任何单位和个人", "对损毁、侵占、偷盗和破坏地下管线等违法行为进行制止和投诉举报"⟩
theorem rule_aff1c7d77bbf_9 (x : Request) :
    basis check_aff1c7d77bbf_9 x = .entitled ↔ established check_aff1c7d77bbf_9 x :=
  basis_iff check_aff1c7d77bbf_9 x
example : tests check_aff1c7d77bbf_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第三十七条（节选）　常务委员会可以要求有关机关、组织派人介绍情况。
主体许可行为
-/
def check_89df44f09412_37 : Rule := ⟨.may, none, some "常务委员会", "要求有关机关、组织派人介绍情况"⟩
theorem rule_89df44f09412_37 (x : Request) :
    basis check_89df44f09412_37 x = .allowed ↔ established check_89df44f09412_37 x :=
  basis_iff check_89df44f09412_37 x
example : tests check_89df44f09412_37 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第六十五条（节选）　地方性法规实施后，有关的专门委员会、常务委员会有关工作机构可以组织对地方性法规或者地方性法规中的有关规定设定的科学性、可操作性以及有效性等方面进行立法后评估。
条件许可行为
-/
def check_89df44f09412_65 : Rule := ⟨.may, some "地方性法规实施后", some "有关的专门委员会、常务委员会有关工作机构", "组织对地方性法规或者地方性法规中的有关规定设定的科学性、可操作性以及有效性等方面进行立法后评估"⟩
theorem rule_89df44f09412_65 (x : Request) :
    basis check_89df44f09412_65 x = .allowed ↔ established check_89df44f09412_65 x :=
  basis_iff check_89df44f09412_65 x
example : tests check_89df44f09412_65 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贺州市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f09ab1870bc6
原文节选
第十二条（节选）　任何组织和个人有权投诉、举报违法建设。
主体权利行使
-/
def check_feb7e2f8412a_12 : Rule := ⟨.right, none, some "任何组织和个人", "投诉、举报违法建设"⟩
theorem rule_feb7e2f8412a_12 (x : Request) :
    basis check_feb7e2f8412a_12 x = .entitled ↔ established check_feb7e2f8412a_12 x :=
  basis_iff check_feb7e2f8412a_12 x
example : tests check_feb7e2f8412a_12 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贺州市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f09ab1870bc6
原文节选
第十五条（节选）　当事人拒不停止建设、逾期不恢复原状的，违法建设所在地市、县（区）人民政府可以责成防控查处机关依法采取查封施工现场、强制拆除等措施。
条件许可行为
-/
def check_feb7e2f8412a_15 : Rule := ⟨.may, some "当事人拒不停止建设、逾期不恢复原状的", some "违法建设所在地市、县（区）人民政府", "责成防控查处机关依法采取查封施工现场、强制拆除等措施"⟩
theorem rule_feb7e2f8412a_15 (x : Request) :
    basis check_feb7e2f8412a_15 x = .allowed ↔ established check_feb7e2f8412a_15 x :=
  basis_iff check_feb7e2f8412a_15 x
example : tests check_feb7e2f8412a_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
