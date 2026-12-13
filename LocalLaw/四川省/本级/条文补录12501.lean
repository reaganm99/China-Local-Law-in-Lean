import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第六十七条（节选）　利用本省财政资金设立的研究开发机构、高等院校的科技成果完成人按照本条例第二十六条第一款规定实施转化的，享有协议约定的权益；按照本条例第二十六条第二款规定实施转化的，享有与实施转化相关单位协议约定的权益。
两处明示条件及对应事项核对
-/
def check_f0cd6d75015f_67 : Rule :=
  ⟨"利用本省财政资金设立的研究开发机构、高等院校的科技成果完成人按照本条例第二十六条第一款规定实施转化的", "享有协议约定的权益", "按照本条例第二十六条第二款规定实施转化的", "享有与实施转化相关单位协议约定的权益", .independent⟩
theorem rule_f0cd6d75015f_67 (e : Evidence) :
    ((review check_f0cd6d75015f_67 e).1 = .refer check_f0cd6d75015f_67.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_f0cd6d75015f_67.first = .yes) ∧
    ((review check_f0cd6d75015f_67 e).2 = .refer check_f0cd6d75015f_67.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_f0cd6d75015f_67.second = .yes ∧ additional check_f0cd6d75015f_67 e = .yes) :=
  review_iff check_f0cd6d75015f_67 e
set_option maxRecDepth 4096 in
example : tests check_f0cd6d75015f_67 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第三十六条（节选）　主任未选出的，由副主任主持工作；主任、副主任都未选出的，由居民代表会议在当选的委员中推选一人主持工作。
两处明示条件及对应事项核对
-/
def check_460ad363fe79_36 : Rule :=
  ⟨"主任未选出的", "由副主任主持工作", "主任、副主任都未选出的", "由居民代表会议在当选的委员中推选一人主持工作", .independent⟩
theorem rule_460ad363fe79_36 (e : Evidence) :
    ((review check_460ad363fe79_36 e).1 = .refer check_460ad363fe79_36.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_460ad363fe79_36.first = .yes) ∧
    ((review check_460ad363fe79_36 e).2 = .refer check_460ad363fe79_36.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_460ad363fe79_36.second = .yes ∧ additional check_460ad363fe79_36 e = .yes) :=
  review_iff check_460ad363fe79_36 e
set_option maxRecDepth 4096 in
example : tests check_460ad363fe79_36 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文节选
第二十七条（节选）　对违法的建筑物、构筑物、设施等需要强制拆除的，应当由有关行政部门予以公告，限期当事人自行拆除；当事人在法定期限内不申请行政复议或者提起行政诉讼，又不拆除的，执法部门可以依法强制拆除。
两处明示条件及对应事项核对
-/
def check_4e3d0b87b23a_27 : Rule :=
  ⟨"对违法的建筑物、构筑物、设施等需要强制拆除的", "应当由有关行政部门予以公告，限期当事人自行拆除", "当事人在法定期限内不申请行政复议或者提起行政诉讼，又不拆除的", "执法部门可以依法强制拆除", .independent⟩
theorem rule_4e3d0b87b23a_27 (e : Evidence) :
    ((review check_4e3d0b87b23a_27 e).1 = .refer check_4e3d0b87b23a_27.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4e3d0b87b23a_27.first = .yes) ∧
    ((review check_4e3d0b87b23a_27 e).2 = .refer check_4e3d0b87b23a_27.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4e3d0b87b23a_27.second = .yes ∧ additional check_4e3d0b87b23a_27 e = .yes) :=
  review_iff check_4e3d0b87b23a_27 e
set_option maxRecDepth 4096 in
example : tests check_4e3d0b87b23a_27 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第三十八条（节选）　违反本条例第二十七条规定的，责令改正；已采伐林木的，以滥伐林木行为论处。
两处明示条件及对应事项核对
-/
def check_0b15e21c1158_38 : Rule :=
  ⟨"违反本条例第二十七条规定的", "责令改正", "已采伐林木的", "以滥伐林木行为论处", .independent⟩
