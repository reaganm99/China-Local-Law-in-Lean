import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《福建省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04618ccd06ffe
原文节选
第十六条（节选）　发明人、设计人的发明创造获得专利授权的，可以作为相关专业技术职务任职资格评定的依据；获得省级以上专利奖的，可以作为破格申报相关专业技术职称的条件之一。
同句分段核对可选行为与可选行为
-/
def check_cb3d125c8f0f_16 : Rule :=
  ⟨⟨"发明人、设计人的发明创造获得专利授权的，", .option, "作为相关专业技术职务任职资格评定的依据"⟩, ⟨"获得省级以上专利奖的，", .option, "作为破格申报相关专业技术职称的条件之一"⟩⟩
theorem rule_cb3d125c8f0f_16 (a b : Evidence) :
    review check_cb3d125c8f0f_16 a b =
      (interpret check_cb3d125c8f0f_16.first.mode .yes, interpret check_cb3d125c8f0f_16.second.mode .yes) ↔
      (a.applies check_cb3d125c8f0f_16.first = .yes ∧ a.occurrence check_cb3d125c8f0f_16.first = .yes) ∧
      (b.applies check_cb3d125c8f0f_16.second = .yes ∧ b.occurrence check_cb3d125c8f0f_16.second = .yes) :=
  review_iff check_cb3d125c8f0f_16 a b
example : tests check_cb3d125c8f0f_16 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《福建省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f979e73a34
原文节选
第三条（节选）　公路路产受国家保护，任何单位和个人都有爱护、保护公路路产的义务，不得破坏、损坏或者非法占用，不得在公路两侧建筑控制区内违法修建建筑物和地面构筑物。
同句分段核对禁止与禁止
-/
def check_aafcd7199ffd_3 : Rule :=
  ⟨⟨"公路路产受国家保护，任何单位和个人都有爱护、保护公路路产的义务，", .ban, "破坏、损坏或者非法占用"⟩, ⟨"", .ban, "在公路两侧建筑控制区内违法修建建筑物和地面构筑物"⟩⟩
theorem rule_aafcd7199ffd_3 (a b : Evidence) :
    review check_aafcd7199ffd_3 a b =
      (interpret check_aafcd7199ffd_3.first.mode .yes, interpret check_aafcd7199ffd_3.second.mode .yes) ↔
      (a.applies check_aafcd7199ffd_3.first = .yes ∧ a.occurrence check_aafcd7199ffd_3.first = .yes) ∧
      (b.applies check_aafcd7199ffd_3.second = .yes ∧ b.occurrence check_aafcd7199ffd_3.second = .yes) :=
  review_iff check_aafcd7199ffd_3 a b
example : tests check_aafcd7199ffd_3 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《福建省农业投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d5240155
原文节选
第十条（节选）　农业贷款增长率应当高于各项贷款平均增长率的二个百分点以上，每年新增贷款规模中安排农业贷款比重应当达到百分之十以上。
同句分段核对义务与义务
-/
def check_f9c95c2d7e41_10 : Rule :=
  ⟨⟨"农业贷款增长率", .duty, "高于各项贷款平均增长率的二个百分点以上"⟩, ⟨"每年新增贷款规模中安排农业贷款比重", .duty, "达到百分之十以上"⟩⟩
theorem rule_f9c95c2d7e41_10 (a b : Evidence) :
    review check_f9c95c2d7e41_10 a b =
      (interpret check_f9c95c2d7e41_10.first.mode .yes, interpret check_f9c95c2d7e41_10.second.mode .yes) ↔
      (a.applies check_f9c95c2d7e41_10.first = .yes ∧ a.occurrence check_f9c95c2d7e41_10.first = .yes) ∧
      (b.applies check_f9c95c2d7e41_10.second = .yes ∧ b.occurrence check_f9c95c2d7e41_10.second = .yes) :=
  review_iff check_f9c95c2d7e41_10 a b
example : tests check_f9c95c2d7e41_10 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《福建省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287420b2320b
原文节选
第十一条（节选）　捐赠人有权监督捐赠财产的使用，有权指定捐赠财产监管人。
同句分段核对权利与权利
-/
def check_6549541c9c36_11 : Rule :=
  ⟨⟨"捐赠人", .right, "监督捐赠财产的使用"⟩, ⟨"", .right, "指定捐赠财产监管人"⟩⟩
