import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第四十八条（节选）　公民、法人或者其他组织可以对政府依法公开的信息进行公益性或者经营性的增值开发，但不得侵害他人的合法权益。
相邻行为分别核对可选行为与禁止
-/
def check_ee33a9bef93f_48 : Rule :=
  ⟨⟨"公民、法人或者其他组织", .option, "对政府依法公开的信息进行公益性或者经营性的增值开发"⟩, ⟨"但", .ban, "侵害他人的合法权益"⟩⟩
theorem rule_ee33a9bef93f_48 (a b : Evidence) :
    review check_ee33a9bef93f_48 a b =
      (interpret check_ee33a9bef93f_48.first.mode .yes, interpret check_ee33a9bef93f_48.second.mode .yes) ↔
      (a.applies check_ee33a9bef93f_48.first = .yes ∧ a.occurrence check_ee33a9bef93f_48.first = .yes) ∧
      (b.applies check_ee33a9bef93f_48.second = .yes ∧ b.occurrence check_ee33a9bef93f_48.second = .yes) :=
  review_iff check_ee33a9bef93f_48 a b
example : tests check_ee33a9bef93f_48 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文节选
第四十八条（节选）　交通行政主管部门进行监督检查时，可以向公共汽车电车线路经营者、从业人员和乘客了解情况，查阅和复制有关材料，但应当保守被调查单位和个人的商业秘密、个人隐私。
相邻行为分别核对可选行为与义务
-/
def check_ac70a1a9a5c4_48 : Rule :=
  ⟨⟨"交通行政主管部门进行监督检查时，", .option, "向公共汽车电车线路经营者、从业人员和乘客了解情况，查阅和复制有关材料"⟩, ⟨"但", .duty, "保守被调查单位和个人的商业秘密、个人隐私"⟩⟩
theorem rule_ac70a1a9a5c4_48 (a b : Evidence) :
    review check_ac70a1a9a5c4_48 a b =
      (interpret check_ac70a1a9a5c4_48.first.mode .yes, interpret check_ac70a1a9a5c4_48.second.mode .yes) ↔
      (a.applies check_ac70a1a9a5c4_48.first = .yes ∧ a.occurrence check_ac70a1a9a5c4_48.first = .yes) ∧
      (b.applies check_ac70a1a9a5c4_48.second = .yes ∧ b.occurrence check_ac70a1a9a5c4_48.second = .yes) :=
  review_iff check_ac70a1a9a5c4_48 a b
example : tests check_ac70a1a9a5c4_48 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第五十条（节选）　工业垃圾、医疗垃圾及其他有毒有害垃圾应当按照《中华人民共和国固体废物污染环境防治法》、国务院《医疗废物管理条例》等有关法律、法规的规定单独收集、运输和处置，不得混入生活垃圾或者随意抛弃。
相邻行为分别核对义务与禁止
-/
def check_96bfb17d468d_50 : Rule :=
  ⟨⟨"工业垃圾、医疗垃圾及其他有毒有害垃圾", .duty, "按照《中华人民共和国固体废物污染环境防治法》、国务院《医疗废物管理条例》等有关法律、法规的规定单独收集、运输和处置"⟩, ⟨"", .ban, "混入生活垃圾或者随意抛弃"⟩⟩
theorem rule_96bfb17d468d_50 (a b : Evidence) :
    review check_96bfb17d468d_50 a b =
      (interpret check_96bfb17d468d_50.first.mode .yes, interpret check_96bfb17d468d_50.second.mode .yes) ↔
      (a.applies check_96bfb17d468d_50.first = .yes ∧ a.occurrence check_96bfb17d468d_50.first = .yes) ∧
      (b.applies check_96bfb17d468d_50.second = .yes ∧ b.occurrence check_96bfb17d468d_50.second = .yes) :=
  review_iff check_96bfb17d468d_50 a b
example : tests check_96bfb17d468d_50 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第六十七条（节选）　物业服务人可以将物业服务区域内的秩序维护、清洁卫生、园林绿化、共用部位和共用设施设备的维修养护等专项服务业务委托给专业性服务企业，但不得将该区域内的全部物业管理一并委托给他人。
相邻行为分别核对可选行为与禁止
-/
def check_0297df22a88d_67 : Rule :=
  ⟨⟨"物业服务人", .option, "将物业服务区域内的秩序维护、清洁卫生、园林绿化、共用部位和共用设施设备的维修养护等专项服务业务委托给专业性服务企业"⟩, ⟨"但", .ban, "将该区域内的全部物业管理一并委托给他人"⟩⟩
theorem rule_0297df22a88d_67 (a b : Evidence) :
    review check_0297df22a88d_67 a b =
      (interpret check_0297df22a88d_67.first.mode .yes, interpret check_0297df22a88d_67.second.mode .yes) ↔
      (a.applies check_0297df22a88d_67.first = .yes ∧ a.occurrence check_0297df22a88d_67.first = .yes) ∧
      (b.applies check_0297df22a88d_67.second = .yes ∧ b.occurrence check_0297df22a88d_67.second = .yes) :=
  review_iff check_0297df22a88d_67 a b
example : tests check_0297df22a88d_67 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

end LocalLaw.Supplement