theorem rule_0b15e21c1158_38 (e : Evidence) :
    ((review check_0b15e21c1158_38 e).1 = .refer check_0b15e21c1158_38.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0b15e21c1158_38.first = .yes) ∧
    ((review check_0b15e21c1158_38 e).2 = .refer check_0b15e21c1158_38.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0b15e21c1158_38.second = .yes ∧ additional check_0b15e21c1158_38 e = .yes) :=
  review_iff check_0b15e21c1158_38 e
set_option maxRecDepth 4096 in
example : tests check_0b15e21c1158_38 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第六十六条（节选）　生产经营单位主要负责人违反本条例第十四条规定的，责令限期改正；逾期未改正的，责令生产经营单位停产停业整顿。
后续条件和初始情形分开核对
-/
def check_57de30009e03_66 : Rule :=
  ⟨"生产经营单位主要负责人违反本条例第十四条规定的", "责令限期改正", "逾期未改正的", "责令生产经营单位停产停业整顿", .later⟩
theorem rule_57de30009e03_66 (e : Evidence) :
    ((review check_57de30009e03_66 e).1 = .refer check_57de30009e03_66.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_57de30009e03_66.first = .yes) ∧
    ((review check_57de30009e03_66 e).2 = .refer check_57de30009e03_66.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_57de30009e03_66.second = .yes ∧ additional check_57de30009e03_66 e = .yes) :=
  review_iff check_57de30009e03_66 e
set_option maxRecDepth 4096 in
example : tests check_57de30009e03_66 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文节选
第四十八条（节选）　工伤职工工作时间不足十二个月的，其本人工资按照实际工作月数的月平均缴费工资计算；工伤职工工作时间不足一个月的，其本人工资按照其一个月的缴费工资计算。
两处明示条件及对应事项核对
-/
def check_0b3ea3538ae3_48 : Rule :=
  ⟨"工伤职工工作时间不足十二个月的", "其本人工资按照实际工作月数的月平均缴费工资计算", "工伤职工工作时间不足一个月的", "其本人工资按照其一个月的缴费工资计算", .independent⟩
theorem rule_0b3ea3538ae3_48 (e : Evidence) :
    ((review check_0b3ea3538ae3_48 e).1 = .refer check_0b3ea3538ae3_48.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0b3ea3538ae3_48.first = .yes) ∧
    ((review check_0b3ea3538ae3_48 e).2 = .refer check_0b3ea3538ae3_48.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0b3ea3538ae3_48.second = .yes ∧ additional check_0b3ea3538ae3_48 e = .yes) :=
  review_iff check_0b3ea3538ae3_48 e
set_option maxRecDepth 4096 in
example : tests check_0b3ea3538ae3_48 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《四川省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914b8047f4
原文节选
第三十条（节选）　建设单位或者代建单位未按照本条例规定提请办理竣工决（结）算审计的，由审计机关予以警告或者通报批评；违反有关规定多付工程价款的，责令予以追回。
两处明示条件及对应事项核对
-/
def check_cf9894ad5548_30 : Rule :=
  ⟨"建设单位或者代建单位未按照本条例规定提请办理竣工决（结）算审计的", "由审计机关予以警告或者通报批评", "违反有关规定多付工程价款的", "责令予以追回", .independent⟩
theorem rule_cf9894ad5548_30 (e : Evidence) :
    ((review check_cf9894ad5548_30 e).1 = .refer check_cf9894ad5548_30.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_cf9894ad5548_30.first = .yes) ∧
    ((review check_cf9894ad5548_30 e).2 = .refer check_cf9894ad5548_30.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_cf9894ad5548_30.second = .yes ∧ additional check_cf9894ad5548_30 e = .yes) :=
  review_iff check_cf9894ad5548_30 e
set_option maxRecDepth 4096 in
example : tests check_cf9894ad5548_30 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《四川省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859af5196e3cd0
原文节选
第五十八条（节选）　接到违反本条例有关规定行为的举报，不及时依法调查处理的，责令改正；造成不良后果或者影响的，对负有责任的领导人员和直接责任人员依法给予处分。
两处明示条件及对应事项核对
-/
def check_95d83ec817d1_58 : Rule :=
  ⟨"接到违反本条例有关规定行为的举报，不及时依法调查处理的", "责令改正", "造成不良后果或者影响的", "对负有责任的领导人员和直接责任人员依法给予处分", .independent⟩
