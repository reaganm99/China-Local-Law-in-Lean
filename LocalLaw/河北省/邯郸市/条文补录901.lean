import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《邯郸市传统地方戏剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8ff7a760fcd
原文节选
第十二条（节选）　自然人、法人和非法人组织无保护能力或者丧失保护能力时，政府设立的公共文化机构可以接受其委托无偿代为收藏、保管、展出。
条件许可行为
-/
def check_16727c12d46f_12 : Rule := ⟨.may, some "自然人、法人和非法人组织无保护能力或者丧失保护能力时", some "政府设立的公共文化机构", "接受其委托无偿代为收藏、保管、展出"⟩
theorem rule_16727c12d46f_12 (x : Request) :
    basis check_16727c12d46f_12 x = .allowed ↔ established check_16727c12d46f_12 x :=
  basis_iff check_16727c12d46f_12 x
example : tests check_16727c12d46f_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文节选
第七条（节选）　县（市）、峰峰矿区人民政府可以根据本辖区实际情况划定犬只重点管理区。
主体许可行为
-/
def check_4695495632b4_7 : Rule := ⟨.may, none, some "县（市）、峰峰矿区人民政府", "根据本辖区实际情况划定犬只重点管理区"⟩
theorem rule_4695495632b4_7 (x : Request) :
    basis check_4695495632b4_7 x = .allowed ↔ established check_4695495632b4_7 x :=
  basis_iff check_4695495632b4_7 x
example : tests check_4695495632b4_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文节选
第八条（节选）　任何单位和个人有权对损害历史文化名城、名镇、名村和传统村落的行为进行劝阻、投诉和举报。
主体权利行使
-/
def check_35a9ae37604f_8 : Rule := ⟨.right, none, some "任何单位和个人", "对损害历史文化名城、名镇、名村和传统村落的行为进行劝阻、投诉和举报"⟩
theorem rule_35a9ae37604f_8 (x : Request) :
    basis check_35a9ae37604f_8 x = .entitled ↔ established check_35a9ae37604f_8 x :=
  basis_iff check_35a9ae37604f_8 x
example : tests check_35a9ae37604f_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文节选
第四十四条（节选）　乘客不遵守上述规定的，运营企业有权拒绝其乘车。
条件权利行使
-/
def check_ff77a28c0f33_44 : Rule := ⟨.right, some "乘客不遵守上述规定的", some "运营企业", "拒绝其乘车"⟩
theorem rule_ff77a28c0f33_44 (x : Request) :
    basis check_ff77a28c0f33_44 x = .entitled ↔ established check_ff77a28c0f33_44 x :=
  basis_iff check_ff77a28c0f33_44 x
example : tests check_ff77a28c0f33_44 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第十五条（节选）　市容和环境卫生责任人可以将责任区内的具体作业委托环境卫生专业管理部门承担。
主体许可行为
-/
def check_2b7615f24642_15 : Rule := ⟨.may, none, some "市容和环境卫生责任人", "将责任区内的具体作业委托环境卫生专业管理部门承担"⟩
theorem rule_2b7615f24642_15 (x : Request) :
    basis check_2b7615f24642_15 x = .allowed ↔ established check_2b7615f24642_15 x :=
  basis_iff check_2b7615f24642_15 x
example : tests check_2b7615f24642_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第七十一条（节选）　拒不支付费用的，可以申请人民法院强制执行。
条件许可行为
-/
def check_2b7615f24642_71 : Rule := ⟨.may, some "拒不支付费用的", none, "申请人民法院强制执行"⟩
theorem rule_2b7615f24642_71 (x : Request) :
    basis check_2b7615f24642_71 x = .allowed ↔ established check_2b7615f24642_71 x :=
  basis_iff check_2b7615f24642_71 x
