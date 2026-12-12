import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第五十八条（节选）　客运车辆发生较大以上的道路运输生产安全事故且负同等以上责任的，或者经公安机关交通管理部门通报发生超员百分之五十以上的，原作出道路运输许可的机构应当立即收回配发该车的牌证。
立即办理
-/
def check_5a4237eca946_58 : Rule := ⟨.time, "客运车辆发生较大以上的道路运输生产安全事故且负同等以上责任的，或者经公安机关交通管理部门通报发生超员百分之五十以上的，原作出道路运输许可的机构", "立即", "收回配发该车的牌证"⟩
theorem rule_5a4237eca946_58 (e : Evidence) :
    review check_5a4237eca946_58 e = .complete ↔ fulfilled check_5a4237eca946_58 e :=
  complete_iff check_5a4237eca946_58 e
example : tests check_5a4237eca946_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文节选
第九条（节选）　登记机构应当向社会公布其名称、地址、联系方式、工作时间等。
社会公开
-/
def check_4c08378a8bc7_9 : Rule := ⟨.publicNotice, "登记机构", "向社会", "公布其名称、地址、联系方式、工作时间等"⟩
theorem rule_4c08378a8bc7_9 (e : Evidence) :
    review check_4c08378a8bc7_9 e = .complete ↔ fulfilled check_4c08378a8bc7_9 e :=
  complete_iff check_4c08378a8bc7_9 e
example : tests check_4c08378a8bc7_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文节选
第十条（节选）　地方红十字会委托的登记单位应当定期将遗体捐献登记情况报告所委托的红十字会，
周期办理
-/
def check_4c08378a8bc7_10 : Rule := ⟨.period, "地方红十字会委托的登记单位", "定期", "将遗体捐献登记情况报告所委托的红十字会"⟩
theorem rule_4c08378a8bc7_10 (e : Evidence) :
    review check_4c08378a8bc7_10 e = .complete ↔ fulfilled check_4c08378a8bc7_10 e :=
  complete_iff check_4c08378a8bc7_10 e
example : tests check_4c08378a8bc7_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文节选
第十二条（节选）　登记机构应当及时予以变更或者撤销。
及时办理
-/
def check_4c08378a8bc7_12 : Rule := ⟨.time, "登记机构", "及时", "予以变更或者撤销"⟩
theorem rule_4c08378a8bc7_12 (e : Evidence) :
    review check_4c08378a8bc7_12 e = .complete ↔ fulfilled check_4c08378a8bc7_12 e :=
  complete_iff check_4c08378a8bc7_12 e
example : tests check_4c08378a8bc7_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省闽台关系档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916e1f640542ea
原文节选
第十四条（节选）　捐赠重要、珍贵闽台关系档案的，接受捐赠的单位应当按照有关规定给予奖励。
依指定依据办理
-/
def check_ed8422b99659_14 : Rule := ⟨.basis, "捐赠重要、珍贵闽台关系档案的，接受捐赠的单位", "按照有关规定", "给予奖励"⟩
theorem rule_ed8422b99659_14 (e : Evidence) :
    review check_ed8422b99659_14 e = .complete ↔ fulfilled check_ed8422b99659_14 e :=
  complete_iff check_ed8422b99659_14 e
example : tests check_ed8422b99659_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省闽台关系档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916e1f640542ea
原文节选
第二十二条（节选）　接到举报的档案主管部门或者有关机关应当及时处理并向举报人反馈。
及时办理
-/
def check_ed8422b99659_22 : Rule := ⟨.time, "接到举报的档案主管部门或者有关机关", "及时", "处理并向举报人反馈"⟩
theorem rule_ed8422b99659_22 (e : Evidence) :
    review check_ed8422b99659_22 e = .complete ↔ fulfilled check_ed8422b99659_22 e :=
  complete_iff check_ed8422b99659_22 e
example : tests check_ed8422b99659_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第五条（节选）　闽江、九龙江流域各级河湖长应当依照法规、规章规定履行职责，
依指定依据办理
-/
def check_c69bb6a47609_5 : Rule := ⟨.basis, "闽江、九龙江流域各级河湖长", "依照法规、规章规定", "履行职责"⟩
theorem rule_c69bb6a47609_5 (e : Evidence) :
    review check_c69bb6a47609_5 e = .complete ↔ fulfilled check_c69bb6a47609_5 e :=
  complete_iff check_c69bb6a47609_5 e
