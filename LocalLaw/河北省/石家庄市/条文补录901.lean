import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文节选
第九条（节选）　任何单位和个人有权对违法停车、违法从事停车经营等行为进行举报。
主体权利行使
-/
def check_b966712276a8_9 : Rule := ⟨.right, none, some "任何单位和个人", "对违法停车、违法从事停车经营等行为进行举报"⟩
theorem rule_b966712276a8_9 (x : Request) :
    basis check_b966712276a8_9 x = .entitled ↔ established check_b966712276a8_9 x :=
  basis_iff check_b966712276a8_9 x
example : tests check_b966712276a8_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文节选
第二十二条（节选）　居民住宅小区、学校、医院、商场、超市等停车供需矛盾突出的区域周边道路具备节假日、夜间等时段性停车条件的，公安机关交通管理部门可以设置限时、临时道路停车泊位。
条件许可行为
-/
def check_b966712276a8_22 : Rule := ⟨.may, some "居民住宅小区、学校、医院、商场、超市等停车供需矛盾突出的区域周边道路具备节假日、夜间等时段性停车条件的", some "公安机关交通管理部门", "设置限时、临时道路停车泊位"⟩
theorem rule_b966712276a8_22 (x : Request) :
    basis check_b966712276a8_22 x = .allowed ↔ established check_b966712276a8_22 x :=
  basis_iff check_b966712276a8_22 x
example : tests check_b966712276a8_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文节选
第三十七条（节选）　对不听劝阻的，沿街单位可以向所在地城市管理综合行政执法部门报告。
条件许可行为
-/
def check_b966712276a8_37 : Rule := ⟨.may, some "对不听劝阻的", some "沿街单位", "向所在地城市管理综合行政执法部门报告"⟩
theorem rule_b966712276a8_37 (x : Request) :
    basis check_b966712276a8_37 x = .allowed ↔ established check_b966712276a8_37 x :=
  basis_iff check_b966712276a8_37 x
example : tests check_b966712276a8_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《石家庄市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c2e313801
原文节选
第十一条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或向人民法院起诉。
条件许可行为
-/
def check_454495fa6375_11 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议或向人民法院起诉"⟩
theorem rule_454495fa6375_11 (x : Request) :
    basis check_454495fa6375_11 x = .allowed ↔ established check_454495fa6375_11 x :=
  basis_iff check_454495fa6375_11 x
example : tests check_454495fa6375_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《石家庄市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781e9abac0f29
原文节选
第十一条（节选）　不能提供社区固定回收站（点）所需场地的，可以设立流动回收站（点）。
条件许可行为
-/
def check_ec3a1caf3f7f_11 : Rule := ⟨.may, some "不能提供社区固定回收站（点）所需场地的", none, "设立流动回收站（点）"⟩
theorem rule_ec3a1caf3f7f_11 (x : Request) :
    basis check_ec3a1caf3f7f_11 x = .allowed ↔ established check_ec3a1caf3f7f_11 x :=
  basis_iff check_ec3a1caf3f7f_11 x
example : tests check_ec3a1caf3f7f_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第二十七条（节选）　县级以上道路运输管理机构可以在出租汽车上设置便于识别的防伪标志。
主体许可行为
-/
def check_4f130a964b2d_27 : Rule := ⟨.may, none, some "县级以上道路运输管理机构", "在出租汽车上设置便于识别的防伪标志"⟩
theorem rule_4f130a964b2d_27 (x : Request) :
    basis check_4f130a964b2d_27 x = .allowed ↔ established check_4f130a964b2d_27 x :=
  basis_iff check_4f130a964b2d_27 x
example : tests check_4f130a964b2d_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第三十条（节选）　遇有抢险救灾、突发事件或重大活动时，县级以上人民政府或有关部门可以对出租汽车实施统一调度。
条件许可行为
-/
def check_4f130a964b2d_30 : Rule := ⟨.may, some "遇有抢险救灾、突发事件或重大活动时", some "县级以上人民政府或有关部门", "对出租汽车实施统一调度"⟩
theorem rule_4f130a964b2d_30 (x : Request) :
    basis check_4f130a964b2d_30 x = .allowed ↔ established check_4f130a964b2d_30 x :=
  basis_iff check_4f130a964b2d_30 x
