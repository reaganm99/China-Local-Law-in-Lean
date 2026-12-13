import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文节选
第三十六条（节选）　乡镇人民代表大会代表被罢免或辞去代表职务被接受的，其代表资格终止；担任乡镇人民代表大会主席、副主席、主席团成员、代表资格审查委员会组成人员职务的，其职务相应撤销或终止。
两处明示条件及对应事项核对
-/
def check_a5e50f10c443_36 : Rule :=
  ⟨"乡镇人民代表大会代表被罢免或辞去代表职务被接受的", "其代表资格终止", "担任乡镇人民代表大会主席、副主席、主席团成员、代表资格审查委员会组成人员职务的", "其职务相应撤销或终止", .independent⟩
theorem rule_a5e50f10c443_36 (e : Evidence) :
    ((review check_a5e50f10c443_36 e).1 = .refer check_a5e50f10c443_36.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a5e50f10c443_36.first = .yes) ∧
    ((review check_a5e50f10c443_36 e).2 = .refer check_a5e50f10c443_36.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a5e50f10c443_36.second = .yes ∧ additional check_a5e50f10c443_36 e = .yes) :=
  review_iff check_a5e50f10c443_36 e
set_option maxRecDepth 4096 in
example : tests check_a5e50f10c443_36 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第五十条（节选）　选聘物业服务人的，物业服务人应当妥善保管，保证档案资料齐全，不得泄露业主信息；业主自行管理的，由自行管理组织或者机构履行保管义务。
两处明示条件及对应事项核对
-/
def check_e2ed5c52b1e0_50 : Rule :=
  ⟨"选聘物业服务人的", "物业服务人应当妥善保管，保证档案资料齐全，不得泄露业主信息", "业主自行管理的", "由自行管理组织或者机构履行保管义务", .independent⟩
theorem rule_e2ed5c52b1e0_50 (e : Evidence) :
    ((review check_e2ed5c52b1e0_50 e).1 = .refer check_e2ed5c52b1e0_50.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e2ed5c52b1e0_50.first = .yes) ∧
    ((review check_e2ed5c52b1e0_50 e).2 = .refer check_e2ed5c52b1e0_50.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e2ed5c52b1e0_50.second = .yes ∧ additional check_e2ed5c52b1e0_50 e = .yes) :=
  review_iff check_e2ed5c52b1e0_50 e
set_option maxRecDepth 4096 in
example : tests check_e2ed5c52b1e0_50 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第十五条（节选）　需要车辆绕行的，应在绕行路口设置标志；不能绕行的，应按保证通行和安全的要求修建临时便道。
两处明示条件及对应事项核对
-/
def check_847340ced319_15 : Rule :=
  ⟨"需要车辆绕行的", "应在绕行路口设置标志", "不能绕行的", "应按保证通行和安全的要求修建临时便道", .independent⟩
theorem rule_847340ced319_15 (e : Evidence) :
    ((review check_847340ced319_15 e).1 = .refer check_847340ced319_15.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_847340ced319_15.first = .yes) ∧
    ((review check_847340ced319_15 e).2 = .refer check_847340ced319_15.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_847340ced319_15.second = .yes ∧ additional check_847340ced319_15 e = .yes) :=
  review_iff check_847340ced319_15 e
set_option maxRecDepth 4096 in
example : tests check_847340ced319_15 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第四十三条（节选）　国家机关及其工作人员未依照本条例规定履行职责，情节轻微的，上级主管部门或者所在单位责令改正；情节严重的，有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
程度条件与前段情形分开核对
-/
def check_fce799a30c2e_43 : Rule :=
  ⟨"国家机关及其工作人员未依照本条例规定履行职责，情节轻微的", "上级主管部门或者所在单位责令改正", "情节严重的", "有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", .degree⟩
