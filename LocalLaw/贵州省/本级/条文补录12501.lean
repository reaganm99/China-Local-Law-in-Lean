import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第五十七条（节选）　国家机关及其工作人员不履行人民调解工作指导职责，或者在指导人民调解工作中存在违法行为，情节轻微的，由上级机关，主管部门，任免机关、单位或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
程度条件与前段情形分开核对
-/
def check_b073536c1d8f_57 : Rule :=
  ⟨"国家机关及其工作人员不履行人民调解工作指导职责，或者在指导人民调解工作中存在违法行为，情节轻微的", "由上级机关，主管部门，任免机关、单位或者监察机关责令改正", "情节严重的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .degree⟩
theorem rule_b073536c1d8f_57 (e : Evidence) :
    ((review check_b073536c1d8f_57 e).1 = .refer check_b073536c1d8f_57.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b073536c1d8f_57.first = .yes) ∧
    ((review check_b073536c1d8f_57 e).2 = .refer check_b073536c1d8f_57.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b073536c1d8f_57.second = .yes ∧ additional check_b073536c1d8f_57 e = .yes) :=
  review_iff check_b073536c1d8f_57 e
set_option maxRecDepth 4096 in
example : tests check_b073536c1d8f_57 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文节选
第四十一条（节选）　职工方协商代表在协商和签订工资集体合同过程中违反本条例相关规定的，企业工会或者上级工会应当责令改正；拒不改正的，提请职工代表大会或者职工大会撤销其协商代表资格。
后续条件和初始情形分开核对
-/
def check_4b1ba96c0783_41 : Rule :=
  ⟨"职工方协商代表在协商和签订工资集体合同过程中违反本条例相关规定的", "企业工会或者上级工会应当责令改正", "拒不改正的", "提请职工代表大会或者职工大会撤销其协商代表资格", .later⟩
theorem rule_4b1ba96c0783_41 (e : Evidence) :
    ((review check_4b1ba96c0783_41 e).1 = .refer check_4b1ba96c0783_41.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4b1ba96c0783_41.first = .yes) ∧
    ((review check_4b1ba96c0783_41 e).2 = .refer check_4b1ba96c0783_41.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4b1ba96c0783_41.second = .yes ∧ additional check_4b1ba96c0783_41 e = .yes) :=
  review_iff check_4b1ba96c0783_41 e
set_option maxRecDepth 4096 in
example : tests check_4b1ba96c0783_41 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
原文节选
第三十三条（节选）　企业违反本条例规定的，由县级以上地方总工会要求其限期改正；逾期不改或者拒不改正的，由县级以上地方总工会通报批评，并提请县级以上人民政府有关部门依法处理。
后续条件和初始情形分开核对
-/
def check_4217b32fbe9f_33 : Rule :=
  ⟨"企业违反本条例规定的", "由县级以上地方总工会要求其限期改正", "逾期不改或者拒不改正的", "由县级以上地方总工会通报批评，并提请县级以上人民政府有关部门依法处理", .later⟩
theorem rule_4217b32fbe9f_33 (e : Evidence) :
    ((review check_4217b32fbe9f_33 e).1 = .refer check_4217b32fbe9f_33.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4217b32fbe9f_33.first = .yes) ∧
    ((review check_4217b32fbe9f_33 e).2 = .refer check_4217b32fbe9f_33.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4217b32fbe9f_33.second = .yes ∧ additional check_4217b32fbe9f_33 e = .yes) :=
  review_iff check_4217b32fbe9f_33 e
set_option maxRecDepth 4096 in
example : tests check_4217b32fbe9f_33 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《贵州省信息基础设施条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471
原文节选
第四十一条（节选）　国家机关及其工作人员未按照本条例履行监督管理职责或者有其他滥用职权、玩忽职守、徇私舞弊行为，情节轻微的，由上级机关，主管部门，任免机关、单位或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
程度条件与前段情形分开核对
-/
def check_ab2b47c563df_41 : Rule :=
  ⟨"国家机关及其工作人员未按照本条例履行监督管理职责或者有其他滥用职权、玩忽职守、徇私舞弊行为，情节轻微的", "由上级机关，主管部门，任免机关、单位或者监察机关责令改正", "情节严重的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .degree⟩
theorem rule_ab2b47c563df_41 (e : Evidence) :
    ((review check_ab2b47c563df_41 e).1 = .refer check_ab2b47c563df_41.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ab2b47c563df_41.first = .yes) ∧
    ((review check_ab2b47c563df_41 e).2 = .refer check_ab2b47c563df_41.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ab2b47c563df_41.second = .yes ∧ additional check_ab2b47c563df_41 e = .yes) :=
  review_iff check_ab2b47c563df_41 e
