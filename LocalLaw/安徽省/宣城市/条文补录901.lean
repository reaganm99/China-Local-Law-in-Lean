import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《宣城市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef
原文节选
第二十六条（节选）　传统村落内的传统建筑、房屋用地属宅基地的，可以依法流转；
条件许可行为
-/
def check_e9ff96859dd0_26 : Rule := ⟨.may, some "传统村落内的传统建筑、房屋用地属宅基地的", none, "依法流转"⟩
theorem rule_e9ff96859dd0_26 (x : Request) :
    basis check_e9ff96859dd0_26 x = .allowed ↔ established check_e9ff96859dd0_26 x :=
  basis_iff check_e9ff96859dd0_26 x
example : tests check_e9ff96859dd0_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文节选
第三十八条（节选）　逾期不交纳的，物业服务企业可以依约定申请仲裁、依法提起诉讼。
条件许可行为
-/
def check_dab41733de86_38 : Rule := ⟨.may, some "逾期不交纳的", some "物业服务企业", "依约定申请仲裁、依法提起诉讼"⟩
theorem rule_dab41733de86_38 (x : Request) :
    basis check_dab41733de86_38 x = .allowed ↔ established check_dab41733de86_38 x :=
  basis_iff check_dab41733de86_38 x
example : tests check_dab41733de86_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第四十四条（节选）　市城市管理部门可以承担跨区域和重大复杂违法案件的查处。
主体许可行为
-/
def check_48202f8019e7_44 : Rule := ⟨.may, none, some "市城市管理部门", "承担跨区域和重大复杂违法案件的查处"⟩
theorem rule_48202f8019e7_44 (x : Request) :
    basis check_48202f8019e7_44 x = .allowed ↔ established check_48202f8019e7_44 x :=
  basis_iff check_48202f8019e7_44 x
example : tests check_48202f8019e7_44 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第四十五条（节选）　采取直接、留置、邮寄、委托、转交等方式无法送达的，可以通过当地报纸等方式公告送达。
条件许可行为
-/
def check_48202f8019e7_45 : Rule := ⟨.may, some "采取直接、留置、邮寄、委托、转交等方式无法送达的", none, "通过当地报纸等方式公告送达"⟩
theorem rule_48202f8019e7_45 (x : Request) :
    basis check_48202f8019e7_45 x = .allowed ↔ established check_48202f8019e7_45 x :=
  basis_iff check_48202f8019e7_45 x
example : tests check_48202f8019e7_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第五十一条（节选）　公民、法人或者其他组织认为城市管理部门及其工作人员的行政行为侵犯其合法权益的，有权依法申请行政复议、提起行政诉讼或者请求国家赔偿。
条件权利行使
-/
def check_48202f8019e7_51 : Rule := ⟨.right, some "公民、法人或者其他组织认为城市管理部门及其工作人员的行政行为侵犯其合法权益的", none, "依法申请行政复议、提起行政诉讼或者请求国家赔偿"⟩
theorem rule_48202f8019e7_51 (x : Request) :
    basis check_48202f8019e7_51 x = .entitled ↔ established check_48202f8019e7_51 x :=
  basis_iff check_48202f8019e7_51 x
example : tests check_48202f8019e7_51 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宣城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560dd979f3f61
原文节选
第十条（节选）　不能亲自照料的，可以按照老年人的意愿委托他人或者养老机构等照料。
条件许可行为
-/
def check_045075261cb0_10 : Rule := ⟨.may, some "不能亲自照料的", none, "按照老年人的意愿委托他人或者养老机构等照料"⟩
theorem rule_045075261cb0_10 (x : Request) :
    basis check_045075261cb0_10 x = .allowed ↔ established check_045075261cb0_10 x :=
  basis_iff check_045075261cb0_10 x
example : tests check_045075261cb0_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宣城市民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b2251dc65e0
原文节选
第十一条（节选）　市、县（市、区）人民政府可以将民宿纳入文化和旅游消费惠民、会展节庆活动内容范围；
主体许可行为
-/
def check_ceaa559ef4f6_11 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", "将民宿纳入文化和旅游消费惠民、会展节庆活动内容范围"⟩
theorem rule_ceaa559ef4f6_11 (x : Request) :
    basis check_ceaa559ef4f6_11 x = .allowed ↔ established check_ceaa559ef4f6_11 x :=
  basis_iff check_ceaa559ef4f6_11 x
example : tests check_ceaa559ef4f6_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宣城市民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b2251dc65e0
原文节选
第十四条（节选）　农村集体经济组织可以依法通过出让、出租等方式将集体经营性建设用地交由单位或者个人用于发展民宿。
主体许可行为
-/
def check_ceaa559ef4f6_14 : Rule := ⟨.may, none, some "农村集体经济组织", "依法通过出让、出租等方式将集体经营性建设用地交由单位或者个人用于发展民宿"⟩
theorem rule_ceaa559ef4f6_14 (x : Request) :
    basis check_ceaa559ef4f6_14 x = .allowed ↔ established check_ceaa559ef4f6_14 x :=
  basis_iff check_ceaa559ef4f6_14 x
example : tests check_ceaa559ef4f6_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宣城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba08333c74eed
原文节选
第十六条（节选）　电梯使用单位不具备自行检测能力的，可以委托经依法核准的检验、检测机构开展检测。
条件许可行为
-/
def check_4bb4480c8135_16 : Rule := ⟨.may, some "电梯使用单位不具备自行检测能力的", none, "委托经依法核准的检验、检测机构开展检测"⟩
theorem rule_4bb4480c8135_16 (x : Request) :
    basis check_4bb4480c8135_16 x = .allowed ↔ established check_4bb4480c8135_16 x :=
  basis_iff check_4bb4480c8135_16 x
example : tests check_4bb4480c8135_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宣纸保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01632382915e41b8
原文节选
第十八条（节选）　泾县人民政府可以委托有关行业协会办理宣纸专业技术职称和荣誉称号的申报、推荐等相关事项。
主体许可行为
-/
def check_408092141103_18 : Rule := ⟨.may, none, some "泾县人民政府", "委托有关行业协会办理宣纸专业技术职称和荣誉称号的申报、推荐等相关事项"⟩
theorem rule_408092141103_18 (x : Request) :
    basis check_408092141103_18 x = .allowed ↔ established check_408092141103_18 x :=
  basis_iff check_408092141103_18 x
example : tests check_408092141103_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
