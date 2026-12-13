import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第二十四条（节选）　不动产登记机构受理不动产登记申请后，应当对申请材料进行查验，必要时可以进行实地查看、调查、公告。
相邻行为分别核对义务与可选行为
-/
def check_4b6702646b86_24 : Rule :=
  ⟨⟨"不动产登记机构受理不动产登记申请后，", .duty, "对申请材料进行查验"⟩, ⟨"必要时", .option, "进行实地查看、调查、公告"⟩⟩
theorem rule_4b6702646b86_24 (a b : Evidence) :
    review check_4b6702646b86_24 a b =
      (interpret check_4b6702646b86_24.first.mode .yes, interpret check_4b6702646b86_24.second.mode .yes) ↔
      (a.applies check_4b6702646b86_24.first = .yes ∧ a.occurrence check_4b6702646b86_24.first = .yes) ∧
      (b.applies check_4b6702646b86_24.second = .yes ∧ b.occurrence check_4b6702646b86_24.second = .yes) :=
  review_iff check_4b6702646b86_24 a b
example : tests check_4b6702646b86_24 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《江苏省中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888
原文节选
第二十三条（节选）　对学生伤害事故的民事赔偿事项，当事人可以自愿协商处理，或者向学校所在地教育行政等部门申请调解，也可以依法申请仲裁或者提起诉讼。
相邻行为分别核对可选行为与可选行为
-/
def check_14effadbe613_23 : Rule :=
  ⟨⟨"对学生伤害事故的民事赔偿事项，当事人", .option, "自愿协商处理，或者向学校所在地教育行政等部门申请调解"⟩, ⟨"也", .option, "依法申请仲裁或者提起诉讼"⟩⟩
theorem rule_14effadbe613_23 (a b : Evidence) :
    review check_14effadbe613_23 a b =
      (interpret check_14effadbe613_23.first.mode .yes, interpret check_14effadbe613_23.second.mode .yes) ↔
      (a.applies check_14effadbe613_23.first = .yes ∧ a.occurrence check_14effadbe613_23.first = .yes) ∧
      (b.applies check_14effadbe613_23.second = .yes ∧ b.occurrence check_14effadbe613_23.second = .yes) :=
  review_iff check_14effadbe613_23 a b
example : tests check_14effadbe613_23 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第四十九条（节选）　专门委员会、常务委员会工作机构审议或者审查地方性法规案时，应当召开全体会议进行审议或者审查，根据需要，可以要求有关机关、组织派有关负责人说明情况。
相邻行为分别核对义务与可选行为
-/
def check_b6c8d2f959a6_49 : Rule :=
  ⟨⟨"专门委员会、常务委员会工作机构审议或者审查地方性法规案时，", .duty, "召开全体会议进行审议或者审查，根据需要"⟩, ⟨"", .option, "要求有关机关、组织派有关负责人说明情况"⟩⟩
theorem rule_b6c8d2f959a6_49 (a b : Evidence) :
    review check_b6c8d2f959a6_49 a b =
      (interpret check_b6c8d2f959a6_49.first.mode .yes, interpret check_b6c8d2f959a6_49.second.mode .yes) ↔
      (a.applies check_b6c8d2f959a6_49.first = .yes ∧ a.occurrence check_b6c8d2f959a6_49.first = .yes) ∧
      (b.applies check_b6c8d2f959a6_49.second = .yes ∧ b.occurrence check_b6c8d2f959a6_49.second = .yes) :=
  review_iff check_b6c8d2f959a6_49 a b
example : tests check_b6c8d2f959a6_49 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第四十五条（节选）　人身安全保护令应当送达申请人、被申请人、公安机关、居民委员会、村民委员会以及其他有协助执行义务的组织，并可以抄送妇女联合会。
相邻行为分别核对义务与可选行为
-/
def check_dd8c7fba045f_45 : Rule :=
  ⟨⟨"人身安全保护令", .duty, "送达申请人、被申请人、公安机关、居民委员会、村民委员会以及其他有协助执行义务的组织"⟩, ⟨"并", .option, "抄送妇女联合会"⟩⟩
theorem rule_dd8c7fba045f_45 (a b : Evidence) :
    review check_dd8c7fba045f_45 a b =
      (interpret check_dd8c7fba045f_45.first.mode .yes, interpret check_dd8c7fba045f_45.second.mode .yes) ↔
      (a.applies check_dd8c7fba045f_45.first = .yes ∧ a.occurrence check_dd8c7fba045f_45.first = .yes) ∧
      (b.applies check_dd8c7fba045f_45.second = .yes ∧ b.occurrence check_dd8c7fba045f_45.second = .yes) :=
  review_iff check_dd8c7fba045f_45 a b
