import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《武汉市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9
原文节选
第二条（节选）　本条例所称科技成果转化，是指为提高生产力水平而对科学研究与技术开发产生的具有实用价值的科技成果所进行的后续试验、开发、应用、推广直至形成新产品、新工艺、新材料，发展新产业等活动。
本法规术语与完整定义的双向比对
-/
def check_ce65f8a77d3f_2 : Rule :=
  ⟨"科技成果转化", "为提高生产力水平而对科学研究与技术开发产生的具有实用价值的科技成果所进行的后续试验、开发、应用、推广直至形成新产品、新工艺、新材料，发展新产业等活动"⟩
theorem rule_ce65f8a77d3f_2 (e : Review) :
    assess check_ce65f8a77d3f_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ce65f8a77d3f_2.term = .yes ∧
      ((e.description check_ce65f8a77d3f_2.meaning = .yes ∧ e.usage check_ce65f8a77d3f_2.term = .no) ∨
       (e.description check_ce65f8a77d3f_2.meaning = .no ∧ e.usage check_ce65f8a77d3f_2.term = .yes)) :=
  conflict_iff check_ce65f8a77d3f_2 e
example : tests check_ce65f8a77d3f_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文节选
第三十八条（节选）　本条例所称公共体育场地设施，是指政府或者社会力量举办的，开展体育活动的公益性体育场馆等建筑物、场地和设备。
本法规术语与完整定义的双向比对
-/
def check_bb68b8c52b37_38 : Rule :=
  ⟨"公共体育场地设施", "政府或者社会力量举办的，开展体育活动的公益性体育场馆等建筑物、场地和设备"⟩
theorem rule_bb68b8c52b37_38 (e : Review) :
    assess check_bb68b8c52b37_38 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_bb68b8c52b37_38.term = .yes ∧
      ((e.description check_bb68b8c52b37_38.meaning = .yes ∧ e.usage check_bb68b8c52b37_38.term = .no) ∨
       (e.description check_bb68b8c52b37_38.meaning = .no ∧ e.usage check_bb68b8c52b37_38.term = .yes)) :=
  conflict_iff check_bb68b8c52b37_38 e
example : tests check_bb68b8c52b37_38 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《武汉市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223759d0823d2
原文节选
第二条（节选）　本条例所称再生资源，是指在社会生产和生活消费过程中产生的，已经失去原有全部或者部分使用价值，经过回收、加工处理，能够使其重新获得使用价值的废旧金属、报废电子产品、报废机电设备及其零部件、废造纸原料、废轻化工原料、废玻璃等固体废物。
本法规术语与完整定义的双向比对
-/
def check_365204189779_2 : Rule :=
  ⟨"再生资源", "在社会生产和生活消费过程中产生的，已经失去原有全部或者部分使用价值，经过回收、加工处理，能够使其重新获得使用价值的废旧金属、报废电子产品、报废机电设备及其零部件、废造纸原料、废轻化工原料、废玻璃等固体废物"⟩
theorem rule_365204189779_2 (e : Review) :
    assess check_365204189779_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_365204189779_2.term = .yes ∧
      ((e.description check_365204189779_2.meaning = .yes ∧ e.usage check_365204189779_2.term = .no) ∨
       (e.description check_365204189779_2.meaning = .no ∧ e.usage check_365204189779_2.term = .yes)) :=
  conflict_iff check_365204189779_2 e
example : tests check_365204189779_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第六十八条（节选）　本条例所称都市发展区，是指本市主城区以及主城区周边城市化和工业化重点拓展的空间区域，其具体范围由市城乡规划主管部门根据城市总体规划划定。
本法规术语与完整定义的双向比对
-/
def check_052e8e0f0cf3_68 : Rule :=
  ⟨"都市发展区", "本市主城区以及主城区周边城市化和工业化重点拓展的空间区域，其具体范围由市城乡规划主管部门根据城市总体规划划定"⟩
theorem rule_052e8e0f0cf3_68 (e : Review) :
    assess check_052e8e0f0cf3_68 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_052e8e0f0cf3_68.term = .yes ∧
      ((e.description check_052e8e0f0cf3_68.meaning = .yes ∧ e.usage check_052e8e0f0cf3_68.term = .no) ∨
       (e.description check_052e8e0f0cf3_68.meaning = .no ∧ e.usage check_052e8e0f0cf3_68.term = .yes)) :=
  conflict_iff check_052e8e0f0cf3_68 e
