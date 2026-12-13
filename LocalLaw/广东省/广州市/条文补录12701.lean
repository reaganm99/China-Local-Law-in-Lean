import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第三条（节选）　本条例所称公共图书馆是指由各级人民政府设立，面向社会公众开放的，收集、整理、保存、研究和利用文献信息资源的公益性服务机构。
本法规术语与完整定义的双向比对
-/
def check_c0555304d246_3 : Rule :=
  ⟨"公共图书馆", "由各级人民政府设立，面向社会公众开放的，收集、整理、保存、研究和利用文献信息资源的公益性服务机构"⟩
theorem rule_c0555304d246_3 (e : Review) :
    assess check_c0555304d246_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c0555304d246_3.term = .yes ∧
      ((e.description check_c0555304d246_3.meaning = .yes ∧ e.usage check_c0555304d246_3.term = .no) ∨
       (e.description check_c0555304d246_3.meaning = .no ∧ e.usage check_c0555304d246_3.term = .yes)) :=
  conflict_iff check_c0555304d246_3 e
example : tests check_c0555304d246_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广州市城市快速路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b95d61047668
原文节选
第二条（节选）　本条例所称城市快速路，是指设计时速在60公里以上、全部或部分采用立体交叉与控制出入、专供机动车分道行驶的城市道路、道路用地及其附属设施。
本法规术语与完整定义的双向比对
-/
def check_2697bb2360ec_2 : Rule :=
  ⟨"城市快速路", "设计时速在60公里以上、全部或部分采用立体交叉与控制出入、专供机动车分道行驶的城市道路、道路用地及其附属设施"⟩
theorem rule_2697bb2360ec_2 (e : Review) :
    assess check_2697bb2360ec_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2697bb2360ec_2.term = .yes ∧
      ((e.description check_2697bb2360ec_2.meaning = .yes ∧ e.usage check_2697bb2360ec_2.term = .no) ∨
       (e.description check_2697bb2360ec_2.meaning = .no ∧ e.usage check_2697bb2360ec_2.term = .yes)) :=
  conflict_iff check_2697bb2360ec_2 e
example : tests check_2697bb2360ec_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文节选
第二条（节选）　本条例所称巡游出租汽车，是指依法取得运营许可，设置客运服务标志，可以巡游揽客、站点候客和提供电召服务，按照乘客意愿提供客运服务，并按照规定的项目和标准收费的七座以下乘用车。
本法规术语与完整定义的双向比对
-/
def check_78c65d315673_2 : Rule :=
  ⟨"巡游出租汽车", "依法取得运营许可，设置客运服务标志，可以巡游揽客、站点候客和提供电召服务，按照乘客意愿提供客运服务，并按照规定的项目和标准收费的七座以下乘用车"⟩
theorem rule_78c65d315673_2 (e : Review) :
    assess check_78c65d315673_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_78c65d315673_2.term = .yes ∧
      ((e.description check_78c65d315673_2.meaning = .yes ∧ e.usage check_78c65d315673_2.term = .no) ∨
       (e.description check_78c65d315673_2.meaning = .no ∧ e.usage check_78c65d315673_2.term = .yes)) :=
  conflict_iff check_78c65d315673_2 e
example : tests check_78c65d315673_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广州市建筑废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1
原文节选
第二条（节选）　本条例所称建筑废弃物，是指新建、改建、扩建、平整、修缮、拆除各类建筑物、构筑物、管网、场地、道路、河道等工程以及装饰装修房屋等过程中产生的弃土、弃料和其他固体废弃物。
本法规术语与完整定义的双向比对
-/
def check_a50098e4f01b_2 : Rule :=
  ⟨"建筑废弃物", "新建、改建、扩建、平整、修缮、拆除各类建筑物、构筑物、管网、场地、道路、河道等工程以及装饰装修房屋等过程中产生的弃土、弃料和其他固体废弃物"⟩