example : tests check_dd8c7fba045f_45 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第三十二条（节选）　在人民代表大会闭会期间，经主任会议提议，人大常委会可以决定撤销本级人民法院院长的职务，但应当依照法定程序报请上一级人大常委会批准。
相邻行为分别核对可选行为与义务
-/
def check_b945cfbd49e3_32 : Rule :=
  ⟨⟨"在人民代表大会闭会期间，经主任会议提议，人大常委会", .option, "决定撤销本级人民法院院长的职务"⟩, ⟨"但", .duty, "依照法定程序报请上一级人大常委会批准"⟩⟩
theorem rule_b945cfbd49e3_32 (a b : Evidence) :
    review check_b945cfbd49e3_32 a b =
      (interpret check_b945cfbd49e3_32.first.mode .yes, interpret check_b945cfbd49e3_32.second.mode .yes) ↔
      (a.applies check_b945cfbd49e3_32.first = .yes ∧ a.occurrence check_b945cfbd49e3_32.first = .yes) ∧
      (b.applies check_b945cfbd49e3_32.second = .yes ∧ b.occurrence check_b945cfbd49e3_32.second = .yes) :=
  review_iff check_b945cfbd49e3_32 a b
example : tests check_b945cfbd49e3_32 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第七十三条（节选）　自然资源主管部门以及其他有关部门在监督检查工作中发现涉嫌违法犯罪活动的，应当向有关机关移送，有关机关应当按照国家和省相关规定接受并审查。
相邻行为分别核对义务与义务
-/
def check_9ab3ca9b6267_73 : Rule :=
  ⟨⟨"自然资源主管部门以及其他有关部门在监督检查工作中发现涉嫌违法犯罪活动的，", .duty, "向有关机关移送"⟩, ⟨"有关机关", .duty, "按照国家和省相关规定接受并审查"⟩⟩
theorem rule_9ab3ca9b6267_73 (a b : Evidence) :
    review check_9ab3ca9b6267_73 a b =
      (interpret check_9ab3ca9b6267_73.first.mode .yes, interpret check_9ab3ca9b6267_73.second.mode .yes) ↔
      (a.applies check_9ab3ca9b6267_73.first = .yes ∧ a.occurrence check_9ab3ca9b6267_73.first = .yes) ∧
      (b.applies check_9ab3ca9b6267_73.second = .yes ∧ b.occurrence check_9ab3ca9b6267_73.second = .yes) :=
  review_iff check_9ab3ca9b6267_73 a b
example : tests check_9ab3ca9b6267_73 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第五十七条（节选）　负有安全生产监督管理职责的部门在行政执法过程中，发现有关生产经营单位和有关人员的安全生产违法行为涉嫌犯罪的，或者发现涉嫌安全生产的其他犯罪案件线索的，应当向公安机关移送，公安机关应当依法处理。
相邻行为分别核对义务与义务
-/
def check_003a0d56f5bc_57 : Rule :=
  ⟨⟨"负有安全生产监督管理职责的部门在行政执法过程中，发现有关生产经营单位和有关人员的安全生产违法行为涉嫌犯罪的，或者发现涉嫌安全生产的其他犯罪案件线索的，", .duty, "向公安机关移送"⟩, ⟨"公安机关", .duty, "依法处理"⟩⟩
theorem rule_003a0d56f5bc_57 (a b : Evidence) :
    review check_003a0d56f5bc_57 a b =
      (interpret check_003a0d56f5bc_57.first.mode .yes, interpret check_003a0d56f5bc_57.second.mode .yes) ↔
      (a.applies check_003a0d56f5bc_57.first = .yes ∧ a.occurrence check_003a0d56f5bc_57.first = .yes) ∧
      (b.applies check_003a0d56f5bc_57.second = .yes ∧ b.occurrence check_003a0d56f5bc_57.second = .yes) :=
  review_iff check_003a0d56f5bc_57 a b
