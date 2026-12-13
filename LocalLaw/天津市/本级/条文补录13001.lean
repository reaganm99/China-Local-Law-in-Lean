import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《天津市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd
原文节选
第三十四条（节选）　代表工作机构应当综合研究代表建议、批评和意见及办理情况，可以提出列入市人民代表大会常务委员会听取和审议专项工作报告、执法检查等监督事项的建议。
同句分段核对义务与可选行为
-/
def check_6d1388a5ca37_34 : Rule :=
  ⟨⟨"代表工作机构", .duty, "综合研究代表建议、批评和意见及办理情况"⟩, ⟨"", .option, "提出列入市人民代表大会常务委员会听取和审议专项工作报告、执法检查等监督事项的建议"⟩⟩
theorem rule_6d1388a5ca37_34 (a b : Evidence) :
    review check_6d1388a5ca37_34 a b =
      (interpret check_6d1388a5ca37_34.first.mode .yes, interpret check_6d1388a5ca37_34.second.mode .yes) ↔
      (a.applies check_6d1388a5ca37_34.first = .yes ∧ a.occurrence check_6d1388a5ca37_34.first = .yes) ∧
      (b.applies check_6d1388a5ca37_34.second = .yes ∧ b.occurrence check_6d1388a5ca37_34.second = .yes) :=
  review_iff check_6d1388a5ca37_34 a b
example : tests check_6d1388a5ca37_34 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文节选
第二十二条（节选）　无条件开放的政务数据应当以可机读标准格式开放，公民、法人和其他组织可以通过开放平台在线访问、获取。
同句分段核对义务与可选行为
-/
def check_2523c83fab3b_22 : Rule :=
  ⟨⟨"无条件开放的政务数据", .duty, "以可机读标准格式开放"⟩, ⟨"公民、法人和其他组织", .option, "通过开放平台在线访问、获取"⟩⟩
theorem rule_2523c83fab3b_22 (a b : Evidence) :
    review check_2523c83fab3b_22 a b =
      (interpret check_2523c83fab3b_22.first.mode .yes, interpret check_2523c83fab3b_22.second.mode .yes) ↔
      (a.applies check_2523c83fab3b_22.first = .yes ∧ a.occurrence check_2523c83fab3b_22.first = .yes) ∧
      (b.applies check_2523c83fab3b_22.second = .yes ∧ b.occurrence check_2523c83fab3b_22.second = .yes) :=
  review_iff check_2523c83fab3b_22 a b
example : tests check_2523c83fab3b_22 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第四十一条（节选）　对于城市更新中的违法行为，任何单位和个人有权向市和区人民政府有关部门投诉、举报，市和区人民政府有关部门应当按照规定及时核实处理。
同句分段核对权利与义务
-/
def check_b8083ba54a43_41 : Rule :=
  ⟨⟨"对于城市更新中的违法行为，任何单位和个人", .right, "向市和区人民政府有关部门投诉、举报"⟩, ⟨"市和区人民政府有关部门", .duty, "按照规定及时核实处理"⟩⟩
theorem rule_b8083ba54a43_41 (a b : Evidence) :
    review check_b8083ba54a43_41 a b =
      (interpret check_b8083ba54a43_41.first.mode .yes, interpret check_b8083ba54a43_41.second.mode .yes) ↔
      (a.applies check_b8083ba54a43_41.first = .yes ∧ a.occurrence check_b8083ba54a43_41.first = .yes) ∧
      (b.applies check_b8083ba54a43_41.second = .yes ∧ b.occurrence check_b8083ba54a43_41.second = .yes) :=
  review_iff check_b8083ba54a43_41 a b
example : tests check_b8083ba54a43_41 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文节选
第三十三条（节选）　房屋安全使用行政主管部门对正在进行的违法拆改房屋、装饰装修等行为，应当责令立即停止施工，可以扣押违法施工的设备、工具和材料。
同句分段核对义务与可选行为
-/
def check_e762b438bbcc_33 : Rule :=
  ⟨⟨"房屋安全使用行政主管部门对正在进行的违法拆改房屋、装饰装修等行为，", .duty, "责令立即停止施工"⟩, ⟨"", .option, "扣押违法施工的设备、工具和材料"⟩⟩
theorem rule_e762b438bbcc_33 (a b : Evidence) :
    review check_e762b438bbcc_33 a b =
      (interpret check_e762b438bbcc_33.first.mode .yes, interpret check_e762b438bbcc_33.second.mode .yes) ↔
      (a.applies check_e762b438bbcc_33.first = .yes ∧ a.occurrence check_e762b438bbcc_33.first = .yes) ∧
      (b.applies check_e762b438bbcc_33.second = .yes ∧ b.occurrence check_e762b438bbcc_33.second = .yes) :=
  review_iff check_e762b438bbcc_33 a b
example : tests check_e762b438bbcc_33 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文节选
第二十六条（节选）　招标人依据法律、行政法规的规定，根据招标项目的特点和需要，有权自主确定投标人资格审查标准、评标标准、评标办法和定标原则等内容，任何组织和个人不得干涉。
同句分段核对权利与禁止
-/
def check_ace1addfd1ec_26 : Rule :=
  ⟨⟨"招标人依据法律、行政法规的规定，根据招标项目的特点和需要，", .right, "自主确定投标人资格审查标准、评标标准、评标办法和定标原则等内容"⟩, ⟨"任何组织和个人", .ban, "干涉"⟩⟩
