import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《青岛市专利保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288686363e1a
原文节选
第十六条（节选）　侵权人期满不起诉又不停止侵权行为的,市专利管理部门可以申请人民法院强制执行。
主体许可行为
-/
def check_46af0c27b3cf_16 : Rule := ⟨.may, none, some "侵权人期满不起诉又不停止侵权行为的,市专利管理部门", "申请人民法院强制执行"⟩
theorem rule_46af0c27b3cf_16 (x : Request) :
    basis check_46af0c27b3cf_16 x = .allowed ↔ established check_46af0c27b3cf_16 x :=
  basis_iff check_46af0c27b3cf_16 x
example : tests check_46af0c27b3cf_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市专利保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288686363e1a
原文节选
第二十二条（节选）　市专利管理部门在调查处理许诺销售中的专利违法行为以及因许诺销售行为引起的专利侵权纠纷时，可以依法登记保存或者查封、扣押当事人的相关物品。
条件许可行为
-/
def check_46af0c27b3cf_22 : Rule := ⟨.may, some "市专利管理部门在调查处理许诺销售中的专利违法行为以及因许诺销售行为引起的专利侵权纠纷时", none, "依法登记保存或者查封、扣押当事人的相关物品"⟩
theorem rule_46af0c27b3cf_22 (x : Request) :
    basis check_46af0c27b3cf_22 x = .allowed ↔ established check_46af0c27b3cf_22 x :=
  basis_iff check_46af0c27b3cf_22 x
example : tests check_46af0c27b3cf_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284682eb05a0
原文节选
第七条（节选）　个体工商户和私营企业可以依法取得土地使用权,其使用土地与国有、集体企业平等对待。
主体许可行为
-/
def check_f5bed2c6b44f_7 : Rule := ⟨.may, none, some "个体工商户和私营企业", "依法取得土地使用权,其使用土地与国有、集体企业平等对待"⟩
theorem rule_f5bed2c6b44f_7 (x : Request) :
    basis check_f5bed2c6b44f_7 x = .allowed ↔ established check_f5bed2c6b44f_7 x :=
  basis_iff check_f5bed2c6b44f_7 x
example : tests check_f5bed2c6b44f_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284682eb05a0
原文节选
第十条（节选）　私营企业可以按照规定兼并国有、集体企业或其他企业。
主体许可行为
-/
def check_f5bed2c6b44f_10 : Rule := ⟨.may, none, some "私营企业", "按照规定兼并国有、集体企业或其他企业"⟩
theorem rule_f5bed2c6b44f_10 (x : Request) :
    basis check_f5bed2c6b44f_10 x = .allowed ↔ established check_f5bed2c6b44f_10 x :=
  basis_iff check_f5bed2c6b44f_10 x
example : tests check_f5bed2c6b44f_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284682eb05a0
原文节选
第十六条（节选）　个体工商户和私营企业可以按照有关规定享受税收方面的优惠政策。
主体许可行为
-/
def check_f5bed2c6b44f_16 : Rule := ⟨.may, none, some "个体工商户和私营企业", "按照有关规定享受税收方面的优惠政策"⟩
theorem rule_f5bed2c6b44f_16 (x : Request) :
    basis check_f5bed2c6b44f_16 x = .allowed ↔ established check_f5bed2c6b44f_16 x :=
  basis_iff check_f5bed2c6b44f_16 x
example : tests check_f5bed2c6b44f_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284682eb05a0
原文节选
第十九条（节选）　个体工商户和私营企业可以按照有关规定,向科技行政主管部门申报科研、技术创新项目的立项和科技成果的鉴定、奖励。
主体许可行为
-/
def check_f5bed2c6b44f_19 : Rule := ⟨.may, none, some "个体工商户和私营企业", "按照有关规定,向科技行政主管部门申报科研、技术创新项目的立项和科技成果的鉴定、奖励"⟩
theorem rule_f5bed2c6b44f_19 (x : Request) :
    basis check_f5bed2c6b44f_19 x = .allowed ↔ established check_f5bed2c6b44f_19 x :=
  basis_iff check_f5bed2c6b44f_19 x
example : tests check_f5bed2c6b44f_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第十一条（节选）　符合条件的，可以申请创业担保贷款。
条件许可行为
-/
def check_a7b60cb15b17_11 : Rule := ⟨.may, some "符合条件的", none, "申请创业担保贷款"⟩
theorem rule_a7b60cb15b17_11 (x : Request) :
    basis check_a7b60cb15b17_11 x = .allowed ↔ established check_a7b60cb15b17_11 x :=
  basis_iff check_a7b60cb15b17_11 x
example : tests check_a7b60cb15b17_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第四十二条（节选）　中小企业开展职业技能培训的，可以按照规定向所在地人力资源社会保障部门申请职业技能培训补贴。
条件许可行为
-/
def check_a7b60cb15b17_42 : Rule := ⟨.may, some "中小企业开展职业技能培训的", none, "按照规定向所在地人力资源社会保障部门申请职业技能培训补贴"⟩
theorem rule_a7b60cb15b17_42 (x : Request) :
    basis check_a7b60cb15b17_42 x = .allowed ↔ established check_a7b60cb15b17_42 x :=
  basis_iff check_a7b60cb15b17_42 x