example : tests check_003a0d56f5bc_57 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《江苏省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2655b8450a40
原文节选
第二十条（节选）　游行、示威过程中出现或者可能出现交通秩序混乱，难以保证游行、示威顺利进行时，人民警察现场负责人可以临时变通执行交通规则的有关规定，也可以决定对个别路段实行交通管制。
相邻行为分别核对可选行为与可选行为
-/
def check_222e627e9f62_20 : Rule :=
  ⟨⟨"游行、示威过程中出现或者可能出现交通秩序混乱，难以保证游行、示威顺利进行时，人民警察现场负责人", .option, "临时变通执行交通规则的有关规定"⟩, ⟨"也", .option, "决定对个别路段实行交通管制"⟩⟩
theorem rule_222e627e9f62_20 (a b : Evidence) :
    review check_222e627e9f62_20 a b =
      (interpret check_222e627e9f62_20.first.mode .yes, interpret check_222e627e9f62_20.second.mode .yes) ↔
      (a.applies check_222e627e9f62_20.first = .yes ∧ a.occurrence check_222e627e9f62_20.first = .yes) ∧
      (b.applies check_222e627e9f62_20.second = .yes ∧ b.occurrence check_222e627e9f62_20.second = .yes) :=
  review_iff check_222e627e9f62_20 a b
example : tests check_222e627e9f62_20 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文节选
第十六条（节选）　从事工艺、设备、产品以及包装物设计，应当按照减少资源消耗和废弃物产生的原则，优先选择采用易回收、易拆解、易降解、无毒无害或者低毒低害的材料和设计方案，并应当符合有关国家标准的强制性要求。
相邻行为分别核对义务与义务
-/
def check_e3de8dab7a2d_16 : Rule :=
  ⟨⟨"从事工艺、设备、产品以及包装物设计，", .duty, "按照减少资源消耗和废弃物产生的原则，优先选择采用易回收、易拆解、易降解、无毒无害或者低毒低害的材料和设计方案"⟩, ⟨"并", .duty, "符合有关国家标准的强制性要求"⟩⟩
theorem rule_e3de8dab7a2d_16 (a b : Evidence) :
    review check_e3de8dab7a2d_16 a b =
      (interpret check_e3de8dab7a2d_16.first.mode .yes, interpret check_e3de8dab7a2d_16.second.mode .yes) ↔
      (a.applies check_e3de8dab7a2d_16.first = .yes ∧ a.occurrence check_e3de8dab7a2d_16.first = .yes) ∧
      (b.applies check_e3de8dab7a2d_16.second = .yes ∧ b.occurrence check_e3de8dab7a2d_16.second = .yes) :=
  review_iff check_e3de8dab7a2d_16 a b
example : tests check_e3de8dab7a2d_16 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文节选
第三十四条（节选）　在水域行政执法过程中，有关部门发现有涉嫌违反治安管理行为的，应当依法移送公安机关，公安机关应当依法及时处理。
相邻行为分别核对义务与义务
-/
def check_0ff3dfd51d73_34 : Rule :=
  ⟨⟨"在水域行政执法过程中，有关部门发现有涉嫌违反治安管理行为的，", .duty, "依法移送公安机关"⟩, ⟨"公安机关", .duty, "依法及时处理"⟩⟩
theorem rule_0ff3dfd51d73_34 (a b : Evidence) :
    review check_0ff3dfd51d73_34 a b =
      (interpret check_0ff3dfd51d73_34.first.mode .yes, interpret check_0ff3dfd51d73_34.second.mode .yes) ↔
      (a.applies check_0ff3dfd51d73_34.first = .yes ∧ a.occurrence check_0ff3dfd51d73_34.first = .yes) ∧
      (b.applies check_0ff3dfd51d73_34.second = .yes ∧ b.occurrence check_0ff3dfd51d73_34.second = .yes) :=
  review_iff check_0ff3dfd51d73_34 a b
example : tests check_0ff3dfd51d73_34 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第四十五条（节选）　物业服务企业可以将物业管理区域内的专项服务业务委托给专业性服务企业，但不得将该区域内的全部物业服务委托给他人。
相邻行为分别核对可选行为与禁止
-/
def check_4ba1afce5484_45 : Rule :=
  ⟨⟨"物业服务企业", .option, "将物业管理区域内的专项服务业务委托给专业性服务企业"⟩, ⟨"但", .ban, "将该区域内的全部物业服务委托给他人"⟩⟩
theorem rule_4ba1afce5484_45 (a b : Evidence) :
    review check_4ba1afce5484_45 a b =
      (interpret check_4ba1afce5484_45.first.mode .yes, interpret check_4ba1afce5484_45.second.mode .yes) ↔
      (a.applies check_4ba1afce5484_45.first = .yes ∧ a.occurrence check_4ba1afce5484_45.first = .yes) ∧
      (b.applies check_4ba1afce5484_45.second = .yes ∧ b.occurrence check_4ba1afce5484_45.second = .yes) :=
  review_iff check_4ba1afce5484_45 a b