theorem rule_fce799a30c2e_43 (e : Evidence) :
    ((review check_fce799a30c2e_43 e).1 = .refer check_fce799a30c2e_43.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_fce799a30c2e_43.first = .yes) ∧
    ((review check_fce799a30c2e_43 e).2 = .refer check_fce799a30c2e_43.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_fce799a30c2e_43.second = .yes ∧ additional check_fce799a30c2e_43 e = .yes) :=
  review_iff check_fce799a30c2e_43 e
set_option maxRecDepth 4096 in
example : tests check_fce799a30c2e_43 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第五十四条（节选）　违反本条例规定，志愿服务组织不依法记录志愿服务信息或者出具志愿服务记录证明的，由县级以上人民政府民政部门予以警告，责令限期改正；逾期不改正的，责令限期停止活动，并可以向社会和有关单位通报。
后续条件和初始情形分开核对
-/
def check_73d48fc7b4ed_54 : Rule :=
  ⟨"违反本条例规定，志愿服务组织不依法记录志愿服务信息或者出具志愿服务记录证明的", "由县级以上人民政府民政部门予以警告，责令限期改正", "逾期不改正的", "责令限期停止活动，并可以向社会和有关单位通报", .later⟩
theorem rule_73d48fc7b4ed_54 (e : Evidence) :
    ((review check_73d48fc7b4ed_54 e).1 = .refer check_73d48fc7b4ed_54.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_73d48fc7b4ed_54.first = .yes) ∧
    ((review check_73d48fc7b4ed_54 e).2 = .refer check_73d48fc7b4ed_54.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_73d48fc7b4ed_54.second = .yes ∧ additional check_73d48fc7b4ed_54 e = .yes) :=
  review_iff check_73d48fc7b4ed_54 e
set_option maxRecDepth 4096 in
example : tests check_73d48fc7b4ed_54 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第十一条（节选）　国家出资勘查的，国家委托勘查的单位为探矿权申请人；共同出资勘查的，探矿权申请人由合同约定。
两处明示条件及对应事项核对
-/
def check_0ec45ceee83f_11 : Rule :=
  ⟨"国家出资勘查的", "国家委托勘查的单位为探矿权申请人", "共同出资勘查的", "探矿权申请人由合同约定", .independent⟩
theorem rule_0ec45ceee83f_11 (e : Evidence) :
    ((review check_0ec45ceee83f_11 e).1 = .refer check_0ec45ceee83f_11.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0ec45ceee83f_11.first = .yes) ∧
    ((review check_0ec45ceee83f_11 e).2 = .refer check_0ec45ceee83f_11.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0ec45ceee83f_11.second = .yes ∧ additional check_0ec45ceee83f_11 e = .yes) :=
  review_iff check_0ec45ceee83f_11 e
set_option maxRecDepth 4096 in
example : tests check_0ec45ceee83f_11 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第二十五条（节选）　行政机关当场出具受理或者不予受理行政许可申请书面凭证的，可以不再出具收到行政许可申请的书面凭证；行政机关当场交付准予或者不予行政许可书面决定的，可以不再出具收到、受理行政许可申请的书面凭证。
两处明示条件及对应事项核对
-/
def check_5c0b07f7e66c_25 : Rule :=
  ⟨"行政机关当场出具受理或者不予受理行政许可申请书面凭证的", "可以不再出具收到行政许可申请的书面凭证", "行政机关当场交付准予或者不予行政许可书面决定的", "可以不再出具收到、受理行政许可申请的书面凭证", .independent⟩
theorem rule_5c0b07f7e66c_25 (e : Evidence) :
    ((review check_5c0b07f7e66c_25 e).1 = .refer check_5c0b07f7e66c_25.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5c0b07f7e66c_25.first = .yes) ∧
    ((review check_5c0b07f7e66c_25 e).2 = .refer check_5c0b07f7e66c_25.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5c0b07f7e66c_25.second = .yes ∧ additional check_5c0b07f7e66c_25 e = .yes) :=
  review_iff check_5c0b07f7e66c_25 e
set_option maxRecDepth 4096 in
example : tests check_5c0b07f7e66c_25 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