example : tests check_a7b60cb15b17_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文节选
第十四条（节选）　有关企业可以按照规定享受补贴。
主体许可行为
-/
def check_e801fdbc44eb_14 : Rule := ⟨.may, none, some "有关企业", "按照规定享受补贴"⟩
theorem rule_e801fdbc44eb_14 (x : Request) :
    basis check_e801fdbc44eb_14 x = .allowed ↔ established check_e801fdbc44eb_14 x :=
  basis_iff check_e801fdbc44eb_14 x
example : tests check_e801fdbc44eb_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文节选
第二十四条（节选）　达到相应职业学校学业要求的，可以取得相应的学业证书。
条件许可行为
-/
def check_e801fdbc44eb_24 : Rule := ⟨.may, some "达到相应职业学校学业要求的", none, "取得相应的学业证书"⟩
theorem rule_e801fdbc44eb_24 (x : Request) :
    basis check_e801fdbc44eb_24 x = .allowed ↔ established check_e801fdbc44eb_24 x :=
  basis_iff check_e801fdbc44eb_24 x
example : tests check_e801fdbc44eb_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
原文节选
第三十六条（节选）　在市人民代表大会会议期间，代表有权就代表建议、批评和意见办理工作对有关承办单位依法提出询问和质询。
条件权利行使
-/
def check_7c242b95790f_36 : Rule := ⟨.right, some "在市人民代表大会会议期间", some "代表", "就代表建议、批评和意见办理工作对有关承办单位依法提出询问和质询"⟩
theorem rule_7c242b95790f_36 (x : Request) :
    basis check_7c242b95790f_36 x = .entitled ↔ established check_7c242b95790f_36 x :=
  basis_iff check_7c242b95790f_36 x
example : tests check_7c242b95790f_36 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市价格条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5627b306aa
原文节选
第十七条（节选）　市、区（市）人民政府可以设立价格调节基金。
主体许可行为
-/
def check_236e3f1c5b66_17 : Rule := ⟨.may, none, some "市、区（市）人民政府", "设立价格调节基金"⟩
theorem rule_236e3f1c5b66_17 (x : Request) :
    basis check_236e3f1c5b66_17 x = .allowed ↔ established check_236e3f1c5b66_17 x :=
  basis_iff check_236e3f1c5b66_17 x
example : tests check_236e3f1c5b66_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第五十九条（节选）　任何单位和个人有权对违反停车场规划、建设、使用和管理规定的行为进行投诉举报。
主体权利行使
-/
def check_709e18a77cb9_59 : Rule := ⟨.right, none, some "任何单位和个人", "对违反停车场规划、建设、使用和管理规定的行为进行投诉举报"⟩
theorem rule_709e18a77cb9_59 (x : Request) :
    basis check_709e18a77cb9_59 x = .entitled ↔ established check_709e18a77cb9_59 x :=
  basis_iff check_709e18a77cb9_59 x
example : tests check_709e18a77cb9_59 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb006e3673cc
原文节选
第十一条（节选）　单位和公民可以采取种植纪念树、纪念林或者建设义务植树基地等形式开展义务植树活动。
主体许可行为
-/
def check_b79f90264988_11 : Rule := ⟨.may, none, some "单位和公民", "采取种植纪念树、纪念林或者建设义务植树基地等形式开展义务植树活动"⟩
theorem rule_b79f90264988_11 (x : Request) :
    basis check_b79f90264988_11 x = .allowed ↔ established check_b79f90264988_11 x :=
  basis_iff check_b79f90264988_11 x
example : tests check_b79f90264988_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb006e3673cc
原文节选
第十九条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_b79f90264988_19 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_b79f90264988_19 (x : Request) :
    basis check_b79f90264988_19 x = .allowed ↔ established check_b79f90264988_19 x :=
  basis_iff check_b79f90264988_19 x
example : tests check_b79f90264988_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第二十三条（节选）　政府投资建设的养老机构可以委托社会组织或者个人管理运营。
主体许可行为
-/
def check_ad080f2d3d6f_23 : Rule := ⟨.may, none, some "政府投资建设的养老机构", "委托社会组织或者个人管理运营"⟩
theorem rule_ad080f2d3d6f_23 (x : Request) :
    basis check_ad080f2d3d6f_23 x = .allowed ↔ established check_ad080f2d3d6f_23 x :=
  basis_iff check_ad080f2d3d6f_23 x
example : tests check_ad080f2d3d6f_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第三十三条（节选）　符合规定条件的，可以承担社会保险、长期医疗护理保险等服务。
条件许可行为
-/
def check_ad080f2d3d6f_33 : Rule := ⟨.may, some "符合规定条件的", none, "承担社会保险、长期医疗护理保险等服务"⟩
theorem rule_ad080f2d3d6f_33 (x : Request) :
    basis check_ad080f2d3d6f_33 x = .allowed ↔ established check_ad080f2d3d6f_33 x :=
  basis_iff check_ad080f2d3d6f_33 x