example : tests check_4ba1afce5484_45 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文节选
第九条（节选）　特种设备销售单位应当建立并执行特种设备进货检查验收和销售台帐制度，验明特种设备制造许可证、设计文件、产品质量合格证明、安装及使用维护保养说明、监督检验证明等相关技术资料和文件，对其所销售产品的合法性负责，不得销售相关技术资料和文件不齐全的特种设备以及国家明令淘汰、已经报废的特种设备。
相邻行为分别核对义务与禁止
-/
def check_0f7841316b79_9 : Rule :=
  ⟨⟨"特种设备销售单位", .duty, "建立并执行特种设备进货检查验收和销售台帐制度，验明特种设备制造许可证、设计文件、产品质量合格证明、安装及使用维护保养说明、监督检验证明等相关技术资料和文件，对其所销售产品的合法性负责"⟩, ⟨"", .ban, "销售相关技术资料和文件不齐全的特种设备以及国家明令淘汰、已经报废的特种设备"⟩⟩
theorem rule_0f7841316b79_9 (a b : Evidence) :
    review check_0f7841316b79_9 a b =
      (interpret check_0f7841316b79_9.first.mode .yes, interpret check_0f7841316b79_9.second.mode .yes) ↔
      (a.applies check_0f7841316b79_9.first = .yes ∧ a.occurrence check_0f7841316b79_9.first = .yes) ∧
      (b.applies check_0f7841316b79_9.second = .yes ∧ b.occurrence check_0f7841316b79_9.second = .yes) :=
  review_iff check_0f7841316b79_9 a b
example : tests check_0f7841316b79_9 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第二十八条（节选）　农民在其家庭承包土地上自繁自用授权品种的，可以不经植物新品种权所有人许可，不向其支付使用费，但不得侵犯植物新品种权所有人依照有关法律、行政法规享有的其他权利。
相邻行为分别核对可选行为与禁止
-/
def check_29db3561825c_28 : Rule :=
  ⟨⟨"农民在其家庭承包土地上自繁自用授权品种的，", .option, "不经植物新品种权所有人许可，不向其支付使用费"⟩, ⟨"但", .ban, "侵犯植物新品种权所有人依照有关法律、行政法规享有的其他权利"⟩⟩
theorem rule_29db3561825c_28 (a b : Evidence) :
    review check_29db3561825c_28 a b =
      (interpret check_29db3561825c_28.first.mode .yes, interpret check_29db3561825c_28.second.mode .yes) ↔
      (a.applies check_29db3561825c_28.first = .yes ∧ a.occurrence check_29db3561825c_28.first = .yes) ∧
      (b.applies check_29db3561825c_28.second = .yes ∧ b.occurrence check_29db3561825c_28.second = .yes) :=
  review_iff check_29db3561825c_28 a b
example : tests check_29db3561825c_28 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第九十八条（节选）　为应对重大自然灾害、突发公共卫生事件等紧急情况，行政机关可以即时决定实施征收、征用，但事后应当补办有关手续。
相邻行为分别核对可选行为与义务
-/
def check_9058c6e11002_98 : Rule :=
  ⟨⟨"为应对重大自然灾害、突发公共卫生事件等紧急情况，行政机关", .option, "即时决定实施征收、征用"⟩, ⟨"但事后", .duty, "补办有关手续"⟩⟩
theorem rule_9058c6e11002_98 (a b : Evidence) :
    review check_9058c6e11002_98 a b =
      (interpret check_9058c6e11002_98.first.mode .yes, interpret check_9058c6e11002_98.second.mode .yes) ↔
      (a.applies check_9058c6e11002_98.first = .yes ∧ a.occurrence check_9058c6e11002_98.first = .yes) ∧
      (b.applies check_9058c6e11002_98.second = .yes ∧ b.occurrence check_9058c6e11002_98.second = .yes) :=
  review_iff check_9058c6e11002_98 a b
example : tests check_9058c6e11002_98 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百二十一条（节选）　行政机关有权对行政协议的履行进行指导和监督，但是不得妨碍当事人履行协议。
相邻行为分别核对权利与禁止
-/
def check_9058c6e11002_121 : Rule :=
  ⟨⟨"行政机关", .right, "对行政协议的履行进行指导和监督"⟩, ⟨"但是", .ban, "妨碍当事人履行协议"⟩⟩