example : tests check_c69bb6a47609_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第二十一条（节选）　闽江、九龙江流域县级以上地方人民政府及其有关部门应当定期调查评估、监测地下水资源状况，
周期办理
-/
def check_c69bb6a47609_21 : Rule := ⟨.period, "闽江、九龙江流域县级以上地方人民政府及其有关部门", "定期", "调查评估、监测地下水资源状况"⟩
theorem rule_c69bb6a47609_21 (e : Evidence) :
    review check_c69bb6a47609_21 e = .complete ↔ fulfilled check_c69bb6a47609_21 e :=
  complete_iff check_c69bb6a47609_21 e
example : tests check_c69bb6a47609_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第二十七条（节选）　在闽江、九龙江流域江河新设、改设或者扩大排污口，应当按照国家有关规定报经有管理权限的生态环境主管部门依法批准。
依指定依据办理
-/
def check_c69bb6a47609_27 : Rule := ⟨.basis, "在闽江、九龙江流域江河新设、改设或者扩大排污口，", "按照国家有关规定", "报经有管理权限的生态环境主管部门依法批准"⟩
theorem rule_c69bb6a47609_27 (e : Evidence) :
    review check_c69bb6a47609_27 e = .complete ↔ fulfilled check_c69bb6a47609_27 e :=
  complete_iff check_c69bb6a47609_27 e
example : tests check_c69bb6a47609_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文节选
第三十七条（节选）　海上养殖业主应当按照防御台风方案的要求和有关规定组织有关人员安全撤离；
依指定依据办理
-/
def check_f0948cd3f72e_37 : Rule := ⟨.basis, "海上养殖业主", "按照防御台风方案的要求和有关规定", "组织有关人员安全撤离"⟩
theorem rule_f0948cd3f72e_37 (e : Evidence) :
    review check_f0948cd3f72e_37 e = .complete ↔ fulfilled check_f0948cd3f72e_37 e :=
  complete_iff check_f0948cd3f72e_37 e
example : tests check_f0948cd3f72e_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第十一条（节选）　核电站、大型水库大坝、跨江跨海特大桥梁和大型公共建筑，应当按照国家规定设置强震动监测设施。
依指定依据办理
-/
def check_184ed64d7549_11 : Rule := ⟨.basis, "核电站、大型水库大坝、跨江跨海特大桥梁和大型公共建筑，", "按照国家规定", "设置强震动监测设施"⟩
theorem rule_184ed64d7549_11 (e : Evidence) :
    review check_184ed64d7549_11 e = .complete ↔ fulfilled check_184ed64d7549_11 e :=
  complete_iff check_184ed64d7549_11 e
example : tests check_184ed64d7549_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第十八条（节选）　设区的市、县（市、区）人民政府负责管理地震工作的部门或者机构应当及时将可能与地震有关的异常现象调查核实情况向省地震工作主管部门报告。
及时办理
-/
def check_184ed64d7549_18 : Rule := ⟨.time, "设区的市、县（市、区）人民政府负责管理地震工作的部门或者机构", "及时", "将可能与地震有关的异常现象调查核实情况向省地震工作主管部门报告"⟩
theorem rule_184ed64d7549_18 (e : Evidence) :
    review check_184ed64d7549_18 e = .complete ↔ fulfilled check_184ed64d7549_18 e :=
  complete_iff check_184ed64d7549_18 e
example : tests check_184ed64d7549_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第四十五条（节选）　重大、较大及一般地震灾害发生后，省人民政府应当根据国家规定组织编制地震灾后恢复重建规划，
依指定依据办理
-/
def check_184ed64d7549_45 : Rule := ⟨.basis, "重大、较大及一般地震灾害发生后，省人民政府", "根据国家规定", "组织编制地震灾后恢复重建规划"⟩
theorem rule_184ed64d7549_45 (e : Evidence) :
    review check_184ed64d7549_45 e = .complete ↔ fulfilled check_184ed64d7549_45 e :=
  complete_iff check_184ed64d7549_45 e
