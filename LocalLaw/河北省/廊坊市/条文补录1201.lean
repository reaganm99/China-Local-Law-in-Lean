import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第六十条（节选）　接到举报的有关主管部门，应当及时调查处理。
及时办理
-/
def check_e6dcb20bf463_60 : Rule := ⟨.time, "接到举报的有关主管部门，", "及时", "调查处理"⟩
theorem rule_e6dcb20bf463_60 (e : Evidence) :
    review check_e6dcb20bf463_60 e = .complete ↔ fulfilled check_e6dcb20bf463_60 e :=
  complete_iff check_e6dcb20bf463_60 e
example : tests check_e6dcb20bf463_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《廊坊市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179076241695f6a
原文节选
第二十三条（节选）　犬只伤害他人的，养犬人应当立即将受害人送至医疗机构诊治并先行垫付医疗费用，
立即办理
-/
def check_c37eababe586_23 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将受害人送至医疗机构诊治并先行垫付医疗费用"⟩
theorem rule_c37eababe586_23 (e : Evidence) :
    review check_c37eababe586_23 e = .complete ↔ fulfilled check_c37eababe586_23 e :=
  complete_iff check_c37eababe586_23 e
example : tests check_c37eababe586_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《廊坊市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d526eb5674993
原文节选
第三十八条（节选）　民政部门应当定期开展养老服务行业统计工作，
周期办理
-/
def check_33cafc872240_38 : Rule := ⟨.period, "民政部门", "定期", "开展养老服务行业统计工作"⟩
theorem rule_33cafc872240_38 (e : Evidence) :
    review check_33cafc872240_38 e = .complete ↔ fulfilled check_33cafc872240_38 e :=
  complete_iff check_33cafc872240_38 e
example : tests check_33cafc872240_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第三十六条（节选）　县（市、区）人民政府交通运输主管部门应当会同同级农业农村、供销、邮政、乡村振兴等部门编制县域农村物流三级网络节点体系发展规划。
会同办理
-/
def check_3fee6be7c462_36 : Rule := ⟨.joint, "县（市、区）人民政府交通运输主管部门", "会同同级农业农村、供销、邮政、乡村振兴等部门", "编制县域农村物流三级网络节点体系发展规划"⟩
theorem rule_3fee6be7c462_36 (e : Evidence) :
    review check_3fee6be7c462_36 e = .complete ↔ fulfilled check_3fee6be7c462_36 e :=
  complete_iff check_3fee6be7c462_36 e
example : tests check_3fee6be7c462_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《廊坊市加强大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291df63e609b2
原文节选
第十一条（节选）　在用机动车所有人或者使用人应当按照国家和本省规定对机动车进行定期排放检验，
依指定依据办理
-/
def check_e3cf3aa6b199_11 : Rule := ⟨.basis, "在用机动车所有人或者使用人", "按照国家和本省规定", "对机动车进行定期排放检验"⟩
theorem rule_e3cf3aa6b199_11 (e : Evidence) :
    review check_e3cf3aa6b199_11 e = .complete ↔ fulfilled check_e3cf3aa6b199_11 e :=
  complete_iff check_e3cf3aa6b199_11 e
example : tests check_e3cf3aa6b199_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文节选
第二十八条（节选）　维修道路及其附属设施，清疏排水管道、打捞河道漂浮物以及清理窨井淤泥产生的废弃物，作业单位应当及时清运、处理，
及时办理
-/
def check_7b42560fa6aa_28 : Rule := ⟨.time, "维修道路及其附属设施，清疏排水管道、打捞河道漂浮物以及清理窨井淤泥产生的废弃物，作业单位", "及时", "清运、处理"⟩
theorem rule_7b42560fa6aa_28 (e : Evidence) :
    review check_7b42560fa6aa_28 e = .complete ↔ fulfilled check_7b42560fa6aa_28 e :=
  complete_iff check_7b42560fa6aa_28 e
