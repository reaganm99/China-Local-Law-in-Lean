import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《吕梁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8
原文节选
第四十三条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以适时组织对有关法规或者法规中有关规定进行立法后评估。
主体许可行为
-/
def check_d5f91d80b5c7_43 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会工作机构", "适时组织对有关法规或者法规中有关规定进行立法后评估"⟩
theorem rule_d5f91d80b5c7_43 (x : Request) :
    basis check_d5f91d80b5c7_43 x = .allowed ↔ established check_d5f91d80b5c7_43 x :=
  basis_iff check_d5f91d80b5c7_43 x
example : tests check_d5f91d80b5c7_43 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第四十七条（节选）　车位（库）有空余的，可以临时出租给本区域外的单位或者个人。
条件许可行为
-/
def check_704841aea4cf_47 : Rule := ⟨.may, some "车位（库）有空余的", none, "临时出租给本区域外的单位或者个人"⟩
theorem rule_704841aea4cf_47 (x : Request) :
    basis check_704841aea4cf_47 x = .allowed ↔ established check_704841aea4cf_47 x :=
  basis_iff check_704841aea4cf_47 x
example : tests check_704841aea4cf_47 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吕梁市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ce922143eb5
原文节选
第十七条（节选）　不停止建设的或者逾期不拆除、回填的，市、县（市、区）人民政府可以责成有关部门采取查封施工现场、强制拆除等行政强制措施。
条件许可行为
-/
def check_100b8614b602_17 : Rule := ⟨.may, some "不停止建设的或者逾期不拆除、回填的", some "市、县（市、区）人民政府", "责成有关部门采取查封施工现场、强制拆除等行政强制措施"⟩
theorem rule_100b8614b602_17 (x : Request) :
    basis check_100b8614b602_17 x = .allowed ↔ established check_100b8614b602_17 x :=
  basis_iff check_100b8614b602_17 x
example : tests check_100b8614b602_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吕梁市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ce922143eb5
原文节选
第十八条（节选）　拒不拆除的，市、县（市、区）人民政府可以责成有关部门依法采取强制拆除措施。
条件许可行为
-/
def check_100b8614b602_18 : Rule := ⟨.may, some "拒不拆除的", some "市、县（市、区）人民政府", "责成有关部门依法采取强制拆除措施"⟩
theorem rule_100b8614b602_18 (x : Request) :
    basis check_100b8614b602_18 x = .allowed ↔ established check_100b8614b602_18 x :=
  basis_iff check_100b8614b602_18 x
example : tests check_100b8614b602_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第三十八条（节选）　不听劝阻或者制止无效的，可以暂停提供服务或者将其劝离。
条件许可行为
-/
def check_bc072e6bf9dd_38 : Rule := ⟨.may, some "不听劝阻或者制止无效的", none, "暂停提供服务或者将其劝离"⟩
theorem rule_bc072e6bf9dd_38 (x : Request) :
    basis check_bc072e6bf9dd_38 x = .allowed ↔ established check_bc072e6bf9dd_38 x :=
  basis_iff check_bc072e6bf9dd_38 x
example : tests check_bc072e6bf9dd_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