set_option maxRecDepth 4096 in
example : tests check_ab2b47c563df_41 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第八十二条（节选）　国家机关及其工作人员未按照本条例履行监督管理职责或者有其他滥用职权、玩忽职守、徇私舞弊行为，情节轻微的，由上级机关，主管部门，任免机关、单位或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
程度条件与前段情形分开核对
-/
def check_452161a4cf5b_82 : Rule :=
  ⟨"国家机关及其工作人员未按照本条例履行监督管理职责或者有其他滥用职权、玩忽职守、徇私舞弊行为，情节轻微的", "由上级机关，主管部门，任免机关、单位或者监察机关责令改正", "情节严重的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .degree⟩
theorem rule_452161a4cf5b_82 (e : Evidence) :
    ((review check_452161a4cf5b_82 e).1 = .refer check_452161a4cf5b_82.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_452161a4cf5b_82.first = .yes) ∧
    ((review check_452161a4cf5b_82 e).2 = .refer check_452161a4cf5b_82.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_452161a4cf5b_82.second = .yes ∧ additional check_452161a4cf5b_82 e = .yes) :=
  review_iff check_452161a4cf5b_82 e
set_option maxRecDepth 4096 in
example : tests check_452161a4cf5b_82 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《贵州省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd675a3e69
原文节选
第十三条（节选）　集体经济组织直接经营集体资产的，必须明确经营责任和经营目标，由专人负责；采取承包、租赁、联营、入股等方式经营的，应当签订书面合同。
两处明示条件及对应事项核对
-/
def check_32375b969118_13 : Rule :=
  ⟨"集体经济组织直接经营集体资产的", "必须明确经营责任和经营目标，由专人负责", "采取承包、租赁、联营、入股等方式经营的", "应当签订书面合同", .independent⟩
theorem rule_32375b969118_13 (e : Evidence) :
    ((review check_32375b969118_13 e).1 = .refer check_32375b969118_13.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_32375b969118_13.first = .yes) ∧
    ((review check_32375b969118_13 e).2 = .refer check_32375b969118_13.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_32375b969118_13.second = .yes ∧ additional check_32375b969118_13 e = .yes) :=
  review_iff check_32375b969118_13 e
set_option maxRecDepth 4096 in
example : tests check_32375b969118_13 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第四十五条（节选）　质询案以口头答复的，由受质询机关的负责人到会答复；质询案以书面答复的，由受质询机关的负责人签署。
两处明示条件及对应事项核对
-/
def check_dd21c7ed0347_45 : Rule :=
  ⟨"质询案以口头答复的", "由受质询机关的负责人到会答复", "质询案以书面答复的", "由受质询机关的负责人签署", .independent⟩
theorem rule_dd21c7ed0347_45 (e : Evidence) :
    ((review check_dd21c7ed0347_45 e).1 = .refer check_dd21c7ed0347_45.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_dd21c7ed0347_45.first = .yes) ∧
    ((review check_dd21c7ed0347_45 e).2 = .refer check_dd21c7ed0347_45.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_dd21c7ed0347_45.second = .yes ∧ additional check_dd21c7ed0347_45 e = .yes) :=
  review_iff check_dd21c7ed0347_45 e
set_option maxRecDepth 4096 in
example : tests check_dd21c7ed0347_45 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文节选
第十六条（节选）　燃气经营许可颁证机关依法对燃气经营者从事燃气经营许可的事项进行监督检查，经检查不符合许可条件的，责令限期整改；拒不整改或者整改后仍达不到许可条件的，由颁证机关撤销燃气经营许可证。
后续条件和初始情形分开核对
-/
def check_fd9490a6d090_16 : Rule :=
  ⟨"燃气经营许可颁证机关依法对燃气经营者从事燃气经营许可的事项进行监督检查，经检查不符合许可条件的", "责令限期整改", "拒不整改或者整改后仍达不到许可条件的", "由颁证机关撤销燃气经营许可证", .later⟩
theorem rule_fd9490a6d090_16 (e : Evidence) :
    ((review check_fd9490a6d090_16 e).1 = .refer check_fd9490a6d090_16.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_fd9490a6d090_16.first = .yes) ∧
    ((review check_fd9490a6d090_16 e).2 = .refer check_fd9490a6d090_16.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_fd9490a6d090_16.second = .yes ∧ additional check_fd9490a6d090_16 e = .yes) :=
  review_iff check_fd9490a6d090_16 e
set_option maxRecDepth 4096 in
example : tests check_fd9490a6d090_16 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《贵州省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868427b26f3
原文节选
第二十五条（节选）　建设单位经批准征收基本农田1年未动工兴建的，应当按照基本农田年产值1至1倍缴纳闲置费；连续2年未使用的，经国务院批准，由县级以上人民政府无偿收回用地单位的土地使用权。
两处明示条件及对应事项核对
-/
def check_a5f4787c5811_25 : Rule :=
  ⟨"建设单位经批准征收基本农田1年未动工兴建的", "应当按照基本农田年产值1至1倍缴纳闲置费", "连续2年未使用的", "经国务院批准，由县级以上人民政府无偿收回用地单位的土地使用权", .independent⟩
