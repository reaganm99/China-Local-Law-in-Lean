import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《凉山彝族自治州优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c0ec4e7b51
原文节选
第七条（节选）　自治州、县（市）人民政府及其有关部门应当落实公平竞争审查制度，制定涉及市场主体生产经营活动的政策措施应当经过公平竞争审查，并定期评估，及时清理、废除含有妨碍全国统一大市场和公平竞争内容的政策措施，保障市场主体公平参与市场竞争。
同句分段核对义务与义务
-/
def check_d25c599932f0_7 : Rule :=
  ⟨⟨"自治州、县（市）人民政府及其有关部门", .duty, "落实公平竞争审查制度"⟩, ⟨"制定涉及市场主体生产经营活动的政策措施", .duty, "经过公平竞争审查，并定期评估，及时清理、废除含有妨碍全国统一大市场和公平竞争内容的政策措施，保障市场主体公平参与市场竞争"⟩⟩
theorem rule_d25c599932f0_7 (a b : Evidence) :
    review check_d25c599932f0_7 a b =
      (interpret check_d25c599932f0_7.first.mode .yes, interpret check_d25c599932f0_7.second.mode .yes) ↔
      (a.applies check_d25c599932f0_7.first = .yes ∧ a.occurrence check_d25c599932f0_7.first = .yes) ∧
      (b.applies check_d25c599932f0_7.second = .yes ∧ b.occurrence check_d25c599932f0_7.second = .yes) :=
  review_iff check_d25c599932f0_7 a b
example : tests check_d25c599932f0_7 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c0ec4e7b51
原文节选
第十九条（节选）　自治州、县（市）人民政府应当合理利用土地资源，向市场主体供应国有建设用地应当符合相关规定。
同句分段核对义务与义务
-/
def check_d25c599932f0_19 : Rule :=
  ⟨⟨"自治州、县（市）人民政府", .duty, "合理利用土地资源"⟩, ⟨"向市场主体供应国有建设用地", .duty, "符合相关规定"⟩⟩
theorem rule_d25c599932f0_19 (a b : Evidence) :
    review check_d25c599932f0_19 a b =
      (interpret check_d25c599932f0_19.first.mode .yes, interpret check_d25c599932f0_19.second.mode .yes) ↔
      (a.applies check_d25c599932f0_19.first = .yes ∧ a.occurrence check_d25c599932f0_19.first = .yes) ∧
      (b.applies check_d25c599932f0_19.second = .yes ∧ b.occurrence check_d25c599932f0_19.second = .yes) :=
  review_iff check_d25c599932f0_19 a b
example : tests check_d25c599932f0_19 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c0ec4e7b51
原文节选
第二十七条（节选）　自治州、县（市）人民政府应当建立以市场主体需求为导向的政务服务“好差评”制度，市场主体可以通过线上线下渠道评价服务绩效。
同句分段核对义务与可选行为
-/
def check_d25c599932f0_27 : Rule :=
  ⟨⟨"自治州、县（市）人民政府", .duty, "建立以市场主体需求为导向的政务服务“好差评”制度"⟩, ⟨"市场主体", .option, "通过线上线下渠道评价服务绩效"⟩⟩
theorem rule_d25c599932f0_27 (a b : Evidence) :
    review check_d25c599932f0_27 a b =
      (interpret check_d25c599932f0_27.first.mode .yes, interpret check_d25c599932f0_27.second.mode .yes) ↔
      (a.applies check_d25c599932f0_27.first = .yes ∧ a.occurrence check_d25c599932f0_27.first = .yes) ∧
      (b.applies check_d25c599932f0_27.second = .yes ∧ b.occurrence check_d25c599932f0_27.second = .yes) :=
  review_iff check_d25c599932f0_27 a b
example : tests check_d25c599932f0_27 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第十四条（节选）　在城市市容和环境卫生责任区内，责任人可以自己履行城市市容和环境卫生维护义务，也可以委托他人代为履行。
同句分段核对可选行为与可选行为
-/
def check_5fbb5c80a713_14 : Rule :=
  ⟨⟨"在城市市容和环境卫生责任区内，责任人", .option, "自己履行城市市容和环境卫生维护义务"⟩, ⟨"也", .option, "委托他人代为履行"⟩⟩
theorem rule_5fbb5c80a713_14 (a b : Evidence) :
    review check_5fbb5c80a713_14 a b =
      (interpret check_5fbb5c80a713_14.first.mode .yes, interpret check_5fbb5c80a713_14.second.mode .yes) ↔
      (a.applies check_5fbb5c80a713_14.first = .yes ∧ a.occurrence check_5fbb5c80a713_14.first = .yes) ∧
      (b.applies check_5fbb5c80a713_14.second = .yes ∧ b.occurrence check_5fbb5c80a713_14.second = .yes) :=
  review_iff check_5fbb5c80a713_14 a b
