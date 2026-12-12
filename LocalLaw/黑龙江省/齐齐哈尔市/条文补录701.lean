import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第四十四条（节选）　任何单位或者个人不得擅自设置、移动、涂改或者损毁历史街区标志牌、历史建筑保护标志。
普遍禁止
-/
def check_7677cf8e5ebb_44 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自设置、移动、涂改或者损毁历史街区标志牌、历史建筑保护标志", true⟩
theorem rule_7677cf8e5ebb_44 (xs : List Entry) :
    review check_7677cf8e5ebb_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7677cf8e5ebb_44 x :=
  witness _ _
example : tests check_7677cf8e5ebb_44 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《齐齐哈尔市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
原文节选
第九条（节选）　任何单位和个人不得损毁、移动、拆除城市饮用水水源地地理界标和警示标志。
普遍禁止
-/
def check_1245f874bc44_9 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、移动、拆除城市饮用水水源地地理界标和警示标志", true⟩
theorem rule_1245f874bc44_9 (xs : List Entry) :
    review check_1245f874bc44_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1245f874bc44_9 x :=
  witness _ _
example : tests check_1245f874bc44_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
原文节选
第二十九条（节选）　任何单位或者个人不得擅自挖掘城市道路。
普遍禁止
-/
def check_a8236ae3b22d_29 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自挖掘城市道路", true⟩
theorem rule_a8236ae3b22d_29 (xs : List Entry) :
    review check_a8236ae3b22d_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a8236ae3b22d_29 x :=
  witness _ _
example : tests check_a8236ae3b22d_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《齐齐哈尔市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a78a5b36480
原文节选
第十二条（节选）　任何单位和个人不得擅自倾倒、堆放、丢弃、遗撒污泥。
普遍禁止
-/
def check_e7ff7a4e0033_12 : Rule := ⟨.publicActors, "任何单位和个人", "擅自倾倒、堆放、丢弃、遗撒污泥", true⟩
theorem rule_e7ff7a4e0033_12 (xs : List Entry) :
    review check_e7ff7a4e0033_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e7ff7a4e0033_12 x :=
  witness _ _
example : tests check_e7ff7a4e0033_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《齐齐哈尔市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
原文节选
第十三条（节选）　任何单位和个人不得擅自实施迁移、拆除、损坏以及其他影响景观照明设施正常运行的行为。
普遍禁止
-/
def check_6677b34f8a8a_13 : Rule := ⟨.publicActors, "任何单位和个人", "擅自实施迁移、拆除、损坏以及其他影响景观照明设施正常运行的行为", true⟩
theorem rule_6677b34f8a8a_13 (xs : List Entry) :
    review check_6677b34f8a8a_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6677b34f8a8a_13 x :=
  witness _ _
example : tests check_6677b34f8a8a_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《齐齐哈尔市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
原文节选
第十四条（节选）　任何单位和个人不得擅自在道路两侧、人行过街天桥和地下通道以及广场周边等公共场地摆摊设点、堆放物料。
普遍禁止
-/
def check_6677b34f8a8a_14 : Rule := ⟨.publicActors, "任何单位和个人", "擅自在道路两侧、人行过街天桥和地下通道以及广场周边等公共场地摆摊设点、堆放物料", true⟩
theorem rule_6677b34f8a8a_14 (xs : List Entry) :
    review check_6677b34f8a8a_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6677b34f8a8a_14 x :=
  witness _ _
example : tests check_6677b34f8a8a_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《齐齐哈尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f60699dc8227a
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当做好辖区内的文明行为促进工作，推动基层文明建设。
乡镇和街道职责
-/
def check_5234542de907_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好辖区内的文明行为促进工作，推动基层文明建设", false⟩
theorem rule_5234542de907_5 (xs : List Entry) :
    review check_5234542de907_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5234542de907_5 x :=
  witness _ _
example : tests check_5234542de907_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《齐齐哈尔市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca6f36e83aa1
原文节选
第三条（节选）　各级人民政府相关部门应当依法履行各自职责，协同做好旅游管理和监督工作。
各级职责
-/
def check_ce9593fa4c29_3 : Rule := ⟨.localLevels, "各级人民政府相关部门", "依法履行各自职责，协同做好旅游管理和监督工作", false⟩
theorem rule_ce9593fa4c29_3 (xs : List Entry) :
    review check_ce9593fa4c29_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ce9593fa4c29_3 x :=
  witness _ _
example : tests check_ce9593fa4c29_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《齐齐哈尔市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca6f36e83aa1
原文节选
第十条（节选）　任何单位和个人不得破坏旅游资源和设施。
普遍禁止
-/
def check_ce9593fa4c29_10 : Rule := ⟨.publicActors, "任何单位和个人", "破坏旅游资源和设施", true⟩
theorem rule_ce9593fa4c29_10 (xs : List Entry) :
    review check_ce9593fa4c29_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ce9593fa4c29_10 x :=
  witness _ _
example : tests check_ce9593fa4c29_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《齐齐哈尔市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85c3f9b81e40
原文节选
第四条（节选）　乡镇人民政府和街道办事处应当指定人员负责管理本机关的档案，并对所属单位、基层群众性自治组织等的档案工作实行监督和指导。
乡镇和街道职责
-/
def check_a537dee8cf8f_4 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "指定人员负责管理本机关的档案，并对所属单位、基层群众性自治组织等的档案工作实行监督和指导", false⟩
theorem rule_a537dee8cf8f_4 (xs : List Entry) :
    review check_a537dee8cf8f_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a537dee8cf8f_4 x :=
  witness _ _
example : tests check_a537dee8cf8f_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