theorem rule_a5f4787c5811_25 (e : Evidence) :
    ((review check_a5f4787c5811_25 e).1 = .refer check_a5f4787c5811_25.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a5f4787c5811_25.first = .yes) ∧
    ((review check_a5f4787c5811_25 e).2 = .refer check_a5f4787c5811_25.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a5f4787c5811_25.second = .yes ∧ additional check_a5f4787c5811_25 e = .yes) :=
  review_iff check_a5f4787c5811_25 e
set_option maxRecDepth 4096 in
example : tests check_a5f4787c5811_25 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第六十三条（节选）　生产经营单位的生产经营场所不符合本条例第十九条第一款规定的，责令限期改正；逾期未改正的，责令停产停业整顿。
后续条件和初始情形分开核对
-/
def check_440172a91365_63 : Rule :=
  ⟨"生产经营单位的生产经营场所不符合本条例第十九条第一款规定的", "责令限期改正", "逾期未改正的", "责令停产停业整顿", .later⟩
theorem rule_440172a91365_63 (e : Evidence) :
    ((review check_440172a91365_63 e).1 = .refer check_440172a91365_63.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_440172a91365_63.first = .yes) ∧
    ((review check_440172a91365_63 e).2 = .refer check_440172a91365_63.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_440172a91365_63.second = .yes ∧ additional check_440172a91365_63 e = .yes) :=
  review_iff check_440172a91365_63 e
set_option maxRecDepth 4096 in
example : tests check_440172a91365_63 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第四十七条（节选）　国家机关及其工作人员未按照本办法履行职责或者有其他滥用职权、玩忽职守、徇私舞弊行为，情节轻微的，由上级机关，主管部门，任免机关、单位或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
程度条件与前段情形分开核对
-/
def check_8c87335f528a_47 : Rule :=
  ⟨"国家机关及其工作人员未按照本办法履行职责或者有其他滥用职权、玩忽职守、徇私舞弊行为，情节轻微的", "由上级机关，主管部门，任免机关、单位或者监察机关责令改正", "情节严重的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .degree⟩
theorem rule_8c87335f528a_47 (e : Evidence) :
    ((review check_8c87335f528a_47 e).1 = .refer check_8c87335f528a_47.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8c87335f528a_47.first = .yes) ∧
    ((review check_8c87335f528a_47 e).2 = .refer check_8c87335f528a_47.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8c87335f528a_47.second = .yes ∧ additional check_8c87335f528a_47 e = .yes) :=
  review_iff check_8c87335f528a_47 e
set_option maxRecDepth 4096 in
example : tests check_8c87335f528a_47 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《贵州省工伤保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6862b157e
原文节选
第二十四条（节选）　工伤职工工作时间不足12个月的，其工伤待遇按照实际工作月数的月平均工资计算；工伤职工工作时间不足1个月的，其工伤待遇按照其1个月的工资计算。
两处明示条件及对应事项核对
-/
def check_7494040a8b7c_24 : Rule :=
  ⟨"工伤职工工作时间不足12个月的", "其工伤待遇按照实际工作月数的月平均工资计算", "工伤职工工作时间不足1个月的", "其工伤待遇按照其1个月的工资计算", .independent⟩
theorem rule_7494040a8b7c_24 (e : Evidence) :
    ((review check_7494040a8b7c_24 e).1 = .refer check_7494040a8b7c_24.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_7494040a8b7c_24.first = .yes) ∧
    ((review check_7494040a8b7c_24 e).2 = .refer check_7494040a8b7c_24.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_7494040a8b7c_24.second = .yes ∧ additional check_7494040a8b7c_24 e = .yes) :=
  review_iff check_7494040a8b7c_24 e
set_option maxRecDepth 4096 in
example : tests check_7494040a8b7c_24 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第四十四条（节选）　实行工程监理的，由监理人员见证；未实行工程监理的，由建设单位技术人员见证。
两处明示条件及对应事项核对
-/
def check_314e16b7b217_44 : Rule :=
  ⟨"实行工程监理的", "由监理人员见证", "未实行工程监理的", "由建设单位技术人员见证", .independent⟩
theorem rule_314e16b7b217_44 (e : Evidence) :
    ((review check_314e16b7b217_44 e).1 = .refer check_314e16b7b217_44.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_314e16b7b217_44.first = .yes) ∧
    ((review check_314e16b7b217_44 e).2 = .refer check_314e16b7b217_44.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_314e16b7b217_44.second = .yes ∧ additional check_314e16b7b217_44 e = .yes) :=
  review_iff check_314e16b7b217_44 e