example : tests check_7b42560fa6aa_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文节选
第十四条（节选）　尚未具备登记条件的志愿服务组织，应当按照有关规定向依法登记的志愿服务组织申请成为其团体会员或者分支机构。
依指定依据办理
-/
def check_17ad3fe628fc_14 : Rule := ⟨.basis, "尚未具备登记条件的志愿服务组织，", "按照有关规定", "向依法登记的志愿服务组织申请成为其团体会员或者分支机构"⟩
theorem rule_17ad3fe628fc_14 (e : Evidence) :
    review check_17ad3fe628fc_14 e = .complete ↔ fulfilled check_17ad3fe628fc_14 e :=
  complete_iff check_17ad3fe628fc_14 e
example : tests check_17ad3fe628fc_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文节选
第二十八条（节选）　发生重大安全和服务阻断等突发事件后，经营快递业务的企业应当及时开展应急处置工作，
及时办理
-/
def check_f974640b952f_28 : Rule := ⟨.time, "发生重大安全和服务阻断等突发事件后，经营快递业务的企业", "及时", "开展应急处置工作"⟩
theorem rule_f974640b952f_28 (e : Evidence) :
    review check_f974640b952f_28 e = .complete ↔ fulfilled check_f974640b952f_28 e :=
  complete_iff check_f974640b952f_28 e
example : tests check_f974640b952f_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文节选
第四十二条（节选）　市邮政管理部门按照国家规定履行行业统计职责，经营快递业务的企业应当及时向市邮政管理部门报送统计资料，
及时办理
-/
def check_f974640b952f_42 : Rule := ⟨.time, "市邮政管理部门按照国家规定履行行业统计职责，经营快递业务的企业", "及时", "向市邮政管理部门报送统计资料"⟩
theorem rule_f974640b952f_42 (e : Evidence) :
    review check_f974640b952f_42 e = .complete ↔ fulfilled check_f974640b952f_42 e :=
  complete_iff check_f974640b952f_42 e
example : tests check_f974640b952f_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《廊坊市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019642c6191b6b16
原文节选
第八条（节选）　教育行政部门会同自然资源和规划主管部门应当定期对教育设施专项规划实施情况进行评估，
周期办理
-/
def check_e347f538f52d_8 : Rule := ⟨.period, "教育行政部门会同自然资源和规划主管部门", "定期", "对教育设施专项规划实施情况进行评估"⟩
theorem rule_e347f538f52d_8 (e : Evidence) :
    review check_e347f538f52d_8 e = .complete ↔ fulfilled check_e347f538f52d_8 e :=
  complete_iff check_e347f538f52d_8 e
example : tests check_e347f538f52d_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第二十五条（节选）　急救中心和急救网络医院应当定期对急救救护车进行维护、保养、清洁、消毒和更新，
周期办理
-/
def check_47fff0524dc5_25 : Rule := ⟨.period, "急救中心和急救网络医院", "定期", "对急救救护车进行维护、保养、清洁、消毒和更新"⟩
theorem rule_47fff0524dc5_25 (e : Evidence) :
    review check_47fff0524dc5_25 e = .complete ↔ fulfilled check_47fff0524dc5_25 e :=
  complete_iff check_47fff0524dc5_25 e
example : tests check_47fff0524dc5_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第三十五条（节选）　院前医疗急救机构应当按照有关规定实行收费公示和结算清单制度，
依指定依据办理
-/
def check_47fff0524dc5_35 : Rule := ⟨.basis, "院前医疗急救机构", "按照有关规定", "实行收费公示和结算清单制度"⟩
theorem rule_47fff0524dc5_35 (e : Evidence) :
    review check_47fff0524dc5_35 e = .complete ↔ fulfilled check_47fff0524dc5_35 e :=
  complete_iff check_47fff0524dc5_35 e
example : tests check_47fff0524dc5_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第四十七条（节选）　急救中心及其网络医院应当定期组织开展社会急救技能培训和急救知识的宣传普及活动，
周期办理
-/
def check_47fff0524dc5_47 : Rule := ⟨.period, "急救中心及其网络医院", "定期", "组织开展社会急救技能培训和急救知识的宣传普及活动"⟩
theorem rule_47fff0524dc5_47 (e : Evidence) :
    review check_47fff0524dc5_47 e = .complete ↔ fulfilled check_47fff0524dc5_47 e :=
  complete_iff check_47fff0524dc5_47 e
example : tests check_47fff0524dc5_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