example : tests check_ad080f2d3d6f_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文节选
第十五条（节选）　市人力资源和社会保障行政部门可以根据工作需要确定直接管辖的劳动保障监察范围。
主体许可行为
-/
def check_fd76a97fb452_15 : Rule := ⟨.may, none, some "市人力资源和社会保障行政部门", "根据工作需要确定直接管辖的劳动保障监察范围"⟩
theorem rule_fd76a97fb452_15 (x : Request) :
    basis check_fd76a97fb452_15 x = .allowed ↔ established check_fd76a97fb452_15 x :=
  basis_iff check_fd76a97fb452_15 x
example : tests check_fd76a97fb452_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文节选
第十九条（节选）　各级总工会和产业工会发现用人单位有劳动保障违法行为的，可以提请有管辖权的人力资源和社会保障行政部门依法处理。
条件许可行为
-/
def check_fd76a97fb452_19 : Rule := ⟨.may, some "各级总工会和产业工会发现用人单位有劳动保障违法行为的", none, "提请有管辖权的人力资源和社会保障行政部门依法处理"⟩
theorem rule_fd76a97fb452_19 (x : Request) :
    basis check_fd76a97fb452_19 x = .allowed ↔ established check_fd76a97fb452_19 x :=
  basis_iff check_fd76a97fb452_19 x
example : tests check_fd76a97fb452_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文节选
第二十二条（节选）　人力资源和社会保障行政部门可以针对劳动保障法律、法规和规章实施中存在的重点问题集中组织专项检查。
主体许可行为
-/
def check_fd76a97fb452_22 : Rule := ⟨.may, none, some "人力资源和社会保障行政部门", "针对劳动保障法律、法规和规章实施中存在的重点问题集中组织专项检查"⟩
theorem rule_fd76a97fb452_22 (x : Request) :
    basis check_fd76a97fb452_22 x = .allowed ↔ established check_fd76a97fb452_22 x :=
  basis_iff check_fd76a97fb452_22 x
example : tests check_fd76a97fb452_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文节选
第三十八条（节选）　用人单位设立的分支机构依法取得营业执照或者登记证书的，人力资源和社会保障行政部门可以对该分支机构实施劳动保障监察。
条件许可行为
-/
def check_fd76a97fb452_38 : Rule := ⟨.may, some "用人单位设立的分支机构依法取得营业执照或者登记证书的", some "人力资源和社会保障行政部门", "对该分支机构实施劳动保障监察"⟩
theorem rule_fd76a97fb452_38 (x : Request) :
    basis check_fd76a97fb452_38 x = .allowed ↔ established check_fd76a97fb452_38 x :=
  basis_iff check_fd76a97fb452_38 x
example : tests check_fd76a97fb452_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第三十五条（节选）　市、区（市）人民政府可以引入相关企业通过收购、产权置换、委托经营等方式对历史建筑和传统风貌建筑进行保护利用。
主体许可行为
-/
def check_be1e75f810e4_35 : Rule := ⟨.may, none, some "市、区（市）人民政府", "引入相关企业通过收购、产权置换、委托经营等方式对历史建筑和传统风貌建筑进行保护利用"⟩
theorem rule_be1e75f810e4_35 (x : Request) :
    basis check_be1e75f810e4_35 x = .allowed ↔ established check_be1e75f810e4_35 x :=
  basis_iff check_be1e75f810e4_35 x
example : tests check_be1e75f810e4_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171871096b7626b
原文节选
第十八条（节选）　当事人对古树名木管理部门作出的行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_1a04b8594d5d_18 : Rule := ⟨.may, some "当事人对古树名木管理部门作出的行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_1a04b8594d5d_18 (x : Request) :
    basis check_1a04b8594d5d_18 x = .allowed ↔ established check_1a04b8594d5d_18 x :=
  basis_iff check_1a04b8594d5d_18 x
example : tests check_1a04b8594d5d_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第三十九条（节选）　被征收人、公有房屋承租人对补偿决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_a5073362bb07_39 : Rule := ⟨.may, some "被征收人、公有房屋承租人对补偿决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_a5073362bb07_39 (x : Request) :
    basis check_a5073362bb07_39 x = .allowed ↔ established check_a5073362bb07_39 x :=
  basis_iff check_a5073362bb07_39 x
example : tests check_a5073362bb07_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
原文节选
第十八条（节选）　公共连通通道配建的经营性建筑不超过通道总建筑面积百分之二十的，可以按照公共连通通道用途采取协议方式出让。
条件许可行为
-/
def check_6ec6308781b3_18 : Rule := ⟨.may, some "公共连通通道配建的经营性建筑不超过通道总建筑面积百分之二十的", none, "按照公共连通通道用途采取协议方式出让"⟩
theorem rule_6ec6308781b3_18 (x : Request) :
    basis check_6ec6308781b3_18 x = .allowed ↔ established check_6ec6308781b3_18 x :=
  basis_iff check_6ec6308781b3_18 x