example : tests check_4f130a964b2d_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第十五条（节选）　市、县（市）人民政府城乡规划主管部门和镇人民政府可以组织编制重要地块的修建性详细规划。
主体许可行为
-/
def check_c9f8eb2faa87_15 : Rule := ⟨.may, none, some "市、县（市）人民政府城乡规划主管部门和镇人民政府", "组织编制重要地块的修建性详细规划"⟩
theorem rule_c9f8eb2faa87_15 (x : Request) :
    basis check_c9f8eb2faa87_15 x = .allowed ↔ established check_c9f8eb2faa87_15 x :=
  basis_iff check_c9f8eb2faa87_15 x
example : tests check_c9f8eb2faa87_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第七条（节选）　捐资、认养的单位和个人可以享受城市绿地、树木一定期限的冠名权。
主体许可行为
-/
def check_0e413a032353_7 : Rule := ⟨.may, none, some "捐资、认养的单位和个人", "享受城市绿地、树木一定期限的冠名权"⟩
theorem rule_0e413a032353_7 (x : Request) :
    basis check_0e413a032353_7 x = .allowed ↔ established check_0e413a032353_7 x :=
  basis_iff check_0e413a032353_7 x
example : tests check_0e413a032353_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第二十五条（节选）　工程建设项目进行垂直绿化、屋顶绿化和林荫停车场建设的，政府可以给予一定的政策和资金扶持。
条件许可行为
-/
def check_0e413a032353_25 : Rule := ⟨.may, some "工程建设项目进行垂直绿化、屋顶绿化和林荫停车场建设的", some "政府", "给予一定的政策和资金扶持"⟩
theorem rule_0e413a032353_25 (x : Request) :
    basis check_0e413a032353_25 x = .allowed ↔ established check_0e413a032353_25 x :=
  basis_iff check_0e413a032353_25 x
example : tests check_0e413a032353_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文节选
第五十七条（节选）　当事人对处罚决定不服的，可以依法申请复议或者提起行政诉讼。
条件许可行为
-/
def check_8483990dde02_57 : Rule := ⟨.may, some "当事人对处罚决定不服的", none, "依法申请复议或者提起行政诉讼"⟩
theorem rule_8483990dde02_57 (x : Request) :
    basis check_8483990dde02_57 x = .allowed ↔ established check_8483990dde02_57 x :=
  basis_iff check_8483990dde02_57 x
example : tests check_8483990dde02_57 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第十五条（节选）　由物业权利人实施更新的，可以采取与经营主体合作方式。
条件许可行为
-/
def check_f15c3b689913_15 : Rule := ⟨.may, some "由物业权利人实施更新的", none, "采取与经营主体合作方式"⟩
theorem rule_f15c3b689913_15 (x : Request) :
    basis check_f15c3b689913_15 x = .allowed ↔ established check_f15c3b689913_15 x :=
  basis_iff check_f15c3b689913_15 x
example : tests check_f15c3b689913_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第十八条（节选）　城市更新中需要办理不动产登记的，可以依法申请办理。
条件许可行为
-/
def check_f15c3b689913_18 : Rule := ⟨.may, some "城市更新中需要办理不动产登记的", none, "依法申请办理"⟩
theorem rule_f15c3b689913_18 (x : Request) :
    basis check_f15c3b689913_18 x = .allowed ↔ established check_f15c3b689913_18 x :=
  basis_iff check_f15c3b689913_18 x
example : tests check_f15c3b689913_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第三十七条（节选）　物业权利人拒不执行零星更新项目实施方案的，其他物业权利人、业主大会或者业主委员会可以依法向人民法院提起诉讼；
条件许可行为
-/
def check_f15c3b689913_37 : Rule := ⟨.may, some "物业权利人拒不执行零星更新项目实施方案的", some "其他物业权利人、业主大会或者业主委员会", "依法向人民法院提起诉讼"⟩
theorem rule_f15c3b689913_37 (x : Request) :
    basis check_f15c3b689913_37 x = .allowed ↔ established check_f15c3b689913_37 x :=
  basis_iff check_f15c3b689913_37 x
