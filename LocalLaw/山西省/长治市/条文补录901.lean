import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第二十七条（节选）　床位有剩余的，可以向社会开放。
条件许可行为
-/
def check_2a31c16b0e0b_27 : Rule := ⟨.may, some "床位有剩余的", none, "向社会开放"⟩
theorem rule_2a31c16b0e0b_27 (x : Request) :
    basis check_2a31c16b0e0b_27 x = .allowed ↔ established check_2a31c16b0e0b_27 x :=
  basis_iff check_2a31c16b0e0b_27 x
example : tests check_2a31c16b0e0b_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长治市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc770cb650751
原文节选
第二十六条（节选）　农村村民可以利用闲置的自建房,依法从事经营活动。
主体许可行为
-/
def check_c6a002628e8d_26 : Rule := ⟨.may, none, some "农村村民", "利用闲置的自建房,依法从事经营活动"⟩
theorem rule_c6a002628e8d_26 (x : Request) :
    basis check_c6a002628e8d_26 x = .allowed ↔ established check_c6a002628e8d_26 x :=
  basis_iff check_c6a002628e8d_26 x
example : tests check_c6a002628e8d_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第二十四条（节选）　主任会议认为法规案有重大问题需要进一步研究的，可以建议提案人修改后再向常务委员会提出。
条件许可行为
-/
def check_ff67299ea24b_24 : Rule := ⟨.may, some "主任会议认为法规案有重大问题需要进一步研究的", none, "建议提案人修改后再向常务委员会提出"⟩
theorem rule_ff67299ea24b_24 (x : Request) :
    basis check_ff67299ea24b_24 x = .allowed ↔ established check_ff67299ea24b_24 x :=
  basis_iff check_ff67299ea24b_24 x
example : tests check_ff67299ea24b_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第六十六条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以适时组织对有关法规或者法规中有关规定进行立法后评估。
主体许可行为
-/
def check_ff67299ea24b_66 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会工作机构", "适时组织对有关法规或者法规中有关规定进行立法后评估"⟩
theorem rule_ff67299ea24b_66 (x : Request) :
    basis check_ff67299ea24b_66 x = .allowed ↔ established check_ff67299ea24b_66 x :=
  basis_iff check_ff67299ea24b_66 x
example : tests check_ff67299ea24b_66 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第五十四条（节选）　不听劝阻或者制止无效的，可以暂停提供服务或者将其劝离。
条件许可行为
-/
def check_44829883b391_54 : Rule := ⟨.may, some "不听劝阻或者制止无效的", none, "暂停提供服务或者将其劝离"⟩
theorem rule_44829883b391_54 (x : Request) :
    basis check_44829883b391_54 x = .allowed ↔ established check_44829883b391_54 x :=
  basis_iff check_44829883b391_54 x
example : tests check_44829883b391_54 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长治市漳泽湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831bfe2125016
原文节选
第七条（节选）　任何单位和个人有权对破坏漳泽湖生态环境的行为进行劝阻、制止和举报。
主体权利行使
-/
def check_a782ba9ca328_7 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏漳泽湖生态环境的行为进行劝阻、制止和举报"⟩
theorem rule_a782ba9ca328_7 (x : Request) :
    basis check_a782ba9ca328_7 x = .entitled ↔ established check_a782ba9ca328_7 x :=
  basis_iff check_a782ba9ca328_7 x
example : tests check_a782ba9ca328_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第三十五条（节选）　生活垃圾分类投放管理责任人发现生活垃圾投放不符合分类要求的，可以要求投放人按要求进行分拣后再行投放；
条件许可行为
-/
def check_49cfae28f287_35 : Rule := ⟨.may, some "生活垃圾分类投放管理责任人发现生活垃圾投放不符合分类要求的", none, "要求投放人按要求进行分拣后再行投放"⟩
theorem rule_49cfae28f287_35 (x : Request) :
    basis check_49cfae28f287_35 x = .allowed ↔ established check_49cfae28f287_35 x :=
  basis_iff check_49cfae28f287_35 x
example : tests check_49cfae28f287_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第五十二条（节选）　任何单位和个人有权对违反生活垃圾分类管理规定的行为进行制止、投诉和举报。
主体权利行使
-/
def check_49cfae28f287_52 : Rule := ⟨.right, none, some "任何单位和个人", "对违反生活垃圾分类管理规定的行为进行制止、投诉和举报"⟩
theorem rule_49cfae28f287_52 (x : Request) :
    basis check_49cfae28f287_52 x = .entitled ↔ established check_49cfae28f287_52 x :=
  basis_iff check_49cfae28f287_52 x
example : tests check_49cfae28f287_52 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文节选
第三十一条（节选）　沿街单位对在其市容环境卫生责任区内随意停放电动车的，有权予以劝阻、制止；
条件权利行使
-/
def check_f3ddab4cf500_31 : Rule := ⟨.right, some "沿街单位对在其市容环境卫生责任区内随意停放电动车的", none, "予以劝阻、制止"⟩
theorem rule_f3ddab4cf500_31 (x : Request) :
    basis check_f3ddab4cf500_31 x = .entitled ↔ established check_f3ddab4cf500_31 x :=
  basis_iff check_f3ddab4cf500_31 x
example : tests check_f3ddab4cf500_31 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第十八条（节选）　国家机关、事业单位、企业、社会团体和其他组织可以对本系统、本部门、本单位人员的见义勇为行为给予表彰和奖励。
主体许可行为
-/
def check_510a1c28f8af_18 : Rule := ⟨.may, none, some "国家机关、事业单位、企业、社会团体和其他组织", "对本系统、本部门、本单位人员的见义勇为行为给予表彰和奖励"⟩
theorem rule_510a1c28f8af_18 (x : Request) :
    basis check_510a1c28f8af_18 x = .allowed ↔ established check_510a1c28f8af_18 x :=
  basis_iff check_510a1c28f8af_18 x
example : tests check_510a1c28f8af_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第二十七条（节选）　见义勇为专项资金管理机构垫付相关费的，有权在垫付金额范围内依法向加害人、其他责任人追偿。
条件权利行使
-/
def check_510a1c28f8af_27 : Rule := ⟨.right, some "见义勇为专项资金管理机构垫付相关费的", none, "在垫付金额范围内依法向加害人、其他责任人追偿"⟩
theorem rule_510a1c28f8af_27 (x : Request) :
    basis check_510a1c28f8af_27 x = .entitled ↔ established check_510a1c28f8af_27 x :=
  basis_iff check_510a1c28f8af_27 x
example : tests check_510a1c28f8af_27 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