example : tests check_184ed64d7549_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文节选
第二十条（节选）　在保护单位工作的代表性传承人还应当及时完成本单位安排的传承任务。
及时办理
-/
def check_a7b32e078eb1_20 : Rule := ⟨.time, "在保护单位工作的代表性传承人还", "及时", "完成本单位安排的传承任务"⟩
theorem rule_a7b32e078eb1_20 (e : Evidence) :
    review check_a7b32e078eb1_20 e = .complete ↔ fulfilled check_a7b32e078eb1_20 e :=
  complete_iff check_a7b32e078eb1_20 e
example : tests check_a7b32e078eb1_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第七条（节选）　政府相关部门应当及时提供财政预算、金融、审计、税务、统计、社会保障、国有资产等方面数据、资料，
及时办理
-/
def check_d4eef2272051_7 : Rule := ⟨.time, "政府相关部门", "及时", "提供财政预算、金融、审计、税务、统计、社会保障、国有资产等方面数据、资料"⟩
theorem rule_d4eef2272051_7 (e : Evidence) :
    review check_d4eef2272051_7 e = .complete ↔ fulfilled check_d4eef2272051_7 e :=
  complete_iff check_d4eef2272051_7 e
example : tests check_d4eef2272051_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427f6044548f
原文节选
第十四条（节选）　公安机关应当及时将未成年学生的有关情况告知教育行政部门。
及时办理
-/
def check_9e5c80193a1b_14 : Rule := ⟨.time, "公安机关", "及时", "将未成年学生的有关情况告知教育行政部门"⟩
theorem rule_9e5c80193a1b_14 (e : Evidence) :
    review check_9e5c80193a1b_14 e = .complete ↔ fulfilled check_9e5c80193a1b_14 e :=
  complete_iff check_9e5c80193a1b_14 e
example : tests check_9e5c80193a1b_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第二十四条（节选）　风景名胜区内建设项目应当依照有关法律、法规的规定办理相关核准、规划、用地和环境影响评价等审批手续。
依指定依据办理
-/
def check_73e408255b19_24 : Rule := ⟨.basis, "风景名胜区内建设项目", "依照有关法律、法规的规定", "办理相关核准、规划、用地和环境影响评价等审批手续"⟩
theorem rule_73e408255b19_24 (e : Evidence) :
    review check_73e408255b19_24 e = .complete ↔ fulfilled check_73e408255b19_24 e :=
  complete_iff check_73e408255b19_24 e
example : tests check_73e408255b19_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第三十二条（节选）　国家级风景名胜区管理机构应当每年向国务院住房和城乡建设主管部门报送风景名胜区规划实施和土地、森林等自然资源保护的情况；
逐年办理
-/
def check_73e408255b19_32 : Rule := ⟨.period, "国家级风景名胜区管理机构", "每年", "向国务院住房和城乡建设主管部门报送风景名胜区规划实施和土地、森林等自然资源保护的情况"⟩
theorem rule_73e408255b19_32 (e : Evidence) :
    review check_73e408255b19_32 e = .complete ↔ fulfilled check_73e408255b19_32 e :=
  complete_iff check_73e408255b19_32 e
example : tests check_73e408255b19_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第七十二条（节选）　食品检验机构接受生产经营者委托对食品、食品添加剂、食品相关产品进行检验时，发现存在添加违禁物质等重大食品安全问题时，应当及时向食品安全监督管理部门报告。
及时办理
-/
def check_13c31f72871c_72 : Rule := ⟨.time, "食品检验机构接受生产经营者委托对食品、食品添加剂、食品相关产品进行检验时，发现存在添加违禁物质等重大食品安全问题时，", "及时", "向食品安全监督管理部门报告"⟩
theorem rule_13c31f72871c_72 (e : Evidence) :
    review check_13c31f72871c_72 e = .complete ↔ fulfilled check_13c31f72871c_72 e :=
  complete_iff check_13c31f72871c_72 e
example : tests check_13c31f72871c_72 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