example : tests check_6ec6308781b3_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市城市公有房产管理暂行办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4
原文节选
第三十四条（节选）　当事人对房管机关的行政处理决定不服的，可以依法申请行政复议或提起行政诉讼。
条件许可行为
-/
def check_4b8f453a6c21_34 : Rule := ⟨.may, some "当事人对房管机关的行政处理决定不服的", none, "依法申请行政复议或提起行政诉讼"⟩
theorem rule_4b8f453a6c21_34 (x : Request) :
    basis check_4b8f453a6c21_34 x = .allowed ↔ established check_4b8f453a6c21_34 x :=
  basis_iff check_4b8f453a6c21_34 x
example : tests check_4b8f453a6c21_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第三十二条（节选）　任何组织和个人有权对损毁、侵占、破坏地下管线的违法行为进行制止和投诉举报。
主体权利行使
-/
def check_73108cbece54_32 : Rule := ⟨.right, none, some "任何组织和个人", "对损毁、侵占、破坏地下管线的违法行为进行制止和投诉举报"⟩
theorem rule_73108cbece54_32 (x : Request) :
    basis check_73108cbece54_32 x = .entitled ↔ established check_73108cbece54_32 x :=
  basis_iff check_73108cbece54_32 x
example : tests check_73108cbece54_32 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
原文节选
第九条（节选）　公民、法人和其他组织发现城市管理违法行为的，有权进行投诉举报。
条件权利行使
-/
def check_606dcbaa7d03_9 : Rule := ⟨.right, some "公民、法人和其他组织发现城市管理违法行为的", none, "进行投诉举报"⟩
theorem rule_606dcbaa7d03_9 (x : Request) :
    basis check_606dcbaa7d03_9 x = .entitled ↔ established check_606dcbaa7d03_9 x :=
  basis_iff check_606dcbaa7d03_9 x
example : tests check_606dcbaa7d03_9 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
原文节选
第十五条（节选）　市综合行政执法部门开展重大活动保障或者重大执法活动时，可以跨区（市）组织城市管理综合行政执法人员共同做好相关工作。
条件许可行为
-/
def check_606dcbaa7d03_15 : Rule := ⟨.may, some "市综合行政执法部门开展重大活动保障或者重大执法活动时", none, "跨区（市）组织城市管理综合行政执法人员共同做好相关工作"⟩
theorem rule_606dcbaa7d03_15 (x : Request) :
    basis check_606dcbaa7d03_15 x = .allowed ↔ established check_606dcbaa7d03_15 x :=
  basis_iff check_606dcbaa7d03_15 x
example : tests check_606dcbaa7d03_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf44c4f71fe
原文节选
第八条（节选）　市节水办和区(市)节水行政主管部门可以根据供水情况和生活、生产需要调整用水计划,并及时通知用水单位或其主管部门。
主体许可行为
-/
def check_4d2331ec7b76_8 : Rule := ⟨.may, none, some "市节水办和区(市)节水行政主管部门", "根据供水情况和生活、生产需要调整用水计划,并及时通知用水单位或其主管部门"⟩
theorem rule_4d2331ec7b76_8 (x : Request) :
    basis check_4d2331ec7b76_8 x = .allowed ↔ established check_4d2331ec7b76_8 x :=
  basis_iff check_4d2331ec7b76_8 x
example : tests check_4d2331ec7b76_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf44c4f71fe
原文节选
第三十一条（节选）　当事人逾期不申请复议、不起诉,又不履行行政处罚决定的,作出行政处罚决定的机关可以依法申请人民法院强制执行。
主体许可行为
-/
def check_4d2331ec7b76_31 : Rule := ⟨.may, none, some "当事人逾期不申请复议、不起诉,又不履行行政处罚决定的,作出行政处罚决定的机关", "依法申请人民法院强制执行"⟩
theorem rule_4d2331ec7b76_31 (x : Request) :
    basis check_4d2331ec7b76_31 x = .allowed ↔ established check_4d2331ec7b76_31 x :=
  basis_iff check_4d2331ec7b76_31 x
example : tests check_4d2331ec7b76_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第三十条（节选）　排水主管部门可以通过招标投标、委托等方式确定符合条件的维护运营单位负责日常运行维护；
主体许可行为
-/
def check_4b3429cc2146_30 : Rule := ⟨.may, none, some "排水主管部门", "通过招标投标、委托等方式确定符合条件的维护运营单位负责日常运行维护"⟩
theorem rule_4b3429cc2146_30 (x : Request) :
    basis check_4b3429cc2146_30 x = .allowed ↔ established check_4b3429cc2146_30 x :=
  basis_iff check_4b3429cc2146_30 x