example : tests check_2b7615f24642_71 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《邯郸市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f499360702de3
原文节选
第九条（节选）　城市排水主管部门可以通过招标、委托、指定或者政府购买服务等方式确定具备相关资质的城市排水与污水处理设施维护运营单位。
主体许可行为
-/
def check_b6fa0ff1c522_9 : Rule := ⟨.may, none, some "城市排水主管部门", "通过招标、委托、指定或者政府购买服务等方式确定具备相关资质的城市排水与污水处理设施维护运营单位"⟩
theorem rule_b6fa0ff1c522_9 (x : Request) :
    basis check_b6fa0ff1c522_9 x = .allowed ↔ established check_b6fa0ff1c522_9 x :=
  basis_iff check_b6fa0ff1c522_9 x
example : tests check_b6fa0ff1c522_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第十六条（节选）　由物业权利人实施更新的，可以采取与经营主体合作方式。
条件许可行为
-/
def check_6e7ba13f4f1d_16 : Rule := ⟨.may, some "由物业权利人实施更新的", none, "采取与经营主体合作方式"⟩
theorem rule_6e7ba13f4f1d_16 (x : Request) :
    basis check_6e7ba13f4f1d_16 x = .allowed ↔ established check_6e7ba13f4f1d_16 x :=
  basis_iff check_6e7ba13f4f1d_16 x
example : tests check_6e7ba13f4f1d_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第二十五条（节选）　加固、改建、重建自住住房的，物业权利人可以依法提取住房公积金或者申请住房公积金贷款。
条件许可行为
-/
def check_6e7ba13f4f1d_25 : Rule := ⟨.may, some "加固、改建、重建自住住房的", some "物业权利人", "依法提取住房公积金或者申请住房公积金贷款"⟩
theorem rule_6e7ba13f4f1d_25 (x : Request) :
    basis check_6e7ba13f4f1d_25 x = .allowed ↔ established check_6e7ba13f4f1d_25 x :=
  basis_iff check_6e7ba13f4f1d_25 x
example : tests check_6e7ba13f4f1d_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文节选
第三十九条（节选）　当事人对行政处罚不服的，可以依法申请行政复议或向人民法院起诉。
条件许可行为
-/
def check_1639ddf492bc_39 : Rule := ⟨.may, some "当事人对行政处罚不服的", none, "依法申请行政复议或向人民法院起诉"⟩
theorem rule_1639ddf492bc_39 (x : Request) :
    basis check_1639ddf492bc_39 x = .allowed ↔ established check_1639ddf492bc_39 x :=
  basis_iff check_1639ddf492bc_39 x
example : tests check_1639ddf492bc_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《邯郸市居住证条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d9081a9ed6948
原文节选
第八条（节选）　不选择申请登记常住户口的，可以在居住地申领居住证。
条件许可行为
-/
def check_6a37607592b5_8 : Rule := ⟨.may, some "不选择申请登记常住户口的", none, "在居住地申领居住证"⟩
theorem rule_6a37607592b5_8 (x : Request) :
    basis check_6a37607592b5_8 x = .allowed ↔ established check_6a37607592b5_8 x :=
  basis_iff check_6a37607592b5_8 x
example : tests check_6a37607592b5_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《邯郸市居住证条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d9081a9ed6948
原文节选
第九条（节选）　不选择申请登记常住户口的，可以在居住地申领居住证。
条件许可行为
-/
def check_6a37607592b5_9 : Rule := ⟨.may, some "不选择申请登记常住户口的", none, "在居住地申领居住证"⟩
theorem rule_6a37607592b5_9 (x : Request) :
    basis check_6a37607592b5_9 x = .allowed ↔ established check_6a37607592b5_9 x :=
  basis_iff check_6a37607592b5_9 x
example : tests check_6a37607592b5_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《邯郸市居住证条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d9081a9ed6948
原文节选
第十二条（节选）　不选择申请登记常住户口的，可以在居住地申领居住证。
条件许可行为
-/
def check_6a37607592b5_12 : Rule := ⟨.may, some "不选择申请登记常住户口的", none, "在居住地申领居住证"⟩
theorem rule_6a37607592b5_12 (x : Request) :
    basis check_6a37607592b5_12 x = .allowed ↔ established check_6a37607592b5_12 x :=
  basis_iff check_6a37607592b5_12 x