set_option maxRecDepth 4096 in
example : tests check_314e16b7b217_44 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文节选
第四十七条（节选）　违反本条例规定，提名单位或者个人提供虚假数据、材料，协助他人骗取省科学技术奖的，由省人民政府科学技术行政部门给予通报批评；情节严重的，暂停或者取消其提名资格，并对有关责任人员依法给予处分。
程度条件与前段情形分开核对
-/
def check_48c96caf5639_47 : Rule :=
  ⟨"违反本条例规定，提名单位或者个人提供虚假数据、材料，协助他人骗取省科学技术奖的", "由省人民政府科学技术行政部门给予通报批评", "情节严重的", "暂停或者取消其提名资格，并对有关责任人员依法给予处分", .degree⟩
theorem rule_48c96caf5639_47 (e : Evidence) :
    ((review check_48c96caf5639_47 e).1 = .refer check_48c96caf5639_47.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_48c96caf5639_47.first = .yes) ∧
    ((review check_48c96caf5639_47 e).2 = .refer check_48c96caf5639_47.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_48c96caf5639_47.second = .yes ∧ additional check_48c96caf5639_47 e = .yes) :=
  review_iff check_48c96caf5639_47 e
set_option maxRecDepth 4096 in
example : tests check_48c96caf5639_47 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《贵州省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862eb01a602898
原文节选
第二十七条（节选）　国家机关及其工作人员未按照本条例履行职责或者有其他滥用职权、玩忽职守、徇私舞弊行为，情节轻微的，由上级机关，主管部门，任免机关、单位或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
程度条件与前段情形分开核对
-/
def check_ea27cbe79a97_27 : Rule :=
  ⟨"国家机关及其工作人员未按照本条例履行职责或者有其他滥用职权、玩忽职守、徇私舞弊行为，情节轻微的", "由上级机关，主管部门，任免机关、单位或者监察机关责令改正", "情节严重的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .degree⟩
theorem rule_ea27cbe79a97_27 (e : Evidence) :
    ((review check_ea27cbe79a97_27 e).1 = .refer check_ea27cbe79a97_27.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ea27cbe79a97_27.first = .yes) ∧
    ((review check_ea27cbe79a97_27 e).2 = .refer check_ea27cbe79a97_27.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ea27cbe79a97_27.second = .yes ∧ additional check_ea27cbe79a97_27 e = .yes) :=
  review_iff check_ea27cbe79a97_27 e
set_option maxRecDepth 4096 in
example : tests check_ea27cbe79a97_27 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第六十七条（节选）　国家机关及其工作人员未按照本条例履行法定职责或者有其他滥用职权、玩忽职守、徇私舞弊行为，情节轻微的，由上级机关，主管部门，任免机关、单位或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
程度条件与前段情形分开核对
-/
def check_46c6e8b741f1_67 : Rule :=
  ⟨"国家机关及其工作人员未按照本条例履行法定职责或者有其他滥用职权、玩忽职守、徇私舞弊行为，情节轻微的", "由上级机关，主管部门，任免机关、单位或者监察机关责令改正", "情节严重的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .degree⟩
theorem rule_46c6e8b741f1_67 (e : Evidence) :
    ((review check_46c6e8b741f1_67 e).1 = .refer check_46c6e8b741f1_67.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_46c6e8b741f1_67.first = .yes) ∧
    ((review check_46c6e8b741f1_67 e).2 = .refer check_46c6e8b741f1_67.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_46c6e8b741f1_67.second = .yes ∧ additional check_46c6e8b741f1_67 e = .yes) :=
  review_iff check_46c6e8b741f1_67 e
set_option maxRecDepth 4096 in
example : tests check_46c6e8b741f1_67 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文节选
第四十八条（节选）　违反本条例第十六条第二款规定的，责令十五日内进行整改；逾期未整改的，责令停业整顿。
后续条件和初始情形分开核对
-/
def check_af7c70afe5e8_48 : Rule :=
  ⟨"违反本条例第十六条第二款规定的", "责令十五日内进行整改", "逾期未整改的", "责令停业整顿", .later⟩
theorem rule_af7c70afe5e8_48 (e : Evidence) :
    ((review check_af7c70afe5e8_48 e).1 = .refer check_af7c70afe5e8_48.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_af7c70afe5e8_48.first = .yes) ∧
    ((review check_af7c70afe5e8_48 e).2 = .refer check_af7c70afe5e8_48.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_af7c70afe5e8_48.second = .yes ∧ additional check_af7c70afe5e8_48 e = .yes) :=
  review_iff check_af7c70afe5e8_48 e
set_option maxRecDepth 4096 in
example : tests check_af7c70afe5e8_48 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

end LocalLaw.Supplement