example : tests check_4b3429cc2146_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第四十九条（节选）　存在失信行为的生产经营单位或者人员按照规定履行行政执法决定中规定的义务、主动消除危害后果或者不良影响的，可以依法申请信用修复。
条件许可行为
-/
def check_95956739203e_49 : Rule := ⟨.may, some "存在失信行为的生产经营单位或者人员按照规定履行行政执法决定中规定的义务、主动消除危害后果或者不良影响的", none, "依法申请信用修复"⟩
theorem rule_95956739203e_49 (x : Request) :
    basis check_95956739203e_49 x = .allowed ↔ established check_95956739203e_49 x :=
  basis_iff check_95956739203e_49 x
example : tests check_95956739203e_49 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第十条（节选）　妇女和妇女组织有权向有关国家机关提出妇女权益保障方面的意见和建议。
主体权利行使
-/
def check_aecad8dee743_10 : Rule := ⟨.right, none, some "妇女和妇女组织", "向有关国家机关提出妇女权益保障方面的意见和建议"⟩
theorem rule_aecad8dee743_10 (x : Request) :
    basis check_aecad8dee743_10 x = .entitled ↔ established check_aecad8dee743_10 x :=
  basis_iff check_aecad8dee743_10 x
example : tests check_aecad8dee743_10 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6233f2540
原文节选
第六条（节选）　当事人可以在聘用合同中约定继续教育、知识产权保护、解聘提前通知时限等内容。
主体许可行为
-/
def check_95d79d4d917f_6 : Rule := ⟨.may, none, some "当事人", "在聘用合同中约定继续教育、知识产权保护、解聘提前通知时限等内容"⟩
theorem rule_95d79d4d917f_6 (x : Request) :
    basis check_95d79d4d917f_6 x = .allowed ↔ established check_95d79d4d917f_6 x :=
  basis_iff check_95d79d4d917f_6 x
example : tests check_95d79d4d917f_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第十六条（节选）　审计机关对属于审计监督范围内的企业和金融机构进行审计时，有权对社会审计机构出具的相关审计报告进行核查。
条件权利行使
-/
def check_f4da8b1917eb_16 : Rule := ⟨.right, some "审计机关对属于审计监督范围内的企业和金融机构进行审计时", none, "对社会审计机构出具的相关审计报告进行核查"⟩
theorem rule_f4da8b1917eb_16 (x : Request) :
    basis check_f4da8b1917eb_16 x = .entitled ↔ established check_f4da8b1917eb_16 x :=
  basis_iff check_f4da8b1917eb_16 x
example : tests check_f4da8b1917eb_16 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第十九条（节选）　审计机关对建设项目进行审计时，可以对直接有关的代建、勘察、设计、施工、供货、监理、招标代理等单位取得建设项目资金的真实性、合法性进行调查。
条件许可行为
-/
def check_f4da8b1917eb_19 : Rule := ⟨.may, some "审计机关对建设项目进行审计时", none, "对直接有关的代建、勘察、设计、施工、供货、监理、招标代理等单位取得建设项目资金的真实性、合法性进行调查"⟩
theorem rule_f4da8b1917eb_19 (x : Request) :
    basis check_f4da8b1917eb_19 x = .allowed ↔ established check_f4da8b1917eb_19 x :=
  basis_iff check_f4da8b1917eb_19 x
example : tests check_f4da8b1917eb_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第三十三条（节选）　审计机关依法进行审计监督时，有权要求被审计单位提供内部审计机构的审计报告。
条件权利行使
-/
def check_f4da8b1917eb_33 : Rule := ⟨.right, some "审计机关依法进行审计监督时", none, "要求被审计单位提供内部审计机构的审计报告"⟩
theorem rule_f4da8b1917eb_33 (x : Request) :
    basis check_f4da8b1917eb_33 x = .entitled ↔ established check_f4da8b1917eb_33 x :=
  basis_iff check_f4da8b1917eb_33 x
example : tests check_f4da8b1917eb_33 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文节选
第三十四条（节选）　乘客或者其他当事人认为出租汽车经营者、驾驶员侵害其合法权益的，可以向交通运输主管部门、其他相关部门或者出租汽车经营者投诉举报。
条件许可行为
-/
def check_ad6801cd932a_34 : Rule := ⟨.may, some "乘客或者其他当事人认为出租汽车经营者、驾驶员侵害其合法权益的", none, "向交通运输主管部门、其他相关部门或者出租汽车经营者投诉举报"⟩
theorem rule_ad6801cd932a_34 (x : Request) :
    basis check_ad6801cd932a_34 x = .allowed ↔ established check_ad6801cd932a_34 x :=
  basis_iff check_ad6801cd932a_34 x
example : tests check_ad6801cd932a_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文节选
第六十条（节选）　任何单位和个人有权对相关部门及其工作人员不履行或者不正确履行市容和环境卫生管理职责的行为进行检举和控告。
主体权利行使
-/
def check_eabe4aa2086b_60 : Rule := ⟨.right, none, some "任何单位和个人", "对相关部门及其工作人员不履行或者不正确履行市容和环境卫生管理职责的行为进行检举和控告"⟩
theorem rule_eabe4aa2086b_60 (x : Request) :
    basis check_eabe4aa2086b_60 x = .entitled ↔ established check_eabe4aa2086b_60 x :=
  basis_iff check_eabe4aa2086b_60 x