example : tests check_5fbb5c80a713_14 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第十五条（节选）　城市建（构）筑物的外观应当符合城市容貌标准，各县（市）可以根据实际情况将地域民族特色加入外观设计。
同句分段核对义务与可选行为
-/
def check_5fbb5c80a713_15 : Rule :=
  ⟨⟨"城市建（构）筑物的外观", .duty, "符合城市容貌标准"⟩, ⟨"各县（市）", .option, "根据实际情况将地域民族特色加入外观设计"⟩⟩
theorem rule_5fbb5c80a713_15 (a b : Evidence) :
    review check_5fbb5c80a713_15 a b =
      (interpret check_5fbb5c80a713_15.first.mode .yes, interpret check_5fbb5c80a713_15.second.mode .yes) ↔
      (a.applies check_5fbb5c80a713_15.first = .yes ∧ a.occurrence check_5fbb5c80a713_15.first = .yes) ∧
      (b.applies check_5fbb5c80a713_15.second = .yes ∧ b.occurrence check_5fbb5c80a713_15.second = .yes) :=
  review_iff check_5fbb5c80a713_15 a b
example : tests check_5fbb5c80a713_15 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第二十条（节选）　在城市道路上运输矿石（粉）、砂石、泥土、水泥、煤炭、混凝土、灰浆等货物和液体、生活垃圾、建筑垃圾、粪便等物品的各种机动车辆，应当采取密闭或者其他措施防止遗撒造成污染，并按照规定路线行驶，不得违规倾倒。
同句分段核对义务与禁止
-/
def check_5fbb5c80a713_20 : Rule :=
  ⟨⟨"在城市道路上运输矿石（粉）、砂石、泥土、水泥、煤炭、混凝土、灰浆等货物和液体、生活垃圾、建筑垃圾、粪便等物品的各种机动车辆，", .duty, "采取密闭或者其他措施防止遗撒造成污染，并按照规定路线行驶"⟩, ⟨"", .ban, "违规倾倒"⟩⟩
theorem rule_5fbb5c80a713_20 (a b : Evidence) :
    review check_5fbb5c80a713_20 a b =
      (interpret check_5fbb5c80a713_20.first.mode .yes, interpret check_5fbb5c80a713_20.second.mode .yes) ↔
      (a.applies check_5fbb5c80a713_20.first = .yes ∧ a.occurrence check_5fbb5c80a713_20.first = .yes) ∧
      (b.applies check_5fbb5c80a713_20.second = .yes ∧ b.occurrence check_5fbb5c80a713_20.second = .yes) :=
  review_iff check_5fbb5c80a713_20 a b
example : tests check_5fbb5c80a713_20 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第二十三条（节选）　文体、艺术表演等非经营活动应当在指定区域内进行，不得造成环境污染和交通阻塞。
同句分段核对义务与禁止
-/
def check_5fbb5c80a713_23 : Rule :=
  ⟨⟨"文体、艺术表演等非经营活动", .duty, "在指定区域内进行"⟩, ⟨"", .ban, "造成环境污染和交通阻塞"⟩⟩
theorem rule_5fbb5c80a713_23 (a b : Evidence) :
    review check_5fbb5c80a713_23 a b =
      (interpret check_5fbb5c80a713_23.first.mode .yes, interpret check_5fbb5c80a713_23.second.mode .yes) ↔
      (a.applies check_5fbb5c80a713_23.first = .yes ∧ a.occurrence check_5fbb5c80a713_23.first = .yes) ∧
      (b.applies check_5fbb5c80a713_23.second = .yes ∧ b.occurrence check_5fbb5c80a713_23.second = .yes) :=
  review_iff check_5fbb5c80a713_23 a b
example : tests check_5fbb5c80a713_23 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第二十四条（节选）　经县（市）人民政府批准，街道办事处、镇人民政府可以在相关主管部门指导下划定集中烧烤区域，并规范烧烤营业时段，任何烧烤摊点不得超时段和摊点范围经营。
同句分段核对可选行为与禁止
-/
def check_5fbb5c80a713_24 : Rule :=
  ⟨⟨"经县（市）人民政府批准，街道办事处、镇人民政府", .option, "在相关主管部门指导下划定集中烧烤区域，并规范烧烤营业时段"⟩, ⟨"任何烧烤摊点", .ban, "超时段和摊点范围经营"⟩⟩
theorem rule_5fbb5c80a713_24 (a b : Evidence) :
    review check_5fbb5c80a713_24 a b =
      (interpret check_5fbb5c80a713_24.first.mode .yes, interpret check_5fbb5c80a713_24.second.mode .yes) ↔
      (a.applies check_5fbb5c80a713_24.first = .yes ∧ a.occurrence check_5fbb5c80a713_24.first = .yes) ∧
      (b.applies check_5fbb5c80a713_24.second = .yes ∧ b.occurrence check_5fbb5c80a713_24.second = .yes) :=
  review_iff check_5fbb5c80a713_24 a b