theorem rule_6549541c9c36_11 (a b : Evidence) :
    review check_6549541c9c36_11 a b =
      (interpret check_6549541c9c36_11.first.mode .yes, interpret check_6549541c9c36_11.second.mode .yes) ↔
      (a.applies check_6549541c9c36_11.first = .yes ∧ a.occurrence check_6549541c9c36_11.first = .yes) ∧
      (b.applies check_6549541c9c36_11.second = .yes ∧ b.occurrence check_6549541c9c36_11.second = .yes) :=
  review_iff check_6549541c9c36_11 a b
example : tests check_6549541c9c36_11 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第十九条（节选）　选区按照便于选民参加选举活动和选举的组织工作，便于选民了解代表，便于代表联系选民，接受选民监督的原则，可以按居住状况划分，也可以按生产单位、事业单位、工作单位划分。
同句分段核对可选行为与可选行为
-/
def check_27c48bbf3fdd_19 : Rule :=
  ⟨⟨"选区按照便于选民参加选举活动和选举的组织工作，便于选民了解代表，便于代表联系选民，接受选民监督的原则，", .option, "按居住状况划分"⟩, ⟨"也", .option, "按生产单位、事业单位、工作单位划分"⟩⟩
theorem rule_27c48bbf3fdd_19 (a b : Evidence) :
    review check_27c48bbf3fdd_19 a b =
      (interpret check_27c48bbf3fdd_19.first.mode .yes, interpret check_27c48bbf3fdd_19.second.mode .yes) ↔
      (a.applies check_27c48bbf3fdd_19.first = .yes ∧ a.occurrence check_27c48bbf3fdd_19.first = .yes) ∧
      (b.applies check_27c48bbf3fdd_19.second = .yes ∧ b.occurrence check_27c48bbf3fdd_19.second = .yes) :=
  review_iff check_27c48bbf3fdd_19 a b
example : tests check_27c48bbf3fdd_19 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第二十七条（节选）　屠宰家畜的个体经营户应当在指定地点作业，所产生的固体废物应当集中处置。
同句分段核对义务与义务
-/
def check_6ab292aad60d_27 : Rule :=
  ⟨⟨"屠宰家畜的个体经营户", .duty, "在指定地点作业"⟩, ⟨"所产生的固体废物", .duty, "集中处置"⟩⟩
theorem rule_6ab292aad60d_27 (a b : Evidence) :
    review check_6ab292aad60d_27 a b =
      (interpret check_6ab292aad60d_27.first.mode .yes, interpret check_6ab292aad60d_27.second.mode .yes) ↔
      (a.applies check_6ab292aad60d_27.first = .yes ∧ a.occurrence check_6ab292aad60d_27.first = .yes) ∧
      (b.applies check_6ab292aad60d_27.second = .yes ∧ b.occurrence check_6ab292aad60d_27.second = .yes) :=
  review_iff check_6ab292aad60d_27 a b
example : tests check_6ab292aad60d_27 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第四十三条（节选）　对社会劳动保险机构不按规定及时足额发放基本养老金的，企业和当事人有权向当地劳动保障行政部门申诉，劳动保障行政部门接到申诉后必须在七个工作日内查实并通知社会劳动保险机构纠正。
同句分段核对权利与义务
-/
def check_ba140424a521_43 : Rule :=
  ⟨⟨"对社会劳动保险机构不按规定及时足额发放基本养老金的，企业和当事人", .right, "向当地劳动保障行政部门申诉"⟩, ⟨"劳动保障行政部门接到申诉后", .duty, "在七个工作日内查实并通知社会劳动保险机构纠正"⟩⟩
theorem rule_ba140424a521_43 (a b : Evidence) :
    review check_ba140424a521_43 a b =
      (interpret check_ba140424a521_43.first.mode .yes, interpret check_ba140424a521_43.second.mode .yes) ↔
      (a.applies check_ba140424a521_43.first = .yes ∧ a.occurrence check_ba140424a521_43.first = .yes) ∧
      (b.applies check_ba140424a521_43.second = .yes ∧ b.occurrence check_ba140424a521_43.second = .yes) :=
  review_iff check_ba140424a521_43 a b
example : tests check_ba140424a521_43 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文节选
第三十二条（节选）　村民委员会成员的任期和离任经济责任审计，由县级人民政府农业农村部门、财政部门或者乡、民族乡、镇的人民政府负责组织，审计结果应当公布，其中离任经济责任审计结果应当在下一届村民委员会选举之前公布。
同句分段核对义务与义务
-/
def check_e013f4ca8f2e_32 : Rule :=
  ⟨⟨"村民委员会成员的任期和离任经济责任审计，由县级人民政府农业农村部门、财政部门或者乡、民族乡、镇的人民政府负责组织，审计结果", .duty, "公布"⟩, ⟨"其中离任经济责任审计结果", .duty, "在下一届村民委员会选举之前公布"⟩⟩
