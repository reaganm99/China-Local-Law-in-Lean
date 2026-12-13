import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《西藏自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a5d3c0942
原文节选
第二十四条（节选）　凡须由自治区人大常委会任免的国家机关工作人员，在常委会会议未通过之前不得到职、离职，拟任职务不得对外公布。
同句分段核对禁止与禁止
-/
def check_6075cdd2f89f_24 : Rule :=
  ⟨⟨"凡须由自治区人大常委会任免的国家机关工作人员，在常委会会议未通过之前", .ban, "到职、离职"⟩, ⟨"拟任职务", .ban, "对外公布"⟩⟩
theorem rule_6075cdd2f89f_24 (a b : Evidence) :
    review check_6075cdd2f89f_24 a b =
      (interpret check_6075cdd2f89f_24.first.mode .yes, interpret check_6075cdd2f89f_24.second.mode .yes) ↔
      (a.applies check_6075cdd2f89f_24.first = .yes ∧ a.occurrence check_6075cdd2f89f_24.first = .yes) ∧
      (b.applies check_6075cdd2f89f_24.second = .yes ∧ b.occurrence check_6075cdd2f89f_24.second = .yes) :=
  review_iff check_6075cdd2f89f_24 a b
example : tests check_6075cdd2f89f_24 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《西藏自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a5bf10f7254
原文节选
第十条（节选）　村民委员会成员中，应当有妇女成员，多民族居住的村应当有人数较少的民族的成员。
同句分段核对义务与义务
-/
def check_d25459ebc595_10 : Rule :=
  ⟨⟨"村民委员会成员中，", .duty, "有妇女成员"⟩, ⟨"多民族居住的村", .duty, "有人数较少的民族的成员"⟩⟩
theorem rule_d25459ebc595_10 (a b : Evidence) :
    review check_d25459ebc595_10 a b =
      (interpret check_d25459ebc595_10.first.mode .yes, interpret check_d25459ebc595_10.second.mode .yes) ↔
      (a.applies check_d25459ebc595_10.first = .yes ∧ a.occurrence check_d25459ebc595_10.first = .yes) ∧
      (b.applies check_d25459ebc595_10.second = .yes ∧ b.occurrence check_d25459ebc595_10.second = .yes) :=
  review_iff check_d25459ebc595_10 a b
example : tests check_d25459ebc595_10 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《西藏自治区拉萨南北山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda34076d47f5
原文节选
第十一条（节选）　南北山绿化区域内不得新建、改建、扩建影响景观、破坏生态等的设施，违法建设的设施应当依法改建或者拆除。
同句分段核对禁止与义务
-/
def check_c480ad08e44b_11 : Rule :=
  ⟨⟨"南北山绿化区域内", .ban, "新建、改建、扩建影响景观、破坏生态等的设施"⟩, ⟨"违法建设的设施", .duty, "依法改建或者拆除"⟩⟩
theorem rule_c480ad08e44b_11 (a b : Evidence) :
    review check_c480ad08e44b_11 a b =
      (interpret check_c480ad08e44b_11.first.mode .yes, interpret check_c480ad08e44b_11.second.mode .yes) ↔
      (a.applies check_c480ad08e44b_11.first = .yes ∧ a.occurrence check_c480ad08e44b_11.first = .yes) ∧
      (b.applies check_c480ad08e44b_11.second = .yes ∧ b.occurrence check_c480ad08e44b_11.second = .yes) :=
  review_iff check_c480ad08e44b_11 a b
example : tests check_c480ad08e44b_11 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《西藏自治区通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca33c33fa6dac
原文节选
第十六条（节选）　住宅小区、城镇住宅建筑、商务楼宇等建设项目内的光纤通信设施，应当满足多家电信业务经营者平等接入、用户自由选择电信业务经营者的要求，所需经费应当纳入建设项目概算。
同句分段核对义务与义务
-/
def check_6c815ebee569_16 : Rule :=
  ⟨⟨"住宅小区、城镇住宅建筑、商务楼宇等建设项目内的光纤通信设施，", .duty, "满足多家电信业务经营者平等接入、用户自由选择电信业务经营者的要求"⟩, ⟨"所需经费", .duty, "纳入建设项目概算"⟩⟩
theorem rule_6c815ebee569_16 (a b : Evidence) :
    review check_6c815ebee569_16 a b =
      (interpret check_6c815ebee569_16.first.mode .yes, interpret check_6c815ebee569_16.second.mode .yes) ↔
      (a.applies check_6c815ebee569_16.first = .yes ∧ a.occurrence check_6c815ebee569_16.first = .yes) ∧
      (b.applies check_6c815ebee569_16.second = .yes ∧ b.occurrence check_6c815ebee569_16.second = .yes) :=
  review_iff check_6c815ebee569_16 a b
example : tests check_6c815ebee569_16 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
