import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第五十一条（节选）　补选全国人民代表大会代表，常务委员会组成人员，省长、副省长，省监察委员会主任，省高级人民法院院长和省人民检察院检察长时，候选人人数可以多于应选人数，也可以与应选人数相等。
同句分段核对可选行为与可选行为
-/
def check_84590a6880d3_51 : Rule :=
  ⟨⟨"补选全国人民代表大会代表，常务委员会组成人员，省长、副省长，省监察委员会主任，省高级人民法院院长和省人民检察院检察长时，候选人人数", .option, "多于应选人数"⟩, ⟨"也", .option, "与应选人数相等"⟩⟩
theorem rule_84590a6880d3_51 (a b : Evidence) :
    review check_84590a6880d3_51 a b =
      (interpret check_84590a6880d3_51.first.mode .yes, interpret check_84590a6880d3_51.second.mode .yes) ↔
      (a.applies check_84590a6880d3_51.first = .yes ∧ a.occurrence check_84590a6880d3_51.first = .yes) ∧
      (b.applies check_84590a6880d3_51.second = .yes ∧ b.occurrence check_84590a6880d3_51.second = .yes) :=
  review_iff check_84590a6880d3_51 a b
example : tests check_84590a6880d3_51 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文节选
第十九条（节选）　涉及跨地区、跨部门、跨领域或者重大利益关系调整的改革事项，有关单位应当加强沟通协商；未能达成一致意见的，应当及时提请有权机关或者共同的上级全面深化改革领导机构协调解决。
同句分段核对义务与义务
-/
def check_48e33b1633c8_19 : Rule :=
  ⟨⟨"涉及跨地区、跨部门、跨领域或者重大利益关系调整的改革事项，有关单位", .duty, "加强沟通协商"⟩, ⟨"未能达成一致意见的，", .duty, "及时提请有权机关或者共同的上级全面深化改革领导机构协调解决"⟩⟩
theorem rule_48e33b1633c8_19 (a b : Evidence) :
    review check_48e33b1633c8_19 a b =
      (interpret check_48e33b1633c8_19.first.mode .yes, interpret check_48e33b1633c8_19.second.mode .yes) ↔
      (a.applies check_48e33b1633c8_19.first = .yes ∧ a.occurrence check_48e33b1633c8_19.first = .yes) ∧
      (b.applies check_48e33b1633c8_19.second = .yes ∧ b.occurrence check_48e33b1633c8_19.second = .yes) :=
  review_iff check_48e33b1633c8_19 a b
example : tests check_48e33b1633c8_19 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第九十二条（节选）　排污单位拒不履行县级以上人民政府及其有关部门依法作出的责令停产停业整治或者关闭决定，继续违法生产、营业的，县级以上人民政府可以作出停止或者限制向排污单位供水、供电、供气的决定，有关单位应当予以配合。
同句分段核对可选行为与义务
-/
def check_5be3f7717b57_92 : Rule :=
  ⟨⟨"排污单位拒不履行县级以上人民政府及其有关部门依法作出的责令停产停业整治或者关闭决定，继续违法生产、营业的，县级以上人民政府", .option, "作出停止或者限制向排污单位供水、供电、供气的决定"⟩, ⟨"有关单位", .duty, "予以配合"⟩⟩
theorem rule_5be3f7717b57_92 (a b : Evidence) :
    review check_5be3f7717b57_92 a b =
      (interpret check_5be3f7717b57_92.first.mode .yes, interpret check_5be3f7717b57_92.second.mode .yes) ↔
      (a.applies check_5be3f7717b57_92.first = .yes ∧ a.occurrence check_5be3f7717b57_92.first = .yes) ∧
      (b.applies check_5be3f7717b57_92.second = .yes ∧ b.occurrence check_5be3f7717b57_92.second = .yes) :=
  review_iff check_5be3f7717b57_92 a b