example : tests check_eabe4aa2086b_60 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e5f533eb
原文节选
第九条（节选）　志愿服务组织可以通过适当方式向社会公示其志愿服务的范围和联系方式等。
主体许可行为
-/
def check_7c01f934b1eb_9 : Rule := ⟨.may, none, some "志愿服务组织", "通过适当方式向社会公示其志愿服务的范围和联系方式等"⟩
theorem rule_7c01f934b1eb_9 (x : Request) :
    basis check_7c01f934b1eb_9 x = .allowed ↔ established check_7c01f934b1eb_9 x :=
  basis_iff check_7c01f934b1eb_9 x
example : tests check_7c01f934b1eb_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文节选
第二十四条（节选）　房屋安全鉴定委托人和房屋使用人、房屋相邻人等利害关系人对房屋安全鉴定报告有异议的，可以委托原鉴定单位以外的其他鉴定单位进行重新鉴定。
条件许可行为
-/
def check_967f3f687f43_24 : Rule := ⟨.may, some "房屋安全鉴定委托人和房屋使用人、房屋相邻人等利害关系人对房屋安全鉴定报告有异议的", none, "委托原鉴定单位以外的其他鉴定单位进行重新鉴定"⟩
theorem rule_967f3f687f43_24 (x : Request) :
    basis check_967f3f687f43_24 x = .allowed ↔ established check_967f3f687f43_24 x :=
  basis_iff check_967f3f687f43_24 x
example : tests check_967f3f687f43_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市执法责任制工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837102a7693
原文节选
第十四条（节选）　市人民代表大会各专门委员会可以组织对执法机关的执法责任制工作进行视察。
主体许可行为
-/
def check_10df6be815cc_14 : Rule := ⟨.may, none, some "市人民代表大会各专门委员会", "组织对执法机关的执法责任制工作进行视察"⟩
theorem rule_10df6be815cc_14 (x : Request) :
    basis check_10df6be815cc_14 x = .allowed ↔ established check_10df6be815cc_14 x :=
  basis_iff check_10df6be815cc_14 x
example : tests check_10df6be815cc_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市执法责任制工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837102a7693
原文节选
第十五条（节选）　属本级人大常委会任命的，可以依照法定程序撤销其职务。
条件许可行为
-/
def check_10df6be815cc_15 : Rule := ⟨.may, some "属本级人大常委会任命的", none, "依照法定程序撤销其职务"⟩
theorem rule_10df6be815cc_15 (x : Request) :
    basis check_10df6be815cc_15 x = .allowed ↔ established check_10df6be815cc_15 x :=
  basis_iff check_10df6be815cc_15 x
example : tests check_10df6be815cc_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590
原文节选
第二十六条（节选）　被督导单位对初步督导意见有异议的，可以按照规定提交书面申辩意见和相关证明材料。
条件许可行为
-/
def check_b1ab4f580d0f_26 : Rule := ⟨.may, some "被督导单位对初步督导意见有异议的", none, "按照规定提交书面申辩意见和相关证明材料"⟩
theorem rule_b1ab4f580d0f_26 (x : Request) :
    basis check_b1ab4f580d0f_26 x = .allowed ↔ established check_b1ab4f580d0f_26 x :=
  basis_iff check_b1ab4f580d0f_26 x
example : tests check_b1ab4f580d0f_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
原文节选
第三十三条（节选）　任何单位和个人有权对相关部门及其工作人员不履行或者不正确履行文明行为促进法定职责的行为进行检举和控告。
主体权利行使
-/
def check_4d9f38e8a458_33 : Rule := ⟨.right, none, some "任何单位和个人", "对相关部门及其工作人员不履行或者不正确履行文明行为促进法定职责的行为进行检举和控告"⟩
theorem rule_4d9f38e8a458_33 (x : Request) :
    basis check_4d9f38e8a458_33 x = .entitled ↔ established check_4d9f38e8a458_33 x :=
  basis_iff check_4d9f38e8a458_33 x
example : tests check_4d9f38e8a458_33 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文节选
第四十六条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或提起行政诉讼。
条件许可行为
-/
def check_51c366a4ef51_46 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或提起行政诉讼"⟩
theorem rule_51c366a4ef51_46 (x : Request) :
    basis check_51c366a4ef51_46 x = .allowed ↔ established check_51c366a4ef51_46 x :=
  basis_iff check_51c366a4ef51_46 x