theorem rule_e013f4ca8f2e_32 (a b : Evidence) :
    review check_e013f4ca8f2e_32 a b =
      (interpret check_e013f4ca8f2e_32.first.mode .yes, interpret check_e013f4ca8f2e_32.second.mode .yes) ↔
      (a.applies check_e013f4ca8f2e_32.first = .yes ∧ a.occurrence check_e013f4ca8f2e_32.first = .yes) ∧
      (b.applies check_e013f4ca8f2e_32.second = .yes ∧ b.occurrence check_e013f4ca8f2e_32.second = .yes) :=
  review_iff check_e013f4ca8f2e_32 a b
example : tests check_e013f4ca8f2e_32 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第九条（节选）　消费者在购买商品或者接受服务时，可以通过平等协商确定交易价格以及其他交易条件，有权拒绝经营者的强制交易行为。
同句分段核对可选行为与权利
-/
def check_daa5c4dc28a9_9 : Rule :=
  ⟨⟨"消费者在购买商品或者接受服务时，", .option, "通过平等协商确定交易价格以及其他交易条件"⟩, ⟨"", .right, "拒绝经营者的强制交易行为"⟩⟩
theorem rule_daa5c4dc28a9_9 (a b : Evidence) :
    review check_daa5c4dc28a9_9 a b =
      (interpret check_daa5c4dc28a9_9.first.mode .yes, interpret check_daa5c4dc28a9_9.second.mode .yes) ↔
      (a.applies check_daa5c4dc28a9_9.first = .yes ∧ a.occurrence check_daa5c4dc28a9_9.first = .yes) ∧
      (b.applies check_daa5c4dc28a9_9.second = .yes ∧ b.occurrence check_daa5c4dc28a9_9.second = .yes) :=
  review_iff check_daa5c4dc28a9_9 a b
example : tests check_daa5c4dc28a9_9 =
    [.chosen, .notExercised, .unused, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .chosen] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第二十八条（节选）　职业学校组织未成年学生进行岗位实习，以培养职业道德和技术技能为目的，安排的单位应当合法经营、管理规范，实习岗位应当符合专业培养目标要求，并取得学生及其监护人的书面同意。
同句分段核对义务与义务
-/
def check_db4030f7699c_28 : Rule :=
  ⟨⟨"职业学校组织未成年学生进行岗位实习，以培养职业道德和技术技能为目的，安排的单位", .duty, "合法经营、管理规范"⟩, ⟨"实习岗位", .duty, "符合专业培养目标要求，并取得学生及其监护人的书面同意"⟩⟩
theorem rule_db4030f7699c_28 (a b : Evidence) :
    review check_db4030f7699c_28 a b =
      (interpret check_db4030f7699c_28.first.mode .yes, interpret check_db4030f7699c_28.second.mode .yes) ↔
      (a.applies check_db4030f7699c_28.first = .yes ∧ a.occurrence check_db4030f7699c_28.first = .yes) ∧
      (b.applies check_db4030f7699c_28.second = .yes ∧ b.occurrence check_db4030f7699c_28.second = .yes) :=
  review_iff check_db4030f7699c_28 a b
example : tests check_db4030f7699c_28 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《福建省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f954203a03
原文节选
第二十四条（节选）　社会科学普及经费与公民、法人和其他组织资助社会科学普及事业的财产，必须用于社会科学普及事业，任何单位或者个人不得克扣、截留、挪用。
同句分段核对义务与禁止
-/
def check_aa9f8bfcad5f_24 : Rule :=
  ⟨⟨"社会科学普及经费与公民、法人和其他组织资助社会科学普及事业的财产，", .duty, "用于社会科学普及事业"⟩, ⟨"任何单位或者个人", .ban, "克扣、截留、挪用"⟩⟩
theorem rule_aa9f8bfcad5f_24 (a b : Evidence) :
    review check_aa9f8bfcad5f_24 a b =
      (interpret check_aa9f8bfcad5f_24.first.mode .yes, interpret check_aa9f8bfcad5f_24.second.mode .yes) ↔
      (a.applies check_aa9f8bfcad5f_24.first = .yes ∧ a.occurrence check_aa9f8bfcad5f_24.first = .yes) ∧
      (b.applies check_aa9f8bfcad5f_24.second = .yes ∧ b.occurrence check_aa9f8bfcad5f_24.second = .yes) :=
  review_iff check_aa9f8bfcad5f_24 a b
example : tests check_aa9f8bfcad5f_24 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