theorem rule_ace1addfd1ec_26 (a b : Evidence) :
    review check_ace1addfd1ec_26 a b =
      (interpret check_ace1addfd1ec_26.first.mode .yes, interpret check_ace1addfd1ec_26.second.mode .yes) ↔
      (a.applies check_ace1addfd1ec_26.first = .yes ∧ a.occurrence check_ace1addfd1ec_26.first = .yes) ∧
      (b.applies check_ace1addfd1ec_26.second = .yes ∧ b.occurrence check_ace1addfd1ec_26.second = .yes) :=
  review_iff check_ace1addfd1ec_26 a b
example : tests check_ace1addfd1ec_26 =
    [.exercised, .notSeen, .notExercised, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .exercised] := by rfl

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第二十三条（节选）　村民选举委员会应当向选民介绍正式候选人的基本情况，可以组织正式候选人进行竞选演讲并接受村民的询问。
同句分段核对义务与可选行为
-/
def check_86e101a0c174_23 : Rule :=
  ⟨⟨"村民选举委员会", .duty, "向选民介绍正式候选人的基本情况"⟩, ⟨"", .option, "组织正式候选人进行竞选演讲并接受村民的询问"⟩⟩
theorem rule_86e101a0c174_23 (a b : Evidence) :
    review check_86e101a0c174_23 a b =
      (interpret check_86e101a0c174_23.first.mode .yes, interpret check_86e101a0c174_23.second.mode .yes) ↔
      (a.applies check_86e101a0c174_23.first = .yes ∧ a.occurrence check_86e101a0c174_23.first = .yes) ∧
      (b.applies check_86e101a0c174_23.second = .yes ∧ b.occurrence check_86e101a0c174_23.second = .yes) :=
  review_iff check_86e101a0c174_23 a b
example : tests check_86e101a0c174_23 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第二十一条（节选）　对在保修期限内商品出现质量问题，没有保修单位的或者经两次修理仍不能正常使用的，经营者应当免费为消费者更换或者退货，并应当按照不低于商品销售价款的百分之五补偿消费者。
同句分段核对义务与义务
-/
def check_25aa9dd86caf_21 : Rule :=
  ⟨⟨"对在保修期限内商品出现质量问题，没有保修单位的或者经两次修理仍不能正常使用的，经营者", .duty, "免费为消费者更换或者退货"⟩, ⟨"并", .duty, "按照不低于商品销售价款的百分之五补偿消费者"⟩⟩
theorem rule_25aa9dd86caf_21 (a b : Evidence) :
    review check_25aa9dd86caf_21 a b =
      (interpret check_25aa9dd86caf_21.first.mode .yes, interpret check_25aa9dd86caf_21.second.mode .yes) ↔
      (a.applies check_25aa9dd86caf_21.first = .yes ∧ a.occurrence check_25aa9dd86caf_21.first = .yes) ∧
      (b.applies check_25aa9dd86caf_21.second = .yes ∧ b.occurrence check_25aa9dd86caf_21.second = .yes) :=
  review_iff check_25aa9dd86caf_21 a b
example : tests check_25aa9dd86caf_21 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《天津市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808
原文节选
第二十四条（节选）　任何人不得伪造、涂改、出租、买卖、转让有关献血证件或者记录，不得出具虚假证明文件。
同句分段核对禁止与禁止
-/
def check_56e5d664e1ad_24 : Rule :=
  ⟨⟨"任何人", .ban, "伪造、涂改、出租、买卖、转让有关献血证件或者记录"⟩, ⟨"", .ban, "出具虚假证明文件"⟩⟩
theorem rule_56e5d664e1ad_24 (a b : Evidence) :
    review check_56e5d664e1ad_24 a b =
      (interpret check_56e5d664e1ad_24.first.mode .yes, interpret check_56e5d664e1ad_24.second.mode .yes) ↔
      (a.applies check_56e5d664e1ad_24.first = .yes ∧ a.occurrence check_56e5d664e1ad_24.first = .yes) ∧
      (b.applies check_56e5d664e1ad_24.second = .yes ∧ b.occurrence check_56e5d664e1ad_24.second = .yes) :=
  review_iff check_56e5d664e1ad_24 a b
example : tests check_56e5d664e1ad_24 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文节选
第二十八条（节选）　经营者销售的商品量、提供的计时服务量和信息服务量的实际值与结算值应当相符，其计量偏差必须符合国家和本市的有关规定。
同句分段核对义务与义务
-/
def check_7a93d9ae69e7_28 : Rule :=
  ⟨⟨"经营者销售的商品量、提供的计时服务量和信息服务量的实际值与结算值", .duty, "相符"⟩, ⟨"其计量偏差", .duty, "符合国家和本市的有关规定"⟩⟩
theorem rule_7a93d9ae69e7_28 (a b : Evidence) :
    review check_7a93d9ae69e7_28 a b =
      (interpret check_7a93d9ae69e7_28.first.mode .yes, interpret check_7a93d9ae69e7_28.second.mode .yes) ↔
      (a.applies check_7a93d9ae69e7_28.first = .yes ∧ a.occurrence check_7a93d9ae69e7_28.first = .yes) ∧
      (b.applies check_7a93d9ae69e7_28.second = .yes ∧ b.occurrence check_7a93d9ae69e7_28.second = .yes) :=
  review_iff check_7a93d9ae69e7_28 a b
example : tests check_7a93d9ae69e7_28 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