theorem rule_95d83ec817d1_58 (e : Evidence) :
    ((review check_95d83ec817d1_58 e).1 = .refer check_95d83ec817d1_58.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_95d83ec817d1_58.first = .yes) ∧
    ((review check_95d83ec817d1_58 e).2 = .refer check_95d83ec817d1_58.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_95d83ec817d1_58.second = .yes ∧ additional check_95d83ec817d1_58 e = .yes) :=
  review_iff check_95d83ec817d1_58 e
set_option maxRecDepth 4096 in
example : tests check_95d83ec817d1_58 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第三十八条（节选）　主任未选出的，由副主任主持工作；主任、副主任都未选出的，由村民代表会议在当选的委员中推选一人主持工作。
两处明示条件及对应事项核对
-/
def check_68b2532774be_38 : Rule :=
  ⟨"主任未选出的", "由副主任主持工作", "主任、副主任都未选出的", "由村民代表会议在当选的委员中推选一人主持工作", .independent⟩
theorem rule_68b2532774be_38 (e : Evidence) :
    ((review check_68b2532774be_38 e).1 = .refer check_68b2532774be_38.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_68b2532774be_38.first = .yes) ∧
    ((review check_68b2532774be_38 e).2 = .refer check_68b2532774be_38.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_68b2532774be_38.second = .yes ∧ additional check_68b2532774be_38 e = .yes) :=
  review_iff check_68b2532774be_38 e
set_option maxRecDepth 4096 in
example : tests check_68b2532774be_38 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第三十三条（节选）　依法取得宜林荒山使用权的单位和个人，未按合同约定的期限完成造林任务的，应依法承担违约责任；超过期限在一年以上的，其宜林荒山由荒山所有者收回。
后续条件和初始情形分开核对
-/
def check_e5ac3e7d973e_33 : Rule :=
  ⟨"依法取得宜林荒山使用权的单位和个人，未按合同约定的期限完成造林任务的", "应依法承担违约责任", "超过期限在一年以上的", "其宜林荒山由荒山所有者收回", .later⟩
theorem rule_e5ac3e7d973e_33 (e : Evidence) :
    ((review check_e5ac3e7d973e_33 e).1 = .refer check_e5ac3e7d973e_33.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e5ac3e7d973e_33.first = .yes) ∧
    ((review check_e5ac3e7d973e_33 e).2 = .refer check_e5ac3e7d973e_33.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e5ac3e7d973e_33.second = .yes ∧ additional check_e5ac3e7d973e_33 e = .yes) :=
  review_iff check_e5ac3e7d973e_33 e
set_option maxRecDepth 4096 in
example : tests check_e5ac3e7d973e_33 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第九条（节选）　自然景观和人文景观能够反映重要自然变化过程和重大历史文化发展过程，基本处于自然状态或者保持历史原貌，具有国家代表性的，申请设立国家级风景名胜区；具有区域代表性的，申请设立省级风景名胜区。
两处明示条件及对应事项核对
-/
def check_176ca4b79cef_9 : Rule :=
  ⟨"自然景观和人文景观能够反映重要自然变化过程和重大历史文化发展过程，基本处于自然状态或者保持历史原貌，具有国家代表性的", "申请设立国家级风景名胜区", "具有区域代表性的", "申请设立省级风景名胜区", .independent⟩
theorem rule_176ca4b79cef_9 (e : Evidence) :
    ((review check_176ca4b79cef_9 e).1 = .refer check_176ca4b79cef_9.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_176ca4b79cef_9.first = .yes) ∧
    ((review check_176ca4b79cef_9 e).2 = .refer check_176ca4b79cef_9.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_176ca4b79cef_9.second = .yes ∧ additional check_176ca4b79cef_9 e = .yes) :=
  review_iff check_176ca4b79cef_9 e
set_option maxRecDepth 4096 in
example : tests check_176ca4b79cef_9 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
