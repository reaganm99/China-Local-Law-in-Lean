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

/- 《运城市农村环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当指导和督促村民委员会做好农村环境卫生工作。
乡镇和街道职责
-/
def check_d49ce57f65e5_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指导和督促村民委员会做好农村环境卫生工作", false⟩
theorem rule_d49ce57f65e5_5 (xs : List Entry) :
    review check_d49ce57f65e5_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d49ce57f65e5_5 x :=
  witness _ _
example : tests check_d49ce57f65e5_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《运城市农村环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef
原文节选
第九条（节选）　乡镇人民政府、街道办事处应当合理布局农村集贸市场，完善配套设施，引导经营者进入集贸市场。
乡镇和街道职责
-/
def check_d49ce57f65e5_9 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "合理布局农村集贸市场，完善配套设施，引导经营者进入集贸市场", false⟩
theorem rule_d49ce57f65e5_9 (xs : List Entry) :
    review check_d49ce57f65e5_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d49ce57f65e5_9 x :=
  witness _ _
example : tests check_d49ce57f65e5_9 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《运城市农村环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef
原文节选
第二十条（节选）　乡镇人民政府、街道办事处应当指导村民委员会建立村庄保洁制度。
乡镇和街道职责
-/
def check_d49ce57f65e5_20 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指导村民委员会建立村庄保洁制度", false⟩
theorem rule_d49ce57f65e5_20 (xs : List Entry) :
    review check_d49ce57f65e5_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d49ce57f65e5_20 x :=
  witness _ _
example : tests check_d49ce57f65e5_20 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《运城市农村环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef
原文节选
第二十一条（节选）　乡镇人民政府、街道办事处应当指导村民委员会定期开展公共区域环境卫生保洁和公益卫生活动，保持村庄公共区域环境卫生整洁。
乡镇和街道职责
-/
def check_d49ce57f65e5_21 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指导村民委员会定期开展公共区域环境卫生保洁和公益卫生活动，保持村庄公共区域环境卫生整洁", false⟩
theorem rule_d49ce57f65e5_21 (xs : List Entry) :
    review check_d49ce57f65e5_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d49ce57f65e5_21 x :=
  witness _ _
example : tests check_d49ce57f65e5_21 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《运城市农村环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef
原文节选
第二十七条（节选）　乡镇人民政府、街道办事处应当对从事农村环境卫生管理的人员和保洁员进行培训，提供必要的劳动保护条件，定期组织职业健康体检，保障从业人员的健康和安全。
乡镇和街道职责
-/
def check_d49ce57f65e5_27 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "对从事农村环境卫生管理的人员和保洁员进行培训，提供必要的劳动保护条件，定期组织职业健康体检，保障从业人员的健康和安全", false⟩
theorem rule_d49ce57f65e5_27 (xs : List Entry) :
    review check_d49ce57f65e5_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d49ce57f65e5_27 x :=
  witness _ _
example : tests check_d49ce57f65e5_27 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《运城市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f62138141099e
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当在县（市、区）人民政府环境卫生主管部门的指导下，做好本行政区域内建筑垃圾的日常管理工作。
乡镇和街道职责
-/
def check_0896c1ab7523_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "在县（市、区）人民政府环境卫生主管部门的指导下，做好本行政区域内建筑垃圾的日常管理工作", false⟩
theorem rule_0896c1ab7523_4 (xs : List Entry) :
    review check_0896c1ab7523_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0896c1ab7523_4 x :=
  witness _ _
example : tests check_0896c1ab7523_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《运城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处应当根据市、县（市、区）人民政府和有关部门的工作安排，做好本辖区的大气污染防治工作。
乡镇和街道职责
-/
def check_d04c33921bfa_3 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "根据市、县（市、区）人民政府和有关部门的工作安排，做好本辖区的大气污染防治工作", false⟩
theorem rule_d04c33921bfa_3 (xs : List Entry) :
    review check_d04c33921bfa_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d04c33921bfa_3 x :=
  witness _ _
example : tests check_d04c33921bfa_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《运城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178018ca9271e31
原文节选
第七条（节选）　居民委员会、村民委员会应当加强文明行为的宣传、教育和引导，协助做好文明行为促进相关工作。
村居委员会职责
-/
def check_731e89f3927c_7 : Rule := ⟨.committees, "居民委员会、村民委员会", "加强文明行为的宣传、教育和引导，协助做好文明行为促进相关工作", false⟩
theorem rule_731e89f3927c_7 (xs : List Entry) :
    review check_731e89f3927c_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_731e89f3927c_7 x :=
  witness _ _
example : tests check_731e89f3927c_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《运城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f621893413e22
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当配合有关行政主管部门做好本行政区域内机动车停车场的规划、建设和管理等相关工作。
乡镇和街道职责
-/
def check_91f42dcfaf89_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "配合有关行政主管部门做好本行政区域内机动车停车场的规划、建设和管理等相关工作", false⟩
theorem rule_91f42dcfaf89_5 (xs : List Entry) :
    review check_91f42dcfaf89_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_91f42dcfaf89_5 x :=
  witness _ _
example : tests check_91f42dcfaf89_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当加强本辖区内电动自行车停放、充电安全管理，督促辖区居民住宅区、单位落实电动自行车的交通安全和消防安全责任。
乡镇和街道职责
-/
def check_d2a646298fb4_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "加强本辖区内电动自行车停放、充电安全管理，督促辖区居民住宅区、单位落实电动自行车的交通安全和消防安全责任", false⟩
theorem rule_d2a646298fb4_4 (xs : List Entry) :
    review check_d2a646298fb4_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d2a646298fb4_4 x :=
  witness _ _
example : tests check_d2a646298fb4_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处应当协助有关部门做好电梯安全监督管理工作。
乡镇和街道职责
-/
def check_06d3b005f081_3 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助有关部门做好电梯安全监督管理工作", false⟩
theorem rule_06d3b005f081_3 (xs : List Entry) :
    review check_06d3b005f081_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_06d3b005f081_3 x :=
  witness _ _
example : tests check_06d3b005f081_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