example : tests check_51c366a4ef51_46 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文节选
第十五条（节选）　管道燃气经营者供气能力与经营区域内的用气需求不相适应时，城市管理部门可以调整其经营区域。
条件许可行为
-/
def check_802428894222_15 : Rule := ⟨.may, some "管道燃气经营者供气能力与经营区域内的用气需求不相适应时", some "城市管理部门", "调整其经营区域"⟩
theorem rule_802428894222_15 (x : Request) :
    basis check_802428894222_15 x = .allowed ↔ established check_802428894222_15 x :=
  basis_iff check_802428894222_15 x
example : tests check_802428894222_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第十条（节选）　配套设施设备能够分割并独立使用的，可以划定为不同的物业管理区域。
条件许可行为
-/
def check_8eaa158c8689_10 : Rule := ⟨.may, some "配套设施设备能够分割并独立使用的", none, "划定为不同的物业管理区域"⟩
theorem rule_8eaa158c8689_10 (x : Request) :
    basis check_8eaa158c8689_10 x = .allowed ↔ established check_8eaa158c8689_10 x :=
  basis_iff check_8eaa158c8689_10 x
example : tests check_8eaa158c8689_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第二十五条（节选）　业主大会成立后，业主委员会可以向物业所在地的区（市）物业主管部门申请业主大会统一社会信用代码。
条件许可行为
-/
def check_8eaa158c8689_25 : Rule := ⟨.may, some "业主大会成立后", some "业主委员会", "向物业所在地的区（市）物业主管部门申请业主大会统一社会信用代码"⟩
theorem rule_8eaa158c8689_25 (x : Request) :
    basis check_8eaa158c8689_25 x = .allowed ↔ established check_8eaa158c8689_25 x :=
  basis_iff check_8eaa158c8689_25 x
example : tests check_8eaa158c8689_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第四十条（节选）　业主委员会成员人数不足时，可以按照业主大会议事规则完成增补。
条件许可行为
-/
def check_8eaa158c8689_40 : Rule := ⟨.may, some "业主委员会成员人数不足时", none, "按照业主大会议事规则完成增补"⟩
theorem rule_8eaa158c8689_40 (x : Request) :
    basis check_8eaa158c8689_40 x = .allowed ↔ established check_8eaa158c8689_40 x :=
  basis_iff check_8eaa158c8689_40 x
example : tests check_8eaa158c8689_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第七十八条（节选）　物业管理区域内共有部分发生危及人身安全、房屋使用安全、公共安全等紧急情形的，可以按照规定程序申请使用房屋专项维修资金进行应急维修、更新和改造。
条件许可行为
-/
def check_8eaa158c8689_78 : Rule := ⟨.may, some "物业管理区域内共有部分发生危及人身安全、房屋使用安全、公共安全等紧急情形的", none, "按照规定程序申请使用房屋专项维修资金进行应急维修、更新和改造"⟩
theorem rule_8eaa158c8689_78 (x : Request) :
    basis check_8eaa158c8689_78 x = .allowed ↔ established check_8eaa158c8689_78 x :=
  basis_iff check_8eaa158c8689_78 x
example : tests check_8eaa158c8689_78 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb28fdf87b5e
原文节选
第二十八条（节选）　当事人对有关行政机关作出的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_9e90c60df0fb_28 : Rule := ⟨.may, some "当事人对有关行政机关作出的具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_9e90c60df0fb_28 (x : Request) :
    basis check_9e90c60df0fb_28 x = .allowed ↔ established check_9e90c60df0fb_28 x :=
  basis_iff check_9e90c60df0fb_28 x
example : tests check_9e90c60df0fb_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第十九条（节选）　对达到国际先进水平、有重大市场应用前景的，可以制定专项扶持政策。
条件许可行为
-/
def check_ab0717cf7995_19 : Rule := ⟨.may, some "对达到国际先进水平、有重大市场应用前景的", none, "制定专项扶持政策"⟩
theorem rule_ab0717cf7995_19 (x : Request) :
    basis check_ab0717cf7995_19 x = .allowed ↔ established check_ab0717cf7995_19 x :=
  basis_iff check_ab0717cf7995_19 x
example : tests check_ab0717cf7995_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第四十四条（节选）　符合国家规定条件的，可以适用个人所得税递延纳税政策。
条件许可行为
-/
def check_ab0717cf7995_44 : Rule := ⟨.may, some "符合国家规定条件的", none, "适用个人所得税递延纳税政策"⟩
theorem rule_ab0717cf7995_44 (x : Request) :
    basis check_ab0717cf7995_44 x = .allowed ↔ established check_ab0717cf7995_44 x :=
  basis_iff check_ab0717cf7995_44 x
example : tests check_ab0717cf7995_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
原文节选
第八条（节选）　团体、企业事业单位以及其他组织可以通过申请成为红十字会的团体会员。
主体许可行为
-/
def check_f178e0000861_8 : Rule := ⟨.may, none, some "团体、企业事业单位以及其他组织", "通过申请成为红十字会的团体会员"⟩
theorem rule_f178e0000861_8 (x : Request) :
    basis check_f178e0000861_8 x = .allowed ↔ established check_f178e0000861_8 x :=
  basis_iff check_f178e0000861_8 x