example : tests check_6a37607592b5_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《邯郸市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e60fb26de7
原文节选
第十三条（节选）　基层群众性自治组织、公益活动举办单位和公共服务机构可以自行招募志愿者开展志愿服务活动。
主体许可行为
-/
def check_b4b6f1ff7d0c_13 : Rule := ⟨.may, none, some "基层群众性自治组织、公益活动举办单位和公共服务机构", "自行招募志愿者开展志愿服务活动"⟩
theorem rule_b4b6f1ff7d0c_13 (x : Request) :
    basis check_b4b6f1ff7d0c_13 x = .allowed ↔ established check_b4b6f1ff7d0c_13 x :=
  basis_iff check_b4b6f1ff7d0c_13 x
example : tests check_b4b6f1ff7d0c_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文节选
第四十条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_f0d16e0372f3_40 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_f0d16e0372f3_40 (x : Request) :
    basis check_f0d16e0372f3_40 x = .allowed ↔ established check_f0d16e0372f3_40 x :=
  basis_iff check_f0d16e0372f3_40 x
example : tests check_f0d16e0372f3_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文节选
第二十七条（节选）　燃气用户对燃气计量装置准确度有异议的，可以向法定计量检定机构申请检定。
条件许可行为
-/
def check_d2e797ab5d2c_27 : Rule := ⟨.may, some "燃气用户对燃气计量装置准确度有异议的", none, "向法定计量检定机构申请检定"⟩
theorem rule_d2e797ab5d2c_27 (x : Request) :
    basis check_d2e797ab5d2c_27 x = .allowed ↔ established check_d2e797ab5d2c_27 x :=
  basis_iff check_d2e797ab5d2c_27 x
example : tests check_d2e797ab5d2c_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《邯郸市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebb6044fd6755
原文节选
第十四条（节选）　发现有乱扔乱倒垃圾、损毁绿化设施等违法行为的，有权予以劝阻。
条件权利行使
-/
def check_6106e8ddad70_14 : Rule := ⟨.right, some "发现有乱扔乱倒垃圾、损毁绿化设施等违法行为的", none, "予以劝阻"⟩
theorem rule_6106e8ddad70_14 (x : Request) :
    basis check_6106e8ddad70_14 x = .entitled ↔ established check_6106e8ddad70_14 x :=
  basis_iff check_6106e8ddad70_14 x
example : tests check_6106e8ddad70_14 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文节选
第五条（节选）　市、县级承担平安建设职能的领导机构可以会同或者委托同级见义勇为工作协会开展上述工作。
主体许可行为
-/
def check_4c1e339b97ca_5 : Rule := ⟨.may, none, some "市、县级承担平安建设职能的领导机构", "会同或者委托同级见义勇为工作协会开展上述工作"⟩
theorem rule_4c1e339b97ca_5 (x : Request) :
    basis check_4c1e339b97ca_5 x = .allowed ↔ established check_4c1e339b97ca_5 x :=
  basis_iff check_4c1e339b97ca_5 x
example : tests check_4c1e339b97ca_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文节选
第十二条（节选）　县级承担平安建设职能的领导机构受理申报、举荐后，可以会同或者委托同级见义勇为工作协会及时组织调查核实。
条件许可行为
-/
def check_4c1e339b97ca_12 : Rule := ⟨.may, some "县级承担平安建设职能的领导机构受理申报、举荐后", none, "会同或者委托同级见义勇为工作协会及时组织调查核实"⟩
theorem rule_4c1e339b97ca_12 (x : Request) :
    basis check_4c1e339b97ca_12 x = .allowed ↔ established check_4c1e339b97ca_12 x :=
  basis_iff check_4c1e339b97ca_12 x
example : tests check_4c1e339b97ca_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《邯郸市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d
原文节选
第四条（节选）　县级城区防汛办事机构可以设在县（市）、区建设行政主管部门。
主体许可行为
-/
def check_2870ed6439a8_4 : Rule := ⟨.may, none, some "县级城区防汛办事机构", "设在县（市）、区建设行政主管部门"⟩
theorem rule_2870ed6439a8_4 (x : Request) :
    basis check_2870ed6439a8_4 x = .allowed ↔ established check_2870ed6439a8_4 x :=
  basis_iff check_2870ed6439a8_4 x
example : tests check_2870ed6439a8_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
