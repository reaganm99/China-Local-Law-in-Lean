import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《安徽省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5be6124d5
原文节选
第八条（节选）　任何单位和个人有权举报财政、财务、会计违法行为和监督检查人员的违法违纪行为。
主体权利行使
-/
def check_76ddd516d4d6_8 : Rule := ⟨.right, none, some "任何单位和个人", "举报财政、财务、会计违法行为和监督检查人员的违法违纪行为"⟩
theorem rule_76ddd516d4d6_8 (x : Request) :
    basis check_76ddd516d4d6_8 x = .entitled ↔ established check_76ddd516d4d6_8 x :=
  basis_iff check_76ddd516d4d6_8 x
example : tests check_76ddd516d4d6_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第八条（节选）　同一客运线路有三个以上申请人的，交通运输主管部门可以通过招标的形式作出许可决定。
条件许可行为
-/
def check_36842c2a0965_8 : Rule := ⟨.may, some "同一客运线路有三个以上申请人的", some "交通运输主管部门", "通过招标的形式作出许可决定"⟩
theorem rule_36842c2a0965_8 (x : Request) :
    basis check_36842c2a0965_8 x = .allowed ↔ established check_36842c2a0965_8 x :=
  basis_iff check_36842c2a0965_8 x
example : tests check_36842c2a0965_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文节选
第四十六条（节选）　对仲裁裁决不服的，可以依法向人民法院提起诉讼。
条件许可行为
-/
def check_cd8f31594cfb_46 : Rule := ⟨.may, some "对仲裁裁决不服的", none, "依法向人民法院提起诉讼"⟩
theorem rule_cd8f31594cfb_46 (x : Request) :
    basis check_cd8f31594cfb_46 x = .allowed ↔ established check_cd8f31594cfb_46 x :=
  basis_iff check_cd8f31594cfb_46 x
example : tests check_cd8f31594cfb_46 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省非煤矿山管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ce3c069c
原文节选
第三十八条（节选）　任何单位和个人可以对非煤矿山行业主管部门及其工作人员、非煤矿山企业的违法行为进行举报。
主体许可行为
-/
def check_9a6a6185dab3_38 : Rule := ⟨.may, none, some "任何单位和个人", "对非煤矿山行业主管部门及其工作人员、非煤矿山企业的违法行为进行举报"⟩
theorem rule_9a6a6185dab3_38 (x : Request) :
    basis check_9a6a6185dab3_38 x = .allowed ↔ established check_9a6a6185dab3_38 x :=
  basis_iff check_9a6a6185dab3_38 x
example : tests check_9a6a6185dab3_38 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文节选
第九条（节选）　公民、法人、其他组织可以向县级以上人民政府文化主管部门提出列入代表性项目名录的申请或者建议。
主体许可行为
-/
def check_68013b865e6c_9 : Rule := ⟨.may, none, some "公民、法人、其他组织", "向县级以上人民政府文化主管部门提出列入代表性项目名录的申请或者建议"⟩
theorem rule_68013b865e6c_9 (x : Request) :
    basis check_68013b865e6c_9 x = .allowed ↔ established check_68013b865e6c_9 x :=
  basis_iff check_68013b865e6c_9 x
example : tests check_68013b865e6c_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文节选
第三十八条（节选）　任何单位和个人有权举报、投诉非税收入管理中的违法行为。
主体权利行使
-/
def check_375558b297a5_38 : Rule := ⟨.right, none, some "任何单位和个人", "举报、投诉非税收入管理中的违法行为"⟩
theorem rule_375558b297a5_38 (x : Request) :
    basis check_375558b297a5_38 x = .entitled ↔ established check_375558b297a5_38 x :=
  basis_iff check_375558b297a5_38 x
example : tests check_375558b297a5_38 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省预防接种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cf16e294816
原文节选
第二十九条（节选）　对调查、诊断结论有争议的，可以根据国家有关规定申请鉴定。
条件许可行为
-/
def check_03ed492b3fcc_29 : Rule := ⟨.may, some "对调查、诊断结论有争议的", none, "根据国家有关规定申请鉴定"⟩
theorem rule_03ed492b3fcc_29 (x : Request) :
    basis check_03ed492b3fcc_29 x = .allowed ↔ established check_03ed492b3fcc_29 x :=
  basis_iff check_03ed492b3fcc_29 x
example : tests check_03ed492b3fcc_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第七十六条（节选）　发现食品经营行为侵害消费者权益的，可以约谈经营者。
条件许可行为
-/
def check_fc44524b33ec_76 : Rule := ⟨.may, some "发现食品经营行为侵害消费者权益的", none, "约谈经营者"⟩
theorem rule_fc44524b33ec_76 (x : Request) :
    basis check_fc44524b33ec_76 x = .allowed ↔ established check_fc44524b33ec_76 x :=
  basis_iff check_fc44524b33ec_76 x
example : tests check_fc44524b33ec_76 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