example : tests check_f178e0000861_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
原文节选
第三十五条（节选）　自然人、法人以及其他组织有权对红十字会接受、管理和使用捐赠财产的情况进行监督。
主体权利行使
-/
def check_f178e0000861_35 : Rule := ⟨.right, none, some "自然人、法人以及其他组织", "对红十字会接受、管理和使用捐赠财产的情况进行监督"⟩
theorem rule_f178e0000861_35 (x : Request) :
    basis check_f178e0000861_35 x = .entitled ↔ established check_f178e0000861_35 x :=
  basis_iff check_f178e0000861_35 x
example : tests check_f178e0000861_35 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第十三条（节选）　职业学校可以依法自主聘任专职、兼职教师。
主体许可行为
-/
def check_7b4a8b7eb0a5_13 : Rule := ⟨.may, none, some "职业学校", "依法自主聘任专职、兼职教师"⟩
theorem rule_7b4a8b7eb0a5_13 (x : Request) :
    basis check_7b4a8b7eb0a5_13 x = .allowed ↔ established check_7b4a8b7eb0a5_13 x :=
  basis_iff check_7b4a8b7eb0a5_13 x
example : tests check_7b4a8b7eb0a5_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第二十四条（节选）　符合条件的，可以获得助学补助。
条件许可行为
-/
def check_7b4a8b7eb0a5_24 : Rule := ⟨.may, some "符合条件的", none, "获得助学补助"⟩
theorem rule_7b4a8b7eb0a5_24 (x : Request) :
    basis check_7b4a8b7eb0a5_24 x = .allowed ↔ established check_7b4a8b7eb0a5_24 x :=
  basis_iff check_7b4a8b7eb0a5_24 x
example : tests check_7b4a8b7eb0a5_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第四十二条（节选）　学生经考核合格的，可以获得相应的职业资格证书。
条件许可行为
-/
def check_7b4a8b7eb0a5_42 : Rule := ⟨.may, some "学生经考核合格的", none, "获得相应的职业资格证书"⟩
theorem rule_7b4a8b7eb0a5_42 (x : Request) :
    basis check_7b4a8b7eb0a5_42 x = .allowed ↔ established check_7b4a8b7eb0a5_42 x :=
  basis_iff check_7b4a8b7eb0a5_42 x
example : tests check_7b4a8b7eb0a5_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第六条（节选）　任何组织和个人有权对损害胶州湾的组织、个人以及有关监督管理人员的违法失职行为进行监督和检举。
主体权利行使
-/
def check_d42550b1628a_6 : Rule := ⟨.right, none, some "任何组织和个人", "对损害胶州湾的组织、个人以及有关监督管理人员的违法失职行为进行监督和检举"⟩
theorem rule_d42550b1628a_6 (x : Request) :
    basis check_d42550b1628a_6 x = .entitled ↔ established check_d42550b1628a_6 x :=
  basis_iff check_d42550b1628a_6 x
example : tests check_d42550b1628a_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文节选
第二十四条（节选）　当事人不停止建设或者逾期不拆除的，市、区（市）人民政府可以责成查处机关采取查封施工现场、强制拆除等措施。
条件许可行为
-/
def check_c24146af72c0_24 : Rule := ⟨.may, some "当事人不停止建设或者逾期不拆除的", some "市、区（市）人民政府", "责成查处机关采取查封施工现场、强制拆除等措施"⟩
theorem rule_c24146af72c0_24 (x : Request) :
    basis check_c24146af72c0_24 x = .allowed ↔ established check_c24146af72c0_24 x :=
  basis_iff check_c24146af72c0_24 x
example : tests check_c24146af72c0_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第五条（节选）　在预算审查监督过程中，市人民代表大会常务委员会可以对支出预算总量与结构、部门预算、重点支出、重大投资项目、转移支付、政府债务和支出政策等进行专题审查。
条件许可行为
-/
def check_b6efe121ab1a_5 : Rule := ⟨.may, some "在预算审查监督过程中", some "市人民代表大会常务委员会", "对支出预算总量与结构、部门预算、重点支出、重大投资项目、转移支付、政府债务和支出政策等进行专题审查"⟩
theorem rule_b6efe121ab1a_5 (x : Request) :
    basis check_b6efe121ab1a_5 x = .allowed ↔ established check_b6efe121ab1a_5 x :=
  basis_iff check_b6efe121ab1a_5 x
example : tests check_b6efe121ab1a_5 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《青岛市预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e4741fc0
原文节选
第十五条（节选）　对不符合要求的，财政部门可以要求其调整、修改。
条件许可行为
-/
def check_a4cb8e30f921_15 : Rule := ⟨.may, some "对不符合要求的", some "财政部门", "要求其调整、修改"⟩
theorem rule_a4cb8e30f921_15 (x : Request) :
    basis check_a4cb8e30f921_15 x = .allowed ↔ established check_a4cb8e30f921_15 x :=
  basis_iff check_a4cb8e30f921_15 x
example : tests check_a4cb8e30f921_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