example : tests check_052e8e0f0cf3_68 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第三条（节选）　本条例所称城市综合管理，是指各级人民政府及相关部门依法对城市公共基础设施、公共客运交通、道路交通安全、市容环境、生态环境、园林绿化、湖泊保护等实施的规划、服务和管理活动。
本法规术语与完整定义的双向比对
-/
def check_3af3303b7a9b_3 : Rule :=
  ⟨"城市综合管理", "各级人民政府及相关部门依法对城市公共基础设施、公共客运交通、道路交通安全、市容环境、生态环境、园林绿化、湖泊保护等实施的规划、服务和管理活动"⟩
theorem rule_3af3303b7a9b_3 (e : Review) :
    assess check_3af3303b7a9b_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3af3303b7a9b_3.term = .yes ∧
      ((e.description check_3af3303b7a9b_3.meaning = .yes ∧ e.usage check_3af3303b7a9b_3.term = .no) ∨
       (e.description check_3af3303b7a9b_3.meaning = .no ∧ e.usage check_3af3303b7a9b_3.term = .yes)) :=
  conflict_iff check_3af3303b7a9b_3 e
example : tests check_3af3303b7a9b_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文节选
第二条（节选）　本条例所称宗教事务，是指按照国家有关规定依法成立的宗教团体、依法登记的宗教活动场所、经认定的宗教教职人员、信教公民与国家、社会、个人之间存在的相关社会公共事务。
本法规术语与完整定义的双向比对
-/
def check_95f689ff31a6_2 : Rule :=
  ⟨"宗教事务", "按照国家有关规定依法成立的宗教团体、依法登记的宗教活动场所、经认定的宗教教职人员、信教公民与国家、社会、个人之间存在的相关社会公共事务"⟩
theorem rule_95f689ff31a6_2 (e : Review) :
    assess check_95f689ff31a6_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_95f689ff31a6_2.term = .yes ∧
      ((e.description check_95f689ff31a6_2.meaning = .yes ∧ e.usage check_95f689ff31a6_2.term = .no) ∨
       (e.description check_95f689ff31a6_2.meaning = .no ∧ e.usage check_95f689ff31a6_2.term = .yes)) :=
  conflict_iff check_95f689ff31a6_2 e
example : tests check_95f689ff31a6_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第五十六条（节选）　本办法所称循环经济，是指在生产、流通和消费等过程中进行的减量化、再利用、资源化活动的总称。
本法规术语与完整定义的双向比对
-/
def check_f13be06f7fe1_56 : Rule :=
  ⟨"循环经济", "在生产、流通和消费等过程中进行的减量化、再利用、资源化活动的总称"⟩
theorem rule_f13be06f7fe1_56 (e : Review) :
    assess check_f13be06f7fe1_56 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f13be06f7fe1_56.term = .yes ∧
      ((e.description check_f13be06f7fe1_56.meaning = .yes ∧ e.usage check_f13be06f7fe1_56.term = .no) ∨
       (e.description check_f13be06f7fe1_56.meaning = .no ∧ e.usage check_f13be06f7fe1_56.term = .yes)) :=
  conflict_iff check_f13be06f7fe1_56 e
example : tests check_f13be06f7fe1_56 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第五十七条（节选）　本办法所称城市矿产，是指工业化和城镇化过程中产生和蕴藏于废旧机电设备、电线电缆、通讯工具、汽车、家电、电子产品、金属和塑料包装物以及废料中，可循环利用的钢铁、有色金属、贵金属、塑料、橡胶等资源。
本法规术语与完整定义的双向比对
-/
def check_f13be06f7fe1_57 : Rule :=
  ⟨"城市矿产", "工业化和城镇化过程中产生和蕴藏于废旧机电设备、电线电缆、通讯工具、汽车、家电、电子产品、金属和塑料包装物以及废料中，可循环利用的钢铁、有色金属、贵金属、塑料、橡胶等资源"⟩
theorem rule_f13be06f7fe1_57 (e : Review) :
    assess check_f13be06f7fe1_57 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f13be06f7fe1_57.term = .yes ∧
      ((e.description check_f13be06f7fe1_57.meaning = .yes ∧ e.usage check_f13be06f7fe1_57.term = .no) ∨
       (e.description check_f13be06f7fe1_57.meaning = .no ∧ e.usage check_f13be06f7fe1_57.term = .yes)) :=
  conflict_iff check_f13be06f7fe1_57 e
example : tests check_f13be06f7fe1_57 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