example : tests check_5be3f7717b57_92 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《湖北省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128060c5b47ba
原文节选
第十三条（节选）　涉及台湾同胞投资企业的行政事业性收费必须以法律、法规、规章的规定为依据，收费标准应当与本行政区域内其他同类企业相同。
同句分段核对义务与义务
-/
def check_fad502b8d07c_13 : Rule :=
  ⟨⟨"涉及台湾同胞投资企业的行政事业性收费", .duty, "以法律、法规、规章的规定为依据"⟩, ⟨"收费标准", .duty, "与本行政区域内其他同类企业相同"⟩⟩
theorem rule_fad502b8d07c_13 (a b : Evidence) :
    review check_fad502b8d07c_13 a b =
      (interpret check_fad502b8d07c_13.first.mode .yes, interpret check_fad502b8d07c_13.second.mode .yes) ↔
      (a.applies check_fad502b8d07c_13.first = .yes ∧ a.occurrence check_fad502b8d07c_13.first = .yes) ∧
      (b.applies check_fad502b8d07c_13.second = .yes ∧ b.occurrence check_fad502b8d07c_13.second = .yes) :=
  review_iff check_fad502b8d07c_13 a b
example : tests check_fad502b8d07c_13 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第四十五条（节选）　丧偶妇女有权依法处分继承的财产，任何组织和个人不得干涉。
同句分段核对权利与禁止
-/
def check_404c86af48be_45 : Rule :=
  ⟨⟨"丧偶妇女", .right, "依法处分继承的财产"⟩, ⟨"任何组织和个人", .ban, "干涉"⟩⟩
theorem rule_404c86af48be_45 (a b : Evidence) :
    review check_404c86af48be_45 a b =
      (interpret check_404c86af48be_45.first.mode .yes, interpret check_404c86af48be_45.second.mode .yes) ↔
      (a.applies check_404c86af48be_45.first = .yes ∧ a.occurrence check_404c86af48be_45.first = .yes) ∧
      (b.applies check_404c86af48be_45.second = .yes ∧ b.occurrence check_404c86af48be_45.second = .yes) :=
  review_iff check_404c86af48be_45 a b
example : tests check_404c86af48be_45 =
    [.exercised, .notSeen, .notExercised, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .exercised] := by rfl

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文节选
第三十六条（节选）　企业、事业单位、社会组织无正当理由拖延、拒不拨缴或者不足额拨缴工会经费的，基层工会、上级工会有权督促拨缴，有关单位应当予以协助并提供相关资料。
同句分段核对权利与义务
-/
def check_6d2ca807370c_36 : Rule :=
  ⟨⟨"企业、事业单位、社会组织无正当理由拖延、拒不拨缴或者不足额拨缴工会经费的，基层工会、上级工会", .right, "督促拨缴"⟩, ⟨"有关单位", .duty, "予以协助并提供相关资料"⟩⟩
theorem rule_6d2ca807370c_36 (a b : Evidence) :
    review check_6d2ca807370c_36 a b =
      (interpret check_6d2ca807370c_36.first.mode .yes, interpret check_6d2ca807370c_36.second.mode .yes) ↔
      (a.applies check_6d2ca807370c_36.first = .yes ∧ a.occurrence check_6d2ca807370c_36.first = .yes) ∧
      (b.applies check_6d2ca807370c_36.second = .yes ∧ b.occurrence check_6d2ca807370c_36.second = .yes) :=
  review_iff check_6d2ca807370c_36 a b
example : tests check_6d2ca807370c_36 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第十七条（节选）　对有违纪行为的未成年学生，学校应当进行说服、教育和帮助；确需给予处分的，学校应当听取未成年学生及其父母或者其他监护人的陈述、申辩，并予以答复。
同句分段核对义务与义务
-/
def check_e363feb4d1f9_17 : Rule :=
  ⟨⟨"对有违纪行为的未成年学生，学校", .duty, "进行说服、教育和帮助"⟩, ⟨"确需给予处分的，学校", .duty, "听取未成年学生及其父母或者其他监护人的陈述、申辩，并予以答复"⟩⟩
theorem rule_e363feb4d1f9_17 (a b : Evidence) :
    review check_e363feb4d1f9_17 a b =
      (interpret check_e363feb4d1f9_17.first.mode .yes, interpret check_e363feb4d1f9_17.second.mode .yes) ↔
      (a.applies check_e363feb4d1f9_17.first = .yes ∧ a.occurrence check_e363feb4d1f9_17.first = .yes) ∧
      (b.applies check_e363feb4d1f9_17.second = .yes ∧ b.occurrence check_e363feb4d1f9_17.second = .yes) :=
  review_iff check_e363feb4d1f9_17 a b