example : tests check_5fbb5c80a713_24 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第二十八条（节选）　承租者应当文明使用、规范停放，不得随意停放、弃置互联网租赁车辆。
同句分段核对义务与禁止
-/
def check_5fbb5c80a713_28 : Rule :=
  ⟨⟨"承租者", .duty, "文明使用、规范停放"⟩, ⟨"", .ban, "随意停放、弃置互联网租赁车辆"⟩⟩
theorem rule_5fbb5c80a713_28 (a b : Evidence) :
    review check_5fbb5c80a713_28 a b =
      (interpret check_5fbb5c80a713_28.first.mode .yes, interpret check_5fbb5c80a713_28.second.mode .yes) ↔
      (a.applies check_5fbb5c80a713_28.first = .yes ∧ a.occurrence check_5fbb5c80a713_28.first = .yes) ∧
      (b.applies check_5fbb5c80a713_28.second = .yes ∧ b.occurrence check_5fbb5c80a713_28.second = .yes) :=
  review_iff check_5fbb5c80a713_28 a b
example : tests check_5fbb5c80a713_28 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第三十六条（节选）　县（市）人民政府应当依照国土空间规划编制城市环境卫生专项规划，城市环境卫生基础设施建设应当符合国土空间规划和城市容貌标准。
同句分段核对义务与义务
-/
def check_5fbb5c80a713_36 : Rule :=
  ⟨⟨"县（市）人民政府", .duty, "依照国土空间规划编制城市环境卫生专项规划"⟩, ⟨"城市环境卫生基础设施建设", .duty, "符合国土空间规划和城市容貌标准"⟩⟩
theorem rule_5fbb5c80a713_36 (a b : Evidence) :
    review check_5fbb5c80a713_36 a b =
      (interpret check_5fbb5c80a713_36.first.mode .yes, interpret check_5fbb5c80a713_36.second.mode .yes) ↔
      (a.applies check_5fbb5c80a713_36.first = .yes ∧ a.occurrence check_5fbb5c80a713_36.first = .yes) ∧
      (b.applies check_5fbb5c80a713_36.second = .yes ∧ b.occurrence check_5fbb5c80a713_36.second = .yes) :=
  review_iff check_5fbb5c80a713_36 a b
example : tests check_5fbb5c80a713_36 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第二十八条（节选）　安宁河流域县级以上地方人民政府农业农村主管部门应当加强农业生产经营者的指导，耕地灌溉用水应当符合相应的水质标准，防止土壤、地下水和农产品污染。
同句分段核对义务与义务
-/
def check_25d18bb74d44_28 : Rule :=
  ⟨⟨"安宁河流域县级以上地方人民政府农业农村主管部门", .duty, "加强农业生产经营者的指导"⟩, ⟨"耕地灌溉用水", .duty, "符合相应的水质标准，防止土壤、地下水和农产品污染"⟩⟩
theorem rule_25d18bb74d44_28 (a b : Evidence) :
    review check_25d18bb74d44_28 a b =
      (interpret check_25d18bb74d44_28.first.mode .yes, interpret check_25d18bb74d44_28.second.mode .yes) ↔
      (a.applies check_25d18bb74d44_28.first = .yes ∧ a.occurrence check_25d18bb74d44_28.first = .yes) ∧
      (b.applies check_25d18bb74d44_28.second = .yes ∧ b.occurrence check_25d18bb74d44_28.second = .yes) :=
  review_iff check_25d18bb74d44_28 a b
example : tests check_25d18bb74d44_28 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《凉山彝族自治州电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570bb6354cc8
原文节选
第二十二条（节选）　未设电动自行车停放场所、停放区域的，电动自行车临时停放不得妨碍其他车辆和行人通行，不得占用无障碍设施、城市绿地等区域。
同句分段核对禁止与禁止
-/
def check_023a6a3a325c_22 : Rule :=
  ⟨⟨"未设电动自行车停放场所、停放区域的，电动自行车临时停放", .ban, "妨碍其他车辆和行人通行"⟩, ⟨"", .ban, "占用无障碍设施、城市绿地等区域"⟩⟩
theorem rule_023a6a3a325c_22 (a b : Evidence) :
    review check_023a6a3a325c_22 a b =
      (interpret check_023a6a3a325c_22.first.mode .yes, interpret check_023a6a3a325c_22.second.mode .yes) ↔
      (a.applies check_023a6a3a325c_22.first = .yes ∧ a.occurrence check_023a6a3a325c_22.first = .yes) ∧
      (b.applies check_023a6a3a325c_22.second = .yes ∧ b.occurrence check_023a6a3a325c_22.second = .yes) :=
  review_iff check_023a6a3a325c_22 a b
example : tests check_023a6a3a325c_22 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
