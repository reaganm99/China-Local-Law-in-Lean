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

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
原文节选
第十条（节选）　任何单位和个人不得擅自移动、拆除、损毁三苏遗址遗迹保护标识。
普遍禁止
-/
def check_75ab04cb9e41_10 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、拆除、损毁三苏遗址遗迹保护标识", true⟩
theorem rule_75ab04cb9e41_10 (xs : List Entry) :
    review check_75ab04cb9e41_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_75ab04cb9e41_10 x :=
  witness _ _
example : tests check_75ab04cb9e41_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第十六条（节选）　乡镇人民政府、街道办事处应当结合实际拟定基础设施建设需求，完成相关项目建设。
乡镇和街道职责
-/
def check_e94d9ca5beb4_16 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "结合实际拟定基础设施建设需求，完成相关项目建设", false⟩
theorem rule_e94d9ca5beb4_16 (xs : List Entry) :
    review check_e94d9ca5beb4_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e94d9ca5beb4_16 x :=
  witness _ _
example : tests check_e94d9ca5beb4_16 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第十八条（节选）　乡镇人民政府、街道办事处应当依照《四川省城乡环境综合治理条例》责任区制度的相关规定，依法落实、强化监督。
乡镇和街道职责
-/
def check_e94d9ca5beb4_18 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "依照《四川省城乡环境综合治理条例》责任区制度的相关规定，依法落实、强化监督", false⟩
theorem rule_e94d9ca5beb4_18 (xs : List Entry) :
    review check_e94d9ca5beb4_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e94d9ca5beb4_18 x :=
  witness _ _
example : tests check_e94d9ca5beb4_18 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第十九条（节选）　乡镇人民政府、街道办事处应当指导村（居）民委员会聘用专职或者兼职保洁员，建立健全保洁清运制度。
乡镇和街道职责
-/
def check_e94d9ca5beb4_19 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指导村（居）民委员会聘用专职或者兼职保洁员，建立健全保洁清运制度", false⟩
theorem rule_e94d9ca5beb4_19 (xs : List Entry) :
    review check_e94d9ca5beb4_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e94d9ca5beb4_19 x :=
  witness _ _
example : tests check_e94d9ca5beb4_19 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第三十条（节选）　乡镇人民政府、街道办事处应当定期组织开展重点区域场所病媒生物集中消杀，清除病媒生物孳生环境。
乡镇和街道职责
-/
def check_e94d9ca5beb4_30 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "定期组织开展重点区域场所病媒生物集中消杀，清除病媒生物孳生环境", false⟩
theorem rule_e94d9ca5beb4_30 (xs : List Entry) :
    review check_e94d9ca5beb4_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e94d9ca5beb4_30 x :=
  witness _ _
example : tests check_e94d9ca5beb4_30 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第五十一条（节选）　乡镇人民政府、街道办事处应当结合区域农产品生产加工特点，完善不同类型农产品废弃物处理设施，并指导村（居）民分类处理枝（藤）条、果蔬包装袋、残次腐烂水果等废弃物。
乡镇和街道职责
-/
def check_e94d9ca5beb4_51 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "结合区域农产品生产加工特点，完善不同类型农产品废弃物处理设施，并指导村（居）民分类处理枝（藤）条、果蔬包装袋、残次腐烂水果等废弃物", false⟩
theorem rule_e94d9ca5beb4_51 (xs : List Entry) :
    review check_e94d9ca5beb4_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e94d9ca5beb4_51 x :=
  witness _ _
example : tests check_e94d9ca5beb4_51 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第五十四条（节选）　地方各级人民政府以及其他社会组织、机构应当推进移风易俗，培育文明乡风，建设文明乡村。
各级职责
-/
def check_e94d9ca5beb4_54 : Rule := ⟨.localLevels, "地方各级人民政府以及其他社会组织、机构", "推进移风易俗，培育文明乡风，建设文明乡村", false⟩
theorem rule_e94d9ca5beb4_54 (xs : List Entry) :
    review check_e94d9ca5beb4_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e94d9ca5beb4_54 x :=
  witness _ _