example : tests check_e363feb4d1f9_17 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文节选
第三十五条（节选）　未成年人的父母或者其他监护人不履行家庭教育义务或者实施家庭教育活动过程中采取不当行为的，任何组织和个人可以向未成年人的父母或者其他监护人所在单位、村（居）民委员会以及其他相关单位和组织求助、举报，接到求助、举报的单位和组织应当及时处理。
同句分段核对可选行为与义务
-/
def check_ab603a8d45d2_35 : Rule :=
  ⟨⟨"未成年人的父母或者其他监护人不履行家庭教育义务或者实施家庭教育活动过程中采取不当行为的，任何组织和个人", .option, "向未成年人的父母或者其他监护人所在单位、村（居）民委员会以及其他相关单位和组织求助、举报"⟩, ⟨"接到求助、举报的单位和组织", .duty, "及时处理"⟩⟩
theorem rule_ab603a8d45d2_35 (a b : Evidence) :
    review check_ab603a8d45d2_35 a b =
      (interpret check_ab603a8d45d2_35.first.mode .yes, interpret check_ab603a8d45d2_35.second.mode .yes) ↔
      (a.applies check_ab603a8d45d2_35.first = .yes ∧ a.occurrence check_ab603a8d45d2_35.first = .yes) ∧
      (b.applies check_ab603a8d45d2_35.second = .yes ∧ b.occurrence check_ab603a8d45d2_35.second = .yes) :=
  review_iff check_ab603a8d45d2_35 a b
example : tests check_ab603a8d45d2_35 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文节选
第十七条（节选）　湖泊保护规划不得随意变更，确需修改的应当按照法定程序进行。
同句分段核对禁止与义务
-/
def check_a6386d3bf255_17 : Rule :=
  ⟨⟨"湖泊保护规划", .ban, "随意变更"⟩, ⟨"确需修改的", .duty, "按照法定程序进行"⟩⟩
theorem rule_a6386d3bf255_17 (a b : Evidence) :
    review check_a6386d3bf255_17 a b =
      (interpret check_a6386d3bf255_17.first.mode .yes, interpret check_a6386d3bf255_17.second.mode .yes) ↔
      (a.applies check_a6386d3bf255_17.first = .yes ∧ a.occurrence check_a6386d3bf255_17.first = .yes) ∧
      (b.applies check_a6386d3bf255_17.second = .yes ∧ b.occurrence check_a6386d3bf255_17.second = .yes) :=
  review_iff check_a6386d3bf255_17 a b
example : tests check_a6386d3bf255_17 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《湖北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d25b8e51cb
原文节选
第十一条（节选）　用水总量达到控制指标的地区，本级人民政府水行政主管部门应当暂停审批建设项目新增取水；用水强度不符合控制指标的地区，本级人民政府应当采取措施达标。
同句分段核对义务与义务
-/
def check_bc94d2a8ca32_11 : Rule :=
  ⟨⟨"用水总量达到控制指标的地区，本级人民政府水行政主管部门", .duty, "暂停审批建设项目新增取水"⟩, ⟨"用水强度不符合控制指标的地区，本级人民政府", .duty, "采取措施达标"⟩⟩
theorem rule_bc94d2a8ca32_11 (a b : Evidence) :
    review check_bc94d2a8ca32_11 a b =
      (interpret check_bc94d2a8ca32_11.first.mode .yes, interpret check_bc94d2a8ca32_11.second.mode .yes) ↔
      (a.applies check_bc94d2a8ca32_11.first = .yes ∧ a.occurrence check_bc94d2a8ca32_11.first = .yes) ∧
      (b.applies check_bc94d2a8ca32_11.second = .yes ∧ b.occurrence check_bc94d2a8ca32_11.second = .yes) :=
  review_iff check_bc94d2a8ca32_11 a b
example : tests check_bc94d2a8ca32_11 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