example : tests check_f15c3b689913_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文节选
第二十九条（节选）　逾期不接受处理的，城市管理综合行政执法部门可以在登记后依法进行拍卖或者变卖；
条件许可行为
-/
def check_9a37abb5fb9a_29 : Rule := ⟨.may, some "逾期不接受处理的", some "城市管理综合行政执法部门", "在登记后依法进行拍卖或者变卖"⟩
theorem rule_9a37abb5fb9a_29 (x : Request) :
    basis check_9a37abb5fb9a_29 x = .allowed ↔ established check_9a37abb5fb9a_29 x :=
  basis_iff check_9a37abb5fb9a_29 x
example : tests check_9a37abb5fb9a_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文节选
第四十条（节选）　公民、法人或者其他组织发现城市管理综合行政执法人员在执法过程中有违法或者不当行为的，有权控告和检举。
条件权利行使
-/
def check_9a37abb5fb9a_40 : Rule := ⟨.right, some "公民、法人或者其他组织发现城市管理综合行政执法人员在执法过程中有违法或者不当行为的", none, "控告和检举"⟩
theorem rule_9a37abb5fb9a_40 (x : Request) :
    basis check_9a37abb5fb9a_40 x = .entitled ↔ established check_9a37abb5fb9a_40 x :=
  basis_iff check_9a37abb5fb9a_40 x
example : tests check_9a37abb5fb9a_40 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文节选
第四十一条（节选）　当事人对城市管理综合行政执法部门的行政处罚或者行政强制措施不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_9a37abb5fb9a_41 : Rule := ⟨.may, some "当事人对城市管理综合行政执法部门的行政处罚或者行政强制措施不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_9a37abb5fb9a_41 (x : Request) :
    basis check_9a37abb5fb9a_41 x = .allowed ↔ established check_9a37abb5fb9a_41 x :=
  basis_iff check_9a37abb5fb9a_41 x
example : tests check_9a37abb5fb9a_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《石家庄市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560
原文节选
第十条（节选）　中型企业、事业单位可以设办公室。
主体许可行为
-/
def check_43637c5b48e4_10 : Rule := ⟨.may, none, some "中型企业、事业单位", "设办公室"⟩
theorem rule_43637c5b48e4_10 (x : Request) :
    basis check_43637c5b48e4_10 x = .allowed ↔ established check_43637c5b48e4_10 x :=
  basis_iff check_43637c5b48e4_10 x
example : tests check_43637c5b48e4_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《石家庄市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560
原文节选
第二十二条（节选）　企业、实行企业化管理的事业单位可以设立劳动争议调解委员会。
主体许可行为
-/
def check_43637c5b48e4_22 : Rule := ⟨.may, none, some "企业、实行企业化管理的事业单位", "设立劳动争议调解委员会"⟩
theorem rule_43637c5b48e4_22 (x : Request) :
    basis check_43637c5b48e4_22 x = .allowed ↔ established check_43637c5b48e4_22 x :=
  basis_iff check_43637c5b48e4_22 x
example : tests check_43637c5b48e4_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《石家庄市岗南黄壁庄水库饮用水水源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d799320c24
原文节选
第二十七条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_4af2a121340d_27 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_4af2a121340d_27 (x : Request) :
    basis check_4af2a121340d_27 x = .allowed ↔ established check_4af2a121340d_27 x :=
  basis_iff check_4af2a121340d_27 x
example : tests check_4af2a121340d_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第四十八条（节选）　任何单位和个人有权举报生活垃圾分类投放、分类收集、分类运输、分类处理过程中的违法行为。
主体权利行使
-/
def check_675c1008128c_48 : Rule := ⟨.right, none, some "任何单位和个人", "举报生活垃圾分类投放、分类收集、分类运输、分类处理过程中的违法行为"⟩
theorem rule_675c1008128c_48 (x : Request) :
    basis check_675c1008128c_48 x = .entitled ↔ established check_675c1008128c_48 x :=
  basis_iff check_675c1008128c_48 x
example : tests check_675c1008128c_48 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《石家庄市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906771c94abf
原文节选
第四条（节选）　市、县级人民政府可以结合辖区内绿色建筑发展实际提高绿色建筑发展要求。
主体许可行为
-/
def check_28825b784aff_4 : Rule := ⟨.may, none, some "市、县级人民政府", "结合辖区内绿色建筑发展实际提高绿色建筑发展要求"⟩
theorem rule_28825b784aff_4 (x : Request) :
    basis check_28825b784aff_4 x = .allowed ↔ established check_28825b784aff_4 x :=
  basis_iff check_28825b784aff_4 x
example : tests check_28825b784aff_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
