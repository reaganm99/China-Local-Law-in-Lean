import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
原文节选
第二十七条（节选）　传统村落的村民可以以其所有的传统建筑、房屋、资金等入股的方式参与传统村落保护和利用。
主体许可行为
-/
def check_ef7065c37e97_27 : Rule := ⟨.may, none, some "传统村落的村民", "以其所有的传统建筑、房屋、资金等入股的方式参与传统村落保护和利用"⟩
theorem rule_ef7065c37e97_27 (x : Request) :
    basis check_ef7065c37e97_27 x = .allowed ↔ established check_ef7065c37e97_27 x :=
  basis_iff check_ef7065c37e97_27 x
example : tests check_ef7065c37e97_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
原文节选
第二十九条（节选）　传统建筑的所有人或者使用人自筹资金修缮传统建筑的，市、县（区）人民政府可以给予财政补助、贷款贴息、奖励。
条件许可行为
-/
def check_ef7065c37e97_29 : Rule := ⟨.may, some "传统建筑的所有人或者使用人自筹资金修缮传统建筑的", some "市、县（区）人民政府", "给予财政补助、贷款贴息、奖励"⟩
theorem rule_ef7065c37e97_29 (x : Request) :
    basis check_ef7065c37e97_29 x = .allowed ↔ established check_ef7065c37e97_29 x :=
  basis_iff check_ef7065c37e97_29 x
example : tests check_ef7065c37e97_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文节选
第十五条（节选）　业主委员会换届的，可以聘请专业机构对业主共有收益、业主委员会工作经费等进行审计。
条件许可行为
-/
def check_f56bef3f9b7c_15 : Rule := ⟨.may, some "业主委员会换届的", none, "聘请专业机构对业主共有收益、业主委员会工作经费等进行审计"⟩
theorem rule_f56bef3f9b7c_15 (x : Request) :
    basis check_f56bef3f9b7c_15 x = .allowed ↔ established check_f56bef3f9b7c_15 x :=
  basis_iff check_f56bef3f9b7c_15 x
example : tests check_f56bef3f9b7c_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
原文节选
第三十五条（节选）　逾期不清理的，可以依法代履行。
条件许可行为
-/
def check_37343e54f7f2_35 : Rule := ⟨.may, some "逾期不清理的", none, "依法代履行"⟩
theorem rule_37343e54f7f2_35 (x : Request) :
    basis check_37343e54f7f2_35 x = .allowed ↔ established check_37343e54f7f2_35 x :=
  basis_iff check_37343e54f7f2_35 x
example : tests check_37343e54f7f2_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
原文节选
第七条（节选）　参与城市绿化建设和养护的，可以享有一定期限的冠名权等权益。
条件许可行为
-/
def check_413eaeab29a8_7 : Rule := ⟨.may, some "参与城市绿化建设和养护的", none, "享有一定期限的冠名权等权益"⟩
theorem rule_413eaeab29a8_7 (x : Request) :
    basis check_413eaeab29a8_7 x = .allowed ↔ established check_413eaeab29a8_7 x :=
  basis_iff check_413eaeab29a8_7 x
example : tests check_413eaeab29a8_7 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《信阳市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9
原文节选
第二十五条（节选）　国有博物馆、档案馆、纪念馆、陈列馆、图书馆和其他收藏单位可以对红色资源进行征集、收购。
主体许可行为
-/
def check_9d14e8868137_25 : Rule := ⟨.may, none, some "国有博物馆、档案馆、纪念馆、陈列馆、图书馆和其他收藏单位", "对红色资源进行征集、收购"⟩
theorem rule_9d14e8868137_25 (x : Request) :
    basis check_9d14e8868137_25 x = .allowed ↔ established check_9d14e8868137_25 x :=
  basis_iff check_9d14e8868137_25 x
example : tests check_9d14e8868137_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