theorem rule_9058c6e11002_121 (a b : Evidence) :
    review check_9058c6e11002_121 a b =
      (interpret check_9058c6e11002_121.first.mode .yes, interpret check_9058c6e11002_121.second.mode .yes) ↔
      (a.applies check_9058c6e11002_121.first = .yes ∧ a.occurrence check_9058c6e11002_121.first = .yes) ∧
      (b.applies check_9058c6e11002_121.second = .yes ∧ b.occurrence check_9058c6e11002_121.second = .yes) :=
  review_iff check_9058c6e11002_121 a b
example : tests check_9058c6e11002_121 =
    [.exercised, .notSeen, .notExercised, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .exercised] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第十八条（节选）　机动车安全技术检验机构应当按照国家机动车安全技术检验标准对机动车进行检验，对检验结果承担法律责任，不得出具不实或者虚假检验检测报告。
相邻行为分别核对义务与禁止
-/
def check_ea992f929534_18 : Rule :=
  ⟨⟨"机动车安全技术检验机构", .duty, "按照国家机动车安全技术检验标准对机动车进行检验，对检验结果承担法律责任"⟩, ⟨"", .ban, "出具不实或者虚假检验检测报告"⟩⟩
theorem rule_ea992f929534_18 (a b : Evidence) :
    review check_ea992f929534_18 a b =
      (interpret check_ea992f929534_18.first.mode .yes, interpret check_ea992f929534_18.second.mode .yes) ↔
      (a.applies check_ea992f929534_18.first = .yes ∧ a.occurrence check_ea992f929534_18.first = .yes) ∧
      (b.applies check_ea992f929534_18.second = .yes ∧ b.occurrence check_ea992f929534_18.second = .yes) :=
  review_iff check_ea992f929534_18 a b
example : tests check_ea992f929534_18 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第三十八条（节选）　公安机关、人民检察院、人民法院和司法行政部门应当采取有效措施落实未成年人犯罪记录封存的法律规定，防止应当封存的未成年人犯罪记录不当泄露。
相邻行为分别核对义务与义务
-/
def check_e484e80ff537_38 : Rule :=
  ⟨⟨"公安机关、人民检察院、人民法院和司法行政部门", .duty, "采取有效措施落实未成年人犯罪记录封存的法律规定"⟩, ⟨"防止", .duty, "封存的未成年人犯罪记录不当泄露"⟩⟩
theorem rule_e484e80ff537_38 (a b : Evidence) :
    review check_e484e80ff537_38 a b =
      (interpret check_e484e80ff537_38.first.mode .yes, interpret check_e484e80ff537_38.second.mode .yes) ↔
      (a.applies check_e484e80ff537_38.first = .yes ∧ a.occurrence check_e484e80ff537_38.first = .yes) ∧
      (b.applies check_e484e80ff537_38.second = .yes ∧ b.occurrence check_e484e80ff537_38.second = .yes) :=
  review_iff check_e484e80ff537_38 a b
example : tests check_e484e80ff537_38 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第五十一条（节选）　公安机关、人民检察院、人民法院在办理案件过程中发现实施严重不良行为的未成年人的父母或者其他监护人不依法履行监护职责的，应当予以训诫，并可以责令其接受家庭教育指导。
相邻行为分别核对义务与可选行为
-/
def check_e484e80ff537_51 : Rule :=
  ⟨⟨"公安机关、人民检察院、人民法院在办理案件过程中发现实施严重不良行为的未成年人的父母或者其他监护人不依法履行监护职责的，", .duty, "予以训诫"⟩, ⟨"并", .option, "责令其接受家庭教育指导"⟩⟩
theorem rule_e484e80ff537_51 (a b : Evidence) :
    review check_e484e80ff537_51 a b =
      (interpret check_e484e80ff537_51.first.mode .yes, interpret check_e484e80ff537_51.second.mode .yes) ↔
      (a.applies check_e484e80ff537_51.first = .yes ∧ a.occurrence check_e484e80ff537_51.first = .yes) ∧
      (b.applies check_e484e80ff537_51.second = .yes ∧ b.occurrence check_e484e80ff537_51.second = .yes) :=
  review_iff check_e484e80ff537_51 a b
example : tests check_e484e80ff537_51 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

end LocalLaw.Supplement