example : tests check_e94d9ca5beb4_54 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第五十七条（节选）　乡镇人民政府、街道办事处应当指导村（居）民委员会建立农村留守、孤寡老年人定期巡访联系制度，推广农村互助养老，并引导村（居）民从经济供养、生活照料、权益维护等方面自觉承担孝亲敬老责任，践行和弘扬中华孝道文化。
乡镇和街道职责
-/
def check_e94d9ca5beb4_57 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指导村（居）民委员会建立农村留守、孤寡老年人定期巡访联系制度，推广农村互助养老，并引导村（居）民从经济供养、生活照料、权益维护等方面自觉承担孝亲敬老责任，践行和弘扬中华孝道文化", false⟩
theorem rule_e94d9ca5beb4_57 (xs : List Entry) :
    review check_e94d9ca5beb4_57 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e94d9ca5beb4_57 x :=
  witness _ _
example : tests check_e94d9ca5beb4_57 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第五十一条（节选）　镇、乡人民政府和街道办事处应当建立违法建设地域责任制和日常巡查制度，分片区落实巡查责任。
乡镇和街道职责
-/
def check_adfa622165bf_51 : Rule := ⟨.townAndStreet, "镇、乡人民政府和街道办事处", "建立违法建设地域责任制和日常巡查制度，分片区落实巡查责任", false⟩
theorem rule_adfa622165bf_51 (xs : List Entry) :
    review check_adfa622165bf_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_adfa622165bf_51 x :=
  witness _ _
example : tests check_adfa622165bf_51 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第四十四条（节选）　任何单位和个人都应当爱护环境卫生，主动将生活垃圾投放至垃圾容器、垃圾收集站（点）或者其他指定地点。
普遍义务
-/
def check_97d3876da6a5_44 : Rule := ⟨.publicActors, "任何单位和个人都", "爱护环境卫生，主动将生活垃圾投放至垃圾容器、垃圾收集站（点）或者其他指定地点", false⟩
theorem rule_97d3876da6a5_44 (xs : List Entry) :
    review check_97d3876da6a5_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_97d3876da6a5_44 x :=
  witness _ _
example : tests check_97d3876da6a5_44 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第四十六条（节选）　乡（镇）人民政府和街道办事处应当划定并公布辖区内的大件生活垃圾、建筑垃圾临时集中堆放点。
乡镇和街道职责
-/
def check_97d3876da6a5_46 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "划定并公布辖区内的大件生活垃圾、建筑垃圾临时集中堆放点", false⟩
theorem rule_97d3876da6a5_46 (xs : List Entry) :
    review check_97d3876da6a5_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_97d3876da6a5_46 x :=
  witness _ _
example : tests check_97d3876da6a5_46 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《眉山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dabcf51a05ea
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当做好本辖区文明行为促进工作。
乡镇和街道职责
-/
def check_35ace803d647_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本辖区文明行为促进工作", false⟩
theorem rule_35ace803d647_6 (xs : List Entry) :
    review check_35ace803d647_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_35ace803d647_6 x :=
  witness _ _
example : tests check_35ace803d647_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《眉山市黑龙滩水库保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890ba85fd65fdd
原文节选
第二十四条（节选）　任何单位和个人不得擅自在黑龙滩水库使用水上飞行器、潜水设备。
普遍禁止
-/
def check_1b8df62c3d2f_24 : Rule := ⟨.publicActors, "任何单位和个人", "擅自在黑龙滩水库使用水上飞行器、潜水设备", true⟩
theorem rule_1b8df62c3d2f_24 (xs : List Entry) :
    review check_1b8df62c3d2f_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1b8df62c3d2f_24 x :=
  witness _ _
example : tests check_1b8df62c3d2f_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