theorem rule_a50098e4f01b_2 (e : Review) :
    assess check_a50098e4f01b_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a50098e4f01b_2.term = .yes ∧
      ((e.description check_a50098e4f01b_2.meaning = .yes ∧ e.usage check_a50098e4f01b_2.term = .no) ∨
       (e.description check_a50098e4f01b_2.meaning = .no ∧ e.usage check_a50098e4f01b_2.term = .yes)) :=
  conflict_iff check_a50098e4f01b_2 e
example : tests check_a50098e4f01b_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广州市智能网联汽车创新发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2edeb60a92
原文节选
第二条（节选）　本条例所称智能网联汽车，是指搭载车载传感器、控制器、执行器等装置，融合通信与网络技术，可以与外界实现智能信息交换，具备复杂环境感知、智能决策、协同控制等功能的汽车，包括有条件自动驾驶汽车、高度自动驾驶汽车和完全自动驾驶汽车。
本法规术语与完整定义的双向比对
-/
def check_892ede9c75cb_2 : Rule :=
  ⟨"智能网联汽车", "搭载车载传感器、控制器、执行器等装置，融合通信与网络技术，可以与外界实现智能信息交换，具备复杂环境感知、智能决策、协同控制等功能的汽车，包括有条件自动驾驶汽车、高度自动驾驶汽车和完全自动驾驶汽车"⟩
theorem rule_892ede9c75cb_2 (e : Review) :
    assess check_892ede9c75cb_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_892ede9c75cb_2.term = .yes ∧
      ((e.description check_892ede9c75cb_2.meaning = .yes ∧ e.usage check_892ede9c75cb_2.term = .no) ∨
       (e.description check_892ede9c75cb_2.meaning = .no ∧ e.usage check_892ede9c75cb_2.term = .yes)) :=
  conflict_iff check_892ede9c75cb_2 e
example : tests check_892ede9c75cb_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第六十条（节选）　本规定所称的学校，是指承担未成年人教育任务的，由地方人民政府设置或者批准设置的全日制小学、全日制普通中学、中等职业技术学校、专门学校、残障学校和智障学校等。
本法规术语与完整定义的双向比对
-/
def check_d166b0c88325_60 : Rule :=
  ⟨"学校", "承担未成年人教育任务的，由地方人民政府设置或者批准设置的全日制小学、全日制普通中学、中等职业技术学校、专门学校、残障学校和智障学校等"⟩
theorem rule_d166b0c88325_60 (e : Review) :
    assess check_d166b0c88325_60 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d166b0c88325_60.term = .yes ∧
      ((e.description check_d166b0c88325_60.meaning = .yes ∧ e.usage check_d166b0c88325_60.term = .no) ∨
       (e.description check_d166b0c88325_60.meaning = .no ∧ e.usage check_d166b0c88325_60.term = .yes)) :=
  conflict_iff check_d166b0c88325_60 e
example : tests check_d166b0c88325_60 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广州市机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bd4a203552f6e
原文节选
第三十二条（节选）　本规定所称机动车排气污染，是指机动车排放的各种污染物对大气环境所造成的污染，包括机动车排气管、曲轴箱、油箱和燃油系统蒸发排放的污染物等所造成的污染。
本法规术语与完整定义的双向比对
-/
def check_a1515c96c81a_32 : Rule :=
  ⟨"机动车排气污染", "机动车排放的各种污染物对大气环境所造成的污染，包括机动车排气管、曲轴箱、油箱和燃油系统蒸发排放的污染物等所造成的污染"⟩
theorem rule_a1515c96c81a_32 (e : Review) :
    assess check_a1515c96c81a_32 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a1515c96c81a_32.term = .yes ∧
      ((e.description check_a1515c96c81a_32.meaning = .yes ∧ e.usage check_a1515c96c81a_32.term = .no) ∨
       (e.description check_a1515c96c81a_32.meaning = .no ∧ e.usage check_a1515c96c81a_32.term = .yes)) :=
  conflict_iff check_a1515c96c81a_32 e
example : tests check_a1515c96c81a_32 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
